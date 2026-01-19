<template>
    <div>
        <form-ficha-cliente-header :ficha="ficha" />
        <v-divider></v-divider>
        <v-container class="text-center">
            <v-btn @click.stop="aprovando = true" color="blue" dark large>Liberar Comercial</v-btn>
        </v-container>
        <dlg-aprovacao v-model="aprovando" :ficha="ficha" tipo="com" @retorno="executaLiberacao($event)" />
    </div>
</template>

<script>
import FormFichaClienteHeader from "@/components/Forms/FormFichaClienteHeader";
import DlgAprovacao from "@/components/Forms/DlgAprovacaoFichaCliente";
import Service from "@/services/FichaClienteService";

export default {
    name: "FormFichaClienteCom",
    components: {
        FormFichaClienteHeader,
        DlgAprovacao,
    },

    props: {
        ficha: { default: {} },
    },

    data: () => {
        return {
            aprovando: false
        };
    },

    methods: {
        executaLiberacao(event) {
            Service.editaFicha({ liber_comercial: event }, this.ficha.idficha).then(resp => {
                this.$emit('salvo', true)
            }).finally(() => {
                this.aprovando = false;
            })
        },
    }
};
</script>