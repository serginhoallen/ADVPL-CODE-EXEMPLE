
<template>
<v-container>
    <v-card :loading="loadingGeral" shaped>
       <v-container fluid>
            <v-row justify="center">
                <v-col cols="1">
                    <div class="t-label">Cód Prod</div>
                    <div class="t-text" v-text="geral.B1_COD"></div> 
                </v-col>
                <v-col cols="5">
                    <div class="t-label">Descrição</div>
                    <div class="t-text" v-text="geral.B1_DESC"></div> 
                </v-col>
                <v-col cols="1  ">
                    <div class="t-label">Saldo SB2</div>
                    <div class="t-text" id="sb2" v-text="geral.SALDO_SB2 ? new Number(geral.SALDO_SB2).toLocaleString() : ''"></div> 
                </v-col>
                <v-col cols="1">
                    <div class="t-label">Saldo SB8</div>
                    <div class="t-text" id="sb8" v-text="geral.SALDO_SB8 ? new Number(geral.SALDO_SB8).toLocaleString() : ''"></div> 
                </v-col>
                <v-col cols="1">
                    <div class="t-label">Saldo SBF</div>
                    <div class="t-text" v-text="geral.SALDO_SBF ? new Number(geral.SALDO_SBF).toLocaleString() : ''"></div> 
                </v-col>
                <v-col cols="1">
                    <div class="t-label">Saldo Spark</div>
                    <div class="t-text" v-text="geral.SALDO_SPARK ? new Number(geral.SALDO_SPARK).toLocaleString() : ''"></div> 
                </v-col>                
                <v-col cols="1">
                    <v-btn color="secondary" :to="{name:'Ajuste de Estoque'}">
                        <v-icon left>mdi-backspace</v-icon>
                        Voltar
                    </v-btn>
                </v-col>
            </v-row>      
       </v-container>
    </v-card>
    <v-card class="mt-6" shaped :loading="loadingLotes">    
        <v-container>    
            <v-row justify="center">
                <v-col class="tabela">
                    <v-simple-table>
                        <template v-slot:default>
                            <thead>
                                <tr>
                                    <th :style="sth">Lote Protheus</th>                                   
                                    <th :style="sth">Saldo Protheus</th>
                                    <th :style="sth">Saldo Spark</th>
                                    <th v-if="liberaSalvar" :style="sth"><b>Novo Saldo Protheus</b></th>
                                    <th :style="sth">Ajuste de Saldo</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="(lote, i) in lotes" :key="i">
                                    <td :style="stb">{{lote.LOTE_PROTHEUS}}</td>                                   
                                    <td :style="stb">{{new Number(lote.SALDO_PROTHEUS).toLocaleString()}}</td>
                                    <td :style="stb">{{new Number(lote.SALDO_SPARK).toLocaleString()}}</td>
                                    <td v-if="liberaSalvar" :style="stb"><b>{{lote.result ? new Number(lote.result).toLocaleString() : ''}}</b></td>
                                    <td :style="stb">
                                        <v-text-field                                                                                      
                                            :hint="'Diferença: ' + faltante"
                                            :disabled="liberaSalvar == true" 
                                            style="max-width:90px"                                             
                                            v-model="lote.ajuste"
                                        ></v-text-field>
                                    </td>
                                </tr>
                            </tbody>
                        </template>
                    </v-simple-table>    
                </v-col>                           
            </v-row>                
            <v-row class="mt-6" justify="center" align="baseline">
                <v-col cols="2">
                    <v-select label="Tipo Movimentação" :disabled="liberaSalvar == true" v-model="operacao" :items="[{value:'E', text:'Entrada'}, {value:'S', text:'Saída'}]">
                    </v-select>
                </v-col>
                <v-col cols="2">
                    <v-btn @click="direciona" color="secondary">
                        <v-icon left>mdi-matrix</v-icon>
                        {{liberaSalvar ? 'Resetar Dados' : 'Simular Dados'}}
                    </v-btn>
                </v-col>    
                <v-col cols="2" v-if="liberaSalvar">
                    <v-btn @click="salvar" color="success">
                        <v-icon left>mdi-floppy</v-icon>
                            Salvar Alterações
                    </v-btn>
                </v-col>                
            </v-row>        
       </v-container>
   </v-card>
</v-container>
</template>

<script>
import ProdutoService from "@/services/ProdutoService";
import LogisticaService from "@/services/LogisticaService";
import notify from "devextreme/ui/notify"

