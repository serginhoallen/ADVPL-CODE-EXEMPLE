
    <template>
        <v-container fluid>
            <v-row>
                <div class="container-filtros">
                    <div style="position:absolute; margin-left:0; display:flex"><v-icon>mdi-filter</v-icon><h2>Filtros</h2></div>
                    <v-container fluid class="mt-3">
                        <v-row dense style="justify-content:space-around">
                            <v-col cols="3">
                                <v-select dense clearable
                                    :items="estados"
                                    v-model="filtroEstado"
                                    label="Estados"
                                    multiple
                                />
                            </v-col>
                            <v-col cols="3">
                                <v-select dense clearable
                                    :items="especialidades"
                                    v-model="filtroEspecialidade"
                                    item-text="descricao"
                                    item-value="idespecialidade"
                                    multiple
                                    label="Especialidades"
                                />
                            </v-col>
                            <v-col cols="2">
                                <v-select dense clearable
                                    v-model="filtroStatus"
                                    label="Status"
                                    :items="status"
                                />
                            </v-col>
                            <v-col cols="2">
                                <v-autocomplete
                                    :disabled="segmentos.length == 0"
                                    dense
                                    clearable
                                    item-value="X5_CHAVE"
                                    item-text="X5_DESCRI"
                                    :items="segmentos"
                                    v-model="filtroSegmentos"
                                    label="Categoria"
                                    multiple
                                />
                            </v-col>
                            <v-col cols="2">
                                <v-select dense clearable
                                    v-model="filtroOrigem"
                                    label="Origem"
                                    :items="origens"
                                />
                            </v-col>
                        </v-row>
                        <v-row dense style="justify-content:space-around">
                            <v-col cols="3">
                                <v-text-field dense clearable
                                    v-model="filtroNome"
                                    label="Nome"
                                />
                            </v-col>
                            <v-col cols="2">
                                <v-text-field dense clearable
                                    v-model="filtroCNPJ"
                                    label="CNPJ/CPF"
                                />
                            </v-col>
                            <v-col cols="3">
                                <v-text-field dense clearable
                                    v-model="filtroCidade"
                                    label="Cidade"
                                />
                            </v-col>
                            <v-col cols="2">
                                <v-select
                                    clearable
                                    dense
                                    :items="segmentos2"
                                    v-model="filtroSegmento2"
                                    label="Segmento">
                                </v-select>
                            </v-col>
                            <v-col style="text-align:center" cols="1">
                                <v-btn small @click="options.page = 1; buscaProspeccoes()">
                                    <v-icon small>mdi-filter-plus</v-icon>
                                    <span style="margin-left:5px">Aplicar</span>
                                </v-btn>
                            </v-col>
                        </v-row>
                    </v-container>
                </div>
            </v-row>
            <v-row>
                <v-col>
                    <v-card>
                        <v-card-title>
                            <v-btn color="secondary" @click="prospect.popup = true"><v-icon size="32">mdi-plus</v-icon> Adicionar</v-btn>
                            <v-spacer></v-spacer>
                        </v-card-title>
                        <v-data-table
                                dense
                                width="100%"
                                :items="prospeccoes"
                                :options.sync="options"
                                :server-items-length="totalProspeccoes"
                                :headers="headersProspeccoes"
                                :search="search"
                                :loading="loadingData"
                                loading-text="Carregando dados.."
                            >
                            <template v-slot:[`item.US_CGC`]="{item}">
                                {{textCnpj(item)}}
                            </template>
                            <template v-slot:[`item.action`]="{item}">
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" @click="call(item)" small><v-icon color="green" size="20">mdi-phone</v-icon></v-btn>
                                    </template>
                                    <span class="caption">Efetuar ligação</span>
                                </v-tooltip>
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" @click="agendamento.prospect = true, agendamento.entity = item.US_NREDUZ; agendamento.recno = item.R_E_C_N_O_; agendamento.popup = true" small><v-icon color="purple" size="20">mdi-timetable</v-icon></v-btn>
                                    </template>
                                    <span class="caption">Agendar Visita</span>
                                </v-tooltip>
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" :to="'/comercial/prospeccaoanalitico/' + item.R_E_C_N_O_" small><v-icon color="blue" size="20">mdi-card-account-details</v-icon></v-btn>
                                    </template>
                                    <span class="caption">Ver detalhes</span>
                                </v-tooltip>
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" @click="addInteracao(item)" small><v-icon color="red" size="20">mdi-account-convert</v-icon></v-btn>
                                    </template>
                                    <span class="caption">Nova Interação</span>
                                </v-tooltip>
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" @click="prospect.idedicao = item.R_E_C_N_O_; prospect.popup = true; prospect.indice = prospeccoes.indexOf(item)" small><v-icon color="gray" size="20">mdi-pencil</v-icon></v-btn>
                                    </template>
                                    <span class="caption">Editar Prospect</span>
                                </v-tooltip>
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" @click="fichacliente.prospect = item; fichacliente.popup = true;" small><v-icon color="orange">mdi-file-table</v-icon></v-btn>
                                    </template>
                                    <span class="caption">Converter em Cliente</span>
                                </v-tooltip>
                            </template>
                            <template v-slot:[`item.US_STATUS`]="{item}">
                                {{ textStatus(item.US_STATUS) }}
                            </template>
                        </v-data-table>
                    </v-card>
                    <v-dialog v-model="interacoes.popup.ativo" max-width="1300">
                        <form-interacao-prospect
                            @salvo="interacoes.popup.ativo = false"
                            @cancelado="interacoes.popup.ativo = false"
                            :recno-prospect="interacoes.popup.id"
                            :recno-datasus="interacoes.popup.idkeep"
                        />
                    </v-dialog>
                    <v-dialog v-model="agendamento.popup" max-width="1024px">
                        <form-evento-agenda
                            @exit="agendamento.popup = false"
                            :recno = "agendamento.recno"
                            :entity = "agendamento.entity"
                            :prospect = "agendamento.prospect"
                        >
                        </form-evento-agenda>
                    </v-dialog>
                    <v-dialog
                        v-model="prospect.popup"
                        max-width="1300"
                        persistent>
                            <form-prospect
                                :recno="prospect.idedicao"
                                @salvo="concluiEdicaoProspect"
                                @cancelado="prospect.popup = false; prospect.idedicao = null;"
                            />
                    </v-dialog>
                    <v-dialog
                        v-model="fichacliente.popup"
                        max-width="1300"
                        persistent
                        scrollable>
                        <v-card>
                            <v-toolbar color="secondary" dark>
                                <v-toolbar-title>Ficha Cadastral</v-toolbar-title>
                                <v-spacer></v-spacer>
                                <v-btn dark icon @click="fichacliente.popup = false">
                                    <v-icon>mdi-close</v-icon>
                                </v-btn>
                            </v-toolbar>
                            <v-card-text style="height: 500px;">
                                <form-ficha-cliente
                                    :recno="fichacliente.idedicao"
                                    :prospect="fichacliente.prospect"
                                    @cancelado="fichacliente.popup = false"
                                    @salvo="fichacliente.popup = false"
                                />
                            </v-card-text>
                        </v-card>
                    </v-dialog>
                </v-col>
            </v-row>
            <v-snackbar
                v-model="snackbar"
                multi-line
                :timeout="5000">
                Ligando para {{ callingNumber }}
                <v-btn
                    color="green"
                    text
                    @click="snackbar = false">
                    Fechar
                </v-btn>
            </v-snackbar>
            <v-snackbar v-model="formProspectSalvo">Salvo com sucesso!</v-snackbar>
        </v-container>
