<script setup>
import { reactive, ref } from 'vue'
import { websitesApi } from '../api'
import BaseButton from './BaseButton.vue'
import BaseDialog from './BaseDialog.vue'
import DialogFooter from './DialogFooter.vue'
import FormField from './FormField.vue'
import MessageStrip from './MessageStrip.vue'

const props = defineProps({ website: { type: Object, default: null } })
const emit = defineEmits(['close', 'saved'])

const form = reactive({
  name: props.website?.name ?? '',
  url: props.website?.url ?? '',
  description: props.website?.description ?? '',
})
const errorMessage = ref('')
const fieldErrors = ref({})
const saving = ref(false)

async function submit() {
  saving.value = true
  errorMessage.value = ''
  fieldErrors.value = {}
  try {
    if (props.website) await websitesApi.update(props.website.id, form)
    else await websitesApi.create(form)
    emit('saved', form.name)
  } catch (error) {
    errorMessage.value = error.message
    fieldErrors.value = error.details
  } finally {
    saving.value = false
  }
}
</script>

<template>
  <BaseDialog :title="website ? 'Edit website' : 'Add website'" @close="$emit('close')">
    <form @submit.prevent="submit">
      <div class="space-y-3 p-6">
        <MessageStrip v-if="errorMessage">{{ errorMessage }}</MessageStrip>
        <FormField v-model="form.name" label="Name" maxlength="100" required :errors="fieldErrors.name" />
        <FormField
          v-model="form.url"
          label="URL"
          placeholder="https://example.com"
          hint="https is added if you leave it out"
          required
          :errors="fieldErrors.url"
        />
        <FormField
          v-model="form.description"
          label="Description"
          maxlength="1000"
          multiline
          :errors="fieldErrors.description"
        />
      </div>
      <DialogFooter>
        <BaseButton variant="plain" @click="$emit('close')">Cancel</BaseButton>
        <BaseButton type="submit" variant="primary" :loading="saving">Save</BaseButton>
      </DialogFooter>
    </form>
  </BaseDialog>
</template>
