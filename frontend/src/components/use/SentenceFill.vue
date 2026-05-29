<template>
  <div class="sentence-fill">
    <GeometricPanda mood="idle" :size="100" />
    <div class="sentence-fill__scene">
      <div class="sentence-fill__sentence">
        <span v-for="(part, i) in sentenceParts" :key="i">
          <span v-if="part === '___'" class="sentence-fill__blank" :class="{ 'sentence-fill__blank--filled': isFilled }">
            <transition name="pop">
              <span v-if="isFilled" class="sentence-fill__filled-char">{{ correctChar }}</span>
            </transition>
          </span>
          <span v-else class="sentence-fill__text">{{ part }}</span>
        </span>
      </div>
    </div>
    <div class="sentence-fill__options">
      <button
        v-for="(char, i) in options" :key="i"
        :class="[
          'sentence-fill__option',
          { 'sentence-fill__option--correct': isFilled && char === correctChar,
            'sentence-fill__option--wrong': wrongChar === char,
            'sentence-fill__option--disabled': isFilled }
        ]"
        :disabled="isFilled"
        @click="selectChar(char)"
      >{{ char }}</button>
    </div>
    <NavButton
      v-if="isFilled"
      icon="→" variant="arrow" ariaLabel="继续"
      @click="$emit('done')"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import GeometricPanda from '../GeometricPanda.vue'
import NavButton from '../NavButton.vue'
import { useAudio } from '../../composables/useAudio'

const props = defineProps<{
  sentenceTemplate: string
  correctChar: string
  distractors: string[]
}>()
defineEmits<{ done: [] }>()

const { speak } = useAudio()
const isFilled = ref(false)
const wrongChar = ref<string | null>(null)

const sentenceParts = computed(() => props.sentenceTemplate.split('___'))
const options = computed(() =>
  [props.correctChar, ...props.distractors].sort(() => Math.random() - 0.5)
)

function selectChar(char: string) {
  if (isFilled.value) return
  if (char === props.correctChar) {
    isFilled.value = true
    speak('答对了！' + props.sentenceTemplate.replace('___', props.correctChar))
  } else {
    wrongChar.value = char
    speak('再想想哦')
    setTimeout(() => { wrongChar.value = null }, 600)
  }
}
</script>

<style scoped>
.sentence-fill {
  display: flex; flex-direction: column;
  align-items: center; justify-content: center;
  height: 100%; gap: 20px; padding: 20px;
}
.sentence-fill__scene {
  background: white; border-radius: 20px;
  padding: 24px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
}
.sentence-fill__sentence { font-size: 28px; line-height: 1.8; }
.sentence-fill__text { color: #333; }
.sentence-fill__blank {
  display: inline-block;
  width: 48px; height: 48px;
  border-bottom: 3px solid #FF6B35;
  vertical-align: middle;
  margin: 0 4px; position: relative;
}
.sentence-fill__blank--filled { border-color: #4CAF50; }
.sentence-fill__filled-char {
  font-size: 36px; font-weight: bold; color: #FF6B35;
  position: absolute; top: -2px; left: 50%;
  transform: translateX(-50%);
}
.sentence-fill__options { display: flex; gap: 16px; }
.sentence-fill__option {
  width: 72px; height: 72px;
  border-radius: 16px;
  border: 3px solid #DDD; background: white;
  font-size: 36px; font-weight: bold; cursor: pointer;
  transition: transform 0.2s, border-color 0.2s; color: #333;
}
.sentence-fill__option:hover { border-color: #FF6B35; }
.sentence-fill__option--correct {
  border-color: #4CAF50; background: #E8F5E9;
  transform: scale(1.1);
}
.sentence-fill__option--wrong {
  animation: shake 0.5s ease; border-color: #F44336;
}
.sentence-fill__option--disabled { opacity: 0.5; cursor: default; }
.pop-enter-active { animation: popIn 0.4s ease; }
@keyframes popIn {
  0% { transform: translateX(-50%) scale(0); }
  60% { transform: translateX(-50%) scale(1.2); }
  100% { transform: translateX(-50%) scale(1); }
}
@keyframes shake {
  0%, 100% { transform: translateX(0); }
  25% { transform: translateX(-8px); }
  75% { transform: translateX(8px); }
}
</style>