</template>


<script>
import Service from '@/services/ProspeccaoService'
import CallService from '@/services/CallService'
import FormInteracaoProspect from '@/components/Forms/FormInteracaoProspect'
import FormProspect from '@/components/Forms/FormProspect'
import FormFichaCliente from '@/components/Forms/FormFichaCliente'
import FormEventoAgenda from '@/components/Forms/FormEventoAgenda'
import Helpers from '@/services/HelpersService'

export default {
    name: 'Prospeccao',
    components: {
        FormInteracaoProspect,
        FormProspect,
        FormFichaCliente,
        FormEventoAgenda
    },
    watch: {
        options: {
            handler () {
                this.loadingData = true
                const { sortBy, sortDesc, page, itemsPerPage } = this.options
                Service.getProspeccoes(
                    page,
                    itemsPerPage,
                    sortBy[0],
                    sortDesc[0],
                    this.filtroEstado,
                    this.filtroEspecialidade,
                    this.filtroStatus,
                    this.filtroNome,
                    this.filtroCidade,
                    this.filtroCNPJ,
                    this.filtroSegmentos,
                    this.filtroOrigem,
                    this.filtroSegmento2
                ).then(res=>{
                    this.prospeccoes = res.data.dados.data
                    this.totalProspeccoes = res.data.dados.total
                    this.loadingData = false
                })
            },
            deep: true,
        },
    },
    mounted() {
        this.loadingData = true
        this.buscaEspecialidades()
        Service.getProspeccoes(1, 10).then(res=>{
            this.prospeccoes = res.data.dados.data
            this.totalProspeccoes = res.data.dados.total
            this.loadingData = false
        })
    },
    created() {
        Helpers.comboSegmentos().then(resp => {
            if (resp.status == '200') {
                this.segmentos = resp.data.dados
            }
        })
    },
    methods:{
        call(reg){
            const number = reg.US_DDD + reg.US_TEL
            CallService.call(number).then(res=>{
                this.callingNumber = res.data.dados.destino
                this.snackbar = true
            })
        },
        text: item => item.descricao + ' — ' + item.tipo,
        textCnpj(item){
            let i = item.US_CGC.length < 5 ? item.US_CGCMAN : item.US_CGC
            return i
        },
        textStatus(i) {
            const status = this.status.find((v => v.value == i))
            return status ? status.text : i
        },
        buscaEspecialidades(){
            Service.getEspecialidadesDatasus().then(res=>{
                this.especialidades = res.data.dados
            })
        },
        buscaProspeccoes(){
            this.loadingData = true
            Service.getProspeccoes(
                this.options.page,
                this.options.itemsPerPage,
                this.options.sortBy[0],
                this.options.sortDesc[0],
                this.filtroEstado,
                this.filtroEspecialidade,
                this.filtroStatus,
                this.filtroNome,
                this.filtroCidade,
                this.filtroCNPJ,
                this.filtroSegmentos,
                this.filtroOrigem,
                this.filtroSegmento2
            ).then(res=>{
                this.prospeccoes = res.data.dados.data
                this.totalProspeccoes = res.data.dados.total
                this.loadingData = false
            })
        },
        addInteracao(event) {
            this.interacoes.popup.id = event.R_E_C_N_O_;
            this.interacoes.popup.idkeep = event.US_IDKEEP;
            this.interacoes.popup.ativo = true;
        },
        async downloadExcel() {
            this.exceldownload.loading = true;
            const response = await Service.getProspeccoes(null, null, null, null, this.filtroEstado, this.filtroEspecialidade, this.filtroStatus, this.filtroNome, this.filtroCidade, this.filtroCNPJ, this.filtroSegmentos, this.filtroOrigem, this.filtroSegmento2)
            this.exceldownload.loading = false;
            return response.data.dados;
        },
        concluiEdicaoProspect() {
            this.formProspectSalvo = true
            this.prospect.popup = false
            this.prospect.idedicao = null
            this.prospect.indice = null
            this.options.sortBy[0] = 'R_E_C_N_O_'
            this.options.sortDesc[0] = true
            this.buscaProspeccoes()
        }
    },
    data() {
        return {
            snackbar: false,
            callingNumber: '',
            interacoes:{
                popup: {
                    id: '',
                    idkeep: '',
                    ativo: false
                },
            },
            prospect: {
                popup: false,
                idedicao: null,
                indice: null
            },
            agendamento: {
                popup: false,
                prospect: false,
                entity:"",
                recno:"",
            },
            fichacliente: {
                popup: false,
                idedicao: null,
                prospect: null
            },
            options:{},
            totalProspeccoes: 0,
            search: '',
            filtroEstado: '',
            filtroEspecialidade: '',
            filtroStatus: '',
            filtroNome: '',
            filtroCidade: '',
            filtroCNPJ: '',
            filtroSegmentos: '',
            filtroOrigem: '',
            filtroSegmento2: '',
            loadingData: false,
            especialidades: [],
            segmentos: [],
            status: [
                {value:"0", text:"Não Contatado"},
                {value:"1", text:"Qualificação"},
                {value:"2", text:"Interesse"},
                {value:"5", text:"Cliente"},
                {value:"6", text:"Cancelado/Sem Interesse"},
                {value:"7", text:"Desconsiderar"},
            ],
            prospeccoes:[],
            exceldownload: {
                fields: {
                    nome: 'US_NOME',
                    fantasia: 'US_NREDUZ',
                    cnpj: 'US_CGC',
                    cidade: 'US_MUN',
                    estado: 'US_EST',
                    leitos_sus: 'LEITOS_SUS',
                    leitos_par: 'LEITOS_PAR',
                    leitos_total: 'LEITOS_TOTAL',
                    telefone: 'US_TEL',
                    status: 'US_STATUS'
                },
                loading: false
            },
            estados: [
                {value:"AC", text:"AC"},
                {value:"AL", text:"AL"},
                {value:"AP", text:"AP"},
                {value:"AM", text:"AM"},
                {value:"BA", text:"BA"},
                {value:"CE", text:"CE"},
                {value:"DF", text:"DF"},
                {value:"ES", text:"ES"},
                {value:"GO", text:"GO"},
                {value:"MA", text:"MA"},
                {value:"MT", text:"MT"},
                {value:"MS", text:"MS"},
                {value:"MG", text:"MG"},
                {value:"PA", text:"PA"},
                {value:"PB", text:"PB"},
                {value:"PR", text:"PR"},
                {value:"PE", text:"PE"},
                {value:"PI", text:"PI"},
                {value:"RJ", text:"RJ"},
                {value:"RN", text:"RN"},
                {value:"RS", text:"RS"},
                {value:"RO", text:"RO"},
                {value:"RR", text:"RR"},
                {value:"SC", text:"SC"},
                {value:"SP", text:"SP"},
                {value:"SE", text:"SE"},
                {value:"TO", text:"TO"},
            ],
            segmentos2: [
                { value: '000002', text: 'Privado' },
                { value: '000001', text: 'Público'},
                { value: '000102', text: 'Corporativo'}
            ],
            headersProspeccoes: [
                {
                    text:"CNPJ",
                    align:"center",
                    sortable:false,
                    value:"US_CGC"
                },
                {
                    text:"Nome",
                    align:"left",
                    sortable:true,
                    value:"US_NREDUZ",
                },
                {
                    text:"Cidade",
                    align:"left",
                    sortable:true,
                    value:"US_MUN"
                },
                {
                    text:"UF",
                    align:"center",
                    sortable:true,
                    value:"US_EST"
                },
                {
                    text:"Leitos Sus",
                    align:"center",
                    sortable:true,
                    value:"LEITOS_SUS"
                },
                {
                    text:"Leitos Part.",
                    align:"center",
                    sortable:true,
                    value:"LEITOS_PAR"
                },
                {
                    text:"Leitos Total",
                    align:"center",
                    sortable:true,
                    value:"LEITOS_TOTAL"
                },
                {
                    text:"Telefone",
                    align:"left",
                    sortable:true,
                    value:"US_TEL"
                },
                {
                    text:"Status",
                    align:"left",
                    sortable:true,
                    value:"US_STATUS"
                },
                {
                    text:"Actions",
                    sortable:false,
                    align:"center",
                    value:"action"
                }
            ],
            origens: [
               {value:"Z", text:"Direção"},
               {value:"I", text:"Integração"}
            ],
            formProspectSalvo: false
        }
    },
}
</script>

<style scoped>
    div {
        -webkit-user-select: none;  /* Chrome Todos / Safari Todos */
        -moz-user-select: none;     /* Firefox Todos */
        -ms-user-select: none;      /* IE 10+ */
        -o-user-select: none;
        user-select: none;
    }
    a{
        text-decoration:none;
        font-weight: 500;
        color: #0088a3;
    }
    span{
        margin-right: 5px;
        font-size:15px
    }
    .container-filtros{
        background-color:white;
        border-radius: 4px;
        color:black;
        margin:11px;
        padding:10px;
        width:100%
    }
    .filtros{
        display:flex;
        justify-content:space-around;
    }
</style>
