
<template>           
    <v-card width="100%" height="100%">        
        <v-container fluid>                
            <v-row style="display:flex; align-items:baseline">
                <v-col cols="3">
                    <span class="headline ma-4">Cadastro de Balanço TI</span>                    
                </v-col>    
                <v-col cols="1">
                    <v-btn large style="font-size:18px; text-transform:none" text @click="openPopup('', 'Crédito')">
                        <v-icon :size="25" left color="green">mdi-cash-plus</v-icon>
                        Crédito
                    </v-btn>
                </v-col>
                <v-col cols="1">
                    <v-btn large style="font-size:18px; text-transform:none" text @click="openPopup('', 'Débito')">
                        <v-icon :size="25" left color="red">mdi-cash-minus</v-icon>
                        Débito
                    </v-btn>
                </v-col>
                <v-col align-self="end">
                    <v-text-field
                        style="max-width:360px"
                        v-model="tabela.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"
                        single-line
                        hide-details
                        dense
                        class="float-right search"
                    />
                </v-col>                
            </v-row>
            <v-row>        
                <v-col>
                    <v-data-table
                        :headers="tabela.headers"
                        :items="tabela.dados"
                        :loading="tabela.loading"
                        :search="tabela.search"
                    >
                        <template v-for="(h, index) in tabela.headers" v-slot:[`item.${h.value}`]="{ item }">                
                            <div :key="index" :style="item.tipo == 'Crédito' ? 'color:green' : 'color:red'">
                                {{item[h.value]}}
                            </div>
                        </template>                        
                        <template v-slot:item.valor="{item}">
                            <div :style="item.tipo == 'Crédito' ? 'color:green' : 'color:red'">
                                <money readonly :value="item.valor"></money>
                            </div>
                        </template>
                        <template v-slot:item.recorrencia="{item}">
                            <div :style="item.tipo == 'Crédito' ? 'color:green' : 'color:red'">
                                {{textoRecorrencia(item.recorrencia)}}
                            </div>
                        </template>
                        <template v-slot:item.dt_ini="{item}">
                            <div :style="item.tipo == 'Crédito' ? 'color:green' : 'color:red'">
                                {{new Date(item.dt_ini).toLocaleDateString()}}
                            </div>
                        </template>
                        <template v-slot:item.dt_fim="{item}">
                            <div :style="item.tipo == 'Crédito' ? 'color:green' : 'color:red'">
                                {{new Date(item.dt_fim).toLocaleDateString()}}
                            </div>
                        </template>
                        <template v-slot:item.action="{item}">
                            <v-btn icon @click="openPopup(item)"><v-icon color="blue">mdi-pencil</v-icon></v-btn>
                            <v-btn icon @click="deletar(item)"><v-icon color="red">mdi-delete</v-icon></v-btn>
                        </template>
                    </v-data-table>
                </v-col>
            </v-row>        
        </v-container>  
        <v-dialog v-model="popup.ativo" max-width="80%">
            <v-card>
                <v-container fluid>
                    <v-row dense>
                        <div class="headline ma-4">
                            <span>Inserção de Balanço de</span>
                            <span :class="popup.tipo == 'Crédito' ? 'green--text ml-1' : 'red--text ml-1'">{{popup.tipo}}</span>
                        </div>                       
                        <v-spacer></v-spacer>
                        <v-btn icon @click="popup.ativo = false"><v-icon color="primary">mdi-close</v-icon></v-btn>
                    </v-row>
                    <v-form ref="form">
                        <v-row>
                            <v-col cols="4">
                                <v-autocomplete 
                                    :rules="[(v) => !!v || 'Campo obrigatório!']"
                                    label="Responsável"
                                    :items="usuarios" 
                                    item-text="nome"
                                    item-value="idusuario"
                                    v-model="popup.responsavel"
                                >                                
                                </v-autocomplete>
                            </v-col>
                            <v-col cols="2">
                                <v-select
                                    :rules="[(v) => !!v || 'Campo obrigatório!']"
                                    label="Equipe"
                                    v-model="popup.equipe"
                                    :items="[
                                        {value:'Sistemas', text:'Sistemas'},
                                        {value:'Infra', text:'Infra'},
                                        {value:'Gestão', text:'Gestão'},                                    
                                    ]"
                                >
                                </v-select>
                            </v-col>
                            <v-col cols="3">
                                <v-select
                                    :rules="[(v) => !!v || 'Campo obrigatório!']"
                                    label="Tipo"
                                    v-model="popup.operacao"
                                    :items="[
                                        {value:'Contrato', text:'Contrato'},
                                        {value:'Negociação', text:'Negociação'},
                                        {value:'Desenvolvimento', text:'Desenvolvimento'},                                    
                                    ]"
                                >
                                </v-select>
                            </v-col>
                            <v-col cols="3">
                                <v-text-field
                                    :rules="[(v) => !!v || 'Campo obrigatório!']"
                                    label="Centro de Custo"
                                    v-model="popup.ccusto"                                
                                >
                                </v-text-field>
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col cols="2">
                                <vuetify-money
                                    :rules="[(v) => !!v || 'Campo obrigatório!']"
                                    label="Valor"
                                    v-model="popup.valor" 
                                >
                                </vuetify-money>
                            </v-col>                                           
                            <v-col cols="2">
                                <v-select                                    
                                    label="Recorrência"
                                    v-model="popup.recorrencia"
                                    :items="popup.recorrencias"
                                >
                                </v-select>
                            </v-col>               
                            <v-col cols="2">
                                <v-select                                    
                                    :rules="[(v) => !!v || 'Campo obrigatório!']"
                                    label="Status"
                                    v-model="popup.status"
                                    :items="[
                                        {value:'Em andamento', text:'Em andamento'},
                                        {value:'Encerrado', text:'Encerrado'},                                                              
                                    ]"
                                >
                                </v-select>
                            </v-col>   
                            <v-col>
                                <v-menu                                    
                                    ref="menuDataInicial"
                                    v-model="popup.menuDataInicial"
                                    :close-on-content-click="false"
                                    :return-value.sync="popup.dt_ini"
                                    transition="scale-transition"
                                    offset-y
                                    min-width="100px"
                                >
                                    <template v-slot:activator="{ on }">                                                                
                                        <v-text-field
                                            v-model="popup.dt_ini"                                                                    
                                            prepend-icon="event"
                                            readonly
                                            v-on="on"        
                                            label="Data Inicial"                                
                                        ></v-text-field>
                                    </template>                                                           
                                    <v-date-picker v-model="popup.dt_ini" type="date" locale="pt-BR" no-title>
                                        <v-spacer></v-spacer>
                                        <v-btn text color="primary" @click="popup.menuDataInicial = false">Cancelar</v-btn>
                                        <v-btn text color="primary" @click="$refs.menuDataInicial.save(popup.dt_ini)">OK</v-btn>
                                    </v-date-picker> 
                                </v-menu>
                            </v-col>   
                            <v-col>
                                <v-menu
                                    ref="menuDataFinal"
                                    v-model="popup.menuDataFinal"
                                    :close-on-content-click="false"
                                    :return-value.sync="popup.dt_fim"
                                    transition="scale-transition"
                                    offset-y
                                    min-width="100px"
                                >
                                    <template v-slot:activator="{ on }">                                                                
                                        <v-text-field
                                            v-model="popup.dt_fim"                                                                    
                                            prepend-icon="event"
                                            readonly
                                            v-on="on"            
                                            label="Data Final"                            
                                        ></v-text-field>
                                    </template>                                                           
                                    <v-date-picker v-model="popup.dt_fim" type="date" locale="pt-BR" no-title>
                                        <v-spacer></v-spacer>
                                        <v-btn text color="primary" @click="popup.menuDataFinal = false">Cancelar</v-btn>
                                        <v-btn text color="primary" @click="$refs.menuDataFinal.save(popup.dt_fim)">OK</v-btn>
                                    </v-date-picker> 
                                </v-menu>
                            </v-col>                     
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-text-field v-model="popup.descricao" label="Descrição"></v-text-field>
                            </v-col>
                        </v-row>
                    </v-form>
                </v-container>
                <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="secondary" @click="popup.ativo = false">Cancelar</v-btn>
                    <v-btn color="secondary" @click="editar">Salvar</v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
    </v-card>         
