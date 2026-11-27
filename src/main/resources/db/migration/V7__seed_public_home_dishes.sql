-- 系统预置常见家常菜。均为自行编写的家庭做法说明，不是从菜谱书或网站逐字摘录。
-- 部署时由 Flyway 执行一次。之后可由系统管理员在后台增补或调整。

-- 1. 番茄炒蛋
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (1, '番茄炒蛋', '家常菜', 'EASY', 15, 2, NULL, '最常见的家常快手菜，酸甜带汁，配米饭很下饭。', '番茄多炒一会儿出汁，蛋才不容易发干；喜欢更湿润可以再溅一小勺水。鸡蛋不要炒太老，刚凝固就盛出。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (1, 'MAIN', '番茄', 2.00, '个', b'0', NULL, 0),
  (1, 'MAIN', '鸡蛋', 3.00, '个', b'0', NULL, 1),
  (1, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 2),
  (1, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 3),
  (1, 'SEASONING', '白糖', 3.00, '克', b'1', '提鲜，可按口味少放', 4),
  (1, 'SEASONING', '葱', 1.00, '根', b'0', '切葱花，可不放', 5);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (1, 1, '番茄在顶部划一刀，用开水烫半分钟，去皮切小块；鸡蛋加少许盐打散。', 3),
  (1, 2, '锅里放油，油热后倒入蛋液，快速推炒至刚刚凝固，盛出备用。', 2),
  (1, 3, '锅里再放少许油，下番茄块中火炒出汁水，撒入白糖继续炒匀。', 3),
  (1, 4, '倒回鸡蛋，加盐调味，翻炒均匀，撒葱花即可出锅。', 2);

-- 2. 青椒肉丝
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (2, '青椒肉丝', '炒菜', 'EASY', 20, 3, NULL, '青椒清脆、肉丝滑嫩，是配饭的经典小炒。', '肉丝先用料酒、淀粉抓匀再下锅，会更嫩。青椒不要炒塌，断生留一点脆口最好吃。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (2, 'MAIN', '猪瘦肉', 250.00, '克', b'0', '切细丝', 0),
  (2, 'MAIN', '青椒', 3.00, '个', b'0', NULL, 1),
  (2, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 2),
  (2, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 3),
  (2, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 4),
  (2, 'SEASONING', '淀粉', 1.00, '茶匙', b'1', NULL, 5),
  (2, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 6),
  (2, 'SEASONING', '蒜', 2.00, '瓣', b'0', '切片', 7),
  (2, 'SEASONING', '姜', 3.00, '片', b'1', NULL, 8);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (2, 1, '瘦肉切细丝，加料酒、半勺生抽、淀粉和几滴油抓匀，腌 10 分钟。青椒去蒂去籽切丝。', 10),
  (2, 2, '锅里放油，油热后下肉丝快速滑散，变色后盛出。', 3),
  (2, 3, '留底油，爆香姜片和蒜片，下青椒丝大火快炒至断生。', 2),
  (2, 4, '倒回肉丝，加剩余生抽和盐，快速翻匀即可。', 2);

-- 3. 酸溜土豆丝
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (3, '酸溜土豆丝', '炒菜', 'EASY', 15, 3, NULL, '也叫醋溜土豆丝，酸脆爽口，几乎每家都会做。', '土豆丝要切细，过一遍冷水洗掉表面淀粉，炒出来才脆。醋在出锅前沿锅边淋，香气更足。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (3, 'MAIN', '土豆', 2.00, '个', b'0', '约 400 克', 0),
  (3, 'MAIN', '青椒', 1.00, '个', b'0', '可不放，增色增香', 1),
  (3, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 2),
  (3, 'SEASONING', '醋', 2.00, '勺', b'1', '陈醋或米醋均可', 3),
  (3, 'SEASONING', '干辣椒', 4.00, '个', b'1', NULL, 4),
  (3, 'SEASONING', '花椒', 10.00, '粒', b'1', NULL, 5),
  (3, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 6),
  (3, 'SEASONING', '蒜', 2.00, '瓣', b'0', NULL, 7),
  (3, 'SEASONING', '白糖', 2.00, '克', b'1', NULL, 8);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (3, 1, '土豆去皮切细丝，放冷水里抓洗两遍，沥干。青椒切细丝，蒜切片，干辣椒剪段。', 6),
  (3, 2, '锅里放油，小火先炸香花椒和干辣椒，捞出花椒粒（怕嚼到可去掉），再下蒜片。', 2),
  (3, 3, '转大火倒入土豆丝快速翻炒 2 到 3 分钟，加青椒丝再炒半分钟。', 3),
  (3, 4, '加盐和白糖，沿锅边淋醋，迅速翻匀出锅，不要炒软。', 1);

-- 4. 麻婆豆腐
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (4, '麻婆豆腐', '家常菜', 'MEDIUM', 25, 3, NULL, '豆腐嫩、肉末香、味道麻辣，配米饭很过瘾。家里做可以按口味少放辣椒和花椒。', '豆腐下锅前用淡盐水焯一下，不容易碎。勾芡要薄，汤汁刚好裹住豆腐就行，别勾成糊。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (4, 'MAIN', '嫩豆腐', 400.00, '克', b'0', '南豆腐或内酯豆腐', 0),
  (4, 'MAIN', '猪肉末', 100.00, '克', b'0', NULL, 1),
  (4, 'SEASONING', '豆瓣酱', 1.00, '勺', b'1', '郫县豆瓣更好', 2),
  (4, 'SEASONING', '花椒粉', 1.00, '茶匙', b'1', NULL, 3),
  (4, 'SEASONING', '干辣椒', 3.00, '个', b'1', NULL, 4),
  (4, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 5),
  (4, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 6),
  (4, 'SEASONING', '淀粉', 1.00, '勺', b'1', '加水调成水淀粉', 7),
  (4, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 8),
  (4, 'SEASONING', '蒜', 3.00, '瓣', b'0', NULL, 9),
  (4, 'SEASONING', '姜', 3.00, '片', b'1', NULL, 10),
  (4, 'SEASONING', '葱', 2.00, '根', b'0', '葱花', 11),
  (4, 'SEASONING', '水', 200.00, '毫升', b'0', NULL, 12);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (4, 1, '豆腐切约 2 厘米小块，放淡盐水中煮 1 分钟，小心捞出沥干。蒜姜切末，葱切葱花。', 5),
  (4, 2, '锅里放油，下肉末炒散至微黄，再下豆瓣酱、姜蒜末和干辣椒炒出红油。', 5),
  (4, 3, '沿锅边淋生抽，倒入清水烧开，轻轻滑入豆腐，小火煮 3 到 4 分钟入味。', 5),
  (4, 4, '加少许盐，淋水淀粉边转边勾薄芡，撒花椒粉和葱花即可。', 3);

-- 5. 红烧肉
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (5, '红烧肉', '炖煮', 'MEDIUM', 90, 4, NULL, '五花肉软糯、汤汁浓亮，是周末才有耐心做的硬菜。', '先焯水去血沫，炒糖色时糖融化冒小泡再下肉，颜色才漂亮。最后收汁用中小火，避免糊底。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (5, 'MAIN', '五花肉', 600.00, '克', b'0', '带皮，切约 3 厘米方块', 0),
  (5, 'SEASONING', '冰糖', 30.00, '克', b'1', NULL, 1),
  (5, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 2),
  (5, 'SEASONING', '老抽', 1.00, '勺', b'1', '上色', 3),
  (5, 'SEASONING', '料酒', 2.00, '勺', b'1', NULL, 4),
  (5, 'SEASONING', '姜', 6.00, '片', b'1', NULL, 5),
  (5, 'SEASONING', '葱', 2.00, '根', b'0', '段', 6),
  (5, 'SEASONING', '八角', 2.00, '颗', b'1', NULL, 7),
  (5, 'SEASONING', '桂皮', 1.00, '块', b'1', NULL, 8),
  (5, 'SEASONING', '食用油', 1.00, '勺', b'1', NULL, 9),
  (5, 'SEASONING', '热水', 400.00, '毫升', b'0', NULL, 10);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (5, 1, '五花肉切块，冷水下锅加几片姜和一勺料酒，煮开后撇去浮沫，焯 3 分钟捞出冲净。', 8),
  (5, 2, '锅里放少许油，下冰糖小火炒至融化起小泡、呈琥珀色，迅速倒入肉块翻匀上色。', 5),
  (5, 3, '加剩余料酒、生抽、老抽、姜片、葱段、八角和桂皮，倒入没过肉的热水。', 3),
  (5, 4, '烧开后转小火加盖焖 60 到 70 分钟，至筷子能轻松插入。', 65),
  (5, 5, '掀盖转中火收汁，汤汁浓稠能挂在肉上即可，记得翻动防止糊底。', 8);

-- 6. 糖醋排骨
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (6, '糖醋排骨', '孩子爱吃', 'MEDIUM', 50, 3, NULL, '酸甜适中、外层亮泽，很多孩子喜欢。糖和醋的比例可以按家里口味微调。', '排骨先焯水再煎或炒上色，最后用糖醋汁收浓。喜欢微辣可以加几颗干辣椒。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (6, 'MAIN', '肋排', 500.00, '克', b'0', '切成小段', 0),
  (6, 'SEASONING', '白糖', 30.00, '克', b'1', NULL, 1),
  (6, 'SEASONING', '醋', 3.00, '勺', b'1', NULL, 2),
  (6, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 3),
  (6, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 4),
  (6, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 5),
  (6, 'SEASONING', '姜', 4.00, '片', b'1', NULL, 6),
  (6, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 7),
  (6, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 8),
  (6, 'SEASONING', '水', 250.00, '毫升', b'0', NULL, 9);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (6, 1, '排骨冷水下锅，加料酒和两片姜，煮开撇沫，焯 3 分钟捞出沥干。', 8),
  (6, 2, '锅里放油，下排骨中火煎至两面微黄。', 6),
  (6, 3, '加姜片和葱段略炒，倒入生抽、醋、白糖、少许盐和清水，液面大约没过排骨。', 2),
  (6, 4, '烧开后转小火焖 25 到 30 分钟，至肉能轻松离骨。', 28),
  (6, 5, '转中火收汁，不断翻动，直到汤汁浓稠裹在排骨上。', 5);

-- 7. 可乐鸡翅
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (7, '可乐鸡翅', '孩子爱吃', 'EASY', 35, 3, NULL, '用可乐代替部分调味，味道偏甜、颜色红亮，步骤简单。', '选普通可乐，不要无糖的，糖分才能收出亮汁。鸡翅两面划两刀更容易入味。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (7, 'MAIN', '鸡翅中', 8.00, '只', b'0', NULL, 0),
  (7, 'SEASONING', '可乐', 330.00, '毫升', b'0', '一罐普通可乐', 1),
  (7, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 2),
  (7, 'SEASONING', '老抽', 1.00, '茶匙', b'1', NULL, 3),
  (7, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 4),
  (7, 'SEASONING', '姜', 5.00, '片', b'1', NULL, 5),
  (7, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 6),
  (7, 'SEASONING', '食用油', 1.00, '勺', b'1', NULL, 7);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (7, 1, '鸡翅洗净，两面各划两刀，加料酒和两片姜抓匀腌 10 分钟。', 10),
  (7, 2, '锅里放少许油，下鸡翅煎至两面金黄，盛出备用。', 6),
  (7, 3, '留底油爆香剩余姜片和葱段，倒回鸡翅，加入可乐、生抽和老抽，可乐大约没过鸡翅。', 2),
  (7, 4, '烧开后转中小火煮 15 到 18 分钟，再转中火收汁至浓稠发亮即可。', 18);

-- 8. 鱼香肉丝
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (8, '鱼香肉丝', '炒菜', 'MEDIUM', 25, 3, NULL, '家常鱼香味：咸甜酸微辣，没有鱼，靠泡椒、醋和糖调出来。', '肉丝上浆后再滑油会更嫩。调味汁提前兑好，下锅后只要快速翻匀，避免过火发苦。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (8, 'MAIN', '猪瘦肉', 250.00, '克', b'0', NULL, 0),
  (8, 'MAIN', '黑木耳', 10.00, '克', b'0', '干货，泡发后约一小碗', 1),
  (8, 'MAIN', '胡萝卜', 1.00, '根', b'0', '切丝', 2),
  (8, 'MAIN', '青椒', 1.00, '个', b'0', '切丝', 3),
  (8, 'SEASONING', '泡红辣椒', 6.00, '个', b'1', '切末，没有可用豆瓣酱 1 勺代替', 4),
  (8, 'SEASONING', '蒜', 3.00, '瓣', b'0', NULL, 5),
  (8, 'SEASONING', '姜', 3.00, '片', b'1', NULL, 6),
  (8, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 7),
  (8, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 8),
  (8, 'SEASONING', '醋', 2.00, '勺', b'1', NULL, 9),
  (8, 'SEASONING', '白糖', 15.00, '克', b'1', NULL, 10),
  (8, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 11),
  (8, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 12),
  (8, 'SEASONING', '淀粉', 1.00, '勺', b'1', NULL, 13),
  (8, 'SEASONING', '食用油', 3.00, '汤匙', b'1', NULL, 14),
  (8, 'SEASONING', '水', 3.00, '勺', b'0', NULL, 15);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (8, 1, '木耳提前用温水泡软，撕小朵。肉切细丝，加料酒、少许盐和半勺淀粉抓匀上浆。胡萝卜、青椒切丝，蒜姜切末，葱切段。', 12),
  (8, 2, '用碗把生抽、醋、白糖、剩余淀粉和清水兑成鱼香汁，备用。', 2),
  (8, 3, '锅里放油，下肉丝滑散至变色盛出。再放少许油，炒香泡椒末、姜蒜末。', 5),
  (8, 4, '下木耳、胡萝卜和青椒炒断生，倒回肉丝，倒入鱼香汁快速翻匀，最后下葱段出锅。', 4);

-- 9. 宫保鸡丁
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (9, '宫保鸡丁', '炒菜', 'MEDIUM', 25, 3, NULL, '鸡丁嫩、花生香、微辣微甜酸，是很受欢迎的下饭菜。', '花生米先炸或用烤箱烤熟再最后下锅，才不会回潮发软。鸡丁上浆后滑熟再炒，不容易老。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (9, 'MAIN', '鸡胸肉', 300.00, '克', b'0', '也可改用鸡腿肉', 0),
  (9, 'MAIN', '花生米', 80.00, '克', b'0', '已熟或需先炸熟', 1),
  (9, 'MAIN', '黄瓜', 1.00, '根', b'0', '切丁，可不放', 2),
  (9, 'SEASONING', '干辣椒', 8.00, '个', b'1', NULL, 3),
  (9, 'SEASONING', '花椒', 15.00, '粒', b'1', NULL, 4),
  (9, 'SEASONING', '蒜', 3.00, '瓣', b'0', NULL, 5),
  (9, 'SEASONING', '姜', 3.00, '片', b'1', NULL, 6),
  (9, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 7),
  (9, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 8),
  (9, 'SEASONING', '醋', 1.00, '勺', b'1', NULL, 9),
  (9, 'SEASONING', '白糖', 10.00, '克', b'1', NULL, 10),
  (9, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 11),
  (9, 'SEASONING', '淀粉', 1.00, '勺', b'1', NULL, 12),
  (9, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 13),
  (9, 'SEASONING', '食用油', 3.00, '汤匙', b'1', NULL, 14),
  (9, 'SEASONING', '水', 2.00, '勺', b'0', NULL, 15);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (9, 1, '鸡胸肉切 1.5 厘米小丁，加料酒、少许盐和半勺淀粉抓匀腌 10 分钟。黄瓜切丁，蒜姜切末，干辣椒剪段，葱切段。', 10),
  (9, 2, '碗中把生抽、醋、白糖、剩余淀粉和清水兑成芡汁。花生米若是生的，先用温油炸至浅金黄捞出。', 5),
  (9, 3, '锅里放油，下鸡丁滑至变色盛出。留底油，小火炸香花椒和干辣椒，再下姜蒜末。', 5),
  (9, 4, '倒回鸡丁和黄瓜丁，淋入芡汁快速翻匀，最后加花生米和葱段炒几下即可，不要久炒。', 3);

-- 10. 回锅肉
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (10, '回锅肉', '炒菜', 'MEDIUM', 25, 3, NULL, '先煮后炒的川味家常菜，肥而不腻，青蒜或辣椒提香。', '肉要煮到刚刚熟、切片后还能看到一点粉红即可，煮太久炒起来会柴。豆瓣酱炒出红油再下菜。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (10, 'MAIN', '五花肉', 350.00, '克', b'0', '带皮', 0),
  (10, 'MAIN', '青蒜', 150.00, '克', b'0', '没有可用蒜苗或青椒青蒜混炒', 1),
  (10, 'SEASONING', '豆瓣酱', 1.00, '勺', b'1', NULL, 2),
  (10, 'SEASONING', '甜面酱', 1.00, '茶匙', b'1', NULL, 3),
  (10, 'SEASONING', '生抽', 1.00, '茶匙', b'1', NULL, 4),
  (10, 'SEASONING', '姜', 4.00, '片', b'1', NULL, 5),
  (10, 'SEASONING', '食用油', 1.00, '勺', b'1', '肉本身会出油，少放即可', 6);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (10, 1, '五花肉整块冷水下锅，加两片姜煮开撇沫，再煮 15 分钟至刚刚熟透，捞出晾凉。', 18),
  (10, 2, '肉切薄片，青蒜斜刀切段，分开蒜白和蒜叶。', 3),
  (10, 3, '锅里放少许油，下肉片中小火煸至边缘微卷、出油，推动肉片把多余油盛出一些。', 4),
  (10, 4, '下豆瓣酱和姜片炒出红油，加甜面酱和生抽炒匀，先下蒜白再下蒜叶，翻炒断生即可。', 3);

-- 11. 蒜蓉西兰花
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (11, '蒜蓉西兰花', '素菜', 'EASY', 15, 3, NULL, '清淡爽口的快手素菜，蒜香明显，也能保留蔬菜的翠绿。', '西兰花先在加了少许盐和油的开水里焯 30 到 40 秒，颜色更绿，炒的时间也能缩短，不容易发黄。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (11, 'MAIN', '西兰花', 1.00, '棵', b'0', '约 400 克', 0),
  (11, 'SEASONING', '蒜', 6.00, '瓣', b'0', '切成蒜蓉', 1),
  (11, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 2),
  (11, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 3),
  (11, 'SEASONING', '生抽', 1.00, '茶匙', b'1', NULL, 4),
  (11, 'SEASONING', '水', 2.00, '勺', b'0', NULL, 5);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (11, 1, '西兰花掰成小朵，用淡盐水浸泡 5 分钟，冲洗干净。蒜切成细蓉。', 6),
  (11, 2, '烧开水，加少许盐和几滴油，下西兰花焯 30 到 40 秒，捞出沥干。', 2),
  (11, 3, '锅里放油，小火炒香蒜蓉，不要炒糊。', 1),
  (11, 4, '倒入西兰花，加盐、生抽和两勺水，大火快速翻炒均匀即可。', 2);

-- 12. 红烧茄子
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (12, '红烧茄子', '家常菜', 'EASY', 25, 3, NULL, '茄子软糯入味，汤汁偏咸鲜微甜，很下饭。', '茄子吸油，可以先把茄块用少许盐抓一下再擦干，或用平底锅少油把表面煎上色，会比直接油炸省油。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (12, 'MAIN', '茄子', 2.00, '根', b'0', '约 500 克，切滚刀块', 0),
  (12, 'SEASONING', '猪肉末', 80.00, '克', b'0', '可不放，做成素红烧茄子', 1),
  (12, 'SEASONING', '蒜', 4.00, '瓣', b'0', NULL, 2),
  (12, 'SEASONING', '姜', 3.00, '片', b'1', NULL, 3),
  (12, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 4),
  (12, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 5),
  (12, 'SEASONING', '老抽', 1.00, '茶匙', b'1', NULL, 6),
  (12, 'SEASONING', '白糖', 8.00, '克', b'1', NULL, 7),
  (12, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 8),
  (12, 'SEASONING', '淀粉', 1.00, '勺', b'1', NULL, 9),
  (12, 'SEASONING', '食用油', 4.00, '汤匙', b'1', NULL, 10),
  (12, 'SEASONING', '水', 150.00, '毫升', b'0', NULL, 11);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (12, 1, '茄子切滚刀块，撒少许盐抓匀放 5 分钟，用厨房纸擦去渗出的水分。蒜切片，葱切段。', 6),
  (12, 2, '锅里放油，下茄块分批煎至表面塌软、略上色，盛出。油多可倒出一些。', 8),
  (12, 3, '锅里留底油，下肉末炒散，再下姜蒜炒香。倒入生抽、老抽、白糖和清水。', 3),
  (12, 4, '下茄子烧 3 到 4 分钟入味，用水淀粉勾薄芡，撒葱段翻匀即可。', 5);

-- 13. 香菇滑鸡
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (13, '香菇滑鸡', '炒菜', 'MEDIUM', 30, 3, NULL, '香菇的鲜味和滑嫩鸡片很搭，汤汁可以拌饭。', '鸡片用蛋清和淀粉上浆后再滑，口感更嫩。香菇要先炒出香味再会合，鲜味才出得来。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (13, 'MAIN', '鸡腿肉', 300.00, '克', b'0', '也可鸡胸肉', 0),
  (13, 'MAIN', '鲜香菇', 8.00, '个', b'0', NULL, 1),
  (13, 'SEASONING', '蛋清', 1.00, '个', b'0', '上浆用', 2),
  (13, 'SEASONING', '淀粉', 1.00, '勺', b'1', NULL, 3),
  (13, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 4),
  (13, 'SEASONING', '蚝油', 1.00, '勺', b'1', NULL, 5),
  (13, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 6),
  (13, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 7),
  (13, 'SEASONING', '姜', 4.00, '片', b'1', NULL, 8),
  (13, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 9),
  (13, 'SEASONING', '蒜', 2.00, '瓣', b'0', NULL, 10),
  (13, 'SEASONING', '食用油', 3.00, '汤匙', b'1', NULL, 11),
  (13, 'SEASONING', '水', 80.00, '毫升', b'0', NULL, 12);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (13, 1, '鸡腿肉切薄片，加料酒、少许盐、蛋清和半勺淀粉抓匀上浆，腌 10 分钟。香菇切片，葱姜蒜备用。', 12),
  (13, 2, '锅里放油，下鸡片滑至变白盛出。', 3),
  (13, 3, '留底油，爆香姜蒜，下香菇中火炒出水分和香味。', 4),
  (13, 4, '倒回鸡片，加生抽、蚝油和清水，烧开后用水淀粉勾薄芡，下葱段翻匀出锅。', 4);

-- 14. 蒜苔炒肉
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (14, '蒜苔炒肉', '炒菜', 'EASY', 20, 3, NULL, '季节性很强的家常小炒，蒜苔脆、肉片香。', '蒜苔要先把老的根部切掉，炒到断生即可，炒太久会发黄变软。肉片薄一些更容易熟。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (14, 'MAIN', '蒜苔', 250.00, '克', b'0', NULL, 0),
  (14, 'MAIN', '猪瘦肉', 150.00, '克', b'0', '切薄片', 1),
  (14, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 2),
  (14, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 3),
  (14, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 4),
  (14, 'SEASONING', '蒜', 2.00, '瓣', b'0', NULL, 5),
  (14, 'SEASONING', '料酒', 1.00, '茶匙', b'1', NULL, 6),
  (14, 'SEASONING', '淀粉', 1.00, '茶匙', b'1', NULL, 7);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (14, 1, '蒜苔洗净，切掉根部较老的部分，切成 4 厘米段。肉切薄片，加料酒、少许生抽和淀粉抓匀。', 6),
  (14, 2, '锅里放油，下肉片滑散变色盛出。', 3),
  (14, 3, '留底油炒香蒜片，下蒜苔大火快炒 2 分钟，加一两勺水帮助断生。', 3),
  (14, 4, '倒回肉片，加剩余生抽和盐，翻匀即可出锅。', 2);

-- 15. 番茄蛋汤
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (15, '番茄蛋汤', '汤羹', 'EASY', 15, 3, NULL, '十分钟就能做的家常汤，酸香开胃，适合配一顿油腻的饭菜。', '番茄要炒出汁再加水，汤才有味道。蛋液沿碗边慢慢淋入，用筷子轻轻推动，蛋花更漂亮。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (15, 'MAIN', '番茄', 2.00, '个', b'0', NULL, 0),
  (15, 'MAIN', '鸡蛋', 2.00, '个', b'0', NULL, 1),
  (15, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 2),
  (15, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 3),
  (15, 'SEASONING', '香油', 1.00, '茶匙', b'1', NULL, 4),
  (15, 'SEASONING', '食用油', 1.00, '勺', b'1', NULL, 5),
  (15, 'SEASONING', '水', 800.00, '毫升', b'0', NULL, 6),
  (15, 'SEASONING', '白糖', 2.00, '克', b'1', NULL, 7);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (15, 1, '番茄去皮切小块，鸡蛋打散，葱切葱花。', 3),
  (15, 2, '锅里放少许油，下番茄中火炒软出汁，加一小撮糖提鲜。', 3),
  (15, 3, '倒入热水烧开，煮 2 分钟。', 3),
  (15, 4, '转中小火，慢慢淋入蛋液，轻轻推动成蛋花，加盐和香油，撒葱花即可。', 2);

-- 16. 紫菜蛋花汤
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (16, '紫菜蛋花汤', '汤羹', 'EASY', 10, 3, NULL, '几乎不占准备时间的快手汤，适合早餐或临时加一道汤。', '紫菜先用手撕小，不要整张下锅。汤开后再下蛋，最后放紫菜和香油，味道更清。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (16, 'MAIN', '鸡蛋', 2.00, '个', b'0', NULL, 0),
  (16, 'MAIN', '干紫菜', 8.00, '克', b'0', NULL, 1),
  (16, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 2),
  (16, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 3),
  (16, 'SEASONING', '香油', 1.00, '茶匙', b'1', NULL, 4),
  (16, 'SEASONING', '水', 800.00, '毫升', b'0', NULL, 5),
  (16, 'SEASONING', '虾皮', 5.00, '克', b'1', '可不放', 6);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (16, 1, '紫菜撕成小片，鸡蛋打散，葱切葱花。', 2),
  (16, 2, '锅里放水烧开，如用虾皮可先下锅煮 1 分钟。', 4),
  (16, 3, '淋入蛋液做成蛋花，再下紫菜煮半分钟，加盐、香油和葱花即可，不要久煮。', 2);

-- 17. 排骨玉米汤
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (17, '排骨玉米汤', '汤羹', 'EASY', 75, 4, NULL, '清甜的家庭汤，玉米和排骨一起慢慢煮，汤色乳白。', '排骨一定要冷水下锅焯去血沫，否则汤会有腥味。煮的时候保持小火微微冒泡，不要剧烈沸腾。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (17, 'MAIN', '肋排', 400.00, '克', b'0', NULL, 0),
  (17, 'MAIN', '玉米', 2.00, '根', b'0', '掰成小段', 1),
  (17, 'MAIN', '胡萝卜', 1.00, '根', b'0', '可不放', 2),
  (17, 'SEASONING', '姜', 5.00, '片', b'1', NULL, 3),
  (17, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 4),
  (17, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 5),
  (17, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 6),
  (17, 'SEASONING', '水', 1500.00, '毫升', b'0', NULL, 7);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (17, 1, '排骨切小段，冷水下锅加料酒和两片姜，煮开后撇沫，焯 3 分钟捞出冲洗。玉米掰段，胡萝卜滚刀块。', 10),
  (17, 2, '砂锅或普通锅倒入清水，下排骨、剩余姜片和葱段，大火烧开再转小火。', 5),
  (17, 3, '下玉米和胡萝卜，加盖小火煮 50 到 60 分钟，至排骨软烂、汤色发白。', 55),
  (17, 4, '出锅前加盐调味，拣出葱段即可。不要过早放盐，肉不容易软。', 2);

-- 18. 冬瓜排骨汤
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (18, '冬瓜排骨汤', '汤羹', 'EASY', 70, 4, NULL, '清淡解腻，夏天也适合喝。冬瓜煮久了会软烂入味。', '冬瓜可以连皮煮，皮附近更有味道，吃的时候再去掉。排骨先焯水，汤会更清。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (18, 'MAIN', '肋排', 400.00, '克', b'0', NULL, 0),
  (18, 'MAIN', '冬瓜', 600.00, '克', b'0', NULL, 1),
  (18, 'SEASONING', '姜', 5.00, '片', b'1', NULL, 2),
  (18, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 3),
  (18, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 4),
  (18, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 5),
  (18, 'SEASONING', '枸杞', 10.00, '粒', b'1', '可不放', 6),
  (18, 'SEASONING', '水', 1500.00, '毫升', b'0', NULL, 7);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (18, 1, '排骨焯水去沫，冲洗干净。冬瓜去皮去瓤切厚块，也可留一部分皮。', 10),
  (18, 2, '锅中放清水、排骨、姜片和葱段，大火烧开转小火煮 30 分钟。', 30),
  (18, 3, '下冬瓜继续煮 25 到 30 分钟，至冬瓜透明软烂。', 28),
  (18, 4, '加盐，撒枸杞再煮 1 分钟即可。', 2);

-- 19. 蛋炒饭
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (19, '蛋炒饭', '主食', 'EASY', 15, 2, NULL, '隔夜米饭最好用。粒粒分开、蛋香均匀，是家里最常做的一碗饭。', '米饭要先打散、最好偏干。蛋可以先炒成碎粒盛出再炒饭，也可以边倒边炒，两种都好用。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (19, 'MAIN', '米饭', 400.00, '克', b'0', '约两碗隔夜饭', 0),
  (19, 'MAIN', '鸡蛋', 2.00, '个', b'0', NULL, 1),
  (19, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 2),
  (19, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 3),
  (19, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 4),
  (19, 'SEASONING', '生抽', 1.00, '茶匙', b'1', '可不放，喜欢上色再加', 5);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (19, 1, '隔夜米饭用手捏散，鸡蛋打散，葱切葱花。', 2),
  (19, 2, '锅里放油，倒入蛋液炒成小块，盛出。', 2),
  (19, 3, '再放少许油，下米饭用锅铲压散炒热，倒回鸡蛋一起翻匀。', 4),
  (19, 4, '加盐和少许生抽调味，最后下葱花快速翻匀出锅。', 2);

-- 20. 葱油拌面
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (20, '葱油拌面', '面食', 'EASY', 20, 2, NULL, '不用炒菜，一碗拌面就能当午餐。葱油是灵魂，可以一次多做一点放冰箱。', '小火把葱炸到金黄，油才会香。酱油不要煮太久，出锅前拌匀即可，避免发苦。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (20, 'MAIN', '碱水面', 200.00, '克', b'0', '或普通挂面', 0),
  (20, 'MAIN', '小葱', 6.00, '根', b'0', NULL, 1),
  (20, 'SEASONING', '食用油', 4.00, '汤匙', b'1', NULL, 2),
  (20, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 3),
  (20, 'SEASONING', '老抽', 1.00, '茶匙', b'1', NULL, 4),
  (20, 'SEASONING', '白糖', 3.00, '克', b'1', NULL, 5),
  (20, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 6);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (20, 1, '小葱洗净，葱白切段，葱绿切葱花。', 3),
  (20, 2, '锅里放油，小火下葱白慢慢炸至干黄、边缘微焦，关火，捞出葱渣或留在油里都可以。', 8),
  (20, 3, '趁热向葱油中加入生抽、老抽、白糖和少许盐，搅拌化开。', 1),
  (20, 4, '另起锅把面条煮到自己喜欢的软硬，沥干后倒入葱油和葱花拌匀即可。喜欢可以再配一颗拍黄瓜。', 6);

-- 21. 皮蛋瘦肉粥
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (21, '皮蛋瘦肉粥', '粥', 'EASY', 50, 3, NULL, '咸香软糯的经典粥，早餐和晚上都合适。', '米先用少许油和盐抓一下再下锅，粥更容易煮得黏稠。皮蛋和瘦肉后放，瘦肉就能保持嫩。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (21, 'MAIN', '大米', 120.00, '克', b'0', NULL, 0),
  (21, 'MAIN', '猪瘦肉', 120.00, '克', b'0', '切薄片或细丝', 1),
  (21, 'MAIN', '皮蛋', 2.00, '个', b'0', NULL, 2),
  (21, 'SEASONING', '姜', 5.00, '片', b'1', NULL, 3),
  (21, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 4),
  (21, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 5),
  (21, 'SEASONING', '胡椒粉', NULL, '少许', b'1', NULL, 6),
  (21, 'SEASONING', '食用油', 1.00, '茶匙', b'1', NULL, 7),
  (21, 'SEASONING', '水', 1500.00, '毫升', b'0', NULL, 8),
  (21, 'SEASONING', '料酒', 1.00, '茶匙', b'1', NULL, 9);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (21, 1, '大米淘洗后沥干，加一茶匙油和少许盐抓匀，腌 10 分钟。瘦肉加料酒和少许盐抓一下。皮蛋切小块，姜切丝，葱切葱花。', 12),
  (21, 2, '锅里放水和米，大火煮开后转小火，不时搅拌防止粘底，煮 25 到 30 分钟至米粒开花。', 30),
  (21, 3, '下姜丝、皮蛋和瘦肉，再煮 5 到 8 分钟，至肉变色熟透。', 8),
  (21, 4, '加盐和胡椒粉调味，撒葱花即可。喜欢更稠可以再熬几分钟。', 2);

-- 22. 拍黄瓜
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (22, '拍黄瓜', '凉菜', 'EASY', 10, 3, NULL, '开胃小菜，两分钟就能拌好，夏天尤其合适。', '黄瓜拍裂后再切，更容易入味。水分多就轻轻挤一下，避免一盘水。蒜可以多放。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (22, 'MAIN', '黄瓜', 2.00, '根', b'0', NULL, 0),
  (22, 'SEASONING', '蒜', 4.00, '瓣', b'0', NULL, 1),
  (22, 'SEASONING', '醋', 1.00, '勺', b'1', NULL, 2),
  (22, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 3),
  (22, 'SEASONING', '香油', 1.00, '茶匙', b'1', NULL, 4),
  (22, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 5),
  (22, 'SEASONING', '糖', 2.00, '克', b'1', NULL, 6),
  (22, 'SEASONING', '干辣椒', 2.00, '个', b'1', '可不放', 7);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (22, 1, '黄瓜洗净，用刀身拍裂，再切成小段，加少许盐抓一下，稍等两分钟后倒掉多余水分。', 4),
  (22, 2, '蒜切末，干辣椒剪小段。', 2),
  (22, 3, '把生抽、醋、糖、香油和蒜末浇在黄瓜上，拌匀即可。想吃辣可以把干辣椒用热油略烫再倒上去。', 2);

-- 23. 凉拌木耳
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (23, '凉拌木耳', '凉菜', 'EASY', 20, 3, NULL, '口感脆嫩，酸辣蒜香，适合做晚饭的开胃凉菜。', '木耳一定要泡透并剪掉根部硬蒂。焯水时间不要长，否则不脆。调味汁提前兑好再拌。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (23, 'MAIN', '干木耳', 30.00, '克', b'0', '泡发后约 200 克', 0),
  (23, 'MAIN', '黄瓜', 1.00, '根', b'0', '可不放', 1),
  (23, 'SEASONING', '蒜', 4.00, '瓣', b'0', NULL, 2),
  (23, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 3),
  (23, 'SEASONING', '醋', 2.00, '勺', b'1', NULL, 4),
  (23, 'SEASONING', '香油', 1.00, '茶匙', b'1', NULL, 5),
  (23, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 6),
  (23, 'SEASONING', '糖', 3.00, '克', b'1', NULL, 7),
  (23, 'SEASONING', '干辣椒', 4.00, '个', b'1', NULL, 8),
  (23, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 9);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (23, 1, '木耳用冷水或温水泡 1 到 2 小时至完全涨开，剪去硬根，撕成小朵。黄瓜切丝或小片。', 8),
  (23, 2, '烧开水，下木耳焯 1 分钟，捞出过冷水沥干。', 3),
  (23, 3, '蒜切末，干辣椒剪段，葱切葱花。用生抽、醋、盐、糖和香油兑成汁。', 3),
  (23, 4, '木耳和黄瓜放盆里，倒入调味汁、蒜末、辣椒和葱花拌匀即可。', 2);

-- 24. 鸡蛋饼
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (24, '鸡蛋饼', '早餐', 'EASY', 15, 2, NULL, '面粉加鸡蛋摊成的软饼，可夹葱花、蔬菜或火腿，早餐很方便。', '面糊不要太稠，像酸奶的浓度最好摊。锅要预热后转中小火，焦了就火大了。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (24, 'MAIN', '面粉', 120.00, '克', b'0', NULL, 0),
  (24, 'MAIN', '鸡蛋', 2.00, '个', b'0', NULL, 1),
  (24, 'MAIN', '小葱', 3.00, '根', b'0', NULL, 2),
  (24, 'SEASONING', '水', 150.00, '毫升', b'0', NULL, 3),
  (24, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 4),
  (24, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 5);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (24, 1, '面粉放碗中，打入鸡蛋，慢慢加水搅拌成没有干粉的面糊，加盐和葱花再拌匀，静置 5 分钟。', 6),
  (24, 2, '平底锅刷薄油，中小火倒入一勺面糊，转动锅让它摊圆、厚度均匀。', 2),
  (24, 3, '底部定型、表面气泡减少后翻面，再煎约 1 分钟至两面金黄。重复摊完剩余面糊。', 6);

-- 25. 清炒时蔬
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (25, '清炒时蔬', '素菜', 'EASY', 10, 3, NULL, '用家里现成的青菜快速清炒，作为一顿饭里的素菜。', '菜要沥干再下锅，否则会出水变黄。先炒蒜再下菜，大火快炒，盐后放。不同蔬菜熟得有快有慢，茎部可以先下。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (25, 'MAIN', '青菜', 400.00, '克', b'0', '小白菜、油麦菜、生菜或上海青均可', 0),
  (25, 'SEASONING', '蒜', 3.00, '瓣', b'0', NULL, 1),
  (25, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 2),
  (25, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 3);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (25, 1, '青菜洗净沥干，大棵的把茎和叶分开。蒜切片。', 4),
  (25, 2, '锅里放油，爆香蒜片，先下茎部炒半分钟。', 1),
  (25, 3, '再下叶片，大火快速翻炒至变绿萎软，加盐翻匀即可出锅，不要盖盖焖。', 3);

-- 26. 西红柿牛腩
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (26, '西红柿牛腩', '炖煮', 'MEDIUM', 100, 4, NULL, '番茄把牛腩炖到软烂，汤汁酸香浓郁，很适合浇饭或配面条。', '牛腩一定要先焯水。番茄炒出沙后再下肉，颜色和酸香会更好。时间不够可用高压锅，上汽后约 25 分钟。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (26, 'MAIN', '牛腩', 500.00, '克', b'0', NULL, 0),
  (26, 'MAIN', '番茄', 3.00, '个', b'0', '约 400 克', 1),
  (26, 'MAIN', '土豆', 2.00, '个', b'0', '可不放，炖软后很吸汁', 2),
  (26, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 3),
  (26, 'SEASONING', '姜', 6.00, '片', b'1', NULL, 4),
  (26, 'SEASONING', '料酒', 2.00, '勺', b'1', NULL, 5),
  (26, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 6),
  (26, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 7),
  (26, 'SEASONING', '白糖', 8.00, '克', b'1', NULL, 8),
  (26, 'SEASONING', '八角', 1.00, '颗', b'1', NULL, 9),
  (26, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 10),
  (26, 'SEASONING', '热水', 800.00, '毫升', b'0', NULL, 11);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (26, 1, '牛腩切 3 厘米块，冷水下锅加料酒和姜片，煮开撇沫，焯 5 分钟后捞出冲洗。番茄切块，土豆切滚刀块。', 12),
  (26, 2, '锅里放油，先爆香葱段、剩余姜片和八角，下番茄中火炒出汁水，加白糖继续炒至番茄成沙。', 6),
  (26, 3, '下牛腩翻匀，加生抽和热水，水要没过肉。烧开后转小火加盖炖 60 分钟。', 60),
  (26, 4, '下土豆再炖 20 分钟，至牛腩软烂、土豆熟透，加盐调味，中火略收汁即可。', 20);

-- 27. 干煸豆角
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (27, '干煸豆角', '炒菜', 'MEDIUM', 25, 3, NULL, '豆角煸到起皱出香，再和肉末一起炒，比清炒更有味道。', '豆角一定要炒熟，不要吃到还发硬发涩的部分。家里油少可以用平底锅少油慢慢煸，或先蒸 3 分钟再下锅干煸。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (27, 'MAIN', '豆角', 400.00, '克', b'0', '豇豆或四季豆', 0),
  (27, 'MAIN', '猪肉末', 100.00, '克', b'0', NULL, 1),
  (27, 'SEASONING', '干辣椒', 4.00, '个', b'1', NULL, 2),
  (27, 'SEASONING', '蒜', 3.00, '瓣', b'0', NULL, 3),
  (27, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 4),
  (27, 'SEASONING', '老抽', 1.00, '茶匙', b'1', NULL, 5),
  (27, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 6),
  (27, 'SEASONING', '食用油', 3.00, '汤匙', b'1', NULL, 7),
  (27, 'SEASONING', '糖', 2.00, '克', b'1', NULL, 8);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (27, 1, '豆角洗净，掰成 5 厘米段，用厨房纸擦干水分。蒜切片，干辣椒剪段。', 5),
  (27, 2, '锅里放油，中火下豆角慢慢煸，不时翻动，至表皮起皱、部分发黄，大约 8 到 10 分钟，盛出。', 10),
  (27, 3, '锅里留底油，下肉末炒散至出油微黄，再下蒜片和干辣椒炒香。', 4),
  (27, 4, '倒回豆角，加生抽、老抽、糖和盐，快速翻匀即可。', 3);

-- 28. 蒸蛋羹
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (28, '蒸蛋羹', '孩子爱吃', 'EASY', 20, 2, NULL, '口感嫩滑的水蒸蛋，适合小孩和清淡口味。', '水和蛋的比例大约 1.5 到 2 倍，水要用温水。表面的浮沫要撇掉。蒸的时候盖一层保鲜膜或碟子，避免蒸汽水滴把表面砸出麻点。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (28, 'MAIN', '鸡蛋', 3.00, '个', b'0', NULL, 0),
  (28, 'SEASONING', '温水', 240.00, '毫升', b'0', NULL, 1),
  (28, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 2),
  (28, 'SEASONING', '香油', NULL, '滴', b'1', NULL, 3),
  (28, 'SEASONING', '生抽', 1.00, '茶匙', b'1', '出锅后淋', 4);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (28, 1, '鸡蛋打入碗中充分打散，加入温水和少许盐，再筛一遍到蒸碗里，撇去泡沫。', 5),
  (28, 2, '盖上保鲜膜并扎两个小孔，或盖一个扁平的碟子。', 1),
  (28, 3, '冷水或水开后下锅都可以：水开后中小火蒸 8 到 10 分钟，至筷子插入中间能站住、表面凝固。', 10),
  (28, 4, '取出后淋少许生抽和香油即可。喜欢可以再撒葱花或放几颗蒸熟的虾。', 1);

-- 29. 青菜豆腐汤
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (29, '青菜豆腐汤', '汤羹', 'EASY', 15, 3, NULL, '清淡的一锅汤，青菜和豆腐都很容易入味，晚饭很合适。', '豆腐可以先用淡盐水略焯，减少豆腥。青菜最后下，保持绿色。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (29, 'MAIN', '嫩豆腐', 300.00, '克', b'0', NULL, 0),
  (29, 'MAIN', '青菜', 200.00, '克', b'0', '小白菜或油菜', 1),
  (29, 'SEASONING', '姜', 3.00, '片', b'1', NULL, 2),
  (29, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 3),
  (29, 'SEASONING', '香油', 1.00, '茶匙', b'1', NULL, 4),
  (29, 'SEASONING', '水', 900.00, '毫升', b'0', NULL, 5),
  (29, 'SEASONING', '胡椒粉', NULL, '少许', b'1', NULL, 6);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (29, 1, '豆腐切小块，青菜洗净切段。', 3),
  (29, 2, '锅里放水和姜片烧开，下豆腐煮 3 分钟。', 4),
  (29, 3, '下青菜煮至变绿刚软，加盐、胡椒粉和香油即可，不要煮到菜发黄。', 3);

-- 30. 肉末蒸蛋
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (30, '肉末蒸蛋', '家常菜', 'EASY', 25, 3, NULL, '在嫩滑蒸蛋上铺一层炒香的肉末，比纯蒸蛋更有饱腹感。', '肉末先炒香再铺到蛋液上一起蒸，油脂和香味会渗进蛋里。蛋液同样要筛一遍，蒸出来才光滑。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (30, 'MAIN', '鸡蛋', 3.00, '个', b'0', NULL, 0),
  (30, 'MAIN', '猪肉末', 100.00, '克', b'0', NULL, 1),
  (30, 'SEASONING', '温水', 240.00, '毫升', b'0', NULL, 2),
  (30, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 3),
  (30, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 4),
  (30, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 5),
  (30, 'SEASONING', '姜', 2.00, '片', b'1', NULL, 6),
  (30, 'SEASONING', '食用油', 1.00, '勺', b'1', NULL, 7),
  (30, 'SEASONING', '料酒', 1.00, '茶匙', b'1', NULL, 8),
  (30, 'SEASONING', '香油', NULL, '滴', b'1', NULL, 9);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (30, 1, '鸡蛋打散，加温水和少许盐筛入碗中，撇沫。', 4),
  (30, 2, '锅里放少许油，下肉末和姜片炒散，加料酒和半勺生抽炒香，盛出铺在蛋液上。', 5),
  (30, 3, '盖上保鲜膜，水开后中小火蒸 10 到 12 分钟至凝固。', 12),
  (30, 4, '取出淋剩余生抽和香油，撒葱花即可。', 1);

-- 31. 葱花摊蛋
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (31, '葱花摊蛋', '早餐', 'EASY', 10, 2, NULL, '比普通煎蛋更蓬松，葱香明显，配粥或夹馒头都好。', '蛋液里加一小勺水或牛奶会更嫩。锅要热、油要够，倒下去才能迅速定型鼓起来。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (31, 'MAIN', '鸡蛋', 3.00, '个', b'0', NULL, 0),
  (31, 'MAIN', '小葱', 3.00, '根', b'0', NULL, 1),
  (31, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 2),
  (31, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 3),
  (31, 'SEASONING', '水', 1.00, '勺', b'0', NULL, 4);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (31, 1, '鸡蛋打散，加盐、一勺水和葱花充分打匀，至表面有细泡沫。', 2),
  (31, 2, '平底锅放油烧至微微冒烟，倒入蛋液，轻轻推动边缘，让四周也受热。', 2),
  (31, 3, '底部定型后对折或整张翻面，再煎十几秒即可出锅，不要煎老。', 2);

-- 32. 小葱拌豆腐
INSERT INTO public_dish (id, name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES (32, '小葱拌豆腐', '凉菜', 'EASY', 10, 3, NULL, '清清爽爽的一道凉菜，豆腐本身的味道加上葱香和酱油。', '用内酯豆腐或南豆腐口感更好。水要沥干，不然一拌就稀。喜欢香一点可以浇一勺热油到葱花上。', b'0', b'1', NULL, '2026-11-28 00:00:00.000000', '2026-11-28 00:00:00.000000');
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (32, 'MAIN', '嫩豆腐', 400.00, '克', b'0', NULL, 0),
  (32, 'MAIN', '小葱', 4.00, '根', b'0', NULL, 1),
  (32, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 2),
  (32, 'SEASONING', '香油', 1.00, '茶匙', b'1', NULL, 3),
  (32, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 4),
  (32, 'SEASONING', '蒜', 2.00, '瓣', b'0', '可不放', 5);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (32, 1, '豆腐取出放在盘中，轻轻压出多余水分，或用勺子挖成大块。', 3),
  (32, 2, '小葱切葱花，蒜切末，撒在豆腐上。', 2),
  (32, 3, '淋上生抽、少许盐和香油。喜欢更香，可以用一勺热油浇在葱花蒜末上再拌匀。', 2);

