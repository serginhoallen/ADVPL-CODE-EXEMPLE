<template>
    <v-container id="container" fluid>
        <v-card min-height="140px" shaped v-if="cliente.R_E_C_N_O_ == ''">
            <v-container fluid>
                <v-form ref="formFiltros">
                <v-row justify="center" align="center">
                    <v-col cols="3">
                        <v-text-field
                            append-icon="mdi-id-card"
                            label="CNPJ"
                            v-model="filtros.A1_CGC"
                            @keyup.enter="filtraCliente()"
                        ></v-text-field>
                    </v-col>
                    <v-col cols="5">
                        <v-text-field
                            append-icon="mdi-briefcase-account"
                            label="Nome"
                            v-model="filtros.A1_NOME"
                            @keyup.enter="filtraCliente()"
                        ></v-text-field>
                    </v-col>
                    <v-col cols="2">
                        <v-text-field
                            append-icon="mdi-counter"
                            label="Código"
                            v-model="filtros.A1_COD"
                            @keyup.enter="filtraCliente()"
                        ></v-text-field>
                    </v-col>
                    <v-col cols="2">
                        <v-btn x-large @click="filtraCliente" text><v-icon color="secondary" left>mdi-magnify</v-icon>Pesquisar Cliente</v-btn>
                    </v-col>
                </v-row>
                </v-form>
            </v-container>
        </v-card>
        <v-card shaped v-if="(cliente.R_E_C_N_O_ == '' && clientes.dados.length > 0) || clientes.loading == true" class="my-4">
            <v-container fluid>
                <v-row>
                    <v-col class="listaClientes">
                        <v-data-table
                            dense
                            :loading="clientes.loading"
                            :headers="clientes.headers"
                            :items="clientes.dados"
                            @click:row="openSacs"
                        >
                            <template v-slot:[`item.actions`]="{item}">
                                <v-btn target="_blank" :to="{name: 'Cliente', params:{id:item.R_E_C_N_O_}}" icon><v-icon color="cyan">mdi-card-account-details</v-icon></v-btn>
                                <v-btn @click="navigateConsultas(item.R_E_C_N_O_)" icon>
                                    <v-icon color="orange">mdi-magnify</v-icon>
                                </v-btn>
                            </template>
                            <template v-slot:[`item.A1_COD`]="{item}">
                                {{item.A1_COD + ' - ' + item.A1_LOJA}}
                            </template>
                            <template v-slot:[`item.vendedor`]="{item}">
                                {{item.vendedor == null ? '' : item.vendedor.A3_NOME}}
                            </template>
                        </v-data-table>
                    </v-col>
                </v-row>
            </v-container>
        </v-card>
        <v-card shaped v-if="cliente.R_E_C_N_O_ != ''">
            <v-container fluid>
                <v-row>
                    <v-col cols="4">
                        <div class="t-label">Cliente  </div>
                        <div class="t-text">
                            <v-btn style="margin-top:-5px;" target="_blank" :to="{name: 'Cliente', params:{id:cliente.R_E_C_N_O_}}" icon>
                                <v-icon color="cyan">mdi-card-account-details</v-icon>
                            </v-btn>
                            {{cliente.A1_NOME}}
                        </div>
                    </v-col>
                    <v-col cols="2">
                        <div class="t-label">Cód Loja</div>
                        <div class="t-text" v-text="cliente.A1_COD + ' - ' + cliente.A1_LOJA"></div>
                    </v-col>
                    <v-col cols="2">
                        <div class="t-label">CNPJ</div>
                        <div class="t-text" v-text="cliente.A1_CGC"></div>
                    </v-col>
                    <v-col cols="2">
                        <div class="t-label">Vendedor</div>
                        <div class="t-text" v-text="cliente.vendedor == null ? '' : cliente.vendedor.A3_NOME"></div>
                    </v-col>
                     <v-col cols="2">
                        <v-btn color="secondary" @click="fechaCliente"><v-icon left>mdi-keyboard-backspace</v-icon>Voltar para Lista</v-btn>
                    </v-col>
                </v-row>
            </v-container>
        </v-card>
        <v-card shaped v-if="cliente.R_E_C_N_O_ != ''"  class="my-4">
             <v-toolbar flat height="120px">
                <span class="headline">SACs</span>
                <v-spacer></v-spacer>
                <v-select
                    multiple
                    :items="['Novo', 'Aguardando Tarefa', 'Aguardando Encerramento', 'Encerrado']"
                    @change="buscaSacs"
                    v-model="filtros.status"
                    label="Filtrar Status"
                    style="max-width:350px"
                    class="mr-3"
                >
                </v-select>
                <v-text-field
                    v-model="sacs.search"
                    append-icon="mdi-magnify"
                    style="max-width:250px"
                    label="Buscar SACs"
                    class="search mr-6"
                />
                <v-btn color="secondary" :to="{name: 'Abrir SAC', query:{cliente:cliente.A1_COD, loja: cliente.A1_LOJA}}"><v-icon left>mdi-plus</v-icon>Registrar Novo</v-btn>
            </v-toolbar>
            <v-container fluid>
                <v-row>
                    <v-col>
                        <v-data-table
                            dense
                            no-data-text="Sem SACs registrados para este cliente."
                            :loading="sacs.loading"
                            :headers="sacs.headers"
                            :items="sacs.dados"
                            :search="sacs.search"
                        >
                            <template v-slot:[`item.created_at`]="{item}">
                                {{new Date(item.created_at).toLocaleDateString()}}
                            </template>
                            <template v-slot:[`item.actions`]="{item}">
                                <v-btn small icon :to="{name: 'Editar SAC', params:{id:item.idsac}}" :disabled="item.status == 'Encerrado'">
                                    <v-icon color="blue">mdi-pencil</v-icon>
                                </v-btn>
                                <v-btn small icon @click="deletaSac(item.idsac)">
                                    <v-icon color="red" >mdi-delete</v-icon>
                                </v-btn>
                                <v-btn small icon >
                                    <v-icon color="orange" :disabled="item.status != 'Encerrado'" @click="confirmSac = item; showReabertura = true">mdi-replay</v-icon>
                                </v-btn>
                            </template>
                            <template v-slot:[`item.status`]="{item}">
                                <div :style="corStatus(item.status)">{{item.status}}</div>
                            </template>
                        </v-data-table>
                    </v-col>
                </v-row>
            </v-container>
        </v-card>
        <confirm-dialog v-model="showReabertura" @result="reabrir($event)">
            <br>
            <h3>Tem certeza que deseja reabrir o SAC?</h3>
            <br>
        </confirm-dialog>
    </v-container>
