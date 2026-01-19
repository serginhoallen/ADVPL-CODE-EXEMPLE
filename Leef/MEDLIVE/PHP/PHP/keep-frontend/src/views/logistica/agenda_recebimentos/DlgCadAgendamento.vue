<template>
    <v-dialog v-model="show" width="800px" persistent>
        <v-card>
            <v-card-title style="background-color:#224c62">
                    <span class="headline white--text">Cadastro de Agendamento</span>
            </v-card-title>
            <v-card-text>
                <v-container fluid>     
                    <v-row>
                        <v-col>
                            <v-autocomplete 
                                dense
                                label="Nota Fiscal"
                                v-model.lazy="data.recno_sf1"
                                :items="notas"
                                item-text="F1_DOC"
                                item-value="R_E_C_N_O_"
                                :multiple="mode == 'I'"
                                small-chips
                            />
                        </v-col>
                    </v-row>    
                    <v-row>
                        <v-col>
                            <v-text-field 
                                dense
                                v-model.lazy="data.observacoes"
                                label="Observações"
                            />
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-text-field 
                                v-model.lazy="data.transportadora"
                                label="Transportadora"
                            />
                        </v-col>
                        <v-col cols="4">
                            <v-text-field v-model.lazy="data.data_prevista" type="datetime-local" label="Data Prevista" />
                        </v-col>
                    </v-row>                  
                </v-container>
            </v-card-text>     
            <v-card-actions class="pb-2">
                <v-spacer></v-spacer>    
                <v-btn color="secondary" class="" @click="closeDialog">Cancelar</v-btn>
                <v-btn color="secondary" class="" @click="salvarAgendamento">Salvar</v-btn>
            </v-card-actions>          
        </v-card>   
    </v-dialog>
</template>

<script>
import Service from "@/services/LogisticaService";

export default {
    name: 'DlgCadAgendamento',

    props: {
        value: Boolean,
        mode: { type: String, default: 'I' },
        data: { default: {} }
    },

    data: () => {
        return {
            notas: []
        }
    },

    computed: {
        show: {
            get() {
                return this.value
            },
            set(value) {
                this.$emit('input', value)
            }
        }
    },

    beforeMount() {
        this.getNotas()
    },

    methods: {
        closeDialog() {
            this.show = false
        },

        getNotas() {
            Service.notasAClassific().then(resp => {
                if (resp.status == 200) {
                    this.notas = resp.data.dados
                }
            })
        },

        salvarAgendamento() {
            let form = {}
            form.recno_sf1 = this.data.recno_sf1
            form.data_prevista = new Date(this.data.data_prevista)
            form.observacoes = this.data.observacoes
            form.transportadora = this.data.transportadora
            if (this.mode == 'E') {
                Service.putAgendamentoRec(form, this.data.idagendamento).then(resp => {
                    if (resp.status == 200) {
                        this.$emit('result', {
                            color: 'green',
                            mensagem: 'Agendamento salvo com sucesso!',
                            visible: true,
                            error: false
                        })
                    } else {
                        this.$emit('result', {
                            color: 'red',
                            mensagem: resp.data.mensagem,
                            visible: true,
                            error: true
                        })
                    }
                })
            } else if (this.mode == 'I') {
                Service.postAgendamentoRec(form).then(resp => {
                    if (resp.status == 201) {
                        this.$emit('result', {
                            color: 'green',
                            mensagem: 'Agendamento salvo com sucesso!',
                            visible: true,
                            error: false
                        })
                    } else {
                        this.$emit('result', {
                            color: 'red',
                            mensagem: resp.data.mensagem,
                            visible: true,
                            error: true
                        })
                    }
                })
            }
        },
    }
}
</script>