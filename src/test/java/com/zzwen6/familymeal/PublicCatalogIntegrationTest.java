package com.zzwen6.familymeal;

import com.fasterxml.jackson.databind.JsonNode;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThat;

/** 公共菜谱浏览、复制进家庭（含隔离与去重）以及系统管理员维护权限。 */
class PublicCatalogIntegrationTest extends IntegrationTestBase {

    private String register(String username, String nickname, String invite) throws Exception {
        Map<String, Object> body = new HashMap<>(Map.of("username", username, "password", "secret-1", "nickname", nickname));
        if (invite != null) body.put("inviteCode", invite);
        Res r = post("/api/auth/register", null, body);
        assertThat(r.status()).as(r.body().toString()).isEqualTo(201);
        return r.body().get("token").asText();
    }

    private long createFamily(String token, String name) throws Exception {
        Res fam = post("/api/families", token, Map.of("name", name, "displayName", "掌厨"));
        assertThat(fam.status()).isEqualTo(201);
        return fam.body().get("id").asLong();
    }

    private static JsonNode findByName(JsonNode arr, String name) {
        for (JsonNode n : arr) if (name.equals(n.path("name").asText())) return n;
        throw new AssertionError("未找到菜名 " + name + " in " + arr);
    }

    private static Map<String, Object> ing(String name, Object amount, String unit, boolean staple) {
        Map<String, Object> m = new HashMap<>();
        m.put("name", name);
        m.put("amount", amount);
        m.put("unit", unit);
        m.put("staple", staple);
        return m;
    }

    @Test
    void seededCatalogVisibleToLoggedInUsersAndHiddenWhenLoggedOut() throws Exception {
        assertThat(get("/api/public-dishes", null).status()).isEqualTo(401);

        String user = register("pub-viewer", "路人甲", null);
        Res list = get("/api/public-dishes", user);
        assertThat(list.status()).isEqualTo(200);
        assertThat(list.body().size()).isGreaterThanOrEqualTo(44);
        assertThat(findByName(list.body(), "番茄炒蛋").get("category").asText()).isEqualTo("家常菜");
        assertThat(findByName(list.body(), "拍黄瓜").get("category").asText()).isEqualTo("凉菜");
        assertThat(findByName(list.body(), "荔浦芋扣肉").get("category").asText()).isEqualTo("蒸菜");
        assertThat(findByName(list.body(), "南宁柠檬鸭").get("category").asText()).isEqualTo("炖煮");
        assertThat(findByName(list.body(), "全州醋血鸭").get("name").asText()).isEqualTo("全州醋血鸭");
        assertThat(findByName(list.body(), "白果炖老鸭").get("category").asText()).isEqualTo("汤羹");

        Res cats = get("/api/public-dishes/categories", user);
        assertThat(cats.status()).isEqualTo(200);
        assertThat(cats.body().toString()).contains("炒菜").contains("汤羹").contains("早餐");

        Res filtered = get("/api/public-dishes?category=汤羹", user);
        assertThat(filtered.status()).isEqualTo(200);
        assertThat(filtered.body().size()).isGreaterThanOrEqualTo(4);
        for (JsonNode n : filtered.body()) {
            assertThat(n.get("category").asText()).isEqualTo("汤羹");
        }

        Res search = get("/api/public-dishes?keyword=番茄", user);
        assertThat(search.status()).isEqualTo(200);
        assertThat(search.body().toString()).contains("番茄炒蛋").contains("番茄蛋汤");

        long eggId = findByName(list.body(), "番茄炒蛋").get("id").asLong();
        Res detail = get("/api/public-dishes/" + eggId, user);
        assertThat(detail.status()).isEqualTo(200);
        assertThat(detail.body().get("name").asText()).isEqualTo("番茄炒蛋");
        assertThat(detail.body().get("ingredients").size()).isGreaterThanOrEqualTo(2);
        assertThat(detail.body().get("steps").size()).isGreaterThanOrEqualTo(3);
        assertThat(detail.body().get("tips").asText()).isNotBlank();
        assertThat(findByName(detail.body().get("ingredients"), "番茄").get("unit").asText()).isEqualTo("个");
    }

