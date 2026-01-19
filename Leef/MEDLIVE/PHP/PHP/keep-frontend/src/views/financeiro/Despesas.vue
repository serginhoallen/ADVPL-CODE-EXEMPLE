<template>
    <v-container id="container" fluid>
        <v-card shaped class="pt-4">
            <v-toolbar flat dense>
                <span class="headline">Despesas</span>
                <v-dialog persistent v-model="dialogDespesa" width="90%">
                    <template v-slot:activator="{ on }">
                        <v-btn color="secondary" v-on="on" style="margin-left:10px; max-width:20px" @click="isCreation()"><v-icon>mdi-plus</v-icon></v-btn>
                    </template>
                    <v-card>
                        <v-card-title>
                            <span class="headline" v-if="opEdit==false">Cadastrar Despesa</span>
                            <span class="headline" v-if="opEdit==true">Alterar Despesa {{ despe.iddespesa }}</span>
                        </v-card-title>
                        <v-card-text>
                            <v-container dense="true">
                                <v-row>
                                    <v-col cols="12">
                                        <h3>Descrição:</h3>
                                        <v-text-field v-model="despe.descricao" :rules="[$store.state.rules.requiredString]" />
                                    </v-col>
                                </v-row>
                                <v-row>
                                    <v-col cols="6">
                                        <h3>Vencimento: </h3>
                                        <v-text-field type="date" v-model="despe.vencimento" :rules="[$store.state.rules.requiredString]" />
                                    </v-col>
                                    <v-col cols="6">
                                        <h3>Status:</h3>
                                        <v-select :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                                  :items="statusList"
                                                  v-model="despe.status"></v-select>

                                    </v-col>
                                </v-row>
                                <v-row>
                                    <v-col>
                                        <h3>Centro de Custo:</h3>
                                        <v-autocomplete :items="ccustos"
                                                        v-model="despe.ccusto"
                                                        item-text="descricao"
                                                        item-value="CTT_CUSTO"></v-autocomplete>
                                    </v-col>
                                    <v-col cols="2">
                                        <h3>Rateio:</h3>
                                        <v-checkbox label="Rateio"
                                                    v-model="despe.rateio" true-value="1" false-value="0"></v-checkbox>
                                    </v-col>
                                    <v-col>
                                        <h3>Natureza:</h3>
                                        <v-autocomplete :items="naturezas"
                                                        v-model="despe.natureza"
                                                        item-text="descricao"
                                                        item-value="ED_CODIGO"></v-autocomplete>
                                    </v-col>

                                </v-row>
                                <v-row>
                                    <v-col>
                                        <h3>Fornecedor:</h3>
                                        <v-autocomplete :items="fornecedores"
                                                        v-model="despe.fornecedor"
                                                        item-text="descricao"
                                                        item-value="A2_CGC"></v-autocomplete>
                                    </v-col>
                                    <v-col>
                                        <h3>Nro Nota:</h3>
                                        <v-text-field v-model="despe.nronota" />
                                    </v-col>
                                </v-row>
                                <v-row>
                                    <v-col>
                                        <h3>Valor:</h3>
                                        <money class="title" v-model="despe.valor"></money>
                                    </v-col>
                                </v-row>


                            </v-container>
                        </v-card-text>
                    </v-card>
                    <v-card class="pt-4">
                        <v-card-title class="pt-4">
                            <span class="headline">Aprovadores</span>
                        </v-card-title>
                        <v-card-text>
                            <v-container dense="true">

                                <v-row>
                                    <v-col>
                                        <v-row>
                                            <v-col cols="9">
                                                <v-autocomplete :items="aprovadoresList"
                                                                v-model="aprovador"
                                                                item-text="nome"
                                                                item-value="idusuario"
                                                                label="Adicionar Aprovador"
                                                                return-object></v-autocomplete>
                                            </v-col>
                                            <v-col>
                                                <v-btn color="secondary" @click="AddAprovador()" style="margin-left:10px; max-width:20px"><v-icon>mdi-plus</v-icon></v-btn>
                                            </v-col>
                                        </v-row>
                                        <v-row>
                                            <v-col>

                                                <v-simple-table dense>
                                                    <template v-slot:[`aprov.id`]="{ aprov }">
                                                    </template>
                                                    <template v-slot:default>
                                                        <thead>
                                                            <tr>
                                                                <th class="text-left">
                                                                    ID
                                                                </th>
                                                                <th class="text-left">
                                                                    Nome
                                                                </th>
                                                                <th class="text-left">
                                                                    Status
                                                                </th>
                                                                <th class="text-left">
                                                                    JUSTIFICATIVA/INTERAÇÃO
                                                                </th>
                                                                <th class="text-left">
                                                                    &nbsp;
                                                                </th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <tr v-for="aprov in despe.aprovadores"
                                                                :key="aprov.idusuario">
                                                                <td>{{ aprov.idusuario }}</td>
                                                                <td>{{ aprov.nome }}</td>
                                                                <td>
                                                                    <span v-if="aprov.status==0 ">{{ 'PENDENTE' }}</span>
                                                                    <span v-if="aprov.status==1">{{ 'APROVADA' }}</span>
                                                                    <span v-if="aprov.status==2">{{ 'REPROVADA' }}</span>
                                                                </td>
                                                                <td>{{ aprov.observacao }}</td>
                                                                <td>
                                                                    <v-icon v-if="aprov.status==0 && (aprov.idusuario != 61 || activeADM==true)  " medium @click="deletaAprovador(aprov)" color="red">
                                                                        mdi-delete
                                                                    </v-icon>
                                                                </td>
                                                            </tr>
                                                        </tbody>
                                                    </template>

                                                </v-simple-table>
                                            </v-col>
                                        </v-row>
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

                                        <v-simple-table dense>
                                            <template v-slot:[`anex.id`]="{ anex }">
                                            </template>
                                            <template v-slot:default>
                                                <thead>
                                                    <tr>
                                                        <th class="text-left">
                                                            ID
                                                        </th>
                                                        <th class="text-left">
                                                            Descrição
                                                        </th>
                                                        <th class="text-left">
                                                            Ver
                                                        </th>
                                                        <th class="text-left">
                                                            &nbsp;
                                                        </th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr v-for="anex in despe.anexosList"
                                                        :key="anex.id">
                                                        <td>{{ anex.id }}</td>
                                                        <td>{{ anex.descricao }}</td>
                                                        <td><a :href="anex.path" target="_blank">clique aqui</a></td>
                                                        <td>
                                                            <v-icon medium @click="deletaAnexo(anex)" color="red" v-if="activeADM==true">
                                                                mdi-delete
                                                            </v-icon>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </template>

                                        </v-simple-table>
                                    </v-col>
                                </v-row>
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
                            <v-btn color="secondary" @click="dialogDespesa = false; resetDialog()">Fechar</v-btn>
                            <v-btn color="secondary" @click="dialogDespesa = false; cadastraDespesa()">Salvar</v-btn>
                        </v-card-actions>
                    </v-card>
                </v-dialog>
                <v-spacer></v-spacer>
                <v-select label="Filtrar Status"
                          :items="statusListADM"
                          v-model="stfiltro"
                          @change="buscaDespesas()"></v-select>
                <v-spacer></v-spacer>
                <v-text-field clearable
                              dense
                              v-model="vencfiltro"
                              append-icon="mdi-magnify"
                              style="max-width:200px"
                              label="Vencimento"
                              type="date"
                              class="search mr-6"
                              @change="buscaDespesas()" />
                <v-spacer></v-spacer>
                <v-text-field clearable
                              dense
                              v-model="despesas.search"
                              append-icon="mdi-magnify"
                              style="max-width:200px"
                              label="Buscar Despesa"
                              class="search mr-6" />
            </v-toolbar>
            <v-container fluid>
                <v-row>
                    <v-col>
                        <v-data-table dense
                                      no-data-text="Não existem despesas."
                                      :loading="despesas.loading"
                                      :headers="despesas.headers"
                                      :items="despesas.dados"
                                      :search="despesas.search">
                            <template v-slot:[`item.vencimento`]="{ item }">
                                <span v-if="item.vencimento">{{ moment(item.vencimento).format('DD/MM/YYYY') }}</span>
                            </template>
                            <template v-slot:[`item.valor`]="{item}" data-type="number">
                                {{new Number(item.valor).toLocaleString(undefined, {minimumFractionDigits: 2, maximumFractionDigits: 2}) }}
                            </template>
                            <i18n-n tag="span" :value="100" format="currency" locale="pt-BR">
                                <template #integer="slotProps">
                                    <span style="font-weight: bold">{{ item.valor }}</span>
                                </template>
                            </i18n-n>
                            <template v-slot:[`item.status`]="{ item }">
                                <span v-if="item.status==0 ">{{ 'NOVA' }}</span>
                                <span v-if="item.status==1">{{ 'LANÇADO' }}</span>
                                <span v-if="item.status==2">{{ 'APROVADA' }}</span>
                                <span v-if="item.status==3">{{ 'REPROVADA' }}</span>
                                <span v-if="item.status==4">{{ 'CONCLUÍDA' }}</span>
                            </template>
                            <template v-slot:[`item.actions`]="{ item }">
                                <v-icon medium @click="imprimir(item.iddespesa)" color="grey">
                                    mdi-cloud-print
                                </v-icon>
                                <v-icon medium @click="editaDespesa(item)" color="blue" v-if="activeADM==true ">
                                    mdi-pencil
                                </v-icon>
                                <v-icon medium @click="deletaDespesa(item)" color="red" v-if="activeDel==true ">
                                    mdi-delete
                                </v-icon>
                            </template>
                        </v-data-table>
                    </v-col>
                </v-row>

                <!-- APROVAÇÕES DE DESPESAS  v-if="despesasaprov.length > 0" -->
                <v-row class="pt-4">
                    <v-col>
                        <span class="headline">Aprovações</span>
                        <v-data-table dense
                                      no-data-text="Não existem despesas."
                                      :loading="despesasaprov.loading"
                                      :headers="despesasaprov.headers"
                                      :items="despesasaprov.dados"
                                      :search="despesasaprov.search">
                            <template v-slot:[`item.vencimento`]="{ item }">
                                <span v-if="item.vencimento">{{ moment(item.vencimento).format('DD/MM/YYYY') }}</span>
                            </template>
                            <template v-slot:[`item.valor`]="{item}">
                                {{new Number(item.valor).toLocaleString(undefined, {minimumFractionDigits: 2, maximumFractionDigits: 2}) }}
                            </template>
                            <template v-slot:[`item.status`]="{ item }">
                                <span v-if="item.status==0 ">{{ 'NOVA' }}</span>
                                <span v-if="item.status==1">{{ 'LANÇADO' }}</span>
                                <span v-if="item.status==2">{{ 'APROVADA' }}</span>
                                <span v-if="item.status==3">{{ 'REPROVADA' }}</span>
                                <span v-if="item.status==4">{{ 'CONCLUÍDA' }}</span>
                            </template>
                            <template v-slot:[`item.actions`]="{ item }">
                                <v-icon medium @click="imprimir(item.iddespesa)" color="grey">
                                    mdi-cloud-print
                                </v-icon>
                            </template>
                        </v-data-table>
                    </v-col>
                </v-row>
            </v-container>
        </v-card>
    </v-container>
