<template>
    <v-container fluid>
        <!-- Opções superiores -->
        <v-row>
            <v-col>
                <div class="top-drawer">
                    <div class="halfCircle" id="idocs" @click="documentos.popup = true">
                        <v-btn icon elevation="0" class="mt-n1">
                            <v-icon color="secondary" size="25">mdi-file</v-icon>
                        </v-btn>
                        <v-dialog 
                            v-model="documentos.popup"
                            max-width="800">
                            <v-card>
                                <v-toolbar dark color="primary" dense>
                                    <v-toolbar-title>Documentos</v-toolbar-title>
                                    <v-spacer></v-spacer>
                                    <v-btn class="ml-2" small color="secondary" @click="resetForm(); documentos.inserir = true">
                                        <v-icon>mdi-plus</v-icon>
                                        Adicionar
                                    </v-btn>
                                    <v-spacer></v-spacer>
                                    <v-text-field                
                                        v-model="documentos.search"
                                        prepend-icon="mdi-magnify"
                                        label="Buscar"                
                                        single-line                    
                                        hide-details 
                                        dense
                                        class="float-right search" 
                                    />
                                    <v-btn icon dark @click="documentos.popup = false">
                                        <v-icon>mdi-close</v-icon>
                                    </v-btn>
                                </v-toolbar>
                                <v-data-table 
                                    :loading="loadingDocumentos"
                                    dense
                                    :headers="documentos.headers"
                                    :items="documentos.itens"
                                    :search="documentos.search">
                                    <template v-slot:item.validade="{ item }">
                                        {{ (item.validade ? (new Date(item.validade)).toLocaleDateString() : '') }}
                                    </template>
                                    <template v-slot:item.tags="{ item }">
                                        <div v-if="item.tags">
                                            <v-chip small color="accent" class="ml-1" dark v-for="c in item.tags.split(',')" :key="c">{{ c }}</v-chip>
                                        </div>
                                    </template>
                                    <template v-slot:item.idarquivo="{ item }">
                                        <div class="d-flex">
                                            <v-btn small icon dark color="secondary" @click="downloadDoc(item)"><v-icon>mdi-download</v-icon></v-btn>
                                            <v-btn small icon color="error" dark @click="documentos.deleting = item; documentos.confirm = true"><v-icon>mdi-delete</v-icon></v-btn>
                                        </div> 
                                    </template>
                                </v-data-table>
                            </v-card>
                            <v-dialog v-model="documentos.confirm" persistent max-width="290">
                                <v-card>
                                    <v-card-title class="headline">Deletar arquivo?</v-card-title>
                                    <v-card-text>Tem certeza que deseja excluir o arquivo?</v-card-text>
                                    <v-card-actions>
                                    <v-spacer></v-spacer>
                                    <v-btn dark color="error darken-1" @click="documentos.confirm = false">Cancelar</v-btn>
                                    <v-btn dark color="green darken-1" @click="deleteDoc(); documentos.confirm = false">Confirmar</v-btn>
                                    </v-card-actions>
                                </v-card>
                            </v-dialog>
                            <v-dialog v-model="documentos.inserir" persistent max-width="600">
                                <v-card>
                                    <v-card-title>Inclusão de arquivos</v-card-title>
                                    <v-card-text>
                                        <v-container>
                                            <v-row>
                                                <v-col>
                                                    <file-drag-drop @fileinput="documentos.novo.arquivos = $event" />
                                                </v-col>
                                            </v-row>
                                            <v-row>
                                                <v-col>
                                                    <v-text-field v-model="documentos.novo.tags" label="Tags (Separar por vírgula)" dense/>
                                                </v-col>
                                                <v-col>
                                                    <v-text-field type="date" v-model="documentos.novo.validade" label="Validade" dense/>
                                                </v-col>
                                            </v-row>
                                        </v-container>
                                    </v-card-text>
                                    <v-card-actions>
                                    <v-spacer></v-spacer>
                                    <v-btn dark color="error darken-1" @click="documentos.inserir = false">Cancelar</v-btn>
                                    <v-btn dark color="green darken-1" @click="adicionaDoc(item); documentos.inserir = false">Confirmar</v-btn>
                                    </v-card-actions>
                                </v-card>
                            </v-dialog>
                        </v-dialog>
                    </div>
                </div>
            </v-col>
        </v-row>
        <!-- Informações gerais -->
        <v-row>
            <v-col class="borda-texto">
                <h1>{{ contrato.CN9_NUMERO }} / {{ contrato.CN9_MNOME }}</h1>
            </v-col>
        </v-row>
        <!-- Barra de status -->
        <v-row>
            <v-col cols="2">
                <status-card
                    icone="mdi-cash-usd"
                    cor="orange">
                    <template v-slot:header>
                        <p>Valor do Contrato</p>
                    </template>
                    <template v-slot:subheader>
                        <money readonly class="text-h6 font-weight-medium" :value="valor_contrato"></money>
                    </template>
                </status-card>
            </v-col>
            <v-col cols="2">
                <status-card
                    icone="mdi-google-analytics"
                    cor="green">
                    <template v-slot:header>
                        <p>Valor Medido</p>
                    </template>
                    <template v-slot:subheader>
                        <money readonly class="text-h6 font-weight-medium" :value="valor_medido"></money>
                    </template>
                </status-card>
            </v-col>
            <v-col cols="2">
                <status-card
                    icone="mdi-cash-register"
                    cor="yellow">
                    <template v-slot:header>
                        <p>Valor Faturado</p>
                    </template>
                    <template v-slot:subheader>
                        <money readonly class="text-h6 font-weight-medium" :value="valor_faturado"></money>
                    </template>
                </status-card>
            </v-col>
            <v-col cols="2">
                <status-card
                    icone="mdi-cash-marker"
                    cor="gray">
                    <template v-slot:header>
                        <p>Valor Pendente</p>
                    </template>
                    <template v-slot:subheader>
                        <money readonly class="text-h6 font-weight-medium" :value="valor_pendente"></money>
                    </template>
                </status-card>
            </v-col>
            <v-col cols="2">
                <status-card
                    icone="mdi-cash-refund"
                    cor="red">
                    <template v-slot:header>
                        <p>Valor Saldo</p>
                    </template>
                    <template v-slot:subheader>
                        <money readonly class="text-h6 font-weight-medium" :value="valor_saldo"></money>
                    </template>
                </status-card>
            </v-col>
            <v-col cols="2">
                <status-card
                    icone="mdi-clock"
                    cor="blue">
                    <template v-slot:header>
                        <p class="py-0">Situação</p>
                    </template>
                    <template v-slot:subheader>
                        <span class="text-h6 font-weight-medium black--text">{{ contrato.VIGENCIA }}</span>
                    </template>
                    <div class="px-0">
                        <v-container class="py-0">
                            <v-row class="py-0">
                                <v-col cols="4" class="py-0">
                                    <span class="datas font-weight-bold">Início: <span class="datas"> {{ formataData(contrato.CN9_DTINIC) }}</span> </span>
                                </v-col>
                                <v-col cols="4" class="py-0">
                                    <span class="datas font-weight-bold">Assinatura: {{ formataData(contrato.CN9_DTASSI) }}</span>
                                </v-col>
                                <v-col cols="4" class="py-0">
                                    <span class="datas font-weight-bold">Final: {{ formataData(contrato.CN9_DTFIM) }}</span>
                                </v-col>
                            </v-row>
                        </v-container>
                    </div>
                </status-card>
            </v-col>
        </v-row>
        <!-- Itens do contrato -->
        <v-row>
            <v-col>
                <v-toolbar flat>
                    <v-toolbar-title class="headline">Itens do Contrato</v-toolbar-title>                          
                    <v-spacer></v-spacer>
                    <v-text-field                
                        v-model="tabelaItens.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"                
                        single-line                    
                        hide-details 
                        dense
                        class="float-right search" 
                        width="300px"
                    />
                </v-toolbar>
                <v-data-table 
                    :loading="loadingContrato"
                    dense
                    :headers="tabelaItens.headers"
                    :items="contrato.itens"
                    :search="tabelaItens.search">
                    <template v-slot:item.VLRMEDIDA="{ item }">
                        <money class="text-right" readonly :value="(item.CNB_QTDMED * item.CNB_VLUNIT)" />
                    </template>
                    <template v-slot:item.VLRSALDO="{ item }">
                        <money class="text-right" readonly :value="(item.CNB_SLDMED * item.CNB_VLUNIT)" />
                    </template>
                    <template v-slot:item.CNB_VLTOT="{ item }"> 
                        <money class="text-right" readonly :value="item.CNB_VLTOT" />
                    </template>
                    <template v-slot:item.CNB_VLUNIT="{ item }"> 
                        <money class="text-right" readonly :value="Number(item.CNB_VLUNIT)" />
                    </template>
                </v-data-table>
            </v-col>
        </v-row>
        <!-- Faturamento Pendente -->
        <v-row>
            <v-col>
                <v-toolbar flat>
                    <v-toolbar-title class="headline">Faturamento Pendênte</v-toolbar-title>                          
                </v-toolbar>
                <faturamento-pendente v-if="contrato.CN9_NUMERO" :contrato="contrato.CN9_NUMERO" @vlrpendente="valor_pendente = $event" />
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <v-toolbar flat>
                    <v-toolbar-title class="headline">Itens de Pedido</v-toolbar-title>                          
                    <v-spacer></v-spacer>
                    <v-text-field                
                        v-model="tabelaPedidosItens.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"                
                        single-line                    
                        hide-details 
                        dense
                        class="float-right search" 
                    />
                </v-toolbar>
                <v-data-table 
                    :loading="loadingItens"
                    class="tabela_clientes"
                    dense
                    :headers="tabelaPedidosItens.headers"
                    :items="tabelaPedidosItens.dados"
                    :search="tabelaPedidosItens.search">
                    <template v-slot:item.VLRTOTAL="{ item }"> 
                        <money class="text-right" readonly :value="Number(item.VLRTOTAL)" />
                    </template>
                    <template v-slot:item.VLRUNIT="{ item }"> 
                        <money class="text-right" readonly :value="Number(item.VLRUNIT)" />
                    </template>
                    <template v-slot:item.CHAVENF="{ item }"> 
                        <v-btn icon @click="imprimirNF(item.CHAVENF)"><v-icon>mdi-printer</v-icon></v-btn>
                    </template>
                </v-data-table>
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <v-toolbar flat>
                    <v-toolbar-title class="headline">Interações Realizadas</v-toolbar-title>                          
                    <v-spacer></v-spacer>
                    <v-text-field                
                        v-model="tabelaInteracoes.search"
                        prepend-icon="mdi-magnify"
                        label="Buscar"                
                        single-line                    
                        hide-details 
                        dense
                        class="float-right search" 
                    />
                </v-toolbar>
                <v-data-table 
                    :loading="loadingItens"
                    class="tabela_clientes"
                    dense
                    :headers="tabelaInteracoes.headers"
                    :items="tabelaInteracoes.dados"
                    :search="tabelaInteracoes.search">
                    <template v-slot:item.usuario="{ item }"> 
                        {{ item.usuario.nome }}
                    </template>
                    <template v-slot:item.tipo_calc="{ item }"> 
                        {{ montaTipo(item) }}
                    </template>
                    <template v-slot:item.created_at="{ item }"> 
                        {{ formataData(item.created_at, true) }}
                    </template>
                </v-data-table>
            </v-col>
        </v-row>
    </v-container>
