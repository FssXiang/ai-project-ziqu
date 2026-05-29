<template>
  <button
    class="nav-btn"
    :class="`nav-btn--${variant}`"
    @click="$emit('click')"
    :aria-label="ariaLabel"
  >
    <span class="nav-btn__icon">{{ icon }}</span>
  </button>
</template>

<script setup lang="ts">
defineProps<{
  icon?: string
  variant?: 'arrow' | 'star' | 'play' | 'done'
  ariaLabel?: string
}>()

defineEmits<{
  click: []
}>()
</script>

<style scoped>
.nav-btn {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  border: none;
  font-size: 40px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: transform 0.2s, box-shadow 0.2s;
  box-shadow: 0 4px 12px rgba(0,0,0,0.15);
  -webkit-tap-highlight-color: transparent;
}
.nav-btn:active {
  transform: scale(0.9);
}

.nav-btn--arrow {
  background: linear-gradient(135deg, #FF6B35, #FF8C42);
  color: white;
}
.nav-btn--star {
  background: linear-gradient(135deg, #FFD700, #FFA500);
  color: white;
}
.nav-btn--play {
  background: linear-gradient(135deg, #4CAF50, #66BB6A);
  color: white;
}
.nav-btn--done {
  background: linear-gradient(135deg, #2196F3, #42A5F5);
  color: white;
}

.nav-btn__icon {
  line-height: 1;
  user-select: none;
}
</style>
