package com.zzwen6.familymeal.catalog;

import com.zzwen6.familymeal.dish.DishDtos.DishDetail;
import com.zzwen6.familymeal.dish.DishDtos.DishSummary;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/** 登录用户可浏览系统公共菜谱。 */
@RestController
@RequestMapping("/api/public-dishes")
public class PublicDishController {
    private final PublicDishService service;

    public PublicDishController(PublicDishService service) {
        this.service = service;
    }

    @GetMapping
    public List<DishSummary> list(@RequestParam(required = false) String category,
                                  @RequestParam(required = false) String keyword,
                                  @RequestParam(defaultValue = "false") boolean includeInactive) {
        return service.list(category, keyword, includeInactive);
    }

    @GetMapping("/categories")
    public List<String> categories(@RequestParam(defaultValue = "false") boolean includeInactive) {
        return service.categories(includeInactive);
    }

    @GetMapping("/{publicDishId}")
    public DishDetail detail(@PathVariable Long publicDishId,
                             @RequestParam(required = false) Integer servings) {
        return service.detail(publicDishId, servings);
    }
}
