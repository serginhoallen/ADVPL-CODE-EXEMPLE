<template>
    <v-card>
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
                >
                    <template v-slot:[`item.action`]="{ item }">
                        <v-btn @click="openPopup(item)" icon x-small>
                            <v-icon color="blue">mdi-pencil</v-icon>
                        </v-btn>
                        <v-btn @click="deletar(item)" icon x-small>
                            <v-icon color="red">mdi-delete</v-icon>
                        </v-btn>
                    </template>
                </v-data-table>
            </v-col>
        </v-row>
        <v-dialog
            v-model="popup"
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
                        <v-form ref="formSistema">
                            <v-row>
                                <v-col cols="9">
                                    <v-text-field dense v-model="itemSel.descricao" label="Descrição" :rules="requiredRule" />
                                </v-col>
                                <v-col cols="3">
                                    <v-text-field type="number" dense v-model="itemSel.renovacao_senha" label="Dias p/ Renovação" />
                                </v-col>
                            </v-row>
                            <v-row>
                                <v-col>
                                    <v-text-field dense v-model="itemSel.url" label="URL" />
                                </v-col>
                            </v-row>
                        </v-form>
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
import Service from "@/services/TIService";
import notify from "devextreme/ui/notify";

export default {
    name: "TabelaGenerica",
    components: {},
    data() {
        return {
            dados: [],
            headers: [
                { value: "descricao", text: "Descrição" },
                { value: "url", text: "URL" },
                { value: "renovacao_senha", text: "Renovação de Senha" },
                { value: "action", text: "Ações", sortable: false, width: '80px' }
            ],
            loading: false,
            popup: false,
            operacao: '',
            itemSel: {},
            requiredRule: [ (v) => !!v || 'Campo Obrigatório']
        };
    },
    methods: {
        async salvar() {
            if (!this.$refs.formSistema.validate()) {
                return notify(
                    {
                        message: "Campos Obrigatórios não preenchidos!",
                        position: { my: "top", at: "center", of: "#container" },
                        closeOnClick: true,
                    }, "error", 5000
                );
            }
            if (this.operacao == "edicao") {
                await Service.updateSistema(this.itemSel.id, this.itemSel).then((res) => {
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
                await Service.addSistema(this.itemSel).then((res) => {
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
            Service.getSistemas().then((res) => {
                this.dados = res.data.dados;
                this.loading = false;
            });
        },
        deletar(item) {
            if (confirm("Deseja realmente deletar?")) {
                Service.deleteSistema(item.id).then(() => {
                    this.carregar();
                });
            }
        },
        openPopup(dados) {
            if (dados) {
                this.itemSel = dados
                this.operacao = "edicao";
            }
            this.popup = true;
        },
        limpaPopup() {
            this.popup = false
            this.itemSel = {}
            this.operacao = "";
        }
    },

    mounted() {
        this.carregar()
    }
};
</script>
