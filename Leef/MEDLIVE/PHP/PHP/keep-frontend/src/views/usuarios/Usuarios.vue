<template>
    <v-container fluid class="h-100">  
        <v-row>            
            <v-col cols="4" >
                <v-toolbar flat>
                    <h2>Usuários</h2>   
                    <v-btn icon color="secondary" @click="newUserPopup.ativo = true"><v-icon>mdi-plus</v-icon></v-btn>
                    <v-text-field 
                        v-model="search"
                        prepend-icon="mdi-magnify"
                        placeholder="Buscar usuários..."                
                        single-line                    
                        hide-details 
                        class="mx-2"
                        clearable>
                    </v-text-field>        
                </v-toolbar>                
                <v-simple-table height="100vh">
                    <template v-slot:default>                    
                    <tbody>
                        <tr v-for="u in usuariosFiltrados" :key="u.idusuario" @click="trocaUser(u)">
                            <td style="text-align:center">
                                <v-avatar :size="38" color="secondary">
                                    <img :src="u.foto" v-if="u.foto">     
                                    <v-icon color="white" v-else>mdi-account</v-icon>                               
                                </v-avatar>  
                            </td>
                            <td style="text-align:left">
                                <b style="font-size:13px;">{{ u.nome }}</b>
                            </td>
                            <td>
                                {{ u.username }}
                            </td>
                        </tr>
                    </tbody>
                    </template>
                </v-simple-table>                                                 
            </v-col>  
            <v-col cols="8">
                <v-card class="h-100">    
                    <v-tabs v-model="tab">
                        <v-tabs-slider></v-tabs-slider>
                        <v-tab href="#tab-user">
                            Dados do Usuário
                        </v-tab>
                        <v-tab href="#tab-perm">
                            Permissões
                        </v-tab>
                        <v-tab href="#tab-disp">
                            Dispositivos
                        </v-tab>
                        <v-tab href="#tab-enderecos">
                            Endereços de Rede
                        </v-tab>
                        <v-tab href="#tab-acessos">
                            Acessos
                        </v-tab>
                        <v-tab href="#tab-parametros">
                            Parâmetros
                        </v-tab>
                        <v-tab-item value="tab-user">
                            <v-form>
                                <v-container>
                                    <v-row justify="center">
                                        <v-col cols="5">
                                            <v-text-field label="Nome" v-model="usuario.dados.nome"></v-text-field>
                                        </v-col>
                                        <v-col cols="2">
                                            <v-autocomplete label="Setor" v-model="usuario.dados.idsetor" item-value="id" item-text="valor" :items="setores" :rules="[$store.state.rules.requiredString]" />
                                        </v-col>
                                        <v-col cols="4">
                                            <v-text-field label="Username" v-model="usuario.dados.username"></v-text-field>
                                        </v-col>
                                    </v-row>
                                    <v-row justify="center">
                                        <v-col cols="3">
                                            <v-text-field label="Telefone" v-model="usuario.dados.telefone"></v-text-field>
                                        </v-col>
                                        <v-col cols="2">
                                            <v-text-field label="Ramal" v-model="usuario.dados.ramal"></v-text-field>
                                        </v-col>
                                        <v-col cols="6">
                                            <v-text-field readonly label="Último Acesso" :value="!usuario.dados.ultimo_acesso ? '' : new Date(usuario.dados.ultimo_acesso).toLocaleDateString()"></v-text-field>
                                        </v-col>                                        
                                    </v-row>
                                    <v-row justify="center">
                                        <v-col cols="5">
                                            <v-text-field label="Email" v-model="usuario.dados.email"></v-text-field>
                                        </v-col>
                                        <v-col cols="3">
                                            <v-text-field label="Vendedor Vinc." v-model="usuario.dados.vendedor"></v-text-field>
                                        </v-col>
                                        <v-col cols="3">
                                            <v-text-field label="Senha" v-model="usuario.dados.password"></v-text-field>
                                        </v-col>
                                        
                                    </v-row>
                                    <v-row justify="center">
                                        <v-col cols="3">
                                            <v-btn :disabled="!usuario.dados.idusuario" color="secondary" :loading="formLoad" @click="salvarUsuario">Salvar Alterações</v-btn>
                                        </v-col>
                                        <v-col cols="3">
                                            <!-- <v-file-input @change="salvaFoto" v-show="false" id="fileInput" v-model="usuario.dados.foto"></v-file-input> -->
                                            <v-btn :disabled="!usuario.dados.idusuario" color="secondary" :loading="formLoad" @click="clickToFile">
                                                <v-icon left>mdi-camera</v-icon>Trocar Foto
                                            </v-btn>
                                        </v-col>
                                        <v-col cols="3">
                                            <v-btn :disabled="!usuario.dados.idusuario" color="red" class="white--text" :loading="formLoad" @click="excluirUsuario">Excluir Usuário</v-btn>
                                        </v-col>
                                    </v-row>
                                </v-container>
                            </v-form>
                        </v-tab-item>
                        <v-tab-item value="tab-perm">
                            <v-toolbar flat>
                                <v-text-field v-model="searchPerm"
                                              prepend-icon="mdi-magnify"
                                              placeholder="Buscar permissões..."
                                              single-line
                                              hide-details
                                              class="mx-2"
                                              style="max-width:400px"
                                              clearable>
                                </v-text-field>
                            </v-toolbar>
                            <v-list dense v-if="permissoes" height="650" flat class="lista">
                                <v-list-item v-for="perm in permissoesFiltradas"
                                             :key="perm.id">
                                    <v-switch :class="perm.description.startsWith('Menu') ? 'font-weight-bold' : 'ml-10'"
                                              dense
                                              v-model="perm.checked"
                                              :label="perm.description"
                                              color="primary"
                                              @change="updatePerm($event, perm)" />
                                </v-list-item>
                            </v-list>
                        </v-tab-item>
                        <v-tab-item value="tab-disp">
                            <v-toolbar elevation="0" dense>
                                <v-btn @click="tabDispositivos.popup.show = true" :disabled="!usuario.dados.idusuario" color="secondary">
                                    <v-icon left>mdi-plus</v-icon>Vincular Novo
                                </v-btn>
                                <v-spacer></v-spacer>
                                <v-text-field v-model="tabDispositivos.search"
                                              prepend-icon="mdi-magnify"
                                              label="Buscar"
                                              single-line
                                              hide-details
                                              dense
                                              class="float-right search" />
                            </v-toolbar>
                            <v-data-table :items="usuario.dispositivos"
                                          :headers="tabDispositivos.headers"
                                          :search="tabDispositivos.search"
                                          :loading="tabDispositivos.loading">
                                <template v-slot:[`item.action`]="{item}">
                                    <v-btn text @click="desvincula(item)"><v-icon color="red">mdi-delete</v-icon></v-btn>
                                </template>
                            </v-data-table>
                            <v-dialog v-model="tabDispositivos.popup.show" max-width="1300">
                                <v-card>
                                    <v-toolbar dark color="primary">
                                        <v-btn icon dark @click="tabDispositivos.popup.show = false">
                                            <v-icon>mdi-close</v-icon>
                                        </v-btn>
                                        <v-toolbar-title>Vincular Ativo</v-toolbar-title>
                                        <v-spacer></v-spacer>
                                        <v-text-field v-model="tabDispositivos.popup.search"
                                                      prepend-icon="mdi-magnify"
                                                      label="Buscar"
                                                      single-line
                                                      hide-details
                                                      dense
                                                      class="float-right search" />
                                    </v-toolbar>
                                    <v-card-text>
                                        <v-data-table :headers="tabDispositivos.headers"
                                                      :items="tabDispositivos.popup.tabela"
                                                      :search="tabDispositivos.popup.search">
                                            <template v-slot:[`item.action`]="{ item }">
                                                <v-btn icon @click="vincula(item)">
                                                    <v-icon color="green">mdi-plus</v-icon>
                                                </v-btn>
                                            </template>
                                        </v-data-table>
                                    </v-card-text>
                                </v-card>
                            </v-dialog>
                        </v-tab-item>
                        <v-tab-item value="tab-enderecos">
                            <v-container>
                                <v-row>
                                    <v-col>
                                        <span>Ip Rede:</span>
                                        <v-text-field class="ma-2" style="max-width:400px" v-model="usuario.acesso.ip_rede"></v-text-field>
                                    </v-col>
                                </v-row>
                                <v-row>
                                    <v-col>
                                        <span>Ip Wifi:</span>
                                        <v-text-field class="ma-2" style="max-width:400px" v-model="usuario.acesso.ip_wifi"></v-text-field>
                                    </v-col>
                                </v-row>
                                <v-row>
                                    <v-col>
                                        <span>VPN:</span>
                                        <v-text-field class="ma-2" style="max-width:400px" v-model="usuario.acesso.vpn"></v-text-field>
                                    </v-col>
                                </v-row>
                                <v-row>
                                    <v-col>
                                        <v-btn :disabled="!usuario.dados.idusuario" color="primary" :loading="formLoad" @click="salvarAcessos">Salvar Alterações</v-btn>
                                    </v-col>
                                </v-row>
                            </v-container>
                        </v-tab-item>
                        <v-tab-item value="tab-acessos">
                            <card-acessos :idusuario="usuario.dados.idusuario" />
                        </v-tab-item>
                        <v-tab-item value="tab-parametros">
                            <v-container>
                                <v-row>
                                    <v-col cols="6">
                                        <v-checkbox v-model="usuario.dados.admin" :true-value="1" :false-value="0" label="Usuário Administrador"></v-checkbox>
                                    </v-col>
                                    <v-col cols="6">
                                        <v-checkbox v-model="usuario.dados.adminDespesas" :true-value="1" :false-value="0" label="Despesas ADM"></v-checkbox>
                                    </v-col>
                                    <v-col cols="6">
                                        <v-checkbox v-model="usuario.dados.nivel" true-value="G" false-value="0" label="Usuário Gestor"></v-checkbox>

                                    </v-col>
                                </v-row>
                            </v-container>
                        </v-tab-item>
                    </v-tabs>   
                </v-card>
            </v-col>              
        </v-row>        
        <v-dialog v-model="newUserPopup.ativo" max-width="600px">
            <v-card>
                <v-form ref="userform">
                <v-card-title class="white--text" style="background-color:#224c62">
                    <span>Inserir Novo Usuário</span>
                    <v-spacer></v-spacer>
                    <v-btn icon @click="newUserPopup.ativo = false"><v-icon color="white">mdi-close</v-icon></v-btn>
                </v-card-title>
                <v-card-text>                   
                    <v-text-field required label="Nome" :rules="[v => !!v || 'Campo obrigatório!']" v-model="newUserPopup.dados.nome"></v-text-field>
                    <v-text-field required label="Username" :rules="[v => !!v || 'Campo obrigatório!']" v-model="newUserPopup.dados.username"></v-text-field>
                    <v-text-field                        
                        label="Senha"
                        required
                        :append-icon="newUserPopup.exibeSenha ? 'mdi-eye' : 'mdi-eye-off'"                        
                        @click:append="() => (newUserPopup.exibeSenha = !newUserPopup.exibeSenha)"
                        :type="newUserPopup.exibeSenha ? 'text' : 'password'"
                        v-model="newUserPopup.dados.password"
                        :rules="[v => !!v || 'Campo obrigatório!', v => (v && v.length >= 7) || 'A senha precisa ter no mínimo 8 caracteres!        ']"
                    ></v-text-field>
                    <v-text-field                        
                        label="Confirmar Senha"
                        required
                        :append-icon="newUserPopup.exibeSenha ? 'mdi-eye' : 'mdi-eye-off'"                        
                        @click:append="() => (newUserPopup.exibeSenha = !newUserPopup.exibeSenha)"
                        :type="newUserPopup.exibeSenha ? 'text' : 'password'"
                        v-model="newUserPopup.dados.cpassword"
                        :rules="[v => !!v || 'Repita a senha!', v => (!!v && v) === newUserPopup.dados.password ||'As senhas devem ser iguais!']"
                    ></v-text-field>                                      
                </v-card-text>
                <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="secondary" @click="resetaPopup();newUserPopup.ativo = false">Cancelar</v-btn>
                    <v-btn color="secondary" @click="insereUsuario();">Salvar</v-btn>
                </v-card-actions>
                </v-form>
            </v-card>             
        </v-dialog>      
    </v-container>
