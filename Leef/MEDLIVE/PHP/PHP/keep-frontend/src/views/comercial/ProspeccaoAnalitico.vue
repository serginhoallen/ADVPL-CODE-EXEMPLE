
<template>
    <v-container fluid>    
        <v-row>
            <v-col class="borda-texto">                
                <h1>{{ dados.US_NREDUZ }}</h1> 
                <h1>CNPJ:{{ dados.US_CGC }}</h1>
                <h2>{{ dados.US_MUN }} / {{ dados.US_EST }}</h2>
                <hr style="width:100%; margin-top:10px; margin-bottom:5px">
                <div style="display:flex">
                    <h2>{{ dados.US_EMAIL }} / {{ dados.US_TEL }}</h2> 
                    <v-btn class="ml-4" icon @click="call(dados.US_TEL)">
                        <v-icon color="white" :size="30">mdi-phone</v-icon>
                    </v-btn> 
                </div>
                <h1>{{ status }}</h1>                                             
            </v-col>
        </v-row>  
        <v-row>
            <v-col cols="6">                
                <v-toolbar elevation="0">                   
                    <h3>Leitos</h3>
                    <v-spacer></v-spacer>
                    <v-text-field
                        v-model="leitos.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"
                        single-line
                        hide-details
                        dense
                        class="float-right"
                    />
                </v-toolbar>
                <v-data-table
                    dense
                    height="200px"
                    :items="leitos.dados"
                    :headers="leitos.headers"
                    :search="leitos.search"
                >
                </v-data-table>
            </v-col>  
            <v-col cols="6">
                <v-toolbar elevation="0">                   
                    <h3>Produtos Potenciais</h3>
                    <v-select dense clearable hide-details solo single-line                     
                        style="max-width:300px; margin-left:20px; margin-top:5px"
                        label="Filtro Classe"
                        :items="produtos.classes"
                        v-model="produtos.classe"
                        item-text="X5_DESCRI"
                        item-value="X5_CHAVE"
                        @change="filtrarProdutos"                                                                                                            
                    ></v-select>
                    <v-spacer></v-spacer>
                    <v-text-field
                        v-model="produtos.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"
                        single-line
                        hide-details
                        dense
                        class="float-right"
                    />
                </v-toolbar>
                <v-data-table 
                    dense
                    height="200px"
                    :items="produtos.dadosFiltrados"
                    :headers="produtos.headers"
                    :search="produtos.search"
                >
                </v-data-table>
            </v-col>   
        </v-row>  
        <v-row>
            <v-col>
                <v-toolbar elevation="0" dense>                   
                    <h2>Interações</h2>
                    <v-btn color="secondary" @click="interacoes.popup.ativo = true" class="ma-2">
                        <v-icon>mdi-plus</v-icon>
                    </v-btn>
                    <v-spacer></v-spacer>
                    <v-text-field
                        v-model="interacoes.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"
                        single-line
                        hide-details
                        dense
                        class="float-right"
                    />
                </v-toolbar>
                <v-data-table                    
                    :items="interacoes.dados"
                    :headers="interacoes.headers"
                    :search="interacoes.search"
                >
                    <template v-slot:item.action="{item}">
                        <v-btn icon @click="editar(item)"><v-icon color="blue">mdi-pencil</v-icon></v-btn>
                    </template>  
                </v-data-table>
                <v-dialog v-model="interacoes.popup.ativo" max-width="1300">
                    <form-interacao-prospect 
                        v-if="interacoes.popup.ativo"
                        @salvo="interacoes.popup.ativo = false; interacoes.dados.push($event);" 
                        @cancelado="interacoes.popup.ativo = false" 
                        :recno-prospect="dados.R_E_C_N_O_"
                        :recno-datasus="dados.US_IDKEEP"
                        :recno="interacoes.popup.idedicao"/>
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

<script>
import Service from "@/services/ProspeccaoService";
import CallService from '@/services/CallService'
import FormInteracaoProspect from '@/components/Forms/FormInteracaoProspect'