</template>

<script>
    import Service from '@/services/DespesasService'
    import Helpers from '@/services/HelpersService'
    import moment from 'moment'
    import notify from "devextreme/ui/notify.js";
    import Permissoes from "@/mixins/Permissoes";
    import FileDragDrop from "@/components/FileDragDrop";

    export default {
        name: 'despesas',
        components: { FileDragDrop },
        inheritAttrs: false,
        mixins: [Permissoes],

        data() {
            return {
                moment: null,
                dialogDespesa: false,
                tableAprovacoes: true,
                despe: {},
                activeADM: false,
                activeDel: (JSON.parse(localStorage.usuario).admin == true) ? true : false,
                iddespesa: '',
                opEdit: false,
                descricao: '',
                ccusto: '',
                ccustos: [],
                stfiltro: null,
                vencfiltro: null,
                aprovadoresList: [],
                aprovador: '',
                naturezas: [],
                natureza: '',
                fornecedores: [],
                fornecedor: '',
                vencimento: new Date().toLocaleDateString(),
                userLogado: JSON.parse(localStorage.usuario).idusuario,
                userLogadoADM: JSON.parse(localStorage.usuario).adminDespesas,
                nronota : "",
                valor: 0,
                status: "",
                selectedStatus: 0,
                statusListADM: [
                    { value: "0", text: "NOVA" },
                    { value: "1", text: "LANÇADO" },
                    { value: "2", text: "APROVADA" },
                    { value: "3", text: "REPROVADA" },
                    { value: "4", text: "CONCLUÍDA" }
                ],
                statusList: [
                    { value: "0", text: "NOVA" }
                ],
                timeline: {
                    ativo: false,
                    dados: {},
                },
                filtros: {
                    ccusto: [],
                    natureza: []
                },
                todasDespesas: [],
                despesasaprov: {
                    dados: [],
                    search: this.$route.query.search,
                    loading: false,
                    headers: [
                        { text: 'ID', value: 'iddespesa', sortable: true, align: "left" },
                        { text: 'Descrição', value: 'descricao', sortable: true, align: "left" },
                        { text: 'Solicitante', value: 'Solicitante', sortable: true, align: "left" },
                        { text: 'Fornecedor', value: 'FornecDesc', sortable: true },
                        { text: 'Vencimento', value: 'vencimento', sortable: true },
                        { text: 'Valor', value: 'valor', sortable: true },
                        { text: 'Status', value: 'status', sortable: true, align: "start" },
                        { text: 'Ações', value: 'actions', sortable: false, align: 'center', width: '125px' }
                    ]
                },
                despesas: {
                    dados: [],
                    search: this.$route.query.search,
                    loading: false,
                    headers: [
                        { text: 'ID', value: 'iddespesa', sortable: true, align: "left" },
                        { text: 'Descrição', value: 'descricao', sortable: true, align: "left" },
                       // { text: 'Solicitante', value: 'Solicitante', sortable: true, align: "left" },
                        { text: 'Centro custo', value: 'DescCCusto', sortable: true, align: "center" },
                        { text: 'Natureza', value: 'DescNatureza', sortable: true },
                        { text: 'Vencimento', value: 'vencimento', sortable: true },
                        { text: 'Valor', value: 'valor', sortable: true },
                        { text: 'Status', value: 'status', sortable: true, align: "start" },
                        { text: 'Ações', value: 'actions', sortable: false, align: 'center', width: '125px' }
                    ],
                    headersAprovadores: [
                        { text: 'ID', value: 'iddespesa', sortable: true, align: "left" },
                        { text: 'Descrição', value: 'descricao', sortable: true, align: "left" },
                        { text: 'Solicitante', value: 'Solicitante', sortable: true, align: "left" },
                        { text: 'Centro custo', value: 'DescCCusto', sortable: true, align: "center" },
                        { text: 'Natureza', value: 'DescNatureza', sortable: true },
                        { text: 'Fornecedor', value: 'FornecDesc', sortable: true },
                        { text: 'Nº Nota', value: 'nronota', sortable: true },
                        { text: 'Vencimento', value: 'vencimento', sortable: true },
                        { text: 'Valor', value: 'valor', sortable: true },
                        { text: 'Status', value: 'status', sortable: true, align: "start" },
                        { text: 'Ações', value: 'actions', sortable: false, align: 'center', width: '125px' }
                    ]
                },


                showReabertura: false
            }
        },
        mounted() {
            this.moment = moment

            if (this.userLogadoADM == true) {
                this.userLogado = null
                this.despesas.headers = this.despesas.headersAprovadores
                this.statusList = this.statusListADM
                this.activeADM = true
            }

            
            //      this.ccusto = this.filterCCusto()
            this.buscaDespesas()
            this.buscaDespesasAprov()
            //   this.filterCCusto()
            //  this.filterNatureza()
            this.resetDialog()
            this.montaCombos()            
        },
        methods: {
            buscaDespesas(resetd = true) {
                this.despesas.loading = true
                if (resetd)
                    this.resetDialog()
                Service.getDespesas(this.userLogado, this.stfiltro, null, null, -1, this.vencfiltro).then(res => {
                    this.despesas.dados = res.data.dados
                    // console.log(this.despesas.dados)
                    this.todasDespesas = res.data.dados
                    //console.log(res.data.dados)
                }).finally(() => {
                    this.despesas.loading = false
                })
                //                let response = null
                //                response = Helpers.comboNaturezas()
            },
            buscaDespesasAprov() {
                Service.getDespesas(null, this.stfiltro, JSON.parse(localStorage.usuario).idusuario, null, -1, this.vencfiltro).then(res => {
                    this.despesasaprov.dados = res.data.dados
                    // console.log(this.despesas.dados)
                }).finally(() => {
                    this.despesasaprov.loading = false
                })
            },

            resetDialog() {
                this.despe.descricao = ''
                this.despe.ccusto = ''
                this.despe.natureza = ''
                this.despe.fornecedor = ''
                this.despe.nronota = ''
                this.despe.valor = 0.00
                this.despe.vencimento = new Date().toLocaleDateString()
                this.despe.status = '0'
                this.despe.rateio = 0
                this.despe.anexos = []
                this.despe.aprovadores = []
                this.despe.anexosList = []
             //   this.reseta()
                this.opEdit = false
                this.montaCombos()

            },

            isCreation() {
                //Add Fernando Theisen por padrão.
                if (this.opEdit == false) {
                    if (this.aprovadoresList != null) {
                        if (this.aprovador = this.aprovadoresList.find(aprovad => aprovad.idusuario == 61)) {
                            this.aprovador.status = '0'
                            if (!this.despe.aprovadores.find(aprovad => aprovad.idusuario == this.aprovador.idusuario)) {
                                this.despe.aprovadores.push(this.aprovador);
                                this.aprovador = '';
                            }
                        }                    
                    }
                }
            },

            editaDespesa(event) {
                this.despe.iddespesa = event.iddespesa
                this.despe.descricao = event.descricao
                this.despe.ccusto = event.ccusto
                this.despe.natureza = event.natureza
                this.despe.fornecedor = event.fornecedor
                this.despe.nronota = event.nronota
                this.despe.valor = Number(event.valor).toFixed(2)
                this.despe.status = event.status
                this.despe.rateio = event.rateio ? event.rateio : 0
                this.despe.vencimento = event.vencimento ? new Date(event.vencimento).toISOString().substr(0, 10) : new Date().toISOString().substr(0, 10)
                this.despe.idusuario = event.idusuario
                this.despe.anexosList = event.anexos
                this.despe.anexos = []
                this.despe.aprovadores = event.aprovadores
                this.dialogDespesa = true
                this.opEdit = true
                this.montaCombos(event)
            },
            deletaDespesa(event) {
                if (confirm("Deseja realmente excluir?")) {
                    Service.deletaDespesa(event.iddespesa).then(() => {
                        this.buscaDespesas()
                    })
                }
            },
            deletaAnexo(event) {
                if (confirm("Deseja realmente excluir este anexo?")) {
                    Service.deletaAnexo(event.id).then(() => {
                        let index = this.despe.anexosList.indexOf(event);
                        this.despe.anexosList.splice(index, 1);
                        this.buscaDespesas(false)
                    })
                }
            },
            deletaAprovador(event) {
                if (confirm("Deseja realmente excluir este aprovador?")) {
                    Service.deletaAprovador(event.id).then(() => {
                        //this.buscaDespesas(false)
                        let index = this.despe.aprovadores.indexOf(event);
                        this.despe.aprovadores.splice(index, 1);
                        this.buscaDespesas(false)
                    })
                }
            },
            AddAprovador() {
                if (this.aprovador != null && this.aprovador.idusuario > 0) {
                    this.aprovador.status = '0'
                    if (this.despe.aprovadores.find(aprovad => aprovad.idusuario == this.aprovador.idusuario))
                        alert('Já consta este aprovador.')
                    else
                        this.despe.aprovadores.push(this.aprovador);
                    this.aprovador = null
                 //   this.$forceUpdate()
                }
            //    this.$forceUpdate()
            },
            async montaCombos(ev = null) {
                let r_nat = null;
                r_nat = await Helpers.comboNaturezas();
                for (let x = 0; x < r_nat.data.dados.length; x++) {
                    r_nat.data.dados[x].descricao = r_nat.data.dados[x].ED_CODIGO + ' - ' + r_nat.data.dados[x].ED_DESCRIC;
                }
                this.naturezas = r_nat.data.dados;

                let r_ccusto = null;
                r_ccusto = await Helpers.comboCcustos();
                for (let x = 0; x < r_ccusto.data.dados.length; x++) {
                    r_ccusto.data.dados[x].descricao = r_ccusto.data.dados[x].CTT_CUSTO + ' - ' + r_ccusto.data.dados[x].CTT_DESC01;
                }
                this.ccustos = r_ccusto.data.dados;

                let r_forn = null;
                r_forn = await Helpers.comboFornecedoresAll();
                for (let x = 0; x < r_forn.data.dados.length; x++) {
                    r_forn.data.dados[x].descricao = r_forn.data.dados[x].A2_CGC + ' - ' + r_forn.data.dados[x].A2_NOME + '(' + r_forn.data.dados[x].A2_LOJA + ')';
                }
                this.fornecedores = r_forn.data.dados;

                let responsea = null;
                responsea = await Helpers.comboUsuarios();
                this.aprovadoresList = responsea.data.dados;

                this.isCreation()

            },            
            cadastraDespesa() {

                const dados = Service.preparaForm(this.despe);
                let form = new FormData
                for (let key in dados) {
                    if ((key !== 'anexos')&&(key !== 'aprovadores')) {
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
                if (dados.aprovadores != null) {
                    for (let index = 0; index < dados.aprovadores.length; index++) {
                        let ida = dados.aprovadores[index].idusuario;
                        let sta = dados.aprovadores[index].status;
                        console.log(ida +'-'+sta)

                        form.append('aprovadores[' + index + '][idusuario]', ida);
                        form.append('aprovadores[' + index + '][status]', sta);
                    }



                   /* for (let index = 0; index < dados.aprovadores.length; index++) {
                        let aprov = [
                            'idusuario': dados.aprovadores[index].idusuario,
                            'status': dados.aprovadores[index].status
                        ]

                        form.append('aprovadores[' + index + ']', aprov);
                        console.log(aprov);
                    }*/
                }


                if (this.opEdit == true) {
                    Service.atualizaDespesa(this.despe.iddespesa, form).then(() => {
                        this.resetDialog()
                        this.buscaDespesas()
                    }).finally(() => {
                        notify(
                            {
                                message: "Despesa Editada com sucesso!",
                                position: { at: "center", my: "center" },
                            },
                            "success",
                            5000
                        );
                    })
                } else {
                    Service.insereDespesa(form).then(() => {
                        this.resetDialog()
                        this.buscaDespesas()
                    }).finally(() => {
                        notify(
                            {
                                message: "Despesa Cadastrada com sucesso!",
                                position: { at: "center", my: "center" },
                            },
                            "success",
                            5000
                        );
                    })
                }
           //     this.$root.$refs.FileDragDrop.reseta();
             //  this.resetDialog()
            },
            imprimir(id) {
                this.loading = true
                Service.imprimir(id).then(resp => {

                    let blob = new Blob([resp.data], { type: 'application/pdf' })
              //      let blob = new Blob([resp.data], { type: 'text/html' })
                    let link = document.createElement('a')
                    link.href = window.URL.createObjectURL(blob)
                    link.target = '_blanck'
                //    link.download = 'despesa' + id + '.pdf'
                    link.click()

                }).finally(() => {
                    this.loading = false
                })

            },
        }
    }
</script>

<style scoped>
    .listaClientes .v-data-table > > > tr:hover {
        cursor: pointer
    }
</style>

<style>
    .t-label {
        opacity: 70%;
        font-size: 12px
    }

    .t-text {
        font-size: 17px
    }
</style>