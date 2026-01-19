<template>
    <div>
        <form-ficha-cliente-header :ficha="ficha" />
        <v-divider></v-divider>
        <v-container>
            <h3>Dados Fiscais</h3>
            <v-form ref="form_fiscal">
                <v-row>
                    <v-col>
                        <v-checkbox
                            v-model="ficha.contribuinte"
                            class="mx-2"
                            label="Contribuinte"
                            true-value="1"
                            false-value="2"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            v-model="ficha.subst_tributaria"
                            class="mx-2"
                            label="Subt. tributária"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            v-model="ficha.cod_suframa"
                            class="mx-2"
                            label="Cod. Suframa"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                    <v-col>
                        <v-checkbox
                            v-model="ficha.liberapf"
                            class="mx-2"
                            label="Liberar PF"
                            true-value="S"
                            false-value="N"
                        ></v-checkbox>
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <v-autocomplete
                            dense
                            :items="naturezas"
                            v-model="ficha.natureza"
                            item-text="ED_DESCRIC"
                            item-value="ED_CODIGO"
                            label="Natureza Operação"
                        ></v-autocomplete>
                    </v-col>
                    <v-col>
                        <v-autocomplete
                            dense
                            :items="grupos"
                            v-model="ficha.grupo_trib"
                            label="Grupo Tributário"
                        ></v-autocomplete>
                    </v-col>
                    <v-col>
                        <v-autocomplete
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            :items="tipos_cliente"
                            v-model="ficha.cod_tipo"
                            @input="descTipo"
                            label="Tipo de cliente"
                        ></v-autocomplete>
                    </v-col>
                    <v-col cols="4">
                        <v-text-field
                            type="text"
                            dense
                            label="Inscrição estadual"
                            v-model="ficha.insc_estadual"
                        />
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <v-select
                            dense
                            :items="umvendidas"
                            v-model="ficha.umvendida"
                            label="UM Vendida"
                        ></v-select>
                    </v-col>
                    <v-col>
                        <v-select
                            dense
                            :items="modoabatimentos"
                            v-model="ficha.abatimposto"
                            label="Modo Abatimento Imposto"
                        ></v-select>
                    </v-col>
                </v-row>
            </v-form>
        </v-container>
        <v-container class="text-center">
            <v-btn @click.stop="$refs.form_fiscal.validate() ? aprovando = true : null" color="blue" dark large>Liberar Fiscal</v-btn>
        </v-container>
        <dlg-aprovacao v-model="aprovando" :ficha="ficha" tipo="fis" @retorno="executaLiberacao($event)" />
    </div>
</template>

<script>
import FormFichaClienteHeader from "@/components/Forms/FormFichaClienteHeader";
import DlgAprovacao from "@/components/Forms/DlgAprovacaoFichaCliente";
import Helpers from "@/services/HelpersService";
import Service from "@/services/FichaClienteService";

export default {
    name: "FormFichaClienteFis",
    components: {
        FormFichaClienteHeader,
        DlgAprovacao,
    },

    props: {
        ficha: { default: {} },
    },

    data: () => {
        return {
            aprovando: false,
            naturezas: [],
            grupos: [
                { value: "001", text: "Hospitais e Clínicas" },
                { value: "002", text: "Órgãos Públicos Estaduais RS" },
                { value: "003", text: "Demais Órgãos Públicos" },
                { value: "004", text: "Distribuidores/Revendedores" },
                { value: "005", text: "Revendedores Hospitalares" },
                { value: "007", text: "Demais Casos" },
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
            tipos_cliente: [
                { value: "F", text: "Consumidor Final" },
                { value: "L", text: "Produtor Rural" },
                { value: "R", text: "Revendedor" },
                { value: "S", text: "Solidário" },
                { value: "X", text: "Exportação" },
            ],
        };
    },

    methods: {
        limpaBanco() {
            this.ficha.banco = "";
            this.ficha.agencia = "";
            this.ficha.conta = "";
        },
        setBanco(event) {
            this.ficha.banco = event.banco;
            this.ficha.agencia = event.agencia;
            this.ficha.conta = event.conta;
        },
        async montaCombos() {
            let response = null;
            response = await Helpers.comboNaturezas();
            this.naturezas = response.data.dados;
        },
        descTipo(event) {
            this.ficha.tipo = this.tipos_cliente.find(
                (v) => v.value == event
            ).text;
        },
        executaLiberacao(event) {
            const valid = this.$refs.form_fiscal.validate()
            if (valid) {
                let dados = Service.preparaForm(this.ficha)
                dados.liber_fiscal = event
                //Remove outras liberações
                delete dados.liber_cad
                delete dados.liber_comercial
                delete dados.liber_tecnica
                delete dados.liber_financeira
                Service.editaFicha(dados, this.ficha.idficha).then(resp => {
                    this.$emit('salvo', true)
                }).finally(() => {
                    this.aprovando = false;
                })
            }
        },
        },

    mounted() {
        this.montaCombos();
    }
};
</script>
