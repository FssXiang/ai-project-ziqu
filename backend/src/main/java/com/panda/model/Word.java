package com.panda.model;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "word")
public class Word {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "character_name", nullable = false, length = 4)
    private String characterName;

    @Column(nullable = false, length = 50)
    private String pinyin;

    private Integer difficulty;

    @Column(length = 10)
    private String radical;

    @Column(name = "stroke_order_json", columnDefinition = "TEXT")
    private String strokeOrderJson;

    @Column(name = "evolution_images", columnDefinition = "TEXT")
    private String evolutionImages;

    @Column(name = "word_groups", columnDefinition = "TEXT")
    private String wordGroups;

    @Column(name = "story_template", columnDefinition = "TEXT")
    private String storyTemplate;

    @Column(name = "game_config", length = 50)
    private String gameConfig;
}
