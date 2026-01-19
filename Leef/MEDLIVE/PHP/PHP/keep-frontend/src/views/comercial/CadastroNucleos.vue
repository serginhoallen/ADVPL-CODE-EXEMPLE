
    <template>    
        <v-container fluid>     
            <div class="text-center ma-2">               
                <v-snackbar v-model="notifyInsercao" :timeout="3000">
                    <p>Inserido com sucesso!</p>
                    <v-btn color="success" text @click="notifyInsercao = false"> Fechar </v-btn>
                 </v-snackbar>
            </div>                 
            <v-row>
                <v-col>
                    <div style="height:60px; display:flex; align-items:baseline">
                        <div>
                            <v-select                            
                                label="Núcleo"
                                solo
                                hide-selected
                                :items="dadosNucleos"
                                item-text="nome"
                                item-value="idnucleo"
                                class="combo_nucleos"
                                :loading="loadItems"    
                                @change="trocaNucleo"                                                         
                            >
                            </v-select>
                        </div>
                        <div style="margin-left: 10px;">   
                            <v-dialog v-model="dialog" persistent max-width="600px">
                                <template v-slot:activator="{ on }">
                                    <v-btn color="secondary" dark v-on="on" @click="nomeNucleo = '';descricaoNucleo=''" style="margin-left:10px"><v-icon>mdi-plus</v-icon></v-btn>
                                </template>   
                                <v-card>
                                    <v-card-title>
                                        <span class="headline">Inserir novo Núcleo</span>
                                    </v-card-title>
                                    <v-card-text>
                                        <v-container>
                                            <v-row>
                                                <v-col cols="12">
                                                    <v-text-field label="Nome" required v-model="nomeNucleo"></v-text-field>
                                                </v-col>
                                                <v-col cols="12">
                                                    <v-text-field label="Descricao" required v-model="descricaoNucleo"></v-text-field>
                                                </v-col>
                                            </v-row>
                                        </v-container>          
                                    </v-card-text>
                                    <v-card-actions>
                                        <v-spacer></v-spacer>
                                        <v-btn color="secondary" text @click="dialog = false">Fechar</v-btn>
                                        <v-btn color="secondary" text @click="dialog = false; insereNucleo()">Salvar</v-btn>
                                    </v-card-actions>
                                </v-card>
                            </v-dialog>                                                           
                        </div>                    
                    </div>               
                </v-col>                
            </v-row>       
            <v-row>
                <v-col>
                    <table-card 
                        :dados="dadosVendedores"
                        :headers="headersVendedores"
                        labelSearch = "Pesquisar Vendedor"
                        :function-delete="confirmaDeleteVendedor"
                    >
                        <template v-slot:header>
                            <v-toolbar elevation="0">                            
                                <span>Vendedores</span>
                                <v-dialog v-model="dialogVendedor" persistent max-width="450px">
                                    <template v-slot:activator="{ on }">
                                        <v-btn color="secondary" v-on="on" style="margin-left:10px; max-width:20px"><v-icon>mdi-plus</v-icon></v-btn>
                                    </template>   
                                    <v-card>
                                        <v-card-title>
                                            <span class="headline">Vincular vendedor ao núcleo</span>
                                        </v-card-title>
                                        <v-card-text>
                                            <v-container dense="true">
                                                <v-row>
                                                    <v-col cols="12">
                                                    <v-select
                                                            :eager="true"
                                                            :full-width="true"
                                                            label="Nome do Vendedor"
                                                            hide-selected
                                                            :return-object="true"
                                                            :items="vendedoresProtheus"
                                                            item-text="A3_NOME"
                                                            item-value="A3_CODIGO"
                                                            @change="trocaVendedorProtheus"
                                                        >
                                                        </v-select>
                                                    </v-col>                                               
                                                </v-row>
                                            </v-container>          
                                        </v-card-text>
                                        <v-card-actions>
                                            <v-spacer></v-spacer>
                                            <v-btn color="secondary" @click="dialogVendedor = false">Fechar</v-btn>
                                            <v-btn color="secondary" @click="dialogVendedor = false; insereVendedor()">Salvar</v-btn>
                                        </v-card-actions>
                                    </v-card>
                                </v-dialog>  
                                <v-spacer></v-spacer>                                           
                            </v-toolbar>
                        </template>
                    </table-card>  
                </v-col>    
            </v-row> 
                <v-dialog v-model="notifyApagar" persistent max-width="400">                
                <v-card>
                    <v-card-title class="headline">Deseja realmente desvincular o vendedor {{this.nomeVendedor}}?</v-card-title>                    
                    <v-card-actions>
                        <v-spacer></v-spacer>
                        <v-btn color="red" text @click="notifyApagar = false; deletaVendedor()">Sim</v-btn>
                        <v-btn text @click="notifyApagar = false">Não</v-btn>
                    </v-card-actions>
                </v-card>
                </v-dialog>
        </v-container>
</template>

<script>
import Service from '@/services/CRMService'
import TableCard from '@/components/TableCard'

export default {
    name: 'CadastroNucleos',
    components: {
        TableCard
    },
    data() {
        return {        
            dadosNucleos: [],
            dadosVendedores: [],
            vendedoresProtheus: [],
            loadItems: true,
            dialog: false,            
            dialogVendedor: false,   
            notifyApagar: false,
            notifyInsercao: false,
            idNucleo: '',
            codigoVendedor: '',
            nomeVendedor: '',
            nomeNucleo: '',           
            idNucleoVendedor: '',
            descricaoNucleo: '',        
            headersVendedores: [
                {
                    text:"Cod Protheus",
                    align:"center",
                    sortable:false,
                    value:"codigo_protheus"
                },
                {
                    text:"Nome",
                    align:"center",
                    sortable:true,
                    value:"nome"
                },
                {
                    text:"Ações",
                    sortable:false,
                    value:"action",                   
                }
            ]
        }
    },
    mounted() {
        this.buscaNucleos()  
        this.buscaVendedoresProtheus()      
    },
    methods:{
        insereNucleo(){
            Service.novoNucleo({
                nome: this.nomeNucleo,
                descricao: this.descricaoNucleo                
            }).then(()=>{
                this.notifyInsercao = true;
                this.buscaNucleos()
            })
        },
        confirmaDeleteVendedor(item){
            this.notifyApagar = true
            this.nomeVendedor = item.nome
            this.idNucleoVendedor = item.idnucleo_vendedor
        },
        deletaVendedor(){
            Service.removeVendedor(this.idNucleoVendedor).then(()=>{                
                this.trocaNucleo(this.idNucleo)
            })
        },
        insereVendedor(){            
            Service.insereVendedor({
                idnucleo: this.idNucleo,
                codigo_protheus: this.codigoVendedor
            }).then(()=>{                                
                this.trocaNucleo(this.idNucleo)
            })
        },
        trocaNucleo(event){
            Service.getVendedores(event).then((res)=>{
                this.dadosVendedores = res.data.dados
                this.idNucleo = event
            })
        },
        trocaVendedorProtheus(event){
            this.codigoVendedor = event.A3_COD            
        },
        buscaVendedoresProtheus(){
            Service.getVendedoresProtheus().then((res)=>{
                this.vendedoresProtheus = res.data.dados                
            })
        },
        buscaNucleos(){
            Service.getDadosNucleos().then((res)=>{
                this.dadosNucleos = res.data.dados
                this.loadItems = false            
            })
        }
    }
}
</script>

<style scoped>
    .combo_nucleos {
        width: 50vh;
    }
</style>