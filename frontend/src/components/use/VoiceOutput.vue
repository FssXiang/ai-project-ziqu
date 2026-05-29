<template>
  <div class="voice-output">
    <GeometricPanda mood="wave" :size="140" />
    <div class="voice-output__demo" @click="replayDemo">
      <div class="voice-output__bubble">圆圆说：{{ demoSentence }}</div>
      <span class="voice-output__replay">🔊 再听一次</span>
    </div>
    <div class="voice-output__prompt">
      <div class="voice-output__mic-icon">🎤</div>
      <p>你也来说一句带"{{ character }}"的句子吧！</p>
    </div>
    <div v-if="isRecording" class="voice-output__recording">
      <div class="voice-output__rec-dot"></div>正在录音...
    </div>
    <audio v-if="recordedAudio" :src="recordedAudio" controls class="voice-output__audio" />
    <div class="voice-output__actions">
      <button v-if="!isRecording && !recordedAudio" class="voice-output__record-btn" @click="startRecording">⏺️ 录音</button>
      <button v-if="isRecording" class="voice-output__stop-btn" @click="stopRecording">⏹️ 停止</button>
      <button v-if="recordedAudio && !isRecording" class="voice-output__record-btn" @click="startRecording">🔄 重录</button>
    </div>
    <NavButton icon="→" variant="arrow" ariaLabel="继续" @click="$emit('done')" />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'
import { useAudio } from '../../composables/useAudio'

const props = defineProps<{ character: string; demoSentence: string }>()
defineEmits<{ done: [] }>()

const { speak } = useAudio()
const isRecording = ref(false)
const recordedAudio = ref<string | null>(null)
let mediaRecorder: MediaRecorder | null = null
let chunks: Blob[] = []

function replayDemo() { speak(props.demoSentence) }

async function startRecording() {
  try {
    const stream = await navigator.mediaDevices.getUserMedia({ audio: true })
    mediaRecorder = new MediaRecorder(stream)
    chunks = []
    mediaRecorder.ondataavailable = (e) => { if (e.data.size > 0) chunks.push(e.data) }
    mediaRecorder.onstop = () => {
      const blob = new Blob(chunks, { type: 'audio/webm' })
      recordedAudio.value = URL.createObjectURL(blob)
      stream.getTracks().forEach((t) => t.stop())
    }
    mediaRecorder.start()
    isRecording.value = true
  } catch {
    speak('录音功能暂时不可用，没关系，继续吧！')
  }
}

function stopRecording() {
  mediaRecorder?.stop()
  isRecording.value = false
}

onMounted(() => { setTimeout(() => replayDemo(), 500) })
</script>

<style scoped>
.voice-output {
  display: flex; flex-direction: column;
  align-items: center; justify-content: center;
  height: 100%; gap: 16px; padding: 20px;
}
.voice-output__demo { text-align: center; cursor: pointer; }
.voice-output__bubble {
  background: white; border-radius: 16px;
  padding: 14px 20px; font-size: 20px; color: #333;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}
.voice-output__replay { font-size: 14px; color: #AAA; }
.voice-output__prompt { text-align: center; color: #666; font-size: 18px; }
.voice-output__mic-icon { font-size: 40px; margin-bottom: 8px; }
.voice-output__recording {
  display: flex; align-items: center; gap: 8px;
  color: #F44336; font-size: 18px;
}
.voice-output__rec-dot {
  width: 14px; height: 14px; border-radius: 50%;
  background: #F44336;
  animation: blink 0.8s ease-in-out infinite;
}
.voice-output__audio { max-width: 280px; }
.voice-output__actions { display: flex; gap: 12px; }
.voice-output__record-btn, .voice-output__stop-btn {
  padding: 12px 24px; border-radius: 24px;
  border: 2px solid #FF6B35; background: white;
  font-size: 18px; cursor: pointer; color: #FF6B35;
}
@keyframes blink {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.3; }
}
</style>
