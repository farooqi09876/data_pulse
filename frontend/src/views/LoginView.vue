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
const form = reactive({ email: '', password: '' })
const errorMessage = ref('')
const loading = ref(false)

async function submit() {
  loading.value = true
  errorMessage.value = ''
  try {
    await auth.login(form)
    router.push({ name: 'dashboard' })
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    loading.value = false
  }
}
</script>

<template>
  <AuthLayout title="Log in" subtitle="Enter your details to open your dashboard.">
    <form class="space-y-3" @submit.prevent="submit">
      <MessageStrip v-if="errorMessage">{{ errorMessage }}</MessageStrip>
      <FormField v-model="form.email" label="Email" type="email" autocomplete="email" required />
      <FormField
        v-model="form.password"
        label="Password"
        type="password"
        autocomplete="current-password"
        required
      />
      <BaseButton type="submit" variant="primary" class="mt-2 h-10! w-full" :loading="loading">Log in</BaseButton>
    </form>
    <p class="mt-6 text-muted">
      New to DataPulse?
      <RouterLink to="/register" class="font-semibold text-brand-dark hover:underline">Create an account</RouterLink>
    </p>
  </AuthLayout>
</template>
