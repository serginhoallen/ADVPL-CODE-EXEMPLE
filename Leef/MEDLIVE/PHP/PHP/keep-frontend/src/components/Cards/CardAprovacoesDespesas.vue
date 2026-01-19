<template>
    <v-card height="100%" v-if="despesas.tabela.dados.length > 0">
        <v-card-title>
            <v-icon left color="secondary">mdi-clipboard-check-multiple-outline</v-icon>
            <span class="headline">Aprovações de Despesas</span>
        </v-card-title>
        <v-list two-line>
            <v-list-item-group>
                <template v-for="(despesa, i) in despesas.tabela.dados">
                    <v-list-item :key="despesa.iddespesa" active-class="primary--text" v-if="despesa.status != 4">
                        <template v-slot:default="{ active }">
                            <v-list-item-content>
                                <div>
                                    <v-list-item-title class="font-weight-bold">
                                        <span style="font-weight: normal;font-size: 12px;" class="ml-3">
                                            {{"Nº: " + despesa.iddespesa }}
                                        </span>
                                        <span style="font-weight: normal;font-size: 12px;" class="ml-3">
                                            Solicitante:
                                            {{despesa.Solicitante}}
                                        </span>
                                        <span style="font-weight: normal;font-size: 12px;" class="ml-3">
                                            R$:
                                            {{Number(despesa.valor).toLocaleString(undefined, {minimumFractionDigits: 2, maximumFractionDigits: 2})}}
                                        </span>
                                        <span style="font-weight: normal;font-size: 12px;" class="ml-3">
                                            Vencimento: {{ dataFormatada(despesa.vencimento) }}
                                        </span>
                                    </v-list-item-title>
                                    <div style="font-size: 11px" class="mt-4">
                                        {{ despesa.descricao }}
                                    </div>
                                    <div class="mt-4" style="font-size: 11px">
                                        Centro de Custo: {{despesa.DescCCusto}} <span v-if="despesa.rateio > 0">(Rateio)</span>
</div>
                                    <div class="mt-4" style="font-size: 11px">
                                        Natureza: {{despesa.DescNatureza}}
                                    </div>
                                    <div class="mt-4" style="font-size: 11px">
                                        Fornecedor: {{despesa.FornecDesc}}
                                    </div>
                                    <div class="mt-4" style="font-size: 11px">
                                        Nº Nota: {{despesa.nronota}}
                                    </div>
                                    <div class="mt-4" style="font-size: 11px" v-if="despesa.aprovadores.length > 0">
                                        Aprovadores:
                                    </div>
                                    <div class="mt-1" v-for="(aprova, j) in despesa.aprovadores" :key="'aprova_' + j" style="font-size: 11px">
                                        <span>{{ aprova.nome + ' - ' }}</span>
                                        <v-chip v-if="aprova.status == 0"
                                                color="grey"
                                                dark
                                                class="my-1"
                                                small>
                                            Pendente
                                        </v-chip>
                                        <v-chip v-if="aprova.status == 1"
                                                color="green"
                                                class="my-1"
                                                dark
                                                small>
                                            Aprovado
                                        </v-chip>
                                        <v-chip v-if="aprova.status == 2"
                                                color="red"
                                                dark
                                                class="my-1"
                                                small>
                                            Reprovado
                                        </v-chip><span style="font-weight: normal;font-size: 12px;" class="ml-3" v-if="aprova.status != 0"> - {{ aprova.observacao }}</span>
                                    </div>
                                    <div class="mt-4" style="font-size: 11px" v-if="despesa.anexos.length > 0">
                                        Anexos:
                                    </div>
                                    <div class="mt-1" v-for="(anex, k) in despesa.anexos" :key="'anex_' + k" style="font-size: 11px">
                                        <a :href="anex.path" target="_blank">{{ anex.descricao }}</a>
                                    </div>
                                </div>
                            </v-list-item-content>
                            <v-list-item-action>
                                <v-list-item-action-text> {{ new Date(despesa.created_at).toLocaleString() }}</v-list-item-action-text>
                                <div class="d-flex">
                                    <v-btn icon @click.stop="modal(despesa);">
                                        <v-icon color="success">mdi-check</v-icon>
                                    </v-btn>
                                    <v-btn icon @click.stop="modal(despesa);">
                                        <v-icon color="red">mdi-close</v-icon>
                                    </v-btn>
                                </div>
                            </v-list-item-action>
                        </template>
                    </v-list-item>
                    <v-divider :key="i"></v-divider>
                </template>
            </v-list-item-group>
        </v-list>
        <v-dialog persistent v-model="dialogAprovador" width="50%">
            <v-card>
                <v-card-title>
                    <span class="headline">Alterar Despesa {{ despe.iddespesa }}</span>
                </v-card-title>
                <v-card-text>
                    <v-container dense="true">
                        <v-row>
                            <v-col cols="12">
                                <h3>JUSTIFICATIVA/INTERAÇÃO:</h3>
                                <v-textarea v-model="despe.observacao" :rules="[$store.state.rules.requiredString]" />
                            </v-col>
                        </v-row>

                    </v-container>
                </v-card-text>
            </v-card>
            <v-card class="pt-4">
                <v-card-title class="pt-4">
                    <span class="headline">Anexos</span>
                </v-card-title>
                <v-card-text>
                    <v-container dense="true">
                        <v-row>
                            <v-col>
                                <file-drag-drop :flat="true" :chips="true" @fileinput="despe.anexos = $event" />
                            </v-col>
                        </v-row>
                    </v-container>
                </v-card-text>
            </v-card>
            <v-card class="pt-4">
                <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="secondary" @click="dialogAprovador = false; resetDialog()">Fechar</v-btn>
                    <v-btn color="green" @click="dialogAprovador = false; aprovar()"><v-icon color="success">mdi-check</v-icon>Aprovar</v-btn>
                    <v-btn color="red" @click="dialogAprovador = false; reprovar()"><v-icon color="red">mdi-close</v-icon>Reprovar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
    </v-card>


