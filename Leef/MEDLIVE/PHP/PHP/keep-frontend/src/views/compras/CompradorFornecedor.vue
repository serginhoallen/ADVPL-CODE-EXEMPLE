<template>
    <v-container fluid>
        <v-card>
            <v-row>
                <v-col>
                    <v-toolbar flat dense>
                        <v-btn color="secondary" @click="openPopup()" small>
                            <v-icon left>mdi-plus</v-icon>
                            Adicionar Novo
                        </v-btn>
                        <v-spacer />
                        <v-text-field v-model="search" label="Busca" dense/>
                    </v-toolbar>
                    <v-data-table
                        dense
                        :items="dados"
                        :headers="headers"
                        :loading="loading"
                        single-select
                        item-key="id"
                        :search="search"
                        disable-pagination
                        hide-default-footer
                    >
                        <template v-slot:[`item.action`]="{ item }">
                            <v-btn @click="openPopup(item)" icon x-small>
                                <v-icon color="blue" size="17">mdi-pencil</v-icon>
                            </v-btn>
                            <v-btn @click="deletar(item)" icon x-small>
                                <v-icon color="red" size="17">mdi-delete</v-icon>
                            </v-btn>
                        </template>
                    </v-data-table>
                </v-col>
            </v-row>
            <v-dialog
                v-model="popup.ativo"
                persistent
                max-width="600px"
                id="popup"
            >
                <v-card>
                    <v-toolbar color="#224c62" dense>
                        <span class="headline white--text">Cadastro</span>
                        <v-spacer></v-spacer>
                        <v-btn icon @click="limpaPopup" small>
                            <v-icon color="white">mdi-close</v-icon>
                        </v-btn>
                    </v-toolbar>
                    <v-card-text>
                        <v-container fluid>
                            <v-row>
                                <v-col>
                                    <v-autocomplete 
                                        dense
                                        :items="fornecedores"
                                        item-text="A2_NOME"
                                        item-value="A2_COD"
                                        label="Fornecedor"
                                        v-model="popup.codigo"
                                    />
                                </v-col>  
                            </v-row>
                            <v-row>
                                <v-col>
                                    <v-autocomplete 
                                        dense
                                        label="Comprador"
                                        :items="compradores"
                                        item-text="Y1_NOME"
                                        item-value="Y1_NOME"
                                        v-model="popup.comprador"
                                    />
                                </v-col>    
                            </v-row>
                        </v-container>
                    </v-card-text>
                    <v-card-actions>
                        <v-spacer></v-spacer>
                        <v-btn color="red" class="my-2" @click="limpaPopup" small dark>
                            <v-icon left>mdi-close</v-icon>
                            Cancelar
                        </v-btn>
                        <v-btn color="secondary" class="my-2" @click="salvar" small>
                            <v-icon left>mdi-floppy</v-icon>
                            Salvar
                        </v-btn>
                    </v-card-actions>
                </v-card>
            </v-dialog>
        </v-card>
    </v-container>
</template>

<script>
import Service from "@/services/ComprasService";
import Helpers from "@/services/HelpersService";
import notify from "devextreme/ui/notify";

export default {
    name: "CompradorFornecedor",
    data() {
        return {
            dados: [],
            fornecedores: [],
            compradores: [],
            search: '',
            headers: [
                { value: "codigo", text: "Código", sortable: true },
                { value: "nome", text: "Nome", sortable: true },
                { value: "comprador", text: "Comprador", sortable: true },
                { value: "action", text: "Ações", sortable: true, width: '90px' },
            ],
            loading: false,
            popup: {
                ativo: false,
                id: null,
                codigo: '',
                nome: "",
                comprador: "",
                operacao: "",
            }
        };
    },
    methods: {
        async salvar() {
            this.popup.nome = this.fornecedores.find(i => i.A2_COD == this.popup.codigo).A2_NOME
            if (this.popup.operacao == "edicao") {
                await Service.editCompradorFornecedor(this.popup.id, this.popup).then((res) => {
                    notify(
                        {
                            message: "Editado com sucesso",
                            position: {
                                my: "top",
                                at: "top",
                                of: "#container",
                            },
                            closeOnClick: true,
                        },
                        "success",
                        5000
                    );
                });
            } else {
                await Service.newCompradorFornecedor(this.popup).then((res) => {
                    notify(
                        {
                            message: "Criado com sucesso",
                            position: {
                                my: "top",
                                at: "top",
                                of: "#container",
                            },
                            closeOnClick: true,
                        },
                        "success",
                        5000
                    );
                });
            }
            this.carregar();
            this.limpaPopup();
        },
        carregar() {
            this.loading = true;
            Service.getCompradorFornecedor().then((res) => {
                this.dados = res.data.dados;
                this.loading = false;
            });
            Helpers.comboComprador().then(res => {
                this.compradores = res.data.dados
            })
            Helpers.comboFornecedores().then(res => {
                this.fornecedores = res.data.dados
            })
        },
        deletar(item) {
            if (confirm("Deseja realmente deletar este parâmetro?")) {
                Service.deleteCompradorFornecedor(item.id).then(() => {
                    this.carregar();
                });
            }
        },
        openPopup(dados) {
            if (dados) {
                this.popup.id = dados.id
                this.popup.operacao = "edicao"
                this.popup.codigo = dados.codigo
                this.popup.nome = dados.nome
                this.popup.comprador = dados.comprador
            }
            this.popup.ativo = true;
        },
        limpaPopup() {
            this.popup.id = null
            this.popup.operacao = ""
            this.popup.codigo = ""
            this.popup.nome = ""
            this.popup.comprador = ""
            this.popup.ativo = false
        },
    },

    mounted() {
        this.carregar(); 
    }
};
</script>
