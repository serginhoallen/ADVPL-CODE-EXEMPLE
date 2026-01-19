<template>
    <v-container fluid>
        <dx-data-grid
            ref="execucaoPedGrid"
            :data-source="dados"
            :allow-column-resizing="true"
            :allow-column-reordering="false"
            :column-auto-width="true"
            :rowAlternationEnabled="true"
            @toolbar-preparing="onToolbarPreparing($event)"
        >            
            <dx-scrolling column-rendering-mode="virtual" mode="virtual"/>
            <dx-export :enabled="true"></dx-export>
            <dx-filter-row :visible="true" />
            <dx-column                
                caption="Usuário"
                data-field="usuario_keep.nome"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Sistema"
                data-field="sistema.descricao"
                data-type="string"
                :allow-filtering="true"
            /> 
            <dx-column                
                caption="Login"
                data-field="usuario"
                data-type="string"
                :allow-filtering="true"
            />
            <dx-column                
                caption="Senha"
                data-field="password"
                data-type="string"
                :allow-filtering="true"
                :customize-text="(cellInfo) => (!cellInfo.value ? '*********' : cellInfo.value)"
            /> 
            <dx-column                
                caption="Alteração"
                data-field="password_changed"
                data-type="date"
                :allow-filtering="true"
            /> 
            <dx-paging :page-size="30" />
        </dx-data-grid>
    </v-container>
</template>

<script>
import { DxDataGrid, DxColumn, DxPaging, DxFilterRow, DxScrolling, DxExport } from "devextreme-vue/data-grid";
import Service from '@/services/UsuarioService'

export default {
    name: 'Acessos',

    components: {
        DxDataGrid, DxColumn, DxPaging, DxFilterRow, DxScrolling, DxExport
    },

    data: () => {
        return {
            dados: [],
        }
    },

    methods: {
        carregar() {
            Service.getSistemas().then(resp => {
                this.dados = resp.data.dados
            })
        },

        verSenhas() {
            var pass = prompt("Digite a Senha Master", "");
            Service.getSistemas(null, pass).then(resp => {
                this.dados = resp.data.dados
            })
        },

        onToolbarPreparing(e) {
            e.toolbarOptions.items.push({
                location: 'after',
                widget: 'dxButton',
                options: {
                    text: 'Ver Senhas',
                    icon: 'key',
                    stylingMode: 'contained',
                    type: 'default',
                    onClick: this.verSenhas.bind(this)
                }
            })
        }
    },

    mounted() {
        this.carregar()
    }
}
</script>