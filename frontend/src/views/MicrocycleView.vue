<template>
  <div class="microcycle">
    <div v-if="loading" class="microcycle__loading">
      <GeometricPanda mood="idle" :size="160" />
      <p>圆圆正在准备...</p>
    </div>

    <div v-else-if="error" class="microcycle__error">
      <GeometricPanda mood="tilt" :size="160" />
      <p>哎呀，出错了</p>
      <button class="retry-btn" @click="loadWord">🔄 重试</button>
    </div>

    <template v-else-if="wordData">
      <div class="microcycle__progress">
        <div class="microcycle__step-name">{{ store.stepName }}</div>
        <div class="microcycle__dots">
          <span
            v-for="(_, i) in 10" :key="i"
            :class="['dot', { 'dot--done': i < store.currentStepIndex, 'dot--current': i === store.currentStepIndex }]"
          ></span>
        </div>
      </div>

      <StoryIntro
        v-if="store.currentStep === 'story'"
        :story="wordData.storyTemplate" @done="advance"
      />
      <EvolutionAnimation
        v-else-if="store.currentStep === 'evolution'"
        :character="wordData.characterName" :images="wordData.evolutionImages" @done="advance"
      />
      <ReadAloud
        v-else-if="store.currentStep === 'read-aloud'"
        :character="wordData.characterName" :pinyin="wordData.pinyin" @done="advance"
      />
      <StrokeTracing
        v-else-if="store.currentStep === 'tracing'"
        :character="wordData.characterName" @done="advance"
      />
      <WordGrouping
        v-else-if="store.currentStep === 'grouping'"
        :wordGroups="wordData.wordGroups" @done="advance"
      />
      <FindCharacter
        v-else-if="store.currentStep === 'find-character'"
        :targetChar="wordData.characterName" scene="home" @done="advance"
      />
      <SentenceFill
        v-else-if="store.currentStep === 'sentence-fill'"
        :sentenceTemplate="'我有___个苹果'"
        :correctChar="wordData.characterName"
        :distractors="['大', '天']" @done="advance"
      />
      <VoiceOutput
        v-else-if="store.currentStep === 'voice-output'"
        :character="wordData.characterName"
        :demoSentence="'我学会了' + wordData.characterName + '字！'" @done="advance"
      />
      <WhackMole
        v-else-if="store.currentStep === 'play-game' && wordData.gameConfig === 'WHACK_MOLE'"
        :targetChar="wordData.characterName" @done="advance"
      />
      <CardFlip
        v-else-if="store.currentStep === 'play-game' && wordData.gameConfig === 'CARD_FLIP'"
        :targetChar="wordData.characterName"
        :pairs="[{ char: wordData.characterName, image: '🍎' }, { char: '二', image: '🍌' }, { char: '三', image: '🍊' }]"
        @done="advance"
      />
      <div v-else-if="store.currentStep === 'complete'" class="microcycle__complete">
        <GeometricPanda mood="bounce" :size="180" />
        <h2 class="microcycle__complete-title">学习完成！</h2>
        <div class="microcycle__complete-char">{{ wordData.characterName }}</div>
        <div class="microcycle__complete-stars">⭐⭐⭐</div>
        <button class="restart-btn" @click="restart">🔄 再来一次</button>
      </div>
    </template>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watch } from 'vue'
import { useRoute } from 'vue-router'
import { useLearningStore } from '../stores/learning'
import { fetchWord, updateWordState } from '../services/api'
import GeometricPanda from '../components/GeometricPanda.vue'
import StoryIntro from '../components/learn/StoryIntro.vue'
import EvolutionAnimation from '../components/learn/EvolutionAnimation.vue'
import ReadAloud from '../components/learn/ReadAloud.vue'
import StrokeTracing from '../components/learn/StrokeTracing.vue'
import WordGrouping from '../components/learn/WordGrouping.vue'
import FindCharacter from '../components/use/FindCharacter.vue'
import SentenceFill from '../components/use/SentenceFill.vue'
import VoiceOutput from '../components/use/VoiceOutput.vue'
import WhackMole from '../components/play/WhackMole.vue'
import CardFlip from '../components/play/CardFlip.vue'
import type { WordDetailResponse } from '../services/api'

