<template>
  <div class="whack-mole">
    <GeometricPanda mood="bounce" :size="80" />
    <div class="whack-mole__header">
      <span class="whack-mole__timer">⏱ {{ timeLeft }}s</span>
      <span class="whack-mole__score">⭐ {{ score }}</span>
    </div>
    <div class="whack-mole__grid">
      <div v-for="(hole, i) in holes" :key="i" class="whack-mole__hole" @click="whack(i)">
        <div
          v-if="hole.visible"
          :class="['whack-mole__mole', { 'whack-mole__mole--target': hole.isTarget, 'whack-mole__mole--hit': hole.hit }]"
        >{{ hole.char }}</div>
      </div>
    </div>
    <NavButton v-if="timeLeft === 0" icon="→" variant="arrow" ariaLabel="继续" @click="$emit('done')" />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'
import { useAudio } from '../../composables/useAudio'

defineProps<{ targetChar: string }>()
defineEmits<{ done: [] }>()

const { speak } = useAudio()
const timeLeft = ref(30)
const score = ref(0)
let timer: ReturnType<typeof setInterval> | null = null

interface Hole { char: string; visible: boolean; isTarget: boolean; hit: boolean }

const distractors = ['大', '天', '人', '日', '口', '山', '水', '火']
const holes = ref<Hole[]>([])

function generateHoles() {
  const result: Hole[] = []
  const positions = Array.from({ length: 9 }, (_, i) => i)
  const targetPositions = positions.sort(() => Math.random() - 0.5).slice(0, 3)
  const distractorChars = distractors.sort(() => Math.random() - 0.5).slice(0, 6)

  for (let i = 0; i < 9; i++) {
    result.push({
      char: targetPositions.includes(i) ? '一' : (distractorChars.pop() || '大'),
      visible: true,
      isTarget: targetPositions.includes(i),
      hit: false,
    })
  }
  return result
}

function whack(index: number) {
  if (timeLeft.value === 0) return
  const hole = holes.value[index]
  if (!hole.visible || hole.hit) return
  hole.hit = true

  if (hole.isTarget) {
    score.value++
    speak('真棒！')
  }

  setTimeout(() => {
    hole.visible = false
    setTimeout(() => {
      if (timeLeft.value > 0) {
        hole.hit = false
        hole.visible = true
        if (!hole.isTarget) {
          hole.char = distractors[Math.floor(Math.random() * distractors.length)]
        }
      }
    }, 400)
  }, 200)
}

onMounted(() => {
  holes.value = generateHoles()
  speak('打地鼠！找到一字！')
  timer = setInterval(() => {
    timeLeft.value--
    if (timeLeft.value <= 0) {
      clearInterval(timer!); timer = null
      holes.value.forEach((h) => (h.visible = false))
      speak('游戏结束！你得到了' + score.value + '颗星星！')
    }
  }, 1000)
})

onUnmounted(() => { if (timer) clearInterval(timer) })
</script>

<style scoped>
.whack-mole {
  display: flex; flex-direction: column;
  align-items: center; height: 100%;
  padding: 16px; gap: 8px;
}
.whack-mole__header { display: flex; gap: 24px; font-size: 20px; }
.whack-mole__timer { color: #FF6B35; }
.whack-mole__score { color: #FFD700; }
.whack-mole__grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 10px; width: 300px;
}
.whack-mole__hole {
  width: 90px; height: 90px;
  background: #8D6E63; border-radius: 50%;
  display: flex; align-items: center; justify-content: center;
  cursor: pointer; position: relative; overflow: hidden;
}
.whack-mole__mole {
  width: 70px; height: 70px;
  background: #A1887F; border-radius: 50%;
  display: flex; align-items: center; justify-content: center;
  font-size: 28px; font-weight: bold; color: white;
  animation: popUp 0.2s ease; user-select: none;
}
.whack-mole__mole--target {
  background: #FF6B35;
  box-shadow: 0 0 12px rgba(255,107,53,0.5);
}
.whack-mole__mole--hit { animation: hitMole 0.3s ease forwards; }
@keyframes popUp {
  from { transform: translateY(70px); }
  to { transform: translateY(0); }
}
@keyframes hitMole {
  0% { transform: scale(1); }
  50% { transform: scale(1.3); }
  100% { transform: scale(0); }
}
</style>
