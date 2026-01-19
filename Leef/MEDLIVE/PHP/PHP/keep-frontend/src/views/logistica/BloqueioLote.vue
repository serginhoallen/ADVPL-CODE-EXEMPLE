<template>
    <v-container fluid>
        <dx-data-grid
            ref="grid"
            :data-source="dataSource"
            :show-borders="true"                
            :allow-column-resizing="true"
            :allow-column-reordering="true"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true" 
            :remote-operations="true"             
            height="84vh"                                           
            :rowAlternationEnabled="true"
            @toolbar-preparing="onToolbarPreparing($event)"
        >                                        
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>                          
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />                
            <dx-filter-row :visible="true" />                                    
            <dx-paging :page-size="30" />
            <dx-column                
                caption="Lote"
                data-type="string"
                data-field="B8_LOTECTL"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />     
            <dx-column                
                caption="Filial"
                :width="80"
                data-type="string"
                data-field="B8_FILIAL"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />     
            <dx-column                
                caption="Armazém"
                :width="80"
                data-type="string"
                data-field="B8_LOCAL"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />     
            <dx-column                
                caption="Cód Produto"
                data-type="string"
                data-field="B8_PRODUTO"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Descrição"
                data-type="string"
                data-field="produto.B1_DESC"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Saldo"
                data-type="number"
                data-field="SALDOLIVRE"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Total Bloqueado"
                data-type="number"
                data-field="TOTALBLOQUEADO"
                :allow-header-filtering="false"                
                :allow-filtering="false"
                :allow-sorting="false"               
            />
            <dx-column                
                alignment="center"                
                :width="140"
                caption="Data Validade"
                data-type="date"
                data-field="B8_DTVALID"
                :allow-header-filtering="true"
                :allow-filtering="true"
            />
            <dx-column            
                caption="Ações"                                                   
                data-field="R_E_C_N_O_"
                :allow-header-filtering="false"
                :allow-filtering="false"
                :width="140"
                cell-template="bloquear"
            />
            <dx-master-detail :enabled="true" template="bloqueiosLote" />
            <template #bloquear="{data: lote}">
                <v-btn small color="red" dark rounded @click="popupBloquearLote(lote.data)">Bloquear
                    <v-icon right small>mdi-block-helper</v-icon>
                </v-btn>
            </template>
            <template #bloqueiosLote="{ data: lote }">
                <div>                    
                    <h2 v-if="lote.data.bloqueios.length == 0"> Sem Bloqueios para este lote.</h2>                    
                    <v-simple-table v-if="lote.data.bloqueios.length > 0" dense>
                        <template v-slot:default>
                            <thead>
                                <tr>
                                    <th colspan="7"><h2>Bloqueios Lote {{lote.data.B8_LOTECTL}}</h2></th>
                                </tr>
                                <tr>
                                    <th>Doc</th>
                                    <th>Cód Produto</th>
                                    <th>Descrição</th>
                                    <th>Data Validade</th>
                                    <th>Qtd Orig</th>
                                    <th>Saldo</th>
                                    <th>Observação</th>
                                    <th>Motivo</th>
                                    <th width="120px"></th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr v-for="bloq in lote.data.bloqueios" :key="bloq.R_E_C_N_O_">
                                    <td>{{ bloq.DD_DOC }}</td>
                                    <td>{{ bloq.DD_PRODUTO }}</td>
                                    <td>{{ bloq.produto.B1_DESC }}</td>
                                    <td>{{ formatDate(bloq.DD_DTVALID) }}</td>
                                    <td>{{ bloq.DD_QTDORIG }}</td>
                                    <td>{{ bloq.DD_SALDO }}</td>
                                    <td>{{ bloq.DD_OBSERVA }}</td>
                                    <td>{{ formatMotivo(bloq.DD_MOTIVO) }}</td>
                                    <td>
                                        <v-btn :disabled="bloq.DD_SALDO == 0" min-width="95px" color="success" rounded small @click="liberarBloqueio(bloq)">Liberar
                                            <v-icon right small>mdi-check</v-icon>    
                                        </v-btn> 
                                    </td>                                
                                </tr>
                            </tbody>
                        </template>
                    </v-simple-table>
                </div>                
            </template>
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[10, 30, 50]" />
            <v-dialog v-model="popupBloqueio.ativo" max-width="800px" persistent>
            <v-card>
                <v-card-title style="background-color:#224c62">
                    <span class="headline white--text">Bloquear Lote {{popupBloqueio.dados.B8_LOTECTL}}</span>
                    <v-spacer></v-spacer>
                    <v-btn icon @click="popupBloqueio.ativo = false">
                        <v-icon color="white">mdi-close</v-icon>
                    </v-btn>
                </v-card-title>
                <v-card-text>
                    <v-container fluid>
                        <v-form ref="form">
                        <v-row>
                            <v-col cols="2">
                                <v-text-field readonly v-model="popupBloqueio.dados.B8_FILIAL" label="Filial"></v-text-field>
                            </v-col>
                            <v-col cols="2">
                                <v-text-field readonly v-model="popupBloqueio.dados.B8_LOCAL" label="Armazém"></v-text-field>
                            </v-col>
                            <v-col cols="8">
                                <v-text-field readonly v-model="popupBloqueio.dados.B8_LOTECTL" label="Lote"></v-text-field>
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col cols="2">
                                <v-text-field readonly v-model="popupBloqueio.dados.B8_PRODUTO" label="Cód Produto"></v-text-field>
                            </v-col>
                            <v-col cols="10">
                                <v-text-field readonly v-model="popupBloqueio.dados.produto.B1_DESC" label="Descrição"></v-text-field>
                            </v-col>                           
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-text-field v-model.lazy="popupBloqueio.edit.observacao" label="Observacao"></v-text-field>
                            </v-col>
                        </v-row>
                        <v-row justify="center">
                            <v-col cols="3">
                                <v-select 
                                    :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                    :items="motivos" 
                                    v-model="popupBloqueio.edit.motivo" 
                                    label="Motivo">
                                </v-select>
                            </v-col>
                            <v-col cols="3">
                                <v-text-field :rules="[(v) => !!v || 'Campo não pode ser vazio!']" v-model.lazy="popupBloqueio.edit.quantidade" label="Quantidade"></v-text-field>
                            </v-col>                           
                        </v-row>          
                        <v-row justify="center"> 
                            <v-col cols="1">
                                <v-btn color="red" dark @click="bloquearLote(popupBloqueio.dados)">Bloquear</v-btn>
                            </v-col>
                        </v-row>              
                        </v-form>
                    </v-container>
                </v-card-text>
            </v-card>
        </v-dialog>
        </dx-data-grid>        
    </v-container>
