<template>
    <v-container fluid>
        <v-card>
            <v-dialog max-width="700px" v-model="popup.ativo" persistent>
                <v-card>
                    <v-card-title style="background-color:#224c62">
                        <span class="headline white--text small">Interação</span>
                        <v-spacer></v-spacer>
                        <v-btn icon @click="limpaPopup" small>
                            <v-icon color="white">mdi-close</v-icon>
                        </v-btn>
                    </v-card-title>
                    <v-card-text>
                        <v-container fluid>                       
                            <v-row>
                                <v-col>
                                    <v-checkbox color="primary" label="Produto" v-model="popup.interacao.recno_produto" dense></v-checkbox>
                                </v-col>
                                <v-col>
                                    <v-checkbox color="primary" label="Cliente" v-model="popup.interacao.recno_cliente" dense></v-checkbox>
                                </v-col>
                                <v-col>
                                    <v-checkbox color="primary" label="Pedido" v-model="popup.interacao.recno_pedido" dense></v-checkbox>
                                </v-col>
                                <v-col>
                                    <v-checkbox color="primary" label="Contrato" v-model="popup.interacao.recno_contrato" dense></v-checkbox>
                                </v-col>
                            </v-row>
                            <v-row justify="center">
                                <v-col cols="6">
                                    <v-col>
                                        <v-select :items="['Padrão']" label="Tipo" v-model="popup.interacao.tipo" clearable dense></v-select>
                                    </v-col>
                                </v-col>
                            </v-row>
                            <v-row>
                                <v-textarea label="Descrição" v-model="popup.interacao.interacao" dense></v-textarea>
                            </v-row>
                            <v-alert type="error" dense :value="popup.aviso">
                                {{popup.mensagem}}
                            </v-alert>
                        </v-container>
                    </v-card-text>     
                    <v-card-actions>
                        <v-spacer></v-spacer>    
                        <v-btn color="secondary" class="" @click="limpaPopup">Cancelar</v-btn>
                        <v-btn color="secondary" class="" @click="salvarInteracao">Salvar</v-btn>
                    </v-card-actions>          
                </v-card>            
            </v-dialog>
            <v-dialog max-width="1200px" v-model="popupHistorico.ativo" persistent>
                <v-card>
                    <v-card-title style="background-color:#224c62">
                        <span class="headline white--text">Interações realizadas</span>
                        <v-spacer></v-spacer>
                        <v-btn icon @click="popupHistorico.ativo = false">
                            <v-icon color="white">mdi-close</v-icon>
                        </v-btn>
                    </v-card-title>
                    <v-data-table
                        dense
                        :footer-props="{itemsPerPageOptions: [10,30,50]}"
                        ref="tabelaInteracoes"
                        :headers="popupHistorico.headers"
                        :items="popupHistorico.interacoes"
                        :loading="popupHistorico.loading"
                        loading-text="Carregando dados...">
                        <template v-slot:[`item.idusuario`] = "{item}">
                            {{ item.usuario.nome }}
                        </template>
                        <template v-slot:[`item.updated_at`] = "{item}">
                            {{ new Date(item.updated_at).toLocaleString() }}
                        </template>
                        <template v-slot:[`item.entidade`] = "{item}">
                            {{ trataEntidade(item) }}
                        </template>
                    </v-data-table>    
                </v-card>            
            </v-dialog>
            <v-dialog max-width="1200px" v-model="popupAlternativo.ativo" persistent>
                <v-card>
                    <v-card-title style="background-color:#224c62">
                        <span class="headline white--text">Produtos Alternativos</span>
                        <v-spacer></v-spacer>
                        <v-btn icon @click="popupAlternativo.ativo = false">
                            <v-icon color="white">mdi-close</v-icon>
                        </v-btn>
                    </v-card-title>
                    <v-card-text>
                        <span class="mt-3 title">Alternativos</span>
                        <v-data-table
                            dense
                            ref="tabelaAlternativos"
                            :headers="popupAlternativo.headers"
                            :items="popupAlternativo.alternativos"
                            :loading="popupAlternativo.loading"
                            disable-pagination
                            hide-default-footer
                            loading-text="Carregando dados...">
                            <template v-slot:[`item.B1_DESC`] = "{item} ">
                                {{ item.B1_COD + ' - ' + item.B1_DESC }}
                            </template>
                            <template v-slot:[`item.VLRULTCOMPRA`] = "{item} ">
                                {{ Number(item.VLRULTCOMPRA).toLocaleString({style: 'currency', currency: ''}) }}
                            </template>
                            <template v-slot:[`item.DISPONIVEL`] = "{item} ">
                                {{ Number(item.DISPONIVEL).toLocaleString() }}
                            </template>
                            <template v-slot:[`item.ENDERECAR`] = "{item} ">
                                {{ Number(item.ENDERECAR).toLocaleString() }}
                            </template>
                            <template v-slot:[`item.VALIDADE`] = "{item} ">
                                {{ $moment(item.VALIDADE).format('DD/MM/YYYY') }}
                            </template>
                        </v-data-table>
                        <v-divider></v-divider>
                        <span class="mt-3 title">Similares com Saldo</span>
                        <v-data-table
                            dense
                            ref="tabelaAlternativos"
                            :headers="popupAlternativo.headers"
                            :items="popupAlternativo.similares"
                            :loading="popupAlternativo.loading"
                            disable-pagination
                            hide-default-footer
                            loading-text="Carregando dados...">
                            <template v-slot:[`item.B1_COD`] = "{item} ">
                                {{ item.B1_COD + ' - ' + item.B1_DESC }}
                            </template>
                            <template v-slot:[`item.VLRULTCOMPRA`] = "{item} ">
                                {{ Number(item.VLRULTCOMPRA).toLocaleString({style: 'currency', currency: ''}) }}
                            </template>
                            <template v-slot:[`item.DISPONIVEL`] = "{item} ">
                                {{ Number(item.DISPONIVEL).toLocaleString() }}
                            </template>
                            <template v-slot:[`item.ENDERECAR`] = "{item} ">
                                {{ Number(item.ENDERECAR).toLocaleString() }}
                            </template>
                            <template v-slot:[`item.VALIDADE`] = "{item} ">
                                {{ $moment(item.VALIDADE).format('DD/MM/YYYY') }}
                            </template>
                        </v-data-table>
                    </v-card-text>
                </v-card>         
            </v-dialog>
            <v-container fluid>             
                <v-row> 
                    <v-col>
                        <v-select
                            dense
                            clearable
                            :items="[{value: '', text: 'Todas'},{value: '0101', text: 'Matriz'},{value: '0105', text: 'Filial SP'}]"
                            label="Filial"
                            v-model="filtros.filial"
                        />
                    </v-col>   
                    <v-col>
                        <v-text-field
                            dense
                            clearable
                            label="Cliente"
                            v-model="filtros.cliente"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            dense
                            clearable
                            label="Produto"
                            v-model="filtros.produto"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            dense
                            clearable
                            label="Pedido"
                            v-model="filtros.pedido"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            dense
                            clearable
                            label="Fornecedor"
                            v-model="filtros.fornecedor"
                        />
                    </v-col>
                    <v-col cols="1">
                        <v-btn @click="getContratosPendentes" small>
                            <v-icon small>mdi-filter</v-icon>Filtrar
                        </v-btn>
                    </v-col>
                    <v-col cols="1">                    
                        <v-menu     
                            content-class="menu-headers"                   
                            v-model="menuColunas"
                            :close-on-content-click="false"                        
                            transition="scale-transition"
                            offset-y
                            min-width="250px"
                            max-height="400px"
                        >
                            <template v-slot:activator="{ on }">                                                                
                                <v-btn v-on="on" small>Colunas</v-btn>
                            </template>    
                            <v-card>
                                <v-list subheader two-line flat dense>
                                <v-list-item-group multiple>
                                    <v-list-item v-for="item in tabela.headers" :key="item.value" dense>
                                        <template v-slot:default="">
                                            <v-list-item-action >
                                                <v-checkbox   
                                                    color="#0088a3"                                             
                                                    v-model="item.checked"
                                                    :value="selectedHeaders.includes(item.value)"
                                                    :true-value="true"
                                                    :false-value="false"
                                                    @change="toggle($event, item.value)"
                                                ></v-checkbox>
                                            </v-list-item-action>
                                            <v-list-item-content>
                                                <v-list-item-title>{{item.text}}</v-list-item-title>                                            
                                            </v-list-item-content>
                                        </template>
                                    </v-list-item>
                                </v-list-item-group>
                                </v-list>
                            </v-card>                                                                               
                        </v-menu>
                    </v-col>                
                </v-row>               
                <v-row>
                    <v-col>
                        <v-data-table
                            dense
                            :footer-props="{itemsPerPageOptions: [20,50,100]}"
                            ref="tabela"
                            :headers="computedHeaders"
                            :items="tabela.dados"
                            :loading="tabela.loading"
                            loading-text="Carregando dados..."
                            :options.sync="options"
                            :server-items-length="tabela.total"
                            :search="tabela.search"
                        >
                            <template v-slot:[`item.codloja`] = "{item}">
                                <a :href="'http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + item.A1_COD" target="_blank">
                                    {{item.A1_COD +  "-" + item.A1_LOJA}}
                                </a>
                            </template>
                            <template v-slot:[`item.A1_NOME`] = "{item}">
                                <a :href="'http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + item.A1_COD" target="_blank">
                                    {{item.A1_NOME}}
                                </a>
                            </template>
                            <template v-slot:[`item.C6_NUM`] = "{item}">
                                <a :href="'http://consultas.medlive.local/pedidos/pedido.php?cod=' + item.C6_NUM" target="_blank">
                                    {{item.C6_NUM}}
                                </a>
                            </template>
                            <template v-slot:[`item.C5_MDCONTR`] = "{item}">
                                <a :href="'http://consultas.medlive.local/contratos/contrato.php?numero=' + item.C5_MDCONTR + '&filial=' + item.FILIAL" target="_blank">
                                    {{item.C5_MDCONTR}}
                                </a>
                            </template>                                                
                            <template v-slot:[`item.preventrega`] = "{item}">
                                {{ calcPrev(item) }}
                            </template>
                            <template v-slot:[`item.PENDENTE`] = "{item}">
                                {{ parseInt(item.PENDENTE) }}
                            </template>
                            <template v-slot:[`item.B1_UPRC`] = "{item}">
                                {{ new Number(item.B1_UPRC).toFixed(4) }}
                            </template>
                            <template v-slot:[`item.VALOR`] = "{item}">
                                <money style="width:85px" :value="new Number(item.VALOR).toLocaleString()" readonly></money>
                            </template>
                            <template v-slot:[`item.DISPONIVEL`] = "{item}">
                                {{ new Number(item.DISPONIVEL).toLocaleString() }}
                            </template>
                            <template v-slot:[`item.DISPONIVEL_ALTERNATIVO`] = "{item}">
                                {{ new Number(item.DISPONIVEL_ALTERNATIVO).toLocaleString() }}
                            </template>
                            <template v-slot:[`item.DISPONIVEL_ENDERECAR`] = "{item}">
                                {{ new Number(item.DISPONIVEL_ENDERECAR).toLocaleString() }}
                            </template>
                            <template v-slot:[`item.TOTAL_PEDIDO`] = "{item}">
                                <money style="width:85px" :value="new Number(item.TOTAL_PEDIDO).toFixed(2)" readonly></money>
                            </template>
                            <template v-slot:[`item.PENDENTE_VALOR`] = "{item}">
                                <money style="width:85px" :value="item.VALOR * item.PENDENTE" readonly></money>
                            </template>
                            <template v-slot:[`item.B1_DESC`] = "{item} ">
                                {{ item.B1_COD + ' - ' + item.B1_DESC }}
                            </template>
                            <template v-slot:[`item.action`] = "{item}">
                                <v-btn icon @click="abrePopup(item)" x-small>
                                    <v-icon color="cyan">mdi-account-convert</v-icon>
                                </v-btn>
                                <v-btn icon @click="abrePopupHistorico(item)" x-small>
                                    <v-icon color="red">mdi-history</v-icon>
                                </v-btn>
                                <v-btn icon @click="abrePopupAlternativo(item)" x-small>
                                    <v-icon color="green">mdi-swap-vertical</v-icon>
                                </v-btn>
                            </template>
                        </v-data-table>   
                    </v-col>    
                </v-row> 
                <v-snackbar v-model="snackbar.ativo" color="green" dark>{{ snackbar.mensagem }}</v-snackbar>                      
            </v-container>    
        </v-card>    
    </v-container>
