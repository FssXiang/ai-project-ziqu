<template>
  <div class="find-char" :style="{ background: sceneColor }">
    <GeometricPanda mood="idle" :size="80" />
    <div class="find-char__prompt" @click="replayPrompt">
      <span class="find-char__target">{{ targetChar }}</span>在哪里？
    </div>
    <div class="find-char__scene">
      <div
        v-for="(char, i) in shuffledChars" :key="i"
        :class="[
          'find-char__card',
          { 'find-char__card--correct': foundIndex === i, 'find-char__card--wrong': wrongIndex === i },
        ]"
        :style="cardPositions[i]"
        @click="selectChar(i, char)"
      >{{ char }}</div>
    </div>
    <NavButton
      v-if="foundIndex !== null"
      icon="→" variant="arrow" ariaLabel="继续"
      @click="$emit('done')"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'
import { useAudio } from '../../composables/useAudio'

const props = defineProps<{ targetChar: string; scene: 'home' | 'park' | 'supermarket' }>()
defineEmits<{ done: [] }>()

const { speak } = useAudio()
const foundIndex = ref<number | null>(null)
const wrongIndex = ref<number | null>(null)

const distractors = ['大', '天', '人', '日', '口']
const shuffledChars = computed(() => {
  const chars = [props.targetChar, ...distractors.slice(0, 5)]
  return chars.sort(() => Math.random() - 0.5)
})

const sceneColor = computed(() => {
  const colors: Record<string, string> = { home: '#FFF3E0', park: '#E8F5E9', supermarket: '#E3F2FD' }
  return colors[props.scene] || '#FFF8E7'
})

const cardPositions = computed(() =>
  shuffledChars.value.map((_, i) => {
    const cols = 3
    return {
      left: `${10 + (i % cols) * 30}%`,
      top: `${10 + Math.floor(i / cols) * 35}%`,
      transform: `rotate(${(Math.random() - 0.5) * 15}deg)`,
    }
  })
)

function selectChar(index: number, char: string) {
  if (foundIndex.value !== null) return
  if (char === props.targetChar) {
    foundIndex.value = index
    speak('太棒了！你找到了！')
  } else {
    wrongIndex.value = index
    setTimeout(() => { wrongIndex.value = null }, 600)
  }
}

function replayPrompt() {
  speak('找一找' + props.targetChar + '在哪里？')
}

onMounted(() => { setTimeout(() => replayPrompt(), 500) })
</script>

<style scoped>
.find-char {
  display: flex; flex-direction: column;
  align-items: center; height: 100%;
  padding: 20px; gap: 8px;
  position: relative; transition: background 0.3s;
}
.find-char__prompt {
  font-size: 22px; color: #333; cursor: pointer;
  padding: 8px 16px;
  background: rgba(255,255,255,0.8); border-radius: 12px;
}
.find-char__target { font-size: 32px; font-weight: bold; color: #FF6B35; }
.find-char__scene { flex: 1; width: 100%; position: relative; min-height: 240px; }
.find-char__card {
  position: absolute;
  width: 72px; height: 72px;
  background: white; border-radius: 16px;
  display: flex; align-items: center; justify-content: center;
  font-size: 36px; font-weight: bold; cursor: pointer;
  box-shadow: 0 3px 10px rgba(0,0,0,0.1);
  transition: transform 0.3s, box-shadow 0.3s;
  user-select: none;
}
.find-char__card:active { transform: scale(0.9) !important; }
.find-char__card--correct {
  transform: scale(1.3) !important;
  box-shadow: 0 0 20px rgba(76,175,80,0.5);
  border: 3px solid #4CAF50; z-index: 10;
}
.find-char__card--wrong { animation: shake 0.5s ease; }
@keyframes shake {
  0%, 100% { transform: translateX(0); }
  25% { transform: translateX(-8px); }
  75% { transform: translateX(8px); }
}
</style>
