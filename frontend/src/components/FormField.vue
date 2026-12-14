<script setup>
import { CircleAlert, Eye, EyeOff } from '@lucide/vue'
import { computed, ref, useId } from 'vue'

defineOptions({ inheritAttrs: false })
const props = defineProps({
  label: { type: String, required: true },
  type: { type: String, default: 'text' },
  hint: { type: String, default: '' },
  errors: { type: Array, default: () => [] },
  multiline: Boolean,
})

const value = defineModel({ type: String })
const id = useId()
const revealed = ref(false)
const inputType = computed(() => (revealed.value ? 'text' : props.type))
const hasErrors = computed(() => props.errors.length > 0)
</script>

<template>
  <div>
    <label :for="id" class="mb-1.5 block font-medium">
      {{ label }}<span v-if="'required' in $attrs" class="text-negative"> *</span>
    </label>
    <div class="relative">
      <textarea
        v-if="multiline"
        :id="id"
        v-bind="$attrs"
        v-model="value"
        class="field h-20 py-2"
        :class="{ 'border-negative bg-negative-light': hasErrors }"
      />
      <input
        v-else
        :id="id"
        v-bind="$attrs"
        :type="inputType"
        :value="value"
        class="field"
        :class="{ 'border-negative bg-negative-light': hasErrors, 'pr-10': type === 'password' }"
        @input="value = $event.target.value"
      />
      <button
        v-if="type === 'password'"
        type="button"
        class="absolute inset-y-0 right-0 flex w-10 cursor-pointer items-center justify-center rounded-md text-muted hover:text-brand"
        @click="revealed = !revealed"
      >
        <component :is="revealed ? EyeOff : Eye" class="size-4" />
      </button>
    </div>
    <p class="mt-1.5 text-xs" :class="hasErrors ? 'text-negative' : 'text-muted'">
      <span v-if="hasErrors" class="flex items-start gap-1">
        <CircleAlert class="mt-px size-3.5 shrink-0" />
        {{ label }} {{ errors.join(', ') }}
      </span>
      <template v-else>{{ hint }}</template>
    </p>
  </div>
</template>
