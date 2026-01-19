
<template>
    <v-container fluid>
        <v-card>
            <v-card-title>
                <v-row>
                    <v-col cols="4">
                        <v-select 
                            dense
                            v-model="especialidadeSel"
                            :items="especialidadesMedlive"
                            item-text="descricao"
                            item-value="id"
                            placeholder="Selecione a Especialidade"
                            no-data-text="Nenhuma Especialidade cadastrada"
                            @input="carregaEspecialidade"
                            :disabled="carregando"
                        />
                    </v-col>
                    <v-col>
                        <v-btn small color="secondary" @click="dlgNovaEspecialidade = true">
                            <v-icon>mdi-plus</v-icon> 
                            Cadastrar Especialidades
                        </v-btn>
                    </v-col>
                </v-row>
            </v-card-title>
            <v-card-text>
                <v-divider />
                <v-row>
                    <v-col>
                        <v-card elevation="1">
                            <v-card-title>Produtos vinculados</v-card-title>
                            <v-data-table 
                                :loading="ldgEspMedlive"
                                dense
                                :items="produtosEspecialidade"
                                :headers="headersProdEsp"
                            >
                                <template v-slot:item.acoes="{ item }">
                                    <v-btn x-small color="red" dark @click.native="vincularProduto(item, false)">Desvincular</v-btn>
                                </template>
                            </v-data-table>
                        </v-card>
                    </v-col>
                    <v-col>
                        <v-card elevation="1">
                            <v-card-title>Especialidades Datasus</v-card-title>
                            <v-data-table 
                                :loading="ldgEspDatasus"
                                v-model="especialidadesDatasusSel"
                                dense
                                :show-select="especialidadeSel != null"
                                item-key="idespecialidade"
                                :items="especialidadesDatasus"
                                :headers="headerEspDatasus"
                                @item-selected="vincularEspecialidade"
                            />
                        </v-card>
                    </v-col>
                </v-row>
                <v-divider />
                <v-row>
                    <v-col>
                        <v-card-title>
                            Produtos Protheus
                            <v-spacer />
                                <v-text-field
                                    v-model="buscaProd"
                                    append-icon="mdi-magnify"
                                    label="Filtrar"
                                    single-line
                                    hide-details
                                    clearable
                                ></v-text-field>
                        </v-card-title>
                        <v-data-table 
                            :search="buscaProd"
                            dense 
                            :loading="ldgProdutos"
                            :items="produtosProtheus"
                            :headers="headersProdProtheus"
                        >
                            <template v-slot:item.acoes="{ item }">
                                <v-btn 
                                    x-small 
                                    color="secondary" 
                                    :dark="especialidadeSel != null" 
                                    :disabled="especialidadeSel == null" 
                                    @click.native="vincularProduto(item, true)"
                                >
                                    Vincular
                                </v-btn>
                            </template>
                        </v-data-table>
                    </v-col>
                </v-row>
            </v-card-text>
        </v-card>
        <v-dialog v-model="dlgNovaEspecialidade" width="350">
            <v-card>
                <v-toolbar color="primary" dark dense>
                    <v-toolbar-title>Nova Especialidade</v-toolbar-title>
                </v-toolbar>
                <v-card-text class="mt-5">
                    <v-form ref="formEsp">
                        <v-text-field 
                            v-model="descNovo" 
                            dense 
                            :rule="[(v) => !!v || 'Campo não pode ser vazio!']" 
                            placeholder="Descrição"
                        />
                    </v-form>
                </v-card-text>
                <v-card-actions class="mt-1 pb-2 justify-center">
                    <v-btn color="success" dark @click="salvarEspecialidade" :loading="salvando" small>Salvar</v-btn>
                    <v-btn color="error" dark @click="dlgNovaEspecialidade = false; descNovo = ''; " small>Cancelar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
    </v-container>
</template>

<script>
import Service from "@/services/EspecialidadeService";

