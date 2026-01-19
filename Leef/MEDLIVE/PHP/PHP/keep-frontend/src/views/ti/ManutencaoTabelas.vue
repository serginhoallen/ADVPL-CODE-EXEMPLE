<template>
    <v-container fluid>
        <v-tabs v-model="tabs" @change="changeTab">
            <v-tab>Equipes de Tarefa</v-tab>
            <v-tab>Categorias de Tarefa</v-tab>
            <v-tab>Prioridades de Tarefa</v-tab>
            <v-tab>Origens de Tarefa</v-tab>
            <v-tab>Status de Tarefa</v-tab>
            <v-tab>Natureza de Tarefa</v-tab>
            <v-tab>Setores</v-tab>
            <v-tab>Sistemas</v-tab>
        </v-tabs>
        <v-tabs-items v-model="tabs">
            <v-tab-item>
                <tabela-generica tabela="T8"/>
            </v-tab-item>
            <v-tab-item>
                <v-row class="px-5">
                    <v-col cols="3">
                        <v-autocomplete 
                            label="Selecione a Equipe"
                            :items="lstEquipes"
                            item-text="valor"
                            item-value="id"
                            v-model="equipeSel"
                            dense
                            @change="changeEquipe"
                        />
                    </v-col>
                </v-row>
                <tabela-generica tabela="T9" checkbox @change="changeCategoria" :relacionado="equipeSel" :load-on-init="false"/>
                <v-divider />
                <h4>SubCategoria</h4>
                <tabela-generica tabela="T10" title="SubCategoria" :relacionado="categoriaSel" :load-on-init="false"/>
            </v-tab-item>
            <v-tab-item><tabela-generica tabela="T11"/></v-tab-item>
            <v-tab-item><tabela-generica tabela="T12"/></v-tab-item>
            <v-tab-item><tabela-generica tabela="T13"/></v-tab-item>
            <v-tab-item><tabela-generica tabela="T14"/></v-tab-item>
            <v-tab-item><tabela-generica tabela="T15"/></v-tab-item>
            <v-tab-item><cad-sistemas /></v-tab-item>
        </v-tabs-items>
    </v-container>
</template>

<script>
import Helpers from '@/services/HelpersService'
import TabelaGenerica from '@/components/TabelaGenerica'
import CadSistemas from './CadSistemas.vue'

export default {
    components: { TabelaGenerica, CadSistemas },
    
    name: 'ManutencaoTabelas',

    data: () => {
        return {
            tabs: null,
            lstEquipes: [],
            equipeSel: null,
            categoriaSel: null
        }
    },

    methods: {
        changeTab(event) {
            //Tab Categoria
            if (event == 1) {
                Helpers.getTabGenerica('T8').then(res => {
                    this.lstEquipes = res.data.dados
                })
            }
        },

        changeCategoria(event) {
            if (event) {
                this.categoriaSel = event.id
            } else {
                this.categoriaSel = null
            }
        },

        changeEquipe(event) {
            this.equipeSel = event 
            this.categoriaSel = null 
        }
    }
}
</script>