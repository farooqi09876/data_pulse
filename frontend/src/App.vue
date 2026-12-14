<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import AppShell from './components/AppShell.vue'

const route = useRoute()
const showShell = computed(() => Boolean(route.name) && !route.meta.guest)
</script>

<template>
  <AppShell v-if="showShell" />
  <div :class="{ 'lg:pl-64': showShell }">
    <RouterView />
  </div>
</template>
