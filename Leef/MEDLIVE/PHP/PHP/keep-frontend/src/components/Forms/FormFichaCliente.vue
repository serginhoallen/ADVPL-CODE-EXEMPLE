<template>
    <div>
        <v-alert
            type="error"
            :value="alerta.visivel"
            dense
            class="mt-3"
        >
            {{ alerta.mensagem }}
        </v-alert>
        <v-container>
            <v-form ref="form_cadastro">
                <h3>Dados Cadastrais</h3>
                <v-row>
                    <v-col cols="6">
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Razão Social"
                            v-model="ficha.razao_social"
                            :loading="formCadastro.loadingCNPJ"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Nome Fantasia"
                            v-model="ficha.fantasia"
                            :loading="formCadastro.loadingCNPJ"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            type="date"
                            label="Data Abertura"
                            v-model="ficha.dtabertura"
                            :loading="formCadastro.loadingCNPJ"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col cols="4">
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="CNPJ/CPF"
                            v-model="ficha.cnpjcpf"
                            v-mask="['###.###.###-##', '##.###.###/####-##']"
                            @blur.stop="buscaCNPJ"
                        />
                    </v-col>
                    <v-col cols="4">
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            @blur.stop="buscaEndereco"
                            dense
                            label="CEP"
                            v-model="ficha.cep"
                            v-mask="'##.###-###'"
                            :loading="formCadastro.loadingCNPJ"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col cols="4">
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Endereço"
                            v-model="ficha.endereco"
                            :loading="formCadastro.loadingEnd"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Bairro"
                            v-model="ficha.bairro"
                            :loading="formCadastro.loadingEnd"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            readonly
                            label="Cidade"
                            v-model="ficha.cidade"
                            :loading="formCadastro.loadingEnd"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            readonly
                            label="UF"
                            v-model="ficha.uf"
                            :loading="formCadastro.loadingEnd"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col cols="10">
                        <v-text-field dense label="WebSite" v-model="ficha.site" />
                    </v-col>
                    <v-col>
                        <v-text-field
                            type="number"
                            dense
                            label="Prioridade"
                            v-model="ficha.prioridade"
                        />
                    </v-col>
                </v-row>
                <v-divider></v-divider>
                <h3>Dados de Contato</h3>
                <v-row>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Contato Comercial"
                            v-model="ficha.nome_cont_com"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Cargo Comercial"
                            v-model="ficha.cargo_cont_com"
                        />
                    </v-col>
                    <v-col cols="3">
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Telefone Comercial"
                            v-model="ficha.fone_cont_com"
                            v-mask="['(##) ####-####', '(##) #####-####']"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Contato Financeiro"
                            v-model="ficha.nome_cont_fin"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Cargo Financeiro"
                            v-model="ficha.cargo_cont_fin"
                        />
                    </v-col>
                    <v-col cols="3">
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Telefone Financeiro"
                            v-model="ficha.fone_cont_fin"
                            v-mask="['(##) ####-####', '(##) #####-####']"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col cols="6">
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Email XML"
                            v-model="ficha.email_xml"
                        />
                    </v-col>
                    <v-col cols="6">
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Email Cobrança"
                            v-model="ficha.email_cobranca"
                        />
                    </v-col>
                </v-row>
                <v-divider></v-divider>
                <h3>Informações Adicionais</h3>
                <v-row>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Número de leitos"
                            v-model="ficha.leitos"
                            v-mask="'#####'"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="% Atendimento SUS"
                            v-model="ficha.atend_sus"
                            v-mask="'###'"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="% Atendimento Plano"
                            v-model="ficha.atend_plano"
                            v-mask="'###'"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="% Atendimento Particular"
                            v-model="ficha.atend_priv"
                            v-mask="'###'"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Referência"
                            v-model="ficha.referencia"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Compra Mensal"
                            v-model="ficha.compra_mensal"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <v-checkbox
                            dense
                            v-model="ficha.nefrologia"
                            class="mx-2"
                            label="Nefrologia"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            dense
                            v-model="ficha.banco_sangue"
                            class="mx-2"
                            label="Banco de sangue"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            dense
                            v-model="ficha.pronto_socorro"
                            class="mx-2"
                            label="Pronto socorro"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            dense
                            v-model="ficha.possui_uti"
                            class="mx-2"
                            label="Possui UTI"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            dense
                            v-model="ficha.bloco_cirurgico"
                            class="mx-2"
                            label="Bloco cirúrgico"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            dense
                            v-model="ficha.oncologia"
                            class="mx-2"
                            label="Oncologia"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                </v-row>
                <v-divider></v-divider>
                <v-row>
                    <v-col>
                        <v-text-field dense label="Fornecedor 1" v-model="ficha.fornecedor_1" />
                    </v-col>
                    <v-col>
                        <v-text-field dense label="Fornecedor %" v-model="ficha.fornecedor_perc_1" />
                    </v-col>
                    <v-col>
                        <vuetify-money
                            dense
                            label="Fornecedor R$"
                            v-model="ficha.fornecedor_valor_1"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <v-text-field dense label="Fornecedor 2" v-model="ficha.fornecedor_2" />
                    </v-col>
                    <v-col>
                        <v-text-field dense label="Fornecedor %" v-model="ficha.fornecedor_perc_2" />
                    </v-col>
                    <v-col>
                        <vuetify-money
                            dense
                            label="Fornecedor R$"
                            v-model="ficha.fornecedor_valor_2"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <v-text-field dense label="Fornecedor 3" v-model="ficha.fornecedor_3" />
                    </v-col>
                    <v-col>
                        <v-text-field dense label="Fornecedor %" v-model="ficha.fornecedor_perc_3" />
                    </v-col>
                    <v-col>
                        <vuetify-money
                            dense
                            label="Fornecedor R$"
                            v-model="ficha.fornecedor_valor_3"
                        />
                    </v-col>
                </v-row>
                <h3>Informações Comerciais</h3>
                <v-row>
                    <v-col>
                        <v-autocomplete
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            :items="vendedores_internos"
                            v-model="ficha.vendedor_interno"
                            item-text="A3_NOME"
                            item-value="A3_COD"
                            label="Vendedor Interno"
                        ></v-autocomplete>
                    </v-col>
                    <v-col>
                        <v-autocomplete
                            dense
                            :items="vendedores_externos"
                            v-model="ficha.vendedor_externo"
                            item-text="A3_NOME"
                            item-value="A3_COD"
                            label="Vendedor Externo"
                        ></v-autocomplete>
                    </v-col>
                    <v-col>
                        <v-select
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            :items="segmentos"
                            v-model="ficha.segmento"
                            label="Segmento"
                        ></v-select>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            dense
                            v-model="ficha.bionexo"
                            label="Bionexo"
                            true-value="T"
                            false-value="F"
                        ></v-checkbox>
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <vuetify-money
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Limite de crédito Sugerido"
                            v-model="ficha.limite_cred"
                        />
                    </v-col>
                    <v-col cols="3">
                        <v-checkbox
                            dense
                            v-model="ficha.possui_pedido"
                            label="Possui pedido"
                            true-value="T"
                            false-value="F"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <vuetify-money
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Valor Pedido"
                            v-model="ficha.valor_pedido"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Prazo solicitado"
                            v-model="ficha.prazo"
                        />
                    </v-col>
                    <v-col>
                        <v-select
                            dense
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            :items="classes_vend"
                            v-model="ficha.class_vend"
                            label="Classe de venda"
                        ></v-select>
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <file-drag-drop @fileinput="ficha.documentos = $event"/>
                    </v-col>
                </v-row>
            </v-form>
        </v-container>
        <v-container fluid>
            <v-row justify="end">
                <v-btn class="mr-2" @click="cancelar" color="red" dark>Cancelar</v-btn>
                <v-btn class="mr-2" @click="salvar" color="green" :dark="!existeFicha" :disabled="existeFicha">Salvar</v-btn>
            </v-row>
        </v-container>
    </div>
