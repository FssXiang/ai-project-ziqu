<template>
  <div class="story-intro">
    <GeometricPanda mood="wave" :size="160" />
    <div class="story-bubble" @click="replay">
      <p class="story-text">{{ story }}</p>
      <span class="replay-hint">🔊</span>
    </div>
    <NavButton
      icon="→"
      variant="arrow"
      ariaLabel="继续"
      @click="$emit('done')"
    />
  </div>
</template>

<script setup lang="ts">
import { onMounted } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'
import { useAudio } from '../../composables/useAudio'

const props = defineProps<{ story: string }>()
defineEmits<{ done: [] }>()

const { speak } = useAudio()

function replay() { speak(props.story) }

onMounted(() => {
  setTimeout(() => speak(props.story), 500)
})
</script>

<style scoped>
.story-intro {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  gap: 24px;
  padding: 20px;
}
.story-bubble {
  position: relative;
  background: white;
  border-radius: 24px;
  padding: 20px 28px;
  max-width: 320px;
  cursor: pointer;
  box-shadow: 0 2px 12px rgba(0,0,0,0.08);
  transition: transform 0.2s;
}
.story-bubble:active { transform: scale(0.97); }
.story-text {
  font-size: 22px;
  color: #333;
  line-height: 1.6;
  margin: 0;
}
.replay-hint {
  position: absolute;
  top: 8px;
  right: 12px;
  font-size: 18px;
  opacity: 0.5;
}
</style>
