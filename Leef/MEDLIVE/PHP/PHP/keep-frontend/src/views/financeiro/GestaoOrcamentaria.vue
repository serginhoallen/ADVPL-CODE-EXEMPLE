
    <template>
    <v-container fluid>
        <v-toolbar flat dense>
            <div style="display:flex; align-items:baseline">
                <span class="headline ma-6">Tabela de Contas</span>
                <v-switch class="mr-5" dense color="primary" v-model="visibleRealizado" :label="visibleRealizado ? 'Ocultar Realizado' : 'Exibir Realizado'"></v-switch>              
                <v-select class="mr-5" :items="[2018,2019,2020,2021,2022,2023,2024,2025]" v-model="filtroAno" label="Filtrar ano" dense @change="applyFilter"></v-select>
                <v-autocomplete dense :items="comboUsuarios" multiple item-text="nome" item-value="idusuario" label="Responsáveis"  v-model="responsaveisSel" small-chips @change="applyFilter" v-if="$can('financeiro_gestaoorcamentaria_admin')"/>
            </div>            
        </v-toolbar>        
        <dx-data-grid
            ref="datagrid"
            :data-source="dataSource"
            :show-borders="true"
            :remote-operations="true"
            :allow-column-resizing="true"
            :allow-column-reordering="false"
            :repaint-changes-only="true"
            :word-wrap-enabled="true"
            :column-auto-width="true"
            :rowAlternationEnabled="true"
            :onEditingStart="blockEdicao" 
            @toolbar-preparing="onToolbarPreparing($event)"
            height="84vh"
        >            
            <dx-scrolling column-rendering-mode="virtual" mode="select"/>
            <dx-column-chooser :enabled="true"/>
            <dx-remote-operations :sorting="true" :paging="true" :filtering="true" />
            <dx-editing mode="batch" :allow-updating="true" />
            <dx-header-filter :visible="showFilterRow" />
            <dx-column                
                caption="Conta Contábil"
                data-field="idcontacontabil"
                data-type="string"
                align="center"
                :min-width="230"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="false"   
                :fixed="true"
                :calculate-cell-value="(e)=> e.idcontacontabil + ' - ' + e.descricao"         
            />   
            <dx-column                
                caption="Balanço"
                data-type="number"
                :allow-header-filtering="true"
                :allow-filtering="true"
                :allow-editing="false"
                :min-width="140"
                cell-template="total"
                :fixed="true"
            />           
            <dx-column                
                caption="Aprovada"
                data-type="boolean"
                data-field="finalizada"                
                :allow-filtering="true"
                :allow-editing="adminUser" 
                :calculate-cell-value="(e)=>{ return e.finalizada == 1 ? true : false}"                                                         
                :min-width="100"      
            />                     
            <dx-column caption="Janeiro">
                <dx-column
                    data-field="orc_jan"
                    caption="Orçado"                    
                    :min-width="130"                 
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"        
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_jan).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_jan"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_jan).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"                 
                />
            </dx-column> 
            <dx-column caption="Fevereiro">
                <dx-column
                    data-field="orc_fev"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_fev).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_fev"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_fev).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Março">
                <dx-column
                    data-field="orc_mar"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_mar).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_mar"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_mar).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Abril">
                <dx-column
                    data-field="orc_abr"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_abr).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_abr"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_abr).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Maio">
                <dx-column
                    data-field="orc_mai"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_mai).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_mai"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_mai).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Junho">
                <dx-column
                    data-field="orc_jun"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_jun).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_jun"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_jun).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Julho">
                <dx-column
                    data-field="orc_jul"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_jul).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_jul"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_jul).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Agosto">
                <dx-column
                    data-field="orc_ago"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_ago).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_ago"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_ago).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Setembro">
                <dx-column
                    data-field="orc_set"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_set).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_set"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_set).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Outubro">
                <dx-column
                    data-field="orc_out"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_out).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_out"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_out).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Novembro">
                <dx-column
                    data-field="orc_nov"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_nov).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_nov"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_nov).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column> 
            <dx-column caption="Dezembro">
                <dx-column
                    data-field="orc_dez"
                    caption="Orçado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="true"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.orc_dez).toLocaleString() }"                    
                    edit-cell-template="editar"
                />
                <dx-column
                    data-field="cus_dez"
                    caption="Realizado"
                    :min-width="130"
                    :allow-header-filtering="true"
                    :allow-filtering="true"
                    :allow-editing="false"
                    :calculate-display-value="(e) => { return 'R$ ' + new Number(e.cus_dez).toLocaleString() }"                    
                    edit-cell-template="editar"   
                    :visible="visibleRealizado"
                />
            </dx-column>            
            <dx-paging :page-size="30" />
            <dx-pager :show-page-size-selector="true" :allowed-page-sizes="[8, 30, 50]" />
            <template #total="{ data }">
                {{somaTotal(data)}}
            </template>
            <template #editar="{ data:cellInfo }">
               <money :value="cellInfo.value == null ? 0 : cellInfo.value" @input="cellInfo.setValue"></money>
            </template>
            
        </dx-data-grid>
    </v-container>
