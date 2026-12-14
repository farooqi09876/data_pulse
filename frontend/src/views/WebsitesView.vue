<script setup>
import { Globe, Plus, Search } from '@lucide/vue'
import { computed, ref } from 'vue'
import AppToast from '../components/AppToast.vue'
import BaseButton from '../components/BaseButton.vue'
import DeleteWebsiteDialog from '../components/DeleteWebsiteDialog.vue'
import EmptyState from '../components/EmptyState.vue'
import MessageStrip from '../components/MessageStrip.vue'
import PageHeader from '../components/PageHeader.vue'
import TableSkeleton from '../components/TableSkeleton.vue'
import WebsiteDialog from '../components/WebsiteDialog.vue'
import WebsitesTable from '../components/WebsitesTable.vue'
import { useWebsitesStore } from '../stores/websites'

const store = useWebsitesStore()
const successMessage = ref('')
const search = ref('')
const dialog = ref(null)
const selectedWebsite = ref(null)

const matchingWebsites = computed(() => {
  const term = search.value.trim().toLowerCase()
  return store.websites.filter(({ name, url }) => `${name} ${url}`.toLowerCase().includes(term))
})

function openDialog(name, website = null) {
  successMessage.value = ''
  selectedWebsite.value = website
  dialog.value = name
}

function finish(message) {
  dialog.value = null
  successMessage.value = message
  store.load()
}
</script>

<template>
  <main>
    <PageHeader title="Websites">
      Add, edit or remove the sites you track
      <template #actions>
        <BaseButton variant="primary" @click="openDialog('form')"><Plus /> Add website</BaseButton>
      </template>
    </PageHeader>

    <div class="page space-y-5 pt-6 pb-10">
      <MessageStrip v-if="store.errorMessage">
        {{ store.errorMessage }}
        <template #action><BaseButton variant="plain" @click="store.load">Try again</BaseButton></template>
      </MessageStrip>

      <TableSkeleton v-if="store.loading" />

      <EmptyState v-else-if="store.websites.length === 0 && !store.errorMessage" title="Add your first website" :icon="Globe">
        Register a website, then import its search data to see how it performs.
        <template #action>
          <BaseButton variant="primary" @click="openDialog('form')">Add website</BaseButton>
        </template>
      </EmptyState>

      <section v-else-if="store.websites.length" class="card overflow-hidden">
        <header class="flex flex-wrap items-center justify-between gap-3 px-5 py-4">
          <h2 class="text-base font-semibold tracking-tight">
            All websites <span class="ml-1 text-sm font-normal text-muted">{{ matchingWebsites.length }}</span>
          </h2>
          <label class="relative w-full sm:w-64">
            <Search class="pointer-events-none absolute top-2.5 left-3 size-4 text-muted" />
            <input
              v-model="search"
              type="search"
              aria-label="Search websites"
              placeholder="Search by name or URL"
              class="field pl-9"
            />
          </label>
        </header>
        <WebsitesTable
          v-if="matchingWebsites.length"
          :websites="matchingWebsites"
          @edit="(website) => openDialog('form', website)"
          @delete="(website) => openDialog('delete', website)"
        />
        <p v-else class="border-t border-line px-5 py-10 text-center text-muted">No websites match “{{ search }}”.</p>
      </section>
    </div>

    <WebsiteDialog
      v-if="dialog === 'form'"
      :website="selectedWebsite"
      @close="dialog = null"
      @saved="(name) => finish(selectedWebsite ? `Changes to ${name} saved` : `${name} added! Import some data next`)"
    />
    <DeleteWebsiteDialog
      v-if="dialog === 'delete'"
      :website="selectedWebsite"
      @close="dialog = null"
      @deleted="(name) => finish(`Removed ${name} and it's data`)"
    />
    <AppToast v-model="successMessage" />
  </main>
</template>
