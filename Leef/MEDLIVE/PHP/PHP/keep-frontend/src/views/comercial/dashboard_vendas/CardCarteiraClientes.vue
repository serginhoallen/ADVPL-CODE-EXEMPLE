<template>
    <v-card :height="height">
        <v-card-title>
            <v-toolbar elevation="0" dense :height="30">
                <v-toolbar-title>Carteira de Clientes</v-toolbar-title>                                                     
                <v-spacer></v-spacer>
                <v-select
                    dense
                    v-model="filtroSituacao"
                    :items="['Ativo','Inativo','Bloqueado','Inativando','Reativado']"
                    multiple
                    @change="filtrarCarteira"
                    clearable
                    hide-details
                    flat
                    single-line
                    label="Filtrar Situação"
                />
                <v-spacer></v-spacer>
                <v-text-field                
                    v-model="search"
                    prepend-icon="mdi-magnify"
                    label="Buscar"                
                    single-line                    
                    hide-details 
                    dense
                    class="float-right search" 
                />
            </v-toolbar>
        </v-card-title>

        <v-data-table 
            class="tabela_clientes"
            dense
            :headers="headers"
            :items="dadosFiltrados"
            :search="search"    
            :items-per-page="itemsPerPage"
            :loading="loading">
            <template v-for="(h, index) in headers" v-slot:[`item.${h.value}`]="{ item }">
                <div v-if="!h.type" :key="index">
                    {{item[h.value]}}
                </div>
            </template>
            <template v-slot:[`item.A1_COD`]="{item}">
                <router-link target="_blank" :to="{name: 'Cliente', params:{id:item.R_E_C_N_O_}}">{{item.A1_COD}}</router-link>
            </template>                        
            <template v-slot:[`item.R_E_C_N_O_`]="{ item }">
                <div class="d-flex justify-center">
                    <v-btn icon @click="call(item.TELEFONE)" x-small>
                        <v-icon color="green">mdi-phone</v-icon>
                    </v-btn>
                    <v-btn icon target="_blank" :href="'http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + item.R_E_C_N_O_" x-small>
                        <v-icon color="blue">mdi-open-in-new</v-icon>
                    </v-btn>
                    <v-btn icon @click="openCotacoes(item)" x-small>
                        <v-icon :color="item.hasCotacao == true ? 'cyan' : 'red'">mdi-account-convert</v-icon>
                    </v-btn>
                </div>                            
            </template>
        </v-data-table>
        <v-dialog v-model="cotacoes.ativo" max-width="1024" persistent>
            <v-card :loading="cotacoes.loading">
                <v-card-title>
                    <span class="headline">Cotações</span>
                    <v-btn class="ml-2" color="secondary" @click="openCotacao(false)">
                        <v-icon color="white">mdi-plus</v-icon>
                    </v-btn>                                   
                </v-card-title>
                <v-simple-table>
                    <template v-slot:default>
                        <thead>
                            <tr>
                                <th class="text-left">Produto</th>                                                                                        
                                <th class="text-center">Preço</th>
                                <th class="text-center">Quantidade</th>
                                <th class="text-center">Observacao</th>
                                <th class="text-center">Situação</th>                                            
                                <th class="text-center">Data</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr @click="openCotacao(true, item)" v-for="item in cotacoes.dados" :key="item.idcotacao" style="cursor:pointer">
                                <td class="text-left">{{ item.produto.descricao }}</td>
                                <td class="text-center">{{ new Number(item.preco).toLocaleString() }}</td>
                                <td class="text-center">{{ item.quantidade }}</td>
                                <td class="text-center">{{ item.observacao }}</td>
                                <td class="text-center">{{ situacoes.get(item.situacao) }}</td>
                                <td class="text-center">{{ new Date(item.updated_at).toLocaleDateString() }}</td>
                            </tr>
                        </tbody>
                    </template>
                </v-simple-table>
                <v-card-actions>
                    <v-spacer></v-spacer>                                            
                    <v-btn color="secondary" @click="limpaCotacoes">Fechar</v-btn>                       
                </v-card-actions>
            </v-card>
        </v-dialog>
        <v-dialog v-model="cotacoes.popup.ativo" max-width="1024" persistent>
            <v-card :loading="cotacoes.popup.loading">
                <v-form ref="cotacao">
                <v-card-title>
                    <span class="headline">Cadastrar Cotação</span>  
                    <hr class="mt-6" width="100%">                                                               
                </v-card-title>
                <v-container>
                    <v-row>
                        <v-col>
                            <v-textarea 
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                label="Observação"
                                v-model="cotacoes.popup.observacao">
                            </v-textarea>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col cols="5" align-self="center">
                        <v-autocomplete
                                :items="cotacoes.produtos"
                                v-model="cotacoes.popup.idproduto"
                                item-value="idproduto"
                                item-text="descricao"
                                label="Produto"
                                readonly
                        >
                        </v-autocomplete>
                        </v-col>
                        <v-col cols="2" align-self="center">
                            <v-text-field 
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']" 
                                label="Quantidade" 
                                v-model="cotacoes.popup.quantidade">
                            </v-text-field>
                        </v-col>
                        <v-col cols="2" align-self="center" class="mb-4">
                            <span class="title">Preço:</span>
                            <money 
                                style="font-size:18px; width:140px" 
                                v-model="cotacoes.popup.preco" 
                                :value="cotacoes.popup.preco"
                                required                                            
                            ></money>
                        </v-col>                                
                        <v-col cols="3" align-self="center">
                            <v-select 
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                v-model="cotacoes.popup.situacao"
                                :items="[
                                    {value:'P', text:'Pendente'},
                                    {value:'EP', text:'Em Pedido'},
                                    {value:'N', text:'Não possui interesse'},
                                    {value:'C', text:'Comprou concorrente'},                                                
                                ]" 
                                label="Situação"></v-select>
                        </v-col>                                     
                    </v-row>
                    <v-row v-if="cotacoes.popup.situacao == 'C'">
                        <v-col cols="3">
                            <span class="title">Preço Concorrente:</span>
                            <money style="font-size:18px" v-model="cotacoes.popup.preco_ganho" :value="cotacoes.popup.preco_ganho"></money>
                        </v-col>
                        <v-col cols="9">
                            <v-text-field label="Concorrente" v-model="cotacoes.popup.concorrente"></v-text-field>    
                        </v-col>
                    </v-row>
                </v-container>
                <v-card-actions>
                    <v-spacer></v-spacer>                                            
                    <v-btn color="secondary" @click="limpaCotacao()">Voltar</v-btn> 
                    <v-btn color="secondary" @click="salvarCotacao(); limpaCotacao()">Salvar</v-btn>                       
                </v-card-actions>
            </v-form>                        
            </v-card>
        </v-dialog>
        <v-snackbar
            v-model="snackbar"
            multi-line
            :timeout="5000">
            Ligando para {{ callingNumber }}
            <v-btn
                color="green"
                text
                @click="snackbar = false"
            >
                Fechar
            </v-btn>            
        </v-snackbar>   
    </v-card>
