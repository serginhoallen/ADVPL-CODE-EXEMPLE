
<template>
    <v-container fluid >
        <v-card class="h-100">
            <v-row>
                <v-col cols="4">
                    <span class="headline">Usuários</span>
                    <v-list 
                        flat 
                        class="lista"
                        height="400">           
                        <v-progress-linear indeterminate color="primary" :active="ccontabil.contas.loading"></v-progress-linear>                                                                 
                        <v-text-field 
                            v-model="ccontabil.usuarios.search"
                            prepend-icon="mdi-magnify"
                            label="Buscar"                
                            single-line                    
                            hide-details 
                            class="mx-2"
                            clearable>
                        </v-text-field>
                        <v-list-item
                            v-for="usuario in usuariosFiltrados"
                            :key="usuario.idusuario"
                            @click="trocaUser(usuario)">
                            <v-list-item-avatar><v-img v-if="usuario.foto" :src="usuario.foto"></v-img></v-list-item-avatar>
                            <v-list-item-title><b>{{ usuario.nome }}</b> </v-list-item-title>
                            <v-list-item-subtitle>{{usuario.username}} </v-list-item-subtitle>
                        </v-list-item>
                    </v-list>           
                </v-col>
                <v-col cols="8">                            
                    <span class="headline" v-text="ccontabil.usuarios.selected == '' && ccontabil.contas.loading == false ? 'Selecione um usuário...' : ccontabil.contas.loading == true ? 'Carregando...' : 'Contas Contábeis autorizadas para '"></span>                                                                          
                    <span class="headline">{{ccontabil.usuarios.selectedName}}</span>      
                    <v-list                                                                
                        v-if="ccontabil.usuarios.selected != ''"                                                                                               
                        flat 
                        class="lista"
                        height="400">    
                                                                                            
                        <v-text-field 
                            v-model="ccontabil.contas.search"
                            prepend-icon="mdi-magnify"
                            label="Buscar"                
                            single-line                    
                            hide-details 
                            class="mx-2"
                            clearable
                        >
                        </v-text-field>
                        <v-list-item
                            v-for="conta in contasFiltradas"
                            :key="conta.CT1_CONTA"
                        >                    
                            <v-list-item-action>
                                <v-checkbox 
                                    color="secondary"
                                    v-model="conta.checked"
                                    @change="updatePerm($event, conta)"></v-checkbox>
                            </v-list-item-action>                    
                            <v-list-item-title><b>{{ conta.CT1_CONTA + " - " + conta.CT1_DESC01 }}</b> </v-list-item-title>                                        
                        </v-list-item>
                    </v-list>    
                </v-col>
            </v-row>
        </v-card>
     </v-container>
</template>

<script>
import FinanceiroService from '@/services/FinanceiroService.js'
import HelpersService from '@/services/HelpersService.js'
import PermissoesService from '@/services/PermissoesService.js'

export default {
    name: "ImpressaoNFEntrada",
    data() {
        return {            
            ccontabil:{
                usuarios: {
                    search:"",
                    dados:[],
                    selected:"",
                    selectedName: "",
                    selectedContas: []
                },
                contas:{
                    search:"",
                    dados:[],
                    selected:[],
                    loading: false,
                },                   
            },
        };
    },
    mounted(){        
        this.buscaUsuarios()
        this.buscaContasContabeis()
    },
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
    methods: {
        updatePerm(event, conta){
            if (this.ccontabil.usuarios.selectedContas.indexOf(conta.CT1_CONTA) != -1) {
                FinanceiroService.deleteResponsavelConta(this.ccontabil.usuarios.selected, conta.CT1_CONTA).then(resp => {
                    if (!resp.data.erro) {
                        conta.checked = false
                        this.ccontabil.usuarios.selectedContas.splice( this.ccontabil.usuarios.selectedContas.indexOf(conta.CT1_CONTA), 1)
                    }
                })
            } else {
                FinanceiroService.addResponsavelConta(this.ccontabil.usuarios.selected, conta.CT1_CONTA).then(resp => {
                    if (!resp.data.erro) {
                        conta.checked = true
                        this.ccontabil.usuarios.selectedContas.push(conta.CT1_CONTA)
                    }
                })
            }
        },
        buscaUsuarios(){
            PermissoesService.getUsuarios().then(res=>{
                this.ccontabil.usuarios.dados = res.data.dados
            })
        },
        buscaContasContabeis(){
            this.ccontabil.contas.loading = true
            HelpersService.comboContas(true).then(res=>{
                this.ccontabil.contas.dados = res.data.dados
                this.ccontabil.contas.loading = false
            })
        },       
        trocaUser(usuario){
            this.ccontabil.usuarios.selected = ""
            this.ccontabil.usuarios.selectedName = ""
            this.ccontabil.usuarios.selectedContas = []
            this.ccontabil.contas.loading = true
            FinanceiroService.getResponsavelContas(usuario.idusuario).then(res=>{                
                for(let x in res.data.dados){
                    this.ccontabil.usuarios.selectedContas.push(res.data.dados[x].idccontabil)
                }                
                this.ccontabil.usuarios.selected = usuario.idusuario
                this.ccontabil.usuarios.selectedName = usuario.nome

                this.ccontabil.contas.dados.map(item => {
                    if (this.ccontabil.usuarios.selectedContas.includes(item.CT1_CONTA)) {
                        item.checked = true
                    } else {
                        item.checked = false
                    }
                })
                this.ccontabil.contas.loading = false
                this.$forceUpdate()               
            })                                                    
        }
    }
};
</script>