
    <template>    
        <v-container fluid>                                  
            <v-row>  
                <v-col>
                    <v-card>
                        <v-card-title>
                            <v-btn text @click="filtros.visible = !filtros.visible">
                                <v-icon>mdi-filter</v-icon>
                                <span>Filtros</span>
                            </v-btn>                            
                            <v-container fluid class="filtros" v-if="filtros.visible">
                                <v-row>
                                    <v-col cols="10">                            
                                        <v-row dense>
                                            <v-col>
                                                <v-switch v-model="filtros.oncologia" label="Hemoderivados"></v-switch>
                                            </v-col>
                                            <v-col>
                                                <v-select 
                                                    :items="[
                                                        {text:'SPI', value:'SPI'},
                                                        {text:'Quinzenal', value:'Quinzenal'},
                                                        {text:'Mensal', value:'Mensal'}
                                                    ]"
                                                    label="Perfil"                                                    
                                                    solo
                                                    clearable
                                                    dense                                    
                                                    v-model="filtros.perfil"                                
                                                ></v-select>        
                                            </v-col>
                                            <v-col>
                                                <v-menu
                                                    ref="menuInsere"
                                                    v-model="filtros.menuDataInsere"
                                                    :close-on-content-click="false"
                                                    :return-value.sync="filtros.dateInsere"
                                                    transition="scale-transition"
                                                    offset-y
                                                    min-width="100px"
                                                >
                                                    <template v-slot:activator="{ on }">                                                                
                                                        <v-text-field
                                                            label="Próx. Contato"
                                                            dense
                                                            clearable                                            
                                                            v-model="filtros.dateInsere"                                                                    
                                                            prepend-icon="event"
                                                            solo
                                                            readonly                                            
                                                            v-on="on"                                                                                                                                           
                                                        ></v-text-field>
                                                    </template>                                                           
                                                    <v-date-picker v-model="filtros.dateInsere" type="date" no-title scrollable>
                                                        <v-spacer></v-spacer>
                                                        <v-btn text color="primary" @click="filtros.menuDataInsere = false">Cancelar</v-btn>
                                                        <v-btn text color="primary" @click="$refs.menuInsere.save(filtros.dateInsere)">OK</v-btn>
                                                    </v-date-picker>                                     
                                                </v-menu>
                                            </v-col>
                                            <v-col>
                                                <v-select 
                                                    eager 
                                                    dense
                                                    clearable
                                                    solo
                                                    label="Fornecedor"                                                    
                                                    :items="filtros.fabricantes" 
                                                    v-model="filtros.fabricante" 
                                                    item-text="nome" 
                                                    item-value="idfabricante"                                                                                                
                                                ></v-select>
                                            </v-col>
                                            <v-col>
                                                <v-select 
                                                    v-if="usuario.nivel == 'G'"
                                                    eager 
                                                    dense
                                                    clearable
                                                    solo
                                                    label="Vendedor"                                                    
                                                    :items="filtros.vendedores" 
                                                    v-model="filtros.vendedor" 
                                                    item-text="nome" 
                                                    item-value="idvendedor"                                                                                                
                                                ></v-select>
                                            </v-col>
                                            <v-col>
                                                <v-select                                                                         
                                                    dense
                                                    clearable
                                                    solo
                                                    label="Classe"                                                   
                                                    :items="filtros.classes" 
                                                    v-model="filtros.classe" 
                                                    item-text="nome" 
                                                    item-value="nome"                                                                                                
                                                ></v-select>
                                            </v-col>                           
                                        </v-row>
                                        <v-row dense>                                                 
                                            <!--<v-col>
                                                <v-select                                                                         
                                                    dense
                                                    clearable
                                                    solo
                                                    label="Status"                                                    
                                                    :items="filtros.status" 
                                                    v-model="filtros.stat"                                                                                              
                                                ></v-select>
                                            </v-col>-->
                                            <v-col>
                                                <v-text-field
                                                    label="Produto"
                                                    v-model="filtros.produto"
                                                    clearable
                                                    dense
                                                    solo
                                                >

                                                </v-text-field>
                                            </v-col>
                                            <v-col>
                                                <v-text-field
                                                    label="Cliente"
                                                    v-model="filtros.cliente"
                                                    clearable
                                                    dense
                                                    solo
                                                >                                                    
                                                </v-text-field>
                                            </v-col>
                                        </v-row>
                                    </v-col>
                                    <v-col align-self="center" align="center">
                                        <v-btn color="secondary" @click="buscaRecorrencia">Aplicar</v-btn>   
                                    </v-col>
                                </v-row>                               
                            </v-container>                                                                                    
                            <v-spacer></v-spacer>                                                         
                        </v-card-title>
                        <v-data-table
                            dense
                            width="100%"
                            :items="tabela.dados"
                            :options.sync="options"
                            :headers="tabela.headers" 
                            :search="tabela.search"
                            :loading="tabela.loadingData"
                            :server-items-length="total"
                            loading-text="Carregando dados.."                                                                               
                        >   
                            <template v-slot:item.action="{item}">    
                                <div style="display:flex;">
                                    <v-btn icon @click="call(item.telefone)">
                                        <v-icon color="green" :size="20">mdi-phone</v-icon>
                                    </v-btn>                                
                                    <v-btn icon :color="setCor(item.status)" 
                                        @click="popup.dados = item; buscaInteracoes(item.idproduto, item.idcliente, item)" 
                                        style="margin-left:10px"
                                    >
                                        <v-icon :size="20">mdi-account-convert</v-icon>
                                    </v-btn> 
                                </div>                                                                              
                            </template>     
                            <template v-slot:item.ult_vlr="{item}">                               
                               <money readonly :value="item.ult_vlr"></money>                                
                            </template> 
                            <template v-slot:item.data="{item}">                               
                                {{new Date(item.data + '.').toLocaleDateString()}}                      
                            </template>  
                            <template v-slot:item.prox_contato="{item}">                               
                                {{new Date(item.prox_contato + '.').toLocaleDateString()}}                      
                            </template>                                                  
                        </v-data-table>  
                    </v-card>     
                     <v-dialog v-model="popup.dialog" max-width="900px">                          
                        <v-card>
                            <v-card-title>
                                <span class="headline">Interações</span>
                            </v-card-title>
                            <v-card-text>
                                <v-container class="popup-interacao">
                                    <v-row>
                                        <v-col>
                                            <v-select
                                                :items="[{value:'preco', text:'Solicitação de Preço'}, {value:'ligacao', text:'Ligação'}]"
                                                solo                                                
                                                label="Ação"
                                                @input="acaoAtiva"                                                
                                            ></v-select>
                                        </v-col>
                                    </v-row>
                                    <v-row v-if="popup.acoes.ativo == 'preco'">                                                                                                                                                                                                                       
                                        <v-col>
                                            <v-text-field label="Produto" disabled v-model="popup.dados.produto"></v-text-field>
                                        </v-col>
                                        <v-col cols="3">
                                            <v-select label="Fornecedor" 
                                                v-model="popup.acoes.fornecedor"
                                                :items="filtros.fabricantes"
                                                item-text="nome" 
                                                item-value="idfabricante" 
                                                clearable
                                            ></v-select>
                                        </v-col> 
                                        <v-col cols="2">
                                            <v-text-field v-model="popup.acoes.quantidade" label="Quantidade"></v-text-field>
                                        </v-col>   
                                         <v-col cols="2">
                                            <h2>Preço:</h2><money :value="popup.acoes.preco" style="font-size:20px; width:120px"></money>
                                        </v-col>  
                                    </v-row>                                            
                                    <v-row>
                                        <v-col>
                                            <v-list dense >                                                
                                                <v-list-item-group>
                                                    <v-list-item
                                                    v-for="(interacao, i) in popup.interacoes"
                                                    :key="i"
                                                    >                                  
                                                        <v-list-item-content>
                                                            <v-list-item-title><h3>{{new Date(interacao.created_at).toLocaleDateString()}} - {{interacao.texto}}</h3></v-list-item-title>
                                                        </v-list-item-content>
                                                    </v-list-item>
                                                </v-list-item-group>
                                            </v-list>
                                        </v-col>
                                    </v-row>
                                    <v-row>
                                        <v-col cols="12">
                                            <v-textarea outlined label="Descrição" required v-model="popup.texto" :counter="150"></v-textarea>
                                            <v-select
                                                :items="popup.situacoes"
                                                label="Situação"
                                                v-model="popup.situacao"
                                                flat
                                            ></v-select>
                                        </v-col>                                                    
                                    </v-row>
                                </v-container>          
                            </v-card-text>
                            <v-card-actions>
                                <v-spacer></v-spacer>
                                <v-btn color="blue darken-1" text @click="popup.dialog = false; popup.texto = ''; popup.situacao = ''">Fechar</v-btn>
                                <v-btn color="blue darken-1" text @click="popup.dialog = false; salva(); popup.texto = ''; popup.situacao = ''">Salvar</v-btn>
                            </v-card-actions>
                        </v-card>
                    </v-dialog>                                   
                </v-col>                                    
            </v-row> 
            <v-snackbar
                v-model="snackbar"
                multi-line
                :timeout="5000"
            >
                Ligando para {{ callingNumber }}
                <v-btn
                    color="green"
                    text
                    @click="snackbar = false"
                >
                    Fechar
                </v-btn>            
            </v-snackbar>             
        </v-container>