export default {
    name: "ProspeccaoAnalitico",
    components: {
        FormInteracaoProspect
    },
    data() {
        return {
            snackbar: false,
            callingNumber: '',
            id: '',
            idkeep: '',
            status: '',
            dados: {},
            leitos:{
                search:'',
                dados: [],
                headers: [
                    {
                        text: "Especialidade",
                        align: "left",
                        sortable: true,
                        value: "descricao"
                    },
                    {
                        text: "Total",
                        align: "center",
                        sortable: true,
                        value: "leitos_total"
                    },
                    {
                        text: "Part.",
                        align: "center",
                        sortable: true,
                        value: "leitos_par"
                    },
                    {
                        text: "Sus",
                        align: "center",
                        sortable: true,
                        value: "leitos_sus"
                    }
                ],
            },
            produtos:{
                search:'',
                dados: [],
                dadosFiltrados: [],
                classes: [],
                classe: '',
                headers: [
                    {
                        text: "Produto",
                        align: "left",
                        sortable: true,
                        value: "produto",
                        width:""
                    },
                    {
                        text: "Total",
                        align: "center",
                        sortable: true,
                        value: "qtd_total",
                        width:""
                    },
                    {
                        text: "Qtd. Part.",
                        align: "center",
                        sortable: true,
                        value: "qtd_par",
                        width:""
                    },                   
                    {
                        text: "Qtd. Sus",
                        align: "center",
                        sortable: true,
                        value: "qtd_sus",
                        width:""
                    }
                ],
            },
            interacoes:{
                popup: {
                    edit: false,
                    idedicao: '',
                    ativo: false
                },
                search:'',
                dados: [],
                headers: [
                    {
                        text: "Descrição",
                        align: "left",
                        sortable: true,
                        value: "interacao",
                        width:"80%"
                    },
                    {
                        text: "Status",
                        align: "center",
                        sortable: true,
                        value: "etapa_funil",
                        width:"15%"
                    },                   
                    {
                        text: "Ações",
                        align: "center",
                        sortable: true,
                        value: "action",
                        width:"5%"
                    }
                ]
            }
        }
    },      
    created() {
        this.id = this.$route.params.id;
        Service.getDadosEstabelecimento(this.id).then(res=>{
            this.dados = res.data.dados 
            this.idkeep = this.dados.US_IDKEEP                 
            this.getLeitos()
            this.getProdutos()
            this.getInteracoes()
            this.getClasses()
            switch (res.data.dados.US_STATUS) {
                case '1': this.status = 'Qualificado'; break;
                case '2': this.status = 'Interesse'; break;
                case '5': this.status ='Cancelado/Sem Interesse'; break;
                case '6': this.status ='Fechamento'; break;
                default: this.status = 'Sem Contato'; break;
            }
        })
    },     
    methods:{
        call(number){
            CallService.call(number).then(res=>{
                this.callingNumber = res.data.dados.destino
                this.snackbar = true
            })
        },
        filtrarProdutos(){
            if (this.produtos.classe == '' || this.produtos.classe == undefined) {
                this.produtos.dadosFiltrados = this.produtos.dados
            } else {
                this.produtos.dadosFiltrados = this.produtos.dados.filter((item) => {
                    return this.produtos.classe.indexOf(item.grupo) > -1
                })
            }   
        },
        resetDialog(){
            this.interacoes.popup.edit = false
            this.interacoes.popup.ativo = false
            this.interacoes.popup.descricao = ''
            this.interacoes.popup.stat = ''
            this.interacoes.popup.tipo = '',
            this.interacoes.popup.forma_interacao = '',
            this.interacoes.popup.origem = ''
        },
        editar(item){            
            this.interacoes.popup.idedicao = item.idinteracao
            this.interacoes.popup.ativo = true
        },
        salvar(){
            if(this.interacoes.popup.edit == true){
                Service.setInteracao(this.interacoes.popup.idedicao, {
                    idestabelecimento: this.dados.idestabelecimento, 
                    interacao: this.interacoes.popup.descricao,
                    etapa_funil: this.interacoes.popup.stat,
                    tipo: this.interacoes.popup.tipo,
                    forma_interacao: this.interacoes.popup.forma_interacao,
                    origem: this.interacoes.popup.origem
                }).then(()=>{
                    this.resetDialog()
                    this.getInteracoes()
                })
            }
            if(this.interacoes.popup.edit == false){
                Service.newInteracao({
                    idestabelecimento: this.dados.idestabelecimento, 
                    interacao: this.interacoes.popup.descricao,
                    etapa_funil: this.interacoes.popup.stat,
                }).then(()=>{
                    this.resetDialog()
                    this.getInteracoes()
                })
            }
        },
        getLeitos(){
            Service.getLeitos(this.id).then(res=>{
                this.leitos.dados = res.data.dados
            })
        },
        getProdutos(){
            if (this.idkeep) {
                Service.getProdutos(this.idkeep, this.produtos.classe).then(res=>{                   
                    this.produtos.dadosFiltrados = res.data.dados                
                    this.produtos.dados = res.data.dados                
                })
            }
        },
        getInteracoes(){
            Service.getInteracoes(this.id).then(res=>{
                this.interacoes.dados = res.data.dados
            })
        },
        getClasses(){
            Service.getClasses().then(res=>{                
                this.produtos.classes = res.data.dados
            })
        }
    }
};
</script>

<style scoped>

.borda-texto{
    font-size:14px;
    text-shadow: black 1px 2px 2px; 
}

</style>