</template>

<script>
import Service from '@/services/SacService'
import ClienteService from '@/services/CRMService'
import notify from 'devextreme/ui/notify'
import ConfirmDialog from '@/components/Shared/ConfirmDialog'

export default {
    name: 'ConsultaSac',
    components: {
        ConfirmDialog
    },
    data() {
        return {
            filtros: {
                A1_CGC: "",
                A1_NOME: "",
                A1_COD: "",
                status: []
            },
            cliente: {
                R_E_C_N_O_:""
            },
            sacs: {
                dados: [],
                search: "",
                loading: false,
                headers: [
                    {
                        text:'Protocolo',
                        value:'idsac',
                        sortable: true,
                        align:"center"
                    },
                    {
                        text:'Descrição',
                        value:'labels.descricao',
                        sortable: true
                    },
                    {
                        text:'Motivo',
                        value:'labels.motivo',
                        sortable: true
                    },
                    {
                        text:'Origem',
                        value:'labels.origem',
                        sortable: true
                    },
                    {
                        text:'Data Abertura',
                        value:'created_at',
                        sortable: true
                    },
                    {
                        text:'Usuário',
                        value:'usuario.nome',
                        sortable: true
                    },
                    {
                        text:'Contato',
                        value:'contato.U5_CONTAT',
                        sortable: true
                    },
                    {
                        text:'Status',
                        value:'status',
                        sortable: true
                    },
                    {
                        text:'Ações',
                        value:'actions',
                        sortable: false,
                        align:'center'
                    }
                ]
            },
            clientes: {
                loading:false,
                dados: [],
                headers: [
                    {
                        text:'Código',
                        value:'A1_COD',
                        sortable: true,
                        align:"center"
                    },
                    {
                        text:'CNPJ',
                        value:'A1_CGC',
                        sortable: true
                    },
                    {
                        text:'Nome',
                        value:'A1_NOME',
                        sortable: true
                    },
                    {
                        text:'Estado',
                        value:'A1_EST',
                        sortable: true
                    },
                    {
                        text:'Município',
                        value:'A1_MUN',
                        sortable: true
                    },
                    {
                        text:'Vendedor',
                        value:'vendedor',
                        sortable: true
                    },
                    {
                        text:'Ações',
                        value:'actions',
                        sortable: false
                    }
                ]
            },
            showReabertura: false,
            confirmSac: {}
        }
    },
    mounted() {
    },
    methods:{
        corStatus(status){
            let cor = 'color:red'
            switch (status){
                case 'Encerrado':
                    cor = "color:green"
                break;
                case 'Aguardando Tarefa':
                    cor = "color:#e67402"
                break;
                case 'Aguardando Encerramento':
                    cor = "color:blue"
                break;
            }
            return cor
        },
        navigateConsultas(id){
            window.open('http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + id)
        },
        filtraCliente(){
            if(this.filtros.A1_CGC == '' && this.filtros.A1_NOME == '' && this.filtros.A1_COD == ''){
                return notify({message:"Preencha pelo menos um dos campos!", position:{my:"top", at:"top", of:"#container"}, closeOnClick:true}, "error", 5000)
            }
            this.clientes.loading = true
            delete this.filtros.status
            ClienteService.getClientesProtheus(this.filtros).then(res=>{
                if(res.data.dados.length == 0) notify({message:"Não foram encontrados registros para esse filtro!", position:{my:"top", at:"top", of:"#container"}, closeOnClick:true}, "error", 5000)
                if(res.data.dados.length === 1){
                    this.openSacs(res.data.dados[0])
                }
                this.clientes.dados = res.data.dados
            }).finally(() => {
                this.clientes.loading = false
            })
        },
        openSacs(e){
            this.cliente = e
            this.buscaSacs()
        },
        fechaCliente(){
            this.cliente.R_E_C_N_O_ = ""
            ClienteService.getClientesProtheus(this.filtros).then(res=>{
                this.clientes.dados = res.data.dados
                this.clientes.loading = false
            })
        },
        buscaSacs(){
            this.sacs.loading = true
            Service.getSacs(this.cliente.R_E_C_N_O_, this.filtros.status || []).then(res=>{
                this.sacs.dados = res.data.dados
            }).finally(() => {
                this.sacs.loading = false
            })
        },
        deletaSac(id){
            if(confirm("Deseja realmente excluir este SAC?")){
                Service.deleteSac(id).then(res=>{
                    notify({message:"SAC " + id + " excluído com sucesso!", position:{my:"top", at:"top", of:"#container"}, closeOnClick:true}, "success", 5000)
                    this.buscaSacs()
                })
            }
        },

        reabrir(event) {
            if (!event) return
            Service.reabrirSac(this.confirmSac.idsac).finally(() => {
                this.buscaSacs()
            })
        }
    }
}
</script>

<style scoped>
    .listaClientes .v-data-table >>> tr:hover{
        cursor: pointer
    }
    .t-label{
        opacity: 70%;
        font-size: 12px
    }
    .t-text {
        font-size:17px
    }
</style>
