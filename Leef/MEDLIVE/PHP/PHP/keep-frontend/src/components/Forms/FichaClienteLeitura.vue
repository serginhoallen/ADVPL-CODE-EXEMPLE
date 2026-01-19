<template>
    <div>
        <v-stepper>
            <v-stepper-header>
                <v-stepper-step step="1" editable>Dados Cadastrais</v-stepper-step>
                <v-stepper-step step="2" editable>Contatos</v-stepper-step>
                <v-stepper-step step="3" editable>Dados Fiscais</v-stepper-step>
                <v-stepper-step step="4" editable>Informações adicionais</v-stepper-step>
                <v-stepper-step step="5" editable>Informações Comerciais</v-stepper-step>
                <v-stepper-step step="6" editable>Observações</v-stepper-step>
            </v-stepper-header>
            <v-stepper-items>
                <v-stepper-content step="1">
                    <v-form ref="form_cadastro">
                        <v-row>
                            <v-col cols="6">
                                <v-text-field
                                    readonly
                                    dense
                                    label="Razão Social"
                                    v-model="ficha.razao_social" 
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Nome Fantasia"
                                    v-model="ficha.fantasia" 
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    type="date"
                                    label="Data Abertura"
                                    v-model="ficha.dtabertura" 
                                />
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col cols="4">
                                <v-text-field
                                    readonly
                                    dense
                                    label="CNPJ/CPF"
                                    v-model="ficha.cnpjcpf"
                                    v-mask="['###.###.###-##', '##.###.###/####-##']"
                                />
                            </v-col>
                            <v-col cols="4">
                                <v-text-field
                                    readonly
                                    type="text"
                                    dense
                                    label="Inscrição estadual"
                                    v-model="ficha.insc_estadual"
                                />
                            </v-col>
                            <v-col cols="4">
                                <v-text-field
                                    readonly
                                    @blur.stop="buscaEndereco"
                                    dense
                                    label="CEP"
                                    v-model="ficha.cep" 
                                    v-mask="'##.###-###'"
                                />
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col cols="4">
                                <v-text-field
                                    readonly
                                    dense
                                    label="Endereço"
                                    v-model="ficha.endereco"
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Bairro"
                                    v-model="ficha.bairro" 
                                />
                            </v-col>
                            <v-col>
                                 <v-text-field
                                    readonly
                                    dense
                                    label="Cidade"
                                    v-model="ficha.cidade" 
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    dense
                                    readonly
                                    label="UF"
                                    v-model="ficha.uf" 
                                />
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col cols="10">
                                <v-text-field
                                    readonly
                                    dense
                                    label="WebSite"
                                    v-model="ficha.site" 
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    readonly
                                    type="number"
                                    dense
                                    label="Prioridade"
                                    v-model="ficha.prioridade" 
                                />
                            </v-col>
                        </v-row>
                    </v-form>
                </v-stepper-content>
                <v-stepper-content step="2">
                    <v-form ref="form_contatos">
                        <v-row>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Contato Comercial"
                                    v-model="ficha.nome_cont_com" 
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Cargo Comercial"
                                    v-model="ficha.cargo_cont_com" 
                                />
                            </v-col>
                            <v-col cols="3">
                                <v-text-field
                                    readonly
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
                                    readonly
                                    dense
                                    label="Contato Financeiro"
                                    v-model="ficha.nome_cont_fin" 
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Cargo Financeiro"
                                    v-model="ficha.cargo_cont_fin" 
                                />
                            </v-col>
                            <v-col cols="3">
                                <v-text-field
                                    readonly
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
                                    readonly
                                    dense
                                    label="Email XML"
                                    v-model="ficha.email_xml" 
                                />
                            </v-col>
                            <v-col cols="6">
                                <v-text-field
                                    readonly
                                    dense
                                    label="Email Cobrança"
                                    v-model="ficha.email_cobranca" 
                                />
                            </v-col>
                        </v-row>
                    </v-form>
                </v-stepper-content>
                <v-stepper-content step="3">
                    <v-form ref="form_fiscal">
                        <v-row>
                            <v-col><v-checkbox v-model="ficha.contribuinte" class="mx-2" label="Contribuinte" true-value="1" false-value="2"></v-checkbox></v-col>
                            <v-col><v-checkbox v-model="ficha.subst_tributaria" class="mx-2" label="Subt. tributária" true-value="S" false-value="N"></v-checkbox></v-col>
                            <v-col><v-checkbox v-model="ficha.cod_suframa" class="mx-2" label="Cod. Suframa" true-value="S" false-value="N"></v-checkbox></v-col>
                            <v-col><v-checkbox v-model="ficha.liberapf" class="mx-2" label="Liberar PF" true-value="S" false-value="N"></v-checkbox></v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-autocomplete
                                    readonly
                                    dense
                                    :items="naturezas"
                                    v-model="ficha.natureza"
                                    item-text="ED_DESCRIC"
                                    item-value="ED_CODIGO"
                                    label="Natureza Operação">
                                </v-autocomplete>
                            </v-col>
                            <v-col>
                                <v-autocomplete
                                    readonly
                                    dense
                                    :items="grupos"
                                    v-model="ficha.grupo_trib"
                                    label="Grupo Tributário">
                                </v-autocomplete>
                            </v-col>
                            <v-col>
                                <v-autocomplete
                                    readonly
                                    dense
                                    :items="tipos_cliente"
                                    v-model="ficha.cod_tipo"
                                    @input="descTipo"
                                    label="Tipo de cliente">
                                </v-autocomplete>
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-select
                                    readonly
                                    dense
                                    :items="umvendidas"
                                    v-model="ficha.umvendida"
                                    label="UM Vendida">
                                </v-select>
                            </v-col>
                            <v-col>
                                <v-select
                                    readonly
                                    dense
                                    :items="modoabatimentos"
                                    v-model="ficha.abatimposto"
                                    label="Modo Abatimento Imposto">
                                </v-select>
                            </v-col>
                        </v-row>
                    </v-form>
                </v-stepper-content>
                <v-stepper-content step="4">
                    <v-form ref="form_infoadic">
                        <v-row>
                           <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Número de leitos"
                                    v-model="ficha.leitos" 
                                    v-mask="'#####'"
                                />
                            </v-col> 
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="% Atendimento SUS"
                                    v-model="ficha.atend_sus" 
                                    v-mask="'###'" 
                                />
                            </v-col> 
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="% Atendimento Plano"
                                    v-model="ficha.atend_plano"
                                    v-mask="'###'" 
                                />
                            </v-col> 
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="% Atendimento Particular"
                                    v-model="ficha.atend_priv" 
                                    v-mask="'###'" 
                                />
                            </v-col> 
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Referência"
                                    v-model="ficha.referencia" 
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Compra Mensal"
                                    v-model="ficha.compra_mensal" 
                                />
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col><v-checkbox readonly dense v-model="ficha.nefrologia" class="mx-2" label="Nefrologia" true-value="S" false-value="N"></v-checkbox></v-col>
                            <v-col><v-checkbox readonly dense v-model="ficha.banco_sangue" class="mx-2" label="Banco de sangue" true-value="S" false-value="N"></v-checkbox></v-col>
                            <v-col><v-checkbox readonly dense v-model="ficha.pronto_socorro" class="mx-2" label="Pronto socorro" true-value="S" false-value="N"></v-checkbox></v-col>
                            <v-col><v-checkbox readonly dense v-model="ficha.possui_uti" class="mx-2" label="Possui UTI" true-value="S" false-value="N"></v-checkbox></v-col>
                            <v-col><v-checkbox readonly dense v-model="ficha.bloco_cirurgico" class="mx-2" label="Bloco cirúrgico" true-value="S" false-value="N"></v-checkbox></v-col>
                            <v-col><v-checkbox readonly dense v-model="ficha.oncologia" class="mx-2" label="Oncologia" true-value="S" false-value="N"></v-checkbox></v-col>
                        </v-row>
                        <v-divider></v-divider>
                        <v-row>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Fornecedor 1"
                                    v-model="ficha.fornecedor_1" 
                                />
                            </v-col> 
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Fornecedor %"
                                    v-model="ficha.fornecedor_perc_1" 
                                />
                            </v-col> 
                            <v-col>
                                <vuetify-money
                                    readonly
                                    dense
                                    label="Fornecedor R$"
                                    v-model="ficha.fornecedor_valor_1" 
                                />
                            </v-col> 
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Fornecedor 2"
                                    v-model="ficha.fornecedor_2" 
                                />
                            </v-col> 
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Fornecedor %"
                                    v-model="ficha.fornecedor_perc_2" 
                                />
                            </v-col> 
                            <v-col>
                                <vuetify-money
                                    readonly
                                    dense
                                    label="Fornecedor R$"
                                    v-model="ficha.fornecedor_valor_2" 
                                />
                            </v-col> 
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Fornecedor 3"
                                    v-model="ficha.fornecedor_3" 
                                />
                            </v-col> 
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Fornecedor %"
                                    v-model="ficha.fornecedor_perc_3" 
                                />
                            </v-col> 
                            <v-col>
                                <vuetify-money
                                    readonly
                                    dense
                                    label="Fornecedor R$"
                                    v-model="ficha.fornecedor_valor_3" 
                                />
                            </v-col> 
                        </v-row>
                    </v-form>
                </v-stepper-content>
                <v-stepper-content step="5">
                    <v-form ref="form_comercial">
                        <v-row>
                            <v-col>
                                <v-autocomplete
                                    readonly
                                    dense
                                    :items="vendedores"
                                    v-model="ficha.vendedor_interno"
                                    item-text="A3_NOME"
                                    item-value="A3_COD"
                                    label="Vendedor Interno">
                                </v-autocomplete>
                            </v-col>
                            <v-col>
                                <v-autocomplete
                                    readonly
                                    dense
                                    :items="vendedores"
                                    v-model="ficha.vendedor_externo"
                                    item-text="A3_NOME"
                                    item-value="A3_COD"
                                    label="Vendedor Externo">
                                </v-autocomplete>
                            </v-col>
                            <v-col>
                                <v-select
                                    readonly
                                    dense
                                    :items="segmentos"
                                    v-model="ficha.segmento"
                                    label="Segmento">
                                </v-select>
                            </v-col>
                            <v-col>
                                <v-checkbox readonly dense v-model="ficha.bionexo" label="Bionexo" true-value="T" false-value="F"></v-checkbox>
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <vuetify-money
                                    readonly
                                    dense
                                    label="Limite de crédito Sugerido"
                                    v-model="ficha.limite_cred" 
                                />
                            </v-col>
                            <v-col cols="3">
                                <v-checkbox readonly dense v-model="ficha.possui_pedido" label="Possui pedido" true-value="T" false-value="F"></v-checkbox>
                            </v-col>
                            <v-col>
                                <vuetify-money
                                    readonly
                                    dense
                                    label="Valor Pedido"
                                    v-model="ficha.valor_pedido" 
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    readonly
                                    dense
                                    label="Prazo solicitado"
                                    v-model="ficha.prazo" 
                                />
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-autocomplete
                                    readonly
                                    dense
                                    :items="grupos_cliente"
                                    item-text="X5_DESCRI"
                                    item-value="X5_CHAVE"
                                    v-model="ficha.grupo_cliente"
                                    label="Grupo do cliente">
                                </v-autocomplete>
                            </v-col>
                            <v-col>
                                <v-autocomplete
                                    readonly
                                    dense
                                    :items="contas"
                                    v-model="ficha.cod_conta"
                                    item-text="CT1_DESC01"
                                    item-value="CT1_CONTA"
                                    @input="descConta"
                                    label="Conta Contábil">
                                </v-autocomplete>
                            </v-col>
                            <v-col>
                                <v-select
                                    readonly
                                    dense
                                    :items="riscos"
                                    v-model="ficha.risco"
                                    label="Risco">
                                </v-select>
                            </v-col>
                            <v-col>
                                <v-select
                                    readonly
                                    dense
                                    :items="classes_vend"
                                    v-model="ficha.class_vend"
                                    label="Classe de venda">
                                </v-select>
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-text-field
                                    dense
                                    label="Banco"
                                    v-model="ficha.banco" 
                                    clearable
                                    readonly
                                    append-icon="mdi-plus"
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    dense
                                    label="Agência"
                                    v-model="ficha.agencia" 
                                    disabled
                                />
                            </v-col>
                            <v-col>
                                <v-text-field
                                    dense
                                    label="Conta"
                                    v-model="ficha.conta" 
                                    disabled
                                />
                            </v-col>
                            <v-col>
                                <v-select
                                    readonly
                                    dense
                                    :items="justificativas"
                                    v-model="ficha.jussembanco"
                                    label="Justificativa sem Banco"
                                    clearable>
                                </v-select>
                            </v-col>
                        </v-row>
                    </v-form>
                </v-stepper-content>
                <v-stepper-content step="6">
                    <v-form ref="form_obs">
                        <v-row>
                            <v-col>
                                <p><strong>Documentação necessária</strong></p>
                                <p><strong>Técnica: </strong> CRF / CRO / CRM D. RESP. TEC. / ALVARÁ SANITÁRIO / ALVARÁ LICENÇA/LOCALIZAÇÃO</p>
                                <p><strong>Financeira/Contábil: </strong> 2 ULT BALANÇO e DRE / 3 ULT BALANCETES</p>
                            </v-col>
                            <v-col>
                                <v-textarea readonly dense label="Observações" v-model="ficha.observacoes"></v-textarea>
                            </v-col>
                        </v-row>
                    </v-form>
                </v-stepper-content>
            </v-stepper-items>
        </v-stepper>
    </div>
