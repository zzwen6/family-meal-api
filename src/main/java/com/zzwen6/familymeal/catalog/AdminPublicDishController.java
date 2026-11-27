package com.zzwen6.familymeal.catalog;

import com.zzwen6.familymeal.dish.DishDtos.DishDetail;
import com.zzwen6.familymeal.dish.DishDtos.DishRequest;
import com.zzwen6.familymeal.dish.DishDtos.DishSummary;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/** 系统管理员维护公共菜谱。权限另由 /api/admin/** 的 SYSTEM_ADMIN 角色约束。 */
@RestController
@RequestMapping("/api/admin/public-dishes")
public class AdminPublicDishController {
    private final PublicDishService service;

    public AdminPublicDishController(PublicDishService service) {
        this.service = service;
    }

    @GetMapping
    public List<DishSummary> list(@RequestParam(required = false) String category,
                                  @RequestParam(required = false) String keyword,
                                  @RequestParam(defaultValue = "true") boolean includeInactive) {
        return service.adminList(category, keyword, includeInactive);
    }

    @GetMapping("/categories")
    public List<String> categories(@RequestParam(defaultValue = "true") boolean includeInactive) {
        return service.adminCategories(includeInactive);
    }

    @GetMapping("/{publicDishId}")
    public DishDetail detail(@PathVariable Long publicDishId,
                             @RequestParam(required = false) Integer servings) {
        return service.adminDetail(publicDishId, servings);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public DishDetail create(@Valid @RequestBody DishRequest req) {
        return service.create(req);
    }

    @PutMapping("/{publicDishId}")
    public DishDetail update(@PathVariable Long publicDishId, @Valid @RequestBody DishRequest req) {
        return service.update(publicDishId, req);
    }

    @DeleteMapping("/{publicDishId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void deactivate(@PathVariable Long publicDishId) {
        service.setActive(publicDishId, false);
    }

    @PostMapping("/{publicDishId}/restore")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void restore(@PathVariable Long publicDishId) {
        service.setActive(publicDishId, true);
    }
}
