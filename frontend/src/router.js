import { createRouter, createWebHistory } from 'vue-router'
import { useAuthStore } from './stores/auth'
import DataCenterView from './views/DataCenterView.vue'
import LoginView from './views/LoginView.vue'
import RegisterView from './views/RegisterView.vue'
import WebsitesView from './views/WebsitesView.vue'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: '/login', name: 'login', component: LoginView, meta: { guest: true, title: 'Log in' } },
    { path: '/register', name: 'register', component: RegisterView, meta: { guest: true, title: 'Create an account' } },
    {
      path: '/',
      name: 'dashboard',
      component: () => import('./views/DashboardView.vue'),
      meta: { title: 'Performance' },
    },
    { path: '/websites', name: 'websites', component: WebsitesView, meta: { title: 'Websites' } },
    { path: '/data-center', name: 'data-center', component: DataCenterView, meta: { title: 'Data center' } },
    { path: '/:path(.*)*', redirect: '/' },
  ],
})

router.beforeEach((to) => {
  const auth = useAuthStore()

  if (!to.meta.guest && !auth.isLoggedIn) return { name: 'login' }
  if (to.meta.guest && auth.isLoggedIn) return { name: 'dashboard' }
})

router.afterEach((to) => {
  document.title = `${to.meta.title} | DataPulse`
})

export default router
