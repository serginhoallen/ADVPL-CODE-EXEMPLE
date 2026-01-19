<template>
    <v-container fluid>
        <v-card>
            <v-data-table 
                dense
                :headers="headers"
                :items="romaneios"
                :loading="loading"
                item-key="carga"
            >
                <template v-slot:top>
                    <v-row class="px-5">
                        <v-col cols="3">
                            <v-text-field dense v-model="search" label="Buscar" clearable append-icon="mdi-magnify"/>
                        </v-col>
                        <v-col cols="9">
                            <v-btn small color="primary" @click.stop="openNovo">Adicionar</v-btn>
                        </v-col>
                    </v-row>
                </template>

                <template v-slot:[`item.totalnotas`]="{ item }">
                    {{ item.itens.length }}
                </template>

                <template v-slot:[`item.montado`]="{ item }">
                    {{ item.montado ? $moment(item.montado).format('DD/MM/YYYY HH:mm') : '' }}
                </template>

                <template v-slot:[`item.actions`]="{ item }">
                    <v-btn icon small @click="editedItem = item; openNovo()" :disabled="Boolean(item.montado)"><v-icon color="blue">mdi-pencil</v-icon></v-btn>
                    <v-btn icon small @click="deletarRomaneio(item)" :disabled="Boolean(item.montado)"><v-icon color="red">mdi-trash-can</v-icon></v-btn>
                    <v-btn icon small @click="openAmarracao(item)" :disabled="Boolean(item.montado)"><v-icon color="green">mdi-book-plus-multiple</v-icon></v-btn>
                    <v-btn icon small @click="montaCarga(item)" v-if="!Boolean(item.montado)"><v-icon color="black">mdi-dump-truck</v-icon></v-btn>
                    <v-btn icon small @click="desmontaCarga(item)" v-if="Boolean(item.montado)"><v-icon color="black">mdi-undo-variant</v-icon></v-btn>
                    <v-btn icon small @click="imprimeRomaneio(item)" :disabled="!Boolean(item.montado)"><v-icon color="orange">mdi-cloud-print</v-icon></v-btn>
                </template>
            </v-data-table>
        </v-card>
        <!-- Dialogo de cadastro -->
        <v-dialog v-model="dlgNovo" width="800px" persistent>
            <v-card>
                <v-toolbar dense color="primary" dark>
                    <v-toolbar-title>Novo Romaneio</v-toolbar-title>
                </v-toolbar>
                <v-card-text class="pt-5">
                    <v-form ref="formNovo">
                        <v-row>
                            <v-col>
                                <v-text-field v-model="editedItem.descricao" label="Descrição" dense :rules="[$store.state.rules.requiredString]" />
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-autocomplete 
                                    return-object 
                                    :items="transportadoras" 
                                    item-text="A4_NREDUZ"
                                    v-model="editedItem.transportadora" 
                                    label="Transportadora" 
                                    dense 
                                    :rules="[$store.state.rules.requiredString]"
                                />
                            </v-col>
                        </v-row>
                        <v-row v-if="isMedilar">
                            <v-col>
                                <v-autocomplete 
                                    return-object 
                                    :items="veiculos" 
                                    v-model="editedItem.veiculo" 
                                    label="Veiculo" 
                                    dense 
                                    :rules="[$store.state.rules.requiredString]"
                                    :filter="filterObjectVeic"
                                    clearable
                                >
                                    <template v-slot:item="data">
                                        {{ data.item.DA3_PLACA + ' - ' + data.item.DA3_DESC }}
                                    </template>
                                    <template v-slot:selection="data">
                                        {{ data.item.DA3_PLACA + ' - ' + data.item.DA3_DESC }}
                                    </template>
                                </v-autocomplete>
                            </v-col>
                            <v-col>
                                <v-autocomplete 
                                    return-object 
                                    :items="motoristas" 
                                    v-model="editedItem.motorista" 
                                    label="Motorista" 
                                    dense 
                                    clearable
                                    :filter="filterObjectMotor"
                                >
                                    <template v-slot:item="data">
                                        {{ data.item.DA4_COD + ' - ' + data.item.DA4_NOME }}
                                    </template>
                                    <template v-slot:selection="data">
                                        {{ data.item.DA4_COD + ' - ' + data.item.DA4_NOME }}
                                    </template>
                                </v-autocomplete>
                            </v-col>
                        </v-row>
                    </v-form>
                </v-card-text>
                <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="red" class="my-2" @click="closeDlgNovo" small dark :loading="loading">
                        <v-icon left>mdi-close</v-icon>
                        Cancelar
                    </v-btn>
                    <v-btn color="secondary" class="my-2" @click="salvar" small dark :loading="loading">
                        <v-icon left>mdi-floppy</v-icon>
                        Salvar
                    </v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <!-- Dialogo de adição de itens -->
        <v-dialog v-model="dlgAmarracao" width="750px" persistent>
            <v-card>
                <v-toolbar dense color="primary" dark>
                    <v-toolbar-title>
                        Amarração de Notas
                    </v-toolbar-title>
                    <v-spacer />
                    <v-btn icon dark @click="closeAmarracao" small>
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text class="pt-5">
                    <v-row>
                        <v-col>
                            <v-text-field v-model="editedItem.carga" label="Carga" dense readonly/>
                        </v-col>
                        <v-col>
                            <v-text-field v-model="editedItem.transportadora" label="Transportadora" dense readonly/>
                        </v-col>
                        <v-col v-if="isMedilar">
                            <v-text-field v-model="editedItem.veiculo" label="Veiculo" dense readonly />
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-form @submit.prevent="addItem">
                                <v-text-field v-model="chavenf" label="Chave NF" dense ref="chave" />
                            </v-form>
                        </v-col>
                        <v-col cols=2>
                            <v-text-field :value="editedItem ? editedItem.itens.length : 0" label="Toal de NFs" dense readonly/>
                        </v-col>
                    </v-row>
                    <v-divider />
                    <v-row>
                        <v-col>
                            <v-data-table 
                                :headers="headersDet"
                                :items="editedItem.itens"
                                dense
                                :items-per-page="30"
                            >
                                <template v-slot:[`item.remover`]="{ item }">
                                    <v-btn small color="red" icon @click.stop="removeItem(item)"><v-icon>mdi-close</v-icon></v-btn>
                                </template>
                            </v-data-table>
                        </v-col>
                    </v-row>
                </v-card-text>
            </v-card>
        </v-dialog>
    </v-container>
