<script setup>
defineProps({
  title: { type: String, required: true },
  icon: { type: [Object, Function], required: true },
})
</script>

<template>
  <div class="card flex flex-col items-center px-6 py-20 text-center">
    <span class="flex size-12 items-center justify-center rounded-lg bg-brand-light text-brand-dark">
      <component :is="icon" class="size-6" />
    </span>
    <h2 class="mt-4 text-lg font-semibold tracking-tight">{{ title }}</h2>
    <p class="mt-1 mb-6 max-w-md text-muted"><slot /></p>
    <slot name="action" />
  </div>
</template>
