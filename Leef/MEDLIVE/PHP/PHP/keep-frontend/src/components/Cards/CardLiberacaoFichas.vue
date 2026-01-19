/** 
    Card para liberação de fichas de cliente
*/

<template>
    <v-card>
        <v-card-title class="pt-5">
            <p class="text-center">Ficha Cliente - Pendências de aprovação</p>
            <v-spacer />
            <v-btn @click="getFichas" small color="blue" dark :loading="fichasPendentes.tabela.loading" >
                <v-icon>mdi-refresh</v-icon>
                Atualizar
            </v-btn>
        </v-card-title>
        <v-data-table
            dense
            no-data-text="SEM FICHAS PENDENTES DE APROVAÇÃO"
            :headers="fichasPendentes.tabela.headers"
            :items="fichasPendentes.tabela.dados"
            :search="fichasPendentes.tabela.search"
            :loading="fichasPendentes.tabela.loading"
        >
            <template v-slot:[`item.liber_cadastro`]="{ item }">
                <v-chip v-if="item.liber_cadastro == 'S'" color="green" class="my-1" dark small>Liberado</v-chip>
                <v-chip v-else-if="item.liber_cadastro == 'N'" color="red" dark class="my-1" small>Recusado
                </v-chip>
                <v-btn
                    small
                    rounded
                    v-else-if="
                        $can('fichacliente_libcad') && !item.liber_cadastro
                    "
                    class="mx-2"
                    @click.stop="openFicha('cad', item)"
                    color="orange"
                    dark
                    >Liberar Cadastro
                </v-btn>
                <v-chip v-else color="orange" dark class="my-1"
                    >Pendente</v-chip
                >
            </template>
            <template v-slot:[`item.liber_comercial`]="{ item }">
                <v-chip
                    v-if="item.liber_comercial == 'S'"
                    color="green"
                    class="my-1"
                    dark
                    small
                    >Liberado
                </v-chip>
                <v-chip
                    v-else-if="item.liber_comercial == 'N'"
                    color="red"
                    dark
                    class="my-1"
                    small
                    >Recusado
                </v-chip>
                <v-btn
                    small
                    rounded
                    v-else-if="
                        $can('fichacliente_libcom') && !item.liber_comercial
                    "
                    class="mx-2"
                    @click.stop="openFicha('com', item)"
                    color="orange"
                    dark
                    >Liberar Comercial
                </v-btn>
                <v-chip v-else color="orange" dark class="my-1"
                    >Pendente</v-chip
                >
            </template>
            <template v-slot:[`item.liber_tecnica`]="{ item }">
                <v-chip
                    v-if="item.liber_tecnica == 'S'"
                    color="green"
                    class="my-1"
                    dark
                    small
                    >Liberado
                </v-chip>
                <v-chip
                    v-else-if="item.liber_tecnica == 'N'"
                    color="red"
                    dark
                    class="my-1"
                    small
                    >Recusado
                </v-chip>
                <v-btn
                    small
                    rounded
                    v-else-if="
                        $can('fichacliente_libtec') && !item.liber_tecnica
                    "
                    class="mx-2"
                    @click.stop="openFicha('tec', item)"
                    color="orange"
                    dark
                    >Liberar Técnica
                </v-btn>
                <v-chip v-else color="orange" dark class="my-1"
                    >Pendente</v-chip
                >
            </template>
            <template v-slot:[`item.liber_financeira`]="{ item }">
                <v-chip
                    v-if="item.liber_financeira == 'S'"
                    color="green"
                    class="my-1"
                    dark
                    small
                    >Liberado
                </v-chip>
                <v-chip
                    v-else-if="item.liber_financeira == 'N'"
                    color="red"
                    dark
                    class="my-1"
                    small
                    >Recusado
                </v-chip>
                <v-btn
                    small
                    rounded
                    v-else-if="
                        $can('fichacliente_libfin') && !item.liber_financeira
                    "
                    class="mx-2"
                    @click.stop="openFicha('fin', item)"
                    color="orange"
                    dark
                    >Liberar Financeiro
                </v-btn>
                <v-chip v-else color="orange" dark class="my-1"
                    >Pendente</v-chip
                >
            </template>
            <template v-slot:[`item.liber_fiscal`]="{ item }">
                <v-chip
                    v-if="item.liber_fiscal == 'S'"
                    color="green"
                    class="my-1"
                    dark
                    small
                    >Liberado
                </v-chip>
                <v-chip
                    v-else-if="item.liber_fiscal == 'N'"
                    color="red"
                    dark
                    class="my-1"
                    small
                    >Recusado
                </v-chip>
                <v-btn
                    small
                    rounded
                    v-else-if="
                        $can('fichacliente_libfis') && !item.liber_fiscal
                    "
                    class="mx-2"
                    @click.stop="openFicha('fis', item)"
                    color="orange"
                    dark
                    >Liberar Fiscal
                </v-btn>
                <v-chip v-else color="orange" dark class="my-1"
                    >Pendente</v-chip
                >
            </template>
            <template v-slot:[`item.consultor`]="{ item }">
                {{ item.usuario.nome.toUpperCase() }}
            </template>
            <template v-slot:[`item.created_at`]="{ item }">
                <span>{{ dataFormatada(item.created_at) }}</span>
            </template>
            <template v-slot:[`item.fantasia`]="{ item }">
                <span
                    >{{ item.fantasia || item.razao_social }} ({{
                        item.cnpjcpf
                    }})</span
                >
            </template>
        </v-data-table>
        <v-dialog v-model="fichasPendentes.popup">
            <v-card>
                <v-toolbar color="secondary" dark>
                    <v-toolbar-title>{{ tituloLib }}</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn dark icon @click="fichasPendentes.historico = true">
                        <v-icon>mdi-history</v-icon>
                    </v-btn>
                    <v-btn dark icon @click="fichasPendentes.detalhes = true">
                        <v-icon>mdi-newspaper-variant</v-icon>
                    </v-btn>
                    <v-btn v-if="fichasPendentes.fichaSel.documentos.length > 0" dark icon @click="fichasPendentes.documentos = true">
                        <v-icon>mdi-file-certificate-outline</v-icon>
                    </v-btn>
                    <v-btn dark icon @click="fichasPendentes.interacoes = true">
                        <v-icon>mdi-account-convert</v-icon>
                    </v-btn>
                </v-toolbar>
                <form-ficha-cliente-fin
                    v-if="fichasPendentes.tipoLib == 'fin'"
                    :ficha="fichasPendentes.fichaSel"
                    @cancelado="libCancelada"
                    @salvo="libSalva"
                />
                <form-ficha-cliente-fis
                    v-else-if="fichasPendentes.tipoLib == 'fis'"
                    :ficha="fichasPendentes.fichaSel"
                    @cancelado="libCancelada"
                    @salvo="libSalva"
                />
                <form-ficha-cliente-tec
                    v-else-if="fichasPendentes.tipoLib == 'tec'"
                    :ficha="fichasPendentes.fichaSel"
                    @cancelado="libCancelada"
                    @salvo="libSalva"
                />
                <form-ficha-cliente-com
                    v-else-if="fichasPendentes.tipoLib == 'com'"
                    :ficha="fichasPendentes.fichaSel"
                    @cancelado="libCancelada"
                    @salvo="libSalva"
                />
                <form-ficha-cliente-cad
                    v-else-if="fichasPendentes.tipoLib == 'cad'"
                    :ficha="fichasPendentes.fichaSel"
                    @cancelado="libCancelada"
                    @salvo="libSalva"
                />
            </v-card>
        </v-dialog>
        <v-dialog v-model="fichasPendentes.historico" persistent>
            <v-card>
                <v-toolbar scrollable color="secondary" dark>
                    <v-toolbar-title>Liberações</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn dark icon @click="fichasPendentes.historico = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>
                    <v-timeline dense>
                        <v-timeline-item
                            color="accent"
                            v-for="(item, key) in fichasPendentes.fichaSel.interacoes"
                            :key="key"
                        >
                            <template v-slot:icon>
                                <v-avatar v-if="item.usuario.foto != ''">
                                    <img :src="item.usuario.foto"/>
                                </v-avatar>
                            </template>
                            <v-card dense>
                                <v-card-title>{{ item.interacao }}</v-card-title>
                                <v-card-text>{{ item.usuario.nome }}</v-card-text>
                                <v-card-actions>
                                    {{ new Date(item.created_at).toLocaleTimeString() + ' ' + new Date(item.created_at).toLocaleDateString() }}
                                </v-card-actions>
                            </v-card>
                        </v-timeline-item>
                    </v-timeline>
                </v-card-text>
            </v-card>
        </v-dialog>
        <v-dialog v-model="fichasPendentes.detalhes" scrollable>
            <v-card>
                <v-toolbar scrollable color="secondary" dark>
                    <v-toolbar-title>Ficha</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn dark icon @click="fichasPendentes.detalhes = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>
                    <ficha-cliente-leitura :ficha="fichasPendentes.fichaSel"/>
                </v-card-text>
            </v-card>
        </v-dialog>
        <v-dialog v-model="fichasPendentes.documentos" max-width="700px">
            <v-card>
                <v-toolbar scrollable color="secondary" dark>
                    <v-toolbar-title>Documentos em anexo</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn dark icon @click="fichasPendentes.documentos = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>
                    <v-simple-table dense>
                        <template v-slot:default>
                            <thead>
                            <tr>
                                <th class="text-left">
                                    Nome
                                </th>
                                <th class="text-left">
                                    Baixar
                                </th>
                            </tr>
                            </thead>
                            <tbody>
                            <tr
                                v-for="item in fichasPendentes.fichaSel.documentos"
                                :key="item.id"
                            >
                                <td>{{ item.nome }}</td>
                                <td><v-btn icon @click="baixarDoc(item.id, item.nome)"><v-icon>mdi-file-download</v-icon></v-btn></td>
                            </tr>
                            </tbody>
                        </template>
                    </v-simple-table>
                </v-card-text>
            </v-card>
        </v-dialog>
        <v-dialog v-model="fichasPendentes.interacoes" persistent max-width="800px">
            <v-card>
                <v-toolbar scrollable color="secondary" dark>
                    <v-toolbar-title>Interações</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn dark icon @click="fichasPendentes.interacoes = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>
                    <v-timeline dense>
                        <v-timeline-item
                            color="accent"
                            v-for="(item, key) in fichasPendentes.fichaSel.interacoes_prospect"
                            :key="key"
                        >
                            <template v-slot:icon>
                                <v-avatar v-if="item.usuario.foto != ''">
                                    <img :src="item.usuario.foto"/>
                                </v-avatar>
                            </template>
                            <v-card dense>
                                <v-card-title>{{ item.interacao }}</v-card-title>
                                <v-card-text>{{ item.usuario.nome }}</v-card-text>
                                <v-card-actions>
                                    {{ new Date(item.datahora).toLocaleTimeString() + ' ' + new Date(item.datahora).toLocaleDateString() }}
                                </v-card-actions>
                            </v-card>
                        </v-timeline-item>
                    </v-timeline>
                </v-card-text>
            </v-card>
        </v-dialog>
    </v-card>