    @Test
    void copyRequiresCookAndDoesNotSilentlyDuplicate() throws Exception {
        String mom = register("pub-copy-mom", "妈妈", null);
        long fid = createFamily(mom, "复制之家");
        String invite = get("/api/families/" + fid, mom).body().get("inviteCode").asText();
        String member = register("pub-copy-mem", "成员", invite);
        String kid = register("pub-copy-kid", "小孩", invite);
        String base = "/api/families/" + fid;

        JsonNode members = get(base + "/members", mom).body();
        long kidMid = 0;
        for (JsonNode n : members) if ("小孩".equals(n.path("displayName").asText())) kidMid = n.get("id").asLong();
        assertThat(put(base + "/members/" + kidMid, mom, Map.of("role", "CHILD")).status()).isEqualTo(200);

        long publicId = findByName(get("/api/public-dishes?keyword=青椒肉丝", mom).body(), "青椒肉丝").get("id").asLong();
        String copyUrl = base + "/dishes/from-public/" + publicId;

        assertThat(post(copyUrl, member, null).status()).isEqualTo(403);
        assertThat(post(copyUrl, kid, null).status()).isEqualTo(403);

        Res first = post(copyUrl, mom, null);
        assertThat(first.status()).as(first.body().toString()).isEqualTo(200);
        assertThat(first.body().get("alreadyExists").asBoolean()).isFalse();
        JsonNode dish = first.body().get("dish");
        long familyDishId = dish.get("id").asLong();
        assertThat(dish.get("name").asText()).isEqualTo("青椒肉丝");
        assertThat(dish.get("category").asText()).isEqualTo("炒菜");
        assertThat(dish.get("ingredients").size()).isGreaterThanOrEqualTo(2);
        assertThat(dish.get("seasonings").size()).isGreaterThanOrEqualTo(3);
        assertThat(dish.get("steps").size()).isGreaterThanOrEqualTo(3);

        Res familyList = get(base + "/dishes", member);
        assertThat(familyList.status()).isEqualTo(200);
        assertThat(findByName(familyList.body(), "青椒肉丝").get("id").asLong()).isEqualTo(familyDishId);

        Res second = post(copyUrl, mom, null);
        assertThat(second.status()).as(second.body().toString()).isEqualTo(200);
        assertThat(second.body().get("alreadyExists").asBoolean()).isTrue();
        assertThat(second.body().at("/dish/id").asLong()).isEqualTo(familyDishId);
        assertThat(get(base + "/dishes", mom).body().size()).isEqualTo(1);
    }

    @Test
    void familyCopyIsIsolatedFromPublicOriginalAndOtherFamilies() throws Exception {
        String cookA = register("pub-iso-a", "甲", null);
        String cookB = register("pub-iso-b", "乙", null);
        long fidA = createFamily(cookA, "甲家");
        long fidB = createFamily(cookB, "乙家");

        long publicId = findByName(get("/api/public-dishes?keyword=红烧肉", cookA).body(), "红烧肉").get("id").asLong();
        Res pubBefore = get("/api/public-dishes/" + publicId, cookA);
        String originalTips = pubBefore.body().get("tips").asText();
        int originalSteps = pubBefore.body().get("steps").size();
        String originalFirstStep = pubBefore.body().at("/steps/0/content").asText();

        Res copyA = post("/api/families/" + fidA + "/dishes/from-public/" + publicId, cookA, null);
        assertThat(copyA.body().get("alreadyExists").asBoolean()).isFalse();
        long dishA = copyA.body().at("/dish/id").asLong();
        int defaultServings = copyA.body().at("/dish/defaultServings").asInt();

        Res copyB = post("/api/families/" + fidB + "/dishes/from-public/" + publicId, cookB, null);
        assertThat(copyB.body().get("alreadyExists").asBoolean()).isFalse();
        long dishB = copyB.body().at("/dish/id").asLong();
        assertThat(dishB).isNotEqualTo(dishA);

        Map<String, Object> edited = new HashMap<>();
        edited.put("name", "家常红烧肉改良");
        edited.put("category", "炖煮");
        edited.put("difficulty", "HARD");
        edited.put("durationMinutes", 120);
        edited.put("defaultServings", defaultServings);
        edited.put("tips", "这是甲家自己改的小贴士，不应写回公共菜谱。");
        edited.put("steps", List.of(Map.of("content", "甲家自己的步骤，只存在于家庭拷贝。")));
        edited.put("ingredients", List.of(ing("五花肉", 800, "克", false)));
        edited.put("seasonings", List.of(ing("冰糖", 40, "克", true)));
        Res upd = put("/api/families/" + fidA + "/dishes/" + dishA, cookA, edited);
        assertThat(upd.status()).as(upd.body().toString()).isEqualTo(200);
        assertThat(upd.body().get("name").asText()).isEqualTo("家常红烧肉改良");
        assertThat(upd.body().get("steps").size()).isEqualTo(1);

        Res pubAfter = get("/api/public-dishes/" + publicId, cookB);
        assertThat(pubAfter.body().get("name").asText()).isEqualTo("红烧肉");
        assertThat(pubAfter.body().get("tips").asText()).isEqualTo(originalTips);
        assertThat(pubAfter.body().get("steps").size()).isEqualTo(originalSteps);
        assertThat(pubAfter.body().at("/steps/0/content").asText()).isEqualTo(originalFirstStep);

        Res stillB = get("/api/families/" + fidB + "/dishes/" + dishB, cookB);
        assertThat(stillB.status()).isEqualTo(200);
        assertThat(stillB.body().get("name").asText()).isEqualTo("红烧肉");
        assertThat(stillB.body().get("tips").asText()).isEqualTo(originalTips);
        assertThat(stillB.body().get("steps").size()).isEqualTo(originalSteps);

        assertThat(get("/api/families/" + fidA + "/dishes/" + dishB, cookA).status()).isEqualTo(404);
        assertThat(get("/api/families/" + fidB + "/dishes/" + dishA, cookB).status()).isEqualTo(404);
    }

