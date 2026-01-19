<template>
    <v-container fluid>        
        <v-tabs
            v-model="tab">
            <v-tabs-slider></v-tabs-slider>
            <v-tab
                href="#tab-metas">
                Metas Gerais
            </v-tab>                  
            <v-tab-item value="tab-metas">
                <v-toolbar elevation="0">                            
                    <span class="title">Cadastrar Meta</span>                                         
                    <v-dialog dense v-model="dialogMetasGerais" persistent max-width="450px">
                        <template v-slot:activator="{ on }">
                            <v-btn color="secondary" dense v-on="on" style="margin-left:10px; max-width:20px"><v-icon>mdi-plus</v-icon></v-btn>
                        </template>   
                        <v-card>
                            <v-card-title>
                                <span class="headline">Cadastrar Meta</span>
                            </v-card-title>
                            <v-card-text>
                                <v-container dense="true">
                                    <v-row>
                                        <v-col cols="6">
                                            <v-text-field counter="4" dense solo full-width label="Ano" v-model="ano"></v-text-field>
                                        </v-col> 
                                        <v-col cols="6">
                                            <v-text-field counter="2" dense solo full-width label="Mês" v-model="mes"></v-text-field>
                                        </v-col>
                                    </v-row>
                                    <v-row>
                                        <v-col cols="6">
                                            <h3>Meta:</h3>
                                            <money class="title" style="width:25vh; margin-top:18px" v-model="valorMetaMes"></money>
                                        </v-col>
                                            <v-col cols="6">   
                                            <h3>Segmento:</h3>                                                     
                                            <v-select :items="segmentos" v-model="segmento"></v-select>
                                        </v-col>                                              
                                    </v-row>
                                    <v-row>
                                        <v-col cols="6">
                                            <h3>Nº Dias:</h3>
                                            <v-text-field dense solo full-width v-model="nDias"></v-text-field>
                                        </v-col>
                                            <v-col cols="6">   
                                            <h3>Percentual MC no Mês:</h3>                                                     
                                            <v-text-field suffix="%" dense solo full-width v-model="percentMes"></v-text-field>
                                        </v-col>                                              
                                    </v-row>
                                </v-container>          
                            </v-card-text>
                            <v-card-actions>
                                <v-spacer></v-spacer>
                                <v-btn color="secondary" @click="dialogMetasGerais = false; resetDialog()">Fechar</v-btn>
                                <v-btn color="secondary" @click="dialogMetasGerais = false; cadastraMeta()">Salvar</v-btn>
                            </v-card-actions>
                        </v-card>
                    </v-dialog>                         
                    <v-spacer></v-spacer>
                    <v-text-field                
                        v-model="search"
                        prepend-icon="mdi-magnify"
                        label="Buscar..."
                        height="25px"    
                        style="max-width:300px"                
                        single-line                    
                        hide-details
                    ></v-text-field>
                </v-toolbar>
                <v-data-table 
                    :items="dadosMetas"
                    :headers ="headersMetasGerais"                       
                    :items-per-page="10"
                    :search="search"
                >                                              
                    <template v-slot:item.VlrMetaMes="{item}">
                        {{new Number(item.VlrMetaMes).toLocaleString()}}
                    </template>
                    <template v-slot:item.action="{ item }">
                        <div style="display:flex">
                            <v-icon medium @click="editaMetaGeral(item)" color="blue">
                                mdi-pencil
                            </v-icon>
                            <v-icon medium @click="deletaMetaGeral(item)" color="red">
                                mdi-delete
                            </v-icon>     
                        </div>                                   
                    </template>
                </v-data-table>                     
            </v-tab-item>                       
        </v-tabs>
    </v-container>
</template>

<script>
import Service from '@/services/CRMService.js'
import PermissoesService from '@/services/PermissoesService.js'
import FinanceiroService from '@/services/FinanceiroService.js'
import HelpersService from '@/services/HelpersService.js'

