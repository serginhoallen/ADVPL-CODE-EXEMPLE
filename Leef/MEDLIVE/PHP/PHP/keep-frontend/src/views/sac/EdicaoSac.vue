<template>
    <v-container fluid>
        <v-card shaped :loading="loadingChamado" loader-height="1">
            <v-container fluid >
                <span class="card-label">Dados Solicitante</span>
                <v-divider class="mt-7"></v-divider>
                <v-row dense>
                    <v-col cols="1">
                        <div class="m-label">Cód Loja</div>
                        <a class="t-text" target="_blank" :href="'http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + sac.cliente.R_E_C_N_O_">{{ sac.cliente.A1_COD != undefined ? sac.cliente.A1_COD + '-' + sac.cliente.A1_LOJA : '' }}</a>
                    </v-col>
                    <v-col cols="5">
                        <div class="m-label">Cliente</div>
                        <div class="t-text" v-text="sac.cliente.A1_NOME" />
                    </v-col>
                    <v-col cols="2">
                        <div class="m-label">CNPJ</div>
                        <div class="t-text" v-text="sac.cliente.A1_CGC" />
                    </v-col>
                    <v-col>
                        <div class="m-label">Local</div>
                        <div class="t-text" v-text="sac.cliente.A1_COD != undefined ? sac.cliente.A1_MUN + '/' + sac.cliente.A1_EST : ''" />
                    </v-col>
                    <v-col>
                        <div class="m-label">Email Cobrança</div>
                        <div class="t-text" v-text="sac.cliente.A1_MMAILCO != undefined ? sac.cliente.A1_MMAILCO : ''" />
                    </v-col>
                </v-row>
                <v-row dense>
                    <v-col cols="1">
                        <div class="m-label">Setor</div>
                        <div class="t-text" v-text="sac.contato.U5_SETOR" />
                    </v-col>
                    <v-col cols="4">
                        <div class="m-label">Nome</div>
                        <div class="t-text" v-text="sac.contato.U5_CONTAT" />
                    </v-col>
                    <v-col cols="2">
                        <div class="m-label">Cargo</div>
                        <div class="t-text" v-text="sac.contato.U5_NOMEF" />
                    </v-col>
                    <v-col cols="2">
                        <div class="m-label">Telefone</div>
                        <div class="t-text" v-text="sac.contato.U5_FONE" />
                    </v-col>
                    <v-col cols="3">
                        <div class="m-label">Email</div>
                        <div class="t-text" v-text="sac.contato.U5_EMAIL" />
                    </v-col>
                </v-row>
            </v-container>
        </v-card>
        <v-card shaped class="my-4" :loading="loadingChamado" loader-height="1">
            <v-container fluid>
                <span class="card-label">Dados Abertura</span>
                <v-divider class="mt-7"></v-divider>
                <v-row dense>
                    <v-col>
                        <div class="m-label">Nº Protocolo</div>
                        <div class="t-text" v-text="sac.idsac" />
                    </v-col>
                    <v-col>
                        <div class="m-label">Aberto Por</div>
                        <div class="t-text" v-text="sac.usuario.nome" />
                    </v-col>
                    <v-col>
                        <div class="m-label">Data Abertura</div>
                        <div class="t-text" v-text="sac.created_at ? $moment(sac.created_at).format('DD/MM/YYYY') : ''" />
                    </v-col>
                    <v-col class="pt-4">
                        <v-autocomplete
                            label="Motivo"
                            v-model="sac.idmotivo"
                            :items="combos.motivo"
                            item-text="valor"
                            item-value="id"
                            dense
                            @change="carregaCombosAmarrados"
                        />
                    </v-col>
                    <v-col>
                        <div class="m-label">Modo Contato</div>
                        <div class="t-text" v-text="sac.labels ? sac.labels.origem : ''" />
                    </v-col>
                    <v-col>
                        <div class="m-label">Descrição Ocorrido</div>
                        <div class="t-text" v-text="sac.labels ? sac.labels.ocorrido : ''" />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <div class="m-label">NF Origem</div>
                        <div class="t-text" v-text="sac.notasfiscais" />
                    </v-col>
                    <v-col>
                        <div class="m-label">Valor NF Venda</div>
                        <div class="t-text" v-text="Number(sac.vlr_origem).toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })" />
                    </v-col>
                    <v-col>
                        <div class="m-label">Valor Itens Devolução</div>
                        <div class="t-text" v-text="Number(sac.vlr_itens).toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })" />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col cols="2">
                        <div class="m-label">Tipo de SAC</div>
                        <div class="t-text" v-text="sac.labels ? sac.labels.tipo : ''" />
                    </v-col>
                    <v-col cols="2">
                        <div class="m-label">Prioridade</div>
                        <div class="t-text" v-text="sac.labels ? sac.labels.prioridade : ''" />
                    </v-col>
                </v-row>
                <v-row dense>
                    <v-col>
                        <v-textarea label="Relato do Ocorrido" v-model.lazy="sac.relato" readonly />
                    </v-col>
                </v-row>
            </v-container>
        </v-card>
        <v-card shaped class="my-4" :loading="loadingChamado" loader-height="1">
            <v-container fluid>
                <span class="card-label">Dados Solução</span>
                <v-divider class="mt-7 mb-5"></v-divider>
                <v-form ref="formDadosSolucao">
                    <v-row dense justify="center">
                        <v-col cols="2">
                            <v-select
                                label="Descrição Ocorrido"
                                v-model="sac.idocorrido"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                item-text="valor"
                                item-value="id"
                                :items="combos.ocorrencia"
                                dense
                                @input="changeOcorrido"
                            />
                        </v-col>
                        <v-col cols="3">
                            <v-select
                                label="Setor de origem do problema"
                                v-model="sac.origem_problema"
                                item-value="id"
                                item-text="valor"
                                :items="combos.origemproblema"
                                :rules="[$store.state.rules.requiredString]"
                                dense
                            />
                        </v-col>
                        <v-col cols="3">
                            <v-select dense :items="tipoResponsavel" label="Tipo de Responsável" v-model="responsavel.tipo" @input="chengeTipoResp"/>
                        </v-col>
                        <v-col>
                            <v-autocomplete
                                :disabled="responsavel.tipo == 'C'"
                                label="Responsável"
                                v-model.lazy="responsavel.id"
                                :items="listaResponsaveis"
                                :rules="responsavel.tipo != 'C' ? [$store.state.rules.requiredString] : []"
                                dense
                            />
                        </v-col> 
                    </v-row>
                    <v-row dense justify="center">
                        <v-col cols="6">
                            <v-select
                                label="Solução"
                                v-model="sac.idsolucao"
                                item-value="id"
                                item-text="valor"
                                :items="combos.solucao"
                                :rules="[$store.state.rules.requiredString]"
                                dense
                            ></v-select>
                        </v-col>
                        <v-col cols="4">
                            <v-autocomplete
                                label="NF Devolução"
                                v-model.lazy="sac.nf_devolucao"
                                item-value="F1_DOC"
                                item-text="F1_DOC"
                                multiple
                                small-chips
                                deletable-chips 
                                :items="combos.notasdevolucao"
                                :rules="[$store.state.rules.requiredString]"
                                dense
                                @change="atualizaVlrDev"
                            />
                        </v-col>
                        <v-col cols="2">
                            <vuetify-money dense v-model="sac.vlr_devolucao" label="Valor Devolução" :rules="[$store.state.rules.requiredString]" value-when-is-empty=""></vuetify-money>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <vuetify-money dense v-model="sac.vlr_frete" label="Valor Frete Medlive" :rules="[$store.state.rules.requiredString]" value-when-is-empty="" />
                        </v-col>
                        <v-col>
                            <vuetify-money dense v-model="sac.vlr_frete_cliente" label="Valor Frete Cliente" value-when-is-empty="" :rules="[$store.state.rules.requiredString]"/>
                        </v-col>
                        <v-col>
                            <vuetify-money dense v-model="sac.vlr_tx_bancarias" label="Valor TX Bancárias" :rules="[$store.state.rules.requiredString]" value-when-is-empty="" />
                        </v-col>
                        <v-col>
                            <vuetify-money dense v-model="sac.vlr_reembolso" label="Valor Reembolso" :rules="[$store.state.rules.requiredString]" value-when-is-empty=""></vuetify-money>
                        </v-col>
                    </v-row>
                </v-form>
            </v-container>
        </v-card>
        <v-card shaped class="my-4" :loading="loadingChamado" loader-height="1">
            <v-container fluid>
                <span class="card-label">Produtos</span>
                <v-divider class="mt-7"></v-divider>
                <v-data-table 
                    :headers="notafiscal.headers"
                    :items="notafiscal.itens"
                    :loading="notafiscal.loadProdutos"
                    @item-selected="updateTotalSelected($event)"
                    @toggle-select-all="updateTotalSelected($event, true)"
                    loader-height="1"
                    show-select
                    item-key="R_E_C_N_O_"
                    v-model="notafiscal.itensSel"
                    disable-pagination
                    hide-default-footer
                    dense
                >
                    <template v-slot:[`item.D2_COD`]="{ item }">
                        {{ item.D2_COD + ' - ' + item.produto.B1_DESC }}
                    </template>
                    <template v-slot:[`item.D2_QUANT`]="{ item }">
                        {{ parseInt(item.D2_QUANT) }}
                    </template>
                    <template v-slot:[`item.D2_PRCVEN`]="{ item }">
                        {{ 'R$ ' + Number(item.D2_PRCVEN).toLocaleString() }}
                    </template>
                    <template v-slot:[`item.D2_TOTAL`]="{ item }">
                        {{ 'R$ ' + Number(item.D2_TOTAL).toLocaleString() }}
                    </template> 
                    <template v-slot:top>
                        <h3 class="text-center">Itens de SAC</h3>
                    </template>
                </v-data-table>
            </v-container>
        </v-card>
        <v-card shaped class="my-4" :loading="loadingInteracoes" loader-height="1">
            <v-container fluid>
                <span class="card-label">Interações</span>
                <v-divider class="mt-7"></v-divider>
                <div class="scroll" style="max-height:400px;overflow-y:auto; overflow-x:hidden">
                    <v-row dense class="mt-8" v-for="(int,i) in interacoes" :key="i">
                        <v-col>
                            <div class="comentario">
                                <v-avatar color="secondary" style="border:groove 1px">
                                    <img :src="int.usuario.foto" v-if="int.usuario.foto != null">
                                    <v-icon color="white" v-else>mdi-account</v-icon>
                                </v-avatar>
                                <div class="dialogbox">
                                    <div class="body">
                                        <div class="userinfo">
                                            <span class="mr-2">{{ $moment(int.created_at).format('DD/MM/YYYY HH:mm')}}</span>-
                                            <span class="ml-2"> {{int.usuario.nome}}</span>
                                        </div>
                                        <span class="tip"></span>
                                        <div class="message">
                                            <span>{{int.descricao}}</span>
                                            <div class="mt-2">
                                                <v-btn v-for="(a, i) in int.arquivos"
                                                    text
                                                    small
                                                    :key="i"
                                                    @click="downloadDoc(a)"
                                                    color="accent"
                                                    style="text-transform:none"
                                                >
                                                    <v-icon :size="18">{{iconDoc(a.path)}}</v-icon>
                                                    {{a.path.substr(a.path.indexOf('/') + 1, a.path.length)}}
                                                </v-btn>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </v-col>
                    </v-row>
                </div>
            </v-container>
        </v-card>
        <v-card shaped class="my-4">
            <v-container fluid>
                <span class="card-label">Tarefas</span>
                <v-divider class="mt-7"></v-divider>
                <v-data-table 
                    :headers="tarefas.headers"
                    :items="sac.tarefas"
                    :loading="loadingChamado"
                    loader-height="1"
                    item-key="idtarefa"
                    dense
                >
                    <template v-slot:[`item.data_ini`]="{ item }">
                        {{ $moment(item.data_ini).format('DD/MM/YYYY HH:mm') }}
                    </template>
                    <template v-slot:[`item.data_fim`]="{ item }">
                        {{ item.data_fim ? $moment(item.data_fim).format('DD/MM/YYYY HH:mm') : '' }}
                    </template>
                </v-data-table>
            </v-container>
        </v-card>
        <v-card shaped class="my-4" min-height="130px">
            <v-container fluid>
                <span class="card-label">Ações</span>
                <v-divider class="mt-7"></v-divider>
                <v-row justify="center" class="mt-2" align="end">
                    <v-btn x-large color="secondary" @click="openPopupInteracao('enc')" class="mx-4"><v-icon left>mdi-call-made</v-icon>Encaminhar Tarefa</v-btn>
                    <v-btn x-large color="secondary" @click="openPopupInteracao('new')"><v-icon left>mdi-pencil</v-icon>Nova interação</v-btn>
                    <v-btn x-large color="secondary" class="mx-4" @click="salvar"><v-icon left>mdi-floppy</v-icon>Salvar Alterações</v-btn>
                    <v-btn x-large color="success" @click="openConfirmPopup" :disabled="sac.status == 'Encerrado'"><v-icon left>mdi-check</v-icon>Encerrar Chamado</v-btn>
                </v-row>
            </v-container>
        </v-card>
        <v-dialog persistent max-width="800px" style="max-height:550px" transition="scale-transition" origin="top center" v-model="novaInteracao.popup">
            <v-card>
                <v-card-title style="background-color:#224c62">
                     <span class="headline white--text">{{novaInteracao.texto}}</span>
                     <v-spacer></v-spacer>
                     <v-btn icon @click="limpaPopupInteracao">
                        <v-icon color="white">mdi-close</v-icon>
                    </v-btn>
                </v-card-title>
                <v-card-text class="scroll" style="max-height:400px;overflow-y:auto; overflow-x:hidden">
                    <v-container fluid>
                        <v-form ref="formInteracao">
                            <v-row justify="center" dense>
                                <v-col cols="4" v-if="novaInteracao.tipo == 'Encaminhamento'">
                                    <v-autocomplete 
                                        return-object label="Encaminhar para:" 
                                        v-model="novaInteracao.enc" item-text="nome" 
                                        item-value="idusuario" :items="usuarios" 
                                        :rules="[$store.state.rules.requiredString]" 
                                    />
                                </v-col>
                                <v-col cols="4" v-if="novaInteracao.tipo == 'Encaminhamento'">
                                    <v-select label="Motivo Enc." return-object v-model="novaInteracao.enc_motivo" item-text="valor" item-value="id" :items="combos.encaminhamento" :rules="[$store.state.rules.requiredString]" />
                                </v-col>
                            </v-row>
                            <v-row justify="center" dense>
                                <v-col cols="10">
                                    <v-textarea v-model="novaInteracao.descricao" label="Descrição"></v-textarea>
                                </v-col>
                            </v-row>
                            <v-row justify="center">
                                <v-col cols="3" v-if="novaInteracao.anexos == false">
                                    <v-btn color="secondary"  @click="permitirAnexos"><v-icon left>mdi-paperclip</v-icon>Anexar Arquivos</v-btn>
                                </v-col>
                                <v-col cols="10" class="arquivos" v-if="novaInteracao.anexos == true">
                                    <file-drag-drop :flat="true" :chips="true" @fileinput="novaInteracao.files = $event" />
                                </v-col>
                            </v-row>
                        </v-form>
                    </v-container>
                </v-card-text>
                <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="secondary" class="my-2" @click="limpaPopupInteracao"><v-icon left>mdi-close</v-icon>Cancelar</v-btn>
                    <v-btn color="secondary" class="my-2" @click="salvaInteracao"><v-icon left>mdi-floppy</v-icon>Salvar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
        <v-dialog v-model="popupEncerra" max-width="400px">
            <v-card color="primary">
                <v-card-title>
                    <p></p>
                </v-card-title>
                <v-card-text class="text-center">
                    <p class="mt-3 headline white--text">Deseja realmente finalizar este SAC?</p>
                    <p class="mt-3 title white--text">Nº Protocolo {{this.sac.idsac}}</p>
                    <v-row justify="center">
                        <v-btn x-large color="secondary" @click="popupEncerra = false">
                            Cancelar
                        </v-btn>
                        <v-btn class="ml-3" x-large color="success" @click="encerraChamado()">
                            Concluir
                        </v-btn>
                    </v-row>
                </v-card-text>
            </v-card>
        </v-dialog>
        <v-dialog v-model="popupPendencias" width="900px" persistent>
            <v-card>
                <v-toolbar dense color="primary" dark>
                    <v-toolbar-title>Pendências</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn icon @click="limpaPopupPendencias">
                        <v-icon color="white">mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>
                    <v-simple-table dense>
                        <template v-slot:default>
                        <thead>
                            <tr>
                                <th class="text-left">
                                    Responsável
                                </th>
                                <th class="text-left">
                                    Descrição
                                </th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr
                                v-for="pendencia in pendencias"
                                :key="pendencia.idtarefa"
                            >
                            <td>{{ pendencia.usuario.nome }}</td>
                            <td>{{ pendencia.descricao }}</td>
                            </tr>
                        </tbody>
                        </template>
                    </v-simple-table>
                </v-card-text>
            </v-card>
        </v-dialog>
        <v-snackbar v-model="toast.show" :color="toast.color" dark>{{ toast.mensagem }}</v-snackbar>
    </v-container>
