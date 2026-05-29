<template>
  <div class="evolution">
    <GeometricPanda mood="idle" :size="120" />
    <div class="evolution__stage">
      <div class="evolution__frame" :key="currentFrame">
        <div class="evolution__label">{{ labels[currentFrame] }}</div>
        <div class="evolution__char">{{ character }}</div>
        <div class="evolution__image">
          <img
            v-if="images[currentFrame]"
            :src="images[currentFrame]"
            :alt="labels[currentFrame]"
            class="evolution__img"
          />
        </div>
      </div>
      <div class="evolution__dots">
        <span
          v-for="(_, i) in images"
          :key="i"
          :class="['dot', { 'dot--active': i === currentFrame }]"
        ></span>
      </div>
    </div>
    <div class="evolution__buttons">
      <button v-if="currentFrame > 0" class="frame-btn" @click="currentFrame--">◀</button>
      <button v-if="currentFrame < images.length - 1" class="frame-btn" @click="currentFrame++">▶</button>
    </div>
    <NavButton
      v-if="currentFrame === images.length - 1"
      icon="→" variant="arrow" ariaLabel="继续"
      @click="$emit('done')"
    />
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'

defineProps<{ character: string; images: string[] }>()
defineEmits<{ done: [] }>()

const currentFrame = ref(0)
const labels = ['甲骨文', '象形', '简体字']
</script>

<style scoped>
.evolution {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  gap: 16px;
  padding: 20px;
}
.evolution__stage {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
}
.evolution__frame {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  animation: fadeIn 0.4s ease;
}
.evolution__label { font-size: 16px; color: #888; }
.evolution__char { font-size: 80px; color: #333; font-weight: bold; }
.evolution__image {
  width: 160px; height: 160px;
  background: white;
  border-radius: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}
.evolution__img { max-width: 100%; max-height: 100%; object-fit: contain; }
.evolution__dots { display: flex; gap: 8px; }
.dot {
  width: 12px; height: 12px;
  border-radius: 50%;
  background: #DDD;
  transition: background 0.3s;
}
.dot--active { background: #FF6B35; }
.evolution__buttons { display: flex; gap: 20px; }
.frame-btn {
  width: 56px; height: 56px;
  border-radius: 50%;
  border: 2px solid #FF6B35;
  background: white;
  font-size: 24px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
}
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(10px); }
  to { opacity: 1; transform: translateY(0); }
}
</style>