</template>

<style scoped>
</style>

<script>
import Service from '@/services/TIService'
import UserService from '@/services/PermissoesService'

export default {
    name: 'BalancoTI',
    components: {               
    },
    data() {
        return {            
            usuarios: [],
            popup: {
                edicao: false,
                idbalanco: "",
                ativo: false,
                operacao: '',
                menuDataFinal: false,
                menuDataInicial: false,
                dt_ini: new Date().toLocaleDateString(),
                dt_fim: new Date().toLocaleDateString(),
                status: "",
                recorrencia: "",
                ccusto: "",
                valor: "",
                tipo: "",
                equipe: "",
                descricao: "",
                responsavel: "",
                recorrencias:[
                    {value:0, text:'Única'},
                    {value:1, text:'Mensal'},
                    {value:2, text:'Bimestral'},                                    
                    {value:3, text:'Trimestral'},                                    
                    {value:6, text:'Semestral'},                                    
                    {value:12, text:'Anual'},                                    
                ]
            },
            tabela: {
                dados: [],
                search: "",
                loading: false,
                headers:[
                    {
                        text:"Tipo",
                        value:"tipo",
                        align:"left",
                        sortable:true
                    },                    
                    {
                        text:"Operação",
                        value:"operacao",
                        align:"left",
                        sortable:true
                    }, 
                    {
                        text:"Descrição",
                        value:"descricao",
                        align:"left",
                        sortable:true
                    }, 
                    {
                        text:"Valor",
                        value:"valor",
                        align:"left",
                        sortable:true
                    },
                    {
                        text:"Data",
                        value:"dt_ini",
                        align:"center",
                        sortable:true
                    },
                    {
                        text:"Data Encerramento",
                        value:"dt_fim",
                        align:"center",
                        sortable:true
                    },
                    {
                        text:"Status",
                        value:"status",
                        align:"center",
                        sortable:true
                    },
                    {
                        text:"Recorrência",
                        value:"recorrencia",
                        align:"left",
                        sortable:true
                    },
                    {
                        text:"Centro de Custo",
                        value:"ccusto",
                        align:"left",
                        sortable:true
                    },
                    {
                        text:"Responsável",
                        value:"responsavel",
                        align:"left",
                        sortable:true
                    },
                    {
                        text:"Ações",
                        value:"action",
                        align:"center",
                        sortable:false
                    },
                ]
            }
        }
    },
    mounted() {                     
        this.getBalanco()
        this.getUsuarios()
    },
    methods:{
        textoRecorrencia(id){
            let rec = this.popup.recorrencias.filter((e)=>{
                return e.value == id
            })
            return rec[0].text
        },
        getBalanco(){
            this.tabela.loading = true
            Service.getBalanco().then(res=>{
                this.tabela.dados = res.data.dados
                this.tabela.loading = false
            })
        },
        getUsuarios(){
            UserService.getUsuarios().then(res=>{
                this.usuarios = res.data.dados
            })
        },
        openPopup(item, tipo){        
            this.popup.edicao = item.idbalanco ? true : false
            this.popup.ativo = true
            this.popup.tipo = tipo || item.tipo
            this.popup.operacao = item.operacao || ""
            this.popup.idbalanco = item.idbalanco || ""                                
            this.popup.dt_ini = item.dt_ini ? new Date(item.dt_ini).toISOString().substr(0,10) : new Date().toISOString().substr(0,10)
            this.popup.dt_fim = item.dt_fim ? new Date(item.dt_fim).toISOString().substr(0,10) : new Date().toISOString().substr(0,10)
            this.popup.status = item.status || ""
            this.popup.recorrencia = parseInt(item.recorrencia) || 0,
            this.popup.ccusto = item.ccusto ||  ""
            this.popup.valor = item.valor || ""
            this.popup.tipo = item.tipo || tipo,
            this.popup.equipe = item.equipe || ""
            this.popup.descricao = item.descricao || ""
            this.popup.responsavel = parseInt(item.idusuario) || ""
            
        },
        editar(){            
            if(this.popup.edicao == true){
               Service.updateBalanco( this.popup.idbalanco,
                {
                    tipo: this.popup.tipo,
                    operacao: this.popup.operacao,
                    ccusto: this.popup.ccusto,
                    equipe: this.popup.equipe,
                    status: this.popup.status,
                    recorrencia: this.popup.recorrencia,
                    valor: this.popup.valor,
                    dt_ini: this.popup.dt_ini,
                    dt_fim: this.popup.dt_fim,
                    descricao: this.popup.descricao,
                    idusuario: this.popup.responsavel
                }).then(()=>{
                    this.getBalanco()
                    this.popup.ativo = false
                })
            }else{
                Service.addBalanco({
                    tipo: this.popup.tipo,
                    operacao: this.popup.operacao,
                    ccusto: this.popup.ccusto,
                    equipe: this.popup.equipe,
                    status: this.popup.status,
                    recorrencia: this.popup.recorrencia,
                    valor: this.popup.valor,
                    dt_ini: this.popup.dt_ini,
                    dt_fim: this.popup.dt_fim,
                    descricao: this.popup.descricao,
                    idusuario: this.popup.responsavel
                }).then(()=>{
                    this.getBalanco()
                    this.popup.ativo = false
                })
            }
        },
        deletar(item){
            if(confirm("Deseja realmente deletar?")){
                Service.deleteBalanco(item.idbalanco).then(()=>{
                    this.getBalanco()
                })
            }
        }
    }
}
</script>

