<template>
    <v-card>
        <v-card-title>
            <h5>{{title}}</h5>
        </v-card-title>
        <v-row>
            <v-col>
                <v-toolbar flat dense>
                    <v-btn color="secondary" @click="openPopup()" small>
                        <v-icon left>mdi-plus</v-icon>
                        Adicionar Novo
                    </v-btn>
                </v-toolbar>
                <v-data-table
                    dense
                    :items="dados"
                    :headers="headers"
                    :loading="loading"
                    v-model="itemSel"
                    single-select
                    item-key="id"
                    :show-select="checkbox"
                    @item-selected="handleSelect"
                >
                    <template v-slot:[`item.action`]="{ item }">
                        <v-btn @click="openPopup(item)" icon small>
                            <v-icon color="blue">mdi-pencil</v-icon>
                        </v-btn>
                        <v-btn @click="deletar(item)" icon small>
                            <v-icon color="red">mdi-delete</v-icon>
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
                            <v-text-field
                                dense
                                v-model="popup.valor"
                                label="Descrição"
                            />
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
</template>

<script>
import Service from "@/services/HelpersService";
import notify from "devextreme/ui/notify";

export default {
    name: "TabelaGenerica",
    components: {},
    props: {
        tabela: String,
        relacionado: { type: Number, default: null },
        title: String,
        checkbox: { type: Boolean, default: false },
        loadOnInit: { type: Boolean, default: true }
    },
    data() {
        return {
            dados: [],
            headers: [
                {
                    value: "chave",
                    text: "Código",
                    sortable: true,
                },
                {
                    value: "valor",
                    text: "Valor",
                    sortable: true,
                },
                {
                    value: "action",
                    text: "Ações",
                    sortable: false,
                    align: "center",
                },
            ],
            loading: false,
            popup: {
                ativo: false,
                valor: "",
                id: "",
                operacao: "",
            },
            itemSel: []
        };
    },
    methods: {
        async salvar() {
            if (this.popup.valor == "") {
                return notify(
                    {
                        message: "Descrição não pode ser vazio!",
                        position: { my: "top", at: "center", of: "#container" },
                        closeOnClick: true,
                    },
                    "error",
                    5000
                );
            }
            if (this.popup.operacao == "edicao") {
                await Service.editTabGenerica(this.popup.id, {
                    valor: this.popup.valor,
                    idrelacionado: this.relacionado
                }).then((res) => {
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
                await Service.newTabGenerica(this.tabela, {
                    valor: this.popup.valor,
                    idrelacionado: this.relacionado
                }).then((res) => {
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
            Service.getTabGenerica(this.tabela, this.relacionado).then((res) => {
                this.dados = res.data.dados;
                this.loading = false;
            });
        },
        deletar(item) {
            if (confirm("Deseja realmente deletar este parâmetro?")) {
                Service.deleteTabGenerica(item.id).then(() => {
                    this.carregar();
                });
            }
        },
        openPopup(dados) {
            if (dados) {
                this.popup.operacao = "edicao";
                this.popup.valor = dados.valor;
                this.popup.id = dados.id;
            }
            this.popup.ativo = true;
        },
        limpaPopup() {
            this.popup.valor = "";
            this.popup.id = "";
            this.popup.operacao = "";
            this.popup.ativo = false;
        },

        handleSelect(event) {
            if (event.value) {
                this.$emit('change', event.item)
            } else {
                this.$emit('change', null) 
            }
        }
    },

    mounted() {
        if (this.loadOnInit) {
            this.carregar();
        }   
    },

    watch: {
        relacionado: function(val, oldVal) {
            if (!val) {
                this.dados = []
            } else {
                this.carregar()
            }
        }
    }
};
</script>
