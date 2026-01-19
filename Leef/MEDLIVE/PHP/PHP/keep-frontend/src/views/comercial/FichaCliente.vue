
<template>
    <v-container fluid>
        <v-toolbar elevation="0" dense>
            <v-spacer></v-spacer>
            <json-excel :data="tabela.dados">
                <v-btn icon color="#0088a3">
                    <v-icon>mdi-download</v-icon>
                </v-btn>
            </json-excel>
            <v-btn icon @click="getFichasCliente"
                ><v-icon color="#0088a3">mdi-reload</v-icon></v-btn
            >
            <v-checkbox
                v-if="$can('comercial_fichacliente_checkout')"
                dense
                v-model="filtroCheckout"
                @change="getFichasCliente"
                label="Apenas sem Checkout"
                style="max-width: 280px"
                class="mr-5 mt-6"
            />
            <v-select 
                v-model="filtroSegmento"
                :items="segmentos"
                dense
                class="mr-5 mt-5"
                label="Segmento"
                @change="getFichasCliente"
            />
            <v-autocomplete
                clearable
                v-model="filtroVendedor"
                :items="vendedores"
                item-text="A3_NOME"
                item-value="A3_COD"
                multiple
                label="Filtrar Vendedores"
                style="max-width: 280px"
                dense
                class="mr-5 mt-5"
                small-chips
                @change="getFichasCliente"
            />
            <v-text-field
                style="max-width: 360px"
                prepend-inner-icon="mdi-magnify"
                v-model="tabela.search"
                label="Buscar"
                single-line
                hide-details
                dense
                class="float-right search"
            />
        </v-toolbar>
        <v-dialog v-model="popup.ativo">
            <v-card>
                <ficha-cliente-leitura :ficha="popup.dados" />
            </v-card>
        </v-dialog>
        <v-dialog
            v-model="timeline.ativo"
            max-width="40%"
            content-class="scroll"
            class="scroll"
        >
            <v-card>
                <v-toolbar color="primary">
                    <span class="headline white--text">Tracker da Ficha</span>
                    <v-spacer></v-spacer>
                    <v-btn icon @click="timeline.ativo = false"
                        ><v-icon color="white">mdi-close</v-icon></v-btn
                    >
                </v-toolbar>
                <div style="display: flex; justify-content: center">
                    <v-timeline dense>
                        <v-timeline-item
                            color="accent"
                            v-for="(item, key) in timeline.dados"
                            :key="key"
                        >
                            <template v-slot:icon>
                                <v-avatar v-if="item.usuario.foto != ''">
                                    <img :src="item.usuario.foto" />
                                </v-avatar>
                            </template>
                            <v-card dense>
                                <v-card-title>{{ item.acao }}</v-card-title>
                                <v-card-text>{{
                                    item.usuario.nome
                                }}</v-card-text>
                                <v-card-actions>{{
                                    new Date(
                                        item.updated_at
                                    ).toLocaleTimeString() +
                                    " " +
                                    new Date(
                                        item.updated_at
                                    ).toLocaleDateString()
                                }}</v-card-actions>
                            </v-card>
                        </v-timeline-item>
                    </v-timeline>
                </div>
            </v-card>
        </v-dialog>
        <v-data-table
            :headers="tabela.headers"
            :items="tabela.dados"
            :loading="tabela.loading"
            :search="tabela.search"
        >
            <template
                v-for="(h, index) in tabela.headers"
                v-slot:[`item.${h.value}`]="{ item }"
            >
                <div v-if="h.template == true" :key="index">
                    <v-icon v-if="item[h.value] == 'S'" color="green" >mdi-check-circle</v-icon>
                    <v-icon v-else-if="item[h.value] == 'N'" color="red" >mdi-checkbox-blank-circle</v-icon>
                    <v-icon v-else-if="item[h.value] == null" color="orange" >mdi-alert-circle</v-icon>
                </div>
                <div v-if="!h.template" :key="index">
                    {{ item[h.value] }}
                </div>
            </template>
            <template v-slot:[`item.action`]="{ item }">
                <v-btn icon small @click="openPopup(item)">
                    <v-icon color="blue">mdi-clipboard-text</v-icon>
                </v-btn>
                <v-btn icon small @click="openTimeline(item)">
                    <v-icon color="orange">mdi-timeline-text</v-icon>
                </v-btn>
                <v-btn icon small @click="deletePopup.dados = item; deletePopup.show = true" :disabled="item.codigo_protheus != null">
                    <v-icon color="red">mdi-trash-can</v-icon>
                </v-btn>
                <v-btn icon small @click="docPopup.dados = item.documentos; docPopup.show = true">
                    <v-icon color="black">mdi-file-certificate-outline</v-icon>
                </v-btn>
                <v-btn icon small @click="checkoutItem = item; checkoutModal = true" v-if="$can('comercial_fichacliente_checkout')" :disabled="item.checkout != null">
                    <v-icon color="green">mdi-marker-check</v-icon>
                </v-btn>
            </template>
            <template v-slot:item.limite_cred="{ item }">
                {{ Number(item.limite_cred).toLocaleString() }}
            </template>
        </v-data-table>
        <confirm-dialog v-model="deletePopup.show" @result="deletarFicha($event)">
            <br>
            <h3>Tem certeza que deseja deletar a ficha de {{ deletePopup.dados.razao_social }}?</h3>
            <br>
        </confirm-dialog>
        <v-dialog v-model="docPopup.show" max-width="700px">
            <v-card>
                <v-toolbar scrollable color="secondary" dark>
                    <v-toolbar-title>Documentos em anexo</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn dark icon @click="docPopup.show = false">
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
                                v-for="item in docPopup.dados"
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
        <v-snackbar v-model="checkout" :color="clrCheckout" dark>{{ msgCheckout }}</v-snackbar>
        <v-dialog v-model="checkoutModal" persistent max-width="450">
            <v-card>
                <v-toolbar color="secondary" dark>
                    <v-toolbar-title>Checkout Financeiro</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn dark icon @click="checkoutModal = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-container>
                    <v-form>
                        <v-row>
                            <v-col>
                                <v-textarea
                                    v-model="checkoutObs"
                                    label="Observações"
                                />
                            </v-col>
                        </v-row>
                    </v-form>
                </v-container>
                <v-card-actions class="justify-center">
                    <v-btn class="my-2" color="green" dark @click="checkoutFicha()">Confirmar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
    </v-container>