</template>

<script>
import Helpers from '@/services/HelpersService'

export default {
    name: "FichaClienteLeitura",
    props: {
        ficha: { default: {} }
    },
    data() {
        return {
            isMounted: false,
            liberacao: {
                popup: false,
                texto: '',
                tipo: ''
            },
            form: {
                erro: false,
                mensagem: ''
            },
            formCadastro: {
                loadingEnd: false,
                loadingCNPJ: false
            },
            formComercial: {
                modalBancos: false
            },
            salvando: false,
            naturezas: [],
            grupos: [
                { value: '001', text: 'Hospitais e Clínicas' },
                { value: '002', text: 'Órgãos Públicos Estaduais RS' },
                { value: '003', text: 'Demais Órgãos Públicos' },
                { value: '004', text: 'Distribuidores/Revendedores' },
                { value: '005', text: 'Revendedores Hospitalares' },
                { value: '007', text: 'Demais Casos' }
            ],
            vendedores: [],
            segmentos: [
                { value: '000001', text: 'Público' },
                { value: '000002', text: 'Privado'}
            ],
            grupos_cliente: [],
            tipos_cliente: [
                { value: 'F', text: 'Consumidor Final' },
                { value: 'L', text: 'Produtor Rural' },
                { value: 'R', text: 'Revendedor' },
                { value: 'S', text: 'Solidário' },
                { value: 'X', text: 'Exportação' },
            ],
            contas: [],
            riscos: [
                { value: 'A', text: 'Risco A' },
                { value: 'B', text: 'Risco B' },
                { value: 'C', text: 'Risco C' },
                { value: 'D', text: 'Risco D' },
                { value: 'E', text: 'Risco E' },
            ],
            classes_vend: [
                { value: 'A', text: 'Classe A' },
                { value: 'B', text: 'Classe B' },
                { value: 'C', text: 'Classe C' },
            ],
            umvendidas: [
                { value: '1', text: 'Primeira Unidade (1UM)' },
                { value: '2', text: 'Segunda Unidade (2UM) Caixa' },
            ],
            modoabatimentos: [
                { value: '1', text: 'Cálculo do sistema' },
                { value: '2', text: 'Efetua Retenção' },
                { value: '3', text: 'Não efetua retenção' },
            ],
            justificativas: [
                { value: 'F', text: 'Funcionário' },
                { value: 'V', text: 'A Vista' },
                { value: 'C', text: 'Empresa Cobrança' },
                { value: 'P', text: 'Órgão Público' },
            ],
            alerta: {
                visivel: false,
                mensagem: ''
            }
        }
    },
    methods: {
        async montaCombos() {
            let response = null
            response = await Helpers.comboNaturezas()
            this.naturezas = response.data.dados
            response = await Helpers.comboContas()
            this.contas = response.data.dados
            response = await Helpers.comboSegmentos()
            this.grupos_cliente = response.data.dados
            response = await Helpers.comboVendedores()
            this.vendedores = response.data.dados
        },

        descConta(event){
            this.ficha.desc_conta = this.contas.find(v => v.CT1_CONTA == event).CT1_DESC01
        },

        descTipo(event){
            this.ficha.tipo = this.tipos_cliente.find(v => v.value == event).text
        }
    }
}
</script>