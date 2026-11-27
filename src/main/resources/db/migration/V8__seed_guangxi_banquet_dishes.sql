-- 增补广西硬菜 12 道，写入公共菜谱。自行编写的家庭做法，不是从菜谱书或网站逐字摘录。
-- 不改 V1–V7。不指定主键，避免和已由管理员新增的公共菜谱主键冲突。

-- 1. 荔浦芋扣肉
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('荔浦芋扣肉', '蒸菜', 'HARD', 120, 4, NULL, '广西宴席上的招牌硬菜：带皮五花肉和荔浦芋片相间码好，蒸到软糯，翻盘后汤汁浓亮。', '尽量用荔浦芋，粉糯、不容易散。肉皮朝下码进碗里，蒸好再倒扣，形状才漂亮。蒸的时间要给足，筷子能轻松插入肉和芋头再出锅。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '五花肉', 600.00, '克', b'0', '带皮，整块', 0),
  (@pid, 'MAIN', '荔浦芋', 400.00, '克', b'0', '没有可用质量好的槟榔芋', 1),
  (@pid, 'SEASONING', '南乳', 2.00, '块', b'1', '即红腐乳，连一点腐乳汁', 2),
  (@pid, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 3),
  (@pid, 'SEASONING', '老抽', 1.00, '勺', b'1', NULL, 4),
  (@pid, 'SEASONING', '冰糖', 15.00, '克', b'1', NULL, 5),
  (@pid, 'SEASONING', '料酒', 2.00, '勺', b'1', NULL, 6),
  (@pid, 'SEASONING', '姜', 6.00, '片', b'1', NULL, 7),
  (@pid, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 8),
  (@pid, 'SEASONING', '八角', 1.00, '颗', b'1', NULL, 9),
  (@pid, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 10);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '五花肉整块冷水下锅，加几片姜、一勺料酒和葱段，煮开后撇沫，再煮 15 分钟至刚熟，捞出晾凉。荔浦芋去皮，切成约 1 厘米厚的大片。', 20),
  (@pid, 2, '肉皮擦干，用少许老抽抹匀。锅里放油，皮朝下煎至上色微焦，取出冷却后切成与芋片差不多宽的厚片。', 10),
  (@pid, 3, '南乳压碎，加生抽、剩余老抽、冰糖、料酒和一勺温水调成酱汁。芋片可在锅里略煎一面，更容易定型、也更香。', 8),
  (@pid, 4, '取一个深碗，肉片和芋片相间立着码紧，肉皮朝下。倒入酱汁，放入剩余姜片和八角。', 5),
  (@pid, 5, '盖上碟或包一层保鲜膜并扎孔，上锅大火蒸 70 到 80 分钟，至肉和芋头都软糯。', 75),
  (@pid, 6, '取出沥出汤汁，将碗倒扣到深盘里。汤汁入锅略收浓后浇在扣肉上即可上桌。', 5);

