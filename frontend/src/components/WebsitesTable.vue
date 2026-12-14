<script setup>
import { Pencil, Trash2 } from '@lucide/vue'
import { formatDate, formatHost } from '../utils/format'
import WebsiteIcon from './WebsiteIcon.vue'

defineProps({ websites: { type: Array, required: true } })
defineEmits(['edit', 'delete'])
</script>

<template>
  <div class="overflow-x-auto">
    <table class="w-full text-left">
      <thead>
        <tr class="border-t border-line">
          <th class="table-head pl-5">Website</th>
          <th class="table-head max-md:hidden">Description</th>
          <th class="table-head max-lg:hidden">Added</th>
          <th class="table-head max-sm:hidden">Last changed</th>
          <th class="table-head pr-5"></th>
        </tr>
      </thead>
      <tbody>
        <tr
          v-for="website in websites"
          :key="website.id"
          class="transition-colors last:[&>td]:border-0 hover:bg-brand-light/50"
        >
          <td class="table-cell py-3 pl-5">
            <RouterLink
              :to="{ name: 'dashboard', query: { website: website.id } }"
              class="group flex items-center gap-3 rounded-md"
            >
              <WebsiteIcon :website="website" />
              <span class="min-w-0">
                <span class="block font-semibold group-hover:text-brand-dark group-hover:underline">
                  {{ website.name }}
                </span>
                <span class="block max-w-52 truncate text-muted sm:max-w-xs">{{ formatHost(website.url) }}</span>
              </span>
            </RouterLink>
          </td>
          <td class="table-cell max-w-sm text-muted max-md:hidden">
            <span class="line-clamp-2">{{ website.description || '–' }}</span>
          </td>
          <td class="table-cell whitespace-nowrap max-lg:hidden">{{ formatDate(website.created_at) }}</td>
          <td class="table-cell whitespace-nowrap max-sm:hidden">{{ formatDate(website.updated_at) }}</td>
          <td class="table-cell pr-4">
            <span class="flex justify-end gap-1">
              <button
                type="button"
                class="flex size-9 cursor-pointer items-center justify-center rounded-md text-muted transition-colors hover:bg-brand-light hover:text-brand-dark"
                :aria-label="`Edit ${website.name}`"
                title="Edit"
                @click="$emit('edit', website)"
              >
                <Pencil class="size-4" />
              </button>
              <button
                type="button"
                class="flex size-9 cursor-pointer items-center justify-center rounded-md text-muted transition-colors hover:bg-negative-light hover:text-negative"
                :aria-label="`Delete ${website.name}`"
                title="Delete"
                @click="$emit('delete', website)"
              >
                <Trash2 class="size-4" />
              </button>
            </span>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</template>
