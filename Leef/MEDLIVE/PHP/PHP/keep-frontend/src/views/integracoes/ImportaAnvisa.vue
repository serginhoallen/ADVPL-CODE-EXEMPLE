<template>
    <v-container fluid>
        <v-card>
            <v-row align="center" justify="center">
                <v-col cols=6>
                    <v-file-input label="Arquivo CSV da Anvisa" v-model="arquivo" accept=".csv"></v-file-input>
                </v-col>
            </v-row>
            <v-row align="center" justify="center">
                <v-btn :loading="loading" color="secondary" class="my-4" @click="salvar">Solicita importação</v-btn>
            </v-row>
            <v-row class="px-4">
                <v-col>
                    <p class="title">Instruções:</p>
                    <li><a href="http://portal.anvisa.gov.br/listas-de-precos" target="_blank">Fazer download dos arquivos da Anvisa</a></li>
                    <li>Abrir o arquivo Excel baixado do site.</li>
                    <li>Salvar como .CSV</li>
                    <li>Arquivo deve estar em formato .CSV separado por ponto e vírgula</li>
                </v-col>
            </v-row>
        </v-card>
        <v-snackbar v-model="snackbar">{{ mensagem }}</v-snackbar>
    </v-container>    
</template>

<script>
import Service from '@/services/IntegracoesService'
export default {
    data() {
        return {
            snackbar: false,
            loading: false,
            mensagem: '',
            arquivo: null
        }
    },

    methods: {
        salvar() {
            const form = new FormData
            form.append('arquivo', this.arquivo)
            this.loading = true
            Service.importarAnvisa(form).then(resp => {
                this.mensagem = resp.data.mensagem
                this.snackbar = true
                this.loading = false 
                this.arquivo = null                 
            });
        }    
    },
}
</script>

<style scoped>
</style>