<template>
  <div class="fundo">
    <v-container class="fill-height" fluid>
      <v-row align="center" justify="center">
        <v-col cols="12" sm="8" md="4">
            <LoginForm />
        </v-col>
      </v-row>
    </v-container>
  </div>
</template>

<script>
import LoginForm from '@/components/LoginForm.vue'

export default {
    name: 'loginPage',
    components: {
        LoginForm
    }
};
</script>

<style scoped>
    .fundo {
        height: 100vh;
        width: 100%;
        background-color: rgb(34,76,98);
    }
</style>
