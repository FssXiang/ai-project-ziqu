const API_BASE = '/api'

async function request<T>(path: string, options?: RequestInit): Promise<T> {
  const response = await fetch(`${API_BASE}${path}`, {
    headers: { 'Content-Type': 'application/json' },
    ...options,
  })
  if (!response.ok) {
    throw new Error(`API error: ${response.status} ${response.statusText}`)
  }
  return response.json()
}

export interface WordDetailResponse {
  id: number
  characterName: string
  pinyin: string
  difficulty: number
  radical: string
  strokeOrder: { number: number; instruction: string }[]
  evolutionImages: string[]
  wordGroups: { word: string; imageUrl: string }[]
  storyTemplate: string
  gameConfig: string
  state: {
    status: string
    learnScore: number
    useScore: number
    playScore: number
    lastPracticedAt: string | null
    practiceCount: number
  }
}

export function fetchWord(id: number): Promise<WordDetailResponse> {
  return request<WordDetailResponse>(`/words/${id}`)
}

export function updateWordState(
  id: number,
  updates: Record<string, unknown>
): Promise<WordDetailResponse['state']> {
  return request(`/words/${id}/state`, {
    method: 'PUT',
    body: JSON.stringify(updates),
  })
}

export interface WordSummaryResponse {
  id: number
  characterName: string
  pinyin: string
  gameConfig: string
  state: {
    status: string
    learnScore: number
    useScore: number
    playScore: number
    practiceCount: number
  }
}

export function fetchAllWords(): Promise<WordSummaryResponse[]> {
  return request<WordSummaryResponse[]>('/words')
}
