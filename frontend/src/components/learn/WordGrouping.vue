<template>
  <div class="grouping">
    <GeometricPanda mood="idle" :size="100" />
    <div class="grouping__hint">点一点图片听发音</div>
    <div class="grouping__cards">
      <div
        v-for="(group, i) in wordGroups" :key="i"
        :class="['grouping__card', { 'grouping__card--played': played[i] }]"
        @click="playGroup(i, group.word)"
      >
        <div class="grouping__card-image">
          <span class="grouping__card-char">{{ group.word }}</span>
        </div>
      </div>
    </div>
    <NavButton icon="→" variant="arrow" ariaLabel="继续" @click="$emit('done')" />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'
import { useAudio } from '../../composables/useAudio'

defineProps<{ wordGroups: { word: string; imageUrl: string }[] }>()
defineEmits<{ done: [] }>()

const { speak } = useAudio()
const played = ref<boolean[]>([])

function playGroup(index: number, word: string) {
  speak(word)
  played.value[index] = true
}
</script>

<style scoped>
.grouping {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%; gap: 16px; padding: 20px;
}
.grouping__hint { font-size: 18px; color: #666; }
.grouping__cards {
  display: flex;
  gap: 16px; flex-wrap: wrap;
  justify-content: center;
}
.grouping__card {
  width: 130px; height: 130px;
  background: white; border-radius: 20px;
  display: flex; align-items: center; justify-content: center;
  cursor: pointer;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
  transition: transform 0.2s, box-shadow 0.2s;
  border: 3px solid transparent;
}
.grouping__card:active { transform: scale(0.95); }
.grouping__card--played { border-color: #4CAF50; }
.grouping__card-image { font-size: 36px; font-weight: bold; color: #FF6B35; }
.grouping__card-char { user-select: none; }
</style>