</template>

<script>

import Service from '@/services/LicitacaoService'

export default {
    name: 'FaturamentoPendente',
    props: {
        contrato: {
            type: String,
            default: null           
        }
    },
    computed: {
        computedHeaders(){            
            return this.tabela.headers.filter(h=>{
                return this.selectedHeaders.includes(h.value)
            })
        } 
    },
    watch: {
        options: {
            handler () {     
                this.tabela.loading = true
                const { sortBy, sortDesc, page, itemsPerPage } = this.options
                Service.getContratosPendentes(
                    page,
                    itemsPerPage,
                    sortBy[0],
                    sortDesc[0],
                    this.filtros.cliente,
                    this.filtros.pedido,
                    this.filtros.produto,
                    this.contrato,
                    this.filtros.fornecedor,
                    this.filtros.filial
                ).then(res=>{
                    this.tabela.dados = res.data.dados.data
                    this.tabela.total = res.data.dados.total
                    this.tabela.loading = false
                    this.emiteTotal()
                })                   
            },
            deep: true,
        },
    }, 
    mounted(){                  
        this.tabela.loading = true
        Service.getContratosPendentes(1, 50, null, null, null, null, null, this.contrato, null, '').then(res=>{            
            this.tabela.dados = res.data.dados.data
            this.tabela.total = res.data.dados.total
            this.tabela.loading = false
            this.emiteTotal()
        })
        for(let x in this.tabela.headers){
            if(this.tabela.headers[x].checked == true) this.selectedHeaders.push(this.tabela.headers[x].value)
        }
    },
    methods: {  
        trataEntidade(item){
            let retorno = []
            if(item.recno_produto != null && item.recno_produto != "") retorno.push("Produto")
            if(item.recno_cliente != null && item.recno_cliente != "") retorno.push("Cliente")
            if(item.recno_pedido != null && item.recno_pedido != "") retorno.push("Pedido")
            if(item.recno_contrato != null && item.recno_contrato != "") retorno.push("Contrato")
            return retorno.join("/")
        },
        calcPrev(item){
            const [day, month, year] = item.C5_EMISSAO.split("/")
            return (new Date(year, month - 1, parseInt(day) + parseInt(item.CN9_MPZENT))).toLocaleDateString()
        },
        toggle(e, event){            
            if(this.selectedHeaders.includes(event)){
                this.selectedHeaders = this.selectedHeaders.filter(x=>{return x != event})
            }else{
                this.selectedHeaders.push(event)
            }
        },
        getContratosPendentes(){
            this.tabela.loading = true
            Service.getContratosPendentes(
                1,
                this.options.itemsPerPage,
                this.options.sortBy[0],
                this.options.sortDesc[0],
                this.filtros.cliente,
                this.filtros.pedido,
                this.filtros.produto,
                this.contrato,
                this.filtros.fornecedor,
                this.filtros.filial
            ).then(res=>{
                this.tabela.dados = res.data.dados.data
                this.tabela.total = res.data.dados.total
                this.tabela.loading = false
                this.emiteTotal()
            })
        },

        abrePopup(item) {
            this.popup.dados = item 
            this.popup.ativo = true
        },

        async abrePopupAlternativo(item) {
            this.popupAlternativo.loading = true
            this.popupAlternativo.similares = [];
            this.popupAlternativo.alternativos = [];
            this.popupAlternativo.ativo = true
            const response = await Service.getItensAlternativos('0101', item.B1_COD)
            if (response.status == 200) {
                this.popupAlternativo.similares = response.data.dados.similares
                this.popupAlternativo.alternativos = response.data.dados.alternativos
            }
            this.popupAlternativo.loading = false
        },

        async abrePopupHistorico(item) {
            this.limpaPopup()
            this.popupHistorico.loading = true 
            this.popupHistorico.ativo = true 
            const response = await Service.listaInteracoes(item.RECNOPROD, item.RECNOCLI, item.RECNOCONTR, item.RECNOPED)
            if (response.status == '200') {
                this.popupHistorico.interacoes = response.data.dados
            }
            this.popupHistorico.loading = false 
        },

        async salvarInteracao() {
            if (!this.popup.interacao.recno_produto && !this.popup.interacao.recno_pedido && !this.popup.interacao.recno_cliente && !this.popup.interacao.recno_contrato) {
                this.popup.mensagem = 'Pelo menos um tipo deve ser marcado nas opções.'
                this.popup.aviso = true
                return
            }
            if (this.popup.interacao.interacao == '' || !this.popup.interacao.interacao) {
                this.popup.mensagem = 'Interação deve ser preenchida'
                this.popup.aviso = true
                return
            }

            if (this.popup.interacao.recno_produto) {
                this.popup.interacao.recno_produto = this.popup.dados.RECNOPROD
            }
            if (this.popup.interacao.recno_cliente) {
                this.popup.interacao.recno_cliente = this.popup.dados.RECNOCLI
            }
            if (this.popup.interacao.recno_pedido) {
                this.popup.interacao.recno_pedido = this.popup.dados.RECNOPED
            }
            if (this.popup.interacao.recno_contrato) {
                this.popup.interacao.recno_contrato = this.popup.dados.RECNOCONTR
            }
            this.popup.interacao.contrato_origem = this.popup.dados.RECNOCONTR
            const response = await Service.postInteracao(this.popup.interacao)
            if (response.status == '201') {
                this.popup.interacao = {}
                this.popup.dados = {}
            }
            this.snackbar.mensagem = response.data.mensagem
            this.snackbar.ativo = true
            this.popup.ativo = false            
        },

        limpaPopup() {
            this.popup = {
                ativo: false,
                dados: {},
                interacao: {},
                aviso: false,
                mensagem: ''
            }
        },

        emiteTotal() {
            this.emits.valorpendente = 0
            this.tabela.dados.map(item => {
                this.emits.valorpendente += (item.VALOR * item.PENDENTE)
            })
            this.$emit('vlrpendente', this.emits.valorpendente);
        }
    },
    data() {
        return {
            popup:{
                ativo: false,
                dados: {},
                interacao: {},
                aviso: false,
                mensagem: ''
            },
            popupHistorico: {
                ativo: false,
                interacoes: [],
                headers: [
                    { text:'Data/Hora', value:'updated_at', sortable: true },
                    { text:'Usuário', value:'idusuario', sortable: true },
                    { text:'Interação', value:'interacao', sortable: true },
                    { text:'Tipo', value:'tipo', sortable: true },
                    { text:'Entidade', value:'entidade', sortable: true }
                ],
                loading: false
            },
            snackbar: {
                ativo: false,
                mensagem: ''
            },
            options: {},
            selectedHeaders: [],
            menuColunas:false,       
            filtros: {
                cliente: '',
                fornecedor: '',
                produto: '',
                filial: ''
            },
            tabela: {
                headers: [
                    { text:'Cod Loja', value:'codloja', checked: false, sortable: true },
                    { text:'Nome', value:'A1_NOME', checked: true, sortable: true },
                    { text:'CNPJ', value:'A1_CGC', checked: false, sortable: true },
                    { text:'Município', value:'A1_MUN', checked: false, sortable: true },
                    { text:'Estado', value:'A1_EST', checked: true, sortable: true },
                    { text:'Empenho Completo', value:'A1_MEMPCMP', checked: false, sortable: true },
                    { text:'Pedido', value:'C6_NUM', checked: true, sortable: true },
                    { text:'Emissão', value:'C5_EMISSAO', checked: true, sortable: true },
                    { text:'Entrega (dias)', value:'CN9_MPZENT', checked: false, sortable: true },
                    { text:'Prev. Entrega', value:'preventrega', checked: false, sortable: true },
                    { text:'Item', value:'B1_DESC', checked: false, sortable: true },
                    { text:'Desc. Genérica', value:'DESCGEN', checked: true, sortable: true },
                    { text:'Fabricante', value:'B1_MFABR', checked: true, sortable: true },
                    { text:'Contrato', value:'C5_MDCONTR', checked: true, sortable: true },
                    { text:'Empenho', value:'C5_EMPENH', checked: false, sortable: true },
                    { text:'Ult.Compra', value:'B1_UPRC', checked: false, sortable: true },
                    { text:'Disponível', value:'DISPONIVEL', checked: false, sortable: true },
                    { text:'Disp. Endereçar', value:'DISPONIVEL_ENDERECAR', checked: false, sortable: true },
                    { text:'Disp. Alternativo', value:'DISPONIVEL_ALTERNATIVO', checked: false, sortable: true },
                    { text:'Disp. Alt. Endereçar', value:'altend', checked: false, sortable: true }, 
                    { text:'Qtd. Original', value:'C6_QTDVEN', checked: true, sortable: true },                  
                    { text:'Qtd. Pendente', value:'PENDENTE', checked: true, sortable: true },
                    { text:'Valor', value:'VALOR', checked: true, sortable: true },
                    { text:'Pendente', value:'PENDENTE_VALOR', checked: true, sortable: true },
                    { text:'Vlr. Pedido', value:'TOTAL_PEDIDO', checked: false, sortable: true },
                    { text:'% MC', value:'MC_PERCENT', checked: false, sortable: true },
                    { text:'Ações', value:'action', checked: true, sortable: false, width: 100 }
                ],
                total: 0,
                dados: [],
                loading: false,
                search: ''
            },
            emits: {
                valorpendente: 0
            },
            popupAlternativo: {
                ativo: false,
                loading: false,
                similares: [],
                alternativos: [],
                headers: [
                    { text:'Produto', value:'B1_COD', sortable: true },
                    { text:'Ult. Compra (R$)', value:'VLRULTCOMPRA', sortable: true, align: 'end' },
                    { text:'Lote', value:'LOTE', sortable: true, align: 'end' },
                    { text:'Validade', value:'VALIDADE', sortable: true, align: 'start' },
                    { text:'Disponível', value:'DISPONIVEL', sortable: true, align: 'end' },
                    { text:'Endereçar', value:'ENDERECAR', sortable: true, align: 'end' }
                ]
            }
        }
    },
}
</script>

<style scoped>
    a{
        text-decoration:none;
    }
    .v-data-table >>> td{
        font-size:0.68rem
    }
    .menu-headers::-webkit-scrollbar {
        width: 0.8em;
        height: 0.6em
    }
    .menu-headers::-webkit-scrollbar-track {
        background-color:#0c4b56;
        box-shadow: inset 0 0 6px rgba(0,0,0,0.3);
        -webkit-box-shadow: inset 0 0 6px rgba(0,0,0,0.3);
    }
    .menu-headers::-webkit-scrollbar-thumb {
        background-color: #417783;
        outline: 1px solid #417783;
    }
</style>