</template>

<script>
import Service from '@/services/CRMService'
import ProdutoService from '@/services/ProdutoService'
import CallService from '@/services/CallService'

export default {
    name: 'CardCarteiraClientes',

    props: {
        height: { default: 'auto' },
        vendedor: { default: null },
        nucleo: { default: null }
    },

    data: () => {
        return {
            situacoes: new Map(),
            cotacoes: {  
                clienteObj: {},                  
                loading: false,
                dados: [],
                produtos: [],
                ativo: false,
                popup:{     
                    op: false,                   
                    idcotacao: "",
                    quantidade: "",
                    observacao: "",
                    situacao: "",
                    preco_ganho: "",
                    marca_concorrencia: "",
                    idproduto: 11399,
                    ativo: false,
                    loading: false
                }
            },
            filtroSituacao: [],
            headers: [
                { text:"Código", align:"start", sortable: true, value:"A1_COD" },
                { text:"Loja", align:"start", sortable: true, value:"A1_LOJA" },
                { text:"Cliente", align:"start", sortable: true, value:"NOME" },
                { text:"Situação", align:"start", sortable: true, value:"SITUACAO" },
                { text:"Vendedor Externo", align:"start", sortable: true, value:"VENDEXT" },
                { text:"Responsável", align:"left", sortable:true, value:"CONTATO" },
                { text:"Cidade", align:"left", sortable:true, value:"CIDADE" },
                { text:"UF", align:"center", sortable:true, value:"UF" },
                { text:"Telefone", align:"center", sortable:false, value:"TELEFONE" },
                { text:"Ações", align:"center", sortable:false, value:"R_E_C_N_O_" }
            ],
            dados: [],
            dadosFiltrados: [],
            itemsPerPage: 5,
            search: '',
            snackbar: false,
            callingNumber: '',
            loading: false
        }
    }, 

    methods: {
        filtrarCarteira() {
            if (this.filtroSituacao.length == 0) {
                this.dadosFiltrados = this.dados
            } else {
                this.dadosFiltrados = this.dados.filter((item) => {
                    return this.filtroSituacao.indexOf(item.SITUACAO) > -1
                })
            }   
        },

        openCotacoes(item){
            this.cotacoes.clienteObj = item
            this.getCotacoesCliente(item.idcliente)  
            this.cotacoes.popup.idcliente = item.idcliente                  
            this.cotacoes.ativo = true    
        },
        openCotacao(op, item){            
            this.cotacoes.popup.op = op            
            if(op == true){
                //EDICAO
                this.cotacoes.popup.idcotacao = item.idcotacao
                this.cotacoes.popup.idcliente = item.idcliente
                this.cotacoes.popup.idcampanha = item.idcampanha
                this.cotacoes.popup.observacao = item.observacao
                this.cotacoes.popup.situacao = item.situacao
                this.cotacoes.popup.quantidade = item.quantidade
                this.cotacoes.popup.preco = item.preco
                this.cotacoes.popup.preco_ganho = item.preco_ganho == null ? "" : item.preco_ganho
                this.cotacoes.popup.concorrente = item.marca_concorrencia
            }
            this.cotacoes.ativo = false
            this.cotacoes.popup.ativo = true   
        },
        limpaCotacoes(){
            this.cotacoes.ativo = false
            this.cotacoes.dados = []
        },
        limpaCotacao(){
            this.cotacoes.popup.ativo = false
            this.cotacoes.ativo = true
            this.cotacoes.popup.observacao = ""
            this.cotacoes.popup.situacao = ""
            this.cotacoes.popup.quantidade = ""
            this.cotacoes.popup.preco = ""
            this.cotacoes.popup.preco_ganho = ""
            this.cotacoes.popup.concorrente = ""   
            this.$refs.cotacao.resetValidation()  
            this.getCotacoesCliente(this.cotacoes.popup.idcliente)       
        },

        async salvarCotacao(){            
            if(this.$refs.cotacao.validate() == false) return;
            this.cotacoes.popup.loading = true
            if(this.cotacoes.popup.op == false){
                ///INSERE
                await Service.addCotacao({
                    idproduto: this.cotacoes.popup.idproduto,
                    idcliente: this.cotacoes.popup.idcliente,
                    idcampanha: this.cotacoes.popup.idcampanha,
                    observacao: this.cotacoes.popup.observacao,
                    situacao: this.cotacoes.popup.situacao,
                    quantidade: this.cotacoes.popup.quantidade,
                    preco: this.cotacoes.popup.preco,
                    preco_ganho: this.cotacoes.popup.preco_ganho,
                    marca_concorrencia: this.cotacoes.popup.concorrente,
                }).then(()=>{})  
            }else{
                await Service.updateCotacao(this.cotacoes.popup.idcotacao, {
                    idproduto: this.cotacoes.popup.idproduto,
                    idcliente: this.cotacoes.popup.idcliente,
                    idcampanha: this.cotacoes.popup.idcampanha,
                    observacao: this.cotacoes.popup.observacao,
                    situacao: this.cotacoes.popup.situacao,
                    quantidade: this.cotacoes.popup.quantidade,
                    preco: this.cotacoes.popup.preco,
                    preco_ganho: this.cotacoes.popup.preco_ganho,
                    marca_concorrencia: this.cotacoes.popup.concorrente,
                }).then(()=>{})
            }         
            let index = this.dadosFiltrados.findIndex(x => x.idcliente == this.cotacoes.clienteObj.idcliente);
            this.dadosFiltrados[index].hasCotacao = true           
            this.getCotacoesCliente(this.cotacoes.popup.idcliente)
            this.limpaCotacao()
            this.cotacoes.popup.loading = false
        },

        getCarteiraClientes() {
            this.loading = true
            Service.getCarteiraClientesVendedor(this.vendedor, this.nucleo, this.mes).then(resp => {                
                if (!resp.data.erro && resp.data.dados.length > 0) {         
                    this.dados = resp.data.dados
                    this.dadosFiltrados = resp.data.dados
                }
            }).finally(() => {
                this.loading = false
            })
        },

        getCotacoesCliente(idcliente){
            this.cotacoes.loading = true
            Service.getCotacoesCliente(idcliente).then(res=>{
                this.cotacoes.dados = res.data.dados
                this.cotacoes.loading = false
            })
        },

        getProdutosCampanha(){
            ProdutoService.getIAProdutos().then(res=>{
                this.cotacoes.produtos = res.data.dados
            })
        },

        call(number){
            CallService.call(number).then(res=>{
                this.callingNumber = res.data.dados.destino
                this.snackbar = true
            })
        },

        carregar() {
            this.getCarteiraClientes()
            this.getProdutosCampanha() 
        }
    },

    beforeMount() {
        this.getCarteiraClientes()
        this.getProdutosCampanha() 
    },

    mounted() {
        this.situacoes.set('P', 'Pendente')    
        this.situacoes.set('EP', 'Em Pedido')    
        this.situacoes.set('N', 'Não possui interesse')    
        this.situacoes.set('C', 'Comprou Concorrente')    
    },

    watch: {
        vendedor: function(val, oldVal) {
            if (val != oldVal) {
                this.carregar()
            }
        },
        nucleo: function(val, oldVal) {
            if (val != oldVal) {
                this.carregar()
            }
        }
    }
}
</script>

<style scoped>
    .tabela_clientes {
        -webkit-user-select: none;  /* Chrome Todos / Safari Todos */
        -moz-user-select: none;     /* Firefox Todos */
        -ms-user-select: none;      /* IE 10+ */
        -o-user-select: none;
        user-select: none;  
    }
</style>