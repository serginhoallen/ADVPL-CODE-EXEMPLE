<template>
    <div>
        <form-ficha-cliente-header :ficha="ficha"/>
        <v-divider></v-divider>
        <v-form ref="form_cadastro">
            <v-container>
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
            </v-container>
        </v-form>
        <v-divider></v-divider>
        <v-container class="text-center">
            <v-btn @click.stop="aprovando = true" color="blue" dark large>Liberar Cadastro</v-btn>
        </v-container>
        <dlg-aprovacao v-model="aprovando" :ficha="ficha" tipo="cad" @retorno="executaLiberacao($event)"/>
    </div>
</template>

<script>
import FormFichaClienteHeader from "@/components/Forms/FormFichaClienteHeader";
import DlgAprovacao from "@/components/Forms/DlgAprovacaoFichaCliente";
import Service from "@/services/FichaClienteService";

export default {
    name: "FormFichaClienteCad",
    components: {
        FormFichaClienteHeader,
        DlgAprovacao,
    },

    props: {
        ficha: {default: {}},
    },

    data: () => {
        return {
            aprovando: false
        };
    },

    methods: {
        executaLiberacao(event) {
            const valid = this.$refs.form_cadastro.validate()
            if (valid) {
                Service.editaFicha({ liber_cadastro: event }, this.ficha.idficha).then(resp => {
                    this.$emit('salvo', true)
                }).finally(() => {
                    this.aprovando = false;
                })
            }
        },
    }
};
</script>
