<template>
    <v-navigation-drawer
        app
        color="primary"
        expand-on-hover
        mini-variant
        mobile-breakpoint="650"
        class="nav"
        mini-variant-width="50px"
    >
        <v-toolbar color="primary" style="height: 56px; width: 100%" flat>
            <v-img src="@/assets/simple_logo.svg" href="/"/>
        </v-toolbar>
        <v-list class="white--text">
            <v-list-item
                to="/"
                link>
                <v-list-item-icon style="margin-left:8px">
                    <v-icon color="white" :size="17">mdi-home</v-icon>
                </v-list-item-icon>
                <v-list-item-content>
                    <v-list-item-title class="text-left font-weight-medium subtitle-2 white--text">Home
                    </v-list-item-title>
                </v-list-item-content>
            </v-list-item>
            <v-list-group
                v-for="menu in menus"
                :key="menu.titulo"
                no-action color="white">
                <template v-slot:activator>
                    <v-list-item-icon style="margin-left:8px">
                        <v-icon :size="17">{{ menu.icone }}</v-icon>
                    </v-list-item-icon>
                    <v-list-item-title class="text-left font-weight-medium subtitle-2 white--text">{{
                            menu.titulo
                        }}
                    </v-list-item-title>
                </template>
                <v-list-item
                    v-for="(item, i) in menu.submenus"
                    :key="i"
                    link
                    :to="item.destino" color="white"
                    style="padding-left:35px">
                    <v-list-item-icon class="animate">
                        <v-icon :size="17" color="white">{{ item.icone }}</v-icon>
                    </v-list-item-icon>
                    <v-list-item-content>
                        <v-list-item-title class="text-left font-weight-medium subtitle-2 white--text">{{
                                item.titulo
                            }}
                        </v-list-item-title>
                    </v-list-item-content>
                </v-list-item>
            </v-list-group>
        </v-list>
    </v-navigation-drawer>
</template>

<script>
import Permissoes from '@/mixins/Permissoes'

import { menuAnalises } from '@/views/analises'
import { menuAdmin } from '@/views/usuarios'
import { menuCompras } from '@/views/compras'
import { menuSAC } from '@/views/sac'
import { menuLogistica } from '@/views/logistica'
import { menuConsultas } from '@/views/consultas'
import { menuComercial } from '@/views/comercial'
import { menuFormularios } from '@/views/formularios'

