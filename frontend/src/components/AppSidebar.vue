<script setup>
import { Database, LogOut, Settings2 } from '@lucide/vue'
import { ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useSelectedWebsite } from '../composables/useSelectedWebsite'
import { useAuthStore } from '../stores/auth'
import { useWebsitesStore } from '../stores/websites'
import AppLogo from './AppLogo.vue'
import ThemeToggle from './ThemeToggle.vue'
import WebsiteIcon from './WebsiteIcon.vue'

const auth = useAuthStore()
const store = useWebsitesStore()
const route = useRoute()
const router = useRouter()
const selected = useSelectedWebsite()
const logoutFailed = ref(false)

function isCurrent(website) {
  return route.name === 'dashboard' && website.id === selected.value?.id
}

async function logout() {
  logoutFailed.value = false
  try {
    await auth.logout()
    router.push({ name: 'login' })
  } catch {
    logoutFailed.value = true
  }
}
</script>

<template>
  <div class="flex h-full flex-col bg-shell text-white">
    <RouterLink to="/" class="mx-5 mt-5 mb-7 self-start rounded-md"><AppLogo /></RouterLink>

    <nav class="flex min-h-0 flex-1 flex-col px-3">
      <h2 class="px-2 pb-2 text-xs font-medium text-white/65">Performance</h2>
      <ul class="min-h-0 space-y-0.5 overflow-y-auto p-0.5">
        <li v-for="website in store.websites" :key="website.id">
          <RouterLink
            :to="{ name: 'dashboard', query: { website: website.id } }"
            class="shell-link"
            :class="{ 'shell-link-current': isCurrent(website) }"
          >
            <WebsiteIcon :website="website" size="small" />
            <span class="truncate">{{ website.name }}</span>
          </RouterLink>
        </li>
      </ul>
      <p v-if="!store.loading && !store.errorMessage && !store.websites.length" class="px-2 text-white/65">
        No websites yet
      </p>

      <div class="mt-3 space-y-0.5 border-t border-white/10 px-0.5 pt-3">
        <RouterLink :to="{ name: 'websites' }" class="shell-link" exact-active-class="shell-link-current">
          <Settings2 class="size-4 shrink-0" /> Manage websites
        </RouterLink>
        <RouterLink :to="{ name: 'data-center' }" class="shell-link" exact-active-class="shell-link-current">
          <Database class="size-4 shrink-0" /> Data center
        </RouterLink>
      </div>
    </nav>

    <footer class="border-t border-white/10 p-3">
      <p v-if="logoutFailed" class="px-2 pb-2">Couldn't log you out, try again</p>
      <div class="flex items-center gap-1 pl-2">
        <span class="min-w-0 flex-1 truncate text-white/80" :title="auth.user?.email">{{ auth.user?.email }}</span>
        <ThemeToggle class="shell-button shrink-0" />
        <button
          type="button"
          class="shell-button size-9 shrink-0"
          title="Log out"
          @click="logout"
        >
          <LogOut class="size-4" />
        </button>
      </div>
    </footer>
  </div>
</template>
