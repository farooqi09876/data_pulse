<script setup>
import { ref } from 'vue'
import { websitesApi } from '../api'
import BaseButton from './BaseButton.vue'
import BaseDialog from './BaseDialog.vue'
import DialogFooter from './DialogFooter.vue'
import MessageStrip from './MessageStrip.vue'

const props = defineProps({ website: { type: Object, required: true } })
const emit = defineEmits(['close', 'deleted'])

const errorMessage = ref('')
const deleting = ref(false)

async function remove() {
  deleting.value = true
  errorMessage.value = ''
  try {
    await websitesApi.remove(props.website.id)
    emit('deleted', props.website.name)
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    deleting.value = false
  }
}
</script>

<template>
  <BaseDialog title="Delete website" @close="$emit('close')">
    <div class="space-y-4 p-6">
      <MessageStrip v-if="errorMessage">{{ errorMessage }}</MessageStrip>
      <p>
        Delete <strong>{{ website.name }}</strong> and all of its performance data? This cannot be undone.
      </p>
    </div>
    <DialogFooter>
      <BaseButton variant="plain" @click="$emit('close')">Cancel</BaseButton>
      <BaseButton variant="danger" :loading="deleting" @click="remove">Delete</BaseButton>
    </DialogFooter>
  </BaseDialog>
</template>
