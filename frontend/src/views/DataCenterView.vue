<script setup>
import { Download, Upload } from '@lucide/vue'
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import BaseButton from '../components/BaseButton.vue'
import MessageStrip from '../components/MessageStrip.vue'
import PageHeader from '../components/PageHeader.vue'
import SampleImportDialog from '../components/SampleImportDialog.vue'
import { useWebsitesStore } from '../stores/websites'
import { SAMPLES, sampleUrl } from '../utils/samples'

const store = useWebsitesStore()
const router = useRouter()
const selectedSample = ref(null)

function openWebsite(id) {
  router.push({ name: 'dashboard', query: { website: id } })
}
</script>

<template>
  <main>
    <PageHeader title="Data center">CSV files you can download or import into any website</PageHeader>

    <div class="page space-y-5 pt-6 pb-10">
      <MessageStrip type="warning">
        Heads up: this is all dummy data, the numbers are made up and not from a real website.
      </MessageStrip>

      <section class="card overflow-hidden">
        <ul class="divide-y divide-line">
          <li
            v-for="sample in SAMPLES"
            :key="sample.file"
            class="flex flex-wrap items-center justify-between gap-x-6 gap-y-3 px-4 py-4 sm:px-5"
          >
            <div class="min-w-0">
              <h2 class="font-semibold">{{ sample.name }}</h2>
              <p class="text-muted">{{ sample.description }}</p>
              <p class="mt-1 text-xs text-muted">{{ sample.file }}, {{ sample.rows }} rows</p>
            </div>
            <div class="flex items-center gap-2">
              <a
                :href="sampleUrl(sample)"
                :download="sample.file"
                class="inline-flex h-9 items-center gap-2 rounded-md px-4 font-semibold transition-colors hover:bg-ink/5"
              >
                <Download class="size-4" /> Download
              </a>
              <BaseButton
                :disabled="store.websites.length === 0"
                @click="selectedSample = sample"
              >
                <Upload /> Import
              </BaseButton>
            </div>
          </li>
        </ul>
      </section>

      <p v-if="!store.loading && !store.errorMessage && store.websites.length === 0" class="text-muted">
        To import a file,
        <RouterLink :to="{ name: 'websites' }" class="font-semibold text-brand-dark hover:underline">
          add a website</RouterLink
        >
        first.
      </p>
    </div>

    <SampleImportDialog
      v-if="selectedSample"
      :sample="selectedSample"
      @close="selectedSample = null"
      @open-website="openWebsite"
    />
  </main>
</template>
