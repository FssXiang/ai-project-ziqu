import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    {
      path: '/',
      name: 'home',
      component: () => import('../views/HomeView.vue'),
    },
    {
      path: '/learn/:wordId',
      name: 'learn',
      component: () => import('../views/MicrocycleView.vue'),
    },
  ],
})

export default router
