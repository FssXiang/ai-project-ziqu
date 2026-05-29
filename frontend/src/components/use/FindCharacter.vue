<template>
  <div class="find-char" :style="{ background: sceneColor }">
    <GeometricPanda mood="idle" :size="80" />
    <div class="find-char__prompt" @click="replayPrompt">
      <span class="find-char__target">{{ targetChar }}</span>在哪里？
    </div>
    <div class="find-char__scene" :class="`find-char__scene--${scene}`">
      <div class="scene-elements">
        <template v-if="scene === 'home'">
          <div class="scene-house"><div class="scene-roof"></div><div class="scene-door"></div></div>
          <div class="scene-sun"></div>
          <div class="scene-cloud"></div>
        </template>
        <template v-else-if="scene === 'park'">
          <div class="scene-tree scene-tree--1"><div class="scene-trunk"></div></div>
          <div class="scene-tree scene-tree--2"><div class="scene-trunk"></div></div>
          <div class="scene-sun"></div>
          <div class="scene-grass"></div>
        </template>
        <template v-else-if="scene === 'supermarket'">
          <div class="scene-building"><div class="scene-window" v-for="i in 4" :key="i"></div></div>
          <div class="scene-cloud"></div>
        </template>
      </div>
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
.find-char__scene { flex: 1; width: 100%; position: relative; min-height: 240px; overflow: hidden; }
.scene-elements { position: absolute; inset: 0; pointer-events: none; }

.scene-house {
  position: absolute; bottom: 30px; left: 20px;
  width: 60px; height: 50px;
  background: #FFCC80; border-radius: 4px;
}
.scene-roof {
  position: absolute; top: -25px; left: -8px;
  width: 0; height: 0;
  border-left: 38px solid transparent;
  border-right: 38px solid transparent;
  border-bottom: 28px solid #E57373;
}
.scene-door {
  position: absolute; bottom: 0; left: 20px;
  width: 18px; height: 28px;
  background: #8D6E63; border-radius: 3px 3px 0 0;
}

.scene-sun {
  position: absolute; top: 15px; right: 30px;
  width: 40px; height: 40px;
  background: #FFD54F; border-radius: 50%;
  box-shadow: 0 0 16px rgba(255,213,79,0.6);
}

.scene-cloud {
  position: absolute; top: 20px; left: 40px;
  width: 50px; height: 22px;
  background: rgba(255,255,255,0.7); border-radius: 22px;
}
.scene-cloud::after {
  content: ''; position: absolute;
  top: -12px; left: 12px;
  width: 26px; height: 26px;
  background: rgba(255,255,255,0.7); border-radius: 50%;
}

.scene-tree {
  position: absolute; bottom: 30px;
  width: 50px; height: 50px;
  background: #81C784; border-radius: 50%;
}
.scene-tree--1 { left: 20px; }
.scene-tree--2 { right: 20px; width: 40px; height: 40px; }
.scene-trunk {
  position: absolute; bottom: -20px; left: 50%;
  transform: translateX(-50%);
  width: 12px; height: 24px;
  background: #8D6E63; border-radius: 3px;
}

.scene-grass {
  position: absolute; bottom: 0; left: 0; right: 0;
  height: 18px;
  background: linear-gradient(to top, #A5D6A7, transparent);
}

.scene-building {
  position: absolute; bottom: 20px; left: 50%;
  transform: translateX(-50%);
  width: 100px; height: 70px;
  background: #90CAF9; border-radius: 6px;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 8px; padding: 10px;
}
.scene-window {
  background: #E3F2FD; border-radius: 3px;
  border: 2px solid #64B5F6;
}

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
