<template>
    <v-dialog v-model="show" max-width="800px" persistent>
        <v-card>
            <v-toolbar color="primary" dark dense>
                <v-toolbar-title>Nova Interação</v-toolbar-title>
            </v-toolbar>
            <v-card-text class="align-center justify-center py-2">
                <v-card v-if="timeline">
                    <v-card-text class="timeline">
                        <v-timeline dense>
                        <v-timeline-item color="accent" v-for="(item, key) in interacoes" :key="key">
                            <template v-slot:icon>
                                <v-avatar v-if="item.usuario" size="30">
                                    <img :src="item.usuario.foto"/>
                                </v-avatar>
                            </template>
                            <v-card dense>
                                <v-card-title><h6>{{ item.descricao }}</h6></v-card-title>
                                <v-card-text>{{ item.usuario ? item.usuario.nome : '' }}</v-card-text>
                                <v-card-actions class="py-0">
                                    {{ new Date(item.created_at).toLocaleTimeString() + ' ' + new Date(item.created_at).toLocaleDateString() }}
                                </v-card-actions>
                            </v-card>
                        </v-timeline-item>
                    </v-timeline>
                    </v-card-text>
                </v-card>
                <v-divider />
                <v-form ref="form">
                    <v-row>
                        <v-col>
                            <v-textarea label="Interação" v-model="interacao" dense :rows="5" :rules="[(v) => !!v || 'Campo não pode ser vazio!']" :disabled="!canInteract"/>
                        </v-col>
                        <v-col cols="3" v-if="showEffort || showDateTime">
                            <v-row v-if="showDateTime">
                                <v-datetime-picker 
                                        label="Data/Hora" 
                                        v-model="datafim"
                                        dateFormat="dd/MM/yyyy"
                                        :timePickerProps="{ format: '24hr' }"
                                        :textFieldProps="{ dense: true }"
                                        :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                    />
                            </v-row>
                            <v-row v-if="showEffort">
                                <v-text-field type="number" label="Esforço(hrs)" v-model="esforco" :rules="[(v) => !!v || 'Campo não pode ser vazio!']" :disabled="!canInteract"/>
                            </v-row>
                        </v-col>
                    </v-row>
                </v-form>
            </v-card-text>
            <v-card-actions class="pb-2 justify-center">
                <v-btn color="success" :dark="canInteract" @click="salvar" :loading="loading" :disabled="!canInteract">Confirmar</v-btn>
                <v-btn color="error" dark @click="$emit('result', false); show = false">Cancelar</v-btn>
            </v-card-actions>
        </v-card>
    </v-dialog>
</template>

<script>
import Service from '@/services/TarefaService'

export default {
    name: 'DlgInteracaoTarefa',
    props: {
        value: Boolean,
        idtarefa: { },
        returnInteract: { default: false, type: Boolean },
        timeline: { default: false, type: Boolean },
        canInteract: { default: true, type: Boolean },
        showEffort: { default: false, type: Boolean },
        showDateTime: { default: false, type: Boolean }
    },

    data() {
        return {
            loading: false,
            interacao: '',
            esforco: null,
            datafim: new Date(),
            interacoes: []
        }
    },

    methods: {
        salvar() {
            if (!this.$refs.form.validate()) return 
            if (this.returnInteract) {
                this.$emit('result', { interacao: this.interacao, esforco: this.esforco, created_at: this.datafim })
                this.interacao = ''
                this.esforco = null
                this.show = false
            } else {
                this.loading = true
                Service.newInteracaoTarefa({
                    idtarefa: this.idtarefa,
                    descricao: this.interacao,
                    esforco: this.esforco,
                    created_at: this.datafim
                }).then(resp => {
                    this.$emit('result', true); 
                    this.interacao = ''
                    this.show = false
                    this.interacoes.push(resp.data.dados)
                }).finally(() => {
                    this.loading = false
                })
            }
        },

        loadInteracoes() {
            Service.getInteracaoTarefa(this.idtarefa).then(res => {
                this.interacoes = res.data.dados
            })
        }
    },

    computed: {
        show: {
            get() {
                return this.value
            },
            set(value) {
                this.interacao = ''
                this.esforco = null
                this.datafim = new Date()
                this.loading = false
                this.$emit('input', value)
            }
        }
    },

    watch: {
        idtarefa: {
            deep: true,
            immediate: true,
            handler: function (val, oldVal) {
                if (val != oldVal && this.timeline) {
                    this.loadInteracoes()
                }
            }
        },
    }
}
</script>


<style scoped>
    .timeline {
        height: 250px;
        overflow-y: auto;
    }
</style>