<template>
    <v-card>
        <v-toolbar flat dense>
            <v-btn color="secondary" @click="openPopup()" small>
                <v-icon left>mdi-plus</v-icon>
                Adicionar Novo
            </v-btn>
            <v-btn class="ml-2" color="blue" dark @click="openSenha()" small>
                <v-icon left>mdi-account-key-outline</v-icon>
                Ver senhas
            </v-btn>
        </v-toolbar>
        <v-data-table
            :headers="headers"
            :items="dados">

            <template v-slot:[`item.action`]="{ item }">
                <v-btn @click="openPopup(item)" icon x-small>
                    <v-icon color="blue">mdi-pencil</v-icon>
                </v-btn>
                <v-btn @click="deletar(item)" icon x-small>
                    <v-icon color="red">mdi-delete</v-icon>
                </v-btn>
            </template>
        </v-data-table>
        <v-dialog v-model="popup" persistent width="450px">
            <v-card>
                <v-toolbar color="#224c62" dense>
                    <span class="headline white--text">Cadastro</span>
                    <v-spacer></v-spacer>
                    <v-btn icon @click="limpaPopup" small>
                        <v-icon color="white">mdi-close</v-icon>
                    </v-btn>
                </v-toolbar>
                <v-card-text>
                    <v-form ref="formAcesso">
                        <v-row>
                            <v-col>
                                <v-autocomplete 
                                    dense
                                    label="Sistema"
                                    :items="sistemas"
                                    item-text="descricao"
                                    item-value="id"
                                    v-model="editedItem.idsistema"
                                    :rules="requiredRule"
                                />
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-text-field label="Login" v-model="editedItem.usuario" dense :rules="requiredRule"/>
                            </v-col>
                        </v-row>
                        <v-row>
                            <v-col>
                                <v-text-field label="Senha" v-model="editedItem.password" dense :rules="requiredRule">
                                    <template v-slot:append>
                                        <v-btn x-small icon @click="gerarSenha"><v-icon>mdi-onepassword</v-icon></v-btn>
                                    </template>
                                </v-text-field>
                            </v-col>
                        </v-row>
                    </v-form>
                </v-card-text>
                <v-card-actions>
                    <v-spacer></v-spacer>
                    <v-btn color="red" class="my-2" @click="limpaPopup" small dark>
                        <v-icon left>mdi-close</v-icon>
                        Cancelar
                    </v-btn>
                    <v-btn color="secondary" class="my-2" @click="salvar" small>
                        <v-icon left>mdi-floppy</v-icon>
                        Salvar
                    </v-btn>
                </v-card-actions>
            </v-card>
        </v-dialog>
    </v-card>
</template>

<script>
import TIService from '@/services/TIService'
import Service from '@/services/UsuarioService'

export default {
    name: 'CardAcessos',

    data: () => {
        return {
            dados: [],
            popup: false,
            editedItem: { password: ''},
            requiredRule: [ (v) => !!v || 'Campo Obrigatório' ],
            sistemas: [],
            headers: [
                { text:"Sistema", value:"sistema.descricao" },
                { text:"Url", value:"sistema.url" },
                { text:"Usuário", value:"usuario" },
                { text:"Senha", value:"password" },
                { text:"Ações", value:"action", width: '90px' },
            ]
        }
    },

    props: {
        idusuario: { required: true }
    },

    methods: {
        carregar() {
            Service.getSistemas(this.idusuario).then(resp => {
                this.dados = resp.data.dados
            })
        },

        carregaCombos() {
            TIService.getSistemas().then(res => {
                this.sistemas = res.data.dados
            })
        },

        openPopup(item) {
            if (item) {
                this.editedItem = item  
                this.editedItem.idsistema = Number(this.editedItem.idsistema)
            }
            this.popup = true
        },

        limpaPopup() {
            this.editedItem = { password: ''}
            this.popup = false
        },

        salvar() {
            if (!this.$refs.formAcesso.validate()) return
            if (this.editedItem.id) {
                Service.updateSistema(this.editedItem.id, this.editedItem).then(resp => {
                    this.carregar()
                    this.limpaPopup()
                })
            } else {
                this.editedItem.idusuario = this.idusuario
                this.editedItem.password_changed = new Date()
                Service.addSistema(this.editedItem).then(resp => {
                    this.carregar()
                    this.limpaPopup()
                })
            } 
        },

        gerarSenha() {
            const charSet = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ@#";
            let rc = "";
            rc = rc + charSet.charAt(Math.floor(Math.random() * (0 - charSet.length)) + charSet.length);
            for (var idx = 0; idx < 10; ++idx) {
                rc = rc + charSet.charAt(Math.floor(Math.random() * (0 - charSet.length)) + charSet.length);
            }
            this.editedItem = {...this.editedItem, password: rc + '@'}
        },

        openSenha() {
            var pass = prompt("Digite a Senha Master", "");
            Service.getSistemas(this.idusuario, pass).then(resp => {
                this.dados = resp.data.dados
            })
        },

        deletar(item) {
            if (confirm("Deseja realmente deletar?")) {
                Service.deleteSistema(item.id).then(() => {
                    this.carregar();
                });
            }
        },
    },

    mounted() {
        this.carregaCombos()
    },

    watch: {
        idusuario: {
            deep: true,
            immediate: true,
            handler: function (val, oldVal) {
                if (val != oldVal) {
                    this.carregar()
                }
            },
        },
    }
}
</script>