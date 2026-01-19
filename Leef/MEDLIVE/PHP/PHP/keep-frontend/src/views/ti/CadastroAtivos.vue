
<template>    
    <v-container fluid>
        <v-dialog v-model="insercao.popup" max-width="1200">
            <v-card>
                <v-toolbar dark color="primary">                    
                    <v-toolbar-title>Cadastrar Ativo</v-toolbar-title>
                    <v-spacer></v-spacer>
                    <v-btn icon dark @click="insercao.popup = false">
                        <v-icon>mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>                    
                    <v-container>
                        <v-row>
                            <v-col cols="2">
                                <v-text-field v-model="insercao.patrimonio" label="Patrimônio" required />
                            </v-col>
                            <v-col cols="2">
                                <v-autocomplete 
                                    v-model="insercao.usuario" 
                                    label="Usuário" 
                                    :items="usuarios" 
                                    item-text="username"
                                    item-value="username" 
                                    return-object
                                    @change="(event)=>{insercao.colaborador = event.nome}"
                                    required />
                            </v-col>
                            <v-col cols="3">
                                <v-text-field v-model="insercao.colaborador" label="Colaborador" readonly />
                            </v-col>
                            <v-col cols="3">
                                <v-text-field v-model="insercao.localizacao" label="Localização" required />
                            </v-col>
                            <v-col cols="2">                                                                                       
                                <v-text-field
                                    v-model="insercao.aquisicao"                                                                    
                                    prepend-icon="event"                                    
                                    label="Aquisição"
                                    v-mask="['##/##/####']"                                  
                                ></v-text-field>                                                 
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col cols="2">
                                <v-combobox v-model="insercao.tipo" :items="tipos" item-text="tipo" item-value="tipo" label="Tipo" required />
                            </v-col>
                            <v-col cols="3">
                                <v-combobox v-model="insercao.marca" :items="marcas" item-text="marca" item-value="marca" label="Marca"></v-combobox>
                            </v-col>
                            <v-col cols="4">
                                <v-combobox v-model="insercao.modelo" :items="modelos" item-text="modelo" item-value="modelo" label="Modelo"></v-combobox>
                            </v-col>
                            <v-col cols="3">
                                <v-select label="Situação" v-model="insercao.situacao" :items="insercao.situacaoItems"></v-select>
                            </v-col>                            
                        </v-row>
                        <v-row v-if="['Notebook','Desktop','Flat PC','Tablet','Celular','Netbook'].includes(insercao.tipo) || (insercao.tipo && ['Notebook','Desktop','Flat PC','Tablet','Celular','Netbook'].includes(insercao.tipo.tipo))">
                            <v-col cols="1">
                                <v-text-field suffix="GB" class="align-right" v-model="insercao.ram" label="Ram" required />
                            </v-col>
                            <v-col cols="4">
                                <v-text-field v-model="insercao.processador" label="Processador" required />
                            </v-col>
                            <v-col cols="2">
                                <v-text-field v-model="insercao.hd" label="HD" required />
                            </v-col>
                            <v-col cols="1">
                                <v-checkbox v-model="insercao.ssd" label="SSD" required true-value="S" false-value="N"/>
                            </v-col>
                            <v-col cols="4">
                                <v-text-field v-model="insercao.sisop" label="Sistema Operacional" required />
                            </v-col>
                        </v-row>   
                        <v-row>
                            <v-spacer></v-spacer>
                            <v-btn color="secondary" dark @click="insercao.popup = false; opedit = false">Cancelar</v-btn>    
                            <v-btn color="secondary" class="mx-2" dark @click="insereAtivo(); opedit = false; insercao.popup = false">Salvar</v-btn>    
                        </v-row>                     
                    </v-container>     
                </v-card-text>
            </v-card>
        </v-dialog>                                                                                          
        <v-row>
            <v-col>
                <base-card>                    
                    <v-toolbar elevation="0" dense>
                        <span class="headline">Tabela de Ativos</span>
                        <json-excel
                            :data="tabela.dados">
                            <v-btn icon color="blue">
                                <v-icon>mdi-download</v-icon>
                            </v-btn>
                        </json-excel>
                        <v-btn color="secondary" @click="abrirEdicao">
                            <v-icon left>mdi-plus</v-icon> Inserir Novo
                        </v-btn>
                        <v-btn class="mx-3" :disabled="tabela.selecionados.length == 0" color="secondary" @click="imprimeTermo">
                            <v-icon left>mdi-printer</v-icon> Imprimir Termos
                        </v-btn>
                        <v-spacer></v-spacer>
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
                    </v-toolbar>                   
                    <v-data-table 
                        show-select                        
                        :headers="tabela.headers" 
                        :items="tabela.dados" 
                        :search="tabela.search" 
                        :loading="tabela.loading"
                        v-model="tabela.selecionados"
                        item-key="idativo"                        
                        >
                        <template v-slot:[`item.action`]={item}>
                            <div style="display:flex">
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" @click="abrirEdicao(item)">
                                            <v-icon color="blue">mdi-pencil</v-icon>      
                                        </v-btn>
                                    </template>
                                    <span class="caption">Editar</span>
                                </v-tooltip>
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" @click="duplicar(item)">
                                            <v-icon color="purple">mdi-share-all</v-icon> 
                                        </v-btn>
                                    </template>
                                    <span class="caption">Duplicar</span>
                                </v-tooltip>
                                <v-tooltip bottom>
                                    <template v-slot:activator="{ on }">
                                        <v-btn icon v-on="on" @click="deletaAtivo(item.idativo)">
                                            <v-icon color="red">mdi-delete</v-icon>      
                                        </v-btn>
                                    </template>
                                    <span class="caption">Deletar</span>
                                </v-tooltip>          
                            </div>                                                                                    
                        </template>  
                        <template v-slot:[`item.ram`]={item}>
                            {{templateRam(item)}}    
                        </template>                                              
                    </v-data-table>  
                </base-card>  
            </v-col>
        </v-row>                                              
    </v-container>
