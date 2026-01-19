<template>
    <v-card>
        <v-toolbar dense color="secondary" dark>
            <v-toolbar-title>
                <span>{{ title }}</span>
            </v-toolbar-title>
        </v-toolbar>
        <v-card-text>
            <v-form ref="form">
                <v-row v-if="!cancelamento">
                    <v-col>
                        <v-datetime-picker 
                            label="Data/Hora" 
                            v-model="datafim"
                            dateFormat="dd/MM/yyyy"
                            :timePickerProps="{ format: '24hr' }"
                            :textFieldProps="{ dense: true }"
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field type="number" v-model="esforco" dense :rules="[(v) => !!v || 'Campo não pode ser vazio!']" label="Esforço"/>
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <v-textarea v-model="interacao" label="Interação" dense :rows="4" :rules="[(v) => !!v || 'Campo não pode ser vazio!']" />
                    </v-col>
                </v-row>
            </v-form>
        </v-card-text>
        <v-card-actions class="pb-2 justify-center">
            <v-btn color="success" dark @click="executar" :loading="salvando">Confirmar</v-btn>
            <v-btn v-if="!persistent" color="error" dark @click="$emit('handle-cancel')">Cancelar</v-btn>
        </v-card-actions>
    </v-card>
</template>

<script>
import Service from '@/services/TarefaService'
export default {
    name: 'FormFinalizacaoTarefa',

    props: {
        dados: { default: null },
        persistent: { default: false },
        title: { default: 'Finalização de Tarefa' },
        cancelamento: { default: false }
    },

    data: () => {
        return {
            interacao: '',
            esforco: '',
            datafim: new Date()
        }
    },

    methods: {
        executar() {
            if (!this.$refs.form.validate()) return 

            this.datafim = this.datafim.toLocaleString('UTC', { timeZone: 'America/Sao_Paulo' })

            if (this.cancelamento) {
                Service.cancelar({ interacao: this.interacao, 'idtarefa': this.dados.id, datafim: this.datafim, esforco: this.esforco }).then(res => {
                    if (res.status == 200) {
                        this.$emit('handle-finish', res.data.dados)
                    }
                })
            } else {
                Service.finalizar({ interacao: this.interacao, 'idtarefa': this.dados.id, datafim: this.datafim, esforco: this.esforco }).then(res => {
                    if (res.status == 200) {
                        this.$emit('handle-finish', res.data.dados)
                    }
                })
            }
        },
    }
}
</script>