</template>

<script>
import Service from "@/services/LogisticaService";
import moment from 'moment'
import CustomStore from "devextreme/data/custom_store";
import notify from 'devextreme/ui/notify'
import { DxDataGrid, DxColumn, DxScrolling, DxRemoteOperations, DxFilterRow, DxPaging, DxPager, DxMasterDetail } from "devextreme-vue/data-grid";
import { DxCheckBox } from 'devextreme-vue/check-box';

export default {
   name: 'BloqueioLote',
   components: {
       DxDataGrid,
       DxColumn,
       DxScrolling,
       DxRemoteOperations,
       DxFilterRow,
       DxPaging,
       DxPager,
       DxMasterDetail,       
   },
   data() {
        return {            
            dataSource: null,
            showFilterRow: true,     
            filtraBloqueados: false,        
            popupBloqueio: {
                dados: {                    
                    produto: {},                    
                },
                edit:{
                    motivo: "",
                    observacao: "",
                    quantidade: 0
                },
                ativo: false
            },
            motivos: [ {value:'IN',text:'INSPECAO C.Q.'}, {value:'ND',text:'NAO DISPONIVEL'}, {value:'US',text:'USO SUSPENSO'}, {value:'VC',text:'VALIDADE CURTA'}, {value:'VV',text:'VALIDADE VENCIDA'}]       
        };
    },        
    methods: {   
        onToolbarPreparing(e) {
            e.toolbarOptions.items.push({
                location: 'before',
                widget: 'dxCheckBox',
                options: {
                    width: 200,
                    text: 'Apenas Lotes com Bloqueio',
                    onValueChanged: this.changeMode.bind(this)
                }
            })     
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxButton',
                options: {
                    icon: 'refresh',
                    onClick: this.refreshDataGrid.bind(this)
                }
            })       
        },
        formatDate: (d) => {return moment(d).format('DD/MM/YYYY')},  
        formatMotivo(m){
            let desc = this.motivos.filter(e=> {
                if(e.value == m) return e
            })
            return desc[0].text
        },                    
        refreshDataGrid() {
            this.$refs['grid'].instance.refresh();
        },     
        changeMode(e) {            
            this.filtraBloqueados = e.value
            this.$refs['grid'].instance.refresh();
        },        
        loadData(loadOptions){                   
            let order;
            let semapaginacao = loadOptions.dataField !== undefined || loadOptions.isLoadingAll;
            if (loadOptions.sort) {
                order = loadOptions.sort[0].selector;
                if (loadOptions.sort[0].desc) {
                    order += "|desc";
                }
            }
            try {
                return Service.getLotes(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtraBloqueados
                ).then(resp => {
                    return {
                        data: resp.data.dados.data,
                        totalCount: semapaginacao
                            ? resp.data.dados.length
                            : resp.data.dados.total
                    };
                });
            } catch (error) {
                throw new Error("Data Loading Error");
            }
        },      
        bloquearLote(dados){            
            if (!this.$refs.form.validate()) return 
            this.popupBloqueio.ativo = false
            Service.bloquearLote(
                {
                    filial:dados.B8_FILIAL,
                    local:dados.B8_LOCAL,
                    lote:dados.B8_LOTECTL,
                    produto:dados.B8_PRODUTO,
                    motivo:this.popupBloqueio.edit.motivo,
                    quantidade:this.popupBloqueio.edit.quantidade,
                    observacao:this.popupBloqueio.edit.observacao
                }
            ).then(res=>{                
                this.$refs.grid.instance.refresh()
                if(res.data.erro){
                    console.log(res.data.mensagem)
                    return notify({message:"Erro protheus, descrição no console.", position: 'center center'}, "error", 10000)
                }
                notify("Bloqueado com sucesso!", "success", 3000)
            })
        },
        popupBloquearLote(dados){
            this.limpaPopup()
            this.popupBloqueio.ativo = true
            this.popupBloqueio.dados = dados            
        },
        liberarBloqueio(dados){
            if(!confirm("Deseja realmente liberar este bloqueio?")) return
            Service.liberarBloqueio({
                doc: dados.DD_DOC,
                filial: dados.DD_FILIAL
            }).then(res=>{
                this.$refs.grid.instance.refresh()
                if(res.data.erro){
                    console.log(res.data.mensagem)
                    return notify({message:"Erro protheus, descrição no console.", position: 'center center'}, "error", 10000)
                }
                notify("Liberado com sucesso!", "success", 3000)
            })
        },
        limpaPopup(){
            this.popupBloqueio.edit.motivo = ""
            this.popupBloqueio.edit.observacao = ""
            this.popupBloqueio.edit.quantidade = 0                                
        }
    },
    mounted(){
        this.dataSource = new CustomStore({            
            load: this.loadData
        })        
    },
}
</script>

<style>
.dx-toast-success {  
    background-color:#22bb33;        
    font-weight:bold;
    text-align:center;
    font-size:16px;
    border-radius:10px;
}
.dx-toast-error {  
    background-color: #ff0033;
    font-weight:bolder;
    text-align:center;
    font-size:16px;
    border-radius:10px;
}
</style>
