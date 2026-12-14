<script setup>
defineProps({ title: { type: String, required: true } })
</script>

<template>
  <header class="page flex flex-wrap items-center justify-between gap-x-6 gap-y-4 pt-6 sm:pt-8">
    <div class="flex min-w-0 items-center gap-4">
      <slot name="media" />
      <div class="min-w-0">
        <h1 class="text-2xl font-semibold tracking-tight wrap-anywhere">{{ title }}</h1>
        <div class="mt-1 flex flex-wrap items-center gap-x-4 gap-y-1 text-muted"><slot /></div>
      </div>
    </div>
    <slot name="actions" />
  </header>
</template>
