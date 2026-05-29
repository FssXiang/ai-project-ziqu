<template>
  <div class="card-flip">
    <GeometricPanda mood="idle" :size="80" />
    <div class="card-flip__hint">翻牌子，找配对的字和图片！</div>
    <div class="card-flip__grid">
      <div
        v-for="(card, i) in cards" :key="i"
        :class="['card-flip__card', { 'card-flip__card--flipped': card.flipped || card.matched, 'card-flip__card--matched': card.matched }]"
        @click="flipCard(i)"
      >
        <div class="card-flip__inner">
          <div class="card-flip__front">🐼</div>
          <div class="card-flip__back">
            <span v-if="card.type === 'char'" class="card-flip__char">{{ card.content }}</span>
            <span v-else class="card-flip__image">{{ card.content }}</span>
          </div>
        </div>
      </div>
    </div>
    <div class="card-flip__pairs">已配对: {{ matchedPairs }} / 3</div>
    <NavButton v-if="matchedPairs === 3" icon="→" variant="arrow" ariaLabel="继续" @click="$emit('done')" />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'
import { useAudio } from '../../composables/useAudio'

defineProps<{ targetChar: string; pairs: { char: string; image: string }[] }>()
defineEmits<{ done: [] }>()

const { speak } = useAudio()

interface Card {
  type: 'char' | 'image'; content: string; pairId: number
  flipped: boolean; matched: boolean
}

const pairData = [
  { char: '一', image: '🍎' },
  { char: '二', image: '🍌' },
  { char: '三', image: '🍊' },
]

const cards = ref<Card[]>(buildCards())
const flippedCards = ref<number[]>([])
const matchedPairs = ref(0)
const isChecking = ref(false)

function buildCards(): Card[] {
  const result: Card[] = []
  pairData.forEach((pair, id) => {
    result.push({ type: 'char', content: pair.char, pairId: id, flipped: false, matched: false })
    result.push({ type: 'image', content: pair.image, pairId: id, flipped: false, matched: false })
  })
  return result.sort(() => Math.random() - 0.5)
}

function flipCard(index: number) {
  const card = cards.value[index]
  if (card.flipped || card.matched || isChecking.value) return
  if (flippedCards.value.length >= 2) return

  card.flipped = true
  flippedCards.value.push(index)

  if (flippedCards.value.length === 2) {
    isChecking.value = true
    const [first, second] = flippedCards.value
    const card1 = cards.value[first]
    const card2 = cards.value[second]

    if (card1.pairId === card2.pairId && card1.type !== card2.type) {
      setTimeout(() => {
        card1.matched = true; card2.matched = true
        matchedPairs.value++
        flippedCards.value = []; isChecking.value = false
        speak('配对成功！')
        if (matchedPairs.value === 3) speak('全部配对完成！太厉害了！')
      }, 500)
    } else {
      setTimeout(() => {
        card1.flipped = false; card2.flipped = false
        flippedCards.value = []; isChecking.value = false
      }, 800)
    }
  }
}
</script>

<style scoped>
.card-flip {
  display: flex; flex-direction: column;
  align-items: center; justify-content: center;
  height: 100%; gap: 12px; padding: 16px;
}
.card-flip__hint { font-size: 18px; color: #666; }
.card-flip__grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 10px;
}
.card-flip__card { width: 90px; height: 110px; perspective: 600px; cursor: pointer; }
.card-flip__inner {
  position: relative; width: 100%; height: 100%;
  transition: transform 0.5s; transform-style: preserve-3d;
}
.card-flip__card--flipped .card-flip__inner { transform: rotateY(180deg); }
.card-flip__card--matched { visibility: hidden; }
.card-flip__front, .card-flip__back {
  position: absolute; width: 100%; height: 100%;
  backface-visibility: hidden; border-radius: 16px;
  display: flex; align-items: center; justify-content: center;
}
.card-flip__front {
  background: linear-gradient(135deg, #FF6B35, #FF8C42);
  font-size: 36px;
}
.card-flip__back {
  background: white; transform: rotateY(180deg);
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}
.card-flip__char { font-size: 40px; font-weight: bold; color: #FF6B35; }
.card-flip__image { font-size: 36px; }
.card-flip__pairs { font-size: 18px; color: #4CAF50; }
</style>
