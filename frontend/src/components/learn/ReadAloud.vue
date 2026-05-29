<template>
  <div class="read-aloud">
    <GeometricPanda mood="idle" :size="140" />
    <div class="read-aloud__char" @click="replay">{{ character }}</div>
    <div class="read-aloud__pinyin" @click="replay">{{ pinyin }}</div>
    <div class="read-aloud__hint">👆 点一点听发音</div>
    <div class="read-aloud__prompt" v-if="hasListened">
      <div class="read-aloud__mic-icon">🎤</div>
      <div class="read-aloud__prompt-text">轮到你了，大声读出来！</div>
    </div>
    <NavButton
      v-if="hasListened"
      icon="→" variant="arrow" ariaLabel="继续"
      @click="$emit('done')"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'
import { useAudio } from '../../composables/useAudio'

const props = defineProps<{ character: string; pinyin: string }>()
defineEmits<{ done: [] }>()

const { speak } = useAudio()
const hasListened = ref(false)

function replay() {
  speak(props.character + '，' + props.pinyin).then(() => { hasListened.value = true })
}

onMounted(() => { setTimeout(() => replay(), 500) })
</script>

<style scoped>
.read-aloud {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  gap: 16px;
  padding: 20px;
}
.read-aloud__char {
  font-size: 120px; font-weight: bold;
  color: #FF6B35;
  cursor: pointer; user-select: none;
  transition: transform 0.2s; line-height: 1.2;
}
.read-aloud__char:active { transform: scale(1.1); }
.read-aloud__pinyin { font-size: 32px; color: #888; cursor: pointer; user-select: none; }
.read-aloud__hint { font-size: 16px; color: #BBB; }
.read-aloud__prompt {
  display: flex; flex-direction: column;
  align-items: center; gap: 8px;
  animation: fadeIn 0.5s ease;
}
.read-aloud__mic-icon { font-size: 48px; animation: pulse 1.5s ease-in-out infinite; }
.read-aloud__prompt-text { font-size: 18px; color: #4CAF50; }
@keyframes pulse {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.2); }
}
@keyframes fadeIn {
  from { opacity: 0; } to { opacity: 1; }
}
</style>
