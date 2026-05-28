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
