package com.panda.service;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.panda.model.Word;
import com.panda.model.WordState;
import com.panda.repository.WordRepository;
import com.panda.repository.WordStateRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.*;

@Service
@RequiredArgsConstructor
public class WordService {

    private final WordRepository wordRepository;
    private final WordStateRepository wordStateRepository;
    private final ObjectMapper objectMapper = new ObjectMapper();

    public Map<String, Object> getWordDetail(Long wordId) {
        Word word = wordRepository.findById(wordId)
                .orElseThrow(() -> new NoSuchElementException("Word not found: " + wordId));

        WordState state = wordStateRepository.findByWordId(wordId)
                .orElseGet(() -> createDefaultState(wordId));

        Map<String, Object> result = new HashMap<>();
        result.put("id", word.getId());
        result.put("characterName", word.getCharacterName());
        result.put("pinyin", word.getPinyin());
        result.put("difficulty", word.getDifficulty());
        result.put("radical", word.getRadical());
        result.put("strokeOrder", parseJson(word.getStrokeOrderJson()));
        result.put("evolutionImages", parseJson(word.getEvolutionImages()));
        result.put("wordGroups", parseJson(word.getWordGroups()));
        result.put("storyTemplate", word.getStoryTemplate());
        result.put("gameConfig", word.getGameConfig());
        result.put("state", Map.of(
                "status", state.getStatus(),
                "learnScore", state.getLearnScore(),
                "useScore", state.getUseScore(),
                "playScore", state.getPlayScore(),
                "lastPracticedAt", state.getLastPracticedAt(),
                "practiceCount", state.getPracticeCount()
        ));

        return result;
    }

    public WordState updateState(Long wordId, Map<String, Object> updates) {
        WordState state = wordStateRepository.findByWordId(wordId)
                .orElseGet(() -> createDefaultState(wordId));

        if (updates.containsKey("status")) {
            state.setStatus((String) updates.get("status"));
        }
        if (updates.containsKey("learnScore")) {
            state.setLearnScore((Integer) updates.get("learnScore"));
        }
        if (updates.containsKey("useScore")) {
            state.setUseScore((Integer) updates.get("useScore"));
        }
        if (updates.containsKey("playScore")) {
            state.setPlayScore((Integer) updates.get("playScore"));
        }
        state.setLastPracticedAt(LocalDateTime.now());
        state.setPracticeCount(state.getPracticeCount() + 1);

        return wordStateRepository.save(state);
    }

    private WordState createDefaultState(Long wordId) {
        WordState state = new WordState();
        state.setWordId(wordId);
        state.setStatus("NOT_LEARNED");
        state.setLearnScore(0);
        state.setUseScore(0);
        state.setPlayScore(0);
        state.setPracticeCount(0);
        return wordStateRepository.save(state);
    }

    public List<Map<String, Object>> getAllWords() {
        List<Word> words = wordRepository.findAll();
        List<Map<String, Object>> result = new ArrayList<>();
        for (Word word : words) {
            WordState state = wordStateRepository.findByWordId(word.getId())
                    .orElseGet(() -> createDefaultState(word.getId()));
            Map<String, Object> entry = new HashMap<>();
            entry.put("id", word.getId());
            entry.put("characterName", word.getCharacterName());
            entry.put("pinyin", word.getPinyin());
            entry.put("gameConfig", word.getGameConfig());
            entry.put("state", Map.of(
                    "status", state.getStatus(),
                    "learnScore", state.getLearnScore(),
                    "useScore", state.getUseScore(),
                    "playScore", state.getPlayScore(),
                    "practiceCount", state.getPracticeCount()
            ));
            result.add(entry);
        }
        return result;
    }

    private Object parseJson(String json) {
        if (json == null || json.isBlank()) return List.of();
        try {
            return objectMapper.readValue(json, new TypeReference<List<Object>>() {});
        } catch (Exception e) {
            return List.of();
        }
    }
}