export default {
    name: "AjusteEstoqueAnalitico",
    data() {
        return {    
            sth:"font-size:15px;color:black;font-weight:normal;text-align:-webkit-center",
            stb:"font-size:15px;color:black;font-weight:normal;text-align:-webkit-center",
            codprod: "",
            operacao: "E",               
            geral: {},
            lotes: [],            
            loadingGeral: true,
            loadingLotes: true,
            liberaSalvar: false,
        };
    },
    computed:{
        faltante(){
            let res = 0
            this.lotes.map((e)=>{
                if(e.ajuste != '' && e.ajuste != undefined){
                    res += parseInt(e.ajuste)                    
                }
            })
            if(this.geral.SALDO_SB2 > this.geral.SALDO_SB8){
                return this.geral.SALDO_SB2 - this.geral.SALDO_SB8 - res
            }else{
                return this.geral.SALDO_SB8 - this.geral.SALDO_SB2 - res
            }
        }        
    },
    methods: {       
        direciona(){
            if(!this.liberaSalvar){
                this.simular()
            }else{
                this.resetar()
            }
        },
        carrega(){
            this.loadingGeral = true
            this.loadingLotes = true
            LogisticaService.getEstoques("","",'[["B1_COD","contains","' + this.codprod + '"]]', "", true).then(res=>{
                if(res.data.dados.length == 0){
                    notify({message:'Informações de saldo do produto não encontradas!', position:{at:"center", my:"center"}, closeOnClick: true}, "error", 5000)
                    this.$router.push({name: 'Ajuste de Estoque'})
                }
                this.geral = res.data.dados[0]
                this.loadingGeral = false
            })
            LogisticaService.getEstoques("","",'[["B1_COD","contains","' + this.codprod + '"]]', "", false).then(res=>{
                this.lotes = res.data.dados
                this.loadingLotes = false
            })            
        },
        simular(){
            let res = 0
            this.liberaSalvar = true
            this.lotes.map((e, i)=>{
                if(e.ajuste != '' && e.ajuste != undefined && e.ajuste != null){
                    res += parseInt(e.ajuste)
                    if(this.operacao == 'E') {
                        this.lotes[i].result = parseInt(this.lotes[i].SALDO_PROTHEUS) + parseInt(e.ajuste)
                    }else{
                        this.lotes[i].result = parseInt(this.lotes[i].SALDO_PROTHEUS) - parseInt(e.ajuste)
                    }
                }
            })
            if(this.operacao == 'E'){
               this.geral.SALDO_SB8 = parseInt(this.geral.SALDO_SB8) + parseInt(res)
            }else{
                this.geral.SALDO_SB8 = parseInt(this.geral.SALDO_SB8) - parseInt(res)
            }
            if(this.geral.SALDO_SB8 == this.geral.SALDO_SB2){
                document.getElementById('sb2').style.color="green"
                document.getElementById('sb8').style.color="green"
            }else{
                document.getElementById('sb2').style.color="red"
                document.getElementById('sb8').style.color="red"
            }
            document.getElementById('sb2').animate([{transform: 'scale(1)'},{transform: 'scale(1.3)'}, {transform: 'scale(1)'}], {duration:600, iterations: 1, easing: 'ease-in-out'})
            document.getElementById('sb8').animate([{transform: 'scale(1)'},{transform: 'scale(1.3)'}, {transform: 'scale(1)'}], {duration:600, iterations: 1, easing: 'ease-in-out'})           
        },
        resetar(){
            this.carrega()
            document.getElementById('sb2').style.color="black"
            document.getElementById('sb8').style.color="black"
            this.liberaSalvar = false
        },
        salvar(){
            let mov = []
            this.lotes.map(e=>{
                if(e.ajuste != '' && e.ajuste != undefined){
                    mov.push({
                        quantidade: e.ajuste,
                        armazem: "01",
                        lote: e.LOTE_PROTHEUS
                    })
                }
            })
            LogisticaService.ajustarLote({   
                codigo: this.codprod,
                operacao: this.operacao,
                movimentos: mov            
            }).then(()=>{
                notify({message:'Alterações salvas com sucesso!', position:{at:"center", my:"center"}, closeOnClick: true}, "success", 5000)
                this.resetar()
            }).catch(e=>{
                notify({message:'Falha ao alterar: ' + e, position:{at:"center", my:"center"}, closeOnClick: true}, "error", 5000)
            })
        }
    },
    created(){
        this.codprod = this.$route.params.id
        this.carrega()
    },


};
</script>