</template>

<style scoped>
    .align-right >>> input{ 
        text-align:right
    }
</style>

<script>
import Service from '@/services/TIService'
import UserService from '@/services/PermissoesService'
import BaseCard from '@/components/BaseCard'
import JsonExcel from 'vue-json-excel'

export default {
    name: 'CadastroAtivos',
    components: {       
        BaseCard,
        JsonExcel
    },
    data() {
        return {  
            opedit: false,
            idativo: '',
            menu: false,
            usuarios: [],
            modelos: [],
            marcas: [],
            tipos: [],
            insercao:{                
                popup: false,
                tipo: '',
                patrimonio:'',
                usuario:'',
                colaborador:'',
                localizacao:'',                
                aquisicao: '',
                marca:'',
                modelo:'',
                situacao:'',
                ram:'',
                processador:'',
                hd:'',
                ssd:'',
                sisop:'',
                tipoItems: [
                    {value:'Notebook', text:'Notebook'},
                    {value:'Desktop', text:'Desktop'},
                    {value:'Flat PC', text:'Flat PC'},
                    {value:'Tablet', text:'Tablet'},
                    {value:'Monitor', text:'Monitor'},
                ],
                situacaoItems: [
                    {value:'Ativo', text:'Ativo'},
                    {value:'Inativo', text:'Inativo'},
                    {value:'Danificado', text:'Danificado'},
                ]

            },
            tabela:{
                selecionados: [],
                search: '',
                dados:[],
                headers:[
                    {
                        text: "Patrimônio",
                        align: "left",
                        sortable: true,
                        value: "patrimonio"                        
                    },
                    {
                        text: "Tipo",
                        align: "left",
                        sortable: true,
                        value: "tipo"                        
                    },
                    {
                        text: "Marca",
                        align: "left",
                        sortable: true,
                        value: "marca"                        
                    },
                    {
                        text: "Modelo",
                        align: "left",
                        sortable: true,
                        value: "modelo"                        
                    },
                    {
                        text: "Windows",
                        align: "left",
                        sortable: true,
                        value: "sisop"                        
                    },
                    {
                        text: "Ram",
                        align: "center",
                        sortable: true,
                        value: "ram"                        
                    },
                    {
                        text: "Processador",
                        align: "left",
                        sortable: true,
                        value: "processador"                        
                    },
                    {
                        text: "Usuário",
                        align: "center",
                        sortable: true,
                        value: "usuario"                        
                    },
                    {
                        text: "Colaborador",
                        align: "left",
                        sortable: true,
                        value: "colaborador"                        
                    },
                    {
                        text: "Localização",
                        align: "left",
                        sortable: true,
                        value: "localizacao"                        
                    },
                    {
                        text: "Situação",
                        align: "center",
                        sortable: true,
                        value: "situacao"                        
                    },
                    {
                        text: "Ações",
                        align: "center",
                        sortable: false,
                        value: "action"                        
                    }
                ],
                loading:false,
            }      
        }
    },
    mounted() {    
        this.buscaAtivos()  
        this.buscaUsuarios()   
        this.buscaMarcas()                    
        this.buscaModelos()    
        this.buscaTipos()              
    },
    methods:{
        buscaMarcas(){
            Service.getMarcas().then(res=>{
                this.marcas = res.data.dados
            })
        },
        buscaModelos(){
            Service.getModelos().then(res=>{
                this.modelos = res.data.dados
            })
        },
        buscaUsuarios(){
            UserService.getUsuarios().then(res=>{
                this.usuarios = res.data.dados
            })        
        },
        buscaTipos(){
            Service.getTipos().then(res=>{
                this.tipos = res.data.dados
            })      
        },
        buscaAtivos(){
            this.tabela.loading = true
            Service.getAtivos().then(res=>{
                if(!res.data.erro){
                    this.tabela.dados = res.data.dados
                    this.tabela.loading = false
                }
            })
        },
        duplicar(event){
            this.idativo = ''
            this.insercao.patrimonio = ''
            this.insercao.usuario = ''
            this.insercao.colaborador = ''
            this.insercao.tipo = event.tipo                        
            this.insercao.localizacao = event.localizacao
            this.insercao.aquisicao = new Date().toLocaleDateString()
            this.insercao.marca = event.marca
            this.insercao.modelo = event.modelo
            this.insercao.situacao = event.situacao
            this.insercao.ram = event.ram
            this.insercao.processador = event.processador
            this.insercao.hd = event.hd
            this.insercao.ssd = event.ssd
            this.insercao.sisop = event.sisop            
            this.insercao.popup = true
        },
        templateRam(item){
            let retorno = item.ram == '' || item.ram == null ? '' : item.ram + 'GB'
            return retorno
        },
        imprimeTermo(){
            let html = ''
            let separados = {}
            let lastUser = '', colaborador = ''
            for(let item of this.tabela.selecionados){
                if(!separados[item.usuario]) separados[item.usuario] = []
                separados[item.usuario].push(item)                
            }            
            separados = Object.entries(separados)
            for(let usuario of separados){
                html += `
                <div style="font-family:Calibri; text-align:justify; font-size:15px; margin:10px; page-break-before: always">
                    <p style="font-size:20px; text-align:center"><b>TERMO DE COMPROMISSO PARA EMPRÉSTIMO DE EQUIPAMENTO E OBJETOS</b></p>
                    <p>Recebi da empresa: <b>MEDILAR PRODUTOS MÉDICO HOSPITALARES</b>, CNPJ nº <b>07.752.236-0001/23</b>, os equipamentos especificados neste termo de responsabilidade, os quais foram a mim disponibilizados como ferramentas de trabalho de uso exclusivo. Comprometo-me a mantê-los em perfeito estado de conservação, ficando ciente de que:</p>
                    <p>1 - Se o equipamento for danificado ou inutilizado por emprego inadequado, mau uso, negligência ou extravio, a empresa me fornecerá novo equipamento e cobrará o valor de um equipamento da mesma marca ou equivalente ao da praça.</p>
                    <p>2 - Em caso de dano, inutilização ou extravio do equipamento deverei comunicar imediatamente ao setor competente.</p>
                    <p>3 - Telefone/Linha de Plano Empresarial serão utilizados exclusivamente para assuntos relacionados à empresa para ligações Celular -> Celular e Celular -> Fixo.</p>
                    <p>4 - Terminando os serviços ou no caso de rescisão do contrato de trabalho, devolverei o equipamento completo e em perfeito estado de conservação, considerando-se o tempo do uso do mesmo, ao setor competente.</p>
                    <p>5 - Estando os equipamentos em minha posse, estarei sujeito a inspeções sem prévio aviso.</p>     
                    <p>Equipamentos:</p>
                    <div style="display:flex;justify-content:center; text-align:center; align-content:center; justify-items:center">                    
                        <table style="border: 1px solid black; width:70%; text-align:center; border-collapse:collapse">
                            <thead>
                                <th style="border: 1px solid black;">Tipo</th>
                                <th style="border: 1px solid black;">Marca</th>
                                <th style="border: 1px solid black;">Modelo</th>
                                <th style="border: 1px solid black;">Patrimônio</th>
                                <th style="border: 1px solid black;">Localização</th>
                            </thead>
                            <tbody>
                `           
                for(let ativo of usuario[1]){
                    html += `
                        <tr>
                            <td style="border: 1px solid black;">${ativo.tipo}</td>
                            <td style="border: 1px solid black;">${ativo.marca}</td>
                            <td style="border: 1px solid black;">${ativo.modelo}</td>
                            <td style="border: 1px solid black;">${ativo.patrimonio || ''}</td>
                            <td style="border: 1px solid black;">${ativo.localizacao}</td>
                        </tr>                                                                         
                    `
                    colaborador = ativo.colaborador
                }
                html += `
                            </tbody>
                        </table> 
                    </div>
                    <div style="text-align:center">
                        <br><br><br>            
                        <p>Vera Cruz, ${new Date().toLocaleDateString()}</p>       
                        <p>_____________________________________________________</p>         
                        <p>${colaborador}</p>             
                    </div>
                </div> 
                `                          
            }          
            let WinPrint = window.open('', '', 'left=0,top=0,width=0,height=0,toolbar=0,scrollbars=0,status=0,titlebar=0')
            WinPrint.document.write(html)
            WinPrint.document.close()
            WinPrint.focus()
            WinPrint.print()
            WinPrint.close()  
        },
        insereAtivo(){            
            let varMarca = typeof(this.insercao.marca) == 'object' ? this.insercao.marca.marca : this.insercao.marca
            let varModelo = typeof(this.insercao.modelo) == 'object' ? this.insercao.modelo.modelo : this.insercao.modelo
            let varTipo = typeof(this.insercao.tipo) == 'object' ? this.insercao.tipo.tipo : this.insercao.tipo
            if(this.opedit == false){
                Service.newAtivo({
                    tipo: varTipo,
                    patrimonio: this.insercao.patrimonio,
                    usuario: this.insercao.usuario.username,
                    colaborador: this.insercao.colaborador,
                    localizacao: this.insercao.localizacao,                    
                    aquisicao: this.insercao.aquisicao,
                    marca: varMarca,
                    modelo: varModelo,
                    situacao: this.insercao.situacao,
                    ram: this.insercao.ram,
                    processador: this.insercao.processador,
                    hd: this.insercao.hd,
                    ssd: this.insercao.ssd,
                    sisop: this.insercao.sisop,
                }).then(()=>{
                    this.buscaAtivos()
                    this.buscaMarcas()
                    this.buscaModelos()
                    this.buscaTipos()
                })
            }else{
                Service.editAtivo(this.idativo, {
                    tipo: varTipo,
                    patrimonio: this.insercao.patrimonio,
                    usuario: this.insercao.usuario.username,
                    colaborador: this.insercao.colaborador,
                    localizacao: this.insercao.localizacao,
                    aquisicao: this.insercao.aquisicao,
                    marca: varMarca,
                    modelo: varModelo,
                    situacao: this.insercao.situacao,
                    ram: this.insercao.ram,
                    processador: this.insercao.processador,
                    hd: this.insercao.hd,
                    ssd: this.insercao.ssd,
                    sisop: this.insercao.sisop,
                }).then(()=>{
                    this.buscaAtivos()
                    this.buscaMarcas()
                    this.buscaModelos()
                    this.buscaTipos()
                })
            }            
        },
        abrirEdicao(event){            
            if(event.idativo){
                this.opedit = true
                this.idativo = event.idativo
                this.insercao.tipo = event.tipo
                this.insercao.patrimonio = event.patrimonio
                this.insercao.usuario = event.usuario
                this.insercao.colaborador = event.colaborador
                this.insercao.localizacao = event.localizacao
                this.insercao.aquisicao = event.aquisicao
                this.insercao.marca = event.marca
                this.insercao.modelo = event.modelo
                this.insercao.situacao = event.situacao
                this.insercao.ram = event.ram
                this.insercao.processador = event.processador
                this.insercao.hd = event.hd
                this.insercao.ssd = event.ssd
                this.insercao.sisop = event.sisop
            }else{
                this.idativo = ''
                this.insercao.tipo = ''
                this.insercao.patrimonio = ''
                this.insercao.usuario = ''
                this.insercao.colaborador = ''
                this.insercao.localizacao = ''
                this.insercao.aquisicao = new Date().toLocaleDateString()
                this.insercao.marca = ''
                this.insercao.modelo = ''
                this.insercao.situacao = ''
                this.insercao.ram = ''
                this.insercao.processador = ''
                this.insercao.hd = ''
                this.insercao.ssd = ''
                this.insercao.sisop = ''
            }            
            this.insercao.popup = true
        },
        deletaAtivo(id){            
            if(confirm("Deseja realmente deletar?")){
                Service.deleteAtivo(id).then(()=>{
                    this.buscaAtivos()
                })
            }                     
        }
        
    }
}
</script>

