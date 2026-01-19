<template>
  <v-card class="elevation-0" outlined>
    <v-toolbar color="white" flat height="100%">
      <v-img src="@/assets/logo.svg" width="100%" height="100%" contain></v-img>
    </v-toolbar>
    <v-card-text>
      <v-form
        @submit.prevent="doLogin"
        ref="formulario"
        id="form"
        lazy-validation>
        <v-text-field
          label="Login"
          prepend-icon="person"
          required
          v-model="login"
          :rules="requiredRule"
        />
        <v-text-field
          label="Password"
          prepend-icon="lock"
          required
          v-model="senha"
          type="password"
          :rules="requiredRule"
        />
      </v-form>
    </v-card-text>
    <v-card-actions>
      <v-spacer />
      <v-btn type="submit" color="secondary" form="form">Login</v-btn>
      <v-spacer />
    </v-card-actions>
    <v-snackbar
      v-model="snackbar">
      Usuário ou senha incorreto!
    </v-snackbar>
  </v-card>
</template>
<script>
  import AuthService from '@/services/AuthService'

  export default {
    name: 'LoginForm',
    data: () => {
      return {
        login: "",
        senha: "",
        snackbar: false,
        requiredRule: [
          v => !!v || 'Campo é obrigatório'
        ]
      };
    },

    methods: {
      doLogin() {
        if (this.$refs.formulario.validate()) {
          AuthService.login(this.login, this.senha).then(resp => {
            let now = new Date;
            this.$cookies.set('access_token', resp.data.access_token)
            this.$cookies.set('token_type', resp.data.token_type)
            this.$cookies.set('expires_in', resp.data.expires_in)
            localStorage.setItem('expires_date', now.getTime() + resp.data.expires_in * 1000)
            AuthService.dadosUsuario().then(me => {
              localStorage.usuario = JSON.stringify(me.data)
              this.$store.commit('setUser', me.data)
              this.$store.commit('changeProfilePic', me.data.foto)
              //Permissoes
              AuthService.permissoes(this.$store.state.usuario.idusuario).then(perms => {
                this.$store.commit('setPermissoes', perms.data.dados)
                this.$router.push({name: 'Home'})
              })
            })
          }).catch(() => {
            this.snackbar = true
          });
        }
      }
    },

    mounted() {
      this.$cookies.keys().forEach(cookie => this.$cookies.remove(cookie))
      localStorage.clear()
    },


  };
</script>