</template>

<script>
import FormFichaClienteFin from "@/components/Forms/FormFichaClienteFin";
import FormFichaClienteFis from "@/components/Forms/FormFichaClienteFis";
import FormFichaClienteTec from "@/components/Forms/FormFichaClienteTec";
import FormFichaClienteCom from "@/components/Forms/FormFichaClienteCom";
import FormFichaClienteCad from "@/components/Forms/FormFichaClienteCad";
import FichaClienteLeitura from "@/components/Forms/FichaClienteLeitura";

import FichaService from "@/services/FichaClienteService";

import Permissoes from "@/mixins/Permissoes";

export default {
    name: "CardLiberacaoFichas",

    components: {
        FormFichaClienteFin,
        FormFichaClienteFis,
        FormFichaClienteTec,
        FormFichaClienteCom,
        FormFichaClienteCad,
        FichaClienteLeitura,
    },

    props: {
        hideNoData: { type: Boolean, default: false },
    },

    mixins: [Permissoes],

    data: () => {
        return {
            fichasPendentes: {
                popup: false,
                fichaSel: { documentos: [] },
                tipoLib: null,
                historico: false,
                interacoes: false,
                detalhes: false,
                documentos: false,
                tabela: {
                    headers: [
                        { text: "Cliente", align: "start", sortable: true, value: "fantasia" },
                        { text: "Consultor", align: "start", sortable: true, value: "consultor" },
                        { text: "Prioridade", align: "end", sortable: true, value: "prioridade" },
                        { text: "Cadastro", align: "center", sortable: true, value: "liber_cadastro" },
                        { text: "Comercial", align: "center", sortable: true, value: "liber_comercial" },
                        { text: "Técnica", align: "center", sortable: true, value: "liber_tecnica" },
                        { text: "Fiscal", align: "center", sortable: true, value: "liber_fiscal" },
                        { text: "Financeira", align: "center", sortable: true, value: "liber_financeira" },
                        { text: "Data Sol.", align: "start", sortable: true, value: "created_at" }
                    ],
                    dados: [],
                    search: "",
                    loading: false,
                },
            }
        }
    },

    methods: {
        getFichas() {
            this.fichasPendentes.tabela.loading = true
            FichaService.pendentes().then((resp) => {
                if (!resp.data.erro) {
                    this.fichasPendentes.tabela.dados = resp.data.dados;
                }
            }).finally(() => this.fichasPendentes.tabela.loading = false);
        },
        openFicha(tipo, ficha) {
            this.fichasPendentes.tipoLib = tipo;
            this.fichasPendentes.fichaSel = ficha;
            this.fichasPendentes.popup = true;
        },
        libCancelada() {
            this.fichasPendentes.popup = false;
        },

        libSalva() {
            this.getFichas();
            this.fichasPendentes.popup = false;
        },

        dataFormatada(data) {
            return new Date(data).toLocaleString()
        },

        baixarDoc(id, nome) {
            FichaService.downloadDoc(id).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.setAttribute('download', nome);
                document.body.appendChild(fileLink);
                fileLink.click();
            });
        }
    },

    mounted() {
        this.getFichas();
    },

    computed: {
        tituloLib() {
            switch (this.fichasPendentes.tipoLib) {
                case "fin":
                    return "Liberação Financeira";
                case "fis":
                    return "Liberação Fiscal";
                case "tec":
                    return "Liberação Técnica";
                case "com":
                    return "Liberação Comercial";
                case "cad":
                    return "Liberação Cadastral";
                default:
                    return "";
            }
        },
    },
};
</script>