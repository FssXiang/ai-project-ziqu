import { ref } from 'vue'

export function useAudio() {
  const isSpeaking = ref(false)

  function speak(text: string, rate = 0.9, pitch = 1.1): Promise<void> {
    return new Promise((resolve) => {
      if (!('speechSynthesis' in window)) {
        console.warn('浏览器不支持 SpeechSynthesis')
        resolve()
        return
      }

      window.speechSynthesis.cancel()

      const utterance = new SpeechSynthesisUtterance(text)
      utterance.lang = 'zh-CN'
      utterance.rate = rate
      utterance.pitch = pitch

      const voices = window.speechSynthesis.getVoices()
      const zhVoice = voices.find((v) => v.lang.startsWith('zh'))
      if (zhVoice) {
        utterance.voice = zhVoice
      }

      utterance.onstart = () => { isSpeaking.value = true }
      utterance.onend = () => { isSpeaking.value = false; resolve() }
      utterance.onerror = () => { isSpeaking.value = false; resolve() }

      window.speechSynthesis.speak(utterance)
    })
  }

  function stop() {
    window.speechSynthesis?.cancel()
    isSpeaking.value = false
  }

  return { speak, stop, isSpeaking }
}