export default {    
    inheritAttrs: false,
    name: 'ParametrosSistema',   
    components:{},
    computed: {
        usuariosFiltrados() {
            return this.ccontabil.usuarios.dados.filter(value => {
                return value.nome.toLowerCase().indexOf(this.ccontabil.usuarios.search.toLowerCase()) != -1
            })
        },
        contasFiltradas() {
            return this.ccontabil.contas.dados.filter(value => {
                return value.CT1_DESC01.toLowerCase().indexOf(this.ccontabil.contas.search.toLowerCase()) != -1 || value.CT1_CONTA.indexOf(this.ccontabil.contas.search) != -1
            })
        }
    },
    data (){        
        return {
            idEdita: '',
            percentMes: '',
            nDias: '',
            segmento: '',
            valorMetaMes: '',
            mes: '',
            ano: '',
            opEdit: false,
            dialogMetasGerais: false,
            notifyApagar: false,
            search:'',
            segmentos: [
                {
                    value:"000001", text:"Privado"
                },
                {
                    value:"000002", text:"Público"
                }
            ],
            headersMetasGerais: [
                {
                    text:"Ano",
                    align:"center",
                    sortable:true,
                    value:"Ano"
                },
                {
                    text:"Mes",
                    align:"center",
                    sortable:true,
                    value:"Mes"
                },
                {
                    text:"Segmento",
                    sortable:true,
                    align:"center",
                    value:"Segmento",                   
                },
                {
                    text:"Valor meta Mês",
                    sortable:true,
                    align:"center",
                    value:"VlrMetaMes",                                      
                },
                {
                    text:"Numero de dias",
                    sortable:true,
                    align:"center",
                    value:"NumDias",                   
                },
                {
                    text:"PerMcMes",
                    sortable:true,
                    align:"center",
                    value:"PerMCMes",                   
                },
                {
                    text:"Ações",
                    sortable:false,
                    value:"action",                   
                }
            ],
            dadosMetas: []
        }
    },
    mounted(){
        this.buscaMetas()
    },
    methods: {  
        resetDialog(){
            this.percentMes = ''
            this.nDias = ''
            this.segmento = ''
            this.valorMetaMes = ''
            this.mes = ''
            this.ano = ''
            this.opEdit = false
        },
        buscaMetas(){
            Service.getMetasGerais().then(res=>{
                this.dadosMetas = res.data.dados
            })
        },        
        editaMetaGeral(event){
            this.idEdita = event.Id
            this.percentMes = event.PerMCMes
            this.nDias = event.NumDias
            this.segmento = event.Segmento
            this.valorMetaMes = new Number(event.VlrMetaMes).toFixed(2)
            this.mes = event.Mes
            this.ano = event.Ano
            this.dialogMetasGerais = true
            this.opEdit = true
        },
        deletaMetaGeral(event){
            if(confirm("Deseja realmente excluir?")){
                Service.deletaMetaGeral(event.Id).then(()=>{
                   this.buscaMetas()
                })        
            }    
        },
        cadastraMeta(){
            let objAtt = {
                Ano: this.ano,
                Mes: this.mes,
                Segmento: this.segmento,
                VlrMetaMes: this.valorMetaMes,
                NumDias: this.nDias,
                PerMCMes: this.percentMes
            }
            if(this.opEdit == true){
                Service.atualizaMetaGeral(this.idEdita, objAtt).then(()=>{
                    this.resetDialog()
                    this.buscaMetas()
                })
            }else{
                Service.insereMetaGeral(objAtt).then(()=>{
                    this.resetDialog()
                    this.buscaMetas()
                })
            }
        },
        
    }          
} 
</script>

<style>
    .items-check{
        display: flex;
        align-items: center;
    }
    .lista{
        height: 100%;
        overflow:scroll;
    } 
     .lista::-webkit-scrollbar {
        width: 0.4em;
        height:0px;
    }
    .lista::-webkit-scrollbar-track {
        box-shadow: inset 0 0 6px rgba(0,0,0,0.3);
        -webkit-box-shadow: inset 0 0 6px rgba(0,0,0,0.3);
    }
    .lista::-webkit-scrollbar-thumb {
        background-color: grey;
        outline: 1px solid grey;
    }
</style>