package com.zzwen6.familymeal.catalog;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface PublicDishRepository extends JpaRepository<PublicDish, Long> {
    @Query("""
            select d from PublicDish d where (:includeInactive = true or d.active = true)
              and (:category is null or d.category = :category)
              and (:keyword is null or d.name like concat('%', :keyword, '%'))
            order by d.category asc, d.name asc""")
    List<PublicDish> search(@Param("category") String category, @Param("keyword") String keyword,
                            @Param("includeInactive") boolean includeInactive);

    @Query("select distinct d.category from PublicDish d where (:includeInactive = true or d.active = true) order by d.category")
    List<String> categories(@Param("includeInactive") boolean includeInactive);
}
