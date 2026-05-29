<template>
  <div class="home">
    <div class="home__header">
      <GeometricPanda mood="wave" :size="140" />
    </div>

    <div v-if="loading" class="home__status">
      <GeometricPanda mood="idle" :size="100" />
    </div>

    <div v-else-if="error" class="home__status">
      <GeometricPanda mood="tilt" :size="100" />
      <button class="home__retry" @click="loadWords">🔄</button>
    </div>

    <div v-else class="home__grid">
      <button
        v-for="word in words" :key="word.id"
        class="home__card"
        @click="selectWord(word.id)"
      >
        <span class="home__char">{{ word.characterName }}</span>
        <span class="home__stars">{{ starDisplay(word.state) }}</span>
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { fetchAllWords, type WordSummaryResponse } from '../services/api'
import GeometricPanda from '../components/GeometricPanda.vue'

const router = useRouter()
const words = ref<WordSummaryResponse[]>([])
const loading = ref(true)
const error = ref(false)

async function loadWords() {
  loading.value = true
  error.value = false
  try {
    words.value = await fetchAllWords()
  } catch {
    words.value = mockWords()
    error.value = false
  }
  loading.value = false
}

function mockWords(): WordSummaryResponse[] {
  return [
    { id: 1, characterName: '一', pinyin: 'yī', gameConfig: 'WHACK_MOLE', state: { status: 'NOT_LEARNED', learnScore: 0, useScore: 0, playScore: 0, practiceCount: 0 } },
    { id: 2, characterName: '二', pinyin: 'èr', gameConfig: 'CARD_FLIP', state: { status: 'NOT_LEARNED', learnScore: 0, useScore: 0, playScore: 0, practiceCount: 0 } },
    { id: 3, characterName: '三', pinyin: 'sān', gameConfig: 'WHACK_MOLE', state: { status: 'NOT_LEARNED', learnScore: 0, useScore: 0, playScore: 0, practiceCount: 0 } },
    { id: 4, characterName: '大', pinyin: 'dà', gameConfig: 'CARD_FLIP', state: { status: 'NOT_LEARNED', learnScore: 0, useScore: 0, playScore: 0, practiceCount: 0 } },
    { id: 5, characterName: '人', pinyin: 'rén', gameConfig: 'WHACK_MOLE', state: { status: 'NOT_LEARNED', learnScore: 0, useScore: 0, playScore: 0, practiceCount: 0 } },
    { id: 6, characterName: '天', pinyin: 'tiān', gameConfig: 'CARD_FLIP', state: { status: 'NOT_LEARNED', learnScore: 0, useScore: 0, playScore: 0, practiceCount: 0 } },
  ]
}

function starDisplay(state: WordSummaryResponse['state']): string {
  const total = state.learnScore + state.useScore + state.playScore
  if (state.status === 'MASTERED' || total >= 8) return '⭐⭐⭐'
  if (state.status === 'LEARNING' || total >= 1) return '⭐⭐'
  return '🐼'
}

function selectWord(id: number) {
  router.push({ name: 'learn', params: { wordId: id } })
}

onMounted(() => loadWords())
</script>

<style scoped>
.home {
  height: 100%;
  display: flex;
  flex-direction: column;
  align-items: center;
  background: #FFF8E7;
  padding: 20px;
  overflow-y: auto;
  -webkit-overflow-scrolling: touch;
}
.home__header {
  padding: 20px 0;
}
.home__status {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  flex: 1;
  gap: 16px;
}
.home__retry {
  font-size: 40px;
  background: none;
  border: 2px solid #FF6B35;
  border-radius: 50%;
  width: 72px;
  height: 72px;
  cursor: pointer;
}
.home__grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  max-width: 420px;
  width: 100%;
  padding: 16px;
}
.home__card {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 8px;
  aspect-ratio: 1;
  border: 3px solid #FF6B35;
  border-radius: 20px;
  background: white;
  cursor: pointer;
  transition: transform 0.2s, box-shadow 0.2s;
  box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  min-height: 100px;
  -webkit-tap-highlight-color: transparent;
}
.home__card:active {
  transform: scale(0.92);
  box-shadow: 0 2px 6px rgba(0,0,0,0.1);
}
.home__char {
  font-size: 48px;
  font-weight: bold;
  color: #FF6B35;
  line-height: 1;
  user-select: none;
}
.home__stars {
  font-size: 22px;
  line-height: 1;
  user-select: none;
}
</style>
