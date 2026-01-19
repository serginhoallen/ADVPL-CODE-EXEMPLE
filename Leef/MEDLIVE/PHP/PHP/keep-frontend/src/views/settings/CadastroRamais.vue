
<template>   
    <v-card>
        <v-container>
            <v-row>
                <v-col>
                    <v-toolbar flat >                    
                        <v-checkbox class="ml-6 mt-5" label="Agrupar por Setor" v-model="tabela.agrupado" true-value="setor" :false-value="null"></v-checkbox>
                        <v-spacer></v-spacer>
                        <v-text-field
                            v-model="tabela.search"
                            prepend-icon="mdi-magnify"
                            label="Buscar"
                            single-line
                            hide-details
                            style="max-width:200px"
                            dense
                            class="mr-6 search"
                        />
                        <v-btn @click="openPopup" color="secondary">
                            <v-icon left>mdi-plus</v-icon>
                            Adicionar Novo
                        </v-btn>                        
                    </v-toolbar>
                    <v-data-table
                        :group-by="tabela.agrupado"
                        :headers="tabela.headers"
                        :items="tabela.dados"    
                        :search="tabela.search"
                        dense
                    >
                        <template v-slot:[`item.action`]="{item}">
                            <v-btn icon @click="openPopup(item)"><v-icon color="blue">mdi-pencil</v-icon></v-btn>
                            <v-btn icon @click="deletar(item)"><v-icon color="red">mdi-delete</v-icon></v-btn>
                        </template>
                    </v-data-table>
                </v-col>
            </v-row>
            <v-dialog v-model="popup.ativo" max-width="600px">
                <v-card>
                    <v-card-title style="background-color:#224c62">
                        <span class="headline white--text">Editar Ramal</span>
                        <v-spacer></v-spacer>
                        <v-btn icon @click="limpaPopup">
                            <v-icon color="white">mdi-close</v-icon>
                        </v-btn>
                    </v-card-title>
                    <v-card-text>                    
                        <v-container fluid>   
                            <v-row>
                                <v-col cols="12">
                                    <v-text-field label="Nome" v-model="popup.nome"></v-text-field>
                                </v-col>
                            </v-row>
                            <v-row>
                                <v-col cols="8">
                                    <v-text-field label="Setor" v-model="popup.setor"></v-text-field>
                                </v-col>
                                <v-col cols="4">
                                    <v-text-field label="Ramal" v-model="popup.ramal"></v-text-field>
                                </v-col>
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
import Service from '@/services/CallService'
import notify from 'devextreme/ui/notify'

export default {
    name: 'CadastroRamais',
    components: {             
    },
    data() {
        return {    
            tabela: {
                search: "",
                dados: [],
                headers: [                
                    {
                        text:"Setor",
                        align:"center",
                        sortable:true,
                        value:"setor"
                    },
                    {
                        text:"Nome",
                        align:"center",
                        sortable:true,
                        value:"nome"
                    },
                    {
                        text:"Ramal",
                        align:"left",
                        sortable:true,
                        value:"ramal"
                    },                    
                    {
                        text:"Ações",
                        sortable:false,
                        value:"action",
                        width:"20%"
                    }
                ]
            },
            popup: {
                ativo: false,
                nome: "",
                ramal: "",
                setor:"",
                operacao:"",
                idramal: ""
            }
        }
    },
    mounted() {
        this.buscaRamais()
    },
    methods:{    
        openPopup(dados){
            if(dados.idramal){
                this.popup.operacao = 'edicao'
                this.popup.nome = dados.nome
                this.popup.ramal = dados.ramal
                this.popup.setor = dados.setor
                this.popup.idramal = dados.idramal
            }
            this.popup.ativo = true
        },
        limpaPopup(){
            this.popup.operacao = ""
            this.popup.nome = ""
            this.popup.setor = ""
            this.popup.ramal = ""
            this.popup.ativo = false
        },
        buscaRamais(){
            Service.getRamais().then(res=>{
                this.tabela.dados = res.data.dados
            })
        },
        salvar(){
            if(this.popup.operacao == 'edicao'){
                Service.editRamal(this.popup.idramal, {
                    nome: this.popup.nome,
                    ramal: this.popup.ramal,
                    setor: this.popup.setor
                }).then(res=>{
                    this.buscaRamais()
                    notify({message:'Editado com sucesso!', position:{at:"center", my:"center", of:"#container"}}, "success", 5000)
                    this.limpaPopup()
                })
            }else{
                Service.newRamal({
                    nome: this.popup.nome,
                    ramal: this.popup.ramal,
                    setor: this.popup.setor
                }).then(()=>{
                    this.buscaRamais()
                    notify({message:'Criado com sucesso!', position:{at:"center", my:"center", of:"#container"}}, "success", 5000)
                    this.limpaPopup()
                })
            }
        },
        deletar(item){
            if(confirm('Deseja realmente deletar este ramal?')){
                Service.deleteRamal(item.idramal).then(res=>{
                    this.buscaRamais()
                    notify({message:'Deletado com sucesso!', position:{at:"center", my:"center", of:"#container"}}, "success", 5000)                    
                })
            }
        }
    }
}
</script>

<style scoped>

</style>