-- 2. 南宁柠檬鸭
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('南宁柠檬鸭', '炖煮', 'MEDIUM', 60, 4, NULL, '南宁有名的酸香鸭：酸柠檬的香气和微苦回甘包住鸭肉，家里做一份足够一桌下饭。', '正宗味道靠的是广西酸柠檬（咸柠檬），酸香比新鲜柠檬更浓。买不到时，可用 1 个新鲜柠檬切片，再加 1 勺白醋和少许糖，味道会淡一些，但也能做出酸香。鸭皮先煸出油，会更香、也不那么腻。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '鸭肉', 1000.00, '克', b'0', '约半只，切块', 0),
  (@pid, 'MAIN', '酸柠檬', 3.00, '个', b'0', '广西咸柠檬，切片', 1),
  (@pid, 'SEASONING', '姜', 8.00, '片', b'1', NULL, 2),
  (@pid, 'SEASONING', '蒜', 8.00, '瓣', b'0', NULL, 3),
  (@pid, 'SEASONING', '红椒', 2.00, '个', b'0', '切斜段', 4),
  (@pid, 'SEASONING', '青椒', 1.00, '个', b'0', NULL, 5),
  (@pid, 'SEASONING', '料酒', 2.00, '勺', b'1', NULL, 6),
  (@pid, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 7),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 8),
  (@pid, 'SEASONING', '冰糖', 8.00, '克', b'1', NULL, 9),
  (@pid, 'SEASONING', '食用油', 1.00, '汤匙', b'1', '鸭本身会出油，少放', 10),
  (@pid, 'SEASONING', '水', 250.00, '毫升', b'0', NULL, 11);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '鸭肉切块，冷水下锅加料酒和两片姜，煮开撇沫，焯 3 分钟捞出沥干。酸柠檬洗净切片，姜蒜拍破，青红椒切段。', 12),
  (@pid, 2, '锅里放少许油，下鸭块中火煸至皮面收缩、出油，把多余的油盛出一些。', 8),
  (@pid, 3, '下姜片、蒜瓣炒香，再下酸柠檬片略炒，让香味出来。', 3),
  (@pid, 4, '沿锅边淋生抽，加冰糖和热水，水大约到鸭块的三分之二。烧开后转中小火焖 25 到 30 分钟。', 30),
  (@pid, 5, '下青红椒段再焖 3 分钟，加盐调味，转中火收汁至汤汁能裹住鸭块即可。喜欢更酸可再挤一点柠檬汁。', 6);

-- 3. 阳朔啤酒鱼
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('阳朔啤酒鱼', '炖煮', 'MEDIUM', 45, 4, NULL, '阳朔有名的啤酒焖鱼：鱼肉鲜嫩，汤汁带着啤酒的香和番茄的酸甜，配米饭很合适。', '家里用草鱼或鲈鱼都可以，鱼要新鲜。啤酒选普通的即可，不要用无醇啤酒。鱼先两面煎上色再焖，不容易破、也更香。汤汁不要收得太干，剩下的可以浇饭。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '草鱼', 1.00, '条', b'0', '约 1000 克，也可改用鲈鱼', 0),
  (@pid, 'MAIN', '啤酒', 1.00, '罐', b'0', '约 330 毫升普通啤酒', 1),
  (@pid, 'MAIN', '番茄', 2.00, '个', b'0', NULL, 2),
  (@pid, 'SEASONING', '青椒', 1.00, '个', b'0', NULL, 3),
  (@pid, 'SEASONING', '红椒', 1.00, '个', b'0', NULL, 4),
  (@pid, 'SEASONING', '姜', 6.00, '片', b'1', NULL, 5),
  (@pid, 'SEASONING', '蒜', 6.00, '瓣', b'0', NULL, 6),
  (@pid, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 7),
  (@pid, 'SEASONING', '豆豉', 1.00, '勺', b'1', '可不放', 8),
  (@pid, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 9),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 10),
  (@pid, 'SEASONING', '食用油', 3.00, '汤匙', b'1', NULL, 11),
  (@pid, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 12);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '鱼收拾干净，两面划几刀，用料酒、少许盐和两片姜腌 10 分钟。番茄切块，青红椒切段，蒜拍破，葱切段。', 12),
  (@pid, 2, '锅里放油烧热，下鱼煎至两面金黄，小心翻面，煎好盛出。', 8),
  (@pid, 3, '留底油，爆香姜片、蒜瓣和豆豉，下番茄块炒出汁。', 4),
  (@pid, 4, '把鱼放回锅中，倒入啤酒，加生抽，大火烧开后转中小火焖 12 到 15 分钟。', 15),
  (@pid, 5, '下青红椒和葱段再焖 2 分钟，加盐调味，汤汁略收即可连汤一起上桌。', 4);

