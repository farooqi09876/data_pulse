<script setup>
import { Download } from '@lucide/vue'
import { ref, watch } from 'vue'
import { websitesApi } from '../api'
import BaseButton from './BaseButton.vue'
import BaseDialog from './BaseDialog.vue'
import DialogFooter from './DialogFooter.vue'
import FileDropzone from './FileDropzone.vue'
import ImportSummary from './ImportSummary.vue'
import MessageStrip from './MessageStrip.vue'

const TEMPLATE = 'date,impressions,clicks,average_position\n2026-11-01,1000,50,8.2\n'
const templateUrl = `data:text/csv;charset=utf-8,${encodeURIComponent(TEMPLATE)}`

const props = defineProps({ website: { type: Object, required: true } })
const emit = defineEmits(['close', 'imported'])

const file = ref(null)
const result = ref(null)
const errorMessage = ref('')
const uploading = ref(false)

watch(file, () => {
  result.value = null
  errorMessage.value = ''
})

async function upload() {
  uploading.value = true
  errorMessage.value = ''
  try {
    result.value = (await websitesApi.importCsv(props.website.id, file.value)).data
    emit('imported')
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    uploading.value = false
  }
}
</script>

<template>
  <BaseDialog title="Import performance data" :subtitle="website.name" @close="$emit('close')">
    <form @submit.prevent="upload">
      <div class="space-y-4 p-6">
        <FileDropzone v-model="file" />
        <ImportSummary v-if="result" :result="result" />
        <MessageStrip v-else-if="errorMessage">{{ errorMessage }}</MessageStrip>
        <div v-else class="text-muted">
          <p>
            Needs the columns <strong class="text-ink">date, impressions, clicks, average_position</strong>. Days that
            already have data are updated.
          </p>
          <a
            :href="templateUrl"
            download="datapulse-template.csv"
            class="mt-2 inline-flex items-center gap-1.5 font-semibold text-brand-dark hover:underline"
          >
            <Download class="size-4" /> Download template
          </a>
        </div>
      </div>
      <DialogFooter>
        <BaseButton v-if="result" variant="primary" @click="$emit('close')">Done</BaseButton>
        <template v-else>
          <BaseButton variant="plain" @click="$emit('close')">Cancel</BaseButton>
          <BaseButton type="submit" variant="primary" :loading="uploading" :disabled="!file">Import</BaseButton>
        </template>
      </DialogFooter>
    </form>
  </BaseDialog>
</template>