export default {
    name: 'SideNav',
    mixins: [Permissoes],
    data() {
        return {
            menus: [
                menuAdmin,
                menuAnalises,
                menuComercial,
                menuCompras,
                menuConsultas,
                {
                    icone: 'mdi-finance',
                    titulo: 'Financeiro',
                    can: 'financeiro',
                    submenus: [
                        {
                            icone: 'mdi-cash-multiple',
                            titulo: 'Gestão Orçamentária',
                            destino: '/financeiro/gestaoorcamentaria',
                            can: 'financeiro_gestaoorcamentaria'
                        },
                        {
                            icone: 'mdi-credit-card-settings-outline',
                            titulo: 'Responsáveis Conta Contábil',
                            destino: '/financeiro/responsaveiscontas',
                            can: 'financeiro_responsaveis_contas'
                        },
                        {
                            icone: 'mdi-calculator',
                            titulo: 'Lançamento Despesas',
                            destino: '/financeiro/despesas',
                            can: 'financeiro_despesas'
                        }
                    ]
                },
                {
                    icone: 'mdi-table-eye',
                    titulo: 'Fiscal',
                    can: 'fiscal',
                    submenus: [
                        {
                            icone: 'mdi-printer',
                            titulo: 'Impressão de DANFE',
                            destino: '/fiscal/impressaodanfe',
                            can: 'fiscal_impressaodanfe'
                        },
                        {
                            icone: 'mdi-silo',
                            titulo: 'Ajuste de Estoque',
                            destino: '/fiscal/ajusteestoque',
                            can: 'fiscal_ajusteestoque'
                        },
                        {
                            icone: 'mdi-cloud-print',
                            titulo: 'Impressão NF Entrada',
                            destino: '/fiscal/impressaonfentrada',
                            can: 'fiscal_impressaonfentrada'
                        }
                    ]
                },
                menuFormularios,
                {
                    icone: 'mdi-stack-overflow',
                    titulo: 'Integrações',
                    can: 'integracoes',
                    submenus: [
                        {
                            icone: 'mdi-transit-connection-variant',
                            titulo: 'Importação Anvisa',
                            destino: '/integracoes/importacaoanvisa',
                            can: 'integracoes_importacaoanvisa'
                        }
                    ]
                },
                {
                    icone: 'mdi-vote',
                    titulo: 'Licitações',
                    can: 'licitacoes',
                    submenus: [
                        {
                            icone: 'mdi-cube-outline',
                            titulo: 'Busca de registros Proposta',
                            destino: '/licitacoes/uploadproposta',
                            can: 'licitacoes_uploadproposta'
                        },
                        {
                            icone: 'mdi-timetable',
                            titulo: 'Faturamento Pendente Contratos',
                            destino: '/licitacoes/faturamentopendente',
                            can: 'licitacoes_faturamentopendente'
                        },
                        {
                            icone: 'mdi-book-variant',
                            titulo: 'Contratos',
                            destino: '/licitacoes/contratos',
                            can: 'licitacoes_contratos'
                        },
                        {
                            icone: 'mdi-file-import',
                            titulo: 'Importação Cotação Licitasys',
                            destino: '/licitacoes/importacaolicitasys',
                            can: 'licitacoes_importacaolicitasys'
                        },
                        {
                            icone: 'mdi-file-table-box-multiple',
                            titulo: 'Cotações LicitaSys',
                            destino: '/licitacoes/cotacao',
                            can: 'licitacoes_cotacao'
                        },
                        {
                            icone: 'mdi-table-edit',
                            titulo: 'Manutenção de Produtos',
                            destino: '/licitacoes/manutencaoprodutos',
                            can: 'licitacoes_manutencaoprodutos'
                        },
                        {
                            icone: 'mdi-file-table-box-multiple-outline',
                            titulo: 'Cotações Medlive',
                            destino: '/licitacoes/cotacaomedlive',
                            can: 'licitacoes_cotacaomedlive'
                        },
                        {
                            icone: 'mdi-svg',
                            titulo: 'Preferências Licitação',
                            destino: '/licitacoes/preferencialicita',
                            can: 'licitacoes_preferencialicita'
                        }
                    ]
                },
                menuLogistica,
                menuSAC,
                {
                    icone: 'mdi-desktop-classic',
                    titulo: 'TI',
                    can: true,
                    submenus: [
                        {
                            icone: 'mdi-desktop-tower',
                            titulo: 'Cadastro de Ativos',
                            destino: '/ti/cadastroativos',
                            can: 'ti_cadastroativos'
                        },
                        {
                            icone: 'mdi-file-code',
                            titulo: 'Gerador de Assinatura',
                            destino: '/ti/gerarassinatura',
                            can: true
                        },
                        {
                            icone: 'mdi-cash-register',
                            titulo: 'Balanço',
                            destino: '/ti/balanco',
                            can: 'ti_balanco'
                        },
                        {
                            icone: 'mdi-table-edit',
                            titulo: 'Manutenção de Tabelas',
                            destino: '/ti/manutencaotabelas',
                            can: 'ti_manutencaotabelas'
                        },
                        {
                            icone: 'mdi-script-text',
                            titulo: 'Gerenciador de Demandas',
                            destino: '/ti/gerenciadordemandas',
                            can: 'ti_gerenciadordemandas'
                        },
                        {
                            icone: 'mdi-sort-bool-ascending',
                            titulo: 'Organizador de Demandas',
                            destino: '/ti/sequenciadrodemandas',
                            can: true
                        },
                        {
                            icone: 'mdi-monitor-eye',
                            titulo: 'Tela de Boas Vindas',
                            destino: '/ti/telaboasvindas',
                            can: 'ti_telaboasvindas'
                        }
                    ]
                },
                
            ],
            menu: []
        }
    },
    created() {
        this.montarMenu()
    },
    methods: {
        montarMenu() {
            this.menus = this.menus.filter(e => {
                return e.can === true ? true : this.$can(e.can)
            })
            this.menus.map(m => {
                m.submenus = m.submenus.filter(s => {
                    return s.can === true ? true : this.$can(s.can)
                })
            })
        }
    },

}
</script>
<style lang="scss">
.v-application--is-ltr .v-list-item__icon {
    margin-right: 2px !important;
}

.v-list-item .v-list-item__title {
    font-size: 14px;
}

.v-list-group__items.v-list-item {
    padding-left: 35px !important;
}

.animate {
    animation-name: cssAnimation;
    animation-duration: 0.5s;
    animation-iteration-count: 1;
    animation-timing-function: ease;
    animation-fill-mode: forwards;
}

@keyframes cssAnimation {
    from {
        transform: rotate(0deg) scale(1) skew(0deg) translate(0);
    }
    to {
        transform: rotate(360deg) scale(1) skew(0deg) translate(0);
    }
}

.v-navigation-drawer__content::-webkit-scrollbar {
    width: 0.5em;
    height: 0.6em
}

.v-navigation-drawer__content::-webkit-scrollbar-track {
    background-color: #0c4b56;
    box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
    -webkit-box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
}

.v-navigation-drawer__content::-webkit-scrollbar-thumb {
    background-color: #417783;
    outline: 1px solid #417783;
}
</style>