-- 4. 梧州纸包鸡
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('梧州纸包鸡', '煎炸', 'MEDIUM', 50, 4, NULL, '梧州传统名菜：鸡肉腌入味后用纸包起来烹熟，打开时香气很足。家里用烘焙纸就能做。', '传统会用油纸包裹再下油炸。家里更适合用烘焙纸包好，放烤箱 200 度烤 20 分钟，或平底锅中小火两面煎，更安全也少油。没有沙姜可用姜末加一点白胡椒代替，香味会略有不同。包的时候要尽量封严，以免汁水漏出。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '鸡腿肉', 600.00, '克', b'0', '带皮切块，也可用半只鸡', 0),
  (@pid, 'SEASONING', '沙姜粉', 1.00, '勺', b'1', '或新鲜沙姜拍蓉', 1),
  (@pid, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 2),
  (@pid, 'SEASONING', '蚝油', 1.00, '勺', b'1', NULL, 3),
  (@pid, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 4),
  (@pid, 'SEASONING', '白糖', 5.00, '克', b'1', NULL, 5),
  (@pid, 'SEASONING', '香油', 1.00, '茶匙', b'1', NULL, 6),
  (@pid, 'SEASONING', '芝麻', 1.00, '勺', b'1', NULL, 7),
  (@pid, 'SEASONING', '姜', 4.00, '片', b'1', NULL, 8),
  (@pid, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 9),
  (@pid, 'SEASONING', '盐', NULL, '少许', b'1', NULL, 10);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '鸡腿肉切成约 4 厘米的块，加沙姜粉、生抽、蚝油、料酒、白糖、香油、少许盐、姜片和葱段抓匀，腌 20 分钟。', 20),
  (@pid, 2, '取烘焙纸裁成方形，每张放 3 到 4 块鸡肉，撒一点芝麻，折紧包成小包，开口摺好。', 8),
  (@pid, 3, '平底锅刷薄油，中小火放下纸包，盖盖煎约 8 分钟，翻面再煎 6 到 8 分钟，至鸡肉熟透。若用烤箱，预热 200 度，烤 18 到 22 分钟。', 18),
  (@pid, 4, '取出稍等一分钟再打开，避免热气烫手，趁热上桌。', 2);

-- 5. 全州醋血鸭
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('全州醋血鸭', '热菜', 'MEDIUM', 50, 4, NULL, '桂林全州的硬菜：醋香和姜蒜很浓，鸭血滑嫩，是这道菜的标志。', '新鲜鸭血在菜市场或卖鸭的摊档比较好买，买回来用清水轻轻漂一下，切块后备用。如果实在买不到，可以先把醋鸭做好，只是少了这道菜最特别的部分，不要用猪血随便替代，味道差得比较远。鸭血要在出锅前轻轻推开，不要久煮，否则会老、发渣。醋用米醋或酿造食醋，沿锅边淋，香气更足。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '鸭肉', 800.00, '克', b'0', '切小块', 0),
  (@pid, 'MAIN', '鸭血', 300.00, '克', b'0', '新鲜鸭血，切块', 1),
  (@pid, 'SEASONING', '米醋', 4.00, '勺', b'1', NULL, 2),
  (@pid, 'SEASONING', '姜', 10.00, '片', b'1', '多一些才压得住腥', 3),
  (@pid, 'SEASONING', '蒜', 8.00, '瓣', b'0', NULL, 4),
  (@pid, 'SEASONING', '干辣椒', 8.00, '个', b'1', NULL, 5),
  (@pid, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 6),
  (@pid, 'SEASONING', '料酒', 2.00, '勺', b'1', NULL, 7),
  (@pid, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 8),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 9),
  (@pid, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 10),
  (@pid, 'SEASONING', '水', 150.00, '毫升', b'0', NULL, 11);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '鸭肉切块，冷水下锅加料酒和几片姜，煮开撇沫，焯 3 分钟捞出沥干。鸭血用清水轻轻漂净，切成约 3 厘米的块，备用。姜蒜切片，干辣椒剪段，葱切段。', 12),
  (@pid, 2, '锅里放油，下鸭块中火煸出油、表面微黄。', 8),
  (@pid, 3, '下姜片、蒜片和干辣椒炒香，沿锅边淋入一半米醋，迅速翻匀。', 3),
  (@pid, 4, '加生抽和清水，烧开后中小火焖 15 到 20 分钟，至鸭肉熟软。', 20),
  (@pid, 5, '转中火，再淋剩余的醋，把鸭血轻轻推入，推匀后煮 1 到 2 分钟至血块刚刚定型，加盐和葱段即可出锅，不要再大力翻炒。', 3);