</template>

<script>
import Service from '@/services/RomaneioService'
import Helpers from '@/services/HelpersService'

export default {
    name: 'RomaneiosPage',

    data() {
        return {
            romaneios: [],
            search: '',
            chavenf: '',
            dlgNovo: false,
            dlgAmarracao: false,
            editedItem: { itens: []},
            loading: false,
            transportadoras: [],
            veiculos: [],
            motoristas: [],
            headers: [
                { value: "carga", text: "Carga", sortable: true },
                { value: "descricao", text: "Descrição", sortable: true },
                { value: "totalnotas", text: "Notas", sortable: true },
                { value: "transportadora", text: "Transportadora", sortable: true },
                { value: "veiculo", text: "Veiculo", sortable: true },
                { value: "montado", text: "Montada Carga", sortable: true },
                { value: "actions", text: "Ações", sortable: true, width: '200px' },
            ],
            headersDet: [
                {text: 'Chaves NF', align: 'start', value: 'chavenf'},
                {text: 'Remover', align: 'center', value: 'remover', width: '100px'}
            ]
        }
    },

    mounted() {
        this.carregar()
    },

    methods: {
        carregar() {
            this.loading = true
            Service.getAll().then(resp => {
                this.romaneios = resp.data.dados
            }).finally(() => {
                this.loading = false
            })
            Helpers.comboTransportadoras().then(res => {
                this.transportadoras = res.data.dados
            })
            Helpers.comboVeiculos().then(res => {
                this.veiculos = res.data.dados
            })
            Helpers.comboMotoristas().then(res => {
                this.motoristas = res.data.dados
            })
        },

        openNovo() {
            this.dlgNovo = true
        },

        closeDlgNovo() {
            this.editedItem = { itens: []}
            this.dlgNovo = false
        },

        salvar() {
            if (!this.$refs.formNovo.validate()) return 
            this.loading = true
            let obj = {}
            obj.descricao = this.editedItem.descricao
            obj.transportadora = this.editedItem.transportadora.A4_NREDUZ 
            obj.recno_sa4 = this.editedItem.transportadora.R_E_C_N_O_

            if (this.editedItem.transportadora.A4_NREDUZ == 'MEDILAR') {
                obj.veiculo = this.editedItem.veiculo.DA3_DESC
                obj.recno_da3 = this.editedItem.veiculo.R_E_C_N_O_

                if (this.editedItem.motorista) {
                    obj.motorista = this.editedItem.motorista.DA4_NOME
                    obj.recno_da4 = this.editedItem.motorista.R_E_C_N_O_
                }
            }

            Service.postRomaneio(obj).then(resp => {
                if (resp.status == 201) {
                    let novo = resp.data.dados
                    novo.itens = []
                    this.romaneios.push(novo)
                    this.closeDlgNovo()
                    this.openAmarracao(novo)
                }
            }).catch(err => {
                console.log(err)
            }).finally(() => {
                this.loading = false
            })

        },

        addItem() {
            Service.postRomaneioItem({
                idromaneio: this.editedItem.id,
                chavenf: this.chavenf
            }).then(res => {
                this.editedItem.itens.push(res.data.dados)
            }).catch(err => console.log(err))
            this.chavenf = ''
            this.$refs.chave.focus()
        },

        openAmarracao(item) {
            this.editedItem = item 
            this.dlgAmarracao = true
        },

        montaCarga(item) {
            this.loading = true
            Service.montaCarga(item.id).then(res => {
                if (res.status == 200) {
                    this.carregar()
                }
            }).catch(err => {
                console.log(err)
            }).finally(() => {
                this.loading = false
            })
        },

        desmontaCarga(item) {
            this.loading = true
            Service.desmontaCarga(item.id).then(res => {
                if (res.status == 200) {
                    this.carregar()
                }
            }).catch(err => {
                console.log(err)
            }).finally(() => {
                this.loading = false
            })
        },

        removeItem(item) {
            Service.delItem(item.id).then(res => {
                if (res.status == 200) {
                    let index = this.editedItem.itens.find(i => i.id == item.id)
                    this.editedItem.itens.splice(index, 1)
                }
            })
        },

        imprimeRomaneio(item) {
            this.loading = true 
            Service.imprimir(item.id).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.setAttribute('download', item.carga + '.pdf');
                document.body.appendChild(fileLink);
                fileLink.click();
            }).finally(() => {
                this.loading = false
            })
        },

        deletarRomaneio(item) {
            if (!confirm('Confirma deleção de romaneio?')) return
            this.loading = true
            Service.deleteRomaneio(item.id).then(res => {
                let index = this.romaneios.findIndex(i => i.id == item.id)
                this.romaneios.splice(index, 1)
            }).finally(() => {  
                this.loading = false 
            })
        },

        closeAmarracao() {
            this.editedItem = { itens: []}
            this.dlgAmarracao = false
        },

        filterObjectVeic(item, queryText, itemText) {
            return (
                item.DA3_PLACA.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1 || item.DA3_DESC.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1
            );
        },

        filterObjectMotor(item, queryText, itemText) {
            return (
                item.DA4_COD.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1 || item.DA4_NOME.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1
            );
        },
    }, 

    computed: {
        isMedilar() {
            return this.editedItem.transportadora ? this.editedItem.transportadora.A4_NREDUZ == 'MEDILAR' || this.editedItem.transportadora == 'MEDILAR' : false
        }
    }
}
</script>
