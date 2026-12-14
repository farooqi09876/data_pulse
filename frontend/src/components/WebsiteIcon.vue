<script setup>
import { computed, ref, watch } from 'vue'

const props = defineProps({
  website: { type: Object, required: true },
  size: { type: String, default: 'medium' },
})

const sizes = {
  small: { box: 'size-5 rounded-sm text-[0.5rem]', image: 'size-4' },
  medium: { box: 'size-9 rounded-md text-xs', image: 'size-5' },
  large: { box: 'size-12 rounded-lg text-sm', image: 'size-7' },
}

const failed = ref(false)
const faviconUrl = computed(() => {
  const domain = encodeURIComponent(new URL(props.website.url).hostname)
  return `https://www.google.com/s2/favicons?domain=${domain}&sz=64`
})
const initials = computed(() =>
  props.website.name
    .split(' ')
    .map((word) => word[0])
    .join('')
    .slice(0, 2),
)

watch(faviconUrl, () => (failed.value = false))
</script>

<template>
  <span
    class="flex shrink-0 items-center justify-center border border-line bg-white font-semibold text-shell uppercase"
    :class="sizes[size].box"
  >
    <template v-if="failed">{{ initials }}</template>
    <img
      v-else
      :src="faviconUrl"
      alt=""
      referrerpolicy="no-referrer"
      class="object-contain"
      :class="sizes[size].image"
      @error="failed = true"
    />
  </span>
</template>
