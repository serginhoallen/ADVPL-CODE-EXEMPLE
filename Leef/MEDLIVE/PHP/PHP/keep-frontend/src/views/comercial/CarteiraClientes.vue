
    <template>
        <v-container fluid>
            <v-row>
                <v-col>
                    <dx-data-grid
                        ref="gridCarteira"
                        :data-source="dataSource"
                        :show-borders="true"
                        :allow-column-resizing="true"
                        :allow-column-reordering="true"
                        :repaint-changes-only="true"
                        :word-wrap-enabled="true"
                        :column-auto-width="true"
                        height="84vh"
                        :remote-operations="true"
                        :rowAlternationEnabled="true"
                    >
                        <dx-scrolling column-rendering-mode="virtual" mode="select"/>
                        <dx-column-chooser :enabled="true"/>
                        <dx-header-filter :visible="showFilterRow" />
                        <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />
                        <dx-filter-row :visible="true" />
                        <dx-column
                            data-field="CODIGO"
                            caption="Cod Loja"
                            :calculate-display-value="(e)=>{ return `${e.CODIGO} - ${e.LOJA}` }"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            data-field="NOME"
                            caption="Nome"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="left"
                        />
                        <dx-column
                            data-field="CONTATO"
                            caption="Contato"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            data-field="CODVENDEDOR"
                            caption="Cód Vendedor"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            data-field="VENDEDOR"
                            caption="Vendedor"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            data-field="VENDEDOR2"
                            caption="Vendedor Ext"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            data-field="CODSEGMENTO"
                            caption="Segmento"
                            data-type="string"
                            :calculate-display-value="itemCodSeg"
                            :calculate-filter-expression="filtraSegmento"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            data-field="CIDADE"
                            caption="Município"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            data-field="ESTADO"
                            caption="Estado"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            data-field="SITUACAO"
                            caption="Situação"
                            data-type="string"
                            :allow-header-filtering="true"
                            :allow-filtering="true"
                            alignment="center"
                            cell-template="situacao"
                        />
                        <dx-column
                            data-field="TELEFONE"
                            caption="Telefone"
                            data-type="string"
                            :allow-header-filtering="false"
                            :allow-filtering="true"
                            alignment="center"
                        />
                        <dx-column
                            v-if="vendedor"
                            data-field="PERC_FATURAMENTO"
                            caption="Resultado (%)"
                            data-type="number"
                            format="0.##"
                            :allow-header-filtering="false"
                            :allow-filtering="false"
                            cell-template="status-resultado"
                        />
                        <dx-column
                            v-if="vendedor"
                            data-field="DIAS_SEM_COMPRA"
                            caption="Dias Sem Compra"
                            data-type="number"
                            :allow-header-filtering="false"
                            :allow-filtering="false"
                        />
                        <dx-column
                            cell-template="actions"
                            caption="Ações"
                            data-field="R_E_C_N_O_"
                            :allow-header-filtering="false"
                            :allow-filtering="false"
                            alignment="center"
                        />
                        <dx-paging :page-size="30" />
                        <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />

                        <template #actions="{ data }">
                            <div style="display:flex">
                                <v-btn icon x-small @click="openInteracao(data)">
                                    <v-icon color="cyan">mdi-account-convert</v-icon>
                                </v-btn>
                                <v-btn x-small icon @click="call(data.data.TELEFONE)">
                                    <v-icon color="green">mdi-phone</v-icon>
                                </v-btn>
                                <v-btn x-small icon target="_blank" :href="'http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + data.data.R_E_C_N_O_"  >
                                    <v-icon color="orange">mdi-open-in-new</v-icon>
                                </v-btn>
                                <v-btn x-small icon target="_blank" :to="'/comercial/cliente/' + data.data.R_E_C_N_O_"  >
                                    <v-icon color="blue">mdi-card-account-details</v-icon>
                                </v-btn>
                             </div>
                        </template>

                        <template #status-resultado="{ data }">
                            <div>
                                <div v-if="Number(data.data.PERC_FATURAMENTO) < 0" style="color: red; font-weight: bold;">{{ Number(data.data.PERC_FATURAMENTO).toFixed(2) }}</div>
                                <div v-else style="color: green; font-weight: bold;">{{ Number(data.data.PERC_FATURAMENTO).toFixed(2) }}</div>
                            </div>
                        </template>
                        <template #situacao="{ data }">
                            <div>
                                <div v-if="data.data.SITUACAO == 'Ativo'" style="color: green; font-weight: bold;">{{ data.data.SITUACAO }}</div>
                                <div v-else-if="data.data.SITUACAO == 'Inativando'" style="color: orange; font-weight: bold;">{{ data.data.SITUACAO }}</div>
                                <div v-else-if="data.data.SITUACAO == 'Inativo'" style="color: red; font-weight: bold;">{{ data.data.SITUACAO }}</div>
                                <div v-else-if="data.data.SITUACAO == 'Bloqueado'" style="color: gray; font-weight: bold;">{{ data.data.SITUACAO }}</div>
                                <div v-else-if="data.data.SITUACAO == 'Cadastrado'" style="color: blue; font-weight: bold;">{{ data.data.SITUACAO }}</div>
                                <div v-else style="font-weight: bold;">{{ data.data.SITUACAO }}</div>
                            </div>
                        </template>
                    </dx-data-grid>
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
                </v-col>
            </v-row>
            <v-dialog v-model="interacoes.dialog" max-width="900px" persistent>
                <v-card :loading="interacoes.loading">
                    <v-card-title>
                        <span class="headline">Interações</span>
                        <v-btn color="secondary" @click="cadastroInteracao(false)"><v-icon color="white">mdi-plus</v-icon></v-btn>
                    </v-card-title>
                    <v-card-text>
                        <v-simple-table dense>
                            <template v-slot:default>
                                <thead>
                                    <tr>
                                        <th class="text-left">Descrição</th>
                                        <th class="text-left">Status</th>
                                        <th class="text-left">Ação</th>
                                        <th class="text-left">Data</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr @click="cadastroInteracao(true, item)" v-for="item in interacoes.dados" :key="item.idinteracao">
                                        <td>{{ item.descricao }}</td>
                                        <td>{{ interacoes.situacoes.get(item.status) }}</td>
                                        <td>{{ interacoes.acoes.get(item.acao) }}</td>
                                        <td>{{ new Date(item.updated_at).toLocaleDateString() }}</td>
                                    </tr>
                                </tbody>
                            </template>
                        </v-simple-table>
                    </v-card-text>
                    <v-card-actions>
                        <v-spacer></v-spacer>
                        <v-btn color="secondary" text @click="limpaInteracoes">Fechar</v-btn>
                    </v-card-actions>
                </v-card>
            </v-dialog>
            <v-dialog v-model="popup.dialog" max-width="1024px" :loading="popup.loading" persistent>
                <v-form ref="form">
                <v-card>
                    <v-card-title>
                        <span class="headline">Cadastro Interação</span>
                        <v-spacer></v-spacer>
                    </v-card-title>
                    <v-card-text>
                        <v-container>
                            <v-row>
                                <v-col cols="12">
                                    <v-textarea v-model="popup.descricao" outlined label="Descrição" :counter="250"></v-textarea>
                                </v-col>
                            </v-row>
                            <v-row align="center" justify="center">
                                <v-col cols="4">
                                        <v-select
                                        :items="popup.situacoes"
                                        label="Situação"
                                        v-model="popup.situacao"
                                        flat
                                    ></v-select>
                                </v-col>
                                <v-col cols="4">
                                    <v-select
                                        :disabled="popup.op == true"
                                        :items="[{value:'P', text:'Solicitação de Preço'}, {value:'C', text:'Contato'}]"
                                        label="Ação"
                                        @input="acaoAtiva"
                                        v-model="popup.acao"
                                    ></v-select>
                                </v-col>
                            </v-row>
                            <hr style="width:100%">
                            <div v-if="popup.acao == 'P' && popup.op == false">
                                <v-row align="center" justify="center">
                                    <v-col cols="8">
                                        <v-autocomplete
                                        label="Fornecedor"
                                        v-model="popup.idfornecedor"
                                        :items="popup.fornecedores"
                                        :item-text="forntext"
                                        item-value="idfabricante"
                                        @change="buscaProdutos"
                                        clearable
                                        :disabled="produtos.length > 0"
                                        >
                                        </v-autocomplete>
                                    </v-col>
                                    <v-col cols="3" v-if="popup.idfornecedor != '' && popup.idfornecedor != undefined">
                                        <v-btn
                                            color="primary"
                                            text
                                            @click="addProd"
                                        >
                                            <v-icon>mdi-plus</v-icon>Adicionar Produto
                                        </v-btn>
                                    </v-col>
                                </v-row>
                                <v-row v-for="(produto, i) in produtos" :key="i" dense align="center">
                                    <v-col cols="5">
                                        <v-autocomplete
                                            :rules="[(v) => !!v || 'Produto não pode ser vazio!']"
                                            label="Produto"
                                            :items="popup.produtos"
                                            :disabled="popup.idfornecedor == ''"
                                            :item-text="prodtext"
                                            item-value="idproduto"
                                            v-model="produtos[i].idproduto"
                                            :loading="produtos[i].loading"
                                        >
                                        </v-autocomplete>
                                    </v-col>
                                    <v-col cols="3">
                                        <v-text-field v-model="produtos[i].observacao" label="Observação"></v-text-field>
                                    </v-col>
                                    <v-col cols="1">
                                        <v-text-field v-model="produtos[i].quantidade" @change="calculaTotal(i)" label="Qtd"></v-text-field>
                                    </v-col>
                                    <v-col cols="2">
                                        <h2>Preço:</h2><money v-model="produtos[i].preco" @blur.native="calculaTotal(i)" :value="produtos[i].preco" style="font-size:17px; width:120px"></money>
                                    </v-col>
                                    <v-col cols="1">
                                        <v-btn icon color="red" @click="removeProd(i)"><v-icon>mdi-close</v-icon></v-btn>
                                    </v-col>
                                    <div style="display:flex; align-items:baseline">
                                        <v-select
                                            :items="[
                                                {value:1, text:'Padrão'},
                                                {value:3, text:'3 meses'},
                                                {value:6, text:'6 meses'},
                                                {value:12, text:'12 meses'},
                                            ]"
                                            @change="calculaTotal(i)"
                                            label="Cotação"
                                            v-model="produtos[i].cotacao"
                                        ></v-select>
                                        <v-text-field class="mx-3" v-model="produtos[i].duracao" label="Duração"></v-text-field>
                                        <h2>Total:</h2><money readonly v-model="produtos[i].preco_total" :value="produtos[i].preco_total" style="font-size:17px; width:120px; height:30px"></money>
                                    </div>
                                </v-row>
                            </div>

                            <div v-if="popup.op == true && popup.acao == 'P'">
                                <v-row align="center" justify="center">
                                    <v-col cols="8">
                                        <v-select
                                        label="Fornecedor"
                                        v-model="popup.idfornecedor"
                                        :items="popup.fornecedores"
                                        :item-text="forntext"
                                        item-value="idfabricante"
                                        @change="buscaProdutos"
                                        clearable
                                        :disabled="produtos.length > 0"
                                        >
                                        </v-select>
                                    </v-col>
                                </v-row>
                                <v-row class="pa-2 mb-1" v-for="(produto, i) in produtos" :key="i" dense align="center"
                                    style="border-width:1px !important;
                                           border-radius:4px !important;
                                           border-color:lightgrey !important;
                                           border-style:solid !important">
                                    <v-col cols="5">
                                        <v-select
                                            label="Produto"
                                            disabled
                                            :items="popup.produtos"
                                            :item-text="prodtext"
                                            item-value="idproduto"
                                            :value="parseInt(produtos[i].idproduto)"
                                        ></v-select>
                                    </v-col>
                                    <v-col cols="3">
                                        <v-text-field disabled :value="produtos[i].observacao" label="Observação"></v-text-field>
                                    </v-col>
                                    <v-col cols="1">
                                        <v-text-field disabled :value="produtos[i].quantidade" label="Qtd"></v-text-field>
                                    </v-col>
                                    <v-col cols="1">
                                        <v-text-field disabled :value="new Number(produtos[i].preco).toLocaleString()" label="Preço"></v-text-field>
                                    </v-col>
                                    <v-col cols="1"></v-col>
                                    <v-col cols="2">
                                        <v-select
                                            :rules="[(v) => !!v || 'Campo obrigatório!']"
                                            v-model="produtos[i].cotacao_ganha"
                                            :items="[{value:'S', text:'Sim'}, {value:'N', text:'Não'}]"
                                            label="Cot. Ganha"
                                        >
                                        </v-select>
                                    </v-col>
                                    <div v-if="produtos[i].cotacao_ganha == 'N'" style="display:flex; align-items:baseline">
                                        <h2>Preço Ganho:</h2><money v-model="produtos[i].preco_ganho" :value="produtos[i].preco_ganho" style="font-size:17px; width:120px; height:30px"></money>
                                        <v-text-field class="ml-2" v-model="produtos[i].marca_concorrencia" label="Concorrente"></v-text-field>
                                    </div>
                                </v-row>
                            </div>
                            <v-row>
                                <v-col align="right">
                                    <v-btn text color="primary" @click="limpaPopup">Voltar</v-btn>
                                    <v-btn text @click="salva" color="primary">Salvar</v-btn>
                                </v-col>
                            </v-row>
                        </v-container>
                    </v-card-text>
                </v-card>
                </v-form>
            </v-dialog>
        </v-container>
