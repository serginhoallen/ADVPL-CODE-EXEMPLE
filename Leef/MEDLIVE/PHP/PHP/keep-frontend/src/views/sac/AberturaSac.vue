<template>
    <v-container fluid>
        <v-form ref="form">
            <v-card :loading="loadingCliente" shaped>
                <v-container fluid>
                    <span>Dados Cliente</span>
                    <v-divider class="mt-7" />
                    <v-row justify="center" class="mt-3" dense>
                        <v-col cols="2">
                            <div class="t-label">Cód Loja</div>
                            <a class="t-text" target="_blank" :href="'http://consultas.medlive.local/pesquisacliente/consulta.php?id=' + cliente.R_E_C_N_O_">{{ cliente.A1_COD + "-" + cliente.A1_LOJA }}</a>
                        </v-col>
                        <v-col cols="7">
                            <div class="t-label">Cliente</div>
                            <div class="t-text">
                                <v-btn style="margin-top: -5px" target="_blank" :to="{ name: 'Cliente', params: { id: cliente.R_E_C_N_O_ }, }" icon>
                                    <v-icon color="cyan"
                                        >mdi-card-account-details</v-icon
                                    >
                                </v-btn>
                                {{ cliente.A1_NOME }}
                            </div>
                        </v-col>
                        <v-col cols="3">
                            <div class="t-label">CNPJ</div>
                            <div class="t-text" v-text="cliente.A1_CGC"></div>
                        </v-col>
                    </v-row>
                    <v-row dense justify="center">
                        <v-col cols="2">
                            <div class="t-label">Telefone</div>
                            <div class="t-text" v-text="cliente.A1_TEL" />
                        </v-col>
                        <v-col cols="7">
                            <div class="t-label">Localização</div>
                            <div
                                class="t-text"
                                v-text="cliente.A1_MUN + '/' + cliente.A1_EST"
                            />
                        </v-col>
                        <v-col cols="3">
                            <div class="t-label">Vendedor</div>
                            <div class="t-text" v-text="cliente.vendedor.A3_NOME" />
                        </v-col>
                    </v-row>
                </v-container>
            </v-card>
            <v-card class="my-4" shaped>
                <v-container fluid>
                    <span>Dados Contato</span>
                    <v-divider class="mt-7" />
                    <v-row justify="center" class="mt-3" dense>
                        <v-col>
                            <v-combobox
                                :loading="loadingContatos"
                                @change="carregaInfoContato"
                                item-text="U5_CONTAT"
                                :items="contatos.dados"
                                v-model.lazy="sac.contato.nome"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                label="Solicitante (Cliente)"
                                clearable
                                return-object
                            />
                        </v-col>
                        <v-col>
                            <v-text-field
                                label="Telefone"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                v-model.lazy="sac.contato.telefone"
                                v-mask="['(##) ####-####', '(##) #####-####']"
                            />
                        </v-col>
                        <v-col>
                            <v-text-field
                                label="Cargo"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                v-model.lazy="sac.contato.cargo"
                            />
                        </v-col>
                        <v-col>
                            <v-text-field
                                label="Setor"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                v-model.lazy="sac.contato.setor"
                            />
                        </v-col>
                        <v-col>
                            <v-text-field
                                label="Email"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                v-model.lazy="sac.contato.email"
                            />
                        </v-col>
                    </v-row>
                </v-container>
            </v-card>
            <v-card shaped>
                <v-container fluid>
                    <span>Dados Chamado</span>
                    <v-divider class="mt-7"></v-divider>
                    <v-row dense justify="center" class="mt-3">
                        <v-col cols="2">
                            <v-select
                                label="Origem"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                v-model.lazy="sac.idorigem"
                                item-text="valor"
                                item-value="id"
                                :items="combos.origens"
                            />
                        </v-col>
                        <v-col cols="2">
                            <v-autocomplete
                                label="Nota Fiscal Origem"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                v-model.lazy="sac.notasfiscais"
                                item-text="F2_DOC"
                                item-value="F2_DOC"
                                :items="combos.notassaida"
                                @change="carregaComboProdutos"
                            />
                        </v-col>
                        <v-col cols="2">
                            <v-select
                                label="Motivo"
                                v-model.lazy="sac.idmotivo"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                item-text="valor"
                                item-value="id"
                                :items="combos.motivos"
                                @input="changeMotivo"
                            />
                        </v-col>
                        <v-col cols="2">
                            <v-select
                                label="Descrição Ocorrido"
                                v-model="sac.idocorrido"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                item-text="valor"
                                item-value="id"
                                :items="combos.ocorrencias"
                            />
                        </v-col>
                        <v-col cols="2">
                            <vuetify-money
                                v-model.lazy="sac.vlr_origem"
                                label="Valor NF Origem"
                            />
                        </v-col>
                        <v-col cols="2">
                            <vuetify-money
                                v-model="sac.vlr_itens"
                                label="Valor Devolução"
                            />
                        </v-col>
                    </v-row> 
                    <v-row>
                        <v-col>
                            <v-data-table 
                                :headers="notafiscal.headers"
                                :items="notafiscal.itens"
                                :loading="notafiscal.loadProdutos"
                                loader-height="1"
                                show-select
                                item-key="R_E_C_N_O_"
                                v-model.lazy="notafiscal.itensSel"
                                disable-pagination
                                hide-default-footer
                                dense
                            >
                                <template v-slot:[`item.D2_COD`]="{ item }">
                                    {{ item.D2_COD + ' - ' + item.produto.B1_DESC }}
                                </template>
                                <template v-slot:[`item.D2_QUANT`]="{ item }">
                                    {{ parseInt(item.D2_QUANT) }}
                                </template>
                                <template v-slot:[`item.D2_PRCVEN`]="{ item }">
                                    {{ 'R$ ' + Number(item.D2_PRCVEN).toLocaleString() }}
                                </template>
                                <template v-slot:[`item.D2_TOTAL`]="{ item }">
                                    {{ 'R$ ' + Number(item.D2_TOTAL).toLocaleString() }}
                                </template> 
                                <template v-slot:top>
                                    <h3 class="text-center">Itens de SAC</h3>
                                </template>
                            </v-data-table>
                            <v-divider />
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-alert 
                                class="justify-center" 
                                type="error" 
                                v-show="valSemProduto" 
                                dense>
                                Tipo de SAC difere de "Suporte", marque pelo menos um Item de SAC
                            </v-alert>
                        </v-col>
                    </v-row>
                    <v-row justify="center" dense>
                        <v-col cols="8">
                            <v-textarea
                                v-model.lazy="sac.relato"
                                label="Relato do Ocorrido"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                :counter="3000"
                            />
                        </v-col>
                        <v-col>
                            <v-autocomplete
                                label="Tipo"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                v-model.lazy="sac.idtipo"
                                item-text="valor"
                                item-value="id"
                                :items="combos.tipos"
                            />
                            <v-autocomplete
                                label="Prioridade"
                                :rules="[(v) => !!v || 'Campo Obrigatório!']"
                                v-model.lazy="sac.idprioridade"
                                item-text="valor"
                                item-value="id"
                                :items="combos.prioridades"
                            />
                        </v-col>
                    </v-row>
                    <v-row dense justify="center">
                        <v-col cols="8">
                            <file-drag-drop
                                :flat="true"
                                :chips="true"
                                @fileinput="sac.arquivos = $event"
                            />
                        </v-col>
                    </v-row>
                    <v-row justify="center" dense>
                        <v-btn color="secondary" :to="{ name: 'SAC' }"><v-icon left>mdi-close</v-icon>Cancelar</v-btn>
                        <v-btn color="success" class="mx-4" @click="salvar"><v-icon left>mdi-floppy</v-icon>Salvar</v-btn>
                    </v-row>
                </v-container>
                <v-dialog v-model="popupAbertura" max-width="400" persistent>
                    <v-card style="background-color: #224c62">
                        <v-card-text>
                            <v-container v-if="loadingNewSac == false">
                                <v-row>
                                    <v-col><h2 style=" color: white; text-align: center;"></h2></v-col>
                                </v-row>
                                <v-row justify="center">
                                    <v-col cols="7">
                                        <v-btn x-large color="secondary" :to="{ name: 'Editar SAC', params: { id: sac.protocolo } }">Visualizar SAC Aberto</v-btn>
                                    </v-col>
                                </v-row>
                                <v-row justify="center">
                                    <v-col cols="6">
                                        <v-btn x-large color="secondary" :to="{ name: 'SAC' }">Voltar para Lista</v-btn>
                                    </v-col>
                                </v-row>
                            </v-container>
                            <v-container v-if="loadingNewSac == true">
                                <v-row>
                                    <v-col>
                                        <v-col>
                                            <h2 style="color: white; text-align: center;">
                                                Gerando novo SAC...
                                            </h2>
                                        </v-col>
                                    </v-col>
                                </v-row>
                                <v-row justify="center">
                                    <v-col cols="2">
                                        <v-progress-circular
                                            indeterminate
                                            color="accent"
                                        />
                                    </v-col>
                                </v-row>
                            </v-container>
                        </v-card-text>
                    </v-card>
                </v-dialog>
            </v-card>
        </v-form>
    </v-container>