-- 6. 酿豆腐
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('酿豆腐', '炖煮', 'MEDIUM', 45, 4, NULL, '桂东南宴席常客：豆腐里酿上肉馅，先煎后焖，外香里嫩，汤汁可以拌饭。', '要用稍老、能站住的豆腐，内酯豆腐太嫩容易破。酿的时候不要塞太满，两边留一点空，煎的时候才不容易裂。先煎再焖，豆腐成形、馅也更香。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '老豆腐', 400.00, '克', b'0', '北豆腐，切厚块', 0),
  (@pid, 'MAIN', '猪肉末', 200.00, '克', b'0', '肥瘦相间更好', 1),
  (@pid, 'SEASONING', '鸡蛋', 1.00, '个', b'0', '馅里加一点，更嫩', 2),
  (@pid, 'SEASONING', '淀粉', 1.00, '勺', b'1', NULL, 3),
  (@pid, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 4),
  (@pid, 'SEASONING', '蚝油', 1.00, '勺', b'1', NULL, 5),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 6),
  (@pid, 'SEASONING', '姜', 4.00, '片', b'1', NULL, 7),
  (@pid, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 8),
  (@pid, 'SEASONING', '蒜', 3.00, '瓣', b'0', NULL, 9),
  (@pid, 'SEASONING', '食用油', 3.00, '汤匙', b'1', NULL, 10),
  (@pid, 'SEASONING', '水', 200.00, '毫升', b'0', NULL, 11),
  (@pid, 'SEASONING', '胡椒粉', NULL, '少许', b'1', NULL, 12);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '猪肉末加半勺生抽、少许盐、胡椒粉、半个打散的鸡蛋、半勺淀粉和葱花，朝一个方向搅拌上劲。豆腐切成约 2 厘米厚的三角形或长块，侧面中开一刀但不要切断，成口袋状。', 10),
  (@pid, 2, '把肉馅轻轻酿进豆腐夹层，表面可薄薄蘸一点淀粉，帮助定型。', 8),
  (@pid, 3, '锅里放油，把酿豆腐煎至两面金黄，小心翻面，盛出。', 8),
  (@pid, 4, '留底油，爆香姜片和蒜片，加剩余生抽、蚝油和清水烧开，把豆腐排回锅中。', 3),
  (@pid, 5, '中小火焖 8 到 10 分钟入味，可勾薄芡，撒葱花即可。', 10);

-- 7. 酿三宝
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('酿三宝', '炖煮', 'MEDIUM', 55, 4, NULL, '豆腐、茄子和辣椒都酿上同样的肉馅，先煎后焖，比单做酿豆腐更丰盛，也是宴席上常见的做法。', '三样里茄子最吸油，可以先用少许盐抓一下再擦干，或每片只刷薄油来煎。辣椒选稍粗的青椒或尖椒，去籽后好酿。三种料一起焖时，先下略生的茄子，豆腐和辣椒不要焖到塌掉。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '老豆腐', 200.00, '克', b'0', NULL, 0),
  (@pid, 'MAIN', '茄子', 2.00, '根', b'0', '约 300 克', 1),
  (@pid, 'MAIN', '青椒', 4.00, '个', b'0', '选稍粗的，或用尖椒', 2),
  (@pid, 'MAIN', '猪肉末', 250.00, '克', b'0', NULL, 3),
  (@pid, 'SEASONING', '鸡蛋', 1.00, '个', b'0', NULL, 4),
  (@pid, 'SEASONING', '淀粉', 1.00, '勺', b'1', NULL, 5),
  (@pid, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 6),
  (@pid, 'SEASONING', '蚝油', 1.00, '勺', b'1', NULL, 7),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 8),
  (@pid, 'SEASONING', '姜', 4.00, '片', b'1', NULL, 9),
  (@pid, 'SEASONING', '蒜', 4.00, '瓣', b'0', NULL, 10),
  (@pid, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 11),
  (@pid, 'SEASONING', '食用油', 4.00, '汤匙', b'1', NULL, 12),
  (@pid, 'SEASONING', '水', 250.00, '毫升', b'0', NULL, 13);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '肉末加半勺生抽、少许盐、半个鸡蛋、半勺淀粉和葱花搅拌上劲，分成三份备用。豆腐切厚块并侧面开口；茄子斜切成厚片或短段，中间剖开但不切断；青椒去蒂去籽成筒状。', 12),
  (@pid, 2, '分别把馅酿进豆腐、茄子和青椒，开口处可蘸一点淀粉封口。', 10),
  (@pid, 3, '锅里放油，先煎茄子至两面变软微黄，再煎豆腐和青椒至表面上色，分批进行，煎好盛出。', 12),
  (@pid, 4, '留底油爆香姜蒜，加剩余生抽、蚝油和清水烧开，先下茄子焖 3 分钟，再下豆腐和青椒一起焖 6 到 8 分钟。', 12),
  (@pid, 5, '汤汁略收或勾薄芡，撒葱花即可。喜欢更亮可加几滴香油。', 3);

