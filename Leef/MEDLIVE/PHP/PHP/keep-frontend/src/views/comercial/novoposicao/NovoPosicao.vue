<template>
    <v-container fluid>
        <!-- Filtros -->
        <v-card shaped>
            <v-card-text>
                <v-row>
                    <v-col>
                        <v-text-field type="date" label="Emissão de" dense v-model="emissaoDe" />
                    </v-col>
                    <v-col>
                        <v-text-field type="date" label="Emissão até" dense v-model="emissaoAte" />
                    </v-col>
                    <v-col>
                        <v-text-field label="Pedido" dense v-model="pedido" />
                    </v-col>
                    <v-col>
                        <v-select 
                            label="Segmento"
                            dense
                            :items="[{ text: 'Todos', value: null }, { text: 'Público', value: '1' }, { text: 'Privado/Corporativo', value: '2' }]"
                            v-model="segmento"
                        />
                    </v-col>
                    <v-col>
                        <v-select 
                            label="Bloq. Fin"
                            dense
                            :items="[{ text: 'Todos', value: null }, { text: 'Sim', value: true }, { text: 'Não', value: false }]"
                            v-model="bloqFin"
                        />
                    </v-col>
                    <v-col>
                        <v-select 
                            label="Bloq. Regra"
                            dense
                            :items="[{ text: 'Todos', value: null }, { text: 'Sim', value: true }, { text: 'Não', value: false }]"
                            v-model="bloqRegra"
                        />
                    </v-col>
                    <v-col>
                        <v-select 
                            label="Operações"
                            dense
                            :items="[{ text: 'Todas', value: null }, { text: 'Outras', value: 'O' }, { text: 'Faturamento', value: 'F' }]"
                            v-model="operacoes"
                        />
                    </v-col>
                    <v-col>
                        <v-btn color="primary" small :disabled="!emissaoDe || !emissaoAte">Filtrar</v-btn>
                    </v-col>
                </v-row>
            </v-card-text>
        </v-card>
        <!-- Fim filtros -->

        <v-content>
            <v-row>
                <v-col><v-card class="text-center">{{ totItens }}</v-card></v-col>
                <v-col><v-card>{{ totNaoFaturado }}</v-card></v-col>
                <v-col><v-card>{{ totFaturando }}</v-card></v-col>
                <v-col><v-card>{{ totFaturado }}</v-card></v-col>
                <v-col><v-card>{{ totTotal }}</v-card></v-col>
                <v-col><v-card>{{ totMC }}</v-card></v-col>
            </v-row>
        </v-content>


        <v-card shaped class="mt-5">
            <v-data-table
                dense
                :headers="headers"
            >

            </v-data-table>
        </v-card>
    </v-container>
</template>

<script>
export default {
    name: 'PainelNovoPosicao',

    data: () => {
        return {
            emissaoDe: null,
            emissaoAte: null,
            pedido: null,
            segmento: null,
            bloqFin: null,
            bloqRegra: null,
            operacoes: null,
            totItens: 0,
            totNaoFaturado: 0,
            totFaturando: 0,
            totTotal: 0,
            totMC: 0,
            totFaturado: 0,
            headers: [
                { text: "Filial", align: "left", sortable: true, value: "filial", width: '80px' },
                { text: "Pedido", align: "left", sortable: true, value: "pedido", width: '90px' },
                { text: "Nota Fiscal", align: "left", sortable: true, value: "notafiscal", width: '90px'},
                { text: "Nº Itens", align: "left", sortable: true, value: "numitens", width: '90px' },
                { text: "Emissão", align: "left", sortable: true, value: "emissao", width: '90px' },
                { text: "Cliente", align: "left", sortable: true, value: "cliente" },
                { text: "Município", align: "left", sortable: true, value: "municipio" },
                { text: "Vendedor", align: "left", sortable: true, value: "vendedor" },
                { text: "Operador", align: "left", sortable: true, value: "operador" },
                { text: "Não Faturado", align: "left", sortable: true, value: "operador" },
                { text: "Faturando", align: "left", sortable: true, value: "operador" },
                { text: "Faturado", align: "left", sortable: true, value: "operador" },
                { text: "Total", align: "left", sortable: true, value: "operador" },
                { text: "% MC", align: "left", sortable: true, value: "operador", width: '90px' },
                { text: "Status", align: "left", sortable: true, value: "operador", width: '90px' }
            ],
        }
    }
}
</script>