<template>
  <div class="card animate-pulse overflow-hidden">
    <div class="grid grid-cols-2 gap-px border-b border-line bg-line lg:grid-cols-4">
      <div v-for="tile in 4" :key="tile" class="space-y-3 bg-surface p-5">
        <div class="h-4 w-24 rounded-sm bg-line" />
        <div class="h-8 w-28 rounded-sm bg-line" />
        <div class="hidden h-6 rounded-sm bg-page sm:block" />
      </div>
    </div>
    <div class="p-5">
      <div class="h-4 w-40 rounded-sm bg-line" />
      <div class="mt-5 h-80 rounded-sm bg-page" />
    </div>
  </div>
</template>