</template>

<script>
import Service from '@/services/SacService'
import Helpers from '@/services/HelpersService'
import UsuarioService from '@/services/PermissoesService'
import TarefaService from '@/services/TarefaService'
import FileDragDrop from '@/components/FileDragDrop'

export default {
    name: 'EdicaoSac',
    components: {
        FileDragDrop
    },
    data() {
        return {
            loadingChamado: true,
            loadingInteracoes: true,
            popupEncerra: false,
            popupPendencias: false,
            pendencias: [],
            tipoResponsavel: [
                { value: 'U', text: 'Colaborador' },
                { value: 'T', text: 'Transportadora' },
                { value: 'F', text: 'Fornecedor' },
                { value: 'C', text: 'Cliente' }
            ],
            responsavel: {
                id: null,
                tipo: null
            },
            novaInteracao: {
                texto:'',
                popup: false,
                tipo: 'Andamento',
                anexos: false,
                files: [],
                descricao: "",
                idusuario: "",
                apv:"",
                apv_motivo: "",
                enc:"",
                enc_motivo: "",
            },
            interacoes: [],
            sac: {
                idsac: "",
                cliente:{},
                contato:{},
                usuario:{}
            },
            usuarios:[],
            gestores: [],
            combos:{
                origem: [],
                motivo: [],
                ocorrencia: [],
                solucao: [],
                aprovacao: [],
                encaminhamento: [],
                fornecedores: [],
                transportadoras: [],
                origemproblema: [],
                responsaveis: [],
                notasdevolucao: []
            },
            toast: {
                show: false,
                color: 'green',
                mensagem: ''
            },
            notafiscal: {
                loadProdutos: false,
                headers: [
                    { text: "Produto", align: "left", sortable: false, value: "D2_COD" },
                    { text: "Quantidade", align: "right", sortable: false, value: "D2_QUANT" },
                    { text: "Valor Unit.", align: "right", sortable: false, value: "D2_PRCVEN" },
                    { text: "Valor Total", align: "right", sortable: false, value: "D2_TOTAL" }
                ],
                itens: [],
                itensSel: []
            },
            tarefas: {
                headers: [
                    { text: "Descrição", sortable: true, value: "descricao" },
                    { text: "Abertura", sortable: true, value: "data_ini", width: '200px' },
                    { text: "Finalização", sortable: true, value: "data_fim", width: '200px' },
                    { text: "Responsável", sortable: true, value: "usuario.nome", width: '250px' }
                ],    
            }
        }
    },
    created(){
        this.sac.idsac = this.$route.params.id
        this.buscaDadosSac()
        this.carregaCombos()
        this.buscaUsuarios()
    },

    methods:{
        async encerraChamado(){
            const response = await Service.encerrarSac(this.sac.idsac)
            if (response.status == 200) {
                if (response.data.erro) {
                    if (response.data.dados.hasOwnProperty('pendencias')) {
                        this.pendencias = response.data.dados.pendencias 
                        this.popupPendencias = true
                    }
                    this.toast.color = 'error'
                } else {
                    this.toast.color = 'green'
                    this.buscaDadosSac()
                }
                this.toast.mensagem = response.data.mensagem
            } else {
                this.toast.color = 'error'
                this.toast.mensagem = 'Registro não salvo!'
            }
            this.toast.show = true
            this.popupEncerra = false
        },

        openConfirmPopup() {
            if (!this.$refs.formDadosSolucao.validate()) return
            this.popupEncerra = true;
        },

        buscaUsuarios(){
            UsuarioService.getGestores().then(res=>{
                this.gestores = res.data.dados
            })
            UsuarioService.getUsuarios().then(res=>{
                this.usuarios = res.data.dados
            })
        },

        carregaCombos(){
            Helpers.getTabGenerica('T1').then(res=>{
                this.combos.origem = res.data.dados
            })
            Helpers.getTabGenerica("T2", null, true).then((res) => {
                this.combos.motivo = res.data.dados;
            });
            Helpers.getTabGenerica('T5').then(res=>{
                this.combos.aprovacao = res.data.dados
            })
            Helpers.getTabGenerica('T6').then(res=>{
                this.combos.encaminhamento = res.data.dados
            })
            Helpers.getTabGenerica('T7').then(res=>{
                this.combos.origemproblema = res.data.dados
            })
            Helpers.comboFornecedores().then(res=>{
                res.data.dados.forEach(i => {
                    this.combos.fornecedores.push({
                        value: i.R_E_C_N_O_,
                        text: i.A2_NREDUZ
                    })
                })
            })
            Helpers.comboTransportadoras().then(res=>{
                res.data.dados.forEach(i => {
                    this.combos.transportadoras.push({
                        value: i.R_E_C_N_O_,
                        text: i.A4_NREDUZ
                    })
                })
            })
            Helpers.comboUsuarios().then(res=>{
                res.data.dados.forEach(i => {
                    this.combos.responsaveis.push({
                        value: i.idusuario,
                        text: i.nome
                    })
                })
            })
        },

        carregaCombosAmarrados() {
            Helpers.getTabGenerica('T2', null, true).then(res=>{
                let mot = res.data.dados.find(i => i.id == this.sac.idmotivo)
                if (mot) {
                    this.combos.ocorrencia = []    
                    Helpers.getTabGenerica('T3', null, true).then(res=>{
                        let descricoes = res.data.dados
                        mot.filhos.forEach(i => {
                            let obj = descricoes.find(j => j.id == i.id)
                            if (obj) {
                                this.combos.ocorrencia.push(obj)
                            }
                        })
                        this.changeOcorrido(this.sac.idocorrido)
                    })
                }
            })
        },

        iconDoc(path){
            let ext = path.substr(-4).toLowerCase()
            if(ext == '.jpg' || ext == '.png' || ext == 'jpeg') return 'mdi-file-image'
            if(ext == '.doc' || ext == '.rtf' || ext == 'docx') return 'mdi-file-word'
            if(ext == '.pdf') return 'mdi-file-pdf'
            if(ext == '.xls' || ext == '.ods' || ext == 'xlsx') return 'mdi-file-excel'
            if(ext == '.mp4' || ext == '.wmv' || ext == '.wav' || ext == 'mkv') return 'mdi-file-video'
            return 'mdi-paperclip'
        },

        async buscaDadosSac(){
            const res = await Service.getSac(this.sac.idsac)
            this.sac = res.data.dados
            if (this.sac.contato == null) {
                this.sac.contato = {}
            }
            this.loadingChamado = false
            this.sac.vlr_frete = this.sac.vlr_frete == null ? '' : this.sac.vlr_frete
            this.sac.vlr_frete_cliente = this.sac.vlr_frete_cliente == null ? '' : this.sac.vlr_frete_cliente
            this.sac.vlr_tx_bancarias = this.sac.vlr_tx_bancarias == null ? '' : this.sac.vlr_tx_bancarias
            this.sac.vlr_devolucao = this.sac.vlr_devolucao == null ? '' : this.sac.vlr_devolucao
            this.sac.vlr_reembolso = this.sac.vlr_reembolso == null ? '' : this.sac.vlr_reembolso
            this.sac.idresponsavel = this.sac.idresponsavel == null ? null : Number(this.sac.idresponsavel)
            this.sac.idmotivo = this.sac.idmotivo == null ? null : Number(this.sac.idmotivo)
            this.sac.idocorrido = this.sac.idocorrido == null ? null : Number(this.sac.idocorrido)
            this.sac.idsolucao = this.sac.idsolucao == null ? null : Number(this.sac.idsolucao)

            this.responsavel.id = this.sac.idresponsavel || this.sac.recno_sa2 || this.sac.recno_sa4
            this.responsavel.tipo = this.sac.idresponsavel ? 'U' : this.sac.recno_sa2 ? 'F' : this.sac.recno_sa4 ? 'T' : 'C'

            this.carregaInteracoes()

            //Carrega notas de devolução do cliente, feito aqui pois preciso garantir que o sac carregou para então ter a info do cliente
            Helpers.comboNotasDevolucao(this.sac.cliente.A1_COD, this.sac.notasfiscais).then(res=>{
                this.combos.notasdevolucao = res.data.dados
            })

            this.carregaComboProdutos()
            this.carregaCombosAmarrados()
        },

        carregaInteracoes() {
            this.loadingInteracoes = true
            Service.getInteracoesSac(this.sac.idsac).then(res=>{
                this.interacoes = res.data.dados
                this.loadingInteracoes = false
            })
        },

        openPopupInteracao(type){
            if(type == 'enc'){
                this.novaInteracao.tipo = 'Encaminhamento'
                this.novaInteracao.texto = 'Encaminhar Ação SAC'
            }
            if(type == 'new'){
                this.novaInteracao.tipo = 'Andamento'
                this.novaInteracao.texto = 'Adicionar Interação'
            }
            if(type == 'apv'){
                this.novaInteracao.tipo = 'Aprovação'
                this.novaInteracao.texto = 'Solicitar Aprovação'
            }
            this.novaInteracao.popup = true
        },

        limpaPopupInteracao(){
            this.novaInteracao.popup = false
            this.novaInteracao.anexos = false
            this.novaInteracao.descricao = ""
            this.novaInteracao.tipo = "Andamento"
            this.novaInteracao.files = []
            this.novaInteracao.enc = ""
            this.novaInteracao.apv = ""
            this.novaInteracao.enc_motivo = ""
            this.novaInteracao.apv_motivo = ""
        },

        permitirAnexos(){
            this.novaInteracao.anexos = true
        },

        async salvaInteracao(){
            if (!this.$refs.formInteracao.validate()) return
            this.loadingInteracoes = true
            this.salvar()
            let interacao = {
                idusuario: JSON.parse(localStorage.getItem('usuario')).idusuario,
                idsac: this.sac.idsac,
                descricao: this.novaInteracao.descricao,
                tipo: 'Andamento'
            }
            if(this.novaInteracao.tipo == 'Encaminhamento'){
                interacao.descricao = 'Tarefa encaminhada para ' + this.novaInteracao.enc.nome + '. Pendência: ' + this.novaInteracao.enc_motivo.valor + ' - ' + this.novaInteracao.descricao
                interacao.tipo = 'Ação'
            }

            //Cria interação
            const resInteracao = await Service.newInteracaoSac(interacao)
            if (resInteracao.status == 201) {
                if(this.novaInteracao.files.length >0){
                    var form = new FormData
                    for (let index = 0; index < this.novaInteracao.files.length; index++) {
                        let file = this.novaInteracao.files[index]
                        form.append('arquivos[' + index + ']', file)
                    }
                    form.set('idsac', this.sac.idsac)
                    await Service.addArquivo(form).then(() => {})
                }
                const resTarefa = TarefaService.newTarefa({
                    idusuario: this.novaInteracao.enc.idusuario,
                    idorigem: this.sac.idsac,
                    descricao: this.novaInteracao.enc_motivo.valor + ' - ' + this.novaInteracao.descricao,
                    tipo: 'SAC',
                    idencaminhamento: this.novaInteracao.enc_motivo.id
                })

                if (resTarefa.status == 200 && !resTarefa.data.erro) {
                    this.sac.status = resTarefa.data.dados.chamado_sac.status
                }

                this.limpaPopupInteracao()
                Service.getInteracoesSac(this.sac.idsac).then(res=>{
                    this.interacoes = res.data.dados
                    this.loadingInteracoes = false
                })
            }
            
        },

        downloadDoc(arquivo) {
            Service.downloadArquivo(arquivo.idarquivo).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.setAttribute('download', arquivo.path);
                document.body.appendChild(fileLink);
                fileLink.click();
            });
        }, 

        async salvar() {
            if (!this.$refs.formDadosSolucao.validate()) return
            switch (this.responsavel.tipo) {
                case 'U':
                    this.sac.idresponsavel = this.responsavel.id
                    this.sac.recno_sa2 = null 
                    this.sac.recno_sa4 = null
                    break;
                case 'F':
                    this.sac.idresponsavel = null
                    this.sac.recno_sa2 = this.responsavel.id 
                    this.sac.recno_sa4 = null
                    break;
                case 'T':
                    this.sac.idresponsavel = null
                    this.sac.recno_sa2 = null
                    this.sac.recno_sa4 = this.responsavel.id 
                    break;
                default:
                    this.sac.idresponsavel = null
                    this.sac.recno_sa2 = null
                    this.sac.recno_sa4 = null
                    break;
            }
            //Tratamento dosprodutos
            let produtos = []
            this.notafiscal.itensSel.forEach(i => {
                produtos.push({
                    recno: i.produto.R_E_C_N_O_,
                    cod: i.D2_COD,
                    qtd: i.D2_QUANT,
                    vlrunit: i.D2_PRCVEN,
                    vlrtotal: i.D2_TOTAL
                })
            })
            this.sac.itens = produtos
            this.sac.vlr_devolucao = Number(this.sac.vlr_devolucao)
            this.sac.vlr_frete = Number(this.sac.vlr_frete)
            this.sac.vlr_frete_cliente = Number(this.sac.vlr_frete_cliente)
            this.sac.vlr_itens = Number(this.sac.vlr_itens)
            this.sac.vlr_origem = Number(this.sac.vlr_origem)
            this.sac.vlr_reembolso = Number(this.sac.vlr_reembolso)
            this.sac.vlr_tx_bancarias = Number(this.sac.vlr_tx_bancarias)

            const response = await Service.editSac(this.sac.idsac, this.sac)
            if (response.status == 200) {
                this.toast.color = 'green',
                this.toast.mensagem = 'Salvo com sucesso!'
            } else {
                this.toast.color = 'error'
                this.toast.mensagem = 'Registro não salvo!'
            }
            this.toast.show = true
        },

        chengeTipoResp() {
            this.sac.idresponsavel = null
            this.sac.recno_sa2 = null
            this.sac.recno_sa4 = null,
            this.responsavel.id = null
        },

        limpaPopupPendencias() {
            this.pendencias = []
            this.popupPendencias = false
        },

        atualizaVlrDev() {
            this.sac.vlr_devolucao = 0
            let prlist = []
            this.sac.nf_devolucao.forEach(i => {
                let r = this.combos.notasdevolucao.find(j => j.F1_DOC == i)
                if (r) {
                    prlist.push(Service.getDadosNFEntrada(r.R_E_C_N_O_))
                }
            })
            Promise.all(prlist).then(values => {
                values.forEach(resp => {
                    this.sac.vlr_devolucao += Number(resp.data.dados.F1_VALBRUT)
                })
            })
        },

        carregaComboProdutos() {
            this.notafiscal.itens = []
            if (this.sac.notasfiscais) {
                this.notafiscal.loadProdutos = true
                Helpers.comboNotasSaida(this.sac.cliente.A1_COD).then((res) => {
                    let nf = res.data.dados.find(i => i.F2_DOC == this.sac.notasfiscais)
                    Service.getDadosNF(nf.R_E_C_N_O_).then((res) => {
                        this.notafiscal.itens = res.data.dados.itens;
                        this.notafiscal.itens.forEach(y => {
                            if (this.sac.itens.find(j => j.recno_sb1 == y.produto.R_E_C_N_O_)){
                                this.notafiscal.itensSel.push(y)
                            }
                        })
                    }) 
                }).finally(() => {
                    this.notafiscal.loadProdutos = false
                }); ; 
            }
        },

        updateTotalSelected(e, selectall) {
            // if (selectall) {
            //     if (e.value) {
            //         this.sac.vlr_itens = 0
            //         e.items.forEach(i => {
            //            this.sac.vlr_itens += Number(i.D2_TOTAL) 
            //         })
            //     } else {
            //         this.sac.vlr_itens = 0
            //     }
            // } else {
            //     if (e.value) {
            //         this.sac.vlr_itens += Number(e.item.D2_TOTAL)
            //     } else {
            //         this.sac.vlr_itens -= Number(e.item.D2_TOTAL)
            //     }
            // }
        },

        changeOcorrido(event) {
            this.combos.solucao = this.combos.ocorrencia.find(i => i.id == event).filhos
        }
    },

    computed: {
        listaResponsaveis() {
            switch (this.responsavel.tipo) {
                case 'U': return this.combos.responsaveis
                case 'F': return this.combos.fornecedores
                case 'T': return this.combos.transportadoras
                default: return []
            }
        }
    }
}
</script>