    @Test
    void onlySystemAdminCanManagePublicCatalog() throws Exception {
        String cook = register("pub-adm-cook", "普通掌厨", null);
        createFamily(cook, "普通家");
        String admin = adminToken();

        Map<String, Object> body = new HashMap<>();
        body.put("name", "测试管理员菜");
        body.put("category", "家常菜");
        body.put("difficulty", "EASY");
        body.put("durationMinutes", 10);
        body.put("defaultServings", 2);
        body.put("description", "仅用于权限测试");
        body.put("tips", "测试提示");
        body.put("steps", List.of(Map.of("content", "第一步：把水烧开。")));
        body.put("ingredients", List.of(ing("白菜", 200, "克", false)));
        body.put("seasonings", List.of(ing("盐", null, "适量", true)));

        assertThat(post("/api/admin/public-dishes", cook, body).status()).isEqualTo(403);
        assertThat(get("/api/admin/public-dishes", cook).status()).isEqualTo(403);

        Res created = post("/api/admin/public-dishes", admin, body);
        assertThat(created.status()).as(created.body().toString()).isEqualTo(201);
        long id = created.body().get("id").asLong();
        assertThat(created.body().get("name").asText()).isEqualTo("测试管理员菜");
        assertThat(created.body().get("ingredients").size()).isEqualTo(1);

        body.put("name", "测试管理员菜（已改）");
        body.put("tips", "管理员改过的提示");
        Res updated = put("/api/admin/public-dishes/" + id, admin, body);
        assertThat(updated.status()).isEqualTo(200);
        assertThat(updated.body().get("name").asText()).isEqualTo("测试管理员菜（已改）");

        assertThat(get("/api/public-dishes?keyword=测试管理员菜", cook).body().toString()).contains("测试管理员菜（已改）");

        assertThat(delete("/api/admin/public-dishes/" + id, admin).status()).isEqualTo(204);
        JsonNode listed = get("/api/public-dishes?keyword=测试管理员菜", cook).body();
        for (JsonNode n : listed) {
            assertThat(n.get("name").asText()).doesNotContain("测试管理员菜");
        }
        assertThat(get("/api/public-dishes/" + id, cook).status()).isEqualTo(404);

        long fid = get("/api/auth/me", cook).body().at("/families/0/id").asLong();
        assertThat(post("/api/families/" + fid + "/dishes/from-public/" + id, cook, null).status()).isEqualTo(404);

        assertThat(post("/api/admin/public-dishes/" + id + "/restore", admin, null).status()).isEqualTo(204);
        assertThat(get("/api/public-dishes/" + id, cook).status()).isEqualTo(200);
    }
}
