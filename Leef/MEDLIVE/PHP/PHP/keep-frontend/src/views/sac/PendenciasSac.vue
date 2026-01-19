<template>
    <v-container fluid>
        <v-card>
            <v-row>
                <v-col>                                
                    <v-data-table
                        :items="pendencias.dados"
                        :headers="pendencias.headers"
                        :loading="pendencias.loading"
                    >                  
                        <template v-slot:[`item.action`]="{item}">
                            <v-btn icon>
                                <v-icon>mdi-account-convert</v-icon>    
                            </v-btn>    
                        </template>      
                    </v-data-table>
                </v-col>    
            </v-row>     
        </v-card>    
    </v-container>
</template>

<script>
import Service from "@/services/SacService";
import notify from "devextreme/ui/notify"

export default {
   name: 'PendenciasSac',
   components: {       
   },
   data() {
        return {  
            pendencias: {
                dados: [],
                headers: [
                    {
                        value:"usuario.nome",
                        text:"Responsável",
                        sortable:true,                        
                    },
                    {
                        value:"descricao",
                        text:"Descrição",
                        sortable:true,                        
                    },    
                    {
                        value:"dadosOrigem.usuario.nome",
                        text:"Usuário Criador",
                        sortable:true,                        
                    }, 
                    {
                        value:"dadosOrigem.tipo",
                        text:"Tipo",
                        sortable:true,                        
                    },
                    {
                        value:"data_ini",
                        text:"Data Início",
                        sortable:true,                        
                    },                    
                    {
                        value:"action",
                        text:"Ações",
                        sortable:false,                        
                        align:"center"
                    }
                ],
                loading: false,
            },        
        }
    },        
    methods: {   
        buscarPendencias(){
            Service.getPendencias().then(res=>{
                if(!res.data.erro){
                    this.pendencias.dados = res.data.dados
                }else{
                    notify({message:"Erro ao carregar pendências.", position:{my:"center", at:"center"}, closeOnClick: true}, "error", 5000)
                }
            })
        }
    },
    mounted(){   
        this.buscarPendencias()          
    },
}
</script>

<style scoped>
</style>
