<template>
    <v-dialog v-model="show" persistent max-width="450">
        <v-card>
            <v-toolbar color="secondary" dark>
                <v-toolbar-title>Confirmação de Liberação</v-toolbar-title>
                <v-spacer></v-spacer>
                <v-btn dark icon @click="show = false">
                    <v-icon>mdi-close</v-icon>
                </v-btn>
            </v-toolbar>
            <v-container>
                <v-form ref="formDlg">
                    <v-row>
                        <v-col>
                            <v-textarea 
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                v-model="interacao" 
                                label="Interação" 
                            />
                        </v-col>
                    </v-row>
                </v-form>
            </v-container>
            <v-card-actions class="justify-center">
                <v-btn class="my-2" color="green" dark @click="executar('S')">Autorizar</v-btn>
                <!-- <v-btn class="my-2" color="red" dark @click="executar('N')">Negar</v-btn> -->
            </v-card-actions>
        </v-card>
    </v-dialog>
</template>

<script>
import Service from "@/services/FichaClienteService";

export default {
    name: "DlgAprovacaoFichaCliente",
    props: {
        value: Boolean,
        ficha: { default: {} },
        tipo: { default: '' }
    },
    data() {
        return {
            interacao: "",
        };
    },
    computed: {
        show: {
            get() {
                return this.value;
            },
            set(value) {
                this.$emit("input", value);
            },
        },
    },
    methods: {
        executar(op) {
            if (this.$refs.formDlg.validate()) {
                let dados = {
                    interacao: this.interacao,
                    liberacao: this.tipo,
                    aprovado: op,
                    idficha: this.ficha.idficha
                }
                Service.postInteracao(dados).then(resp => {
                    if (!resp.data.erro){
                        this.$emit("retorno", op)
                    }   
                }).catch(err => {
                    this.$emit("retorno", null)
                }).finally(() => {
                    this.show = false
                }) 
            }
        }
    },
};
</script>
