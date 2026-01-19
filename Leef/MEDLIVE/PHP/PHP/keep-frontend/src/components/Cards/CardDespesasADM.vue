/** 
    Card para o ADM ver o fluxo de aprovação de despesas
*/

<template v-if="mostraQuadroAprov">
    
    <v-card>
        <v-card-title class="pt-2" v-if="mostraQuadroAprov">
            <p class="text-center">Despesas - Pendências de aprovação</p>
            <v-spacer />
            <v-btn @click="getDespesasADM" small color="blue" dark :loading="despesasPendentes.tabela.loading">
                <v-icon>mdi-refresh</v-icon>
                Atualizar
            </v-btn>
        </v-card-title>
        <div v-for="(despe, k) in despesasPendentes.tabela.dados" :key="despe.iddespesa">
            <v-simple-table :key="k" dense>
                <template v-slot:[`despe.iddespesa`]="{ despe }">
                </template>
                <template v-slot:default>
                    <thead>
                        <tr>
                            <th class="text-left">
                                Nº
                            </th>
                            <th class="text-left">
                                Solicitante
                            </th>
                            <th class="text-left">
                                Descrição
                            </th>
                            <th class="text-left">
                                Vencimento
                            </th>
                            <th class="text-left">
                                Fornecedor
                            </th>
                            <th class="text-left">
                                Nº Nota
                            </th>
                            <th class="text-left">
                                Valor
                            </th>
                            <th class="text-center">
                                Aprovadores
                            </th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><router-link :to="{path: 'financeiro/despesas', query: { search: despe.iddespesa }}">{{ despe.iddespesa }}</router-link></td>
                            <td>{{ despe.Solicitante }}</td>
                            <td>{{ despe.descricao }}</td>
                            <td>{{ dataFormatada(despe.vencimento) }}</td>
                            <td>{{ despe.FornecDesc }}</td>
                            <td>{{ despe.nronota }}</td>
                            <td>{{new Number(despe.valor).toLocaleString(undefined, {minimumFractionDigits: 2, maximumFractionDigits: 2}) }}</td>
                            <td>
                                <v-simple-table :key="k + 'aprov'" dense>                                    
                                    <tbody>
                                        <tr v-for="despeaprov in despe.aprovadores" :key="'a_'+despe.iddespesa +'_'+despeaprov.idusuario">
                                            <td>
                                                {{ despeaprov.nome }}
                                            </td>
                                            <td>
                                                <v-chip v-if="despeaprov.status == 0"
                                                        color="grey"
                                                        dark
                                                        class="my-1"
                                                        small>
                                                    Pendente
                                                </v-chip>
                                                <v-chip v-if="despeaprov.status == 1"
                                                        color="green"
                                                        class="my-1"
                                                        dark
                                                        small>
                                                    Aprovado
                                                </v-chip>
                                                <v-chip v-if="despeaprov.status == 2"
                                                        color="red"
                                                        dark
                                                        class="my-1"
                                                        small>
                                                    Reprovado
                                                </v-chip>

                                            </td>
                                        </tr>
                                    </tbody>
                                </v-simple-table>
                            </td>
                            
                        </tr>
                    </tbody>
                </template>

            </v-simple-table>
            <v-divider class="pt-5"></v-divider>
        </div>


    </v-card>
</template>

<script>
    import ServiceDsp from '@/services/DespesasService'
    import moment from 'moment';

    export default {
        name: "CardDespesasADM",
        data: () => {
            return {
                despesasPendentes: {

                    tabela: {
                        dados: []
                    },
                },
                userLogadoADM: JSON.parse(localStorage.usuario).adminDespesas,
                mostraQuadroAprov: false
            }
        },

        methods: {
            getDespesasADM() {
                ServiceDsp.getDespesas(null, null,
                    null, '4', -1, null
                ).then((res) => {
                    this.despesasPendentes.tabela.dados = res.data.dados;
                });
            },
            dataFormatada(data) {
                return moment(data).format('DD/MM/YYYY')
            }
        },

        mounted() {
            if (this.userLogadoADM == true) {
                this.getDespesasADM();
                this.mostraQuadroAprov = true;
            } else {
                this.mostraQuadroAprov = false;
            }
        }
    };
</script>