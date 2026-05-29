INSERT INTO word (id, character_name, pinyin, difficulty, radical, stroke_order_json, evolution_images, word_groups, story_template, game_config)
SELECT 1, '一', 'yī', 1, '一',
    '[{"number":1,"instruction":"从左到右画一横"}]',
    '["/images/evolution/yi_oracle.svg","/images/evolution/yi_pictograph.svg","/images/evolution/yi_modern.svg"]',
    '[{"word":"一个","imageUrl":"/images/wordgroups/yige.png"},{"word":"一天","imageUrl":"/images/wordgroups/yitian.png"},{"word":"一起","imageUrl":"/images/wordgroups/yiqi.png"}]',
    '小朋友们，什么东西数一数，第一个就是它？圆圆今天带你们认识汉字"一"！',
    'WHACK_MOLE'
WHERE NOT EXISTS (SELECT 1 FROM word WHERE id = 1);

INSERT INTO word_state (word_id, status, learn_score, use_score, play_score, practice_count)
SELECT 1, 'NOT_LEARNED', 0, 0, 0, 0
WHERE NOT EXISTS (SELECT 1 FROM word_state WHERE word_id = 1);

-- 二
INSERT INTO word (id, character_name, pinyin, difficulty, radical, stroke_order_json, evolution_images, word_groups, story_template, game_config)
SELECT 2, '二', 'èr', 1, '一',
    '[{"number":1,"instruction":"从上到下写一横"},{"number":2,"instruction":"在下面再写一横，比上面的长一点"}]',
    '["/images/evolution/er_oracle.svg","/images/evolution/er_pictograph.svg","/images/evolution/er_modern.svg"]',
    '[{"word":"二月","imageUrl":"/images/wordgroups/eryue.png"},{"word":"二十","imageUrl":"/images/wordgroups/ershi.png"},{"word":"第二","imageUrl":"/images/wordgroups/dier.png"}]',
    '小朋友们，一后面是什么？对了，是二！圆圆今天带你们认识汉字"二"！',
    'CARD_FLIP'
WHERE NOT EXISTS (SELECT 1 FROM word WHERE id = 2);
INSERT INTO word_state (word_id, status, learn_score, use_score, play_score, practice_count)
SELECT 2, 'NOT_LEARNED', 0, 0, 0, 0
WHERE NOT EXISTS (SELECT 1 FROM word_state WHERE word_id = 2);

-- 三
INSERT INTO word (id, character_name, pinyin, difficulty, radical, stroke_order_json, evolution_images, word_groups, story_template, game_config)
SELECT 3, '三', 'sān', 1, '一',
    '[{"number":1,"instruction":"写一横"},{"number":2,"instruction":"在下面写第二横"},{"number":3,"instruction":"再写第三横"}]',
    '["/images/evolution/san_oracle.svg","/images/evolution/san_pictograph.svg","/images/evolution/san_modern.svg"]',
    '[{"word":"三个","imageUrl":"/images/wordgroups/sange.png"},{"word":"三月","imageUrl":"/images/wordgroups/sanyue.png"},{"word":"三角形","imageUrl":"/images/wordgroups/sanjiaoxing.png"}]',
    '小朋友们，一二三，排排队！圆圆今天带你们认识汉字"三"！',
    'WHACK_MOLE'
WHERE NOT EXISTS (SELECT 1 FROM word WHERE id = 3);
INSERT INTO word_state (word_id, status, learn_score, use_score, play_score, practice_count)
SELECT 3, 'NOT_LEARNED', 0, 0, 0, 0
WHERE NOT EXISTS (SELECT 1 FROM word_state WHERE word_id = 3);

-- 大
INSERT INTO word (id, character_name, pinyin, difficulty, radical, stroke_order_json, evolution_images, word_groups, story_template, game_config)
SELECT 4, '大', 'dà', 1, '大',
    '[{"number":1,"instruction":"写一横"},{"number":2,"instruction":"从横的中间写一撇"},{"number":3,"instruction":"从交叉处写一捺"}]',
    '["/images/evolution/da_oracle.svg","/images/evolution/da_pictograph.svg","/images/evolution/da_modern.svg"]',
    '[{"word":"大人","imageUrl":"/images/wordgroups/daren.png"},{"word":"大象","imageUrl":"/images/wordgroups/daxiang.png"},{"word":"大小","imageUrl":"/images/wordgroups/daxiao.png"}]',
    '小朋友们，张开双臂是不是很大？古人画一个人张开手臂表示"大"！圆圆带你们认识汉字"大"！',
    'CARD_FLIP'
WHERE NOT EXISTS (SELECT 1 FROM word WHERE id = 4);
INSERT INTO word_state (word_id, status, learn_score, use_score, play_score, practice_count)
SELECT 4, 'NOT_LEARNED', 0, 0, 0, 0
WHERE NOT EXISTS (SELECT 1 FROM word_state WHERE word_id = 4);

-- 人
INSERT INTO word (id, character_name, pinyin, difficulty, radical, stroke_order_json, evolution_images, word_groups, story_template, game_config)
SELECT 5, '人', 'rén', 1, '人',
    '[{"number":1,"instruction":"从左上向右下写一撇"},{"number":2,"instruction":"从撇的中间向右下写一捺"}]',
    '["/images/evolution/ren_oracle.svg","/images/evolution/ren_pictograph.svg","/images/evolution/ren_modern.svg"]',
    '[{"word":"人们","imageUrl":"/images/wordgroups/renmen.png"},{"word":"好人","imageUrl":"/images/wordgroups/haoren.png"},{"word":"人生","imageUrl":"/images/wordgroups/rensheng.png"}]',
    '小朋友们，一个人走路的样子像不像"人"字？圆圆带你们认识汉字"人"！',
    'WHACK_MOLE'
WHERE NOT EXISTS (SELECT 1 FROM word WHERE id = 5);
INSERT INTO word_state (word_id, status, learn_score, use_score, play_score, practice_count)
SELECT 5, 'NOT_LEARNED', 0, 0, 0, 0
WHERE NOT EXISTS (SELECT 1 FROM word_state WHERE word_id = 5);

-- 天
INSERT INTO word (id, character_name, pinyin, difficulty, radical, stroke_order_json, evolution_images, word_groups, story_template, game_config)
SELECT 6, '天', 'tiān', 1, '一',
    '[{"number":1,"instruction":"写一横"},{"number":2,"instruction":"再写一横，比上面的长"},{"number":3,"instruction":"写一撇"},{"number":4,"instruction":"写一捺"}]',
    '["/images/evolution/tian_oracle.svg","/images/evolution/tian_pictograph.svg","/images/evolution/tian_modern.svg"]',
    '[{"word":"天空","imageUrl":"/images/wordgroups/tiankong.png"},{"word":"今天","imageUrl":"/images/wordgroups/jintian.png"},{"word":"天气","imageUrl":"/images/wordgroups/tianqi.png"}]',
    '小朋友们，头顶上大大的蓝蓝的就是天！圆圆带你们认识汉字"天"！',
    'CARD_FLIP'
WHERE NOT EXISTS (SELECT 1 FROM word WHERE id = 6);
INSERT INTO word_state (word_id, status, learn_score, use_score, play_score, practice_count)
SELECT 6, 'NOT_LEARNED', 0, 0, 0, 0
WHERE NOT EXISTS (SELECT 1 FROM word_state WHERE word_id = 6);
