<template>
    <v-dialog v-model="show" max-width="600">
        <v-card>
            <v-toolbar color="secondary" dark dense>
                <v-toolbar-title>Aprovação do chamado {{ chamado.id }}</v-toolbar-title>
            </v-toolbar>
            <v-container>
                <v-form ref="formDlg">
                    <v-row>
                        <v-col>
                            <v-text-field readonly label="Assunto" v-model="chamado.assunto" dense/>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-textarea readonly label="Relato" :value="relato" dense />
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-textarea readonly label="Relato do Técnico" :value="relatoTecnico" dense/>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col class="text-center">
                            <p>Avalie o atendimento</p>
                            <v-rating
                                empty-icon="mdi-star-outline"
                                full-icon="mdi-star"
                                length="5"
                                dense
                                v-model="avaliacao"
                            ></v-rating>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-textarea 
                                dense
                                v-model="observacao" 
                                label="Feedback (Opcional)" 
                            />
                        </v-col>
                    </v-row>
                </v-form>
            </v-container>
            <v-card-actions class="justify-center">
                <v-btn class="my-2" color="green" dark @click="aprovar" :loading="salvando">Aprovar</v-btn>
                <v-btn class="my-2" color="red" :dark="observacao.length > 0" @click="recusar" :loading="salvando" :disabled="observacao.length == 0">Recusar</v-btn>
            </v-card-actions>
        </v-card>
    </v-dialog>
</template>

<script>
import Service from "@/services/TarefaService";

export default {
    name: "DlgAprovacaoChamado",
    
    props: {
        value: Boolean,
        chamado: { default: null }
    },
    data() {
        return {
            observacao: "",
            avaliacao: 5,
            salvando: false
        };
    },
    computed: {
        show: {
            get() {
                return this.value;
            },
            set(value) {
                this.$emit("input", value);
            },
        },

        relato: function() {
            return this.chamado && this.chamado.tarefa ? this.chamado.tarefa.descricao : ''
        },

        relatoTecnico: function() {
            return this.chamado && this.chamado.tarefa.interacoes.length > 0 ? this.chamado.tarefa.interacoes[this.chamado.tarefa.interacoes.length - 1].descricao : ''
        }
    },
    methods: {
        aprovar() {
            this.salvando = true
            Service.aprovarTarefa({
                idtarefa: this.chamado.id,
                avaliacao: this.avaliacao,
                feedback: this.observacao
            }).then(res => {
                this.$emit('result', res.data.dados)
                this.observacao = ""
                this.avaliacao = 5
                this.show = false
            }).finally(() => {
                this.salvando = false
            })
        },

        recusar() {
            if (this.observacao.length == 0) return;
            this.salvando = true
            Service.recusarTarefa({
                idtarefa: this.chamado.id,
                feedback: this.observacao
            }).then(res => {
                this.$emit('result', res.data.dados)
                this.observacao = ""
                this.avaliacao = 5
                this.show = false
            }).finally(() => {
                this.salvando = false
            })
        }
    },
};
</script>
