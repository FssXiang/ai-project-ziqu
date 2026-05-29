export interface StrokeStep {
  number: number
  instruction: string
}

export interface WordGroup {
  word: string
  imageUrl: string
}

export interface WordState {
  status: 'NOT_LEARNED' | 'LEARNING' | 'MASTERED'
  learnScore: number
  useScore: number
  playScore: number
  lastPracticedAt: string | null
  practiceCount: number
}

export interface Word {
  id: number
  characterName: string
  pinyin: string
  difficulty: number
  radical: string
  strokeOrder: StrokeStep[]
  evolutionImages: string[]
  wordGroups: WordGroup[]
  storyTemplate: string
  gameConfig: 'WHACK_MOLE' | 'CARD_FLIP'
  state: WordState
}

export type MicrocycleStep =
  | 'story'
  | 'evolution'
  | 'read-aloud'
  | 'tracing'
  | 'grouping'
  | 'find-character'
  | 'sentence-fill'
  | 'voice-output'
  | 'play-game'
  | 'complete'

export const STEP_ORDER: MicrocycleStep[] = [
  'story', 'evolution', 'read-aloud', 'tracing', 'grouping',
  'find-character', 'sentence-fill', 'voice-output', 'play-game', 'complete',
]
