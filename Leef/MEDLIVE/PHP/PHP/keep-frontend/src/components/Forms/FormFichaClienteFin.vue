<template>
    <div>
        <form-ficha-cliente-header :ficha="ficha" :edit="true"/>
        <v-divider></v-divider>
        <v-container>
            <h3>Dados Financeiros</h3>
            <v-form ref="form_financeiro">
                <v-row>
                    <v-col>
                        <vuetify-money
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Limite de Crédito"
                            v-model="ficha.limite_cred"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            type="date"
                            label="Validade Limite Crédito"
                            v-model="ficha.val_limite_cred"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            label="Prazo"
                            v-model="ficha.prazo"
                        />
                    </v-col>
                    <v-col>
                        <v-autocomplete
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            :items="grupos_cliente"
                            item-text="X5_DESCRI"
                            item-value="X5_CHAVE"
                            v-model="ficha.grupo_cliente"
                            label="Grupo do cliente"
                        ></v-autocomplete>
                    </v-col>
                    <v-col>
                        <v-autocomplete
                            dense
                            :items="contas"
                            v-model="ficha.cod_conta"
                            item-text="CT1_DESC01"
                            item-value="CT1_CONTA"
                            @input="descConta"
                            label="Conta Contábil"
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                        />
                    </v-col>
                    <v-col>
                        <v-select
                            :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                            dense
                            :items="riscos"
                            v-model="ficha.risco"
                            label="Risco"
                        />
                    </v-col>
                </v-row>
                <v-row>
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
                        <v-text-field
                            dense
                            label="Banco"
                            v-model="ficha.banco"
                            @click:append="modalBancos = true"
                            clearable
                            readonly
                            @click:clear="limpaBanco"
                            append-icon="mdi-plus"
                        />
                    </v-col>
                    <v-col>
                        <v-text-field dense label="Agência" v-model="ficha.agencia" disabled />
                    </v-col>
                    <v-col>
                        <v-text-field dense label="Conta" v-model="ficha.conta" disabled />
                    </v-col>
                    <v-col>
                        <v-select
                            dense
                            :items="justificativas"
                            v-model="ficha.jussembanco"
                            label="Justificativa sem Banco"
                            clearable
                        ></v-select>
                    </v-col>
                </v-row>
                <v-row>
                    <v-col>
                        <v-textarea dense label="Observações" v-model="ficha.observacoes"></v-textarea>
                    </v-col>
                </v-row>
            </v-form>
        </v-container>
        <v-container class="text-center">
            <v-btn @click.stop="$refs.form_financeiro.validate() ? aprovando = true : null" color="blue" dark large>Liberar Financeiro</v-btn>
        </v-container>
        <modal-contas-bancarias v-model="modalBancos" @item="setBanco" />
        <dlg-aprovacao v-model="aprovando" :ficha="ficha" tipo="fin" @retorno="executaLiberacao($event)"/>
    </div>
</template>

<script>
import FormFichaClienteHeader from "@/components/Forms/FormFichaClienteHeader";
import ModalContasBancarias from "@/components/Shared/ModalContasBancarias";
import DlgAprovacao from '@/components/Forms/DlgAprovacaoFichaCliente'
import Service from "@/services/FichaClienteService";
import Helpers from "@/services/HelpersService";

export default {
    name: "FormFichaClienteFin",
    components: {
        FormFichaClienteHeader,
        ModalContasBancarias,
        DlgAprovacao
    },

    props: {
        ficha: { default: {} },
    },

    data: () => {
        return {
            modalBancos: false,
            aprovando: false,
            contas: [],
            grupos_cliente: [],
            justificativas: [
                { value: "F", text: "Funcionário" },
                { value: "V", text: "A Vista" },
                { value: "C", text: "Empresa Cobrança" },
                { value: "P", text: "Órgão Público" },
            ],
            riscos: [
                { value: "A", text: "Risco A" },
                { value: "B", text: "Risco B" },
                { value: "C", text: "Risco C" },
                { value: "D", text: "Risco D" },
                { value: "E", text: "Risco E" },
            ],
            segmentos: [
                { value: '000001', text: 'Público' },
                { value: '000002', text: 'Privado'},
                { value: '000102', text: 'Corporativo' }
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
            response = await Helpers.comboContas();
            this.contas = response.data.dados;
            response = await Helpers.comboSegmentos();
            this.grupos_cliente = response.data.dados;
        },
        descConta(event) {
            this.ficha.desc_conta = this.contas.find(
                (v) => v.CT1_CONTA == event
            ).CT1_DESC01;
        },
        executaLiberacao(event) {
            const valid = this.$refs.form_financeiro.validate()
            if (valid) {
                let dados = Service.preparaForm(this.ficha)
                dados.liber_financeira = event
                //Remove outras liberações
                delete dados.liber_cad
                delete dados.liber_comercial
                delete dados.liber_tecnica
                delete dados.liber_fiscal
                Service.editaFicha(dados, this.ficha.idficha).then(resp => {
                    this.$emit('salvo', true)
                }).finally(() => {
                    this.aprovando = false;
                })
            }
        }
    },

    mounted() {
        this.montaCombos();
    },
};
</script>