const route = useRoute()
const store = useLearningStore()
const wordData = ref<WordDetailResponse | null>(null)
const loading = ref(true)
const error = ref(false)

async function loadWord() {
  loading.value = true; error.value = false
  try {
    wordData.value = await fetchWord(store.wordId)
  } catch {
    wordData.value = {
      id: 1, characterName: '一', pinyin: 'yī', difficulty: 1, radical: '一',
      strokeOrder: [{ number: 1, instruction: '从左到右画一横' }],
      evolutionImages: [
        '/images/evolution/yi_oracle.svg',
        '/images/evolution/yi_pictograph.svg',
        '/images/evolution/yi_modern.svg',
      ],
      wordGroups: [
        { word: '一个', imageUrl: '/images/wordgroups/yige.png' },
        { word: '一天', imageUrl: '/images/wordgroups/yitian.png' },
        { word: '一起', imageUrl: '/images/wordgroups/yiqi.png' },
      ],
      storyTemplate: '小朋友们，什么东西数一数，第一个就是它？圆圆今天带你们认识汉字"一"！',
      gameConfig: 'WHACK_MOLE',
      state: { status: 'NOT_LEARNED', learnScore: 0, useScore: 0, playScore: 0, lastPracticedAt: null, practiceCount: 0 },
    }
  }
  loading.value = false
}

function advance() {
  store.nextStep()
  if (store.currentStep === 'complete') {
    updateWordState(store.wordId, { status: 'MASTERED', learnScore: 5 }).catch(() => {})
  }
}

function restart() { store.reset() }

function initFromRoute() {
  store.setWordId(Number(route.params.wordId))
  store.reset()
  loadWord()
}

onMounted(() => { initFromRoute() })

watch(() => route.params.wordId, () => { initFromRoute() })
</script>

<style scoped>
.microcycle {
  height: 100%; display: flex; flex-direction: column;
  background: #FFF8E7;
  overflow-y: auto;
  -webkit-overflow-scrolling: touch;
}
.microcycle__loading, .microcycle__error {
  display: flex; flex-direction: column;
  align-items: center; justify-content: center;
  height: 100%; gap: 16px; font-size: 18px; color: #666;
}
.retry-btn, .restart-btn {
  padding: 12px 28px; border-radius: 24px;
  border: 2px solid #FF6B35; background: white;
  font-size: 18px; cursor: pointer; color: #FF6B35;
}
.microcycle__progress {
  display: flex; flex-direction: column;
  align-items: center; gap: 8px;
  padding: 12px 20px 4px; flex-shrink: 0;
}
.microcycle__step-name { font-size: 16px; color: #FF6B35; font-weight: bold; }
.microcycle__dots { display: flex; gap: 6px; }
.dot { width: 8px; height: 8px; border-radius: 50%; background: #DDD; transition: background 0.3s; }
.dot--done { background: #4CAF50; }
.dot--current { background: #FF6B35; transform: scale(1.4); }
.microcycle__complete {
  display: flex; flex-direction: column;
  align-items: center; justify-content: center;
  height: 100%; gap: 16px;
}
.microcycle__complete-title { font-size: 28px; color: #FF6B35; }
.microcycle__complete-char { font-size: 96px; font-weight: bold; color: #FF6B35; animation: bounce 0.6s ease 3; }
.microcycle__complete-stars { font-size: 40px; }
@keyframes bounce {
  0%, 100% { transform: translateY(0); }
  30% { transform: translateY(-20px); }
  50% { transform: translateY(0); }
  70% { transform: translateY(-10px); }
}
</style>