-- 8. 茶油焖鸭
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('茶油焖鸭', '炖煮', 'MEDIUM', 75, 4, NULL, '桂北家常硬菜：用茶油慢焖鸭块，香气清、肉质软烂，味道比普通油焖更有层次。', '茶油是这道菜的关键，桂北茶油店或较大的超市能买到。实在没有可用菜籽油，但香气会差一截。茶油耐热，先把姜和鸭煸香再焖。鸭皮多的话，煸出的油可以盛出一些，免得太腻。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '鸭肉', 1000.00, '克', b'0', '约半只，切块', 0),
  (@pid, 'SEASONING', '茶油', 3.00, '汤匙', b'0', '山茶油', 1),
  (@pid, 'SEASONING', '姜', 10.00, '片', b'1', NULL, 2),
  (@pid, 'SEASONING', '蒜', 6.00, '瓣', b'0', NULL, 3),
  (@pid, 'SEASONING', '八角', 2.00, '颗', b'1', NULL, 4),
  (@pid, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 5),
  (@pid, 'SEASONING', '老抽', 1.00, '茶匙', b'1', NULL, 6),
  (@pid, 'SEASONING', '料酒', 2.00, '勺', b'1', NULL, 7),
  (@pid, 'SEASONING', '冰糖', 10.00, '克', b'1', NULL, 8),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 9),
  (@pid, 'SEASONING', '水', 400.00, '毫升', b'0', NULL, 10);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '鸭肉切块，冷水下锅加料酒和几片姜，煮开撇沫，焯 3 分钟后捞出沥干。', 10),
  (@pid, 2, '锅里放茶油，下姜片、蒜瓣和八角小火煸香，再下鸭块中火煸至表面微黄、出油。', 10),
  (@pid, 3, '沿锅边淋生抽和老抽，加冰糖翻匀上色，倒入热水，水大约没过鸭块。', 3),
  (@pid, 4, '烧开后转小火加盖焖 45 到 50 分钟，至筷子能轻松插入。', 50),
  (@pid, 5, '加盐调味，转中火收汁至浓稠能挂在鸭块上即可。', 5);

