<template>
    <v-container fluid>
        <v-card>
            <v-row align="center" justify="center">
                <v-col cols=6>
                    <v-file-input label="Clique aqui para carregar o arquivo XLS" v-model="arquivo" accept=".xls"></v-file-input>
                </v-col>
            </v-row>
            <v-row align="center" justify="center">
                <v-btn :loading="loading" color="secondary" class="my-4" @click="salvar" :disabled="!arquivo">Importar</v-btn>
            </v-row>
            <v-row class="px-4">
                <v-col>
                    <p class="title">Instruções:</p>
                    <li>Fazer download da planilha de cotação do Licitasys</li>
                    <li>Abrir a planilha baixada e salvar como .XLS</li>
                    <li>O arquivo deve estar em formato .XLS para depois ser carregado e importado</li>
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
            Service.importarCotacaoLicitasys(form).then(resp => {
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