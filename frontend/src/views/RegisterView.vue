<script setup>
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import AuthLayout from '../components/AuthLayout.vue'
import BaseButton from '../components/BaseButton.vue'
import FormField from '../components/FormField.vue'
import MessageStrip from '../components/MessageStrip.vue'
import { useAuthStore } from '../stores/auth'

const auth = useAuthStore()
const router = useRouter()
const form = reactive({ email: '', password: '', password_confirmation: '' })
const errorMessage = ref('')
const fieldErrors = ref({})
const loading = ref(false)

async function submit() {
  loading.value = true
  errorMessage.value = ''
  fieldErrors.value = {}
  try {
    await auth.register(form)
    router.push({ name: 'dashboard' })
  } catch (error) {
    errorMessage.value = error.message
    fieldErrors.value = error.details
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <AuthLayout title="Create an account" subtitle="Start tracking your first website in a few minutes.">
    <form class="space-y-3" @submit.prevent="submit">
      <MessageStrip v-if="errorMessage">{{ errorMessage }}</MessageStrip>
      <FormField
        v-model="form.email"
        label="Email"
        type="email"
        autocomplete="email"
        required
        :errors="fieldErrors.email"
      />
      <FormField
        v-model="form.password"
        label="Password"
        type="password"
        autocomplete="new-password"
        hint="At least 8 characters"
        required
        :errors="fieldErrors.password"
      />
      <FormField
        v-model="form.password_confirmation"
        label="Confirm password"
        type="password"
        autocomplete="new-password"
        required
        :errors="fieldErrors.password_confirmation"
      />
      <BaseButton type="submit" variant="primary" class="mt-2 h-10! w-full" :loading="loading">Create account</BaseButton>
    </form>
    <p class="mt-6 text-muted">
      Already registered?
      <RouterLink to="/login" class="font-semibold text-brand-dark hover:underline">Log in</RouterLink>
    </p>
  </AuthLayout>
</template>
