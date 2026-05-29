import { defineStore } from 'pinia'
import { ref, computed } from 'vue'

export type FlowStep =
  | 'story' | 'evolution' | 'read-aloud' | 'tracing' | 'grouping'
  | 'find-character' | 'sentence-fill' | 'voice-output' | 'play-game' | 'complete'

const STEP_ORDER: FlowStep[] = [
  'story', 'evolution', 'read-aloud', 'tracing', 'grouping',
  'find-character', 'sentence-fill', 'voice-output', 'play-game', 'complete',
]

const STEP_NAMES: Record<FlowStep, string> = {
  'story': '故事引入', 'evolution': '字形演变',
  'read-aloud': '跟读认字', 'tracing': '描红书写',
  'grouping': '组词拓展', 'find-character': '找字游戏',
  'sentence-fill': '句子填空', 'voice-output': '语音输出',
  'play-game': '玩一玩', 'complete': '完成',
}

export const useLearningStore = defineStore('learning', () => {
  const currentStepIndex = ref(0)
  const stars = ref(0)
  const wordId = ref(1)

  const currentStep = computed<FlowStep>(() => STEP_ORDER[currentStepIndex.value])
  const stepName = computed(() => STEP_NAMES[currentStep.value])
  const isLastStep = computed(() => currentStepIndex.value >= STEP_ORDER.length - 1)

  function nextStep() {
    if (currentStepIndex.value < STEP_ORDER.length - 1) currentStepIndex.value++
  }

  function goToStep(step: FlowStep) {
    const idx = STEP_ORDER.indexOf(step)
    if (idx >= 0) currentStepIndex.value = idx
  }

  function reset() { currentStepIndex.value = 0; stars.value = 0 }

  function setWordId(id: number) { wordId.value = id }

  return { currentStepIndex, currentStep, stepName, isLastStep, stars, wordId, nextStep, goToStep, reset, setWordId }
})