</template>

<script>
import moment from 'moment'

import Service from '@/services/LicitacaoService'
import StatusCard from '@/components/StatusCard'
import FaturamentoPendente from '@/views/licitacoes/FaturamentoPendente'
import ServiceFat from "@/services/FaturamentoService";
import FileDragDrop from "@/components/FileDragDrop";

export default {
    name: 'ContratosDashboard',
    components: {
        StatusCard,
        FaturamentoPendente,
        FileDragDrop
    },
    data() {
        return {
            loadingContrato: false,
            loadingItens: false,
            loadingInteracoes: false,
            loadingDocumentos: false,
            valor_medido: 0,
            valor_saldo: 0,
            valor_contrato: 0,
            valor_faturado: 0,
            valor_pendente: 0,
            contrato: {},
            pedidos: [],
            tabelaInteracoes: {
                headers: [
                    {text: 'Data', align: 'start', sortable: true, value: 'created_at'},
                    {text: 'Usuário', align: 'start', sortable: true, value: 'usuario'},
                    {text: 'Entidades', align: 'start', sortable: true, value: 'tipo_calc'},
                    {text: 'Interacao', align: 'start', sortable: true, value: 'interacao'}
                ],
                search: '',
                dados: []
            },
            tabelaItens: {
                headers: [
                    {text: 'Cód. Produto', align: 'start', sortable: true, value: 'CNB_PRODUT'},
                    {text: 'Produto', align: 'start', sortable: true, value: 'CNB_DESCRI'},
                    {text: 'Fabricante', align: 'start', sortable: true, value: 'FABRICANTE'},
                    {text: 'Qtd Contrato', align: 'end', sortable: true, value: 'CNB_QTDORI'},
                    {text: 'Valor Unit.', align: 'end', sortable: true, value: 'CNB_VLUNIT'},
                    {text: 'Valor Contrato', align: 'end', sortable: true, value: 'CNB_VLTOT'},
                    {text: 'Qtd Medida', align: 'end', sortable: true, value: 'CNB_QTDMED'},
                    {text: 'Valor Medida', align: 'end', sortable: true, value: 'VLRMEDIDA'},
                    {text: 'Saldo Medida', align: 'end', sortable: true, value: 'CNB_SLDMED'},
                    {text: 'Valor Saldo', align: 'end', sortable: true, value: 'VLRSALDO'},
                ],
                search: ''
            },
            tabelaPedidosItens: {
                headers: [
                    {text: 'Pedido', align: 'start', sortable: true, value: 'PEDIDO'},
                    {text: 'Cód. Produto', align: 'start', sortable: true, value: 'CODIGO'},
                    {text: 'Descrição', align: 'start', sortable: true, value: 'PRODUTO'},
                    {text: 'Item', align: 'start', sortable: true, value: 'ITEM'},
                    {text: 'Quantidade', align: 'end', sortable: true, value: 'QUANTIDADE'},
                    {text: 'Valor Unitário', align: 'end', sortable: true, value: 'VLRUNIT'},
                    {text: 'Valor Total', align: 'end', sortable: true, value: 'VLRTOTAL'},
                    {text: 'Número NF', align: 'center', sortable: true, value: 'NF'},
                    {text: 'Impressão NF', align: 'center', sortable: true, value: 'CHAVENF'},

                ],
                search: '',
                dados: []
            },
            documentos: {
                popup: false,
                search: '',
                headers: [
                    {text: 'Nome', align: 'start', sortable: true, value: 'nome'},
                    {text: 'Tags', align: 'start', sortable: true, value: 'tags'},
                    {text: 'Validade', align: 'start', sortable: true, value: 'validade'},
                    {text: 'Ações', align: 'center', sortable: true, value: 'idarquivo'}
                ],
                itens: [],
                novo: {
                    arquivos: [],
                    tags: '',
                    validade: null
                },
                confirm: false,
                deleting: null,
                inserir: false
            },
            recno: null,
        }
    },
    created() {
        this.recno = this.$route.params.id;
    },
    mounted() {
        this.carregar()
    },
    methods: {
        async carregar() {
            let resp = null;
            this.loadingContrato = true
            this.loadingItens = true
            this.loadingInteracoes = true
            this.loadingDocumentos = true
            resp = await Service.getContrato(this.recno)
            if (resp.status == 200) {
                this.contrato = resp.data.dados
                this.calcularCampos()
            }
            this.loadingContrato = false

            resp = await Service.getPedidosNotas(this.recno)
            if (resp.status == 200) {
                this.tabelaPedidosItens.dados = resp.data.dados
                this.contrato.valor_faturado = 0
                this.tabelaPedidosItens.dados.map((item) => {
                    this.valor_faturado += item.CHAVENF != '' ? parseFloat(item.VLRTOTAL || 0) : 0
                });
            }
            this.loadingItens = false

            resp = await Service.getInteracoesContrato(this.recno)
            if (resp.status == 200) {
                this.tabelaInteracoes.dados = resp.data.dados
            }
            this.loadingItens = false

            resp = await Service.getArquivosContrato(this.recno)
            if (resp.status == 200) {
                this.documentos.itens = resp.data.dados
            }
            this.loadingDocumentos = false
        },
        calcularCampos() {
            this.valor_medido = 0
            this.valor_saldo = 0,
            this.valor_contrato = 0
            this.contrato.itens.map((item) => {
                this.valor_medido += (item.CNB_QTDMED * item.CNB_VLUNIT)
                this.valor_saldo += (item.CNB_SLDMED * item.CNB_VLUNIT)
                this.valor_contrato += parseFloat(item.CNB_VLTOT)
                //Fabricante
                item.FABRICANTE = item.produto.B1_MFABR
            })
        },
        formataData(data, hora) {
            let format = 'DD/MM/YYYY'
            if (hora) {
                format += ' HH:mm'
            }
            return moment(data).format(format)
        },
        imprimirNF(chave) {
            ServiceFat.imprimirDanfe(chave).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.setAttribute('download', chave +'.pdf');
                document.body.appendChild(fileLink);
                fileLink.click();
            });   
        },
        montaTipo(item) {
            let array = []
            if (item.recno_produto) {
                array.push('Produto')
            }
            if (item.recno_cliente) {
                array.push('Cliente')
            }
            if (item.recno_contrato) {
                array.push('Contrato')
            }
            if (item.recno_pedido) {
                array.push('Pedido')
            }
            return array.join(', ')
        },
        downloadDoc(arquivo) {
            Service.downloadArquivoContrato(arquivo.idarquivo).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.setAttribute('download', arquivo.nome +'.pdf');
                document.body.appendChild(fileLink);
                fileLink.click();
            });   
        },
        deleteDoc() {
            Service.deletarArquivoContrato(this.documentos.deleting.idarquivo).then(resp => {
                if (resp.status == 200) {
                    Service.getArquivosContrato(this.recno).then(resp => {
                        if (resp.status == 200) {
                            this.documentos.itens = resp.data.dados
                        }
                    })
                }  
            })
        },
        adicionaDoc() {
            var form = new FormData
            for (let index = 0; index < this.documentos.novo.arquivos.length; index++) {
                let file = this.documentos.novo.arquivos[index];
                form.append('arquivos[' + index + ']', file);
            }
            form.set('tags', this.documentos.novo.tags)
            form.set('validade', this.documentos.novo.validade)
            form.set('contrato', this.recno)
            Service.novoArquivoContrato(form).then(() => {
                Service.getArquivosContrato(this.recno).then(resp2 => {
                    if (resp2.status == 200) {
                        this.documentos.itens = resp2.data.dados
                    }
                })
            })
        },
        resetForm() {
            this.documentos.novo = {
                arquivos: [],
                tags: '',
                validade: null
            }
        }
    }
}
</script>

<style scoped>
    .halfCircle {
        cursor: pointer;
        box-shadow: 2px 5px 8px 2px rgba(14, 13, 13, 0.45);
        color: black;
        height: 30px;
        width: 60px;
        border-radius: 0 0 150px 150px;
        transition: 0.65s;
        background: white;
    }
    .top-drawer {
        margin-top: -36px;
        text-align: center;
        width: 100%;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    .borda-texto{
        text-align: center;
        font-size:14px;
        text-shadow: black 2px 3px 3px; 
    }
    .datas {
        font-size: 8px;
    }
</style>

