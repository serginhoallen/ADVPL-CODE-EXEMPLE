<template>
    <v-container fluid>
        <v-row class="px-5">
            <v-col cols="3">
                <v-autocomplete 
                    label="Selecione o Motivo"
                    :items="lstMotivos"
                    item-text="valor"
                    item-value="id"
                    v-model="motivoSel"
                    dense
                    @change="changeMotivo"
                />
            </v-col>
        </v-row>
        <v-row> 
            <v-col>
                <v-card>
                    <v-card-title>Ocorrências</v-card-title>
                    <v-data-table 
                        dense
                        :headers="headers"
                        :items="lstOcorridos"
                        v-model="ocorridoSel"
                        :show-select="Boolean(motivoSel)"
                        @click:row="changeOcorrido($event)"
                        @item-selected="changeOcorrenciaSel($event)"
                    />
                </v-card>
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <v-card>
                    <v-card-title>Soluções para {{ descOcorrencia }}</v-card-title>
                    <v-data-table 
                        dense
                        :headers="headers"
                        :items="lstSolucoes"
                        v-model="solucoesSel"
                        :show-select="Boolean(idOcorrencia)"
                        @item-selected="changeSolucaoSel($event)"
                    />
                </v-card>
            </v-col>
        </v-row>
        <v-snackbar color="orange" dark v-model="ret.toast">{{ret.msg}}</v-snackbar>
    </v-container>
</template>

<script>
import Helpers from '@/services/HelpersService'

export default {
    name: "CadMotivosOcorridoSolucao",

    data: () => {
        return {
            lstMotivos: [],
            motivoSel: null,
            lstOcorridos: [],
            ocorridoSel: [],
            descOcorrencia: '',
            idOcorrencia: null,
            lstSolucoes: [],
            solucoesSel: [],
            headers: [
                { value: "chave", text: "Código", sortable: true },
                { value: "valor", text: "Valor", sortable: true }
            ],
            ret: {
                toast: false,
                msg: ''
            }
        }
    },

    created() {
        Helpers.getTabGenerica('T2', null, true).then(res => {
            this.lstMotivos = res.data.dados
        })
        Helpers.getTabGenerica('T3', null, true).then(res => {
            this.lstOcorridos = res.data.dados
        })
        Helpers.getTabGenerica('T4', null).then(res => {
            this.lstSolucoes = res.data.dados
        })
    },

    methods: {
        changeOcorrido(event) {
            let obj = this.lstOcorridos.find(i => i.id == event.id) 
            this.solucoesSel =  obj.filhos
            this.descOcorrencia = obj.valor
            this.idOcorrencia = obj.id
        },

        changeMotivo(event) {
            this.motivoSel = event 
            this.idOcorrencia = null 
            this.solucoesSel = []
            this.ocorridoSel = this.lstMotivos.find(i => i.id == event).filhos 
        },

        changeOcorrenciaSel(event) {
            if (event.value) {
                Helpers.postChild(this.motivoSel, event.item.id).then(resp => {
                    this.ret.msg = resp.data.mensagem
                }).catch(err => {
                    console.error(err)
                    this.ret.msg = err
                }).finally(() => {
                    this.ret.toast = true
                })
            } else {
                Helpers.deleteChild(this.motivoSel, event.item.id).then(resp => {
                    this.ret.msg = resp.data.mensagem
                }).catch(err => {
                    console.error(err)
                    this.ret.msg = err
                }).finally(() => {
                    this.ret.toast = true
                })
            }
        },

        changeSolucaoSel(event) {
            if (event.value) {
                Helpers.postChild(this.idOcorrencia, event.item.id).then(resp => {
                    this.ret.msg = resp.data.mensagem
                }).catch(err => {
                    console.error(err)
                    this.ret.msg = err
                }).finally(() => {
                    this.ret.toast = true
                })
            } else {
                Helpers.deleteChild(this.idOcorrencia, event.item.id).then(resp => {
                    this.ret.msg = resp.data.mensagem
                }).catch(err => {
                    console.error(err)
                    this.ret.msg = err
                }).finally(() => {
                    this.ret.toast = true
                })
            }
        }
    }
}
</script>