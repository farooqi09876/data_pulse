<script setup>
import AppLogo from './AppLogo.vue'
import ThemeToggle from './ThemeToggle.vue'

defineProps({
  title: { type: String, required: true },
  subtitle: { type: String, required: true },
})
</script>

<template>
  <main class="relative flex min-h-dvh flex-col items-center justify-center px-4 py-10">
    <ThemeToggle class="absolute top-4 right-4 text-muted hover:bg-ink/5 hover:text-ink" />
    <AppLogo class="mb-6" />
    <section class="card w-full max-w-md p-6 sm:p-8">
      <h1 class="text-2xl font-semibold tracking-tight">{{ title }}</h1>
      <p class="mt-1 mb-6 text-muted">{{ subtitle }}</p>
      <slot />
    </section>
  </main>
</template>