</template>

<script>
import Service from "@/services/SacService";
import Helpers from "@/services/HelpersService";
import ClienteService from "@/services/CRMService";
import ContatosService from "@/services/ClienteService";
import FileDragDrop from "@/components/FileDragDrop";

export default {
    name: "AberturaSac",
    components: {
        FileDragDrop,
    },
    data() {
        return {
            loadingCliente: false,
            loadingContatos: false,
            loadingNewSac: true,
            popupAbertura: false,
            valSemProduto: false,
            cliente: { A1_NOME: "", A1_TEL: "", A1_CGC: "", A1_COD: "", A1_LOJA: "", A1_EST: "", A1_MUN: "", vendedor: { A3_NOME: "" } },
            contatos: [],
            combos: { origens: [], motivos: [], ocorrencias: [], notassaida: [], tipos: [], prioridades: []  },
            sac: {
                arquivos: [],
                protocolo: "0",
                contato: {
                    nome: "",
                    telefone: "",
                    email: "",
                    setor: "",
                    cargo: "",
                },
                idorigem: null,
                idmotivo: null,
                idocorrido: null,
                relato: "",
                recno_sa1: "",
                recno_su5: "",
                status: "",
                idusuario: "",
                vlr_itens: 0,
                vlr_origem: 0
            },
            notafiscal: {
                loadProdutos: false,
                headers: [
                    { text: "Produto", align: "left", sortable: false, value: "D2_COD" },
                    { text: "Quantidade", align: "right", sortable: false, value: "D2_QUANT" },
                    { text: "Valor Unit.", align: "right", sortable: false, value: "D2_PRCVEN" },
                    { text: "Valor Total", align: "right", sortable: false, value: "D2_TOTAL" }
                ],
                itens: [],
                itensSel: []
            }
        };
    },

    created() {
        this.sac.idusuario = JSON.parse(
            localStorage.getItem("usuario")
        ).idusuario;
        this.loadingCliente = true;
        this.loadingContatos = true;
        ClienteService.getClientesProtheus({
            A1_COD: this.$route.query.cliente,
            A1_LOJA: this.$route.query.loja,
        }).then((res) => {
            this.cliente = res.data.dados[0];
            this.sac.recno_sa1 = res.data.dados[0].R_E_C_N_O_;
            this.loadingCliente = false;
        });
        ContatosService.getContatos(
            this.$route.query.cliente,
            this.$route.query.loja
        ).then((res) => {
            this.contatos.dados = res.data.dados;
            this.loadingContatos = false;
        });
        this.carregaCombos();
    },

    methods: {
        carregaCombos() {
            Helpers.getTabGenerica("T1").then((res) => {
                this.combos.origens = res.data.dados;
            });
            Helpers.getTabGenerica("T2").then((res) => {
                this.combos.motivos = res.data.dados;
            });
            Helpers.getTabGenerica("T3").then((res) => {
                this.combos.ocorrencias = res.data.dados;
            });
            Helpers.getTabGenerica("T16").then((res) => {
                this.combos.tipos = res.data.dados;
            });
            Helpers.getTabGenerica("T17").then((res) => {
                this.combos.prioridades = res.data.dados;
            });
            Helpers.comboNotasSaida(this.$route.query.cliente).then((res) => {
                this.combos.notassaida = res.data.dados;
            });
        },
        async salvar() {
            this.valSemProduto = false
            if (!this.$refs.form.validate()) return;
            //Tratamento dosprodutos
            let produtos = []
            if (this.notafiscal.itensSel.length == 0) {
                if (this.sac.idtipo != 251) {
                    this.valSemProduto = true
                    return;
                }
            } else {
                this.notafiscal.itensSel.forEach(i => {
                    produtos.push({
                        recno: i.produto.R_E_C_N_O_,
                        cod: i.D2_COD,
                        qtd: i.D2_QUANT,
                        vlrunit: i.D2_PRCVEN,
                        vlrtotal: i.D2_TOTAL
                    })
                })
            }
            this.popupAbertura = true;
            //Tratamento dos  Contatos
            let contato = { ...this.sac.contato };
            contato.codigo = this.cliente.A1_COD;
            contato.loja = this.cliente.A1_LOJA;
            contato.telefone = Helpers.somenteNumeros(contato.telefone)
            const res = await Service.newSac({
                idusuario: this.sac.idusuario,
                recno_sa1: this.sac.recno_sa1,
                recno_su5: this.sac.recno_su5,
                status: "Novo",
                idmotivo: this.sac.idmotivo,
                idocorrido: this.sac.idocorrido,
                relato: this.sac.relato,
                idorigem: this.sac.idorigem,
                contato: contato,
                notasfiscais: this.sac.notasfiscais,
                vlr_origem: this.sac.vlr_origem,
                vlr_itens: this.sac.vlr_itens,
                idtipo: this.sac.idtipo,
                idprioridade: this.sac.idprioridade,
                produtos: produtos
            })
            console.log(res)
            if (res.status != 201) {
                alert('Falha na crição do chamado.')
                this.popupAbertura = false;
                return
            }
            this.sac.protocolo = res.data.dados.idsac;

            //Inserção dos Arquivos
            if (this.sac.arquivos.length > 0) {
                var form = new FormData();
                for (let index = 0; index < this.sac.arquivos.length; index++) {
                    let file = this.sac.arquivos[index];
                    form.append("arquivos[" + index + "]", file);
                }
                form.set("idsac", this.sac.protocolo);
                await Service.addArquivo(form).then(() => {});
            }

            this.loadingNewSac = false;
        },

        carregaInfoContato(e) {
            if (!e) {
                this.sac.contato = {
                    cargo: "",
                    email: "",
                    nome: "",
                    setor: "",
                    telefone: ""
                }
            } else {
                this.sac.contato.nome = e.U5_CONTAT || this.sac.contato.nome;
                this.sac.contato.telefone = e.U5_FONE;
                this.sac.contato.setor = e.U5_SETOR;
                this.sac.contato.email = e.U5_EMAIL;
                this.sac.contato.cargo = e.U5_NOMEF;
                this.sac.recno_su5 = e.R_E_C_N_O_;
                this.$forceUpdate()
            }
        },

        carregaComboProdutos() {
            this.valSemProduto = false
            this.sac.vlr_itens = 0
            this.notafiscal.itens = []
            this.sac.vlr_origem = 0
            if (this.sac.notasfiscais) {
                this.notafiscal.loadProdutos = true
                const nf = this.combos.notassaida.find(i => i.F2_DOC == this.sac.notasfiscais)
                Service.getDadosNF(nf.R_E_C_N_O_).then((res) => {
                    this.notafiscal.itens = res.data.dados.itens;
                    this.sac.vlr_origem = res.data.dados.F2_VALBRUT
                }).finally(() => {
                    this.notafiscal.loadProdutos = false
                });   
            }
        },

        filterObject(item, queryText, itemText) {
            return (
                item.B1_COD.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1 || item.B1_DESC.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1
            );
        },

        changeMotivo() {
            Helpers.getTabGenerica('T2', null, true).then(res=>{
                let mot = res.data.dados.find(i => i.id == this.sac.idmotivo)
                if (mot) {
                    this.combos.ocorrencias = []    
                    Helpers.getTabGenerica('T3', null, true).then(res=>{
                        let descricoes = res.data.dados
                        mot.filhos.forEach(i => {
                            let obj = descricoes.find(j => j.id == i.id)
                            if (obj) {
                                this.combos.ocorrencias.push(obj)
                            }
                        })
                    })
                }
            })
        }
    },
};
</script>

<style scoped>
span {
    position: absolute;
    top: 12px;
    left: 12px;
    font-size: 16px;
    opacity: 0.65;
}
</style>
