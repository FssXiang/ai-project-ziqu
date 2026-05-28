CREATE TABLE IF NOT EXISTS word (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    character_name VARCHAR(4) NOT NULL,
    pinyin VARCHAR(50) NOT NULL,
    difficulty INT DEFAULT 1,
    radical VARCHAR(10),
    stroke_order_json TEXT,
    evolution_images TEXT,
    word_groups TEXT,
    story_template TEXT,
    game_config VARCHAR(50) DEFAULT 'WHACK_MOLE'
);

CREATE TABLE IF NOT EXISTS word_state (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    word_id BIGINT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'NOT_LEARNED',
    learn_score INT DEFAULT 0,
    use_score INT DEFAULT 0,
    play_score INT DEFAULT 0,
    last_practiced_at TIMESTAMP NULL,
    practice_count INT DEFAULT 0,
    CONSTRAINT fk_word_state_word FOREIGN KEY (word_id) REFERENCES word(id)
);
