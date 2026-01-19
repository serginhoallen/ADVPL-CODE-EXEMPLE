<template>
    <v-card height="100%" v-if="tarefas.tabela.dados.filter(i => i.tipo != 'TI').length > 0">
        <v-card-title>
            <v-icon left color="secondary">mdi-clipboard-check-multiple-outline</v-icon>
            <span class="headline">Ações Pendentes</span>
        </v-card-title>
        <v-list two-line>
            <v-list-item-group>
                <template v-for="(tarefa, i) in tarefas.tabela.dados">
                    <v-list-item :key="tarefa.idtarefa" active-class="primary--text" v-if="tarefa.tipo == 'SAC'">
                        <template v-slot:default="{ active }">
                            <v-list-item-content>
                                <div v-if="active">
                                    <v-list-item-title class="font-weight-bold">
                                        <router-link
                                            target="_blank"
                                            :to="{ name: 'Editar SAC', params: { id: tarefa.dadosOrigem.idsac } }"
                                            >{{"Nº Protocolo: " + tarefa.dadosOrigem.idsac }}
                                        </router-link>
                                        <span style="font-weight: normal;font-size: 12px;" class="ml-3">Solicitante:
                                            {{tarefa.dadosOrigem.usuario.nome}}
                                        </span>
                                    </v-list-item-title>
                                    <div style="font-size: 11px" class="mt-4">
                                        {{ tarefa.descricao }}
                                    </div>
                                    <div class="mt-4" style="font-size: 11px">
                                        Interações:
                                    </div>
                                    <div class="mt-1" v-for="(int, j) in tarefa.interacoes" :key="j" style="font-size: 11px" >
                                        {{ new Date(int.created_at).toLocaleDateString() + " - " + int.descricao }}
                                    </div>
                                </div>
                                <div v-else>
                                    <v-list-item-title class="font-weight-bold">
                                        <router-link target="_blank" :to="{ name: 'Editar SAC', params: { id: tarefa.dadosOrigem.idsac } }">{{ "Nº Protocolo: " + tarefa.dadosOrigem.idsac }} </router-link>
                                        <span style="font-weight: normal;font-size: 12px;" class="ml-3">Solicitante:{{ tarefa.dadosOrigem.usuario.nome }}</span>
                                    </v-list-item-title>
                                    <v-list-item-subtitle
                                        class="text--primary mt-4"
                                        v-text="tarefa.descricao"
                                    ></v-list-item-subtitle>
                                </div>
                            </v-list-item-content>
                            <v-list-item-action>
                                <v-list-item-action-text> {{ new Date(tarefa.created_at).toLocaleString() }}</v-list-item-action-text>
                                <div class="d-flex">
                                    <v-menu v-model="tarefa.menuInteracao" :close-on-content-click="false" :nudge-width="350" offset-x>
                                        <template v-slot:activator="{ on, attrs }">
                                            <v-btn color="secondary" v-bind="attrs" v-on="on" icon>
                                                <v-icon>mdi-clipboard-list</v-icon>
                                            </v-btn>
                                        </template>
                                        <v-card>
                                            <v-card-text>
                                                <v-text-field label="Descrição" v-model="tarefa.descricaoint" @keyup.enter="interagirTarefa(tarefa)" />
                                            </v-card-text>
                                            <v-card-actions>
                                                <v-spacer></v-spacer>
                                                <v-btn color="secondary" text @click="tarefa.menuInteracao = false">Cancelar</v-btn>
                                                <v-btn color="secondary" text @click="interagirTarefa(tarefa)">Salvar</v-btn>
                                            </v-card-actions>
                                        </v-card>
                                    </v-menu>
                                    <v-btn icon @click.stop="concluir(tarefa)">
                                        <v-icon color="success">mdi-check</v-icon>
                                    </v-btn>
                                </div>
                            </v-list-item-action>
                        </template>
                    </v-list-item>
                    <v-list-item :key="tarefa.idtarefa" active-class="primary--text" v-else-if="tarefa.tipo != 'TI'">
                        <v-list-item-content>
                            <v-list-item-title class="font-weight-bold">
                                <span style="font-weight: normal;font-size: 12px;" class="ml-3">Solicitante:{{ tarefa.usuario.nome }}</span>
                            </v-list-item-title>
                            <v-list-item-subtitle class="text--primary mt-4" v-text="tarefa.descricao"></v-list-item-subtitle>
                        </v-list-item-content>
                        <v-list-item-action>
                            <v-list-item-action-text> {{ new Date(tarefa.created_at).toLocaleString() }}</v-list-item-action-text>
                            <v-btn icon @click.stop="concluir(tarefa)">
                                <v-icon color="success">mdi-check</v-icon>
                            </v-btn>
                        </v-list-item-action>
                    </v-list-item>
                    <v-divider :key="i"></v-divider>
                </template>
            </v-list-item-group>
        </v-list>
    </v-card>
</template>

<script>
import TarefaService from "@/services/TarefaService";
import notify from "devextreme/ui/notify.js";

export default {
    name: "CardTarefas",

    data: () => {
        return {
            tarefas: {
                tabela: {
                    dados: [],
                },
            },
        };
    },

    methods: {
        getTarefas() {
            TarefaService.getTarefas(
                JSON.parse(localStorage.usuario).idusuario,
                true,
                false
            ).then((res) => {
                this.tarefas.tabela.dados = res.data.dados;
            });
        },
        interagirTarefa(tarefa) {
            TarefaService.newInteracaoTarefa({
                idtarefa: tarefa.idtarefa,
                descricao: tarefa.descricaoint,
            }).then(() => {
                tarefa.menuInteracao = false;
                this.getTarefas();
            });
        },
        concluir(tarefa) {
            if (confirm("Deseja realmente concluir esta tarefa?")) {
                TarefaService.concluirTarefa(tarefa.idtarefa).then((res) => {
                    notify(
                        {
                            message: "Tarefa concluída com sucesso!",
                            position: { at: "center", my: "center" },
                        },
                        "success",
                        5000
                    );
                    this.getTarefas();
                });
            }
        },
    },

    mounted() {
        this.getTarefas();
    },
};
</script>