<style scoped>
    .m-label{
        color:#3d3d3d;
        font-size: 12px
    }
    .t-text {
        font-size:17px
    }

    .anexos {
        text-align:justify
    }
    .comentario {
        display: flex;
    }
    .usuario {
        text-align:center;
    }
    .userinfo {
        position: absolute;
        top: -25px;
        left: 0px;
        font-size:16px
    }
    .arquivos {
        z-index: 1000;
        animation-name: aniarquivos;
        animation-duration:0.5s;
        animation-iteration-count: 1;
        animation-timing-function:ease-in-out;
        animation-fill-mode: forwards;
    }
    @keyframes aniarquivos {
        from {
            transform: translate(350px);
        }
        to {
            transform: translate(0px);
        }
    }
    .card-label{
        position:absolute;
        top:12px;
        left:12px;
        font-size:16px;
        color: #868686;
    }
    .tip {
        width: 0px;
        height: 0px;
        position: absolute;
        background: transparent;
        border: 10px solid #1d4957;
        top: 10px;
        left: -22px;
        border-top-color: transparent;
        border-left-color: transparent;
        border-bottom-color: transparent;
    }
    .dialogbox {
        max-width:94%;
        min-width:35%;
        margin-left:20px;
    }
    .dialogbox .body {
        position: relative;
        height: auto;
        padding: 8px;
        background-color: #eeeeee;
        border-radius: 3px;
        border: 3px solid #1d4957;
    }
    .message {
        min-height: 40px;
        font-size: 14px;
        text-align:justify;
    }
</style>