export default {
    name: "CadastroEspecialidades",
    
    data() {
        return {
            ldgEspDatasus: false,
            ldgEspMedlive: false,
            ldgProdutos: false,
            especialidadesMedlive: [],
            especialidadesDatasus: [],
            especialidadesDatasusSel: [],
            especialidadeSel: null,
            dlgNovaEspecialidade: false,
            salvando: false,
            descNovo: '',
            produtosEspecialidade: [],
            produtosProtheus: [],
            buscaProd: '',
            headerEspDatasus: [
                { text: "Descrição", align: "left", sortable: true, value: "descricao" }
            ],
            headersProdEsp: [
                { text: "Código", align: "left", sortable: true, value: "produto.B1_COD" },
                { text: "Descrição", align: "left", sortable: true, value: "produto.B1_DESC" },
                { text: "Ações", align: "left", sortable: true, value: "acoes" }
            ],
            headersProdProtheus: [
                { text: "Código", align: "left", sortable: true, value: "B1_COD" },
                { text: "Descrição", align: "left", sortable: true, value: "B1_DESC" },
                { text: "Ações", align: "left", sortable: true, value: "acoes" }
            ]
        };
    },

    methods: {
        carregar() {
            this.ldgEspDatasus = true 
            this.ldgEspMedlive = true 
            
            Promise.all([Service.getEspecialidadesDatasus(), Service.getEspecialidadesMedlive()]).then(values => {
                this.especialidadesDatasus = values[0].data.dados
                this.especialidadesMedlive = values[1].data.dados
            }).finally(() => {
                this.ldgEspDatasus = false 
                this.ldgEspMedlive = false 
            })
        },

        carregarProdProtheus() {
            this.ldgProdutos = true
            Service.listaProdutos(this.especialidadeSel).then(res => {
                this.produtosProtheus = res.data.dados
            }).finally(() => {
                this.ldgProdutos = false
            })
        },

        salvarEspecialidade() {
            if (!this.$refs.formEsp.validate()) return

            this.salvando = true
            Service.postEspecialidadesMedlive({descricao: this.descNovo}).then(res => {
                if (!res.data.erro) {
                    this.dlgNovaEspecialidade = false 
                    this.especialidadesMedlive.push(res.data.dados)
                }
            }).finally(() => {
                this.salvando = false
            })
        },

        carregaEspecialidade(event) {
            this.ldgEspMedlive = true 
            Service.showEspecialidade(event).then(resp => {
                this.produtosEspecialidade = resp.data.dados.produtos
                this.especialidadesDatasusSel = resp.data.dados.datasus
            }).finally(() => {
                this.ldgEspMedlive = false 
            })
            this.carregarProdProtheus()
        },

        vincularEspecialidade(event) {
            this.ldgEspDatasus = true
            Service.vincDatasus(this.especialidadeSel, event.item.idespecialidade, event.value).catch(err => {
                console.log(err)
            }).finally(() => {
                this.ldgEspDatasus = false
            })
        },

        vincularProduto(item, op) {
            console.log([item, op])
            this.ldgEspMedlive = true
            Service.vincProduto(this.especialidadeSel, (op ? item.R_E_C_N_O_ : item.recno_sb1), op).then(res => {
                if (op) {
                    this.produtosEspecialidade.push({...res.data.dados, produto: item, recno_sb1: item.R_E_C_N_O_})
                    this.produtosProtheus.splice(this.produtosProtheus.indexOf(item), 1)
                } else {
                    this.produtosProtheus.push(item.produto)
                    this.produtosEspecialidade.splice(this.produtosEspecialidade.indexOf(item), 1)
                }
            }).catch(err => {
                console.log(err)
            }).finally(() => {
                this.ldgEspMedlive = false
            })
        }
    },

    mounted() {
        this.carregar()
    },

    computed:{
        carregando: function() {
            return this.ldgProdutos || this.ldgEspDatasus || this.ldgEspMedlive
        }
    }
};
</script>

<style scoped>
.combo_nucleos {
    width: 50vh;
}
</style>