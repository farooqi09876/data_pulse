<script setup>
import { Menu, X } from '@lucide/vue'
import { onMounted, onUnmounted, useTemplateRef } from 'vue'
import { useWebsitesStore } from '../stores/websites'
import AppLogo from './AppLogo.vue'
import AppSidebar from './AppSidebar.vue'

const store = useWebsitesStore()
const drawer = useTemplateRef('drawer')

function closeDrawer(event) {
  if (event.target === drawer.value || event.target.closest('a')) drawer.value.close()
}

onMounted(store.load)
onUnmounted(store.reset)
</script>

<template>
  <aside class="fixed inset-y-0 left-0 z-20 hidden w-64 lg:block"><AppSidebar /></aside>

  <header class="sticky top-0 z-20 flex h-14 items-center gap-2 bg-shell px-2 text-white lg:hidden">
    <button type="button" class="shell-button size-10" aria-label="Open menu" @click="drawer.showModal()">
      <Menu class="size-5" />
    </button>
    <RouterLink to="/"><AppLogo /></RouterLink>
  </header>

  <dialog
    ref="drawer"
    class="m-0 h-dvh max-h-none w-72 max-w-[85vw] bg-shell transition-[translate] duration-200 backdrop:bg-shell/60 starting:open:-translate-x-full"
    @click="closeDrawer"
  >
    <AppSidebar />
    <button
      type="button"
      class="shell-button absolute top-3 right-3 size-9"
      @click="drawer.close()"
    >
      <X class="size-4" />
    </button>
  </dialog>
</template>
