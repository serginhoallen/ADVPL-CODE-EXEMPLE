<template>
    <v-container fluid>
        <v-card>
            <v-card-title>
                <v-text-field label="Busca" v-model="search" dense />
                <v-spacer />
                <v-btn small color="primary" @click="dlgDesbloqueio = true">DESBLOQUEIO MANUAL</v-btn>
            </v-card-title>
            <v-data-table
                :items="items"
                :headers="headers"
                group-by="nota"
                show-group-by
                disable-pagination
                dense
                :search="search"
            >
                <template v-slot:[`item.armazenamento`]="{ item }">
                    {{ $moment(item.armazenamento).format('DD/MM/YYYY HH:mm') }}
                </template>
                <template v-slot:[`item.criacao_aviso`]="{ item }">
                    {{ $moment(item.criacao_aviso).format('DD/MM/YYYY HH:mm') }}
                </template>
            </v-data-table>
        </v-card>
        <v-dialog v-model="dlgDesbloqueio" width="700px">
            <v-card>
                <v-card-title class="py-0 justify-center primary">
                    <p class="my-0 justify-center" style="color: white">Desbloqueio manual</p>
                    <v-spacer />
                    <v-btn class="my-0" icon dark @click="fechaDlg"><v-icon>mdi-close</v-icon></v-btn>
                </v-card-title>
                <v-card-text class="mt-5">
                    <v-row>
                        <v-col>
                            <v-text-field label="Chave NF" dense v-model="dlgChaveNF"/>
                        </v-col>
                        <v-col cols="2">
                            <v-btn small color="secondary" @click="buscaItens" :loading="dlgItensLoading">Buscar</v-btn>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-data-table 
                                :items="dlgItensBloq"
                                :key="id"
                                dense
                                :headers="dlgHeaders"
                                hide-default-footer
                            >
                                <template v-slot:[`item.quantidade`]="{ item }">
                                    {{ Number(item.quantidade) }}
                                </template>
                            </v-data-table>
                        </v-col>
                    </v-row>
                </v-card-text>
                <v-card-actions class="justify-center">
                    <v-btn color="success" @click="desbloquear" :loading="dlgItensLoading">LIBERAR ESTOQUE</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
    </v-container>
</template>

<script>
import Service from '@/services/LogisticaService'

export default {
    name: 'EstoquesBloqueadosSpark',

    data: () => {
        return {
            headers: [
                { value: "nota", text: "Nota", sortable: true },
                { value: "chavenf", text: "Chave", sortable: true },
                { value: "advicenumber", text: "Aviso", sortable: true },
                { value: "advicestate", text: "Sit. Aviso", sortable: true },
                { value: "codproduto", text: "Cód. Produto", sortable: true },
                { value: "produto", text: "Produto", sortable: true },
                { value: "lote", text: "Lote", sortable: true },
                { value: "quantidade", text: "Quantidade", sortable: true, align: 'end'},
                { value: "criacao_aviso", text: "Dt. Aviso", sortable: true },
                { value: "situacao", text: "Situação", sortable: true }

            ],
            items: [],
            search: '',
            dlgDesbloqueio: false,
            dlgChaveNF: '',
            dlgItensBloq: [],
            dlgItensLoading: false,
            dlgHeaders: [
                { value: "codigo", text: "Código", sortable: true },
                { value: "produto", text: "Descrição", sortable: true },
                { value: "quantidade", text: "Quantidade", sortable: true, align: 'right' },
                { value: "bloqueio", text: "Bloqueio", sortable: true, align: 'right' },
            ]
        }
    },

    mounted() {
        this.carregar()
    },

    methods: {
        carregar() {
            Service.getEstoqueBloqSpark().then(resp => {
                this.items = resp.data.dados
            })
        },

        buscaItens() {
            this.dlgItensLoading = true
            Service.getItensBloqSpark(this.dlgChaveNF).then(res => {
                this.dlgItensBloq = res.data.dados
            }).finally(() => {
                this.dlgItensLoading = false
            })
        },

        desbloquear() {
            this.dlgItensLoading = true
            Service.desbloquearItens(this.dlgChaveNF).then(res => {
                this.dlgItensBloq = res.data.dados
            }).finally(() => {
                this.dlgItensLoading = false
                this.fechaDlg()
                this.carregar()
            }) 
        },

        fechaDlg() {
            this.dlgDesbloqueio = false; 
            this.dlgItensBloq = []; 
            this.dlgChaveNF = ''
        }
    }
}
</script>