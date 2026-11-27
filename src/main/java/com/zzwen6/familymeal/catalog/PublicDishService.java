package com.zzwen6.familymeal.catalog;

import com.zzwen6.familymeal.common.BizException;
import com.zzwen6.familymeal.common.Enums.Difficulty;
import com.zzwen6.familymeal.common.Enums.IngredientKind;
import com.zzwen6.familymeal.dish.Amounts;
import com.zzwen6.familymeal.dish.DishDtos.*;
import com.zzwen6.familymeal.nutrition.NutritionDtos.NutritionOverride;
import com.zzwen6.familymeal.nutrition.NutritionService;
import com.zzwen6.familymeal.security.CurrentUser;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class PublicDishService {
    private final PublicDishRepository dishes;
    private final NutritionService nutrition;

    public PublicDishService(PublicDishRepository dishes, NutritionService nutrition) {
        this.dishes = dishes;
        this.nutrition = nutrition;
    }

    @Transactional(readOnly = true)
    public List<DishSummary> list(String category, String keyword, boolean includeInactive) {
        boolean inactive = includeInactive && CurrentUser.get().systemAdmin();
        return dishes.search(blankToNull(category), blankToNull(keyword), inactive)
                .stream().map(PublicDishService::toSummary).toList();
    }

    @Transactional(readOnly = true)
    public List<String> categories(boolean includeInactive) {
        boolean inactive = includeInactive && CurrentUser.get().systemAdmin();
        return dishes.categories(inactive);
    }

    @Transactional(readOnly = true)
    public DishDetail detail(Long id, Integer servings) {
        PublicDish d = findActiveForReaders(id);
        return toDetail(d, servings == null || servings < 1 ? d.getDefaultServings() : servings);
    }

    @Transactional(readOnly = true)
    public List<DishSummary> adminList(String category, String keyword, boolean includeInactive) {
        requireSystemAdmin();
        return dishes.search(blankToNull(category), blankToNull(keyword), includeInactive)
                .stream().map(PublicDishService::toSummary).toList();
    }

    @Transactional(readOnly = true)
    public List<String> adminCategories(boolean includeInactive) {
        requireSystemAdmin();
        return dishes.categories(includeInactive);
    }

    @Transactional(readOnly = true)
    public DishDetail adminDetail(Long id, Integer servings) {
        requireSystemAdmin();
        PublicDish d = find(id);
        return toDetail(d, servings == null || servings < 1 ? d.getDefaultServings() : servings);
    }

    @Transactional
    public DishDetail create(DishRequest req) {
        requireSystemAdmin();
        PublicDish d = new PublicDish();
        d.setCreatedBy(CurrentUser.id());
        apply(d, req);
        dishes.save(d);
        return toDetail(d, d.getDefaultServings());
    }

    @Transactional
    public DishDetail update(Long id, DishRequest req) {
        requireSystemAdmin();
        PublicDish d = find(id);
        apply(d, req);
        dishes.save(d);
        return toDetail(d, d.getDefaultServings());
    }

    @Transactional
    public void setActive(Long id, boolean active) {
        requireSystemAdmin();
        find(id).setActive(active);
    }

    PublicDish find(Long id) {
        return dishes.findById(id).orElseThrow(() -> BizException.notFound("公共菜谱"));
    }

    PublicDish findActiveForReaders(Long id) {
        PublicDish d = find(id);
        if (!d.isActive() && !CurrentUser.get().systemAdmin()) {
            throw BizException.notFound("公共菜谱");
        }
        return d;
    }

    public DishDetail toDetail(PublicDish d, int servings) {
        List<StepView> steps = d.getSteps().stream()
                .map(s -> new StepView(s.getStepNo(), s.getContent(), s.getDurationMinutes(),
                        s.getImageUrl(), s.getVideoUrl(), s.getVideoCoverUrl(), s.getVideoDurationSeconds())).toList();
        List<IngredientView> main = d.getIngredients().stream().filter(i -> i.getKind() == IngredientKind.MAIN)
                .map(i -> view(i, servings, d.getDefaultServings())).toList();
        List<IngredientView> seasonings = d.getIngredients().stream().filter(i -> i.getKind() == IngredientKind.SEASONING)
                .map(i -> view(i, servings, d.getDefaultServings())).toList();
        return new DishDetail(d.getId(), d.getName(), d.getCategory(), d.getDifficulty(), d.getDurationMinutes(),
                d.getDefaultServings(), servings, d.getCoverUrl(), d.getDescription(), d.getTips(), d.isActive(),
                steps, main, seasonings, nutrition.ofPublicDish(d, servings), d.isNutritionOverride(), d.getUpdatedAt());
    }

    private void apply(PublicDish d, DishRequest req) {
        d.setName(req.name().trim());
        d.setCategory(req.category().trim());
        d.setDifficulty(req.difficulty() == null ? Difficulty.MEDIUM : req.difficulty());
        d.setDurationMinutes(req.durationMinutes());
        d.setDefaultServings(req.defaultServings());
        d.setCoverUrl(blankToNull(req.coverUrl()));
        d.setDescription(blankToNull(req.description()));
        d.setTips(blankToNull(req.tips()));
        applyNutrition(d, req.nutrition());

        d.getSteps().clear();
        if (req.steps() != null) {
            int no = 1;
            for (StepInput s : req.steps()) {
                PublicDishStep st = new PublicDishStep();
                st.setDish(d);
                st.setStepNo(no++);
                st.setContent(s.content().trim());
                st.setDurationMinutes(s.durationMinutes());
                st.setImageUrl(blankToNull(s.imageUrl()));
                st.setVideoUrl(blankToNull(s.videoUrl()));
                st.setVideoCoverUrl(blankToNull(s.videoCoverUrl()));
                st.setVideoDurationSeconds(s.videoDurationSeconds());
                d.getSteps().add(st);
            }
        }
        d.getIngredients().clear();
        int order = 0;
        order = addIngredients(d, req.ingredients(), IngredientKind.MAIN, order);
        addIngredients(d, req.seasonings(), IngredientKind.SEASONING, order);
    }

    private int addIngredients(PublicDish d, List<IngredientInput> list, IngredientKind kind, int order) {
        if (list == null) return order;
        for (IngredientInput in : list) {
            PublicDishIngredient i = new PublicDishIngredient();
            i.setDish(d);
            i.setKind(kind);
            i.setName(in.name().trim());
            i.setAmount(in.amount());
            i.setUnit(blankToNull(in.unit()));
            i.setStaple(in.staple());
            i.setNote(blankToNull(in.note()));
            i.setSortOrder(order++);
            d.getIngredients().add(i);
        }
        return order;
    }

    private static void applyNutrition(PublicDish d, NutritionOverride n) {
        if (n != null && Boolean.TRUE.equals(n.enabled())) {
            d.setNutritionOverride(true);
            d.setNutritionKcal(n.kcal());
            d.setNutritionProtein(n.protein());
            d.setNutritionFat(n.fat());
            d.setNutritionCarb(n.carb());
        } else {
            d.setNutritionOverride(false);
            d.setNutritionKcal(null);
            d.setNutritionProtein(null);
            d.setNutritionFat(null);
            d.setNutritionCarb(null);
        }
    }

    private static DishSummary toSummary(PublicDish d) {
        return new DishSummary(d.getId(), d.getName(), d.getCategory(), d.getDifficulty(), d.getDurationMinutes(),
                d.getDefaultServings(), d.getCoverUrl(), d.getDescription(), d.isActive());
    }

    private static IngredientView view(PublicDishIngredient i, int servings, int def) {
        return new IngredientView(i.getId(), i.getKind(), i.getName(), Amounts.scale(i.getAmount(), servings, def, i.getUnit()),
                i.getUnit(), i.isStaple(), i.getNote());
    }

    private static void requireSystemAdmin() {
        if (!CurrentUser.get().systemAdmin()) {
            throw BizException.forbidden("只有系统管理员可以管理公共菜谱");
        }
    }

    private static String blankToNull(String s) {
        return s == null || s.isBlank() ? null : s.trim();
    }
}
