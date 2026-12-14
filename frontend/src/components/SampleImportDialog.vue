<script setup>
import { ref } from 'vue'
import { websitesApi } from '../api'
import { useWebsitesStore } from '../stores/websites'
import { loadSampleFile } from '../utils/samples'
import BaseButton from './BaseButton.vue'
import BaseDialog from './BaseDialog.vue'
import DialogFooter from './DialogFooter.vue'
import ImportSummary from './ImportSummary.vue'
import MessageStrip from './MessageStrip.vue'

const props = defineProps({ sample: { type: Object, required: true } })
defineEmits(['close', 'open-website'])

const store = useWebsitesStore()
const websiteId = ref(store.websites[0].id)
const result = ref(null)
const errorMessage = ref('')
const importing = ref(false)

async function submit() {
  importing.value = true
  errorMessage.value = ''
  try {
    const file = await loadSampleFile(props.sample)
    result.value = (await websitesApi.importCsv(websiteId.value, file)).data
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    importing.value = false
  }
}
</script>

<template>
  <BaseDialog title="Import dummy data" :subtitle="`${sample.name}, ${sample.file}`" @close="$emit('close')">
    <form @submit.prevent="submit">
      <div class="space-y-4 p-6">
        <MessageStrip v-if="errorMessage">{{ errorMessage }}</MessageStrip>
        <ImportSummary v-if="result" :result="result" />
        <template v-else>
          <label class="block font-medium">
            Website
            <select v-model="websiteId" class="field mt-1.5 font-normal">
              <option v-for="website in store.websites" :key="website.id" :value="website.id">
                {{ website.name }}
              </option>
            </select>
          </label>
          <p class="text-muted">
            If the website already has data for the same days, it is replaced with this dummy data.
          </p>
        </template>
      </div>
      <DialogFooter>
        <template v-if="result">
          <BaseButton variant="plain" @click="$emit('close')">Close</BaseButton>
          <BaseButton variant="primary" @click="$emit('open-website', websiteId)">View performance</BaseButton>
        </template>
        <template v-else>
          <BaseButton variant="plain" @click="$emit('close')">Cancel</BaseButton>
          <BaseButton type="submit" variant="primary" :loading="importing">Import</BaseButton>
        </template>
      </DialogFooter>
    </form>
  </BaseDialog>
</template>
