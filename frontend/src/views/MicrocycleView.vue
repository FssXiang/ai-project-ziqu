<template>
  <div class="microcycle">
    <h1>学一学微循环</h1>
    <p>当前步骤: {{ store.currentStep }} ({{ store.stepName }})</p>
    <button @click="store.nextStep()">下一步</button>
  </div>
</template>

<script setup lang="ts">
import { useLearningStore } from '../stores/learning'
const store = useLearningStore()
</script>

<style scoped>
.microcycle {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  gap: 20px;
}
button {
  padding: 16px 32px;
  font-size: 24px;
  border-radius: 50%;
  border: none;
  background: #FF6B35;
  color: white;
  cursor: pointer;
}
</style>
