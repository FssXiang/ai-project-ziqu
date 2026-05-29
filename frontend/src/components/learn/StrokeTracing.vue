<template>
  <div class="tracing">
    <GeometricPanda mood="idle" :size="100" />
    <div class="tracing__hint" v-if="!isComplete">用手指描一描这个字吧</div>
    <div class="tracing__canvas-wrapper">
      <canvas
        ref="canvasRef"
        :width="canvasSize" :height="canvasSize"
        @pointerdown="startDraw" @pointermove="draw"
        @pointerup="endDraw" @pointerleave="endDraw"
        class="tracing__canvas"
      ></canvas>
    </div>
    <div class="tracing__progress">
      <div class="tracing__bar">
        <div class="tracing__fill" :style="{ width: fillPercent + '%' }"></div>
      </div>
      <span class="tracing__percent" v-if="!isComplete">继续画~</span>
      <span class="tracing__percent tracing__percent--done" v-else>太棒了！✨</span>
    </div>
    <div class="tracing__actions">
      <button class="tracing__clear-btn" @click="clearCanvas">🔄 重画</button>
    </div>
    <NavButton
      v-if="isComplete"
      icon="→" variant="arrow" ariaLabel="继续"
      @click="$emit('done')"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, nextTick } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'

defineProps<{ character: string }>()
defineEmits<{ done: [] }>()

const canvasRef = ref<HTMLCanvasElement | null>(null)
const isDrawing = ref(false)
const fillPercent = ref(0)
const isComplete = ref(false)
const canvasSize = 280

function startDraw(e: PointerEvent) {
  isDrawing.value = true
  const pos = getCanvasPos(e)
  drawAt(pos.x, pos.y)
}

function draw(e: PointerEvent) {
  if (!isDrawing.value) return
  const pos = getCanvasPos(e)
  drawAt(pos.x, pos.y)
}

function endDraw() {
  isDrawing.value = false
  calculateFill()
}

function getCanvasPos(e: PointerEvent): { x: number; y: number } {
  const canvas = canvasRef.value!
  const rect = canvas.getBoundingClientRect()
  return {
    x: (e.clientX - rect.left) * (canvas.width / rect.width),
    y: (e.clientY - rect.top) * (canvas.height / rect.height),
  }
}

function drawAt(x: number, y: number) {
  const canvas = canvasRef.value!
  const ctx = canvas.getContext('2d')!
  ctx.beginPath()
  ctx.arc(x, y, 16, 0, Math.PI * 2)
  ctx.fillStyle = '#FF6B35'
  ctx.fill()
}

function clearCanvas() {
  const canvas = canvasRef.value!
  const ctx = canvas.getContext('2d')!
  ctx.clearRect(0, 0, canvas.width, canvas.height)
  fillPercent.value = 0
  isComplete.value = false
  drawTemplate(ctx)
}

function drawTemplate(ctx: CanvasRenderingContext2D) {
  ctx.font = '180px sans-serif'
  ctx.fillStyle = '#E0E0E0'
  ctx.textAlign = 'center'
  ctx.textBaseline = 'middle'
  ctx.fillText('一', canvasSize / 2, canvasSize / 2)
}

function calculateFill() {
  const canvas = canvasRef.value!
  const ctx = canvas.getContext('2d')!
  const imageData = ctx.getImageData(0, 0, canvas.width, canvas.height)
  const pixels = imageData.data
  let filledPixels = 0
  let totalPixels = 0

  const margin = 40
  for (let y = margin; y < canvas.height - margin; y++) {
    for (let x = margin; x < canvas.width - margin; x++) {
      const idx = (y * canvas.width + x) * 4
      totalPixels++
      if (pixels[idx + 3] > 0) filledPixels++
    }
  }

  fillPercent.value = totalPixels > 0 ? Math.round((filledPixels / totalPixels) * 100) : 0
  isComplete.value = fillPercent.value >= 25
}

onMounted(async () => {
  await nextTick()
  const canvas = canvasRef.value!
  const ctx = canvas.getContext('2d')!
  drawTemplate(ctx)
})
</script>

<style scoped>
.tracing {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  gap: 12px;
  padding: 20px;
}
.tracing__hint { font-size: 18px; color: #666; }
.tracing__canvas-wrapper {
  border: 3px dashed #CCC;
  border-radius: 16px;
  overflow: hidden;
  touch-action: none;
}
.tracing__canvas {
  display: block;
  background: white;
  cursor: crosshair;
}
.tracing__progress {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
  width: 280px;
}
.tracing__bar {
  width: 100%; height: 10px;
  background: #EEE; border-radius: 5px;
  overflow: hidden;
}
.tracing__fill {
  height: 100%;
  background: linear-gradient(90deg, #FF6B35, #FF8C42);
  border-radius: 5px;
  transition: width 0.3s;
}
.tracing__percent { font-size: 16px; color: #888; }
.tracing__percent--done { color: #4CAF50; font-weight: bold; }
.tracing__clear-btn {
  width: 64px; height: 64px;
  border-radius: 50%;
  border: 2px solid #DDD;
  background: white;
  font-size: 16px; cursor: pointer;
}
</style>