</template>

<script>
import Service from '@/services/DespesasService'
import notify from "devextreme/ui/notify.js";
import moment from 'moment';
import FileDragDrop from "@/components/FileDragDrop";

export default {
    name: "CardAprovacoesDespesas",
    components: { FileDragDrop },
    data: () => {
        return {
            dialogAprovador: false,
            despe: {},
            despesas: {
                tabela: {
                    dados: [],
                },
            }
        };
    },

    methods: {
        getDespesasAprov() {
            Service.getDespesas(null, null,
                JSON.parse(localStorage.usuario).idusuario, '4', '0', null
            ).then((res) => {
                this.despesas.tabela.dados = res.data.dados;
            });
        },
        dataFormatada(data) {
            return moment(data).format('DD/MM/YYYY')
        },
        modal(despesa) {
            this.resetDialog();
            this.dialogAprovador = true;
            this.despe = despesa;
            this.despe.anexos = [];
        },
        aprovar() {
            const dados = Service.preparaForm(this.despe);
            let form = new FormData
            for (let key in dados) {
                if ((key !== 'anexos') && (key !== 'aprovadores')) {
                    form.append(key, dados[key]);
                    //     console.log(key + '-' + dados[key])
                }
            }
            if (dados.anexos != null) {
                for (let index = 0; index < dados.anexos.length; index++) {
                    let file = dados.anexos[index];
                    form.append('anexos[' + index + ']', file);
                }
            }
            form.append('status', 1);
            form.append('observacao', this.despe.observacao);
            form.append('idusuario', JSON.parse(localStorage.usuario).idusuario);
            if (confirm("Deseja realmente APROVAR esta despesa?")) {
                Service.aprovarDespesaAprovador(form).then((res) => {
                    notify(
                        {
                            message: "Despesa Aprovada com sucesso!",
                            position: { at: "center", my: "center" },
                        },
                        "success",
                        5000
                    );
                    this.getDespesasAprov();
                });
            }
        },
        reprovar() {
            const dados = Service.preparaForm(this.despe);
            let form = new FormData
            for (let key in dados) {
                if ((key !== 'anexos') && (key !== 'aprovadores')) {
                    form.append(key, dados[key]);
                    //     console.log(key + '-' + dados[key])
                }
            }
            if (dados.anexos != null) {
                for (let index = 0; index < dados.anexos.length; index++) {
                    let file = dados.anexos[index];
                    form.append('anexos[' + index + ']', file);
                }
            }
            form.append('status', 2);
            form.append('observacao', this.despe.observacao);
            form.append('idusuario', JSON.parse(localStorage.usuario).idusuario);
            if (confirm("Deseja realmente REPROVAR esta despesa?")) {
                Service.aprovarDespesaAprovador(form).then((res) => {
                    notify(
                        {
                            message: "Despesa Reprovada com sucesso!",
                            position: { at: "center", my: "center" },
                        },
                        "success",
                        5000
                    );
                    this.getDespesasAprov();
                });
            }
        },
        resetDialog() {
            this.despe.observacao = ''
            this.despe.anexos = []
        }
    },

    mounted() {
        this.getDespesasAprov();
        this.resetDialog();
    },
};
</script>