</template>

<script>
import Helpers from "@/services/HelpersService";
import FichaService from "@/services/FichaClienteService";
import CRMService from "@/services/CRMService";
import Permissoes from "@/mixins/Permissoes";
import FileDragDrop from "@/components/FileDragDrop";

export default {
    name: "FormFichaCliente",
    components: {FileDragDrop},
    props: {
        recno: { type: Number, default: null },
        prospect: { default: { US_CGC: "", US_NREDUZ: "" } },
    },
    mixins: [Permissoes],
    data() {
        return {
            existeFicha: false,
            isMounted: false,
            ficha: {},
            liberacao: {
                popup: false,
                texto: "",
                tipo: "",
            },
            form: {
                erro: false,
                mensagem: "",
            },
            formCadastro: {
                loadingEnd: false,
                loadingCNPJ: false,
            },
            formComercial: {
                modalBancos: false,
            },
            salvando: false,
            naturezas: [],
            grupos: [
                { value: "001", text: "Hospitais e Clínicas" },
                { value: "002", text: "Órgãos Públicos Estaduais RS" },
                { value: "003", text: "Demais Órgãos Públicos" },
                { value: "004", text: "Distribuidores/Revendedores" },
                { value: "005", text: "Revendedores Hospitalares" },
                { value: "007", text: "Demais Casos" },
            ],
            vendedores_internos: [],
            vendedores_externos: [],
            segmentos: [
                { value: "000001", text: "Público" },
                { value: "000002", text: "Privado" },
                { value: "000102", text: "Corporativo" },
            ],
            grupos_cliente: [],
            tipos_cliente: [
                { value: "F", text: "Consumidor Final" },
                { value: "L", text: "Produtor Rural" },
                { value: "R", text: "Revendedor" },
                { value: "S", text: "Solidário" },
                { value: "X", text: "Exportação" },
            ],
            contas: [],
            riscos: [
                { value: "A", text: "Risco A" },
                { value: "B", text: "Risco B" },
                { value: "C", text: "Risco C" },
                { value: "D", text: "Risco D" },
                { value: "E", text: "Risco E" },
            ],
            classes_vend: [
                { value: "A", text: "Classe A" },
                { value: "B", text: "Classe B" },
                { value: "C", text: "Classe C" },
            ],
            umvendidas: [
                { value: "1", text: "Primeira Unidade (1UM)" },
                { value: "2", text: "Segunda Unidade (2UM) Caixa" },
            ],
            modoabatimentos: [
                { value: "1", text: "Cálculo do sistema" },
                { value: "2", text: "Efetua Retenção" },
                { value: "3", text: "Não efetua retenção" },
            ],
            justificativas: [
                { value: "F", text: "Funcionário" },
                { value: "V", text: "A Vista" },
                { value: "C", text: "Empresa Cobrança" },
                { value: "P", text: "Órgão Público" },
            ],
            alerta: {
                visivel: false,
                mensagem: "",
            },
        };
    },
    methods: {
        cancelar() {
            this.reset();
            this.$emit("cancelado", null);
        },

        async salvar() {
            this.salvando = true;
            const valid = this.$refs.form_cadastro.validate()
            if (valid) {
                const dados = FichaService.preparaForm(this.ficha);
                let form = new FormData
                for ( let key in dados ) {
                    if (key !== 'documentos') {
                        form.append(key, dados[key]);
                    }
                }
                for (let index = 0; index < dados.documentos.length; index++) {
                    let file = dados.documentos[index];
                    form.append('documentos[' + index + ']', file);
                }
                const response = await FichaService.novaFicha(form);
                if (response.status == "201" || response.status == "200") {
                    this.$emit("salvo", dados);
                } else {
                    this.form.mensagem = response.data.mensagem;
                    this.form.erro = true;
                }
            } else {
                this.form.mensagem = "Existem campos não preenchidos!";
                this.form.erro = true;
            }
            this.salvando = false;
        },

        reset() {
            this.ficha = {
                razao_social: "",
                fantasia: "",
                cnpjcpf: "",
                insc_estadual: "",
                endereco: "",
                bairro: "",
                cod_cidade: "",
                cidade: "",
                uf: "",
                cep: "",
                site: "",
                nome_cont_com: "",
                cargo_cont_com: "",
                fone_cont_com: "",
                email_cont_com: "",
                nome_cont_fin: "",
                cargo_cont_fin: "",
                fone_cont_fin: "",
                email_cont_fin: "",
                email_xml: "",
                email_cobranca: "",
                contribuinte: "2",
                subst_tributaria: "N",
                cod_suframa: "N",
                grupo_trib: "",
                natureza: "",
                leitos: "",
                atend_sus: "",
                atend_priv: "",
                atend_plano: "",
                referencia: "",
                compra_mensal: "0",
                banco_sangue: "N",
                nefrologia: "N",
                pronto_socorro: "N",
                possui_uti: "N",
                bloco_cirurgico: "N",
                oncologia: "N",
                fornecedor_1: "",
                fornecedor_perc_1: 0,
                fornecedor_valor_1: 0,
                fornecedor_2: "",
                fornecedor_perc_2: 0,
                fornecedor_valor_2: 0,
                fornecedor_3: "",
                fornecedor_perc_3: 0,
                fornecedor_valor_3: 0,
                vendedor_interno: "",
                vendedor_externo: "",
                segmento: "",
                bionexo: "F",
                cod_tipo: "",
                tipo: "",
                cod_conta: "",
                desc_conta: "",
                risco: "",
                class_vend: "",
                limite_cred: "",
                possui_pedido: "N",
                valor_pedido: "0",
                prazo: "",
                grupo_cliente: "",
                observacoes: "",
                abatimposto: "",
                liberapf: "",
                umvendida: "",
                banco: "",
                agencia: "",
                conta: "",
                jussembanco: "",
                idprospect: "",
                dtabertura: "",
                prioridade: 10,
                documentos: []
            };
            this.alerta.visivel = false
            this.existeProtheus = false
        },

        async buscaEndereco() {
            if (this.ficha.cep.length != 10) return;
            this.formCadastro.loadingEnd = true;
            const response = await Helpers.viaCep(this.ficha.cep);
            if (response.status == "200") {
                this.ficha.endereco = response.data.logradouro;
                this.ficha.bairro = response.data.bairro;
                (this.ficha.cidade = response.data.localidade),
                    (this.ficha.cod_cidade = response.data.ibge.substring(2));
                this.ficha.uf = response.data.uf;
            }
            this.formCadastro.loadingEnd = false;
        },

        retornoCNPJ(err, data) {
            if (err) {
                this.formCadastro.loadingCNPJ = false;
                return;
            }
            this.ficha.razao_social = data.nome;
            this.ficha.fantasia = data.fantasia;
            this.ficha.cep = data.cep;
            this.ficha.dtabertura = data.abertura ? data.abertura.split('/').reverse().join('-') : '';
            if (this.ficha.cep) {
                this.buscaEndereco();
            }
            this.formCadastro.loadingCNPJ = false;
        },

        buscaCNPJ() {
            if (Helpers.somenteNumeros(this.ficha.cnpjcpf).length == 0) return;

            FichaService.verificarCNPJ(this.ficha.cnpjcpf).then(resp => {
                if (resp.status == "200" && resp.data.dados.length > 0) {
                    this.existeFicha = true
                    this.alerta.mensagem = "Cadastro Bloqueado. Já existe ficha para esse CNPJ";
                    this.alerta.visivel = true;
                } else {
                    this.existeFicha= false
                    this.alerta.visivel = false

                    //Valida Protheus
                    CRMService.getClientesProtheus({
                        A1_CGC: Helpers.somenteNumeros(this.ficha.cnpjcpf),
                    }).then((resp) => {
                        if (resp.status == "200" && resp.data.dados.length > 0) {
                            this.existeFicha = true
                            this.alerta.mensagem = "Cadastro Bloqueado. Cliente já cadastrado no Protheus: (" + resp.data.dados[0].A1_COD + "-" + resp.data.dados[0].A1_LOJA + ")";
                            this.alerta.visivel = true;
                        } else {
                            this.existeFicha = false
                            this.alerta.visivel = false
                        }
                    });
                }
            })

            if (Helpers.somenteNumeros(this.ficha.cnpjcpf).length != 14) return;

            FichaService.getLeitos(this.ficha.cnpjcpf).then(res => {
                this.ficha.leitos = res.data.dados.qtd_total
            })

            this.formCadastro.loadingCNPJ = true;
            Helpers.receitaWS(this.ficha.cnpjcpf, this.retornoCNPJ);
        },

        async montaCombos() {
            let response = null;
            response = await Helpers.comboSegmentos();
            this.grupos_cliente = response.data.dados;
            response = await Helpers.comboVendedores();
            this.vendedores_internos = response.data.dados.filter((item) => item.A3_TIPO == 'I');
            this.vendedores_externos = response.data.dados.filter((item) => item.A3_TIPO == 'E');
        },

        descTipo(event) {
            this.ficha.tipo = this.tipos_cliente.find(
                (v) => v.value == event
            ).text;
        },

        async carregar(val) {
            let id = val;
            if (id) {
                let ficha = await FichaService.ficha(id);
                if (!ficha) {
                    this.$emit("cancelado");
                } else {
                    this.ficha = ficha;
                }
            }
        },

        async editar() {
            const valid =
                this.$refs.form_cadastro.validate() &&
                this.$refs.form_contatos.validate() &&
                this.$refs.form_fiscal.validate() &&
                this.$refs.form_infoadic.validate() &&
                this.$refs.form_comercial.validate() &&
                this.$refs.form_obs.validate();
            if (valid) {
                const dados = FichaService.preparaForm(this.ficha);
                const response = await FichaService.editaFicha(
                    dados,
                    this.recno
                );
                if (response.status == "200") {
                    this.ficha = response.data.dados;
                }
                this.form.mensagem = response.data.mensagem;
                this.form.erro = true;
            }
        },
    },

    beforeMount() {
        this.montaCombos();
    },
    watch: {
        recno: {
            deep: true,
            immediate: true,
            handler: function (val, oldVal) {
                this.reset();
                if (val != oldVal) this.carregar(val);
            },
        },
        prospect: {
            deep: true,
            immediate: true,
            handler: function (val) {
                if (val && !this.recno) {
                    this.reset()
                    this.ficha.cnpjcpf = val.US_CGC;
                    this.ficha.fantasia = val.US_NREDUZ;
                    this.ficha.idprospect = val.R_E_C_N_O_;
                    this.ficha.email_cobranca = val.US_EMAIL;
                    if (this.ficha.cnpjcpf != "") {
                        this.buscaCNPJ();
                    }
                } else {
                    this.ficha = null;
                }
            },
        },
    },
};
</script>
