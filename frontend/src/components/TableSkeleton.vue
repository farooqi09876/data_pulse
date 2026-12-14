<template>
  <div class="card animate-pulse divide-y divide-line">
    <div v-for="row in 4" :key="row" class="flex items-center gap-4 p-5">
      <div class="size-9 rounded-lg bg-line" />
      <div class="h-4 w-48 rounded bg-line" />
      <div class="ml-auto h-4 w-24 rounded bg-line" />
    </div>
  </div>
</template>