</template>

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
        font-size:15px
    }    
    .filtros .v-input{
        max-width:350px
    }    
</style>

<script>
import Service from '@/services/CRMService'
import CallService from '@/services/CallService'

export default {
    name: 'Recorrencias',
    components: {    
    },
    watch: {
        options: {
            handler () {     
                this.tabela.loadingData = true
                const { sortBy, sortDesc, page, itemsPerPage } = this.options
                Service.getRecorrencia(undefined,undefined,undefined,
                    this.options.page,
                    this.options.itemsPerPage,
                    this.options.sortBy[0],
                    this.options.sortDesc[0],
                    this.filtros.oncologia,
                    this.filtros.perfil,
                    this.filtros.dateInsere,
                    this.filtros.fabricante,
                    this.filtros.vendedor,
                    this.filtros.cliente,
                    this.filtros.produto
                ).then(resp => {                                    
                    this.total = resp.data.dados.total
                    this.tabela.dados = resp.data.dados.data                      
                    this.tabela.loadingData = false
                })                
            },
            deep: true,
        },
    }, 
    data() {
        return {  
            options: {},
            total: 0,
            snackbar: false,
            callingNumber: '',  
            usuario: {},
            filtros:{
                visible: false,
                dateInsere: '',
                perfil: '',  
                oncologia: false,
                menuDataInsere: false,
                fabricantes: [], 
                fabricante:'',
                vendedores: [],
                vendedor: '',
                cliente:'',
                produto:'',
                classes:[
                    {nome:'SOROS E AGUAS'},
                    {nome:'COSMETICO'},
                    {nome:'DIVERSOS'},
                    {nome:'MATERIAL DE EXPEDIENTE'},
                    {nome:'MATERIAL HOSPITALAR'},
                    {nome:'SANEANTES'},
                    {nome:'ONCOLOGICOS'},
                    {nome:'OFICINAIS'},
                    {nome:'MEDICAMENTO'},
                    {nome:'MATERIAL ODONTOLOGICO'},
                    {nome:'NUTRICAO'},
                    {nome:'HIGIENE E LIMPEZA'},                    
                ],
                classe: '',
                status: [
                    {
                        text: 'Sem interação',
                        value: null
                    },
                    {
                        text: 'Atenção',
                        value: 'A'
                    },
                    {
                        text: 'Ok',
                        value: 'O'
                    },
                    {
                        text: 'Bloqueado',
                        value: 'B'
                    }
                ],
                stat: ''
            },
            tabela :{
                search: '',                      
                loadingData: false,
                dados: [],
                headers: [
                    {
                        text:"Cód Produto",
                        align:"center",
                        sortable:true,
                        value:"codprod",
                        width:"4%"
                    },
                    {
                        text:"Cód Cliente",
                        align:"center",
                        sortable:true,
                        value:"codcliente",
                        width:"4%"
                    },
                    {
                        text:"Loja",
                        align:"center",
                        sortable:true,
                        value:"loja",
                        width:"3%"
                    },
                    {
                        text:"Cliente",
                        align:"left",
                        sortable:true,
                        value:"cliente",
                        width:"28%"
                    },
                    {
                        text:"Produto",
                        align:"left",
                        sortable:true,
                        value:"produto",
                        width:"31%"
                    },
                    {
                        text:"Últ. Compra",
                        align:"center",
                        sortable:true,
                        value:"data",
                        width:"4%"
                    },
                    {
                        text:"Últ. Quant.",
                        align:"left",
                        sortable:true,
                        value:"ult_qtd",
                        width:"4%"
                    },
                    {
                        text:"Últ. Valor",
                        align:"left",
                        sortable:true,
                        value:"ult_vlr",
                        width:"5%"
                    },
                    {
                        text:"Consultor",
                        align:"left",
                        sortable:true,
                        value:"consultor",
                        width:"10%"
                    },
                    {
                        text:"Perfil",
                        align:"left",
                        sortable:true,
                        value:"perfil",
                        width:"5%"
                    },
                    {
                        text:"Próximo Contato",
                        align:"left",
                        sortable:true,
                        value:"prox_contato",
                        width:"5%"
                    },
                    {
                        text:"Ações",
                        sortable:false,
                        value:"action",
                        align:"center",
                        width:"8%"
                    }                
                ]
            },
            popup:{
                acoes:{
                    ativo: '',
                    preco: '',
                    fornecedor:'',
                    quantidade:''
                },
                dialog: false,
                dados: {},
                texto: '',
                interacoes:[],
                situacoes: [
                    {
                        text: 'Atenção',
                        value: 'A'
                    },
                    {
                        text: 'Ok',
                        value: 'O'
                    },
                    {
                        text: 'Bloqueado',
                        value: 'B'
                    }
                ],
                situacao: ''
            }                                                                                                                          
        }
    },
    mounted() {            
        this.usuario = JSON.parse(localStorage.getItem('usuario'))          
        Service.getRecorrencia(undefined,undefined,undefined, 1, 15).then(resp => {   
            this.total = resp.data.dados.total                                 
            this.tabela.dados = resp.data.dados.data            
            this.tabela.loadingData = false
        })        
        this.usuario = JSON.parse(localStorage.getItem('usuario'))       
        this.buscaFabricantes()   
        this.buscaVendedores()
    },
    methods:{
        acaoAtiva(event){            
            this.popup.acoes.ativo = event
        },
        call(number){
            CallService.call(number).then(res=>{
                this.callingNumber = res.data.dados.destino
                this.snackbar = true
            })
        },
        buscaRecorrencia(){            
            this.tabela.loadingData = true            
            Service.getRecorrencia(
                undefined,undefined,undefined,
                this.options.page,
                this.options.itemsPerPage,
                this.options.sortBy[0],
                this.options.sortDesc[0],
                this.filtros.oncologia,
                this.filtros.perfil,
                this.filtros.dateInsere,
                this.filtros.fabricante,
                this.filtros.vendedor,
                this.filtros.cliente,
                this.filtros.produto            
            ).then(resp => {                                    
                this.total = resp.data.dados.total
                this.tabela.dados = resp.data.dados.data 
                this.tabela.loadingData = false                     
            })
        },
        buscaFabricantes(){
            Service.getFabricantes().then(res=>{
                if(!res.data.erro){
                    this.filtros.fabricantes = res.data.dados
                }
            })
        },
        buscaVendedores(){
            Service.getVendedoresRecorrencias().then(res=>{
                if(!res.data.erro){
                    this.filtros.vendedores = res.data.dados
                }
            })
        },
        buscaInteracoes(idproduto, idcliente){
            this.acoes = { ativo: '', preco: '', fornecedor:'', quantidade:'' }
            Service.getInteracoes(idproduto, idcliente).then(res=>{
                this.popup.interacoes = res.data.dados
                this.popup.dialog = true
            })
        },
        salva(){
            this.acoes.ativo = ""
            Service.setInteracao(this.popup.texto, this.popup.dados.idproduto, this.popup.dados.idcliente, this.popup.situacao).then(res=>{                
                this.tabela.dados[this.tabela.dados.indexOf(this.popup.dados)].status = res.data.dados.status.status
            })
        },
        setCor(status) {
            let cor = 'cyan'
            switch (status) {
                case 'A': cor = 'warning'; break;
                case 'O': cor = 'success'; break;
                case 'B': cor = 'error'; break;
            }
            return cor
        }  
    }
}
</script>