</template>

<style scoped>
    div {
        -webkit-user-select: none;  /* Chrome Todos / Safari Todos */
        -moz-user-select: none;     /* Firefox Todos */
        -ms-user-select: none;      /* IE 10+ */
        -o-user-select: none;
        user-select: none;
    }
    a {
        text-decoration:none;
        font-weight: 500;
        color: #0088a3;
    }
    span {
        margin-right: 5px;
        font-size:15px
    }
</style>

<style lang="scss">
    .dx-datagrid-rowsview .dx-row > td, .dx-datagrid-rowsview .dx-row > tr > td {
        background-color: rgb(240, 240, 240);
    }
    .dx-datagrid .dx-row-alt > td, .dx-datagrid .dx-row-alt > tr > td {
        background-color: lightgrey;
    }
</style>

<script>
import Service from '@/services/CRMService'
import ProdService from '@/services/ProdutoService'
import CallService from '@/services/CallService'
import ClienteService from '@/services/ClienteService'
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxHeaderFilter,
    DxFilterRow,
    DxColumnChooser,
    DxRemoteOperations,
    DxScrolling,
} from "devextreme-vue/data-grid";

import CustomStore from "devextreme/data/custom_store";

export default {
    name: 'CarteiraClientes',

    props: {
        vendedor: { type: String, default: null },
        nucleo: { type: String, default: null },
        situacao: { type: String, default: null }
    },

    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxHeaderFilter,
        DxFilterRow,
        DxColumnChooser,
        DxRemoteOperations,
        DxScrolling,
    },
    
    mounted() {
        this.buscaFornecedores()
        this.loadMaps()
        this.dataSource = new CustomStore({
            key: "R_E_C_N_O_",
            load: this.loadData
        });
    },
    methods:{
        prodtext: item => item.codigo + ' — ' + item.descricao,
        forntext: item => item.codigo + ' ' + item.loja + ' — ' + item.nome,
        addProd(){
            this.produtos.push({
                loading:false,
                preco:"",
                codprod:"",
                quantidade:"",
                observacao:""
            })
        },
        removeProd(n){
            this.produtos = this.produtos.filter((e, i)=>{return i != n})
        },
        cadastroInteracao(op, item){
            this.popup.loading = true
            this.interacoes.dialog = false
            this.popup.dialog = true
            this.popup.op = op
            if(op == true){
                this.popup.acao = item.acao
                this.popup.idinteracao = item.idinteracao
                this.popup.descricao = item.descricao
                this.popup.situacao = item.status
                if(item.acao == 'P'){
                    ClienteService.getCotacoes(item.idinteracao).then((res)=>{
                        this.popup.idfornecedor = parseInt(res.data.dados[0].idfornecedor)
                        this.buscaProdutos()
                        this.produtos = res.data.dados
                    })
                }
            }
            this.popup.loading = false
        },
        calculaTotal(value){
            this.produtos[value].preco_total = parseInt(this.produtos[value].cotacao) * parseFloat(this.produtos[value].preco) * parseInt(this.produtos[value].quantidade)
            switch (this.produtos[value].cotacao){
                case 1:
                    this.produtos[value].duracao = "Padrão"
                break;
                case 3:
                    this.produtos[value].duracao = "3 Meses"
                break;
                case 6:
                    this.produtos[value].duracao = "6 Meses"
                break;
                case 12:
                    this.produtos[value].duracao = "12 Meses"
                break;
            }
        },
        loadMaps(){
            this.interacoes.situacoes.set("O", "Ok")
            this.interacoes.situacoes.set("A", "Atenção")
            this.interacoes.situacoes.set("B", "Bloqueado")
            this.interacoes.situacoes.set("P", "Proposta em Análise")
            this.interacoes.acoes.set("P", "Cotação")
            this.interacoes.acoes.set("C", "Contato")
        },
        async salva(){
            if(this.$refs.form.validate() == false) return;
            this.popup.loading = true
            if(this.popup.op == false){
                ///INSERE
                await ClienteService.addInteracao({
                    descricao: this.popup.descricao,
                    acao: this.popup.acao,
                    status: this.popup.situacao,
                    idcliente: this.popup.idcliente
                }).then(res=>{
                    if(this.popup.acao == 'P'){
                        for(let x in this.produtos){
                            ClienteService.addCotacao({
                                idinteracao: res.data.dados.idinteracao,
                                idproduto: this.produtos[x].idproduto,
                                idcliente: this.popup.idcliente,
                                idfornecedor: this.popup.idfornecedor,
                                preco: this.produtos[x].preco,
                                quantidade: this.produtos[x].quantidade,
                                observacao: this.produtos[x].observacao
                            }).then(()=>{})
                        }
                    }
                    this.buscaInteracoes(this.popup.idcliente)
                    this.popup.loading = false
                })
            }else{
                await ClienteService.updateInteracao(this.popup.idinteracao, {
                    descricao: this.popup.descricao,
                    status: this.popup.situacao
                }).then(()=>{
                    for(let x in this.produtos){
                        ClienteService.updateCotacao(this.produtos[x].idcotacao, {
                            cotacao_ganha: this.produtos[x].cotacao_ganha,
                            preco_ganho: this.produtos[x].preco_ganho,
                            marca_concorrencia: this.produtos[x].marca_concorrencia,
                            cotacao: this.produtos[x].cotacao,
                            preco_total: this.produtos[x].preco_total,
                            duracao: this.produtos[x].duracao
                        }).then(()=>{})
                    }
                })
            }
            this.buscaInteracoes(this.popup.idcliente)
            this.limpaPopup()
        },
        openInteracao(event){
            this.interacoes.dados = []
            this.popup.idcliente = event.data.idcliente
            this.buscaInteracoes(this.popup.idcliente)
            this.interacoes.dialog = true
        },
        acaoAtiva(event){
            this.popup.acao = event
        },
        call(number){
            CallService.call(number).then(res=>{
                this.callingNumber = res.data.dados.destino
                this.snackbar = true
            })
        },
        filtraSegmento(event){
            if('publico'.includes(event.toLowerCase()) || 'público'.includes(event.toLowerCase())){
                return  ['A1_CODSEG', '=', '000001']
            } else {
                return  ['A1_CODSEG', '=', '000002']
            }
        },
        itemCodSeg(e){
            return e.A1_CODSEG == '000001' ? 'Público' : 'Privado'
        },
        navigateConsultas(id){
            window.open('http://consultas.medlive.local/pesquisacliente/lista.php?busca=' + id)
        },
        limpaPopup(){
            this.buscaInteracoes(this.popup.idcliente)
            this.popup.dialog = false
            this.interacoes.dialog = true
            this.popup.acao = "C"
            this.popup.descricao = ""
            this.popup.idfornecedor = ""
            this.popup.situacao = ""
            this.produtos = []
        },
        limpaInteracoes(){
            this.interacoes.dialog = false
            this.interacoes.dados = []
        },
        buscaFornecedores(){
            Service.getFabricantes().then(res=>{
                this.popup.fornecedores = res.data.dados
            })
        },
        buscaProdutos(){
            if(this.popup.idfornecedor != undefined){
                ProdService.getIAProdutos(this.popup.idfornecedor).then(res=>{
                    this.popup.produtos = res.data.dados
                })
            }
        },
        buscaInteracoes(cliente){
            this.interacoes.loading = true
            ClienteService.getInteracoes(cliente).then(res=>{
                this.interacoes.dados = res.data.dados
                this.interacoes.loading = false
            })
        },

        refreshDataGrid() {
            if (this.$refs['gridCarteira']) {
                this.$refs['gridCarteira'].instance.refresh();
            }
        },

        loadData(loadOptions) {
            let order;
            let semapaginacao =
                loadOptions.dataField !== undefined || loadOptions.isLoadingAll;

            if (loadOptions.sort) {
                order = loadOptions.sort[0].selector;
                if (loadOptions.sort[0].desc) {
                    order += "|desc";
                }
            }
            try {
                return Service.getCarteiraClientes(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtros.vendedor,
                    this.filtros.situacao,
                    this.filtros.nucleo
                ).then(resp => {
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao
                            ? resp.data.dados.length
                            : resp.data.dados.total
                    };
                });
            } catch (error) {
                throw new Error(error);
            }
        }
    },

    data() {
        return {
            dataSource: null,
            showFilterRow: true,
            produtos:[],
            popup: {
                loading: false,
                idcliente: "",
                idinteracao: "",
                op: false,
                dialog: false,
                acao:"C",
                situacoes: [{ text: 'Atenção', value: 'A' }, { text: 'Ok', value: 'O' }, { text: 'Bloqueado', value: 'B' }, { text: 'Proposta em Análise', value: 'P' }],
                situacao: '',
                fornecedores:[],
                idfornecedor:"",
                descricao: "",
                produtos: [],
            },
            interacoes:{
                situacoes: new Map(),
                acoes: new Map(),
                dados:[],
                dialog:false,
                loading: false
            },
            snackbar: false,
            callingNumber: '',
            filtros: {
                vendedor: null,
                nucleo: null,
                situacao: null
            }
        }
    },

    watch: {
        vendedor: {
            deep: true,
            immediate: true,
            handler: function (val, oldVal) {
                if (val != oldVal) {
                    this.filtros.vendedor = val
                    this.refreshDataGrid()
                }
            },
        },
        nucleo: {
            deep: true,
            immediate: true,
            handler: function (val, oldVal) {
                if (val != oldVal) {
                    this.filtros.nucleo = val
                    this.refreshDataGrid()
                }
            },
        },
        situacao (val, oldVal) {
            if (val != oldVal) {
                this.filtros.situacao = val
                this.refreshDataGrid()
            }
        },
    }
}
</script>

