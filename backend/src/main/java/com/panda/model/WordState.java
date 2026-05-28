package com.panda.model;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Data
@Entity
@Table(name = "word_state")
public class WordState {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "word_id", nullable = false)
    private Long wordId;

    @Column(nullable = false, length = 20)
    private String status;

    @Column(name = "learn_score")
    private Integer learnScore;

    @Column(name = "use_score")
    private Integer useScore;

    @Column(name = "play_score")
    private Integer playScore;

    @Column(name = "last_practiced_at")
    private LocalDateTime lastPracticedAt;

    @Column(name = "practice_count")
    private Integer practiceCount;
}