</template>

<style>
.zoom-out {
    zoom: 85%;
}
.scroll::-webkit-scrollbar {
    width: 0.5em;
    height: 0.6em;
}
.scroll::-webkit-scrollbar-track {
    background-color: #0c4b56;
    box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
    -webkit-box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
}
.scroll::-webkit-scrollbar-thumb {
    background-color: #417783;
    outline: 1px solid #417783;
}
</style>

<script>
import Service from "@/services/FichaClienteService";
import Helpers from '@/services/HelpersService'
import FichaClienteLeitura from '@/components/Forms/FichaClienteLeitura'
import JsonExcel from "vue-json-excel";
import ConfirmDialog from '@/components/Shared/ConfirmDialog'
import FichaService from "@/services/FichaClienteService";
import Permissoes from "@/mixins/Permissoes";

export default {
    name: "FichaCliente",
    components: {
        JsonExcel,
        FichaClienteLeitura,
        ConfirmDialog
    },
    mixins: [Permissoes],
    data() {
        return {
            checkout: false,
            clrCheckout: 'success',
            msgCheckout: '',
            checkoutModal: false,
            checkoutObs: '',
            checkoutItem: {},
            timeline: {
                ativo: false,
                dados: {},
            },
            popup: {
                ativo: false,
                dados: {},
            },
            deletePopup: {
                dados: {},
                show: false
            },
            docPopup: {
                dados: {},
                show: false
            },
            tabela: {
                loading: false,
                search: "",
                dados: [],
                headers: [
                    {
                        text: "CNPJ",
                        align: "left",
                        sortable: false,
                        value: "cnpjcpf",
                    },
                    {
                        text: "Nome",
                        align: "left",
                        sortable: false,
                        value: "fantasia",
                    },
                    {
                        text: "Cidade",
                        align: "left",
                        sortable: false,
                        value: "cidade",
                    },
                    {
                        text: "Cadastro",
                        sortable: true,
                        align: "center",
                        value: "liber_cadastro",
                        template: true,
                    },
                    {
                        text: "Técnica",
                        sortable: true,
                        align: "center",
                        value: "liber_tecnica",
                        template: true,
                    },
                    {
                        text: "Financeira",
                        sortable: true,
                        align: "center",
                        value: "liber_financeira",
                        template: true,
                    },
                    {
                        text: "Fiscal",
                        sortable: true,
                        align: "center",
                        value: "liber_fiscal",
                        template: true,
                    },
                    {
                        text: "Comercial",
                        sortable: true,
                        align: "center",
                        value: "liber_comercial",
                        template: true,
                    },
                    {
                        text: "Lim. Crédito",
                        align: "right",
                        sortable: true,
                        value: "limite_cred",
                    },
                    {
                        text: "Cód. Protheus",
                        align: "left",
                        sortable: false,
                        value: "codigo_protheus",
                    },
                    {
                        text: "Ações",
                        sortable: false,
                        value: "action",
                    },
                ],
            },
            vendedores: [],
            segmentos: [
                {value: '', text: 'Todos'},
                {value: '000001', text: 'Público'},
                {value: '000002', text: 'Privado'}
            ],
            filtroVendedor: [],
            filtroCheckout: false,
            filtroSegmento: ''
        };
    },
    mounted() {
        this.getFichasCliente();
        this.montaCombos()
    },
    computed: {},
    methods: {
        getFichasCliente() {
            this.tabela.loading = true;
            Service.lista(this.filtroVendedor, this.filtroCheckout, this.filtroSegmento).then((res) => {
                this.tabela.dados = res.data.dados;
                this.tabela.loading = false;
            });
        },
        openPopup(item) {
            this.popup.ativo = true;
            this.popup.dados = item;
        },
        openTimeline(item) {
            this.timeline.ativo = true;
            this.timeline.dados = item.tracker;
        },
        deletarFicha(event) {
            if (!event) return

            this.tabela.loading = true
            Service.deletarFicha(this.deletePopup.dados.idficha).finally(() => {
                this.getFichasCliente()
            })
        },
        async montaCombos() {
            const response = await Helpers.comboVendedores()
            this.vendedores = response.data.dados
        },
        baixarDoc(id, nome) {
            FichaService.downloadDoc(id).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.setAttribute('download', nome + '.pdf');
                document.body.appendChild(fileLink);
                fileLink.click();
            });
        },
        checkoutFicha() {
            FichaService.checkoutFicha(this.checkoutItem.idficha, this.checkoutObs).then(resp => {
                if (resp.status == 200 && !resp.data.erro) {
                    this.checkoutItem.checkout = 1
                    this.msgCheckout = 'Checkout registrado'
                    this.clrCheckout = 'success'
                    this.checkout = true
                    this.getFichasCliente()
                } else {
                    this.msgCheckout = resp.data.mensagem
                    this.clrCheckout = 'error'
                    this.checkout = true
                }
                this.checkoutObs = ''
                this.checkoutItem = {}
                this.checkoutModal = false
            })
        }
    },
};
</script>
