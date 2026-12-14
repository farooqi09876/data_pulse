import { defineStore } from 'pinia'
import { computed, ref } from 'vue'
import { authApi } from '../api'
import { setToken } from '../api/client'

const STORAGE_KEY = 'datapulse-session'

export const useAuthStore = defineStore('auth', () => {
  const session = ref(JSON.parse(localStorage.getItem(STORAGE_KEY)))
  const user = computed(() => session.value?.user)
  const isLoggedIn = computed(() => Boolean(session.value))

  setToken(session.value?.token)

  function save(newSession) {
    session.value = newSession
    setToken(newSession.token)
    localStorage.setItem(STORAGE_KEY, JSON.stringify(newSession))
  }

  function clear() {
    session.value = null
    setToken(null)
    localStorage.removeItem(STORAGE_KEY)
  }

  async function login(credentials) {
    save((await authApi.login(credentials)).data)
  }

  async function register(details) {
    save((await authApi.register(details)).data)
  }

  async function logout() {
    await authApi.logout()
    clear()
  }

  return { user, isLoggedIn, login, register, logout, clear }
})