</template>

<script>
import Service from "@/services/FinanceiroService";
import {
    DxDataGrid,
    DxColumn,
    DxPaging,
    DxPager,
    DxHeaderFilter,
    DxRemoteOperations,
    DxEditing,
    DxColumnChooser,
    DxScrolling
} from "devextreme-vue/data-grid";
import CustomStore from "devextreme/data/custom_store";
import Permissoes from '@/mixins/Permissoes'
import Helpers from '@/services/HelpersService'

export default {
    name: "GestaoOrcamentaria",
    mixins: [Permissoes],
    components: {
        DxDataGrid,
        DxColumn,
        DxPaging,
        DxPager,
        DxHeaderFilter,
        DxRemoteOperations,
        DxEditing,
        DxColumnChooser,
        DxScrolling
    },
    data() {
        return {
            dataSource: null,
            showFilterRow: true,
            visibleRealizado: false,
            adminUser: false,
            filtroAno: 2021,
            comboUsuarios: [],
            responsaveisSel: []
        };
    },
    created(){
        if(this.$can('financeiro_responsaveis_contas')) this.adminUser = true

        this.dataSource = new CustomStore({
            key: "idorcamento",
            load: this.loadData,
            update: this.updateData
        })

        Helpers.comboUsuarios().then(res => {
            this.comboUsuarios = res.data.dados
        })
    }, 

    methods: {  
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
                return Service.getContasContabeis(
                    loadOptions.skip / loadOptions.take + 1,
                    loadOptions.take,
                    JSON.stringify(loadOptions.filter),
                    order,
                    this.filtroAno,
                    this.responsaveisSel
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

        updateData(objeto, changes) {
            return Service.updateContaContabil(objeto, changes);
        },
        
        somaTotal(e){            
            let campos = Object.keys(e.data)
            let total = 0
            for(let x in campos){
                let campo = campos[x]
                if(e.data[campo]  == null) e.data[campo] = 0
                if(campo.startsWith('orc')){                    
                    total += parseFloat(e.data[campo])
                }
                if(campo.startsWith('cus')){
                    total -= parseFloat(e.data[campo])
                }
            }
            return ( 'R$ ' + new Number(total).toLocaleString())
        },
        
        blockEdicao(e){           
            if(e.data.finalizada == true && !this.adminUser) return e.cancel = true
        },

        onToolbarPreparing(e) {
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxButton',
                options: {
                    icon: 'refresh',
                    onClick: this.refreshDataGrid.bind(this)
                }
            })
        },

        refreshDataGrid() {
            this.$refs['datagrid'].instance.refresh();
        },

        applyFilter() {
            this.refreshDataGrid()
        }
    }
};
</script>

<style>
    .dx-datagrid .dx-row > td {
        font-size:11px;        
    } 

    td[role=columnheader] {  
        text-align: center!important;       
    }  
</style>