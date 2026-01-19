<template>
    <v-app-bar height="55px" app color="primary" flat>        
        <h3>{{navName}}</h3>        
        <v-spacer></v-spacer>  

        <v-tooltip bottom>
            <template v-slot:activator="{ on }">
                <v-btn v-on="on" icon color="white" @click.stop="agenda.popup = true" :size="27">
                    <v-icon>mdi-calendar</v-icon>
                </v-btn>
            </template>
            <span class="caption">Agenda</span>
        </v-tooltip>             

        <v-tooltip bottom>
            <template v-slot:activator="{ on }">
                <v-btn v-on="on" icon color="white" @click.stop="dialpad.popup = true" :size="27">
                    <v-icon>mdi-dialpad</v-icon>
                </v-btn>
            </template>
            <span class="caption">Efetuar Ligação</span>
        </v-tooltip>
        
        <v-tooltip bottom>
            <template v-slot:activator="{ on }">
                <v-btn v-on="on" icon color="white" @click.stop="contatos.popup = true" :size="27">
                    <v-icon>mdi-contacts</v-icon>
                </v-btn>
            </template>
            <span class="caption">Contatos</span>
        </v-tooltip>

        <v-tooltip bottom>
            <template v-slot:activator="{ on }">
                <v-btn v-on="on" icon color="white" @click.stop="ramaisPopup = true" :size="27">
                    <v-icon>mdi-deskphone</v-icon>
                </v-btn>
            </template>
            <span class="caption">Ramais</span>
        </v-tooltip>

        <v-tooltip bottom>
            <template v-slot:activator="{ on }">
                <v-btn v-on="on" icon color="white" @click.stop="novoChamado = true" :size="27">
                    <v-icon>mdi-room-service</v-icon>
                </v-btn>
            </template>
            <span class="caption">Abrir Chamado TI</span>
        </v-tooltip>

        <v-dialog v-model="agenda.popup" persistent  content-class="agenda" max-width="85%" origin="bottom center" transition="slide-y-reverse-transition">
            <agenda @exit="agenda.popup = false"></agenda>
        </v-dialog>

        <v-dialog v-model="contatos.popup" max-width="1300" content-class="agenda">
            <v-card>
                <v-toolbar dark color="primary" dense>
                    <v-btn icon dark @click="contatos.popup = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>                   
                    <v-toolbar-title>Contatos</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-text-field
                        v-model="contatos.tabela.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"
                        single-line
                        hide-details
                        dense
                        class="float-right search"
                    />
                </v-toolbar>
                <v-card-text>
                    <v-data-table dense
                        :headers="contatos.tabela.headers"
                        :items="contatos.tabela.dados"
                        :search="contatos.tabela.search"
                        :loading="contatos.tabela.loading">
                        <template v-slot:[`item.U5_FCOM1`]="{ item }">                                            
                            <p>{{ item.U5_DDD +  ' ' + item.U5_FCOM1 }}</p>                                
                        </template> 
                        <template v-slot:[`item.U5_EMAIL`]="{ item }">
                            <a :href="'mailto:' + item.U5_EMAIL" >{{ item.U5_EMAIL }}</a>
                        </template>
                        <template v-slot:[`item.actions`]="{ item }">
                            <v-btn icon small @click="call(item.U5_DDD + item.U5_FCOM1)"><v-icon color="green">mdi-phone</v-icon></v-btn>
                            <v-btn icon small @click="contatos.contato.recno = item.R_E_C_N_O_; contatos.contato.popup = true;"><v-icon>mdi-pencil</v-icon></v-btn>
                        </template>
                    </v-data-table>
                </v-card-text>
            </v-card>
            <v-dialog
                v-model="contatos.contato.popup">
                <v-card>
                    <v-card-title>Edição de Contato</v-card-title>
                    <v-card-text>
                        <form-contato :recno="contatos.contato.recno" @salvo="contatos.contato.popup = false" @cancelado="contatos.contato.popup = false"></form-contato>
                    </v-card-text>
                </v-card>
            </v-dialog>
        </v-dialog>

        <v-dialog            
            v-model="ramaisPopup"
            hide-overlay
            max-width="250px" 
            content-class="ramais scroll" 
            class="pa-0 ma-0">
            <v-card class="ma-0">              
                <v-card-title style="font-size:13px; width:100%; background-color:#224c62" class="pa-0 ma-0">
                    <div style="display:flex">
                        <span class="headline mr-2 pa-2 white--text">Ramais</span>
                        <v-text-field dark placeholder="Buscar..." class="mt-n3 caption" style="max-width:120px; max-height:25px" v-model="search" append-icon="mdi-magnify"></v-text-field>
                        <json-excel
                            :data="ramaisLimpo">
                            <v-btn dark icon >
                                <v-icon>mdi-download</v-icon>
                            </v-btn>
                        </json-excel>   
                    </div>                                       
                </v-card-title>                    
                <v-card-text class="pl-0 pr-0 pb-0">
                    <v-list dense nav v-model="search" class="pa-0 ma-0" >                                                                         
                        <v-list-group :value="search == '' || search == undefined ? null : 1" v-for="(setor,i) in ramaisFiltrados" :key="i" class="pl-1 ma-0">
                            <template v-slot:activator>
                                <v-list-item-content>
                                    <v-list-item-title v-text="setor.nome" ></v-list-item-title>
                                </v-list-item-content>
                            </template>
                            <v-list-item v-for="(membro, j) in setor.membros" :key="j" class="list-item-ramal pl-1 ma-0">                                
                                <v-list-item-title style="overflow:visible" v-text="membro.nome"></v-list-item-title>   
                                <v-list-item-subtitle align="right" style="width:10px"> <v-icon :size="18" color="green">mdi-phone</v-icon></v-list-item-subtitle>     
                                <v-list-item-subtitle v-text="membro.ramal"></v-list-item-subtitle>                                          
                            </v-list-item>
                        </v-list-group>                                    
                    </v-list>   
                </v-card-text>       
            </v-card>
        </v-dialog>

        <v-dialog            
            v-model="dialpad.popup"
            hide-overlay
            max-width="250px" 
            content-class="ramais" 
            class="pa-0 ma-0">
            <v-card class="pa-0 ma-0">                  
                <v-toolbar elevation=0 style="position:fixed; z-index: 10; width:234px">
                    <v-card-title style="font-size:20px;" class="pa-0 ma-0">{{dialpad.numero}}</v-card-title> 
                    <v-btn style="position:absolute; margin-left:180px" icon @click="dialpad.numero = dialpad.numero.substring(0,dialpad.numero.length -1)">
                        <v-icon>mdi-backspace-outline</v-icon>
                    </v-btn>                    
                </v-toolbar>  
                <v-card-text align="center" style="padding-top:69px">
                    <div style="display:flex">
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('1')">1</v-btn>
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('2')">2</v-btn>
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('3')">3</v-btn>                        
                    </div> 
                    <div style="display:flex">
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('4')">4</v-btn>
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('5')">5</v-btn>
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('6')">6</v-btn>  
                    </div> 
                    <div style="display:flex">
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('7')">7</v-btn>
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('8')">8</v-btn>
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('9')">9</v-btn>  
                    </div>
                    <div style="display:flex">
                        <v-btn rounded class="ma-1 botao-dialpad" @click="call(dialpad.numero)"><v-icon color="green">mdi-phone</v-icon></v-btn>
                        <v-btn rounded class="ma-1 botao-dialpad" @click="add('0')">0</v-btn>
                        <v-btn rounded class="ma-1 botao-dialpad" @click="dialpad.numero = ''"><v-icon color="red">mdi-phone-hangup</v-icon></v-btn>  
                    </div>
                </v-card-text>       
            </v-card>
        </v-dialog>

        <v-dialog v-model="novoChamado" width="500px">
            <form-tarefa :user-mode="true" title="Novo Chamado" @handle-cancel="novoChamado = false" @handle-save="novoChamado = false"/>
        </v-dialog>

        <h5 class="mr-2">{{ usuario.nome }}</h5>
        <v-menu offset-y>
            <template v-slot:activator="{ on }">
                <v-avatar
                    color="secondary"
                    v-on="on">
                    <img :src="fotoUrl" v-if="fotoUrl != null">
                    <v-icon color="white" v-else>mdi-account</v-icon>
                </v-avatar>
            </template>
            
            <v-list>
                <v-list-item
                @click="$router.push({name: 'Perfil'})">
                    <v-list-item-icon>
                        <v-icon 
                            v-text="'mdi-account-cog-outline'"
                            color="blue">
                        </v-icon>
                    </v-list-item-icon>
                    <v-list-item-content>
                        <v-list-item-title>Perfil</v-list-item-title>
                    </v-list-item-content>
                </v-list-item>
                <v-list-item
                    @click="logout">
                    <v-list-item-icon>
                        <v-icon 
                            v-text="'mdi-logout'"
                            color="red">
                        </v-icon>
                    </v-list-item-icon>
                    <v-list-item-content>
                        <v-list-item-title>Sair</v-list-item-title>
                    </v-list-item-content>
                </v-list-item>
            </v-list>
        </v-menu>
        <v-snackbar
            v-model="snackbar"
            multi-line
            :timeout="5000">
            Ligando para {{ callingNumber }}
            <v-btn
                color="green"
                text
                @click="snackbar = false">
                Fechar
            </v-btn>
        </v-snackbar>  
    </v-app-bar>