-- 9. 粉利烧肉
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('粉利烧肉', '炖煮', 'MEDIUM', 50, 4, NULL, '五花肉和粉利一起烧，粉利吸满肉汁，软糯有咬劲，是广西很有特色的一道硬菜。', '粉利是用大米做成的条状米制品，广西菜市场或部分电商能买到。如果买不到，可用切片的年糕或云南饵块代替，口感接近，也一样吸汁。粉利先用温水泡软再下锅，不要焖太久，以免糊成一坨。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '五花肉', 400.00, '克', b'0', '切厚片', 0),
  (@pid, 'MAIN', '粉利', 400.00, '克', b'0', '切厚片或斜段', 1),
  (@pid, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 2),
  (@pid, 'SEASONING', '老抽', 1.00, '勺', b'1', NULL, 3),
  (@pid, 'SEASONING', '冰糖', 15.00, '克', b'1', NULL, 4),
  (@pid, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 5),
  (@pid, 'SEASONING', '姜', 5.00, '片', b'1', NULL, 6),
  (@pid, 'SEASONING', '葱', 2.00, '根', b'0', NULL, 7),
  (@pid, 'SEASONING', '食用油', 1.00, '勺', b'1', NULL, 8),
  (@pid, 'SEASONING', '水', 300.00, '毫升', b'0', NULL, 9);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '粉利切厚片或斜段，用温水浸泡 15 分钟，沥干。五花肉切厚片。', 15),
  (@pid, 2, '锅里放少许油，下五花肉中小火煸至出油、边缘微黄，下姜片炒香。', 8),
  (@pid, 3, '加料酒、生抽、老抽和冰糖炒匀上色，倒入热水，烧开后中小火焖 15 分钟。', 15),
  (@pid, 4, '下粉利轻轻推动，继续焖 8 到 10 分钟，让粉利吸汁、变软但不散。', 10),
  (@pid, 5, '加葱段，转中火略收汁即可。粉利很吸盐，最后再尝一下咸淡。', 3);

-- 10. 白果炖老鸭
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('白果炖老鸭', '汤羹', 'MEDIUM', 120, 4, NULL, '桂林一带常做的炖品：老鸭汤清甜，白果粉糯，当硬菜或汤菜上桌都合适。', '白果一定要煮熟再吃，生的或半生会让人不舒服；一次不要吃太多，大人每餐大约 8 到 10 颗就够，小孩和老人更要少吃。新鲜白果要去壳去衣，罐头白果也要再炖一段时间。老鸭先焯水，小火慢炖，汤才会清。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '老鸭', 1000.00, '克', b'0', '约半只，切块', 0),
  (@pid, 'MAIN', '白果', 80.00, '克', b'0', '约 40 颗，去壳去衣', 1),
  (@pid, 'SEASONING', '姜', 8.00, '片', b'1', NULL, 2),
  (@pid, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 3),
  (@pid, 'SEASONING', '料酒', 2.00, '勺', b'1', NULL, 4),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 5),
  (@pid, 'SEASONING', '红枣', 6.00, '颗', b'1', '可不放', 6),
  (@pid, 'SEASONING', '水', 1800.00, '毫升', b'0', NULL, 7);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '老鸭切块，冷水下锅加料酒和几片姜，煮开后撇去浮沫，焯 5 分钟捞出冲洗。白果去壳，用开水烫一下搓掉外衣，剥去芽心（苦味主要在这里）。', 15),
  (@pid, 2, '砂锅或深锅倒入清水，下鸭块、剩余姜片、葱段和红枣，大火烧开再转小火。', 5),
  (@pid, 3, '下白果，加盖小火炖 90 到 100 分钟，至鸭肉软烂、白果熟透粉糯。', 95),
  (@pid, 4, '出锅前加盐调味，拣出葱段。汤和鸭、白果一起上桌。', 3);

