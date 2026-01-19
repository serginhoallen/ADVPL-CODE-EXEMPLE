
    <template>    
        <v-container fluid>                     
            <v-row>
                <v-col>
                    <v-card>
                        <v-data-table
                            dense
                            width="100%"
                            :items="dados"
                            :headers="headers" 
                            :search="search"
                            :loading="loadingData"
                            loading-text="Carregando dados.." >
                            <template v-slot:top>
                                <v-toolbar flat color="white">
                                    <v-toolbar-title>Cadastro de parâmetros</v-toolbar-title>
                                    <v-spacer></v-spacer>
                                    <v-dialog v-model="dialog" max-width="700px">
                                        <template v-slot:activator="{ on, attrs }">
                                            <v-btn color="primary" dark v-bind="attrs" v-on="on">Novo</v-btn>
                                        </template>
                                        <v-card>
                                            <v-card-title>
                                                <span class="headline">{{ formTitle }}</span>
                                            </v-card-title>
                                            <v-card-text>
                                                <v-container>
                                                    <v-form ref="form_cadastro">
                                                        <v-row>
                                                            <v-col cols="4">
                                                                <v-text-field 
                                                                    :rules="[(v) => !!v || 'Campo não pode ser vazio!']" 
                                                                    v-model="editedItem.codigo" 
                                                                    label="Código Fabriante" 
                                                                />
                                                            </v-col>
                                                            <v-col cols="4">
                                                                <v-text-field 
                                                                    :rules="[(v) => !!v || 'Campo não pode ser vazio!']" 
                                                                    v-model="editedItem.loja" 
                                                                    label="Loja"
                                                                />
                                                            </v-col>
                                                            <v-col cols="4">
                                                                <v-text-field 
                                                                    :rules="[(v) => !!v || 'Campo não pode ser vazio!']" 
                                                                    v-model="editedItem.descricao" 
                                                                    label="Descrição"
                                                                />
                                                            </v-col>
                                                        </v-row>
                                                        <v-row>
                                                            <v-col cols="8">
                                                                <v-text-field 
                                                                    v-model="editedItem.produtos" 
                                                                    label="Produtos" 
                                                                />
                                                            </v-col>
                                                            <v-col cols="4">
                                                                <v-select 
                                                                    :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                                                    v-model="editedItem.recorrencia"
                                                                    label="Recorrência"
                                                                    :items="[{ value: 'D', text: 'Diário'},{ value: 'S', text: 'Semanal'},{ value: 'M', text: 'Mensal'}]"
                                                                />
                                                            </v-col>
                                                        </v-row>
                                                        <v-row>
                                                            <v-col cols="12">
                                                                <v-text-field 
                                                                    :rules="[(v) => !!v || 'Campo não pode ser vazio!']" 
                                                                    v-model="editedItem.destinatario" 
                                                                    label="Destinatários" 
                                                                />
                                                            </v-col>
                                                            <v-col cols="12">
                                                                <v-text-field 
                                                                    v-model="editedItem.copia" 
                                                                    label="Com cópia"
                                                                />
                                                            </v-col>
                                                        </v-row>
                                                    </v-form>
                                                </v-container>
                                            </v-card-text>
                                            <v-card-actions>
                                                <v-spacer></v-spacer>
                                                <v-btn color="error" @click="close">Cancelar</v-btn>
                                                <v-btn color="primary" @click="save">Salvar</v-btn>
                                            </v-card-actions>
                                        </v-card>
                                    </v-dialog>
                                </v-toolbar>
                            </template>
                            <template v-slot:item.idagendamento="{ item }">
                                <v-icon small class="mr-2" @click="editItem(item)" color="secondary">
                                    mdi-pencil
                                </v-icon>
                                <v-icon small @click="deleteItem(item)" color="error">
                                    mdi-delete
                                </v-icon>
                            </template>
                            <template v-slot:item.recorrencia="{ item }">
                                <p v-if="item.recorrencia == 'D'">Diário</p>
                                <p v-if="item.recorrencia == 'M'">Mensal</p>
                                <p v-if="item.recorrencia == 'S'">Semanal</p>
                            </template>
                        </v-data-table>
                    </v-card>            
                </v-col>  
            </v-row> 
        </v-container>
</template>

<script>
import Service from '@/services/ComprasService'
export default {
    name: 'CadastroParametrosEnvioNF',
    data() {
        return { 
            dialog: false,
            editedIndex: -1,
            editedItem: {
                codigo: '',
                loja: '',
                produtos: '',
                descricao: '',
                recorrencia: '',
                destinatario: '',
                copia: ''
            },
            defaultItem: {
                codigo: '',
                loja: '',
                produtos: '',
                descricao: '',
                recorrencia: '',
                destinatario: '',
                copia: ''
            },
            snackbar: false,    
            loadingData: false,
            search: '',
            dados: [],
            headers: [
                {
                    text:"Código Fabricante",
                    align:"center",
                    sortable:true,
                    value:"codigo"
                },
                {
                    text:"Loja Fabricante",
                    align:"center",
                    sortable:true,
                    value:"loja"
                },
                {
                    text:"Descrição",
                    align:"center",
                    sortable:true,
                    value:"descricao"
                },
                {
                    text:"Produtos",
                    align:"center",
                    sortable:true,
                    value:"produtos"
                },
                {
                    text:"Recorrencia",
                    align:"center",
                    sortable:true,
                    value:"recorrencia"
                },
                {
                    text:"Destinatarios",
                    align:"center",
                    sortable:true,
                    value:"destinatario"
                },
                {
                    text:"Cópia",
                    align:"center",
                    sortable:true,
                    value:"copia"
                },
                {
                    text:"Ações",
                    align:"center",
                    sortable:false,
                    value:"idagendamento"
                },
            ]           
        }
    },
    methods: {
        async carregar() {
            this.loadingData = true
            const response = await Service.getParametros();
            if (response.status == 200) {
                this.dados = response.data.dados
            }
            this.loadingData = false;
        },
        editItem(item) {
            this.editedIndex = this.dados.indexOf(item)
            this.editedItem = Object.assign({}, item)
            this.dialog = true
        },

        async deleteItem(item) {
            const index = this.dados.indexOf(item)
            if (confirm('Tem Certeza que deseja excluir?')) {
                const response = await Service.deleteParametro(item.idagendamento)
                if (response.status == 200 && !response.data.erro) {
                    this.dados.splice(index, 1)
                }
            }
        },

        close() {
            this.dialog = false
            this.$nextTick(() => {
                this.editedItem = Object.assign({}, this.defaultItem)
                this.editedIndex = -1
            })
        },

        async save() {
            if (this.$refs.form_cadastro.validate()) {
                let response = null
                if (this.editedIndex > -1) {
                    response = await Service.editParametro(this.dados[this.editedIndex].idagendamento, this.editedItem)
                    if (response.status == 200) {
                        Object.assign(this.dados[this.editedIndex], this.editedItem)
                        this.close()
                    }
                } else {
                    response = await Service.novoParametro(this.editedItem)
                    if (response.status == 201) {
                        this.dados.push(this.editedItem)
                        this.close()
                    }
                }
            }
        }
    },
    computed: {
      formTitle () {
        return this.editedIndex === -1 ? 'Novo Parâmetro' : 'Editar Parâmetro'
      },
    },
    watch: {
      dialog (val) {
        val || this.close()
      },
    },
    created () {
      this.carregar()
    },
}
</script>