package com.panda.controller;

import com.panda.model.WordState;
import com.panda.service.WordService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/words")
@RequiredArgsConstructor
@CrossOrigin(origins = "*")
public class WordController {

    private final WordService wordService;

    @GetMapping
    public List<Map<String, Object>> getAllWords() {
        return wordService.getAllWords();
    }

    @GetMapping("/{id}")
    public Map<String, Object> getWord(@PathVariable Long id) {
        return wordService.getWordDetail(id);
    }

    @PutMapping("/{id}/state")
    public WordState updateState(@PathVariable Long id, @RequestBody Map<String, Object> updates) {
        return wordService.updateState(id, updates);
    }
}
