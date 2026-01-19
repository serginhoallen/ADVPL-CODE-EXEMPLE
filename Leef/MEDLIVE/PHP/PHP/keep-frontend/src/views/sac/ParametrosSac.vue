<template>
    <v-card>
        <v-container>
            <v-row>
                <v-col>
                    <v-toolbar flat>
                        <v-btn color="secondary" @click="openPopup()">
                            <v-icon left>mdi-plus</v-icon>
                                Adicionar Novo
                        </v-btn>
                    </v-toolbar>
                    <v-data-table
                        :items="parametros.dados"
                        :headers="parametros.headers"
                        :loading="parametros.loading"
                    >
                        <template v-slot:[`item.tipo`]="{item}">
                            {{exibeTipo(item.tipo)}}
                        </template>
                        <template v-slot:[`item.action`]="{item}">
                            <v-btn @click="openPopup(item)" icon>
                                <v-icon color="blue">mdi-pencil</v-icon>
                            </v-btn>
                            <v-btn @click="deletar(item)" icon>
                                <v-icon color="red">mdi-delete</v-icon>
                            </v-btn>
                        </template>
                    </v-data-table>
                </v-col>    
            </v-row>     
            <v-dialog v-model="popup.ativo" persistent max-width="600px" id="popup">
                <v-card>
                <v-card-title style="background-color:#224c62">
                     <span class="headline white--text">Edição de Parâmetros</span>
                     <v-spacer></v-spacer>
                     <v-btn icon @click="limpaPopup">
                        <v-icon color="white">mdi-close</v-icon>
                    </v-btn>
                </v-card-title>
                <v-card-text>                    
                    <v-container fluid>   
                        <v-row>
                            <v-select
                                label="Tipo"
                                :items="[
                                    {text:'Origem', value:'O'},
                                    {text:'Motivo', value:'M'},
                                    {text:'Descrição Ocorrido', value:'D'},
                                    {text:'Solução', value:'S'},
                                    {text:'Tipo de Aprovação', value:'A'},
                                    {text:'Tipo de Encaminhamento', value:'E'},
                                ]"                                     
                                v-model="popup.tipo"
                            ></v-select>
                        </v-row>
                        <v-row>
                            <v-textarea v-model="popup.descricao" label="Descrição">
                            </v-textarea>
                        </v-row>
                    </v-container>                    
                </v-card-text>                                
                <v-card-actions>
                    <v-spacer></v-spacer>    
                    <v-btn color="secondary" class="my-2" @click="limpaPopup"><v-icon left>mdi-close</v-icon>Cancelar</v-btn>
                    <v-btn color="secondary" class="my-2" @click="salvar"><v-icon left>mdi-floppy</v-icon>Salvar</v-btn>
                </v-card-actions>          
            </v-card>    
            </v-dialog>  
        </v-container>
    </v-card>    
</template>

<script>
import Service from "@/services/SacService";
import notify from "devextreme/ui/notify"

export default {
   name: 'ParametrosSac',
   components: {       
   },
   data() {
        return {  
            parametros: {
                dados: [],
                headers: [
                    {
                        value:"tipo",
                        text:"Tipo",
                        sortable:true,                        
                    },
                    {
                        value:"descricao",
                        text:"Descrição",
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
            popup: {
                ativo: false,
                tipo: "Origem",
                descricao:"", 
                idparametro:"",
                operacao:""               
            }          
        }
    },        
    methods: {   
        async salvar(){
            if(this.popup.descricao == ""){
                return notify({message:"Descrição não pode ser vazio!", position:{my:"top", at:"center", of:"#container"}, closeOnClick:true}, "error", 5000)                    
            }
            if(this.popup.operacao == "edicao"){
                await Service.editParametro(this.popup.idparametro, {
                    tipo: this.popup.tipo,
                    descricao: this.popup.descricao
                }).then(res=>{
                    notify({message:"Editado com sucesso", position:{my:"top", at:"top", of:"#container"}, closeOnClick:true}, "success", 5000)                    
                })
            }else{
                await Service.newParametro({
                    tipo: this.popup.tipo,
                    descricao: this.popup.descricao
                }).then(res=>{
                    notify({message:"Criado com sucesso", position:{my:"top", at:"top", of:"#container"}, closeOnClick:true}, "success", 5000)                    
                })
            }
            this.buscarParametros()
            this.limpaPopup()
        },
        exibeTipo(m){
            let res = ""
            switch(m){
                case 'O':
                    res = 'Origem'
                break;
                case 'M':
                    res = 'Motivo'
                break;
                case 'D':
                    res = 'Descrição Ocorrido'
                break;
                case 'S':
                    res = 'Solução'
                break;
                case 'A':
                    res = 'Tipo de Aprovação'
                break;
                case 'E':
                    res = 'Tipo de Encaminhamento'
                break;
            }
            return res
        },
        buscarParametros(){
            this.parametros.loading = true
            Service.getParametros().then(res=>{
                this.parametros.dados = res.data.dados
                this.parametros.loading = false
            })            
        },
        deletar(item){
            if(confirm('Deseja realmente deletar este parâmetro?')){
                Service.deleteParametro(item.idparametro).then(()=>{
                    this.buscarParametros()
                })
            }
        },
        openPopup(dados){
            if(dados){
                this.popup.operacao = "edicao"
                this.popup.descricao = dados.descricao
                this.popup.tipo = dados.tipo
                this.popup.idparametro = dados.idparametro
            }            
            this.popup.ativo = true
        },
        limpaPopup(){
            this.popup.tipo = "Origem"
            this.popup.descricao = ""
            this.popup.idparametro = ""
            this.popup.operacao = ""
            this.popup.ativo = false
        }
    },
    mounted(){   
        this.buscarParametros()          
    },
}
</script>

<style scoped>
</style>