</template>

<script> 
    import CallService from "@/services/CallService"
    import Service from "@/services/ClienteService"
    import FormContato from '@/components/Forms/FormContato'
    import Agenda from '@/components/Agenda'
    import JsonExcel from 'vue-json-excel'
    import FormTarefa from './Forms/FormTarefa.vue'

    export default {
        name: 'NavBar',
        components: {
            FormContato,
            Agenda,
            JsonExcel,
            FormTarefa
        },
     
        methods:{
            add(n){
                this.dialpad.numero += n
            },
            call(number){
                CallService.call(number).then(res=>{
                    this.callingNumber = res.data.dados.destino
                    this.snackbar = true
                })
            },
            getContatos(){
                this.contatos.tabela.loading = true
                Service.getContatos().then(res=>{                    
                    this.contatos.tabela.dados = res.data.dados
                    this.contatos.tabela.loading = false
                })
            },
            logout() {
                this.$cookies.keys().forEach(cookie => this.$cookies.remove(cookie))
                localStorage.clear()
                this.$router.push({name: 'Login'})
            },
            getRamais(){
                CallService.getRamais().then(res=>{
                    this.ramaisLimpo = res.data.dados
                    this.ramais = this.arrumaRamais(res.data.dados)
                })
            },
            arrumaRamais(dados){
                let ramais = []
                let setor = ""
                var index = 0
                for(let x = 0; x < dados.length; x++){                    
                    if(setor != dados[x].setor){                        
                        ramais.push({nome: dados[x].setor, membros: []})                        
                    }                    
                    ramais[ramais.length -1].membros.push(dados[x])
                    setor = dados[x].setor
                }
                return ramais
            }
        },
        created(){
            this.getRamais()
        },
        computed: {
            fotoUrl(){               
                return this.$store.state.userProfilePic
            },
            ramaisFiltrados() {
                if(this.search == '') return this.ramais
                let result = [{nome:'Resultados', membros:[]}]
                result[0].membros = this.ramaisLimpo.filter(m=>{
                    return m.nome.toLowerCase().includes(this.search.toLowerCase()) || m.ramal.includes(this.search)
                })                
                if(result[0].membros.length == 0) result = [{nome:"Sem resultados.", membros:[]}]
                return result
            },
            navName(){
                return this.$store.state.navName
            }
        },
        mounted() {
            let app = this
            window.addEventListener("keyup", function(e){
                if(app.dialpad.popup == true && e.keyCode == 8){
                    app.dialpad.numero = app.dialpad.numero.substring(0,app.dialpad.numero.length -1)                    
                }
                if(app.dialpad.popup == true && e.keyCode == 13){
                    app.call(app.dialpad.numero)
                }
            });
            window.addEventListener("keypress", function(e){
                if(app.dialpad.popup == true){                    
                    if([96,97,98,99,100,101,102,103,104,105,48,49,50,51,52,53,54,55,56,57].indexOf(e.keyCode) == -1) return
                    app.dialpad.numero += String.fromCharCode(e.keyCode)
                }
            });
            this.getContatos()
            this.$store.commit('changeProfilePic', JSON.parse(localStorage.usuario).foto)
            setTimeout(() => this.searchItem = this.ramais)
        },
        data: () => {
            return {
                snackbar: false,
                callingNumber: '',
                novoChamado: false,
                dialpad:{
                    popup: false,
                    numero: '',
                },
                agenda:{
                    popup: false,
                },
                contatos:{
                    popup: false,
                    tabela:{
                        headers: [
                            {
                                text: "Nome",
                                align: "center",
                                sortable: true,
                                value: "U5_CONTAT"
                            },
                            {
                                text: "Cliente",
                                align: "center",
                                sortable: true,
                                value: "NOMECLI"
                            },
                            {
                                text: "Endereço",
                                align: "center",
                                sortable: true,
                                value: "U5_END"
                            },
                            {
                                text: "Bairro",
                                align: "center",
                                sortable: true,
                                value: "U5_BAIRRO"
                            },
                            {
                                text: "Município",
                                align: "center",
                                sortable: true,
                                value: "U5_MUN"
                            },
                            {
                                text: "Estado",
                                align: "center",
                                sortable: true,
                                value: "U5_EST"
                            },
                            {
                                text: "Telefone",
                                align: "center",
                                sortable: true,
                                value: "U5_FCOM1"
                            },
                            {
                                text: "Email",
                                align: "center",
                                sortable: true,
                                value: "U5_EMAIL"
                            },
                            {
                                text: "Ações",
                                align: "center",                        
                                value: "actions"
                            }
                        ],
                        dados:[],
                        search: "",
                        loading: false
                    },
                    contato: {
                        popup: false,
                        recno: null
                    }
                },
                usuario: JSON.parse(localStorage.usuario),
                ramaisPopup: false,
                search: '',                
                searchItem: [],                
                ramais: [],
                ramaisLimpo: [],
            }
        }       
    }
</script>

<style lang="scss">
    .agenda{        
        margin-top:2vh
    }
    .botao-dialpad{
        font-size:20px !important
    }
    .ramais{
        position: absolute;
        top: 33px;
        right: 147px;
    }
    .agenda {        
        position: absolute;
        top: 60px;        
    }
    .v-list{
        padding-left: 0px;
    }
    .v-list-item{
        font-size: 0.7125rem !important;
    }
    .list-item-ramal{
        border-bottom-color:#0088a3;
        border-bottom-width:0.08rem;
        border-bottom-style:solid;
        border-radius: 0% !important;
    }
    
</style>