</template>

<script>
import service from '@/services/PermissoesService'
import Helpers from '@/services/HelpersService'
import UsuarioService from '@/services/UsuarioService'
import tiService from '@/services/TIService'
import notify from 'devextreme/ui/notify'
import CardAcessos from '@/views/usuarios/CardAcessos.vue'

export default {
    name: 'UsuariosPage',
    components: {
        CardAcessos
    },
    data() {
        return {                
            tabDispositivos:{
                loading: false,
                search:'',
                popup:{
                    show: false,
                    tabela: [],
                    search: ''
                },
                headers:[
                    {
                        text:"Patrimonio",
                        align:"center",
                        sortable:false,
                        value:"patrimonio"
                    },
                    {
                        text:"Tipo",
                        align:"left",
                        sortable:true,
                        value:"tipo"
                    },
                    {
                        text:"Marca",
                        align:"left",
                        sortable:true,
                        value:"marca"
                    },                    
                    {
                        text:"Usuario",
                        align:"left",
                        sortable:true,
                        value:"usuario"
                    },
                    {
                        text:"Modelo",
                        align:"center",
                        sortable:true,
                        value:"modelo"
                    },
                    {
                        text:"Ações",
                        align:"center",
                        sortable:true,
                        value:"action"
                    }
                ]
            },        
            tab: null,
            formLoad: false,
            permissoes: null,            
            usuario: {
                dados: {},
                permissoes: [],
                acesso: {
                    ip_rede: '',
                    ip_wifi: '',
                    vpn: ''
                },
                dispositivos: [],                
            },
            usuarios: [],
            setores: [],
            search: '',
            searchPerm: '',
            newUserPopup: {
                ativo: false,
                exibeSenha: false,
                dados:{
                    nome:'',
                    username:'',
                    password:'',
                    cpassword:'',
                    ldap: false
                }
            }
        }
    },
    methods:{  
        trocaUser(event){
            this.usuario.dados = event
            this.usuario.dados.idsetor = event.idsetor ? Number(event.idsetor) : 0
            this.usuario.dados.admin = event.idsetor ? Number(event.admin) : 0
            this.usuario.dados.adminDespesas = event.adminDespesas ? Number(event.adminDespesas) : 0
            this.usuario.dados.nivel = event.nivel ? event.nivel : 0
            if(event.acesso == null){
                this.usuario.acesso = { ip_rede: '', ip_wifi: '', vpn: ''}
            }else{
                this.usuario.acesso = event.acesso
            } 
            service.getPermUsuario(this.usuario.dados.idusuario).then(resp => {
                if (!resp.data.erro) {
                    this.usuario.permissoes = resp.data.dados
                    this.permissoes.map(item => {
                        if (this.usuario.permissoes.indexOf(item.name) != -1) {
                            item.checked = true
                        } else {
                            item.checked = false
                        }
                    })
                    this.$forceUpdate()
                } 
                this.buscaAtivos()
            })
            this.resetaPopup()
            this.tabDispositivos.loading = true            
        },
        clickToFile(){
			document.getElementById('fileInput').click()
        },
        salvaFoto(){			
			const form = new FormData
			if(this.usuario.dados.foto.type != 'image/jpeg' && this.usuario.dados.foto.type != 'image/png'){
				return alert('O arquivo precisa ser uma foto!')
			}
			form.append('foto', this.usuario.dados.foto)
			UsuarioService.updateFoto(form).then(resp => {
				this.buscaUsuarios()
			}).catch((e) => {
				alert(e)
			});			
		},
        buscaUsuarios(){
             service.getUsuarios().then(resp => {
                this.usuarios = resp.data.dados
            })
        },
        salvarAcessos() {
            if(this.usuario.dados.acesso == null){
                tiService.newAcesso(this.usuario.dados.idusuario, this.usuario.acesso).then(()=>{
                    this.buscaUsuarios()
                })
            }else{
                tiService.setAcesso(this.usuario.dados.acesso.idacesso, this.usuario.acesso).then(()=>{
                    this.buscaUsuarios()
                })
            }
        },
        resetaPopup(){
            tiService.getAtivos().then(res=>{
                if(!res.data.erro){                
                    this.tabDispositivos.popup.tabela = res.data.dados
                }
            })
            this.tabDispositivos.popup.search = ''
        },
        resetaPopupUsuario(){
            this.newUserPopup.dados = {
                nome:'',
                username:'',
                password:'',
                cpassword:'',
                ldap: false
            }            
            this.newUserPopup.ativo = false
        },
        insereUsuario(){
            if(this.$refs.userform.validate()){
                UsuarioService.insereUsuario(this.newUserPopup.dados).then(res=>{
                    if(!res.data.erro){
                        this.buscaUsuarios()
                        notify({message:"Inserido com Sucesso!", position:{my:"center", at:"center"}}, "success", 5000)
                    }
                    this.resetaPopupUsuario()
                })
            }            
        },
        buscaAtivos(){
            tiService.getAtivos('["usuario","=","'+ this.usuario.dados.username +'"]').then(res=>{
                if(!res.data.erro){
                    this.usuario.dispositivos = res.data.dados
                    this.tabDispositivos.loading = false
                }
            })
        },
        desvincula(item){
            tiService.editAtivo(item.idativo, {usuario:''}).then(()=>{
                this.buscaAtivos()
            })
        },
        vincula(item){
            this.tabDispositivos.popup.show = false
            tiService.editAtivo(item.idativo, {usuario:this.usuario.dados.username}).then(()=>{
                this.buscaAtivos()
            })
        },
        salvarUsuario() {
            this.formLoad = true       
            service.updateUser(this.usuario.dados.idusuario, this.usuario.dados).then(resp => {
                if (!resp.data.erro) {
                    this.usuario.dados = resp.data.dados                    
                    this.buscaUsuarios()
                }
                this.formLoad = false
            }) 
        },
        excluirUsuario(){
            if(confirm("Deseja realmente deletar?")){
                UsuarioService.deletaUsuario(this.usuario.dados.idusuario).then(res=>{
                    this.usuario.dados = {}
                    this.buscaUsuarios()
                })
            }            
        },
        updatePerm(event, perm){
            if (this.usuario.permissoes.indexOf(perm.name) != -1) {
                service.deletePermissao(this.usuario.dados.idusuario, perm.id).then(resp => {
                    if (!resp.data.erro) {
                        perm.checked = false
                        this.usuario.permissoes.splice(this.usuario.permissoes.indexOf(perm.name), 1)
                    }
                })
            } else {
                service.setPermissao(this.usuario.dados.idusuario, perm.id).then(resp => {
                    if (!resp.data.erro) {
                        perm.checked = true
                        this.usuario.permissoes.push(perm.name)
                    }
                })
            }
        },
        ordenaPermissoes(a, b) {            
            a = a.name
            b = b.name 
            let test = 0;
            test = a > b ? 1 : -1;            
            return test;
        }
    },
    mounted() {
        this.buscaUsuarios()
        service.getPermissoes().then(resp =>{
            if (!resp.data.erro) {
                this.permissoes = resp.data.dados                
                this.permissoes.sort(this.ordenaPermissoes)
                this.permissoes.map(item => {
                    item.checked = false
                })                
            }     
        })
        tiService.getAtivos().then(res=>{
            if(!res.data.erro){                
                this.tabDispositivos.popup.tabela = res.data.dados
            }
        })
        Helpers.getTabGenerica('T15').then(res => {
            this.setores = res.data.dados
        })
    },
    computed: {
        usuariosFiltrados() {
            return this.usuarios.filter(value => {
                if(this.search == null || this.search == '') return this.usuarios
                return value.nome.toLowerCase().includes(this.search.toLowerCase()) || value.username.toLowerCase().includes(this.search.toLowerCase())
            })
        },
        permissoesFiltradas() {
            if(this.searchPerm == '' || this.searchPerm == undefined) return this.permissoes
            return this.permissoes.filter(value => {
                return value.description.toLowerCase().includes(this.searchPerm.toLowerCase())
            })
        }
    }
}
</script>

<style scoped>
    div >>> .v-data-table__wrapper{
        height: 100%;
        overflow-y:scroll;
    } 
    div >>> .v-data-table__wrapper::-webkit-scrollbar {
        width: 0.4em;
    }
    div >>> .v-data-table__wrapper::-webkit-scrollbar-track {
        box-shadow: inset 0 0 6px rgba(0,0,0,0.3);
        -webkit-box-shadow: inset 0 0 6px rgba(0,0,0,0.3);
    }
    div >>> .v-data-table__wrapper::-webkit-scrollbar-thumb {
        background-color: grey;
        outline: 1px solid grey;
    }
    tbody > tr:hover {
        cursor:pointer
    }
    .selected { 
        background-color: whitesmoke;
    }
</style>