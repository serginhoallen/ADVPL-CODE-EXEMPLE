
<template>
    <v-container id="container">
        <v-card shaped :loading="tabela.loading">
            <v-container fluid>
                <v-row justify="center" align="baseline">                    
                    <v-col cols="5">   
                        <v-text-field label="Código/Nome de Produto" append-icon="mdi-magnify" v-model="search" @keyup.enter="pesquisaProduto"></v-text-field>
                    </v-col>
                    <v-col cols="1">
                        <v-btn @click="pesquisaProduto" color="secondary">Pesquisar</v-btn>
                    </v-col>
                </v-row>          
            </v-container>
        </v-card> 
        <v-card class="mt-6" shaped v-if="tabela.dados.length > 0">
            <v-container fluid>
                <v-row justify="center">
                    <v-col class="listaProdutos">   
                        <v-data-table
                            :loading="tabela.loading"
                            :headers="tabela.headers"
                            :items="tabela.dados"                            
                            @click:row="abrirProd"
                        >                            
                        </v-data-table>
                    </v-col>
                </v-row>          
            </v-container>
        </v-card>
    </v-container>    
</template>

<script>
import ProdutoService from "@/services/ProdutoService";
import notify from "devextreme/ui/notify"

export default {
    name: "AjusteEstoque",
    data() {
        return { 
            search:"",
            tabela:{
                dados: [],
                loading: false,
                headers: [
                    {
                        text:"Filial",
                        value:"B1_FILIAL"
                    },
                    {
                        text:"Código",
                        value:"B1_COD"
                    },
                    {
                        text:"Descrição",
                        value:"B1_DESC"
                    },
                    {
                        text:"Fabricante",
                        value:"B1_MFABR"
                    },
                ]
            }
        };
    },
    methods: {
        pesquisaProduto(){
            if(this.search.length < 4) {
                return notify({message:"Informe pelo menos 4 caracteres para pesquisar!", position:{at:"top", my:"top", of:"#container"}, closeOnClick:true}, "error", 5000)
            }
            this.tabela.loading = true
            let filtro = '[["B1_COD","contains","' + this.search + '"],"or",["B1_DESC","contains","' + this.search + '"]]'
            ProdutoService.getDados("", "", filtro, "").then(res=>{
                if(res.data.dados.length == 1){
                    this.$router.push({name:'Ajuste Estoque', params:{id:res.data.dados[0].B1_COD}})
                }
                this.tabela.dados = res.data.dados
                this.tabela.loading = false
            })
        },
        abrirProd(e){
            this.$router.push({name:'Ajuste Estoque', params:{id:e.B1_COD}})
        }
    }
};
</script>

<style scoped>  
    .listaProdutos .v-data-table >>> tr:hover{
        cursor: pointer
    }        
</style>