-- 11. 酸笋焖鸭
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('酸笋焖鸭', '炖煮', 'MEDIUM', 60, 4, NULL, '柳州风味的酸笋焖鸭：酸笋的酸香把鸭肉的油腻压住，汤汁很下饭。', '酸笋是这道菜的灵魂，柳州菜市场或卖螺蛳粉配料的地方都能买到。太酸可先用清水漂一遍，或在锅里先干煸去一点酸气。没有整袋酸笋时，可用螺蛳粉配菜里的酸笋，用量根据酸度调整。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '鸭肉', 800.00, '克', b'0', '切块', 0),
  (@pid, 'MAIN', '酸笋', 200.00, '克', b'0', '切段或切丝', 1),
  (@pid, 'SEASONING', '姜', 8.00, '片', b'1', NULL, 2),
  (@pid, 'SEASONING', '蒜', 6.00, '瓣', b'0', NULL, 3),
  (@pid, 'SEASONING', '小米辣', 6.00, '个', b'0', '或干辣椒，按口味增减', 4),
  (@pid, 'SEASONING', '生抽', 1.00, '勺', b'1', NULL, 5),
  (@pid, 'SEASONING', '料酒', 2.00, '勺', b'1', NULL, 6),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 7),
  (@pid, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 8),
  (@pid, 'SEASONING', '水', 300.00, '毫升', b'0', NULL, 9);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '鸭肉切块，冷水下锅加料酒和两片姜，煮开撇沫，焯 3 分钟捞出。酸笋切段，若很酸可用清水漂 2 分钟后挤干。姜蒜切片，小米辣剪口。', 12),
  (@pid, 2, '锅里放油，下鸭块煸至出油微黄，盛出备用。', 8),
  (@pid, 3, '留底油，下姜、蒜和小米辣炒香，再下酸笋中火煸 2 到 3 分钟，炒出酸香。', 4),
  (@pid, 4, '倒回鸭块，加生抽和热水，烧开后转中小火焖 25 到 30 分钟。', 30),
  (@pid, 5, '加盐调味，转中火收汁，让酸笋和汤汁裹在鸭块上即可。', 4);

-- 12. 荔浦芋焖鸡
INSERT INTO public_dish (name, category, difficulty, duration_minutes, default_servings, cover_url, description, tips, nutrition_override, active, created_by, created_at, updated_at) VALUES ('荔浦芋焖鸡', '炖煮', 'MEDIUM', 50, 4, NULL, '比扣肉更日常的做法：鸡肉和荔浦芋一起焖，芋头粉糯、吸满鸡汁，步骤也更简单。', '芋头切块后可以先在锅里略煎一下再焖，不容易烂成泥，也更香。鸡用腿肉或半只鸡都可以，胸肉容易老，不太建议单独用。焖的后半段少翻动，以免芋头散开。', b'0', b'1', NULL, '2026-11-28 01:20:00.000000', '2026-11-28 01:20:00.000000');
SET @pid = LAST_INSERT_ID();
INSERT INTO public_dish_ingredient (public_dish_id, kind, name, amount, unit, staple, note, sort_order) VALUES
  (@pid, 'MAIN', '鸡腿', 700.00, '克', b'0', '切块，也可用半只鸡', 0),
  (@pid, 'MAIN', '荔浦芋', 400.00, '克', b'0', '切滚刀块', 1),
  (@pid, 'SEASONING', '姜', 6.00, '片', b'1', NULL, 2),
  (@pid, 'SEASONING', '蒜', 4.00, '瓣', b'0', NULL, 3),
  (@pid, 'SEASONING', '生抽', 2.00, '勺', b'1', NULL, 4),
  (@pid, 'SEASONING', '蚝油', 1.00, '勺', b'1', NULL, 5),
  (@pid, 'SEASONING', '料酒', 1.00, '勺', b'1', NULL, 6),
  (@pid, 'SEASONING', '盐', NULL, '适量', b'1', NULL, 7),
  (@pid, 'SEASONING', '食用油', 2.00, '汤匙', b'1', NULL, 8),
  (@pid, 'SEASONING', '水', 300.00, '毫升', b'0', NULL, 9),
  (@pid, 'SEASONING', '葱', 1.00, '根', b'0', NULL, 10);
INSERT INTO public_dish_step (public_dish_id, step_no, content, duration_minutes) VALUES
  (@pid, 1, '鸡腿切块，加料酒、少许生抽抓匀腌 10 分钟。荔浦芋去皮切滚刀块，姜蒜切片。', 12),
  (@pid, 2, '锅里放油，下鸡块煎至表面微黄，盛出。再用底油把芋块略煎两面，盛出。', 8),
  (@pid, 3, '留底油爆香姜蒜，倒回鸡块，加剩余生抽和蚝油炒匀，倒入热水。', 3),
  (@pid, 4, '烧开后下芋块，转中小火加盖焖 20 到 25 分钟，至鸡肉熟透、芋头粉糯但还保持块形。', 25),
  (@pid, 5, '加盐调味，转中火略收汁，撒葱段即可。', 3);

