<template>
    <v-container>
        <v-row>
            <v-col cols="6">
                <v-text-field
                    :readonly="!edit"
                    dense
                    label="Razão Social"
                    v-model="ficha.razao_social"
                />
            </v-col>
            <v-col>
                <v-text-field
                    :readonly="!edit"
                    dense
                    label="Nome Fantasia"
                    v-model="ficha.fantasia"
                />
            </v-col>
            <v-col>
                <v-text-field
                    :readonly="!edit"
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
                    :readonly="!edit"
                    dense
                    label="CNPJ/CPF"
                    v-model="ficha.cnpjcpf"
                    v-mask="['###.###.###-##', '##.###.###/####-##']"
                />
            </v-col>
            <v-col cols="4">
                <v-text-field
                    :readonly="!edit"
                    type="text"
                    dense
                    label="Inscrição estadual"
                    v-model="ficha.insc_estadual"
                />
            </v-col>
            <v-col cols="4">
                <v-text-field
                    :readonly="!edit"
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
                    :readonly="!edit"
                    dense
                    label="Endereço"
                    v-model="ficha.endereco"
                />
            </v-col>
            <v-col>
                <v-text-field
                    :readonly="!edit"
                    dense
                    label="Bairro"
                    v-model="ficha.bairro"
                />
            </v-col>
            <v-col>
                <v-text-field
                    :readonly="!edit"
                    dense
                    label="Cidade"
                    v-model="ficha.cidade"
                />
            </v-col>
            <v-col>
                <v-text-field
                    dense
                    :readonly="!edit"
                    label="UF"
                    v-model="ficha.uf"
                />
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <v-text-field
                    readonly
                    dense
                    label="Total de Leitos"
                    v-model="leitos.qtd_total"
                    type="number"
                />
            </v-col>
            <v-col>
                <v-text-field
                    readonly
                    dense
                    label="Leitos Particular"
                    v-model="leitos.qtd_particular"
                    type="number"
                />
            </v-col>
            <v-col>
                <v-text-field
                    dense
                    readonly
                    label="Leitos SUS"
                    v-model="leitos.qtd_sus"
                    type="number"
                />
            </v-col>
        </v-row>
    </v-container>
</template>

<script>
import FichaService from "@/services/FichaClienteService";

export default {
    name: 'FormFichaClienteHeader',
    props: {
        ficha: { default: {} },
        edit: { default: false }
    },

    data: () => {
        return {
            leitos: {}
        }
    },

    watch: {
        ficha: {
            deep: true,
            immediate: true,
            handler: function (val) {
                if (val) {
                    FichaService.getLeitos(val.cnpjcpf).then(res => {
                        this.leitos = res.data.dados
                    })
                } else {
                    this.leitos = {};
                }
            },
        },
    }
}
</script>