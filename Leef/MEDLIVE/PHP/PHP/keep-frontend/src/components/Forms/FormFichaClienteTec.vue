<template>
    <div>
        <form-ficha-cliente-header :ficha="ficha" />
        <v-divider></v-divider>
        <v-container>
            <v-simple-table dense>
                <template v-slot:default>
                    <thead>
                    <tr>
                        <th class="text-left">
                            Nome
                        </th>
                        <th class="text-left">
                            Baixar
                        </th>
                    </tr>
                    </thead>
                    <tbody>
                    <tr
                        v-for="item in ficha.documentos"
                        :key="item.id"
                    >
                        <td>{{ item.nome }}</td>
                        <td><v-btn icon @click="baixarDoc(item.id, item.nome)"><v-icon>mdi-file-download</v-icon></v-btn></td>
                    </tr>
                    </tbody>
                </template>
            </v-simple-table>
        </v-container>
        <v-container class="text-center">
            <v-btn @click.stop="aprovando = true" color="blue" dark large>Liberar Técnica</v-btn>
        </v-container>
        <dlg-aprovacao v-model="aprovando" :ficha="ficha" tipo="tec" @retorno="executaLiberacao($event)" />
    </div>
</template>

<script>
import FormFichaClienteHeader from "@/components/Forms/FormFichaClienteHeader";
import DlgAprovacao from "@/components/Forms/DlgAprovacaoFichaCliente";
import Service from "@/services/FichaClienteService";
import FichaService from "@/services/FichaClienteService";

export default {
    name: "FormFichaClienteTec",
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
            Service.editaFicha({ liber_tecnica: event }, this.ficha.idficha).then(resp => {
                this.$emit('salvo', true)
            }).finally(() => {
                this.aprovando = false;
            })
        },

        baixarDoc(id, nome) {
            Service.downloadDoc(id).then(resp => {
                var fileURL = window.URL.createObjectURL(new Blob([resp.data]));
                var fileLink = document.createElement('a');
                fileLink.href = fileURL;
                fileLink.setAttribute('download', nome);
                document.body.appendChild(fileLink);
                fileLink.click();
            });
        }
    }
};
</script>
