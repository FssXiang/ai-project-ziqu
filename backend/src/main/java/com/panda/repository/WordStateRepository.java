package com.panda.repository;

import com.panda.model.WordState;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface WordStateRepository extends JpaRepository<WordState, Long> {
    Optional<WordState> findByWordId(Long wordId);
}
