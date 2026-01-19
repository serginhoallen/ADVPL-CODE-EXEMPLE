<template>
    <div>
        <v-card>
            <v-toolbar dark color="primary" dense class="mb-3">
                <v-toolbar-title>
                    Cadastro de Prospect
                </v-toolbar-title>
             </v-toolbar>
            <v-form ref="form">
                <v-container>
                    <v-row>
                        <v-col cols="4">
                            <v-text-field
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                dense
                                counter="50"
                                label="Fantasía"
                                v-model="prospect.US_NREDUZ" 
                            />
                        </v-col>
                        <v-col>
                            <v-text-field
                                dense
                                label="CNPJ/CPF"
                                v-model="prospect.US_CGC"
                                v-mask="['###.###.###-##', '##.###.###/####-##']"
                                @blur.stop="buscaCNPJ"
                                :loading="loadingCNPJ"
                            />
                        </v-col>
                        <v-col>
                            <v-select
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                style="max-width:400px"
                                dense
                                :items="pessoas"
                                v-model="prospect.US_PESSOA"
                                label="Pessoa">
                            </v-select>
                        </v-col>
                        <v-col cols="2">
                            <v-autocomplete
                                :disabled="segmentos.length == 0"
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                style="max-width:400px"
                                dense
                                item-value="X5_CHAVE"
                                item-text="X5_DESCRI"
                                :items="segmentos"
                                v-model="prospect.US_SATIV2"
                                label="Categoria">
                            </v-autocomplete>
                        </v-col>
                        <v-col>
                            <v-select
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                style="max-width:400px"
                                dense
                                :items="segmentos2"
                                v-model="prospect.US_SATIV"
                                label="Segmento">
                            </v-select>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-select
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                style="max-width:400px"
                                dense
                                :items="tipos"
                                v-model="prospect.US_TIPO"
                                label="Tipo">
                            </v-select>
                        </v-col>
                        <v-col>
                            <v-select
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                style="max-width:400px"
                                dense
                                :items="origens"
                                v-model="prospect.US_ORIGEM"
                                label="Origem">
                            </v-select>
                        </v-col>
                        <v-col>
                            <v-select
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                style="max-width:400px"
                                dense
                                :items="midias"
                                v-model="prospect.US_MIDIA"
                                label="Midia">
                            </v-select>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col cols="3">
                            <v-text-field
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                dense
                                counter="50"
                                label="Cidade"
                                v-model="prospect.US_MUN" 
                            />
                        </v-col>
                        <v-col cols="3">
                            <v-text-field
                                dense
                                counter="80"
                                label="Bairro"
                                v-model="prospect.US_BAIRRO" 
                            />
                        </v-col>
                        <v-col cols="1">
                            <v-select
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                style="max-width:400px"
                                dense
                                :items="estados"
                                v-model="prospect.US_EST"
                                label="UF">
                            </v-select>
                        </v-col>
                    </v-row>
                    <v-row>
                        <v-col>
                            <v-text-field
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                dense
                                label="Telefone"
                                v-model="prospect.US_TEL" 
                                v-mask="['(##) ####-####', '(##) #####-####']" 
                            />
                        </v-col>
                        <v-col>
                            <v-text-field
                                dense
                                label="Telefone Alternativo"
                                v-model="prospect.US_FAX" 
                                v-mask="['(##) ####-####', '(##) #####-####']" 
                            />
                        </v-col>
                        <v-col cols="4">
                            <v-text-field
                                dense
                                label="Email"
                                v-model="prospect.US_EMAIL" 
                            />
                        </v-col>
                        <v-col>
                            <v-select
                                :rules="[(v) => !!v || 'Campo não pode ser vazio!']"
                                dense
                                :items="status"
                                v-model="prospect.US_STATUS"
                                label="Status"></v-select>
                        </v-col>
                    </v-row>
                     <v-alert type="error" dense :value="avisoDuplicado">
                        Já existe um outro Prospect com o CNPJ/CPF informado.
                    </v-alert>
                </v-container>
            </v-form>
            <v-card-actions class="mx-3">                                   
                <v-spacer/>                        
                <v-btn
                    color="secondary"
                    class="mr-4"
                    @click="cancelar">
                    Cancelar
                </v-btn>
                <v-btn
                    color="secondary"
                    class="mr-4"
                    @click="salvar"
                    :loading="carregando">
                    Salvar
                </v-btn>                                        
            </v-card-actions>
        </v-card>
        <v-dialog 
            v-model="interacao.popup" 
            max-width="1300"
            persistent>
            <form-interacao-prospect
                @salvo="interacao.popup = false; $emit('salvo', prospectSalvo)" 
                @cancelado="interacao.popup = false; $emit('salvo', prospectSalvo)" 
                :recno-prospect="interacao.idprospect"
            />
        </v-dialog>
    </div>
</template>

<script>
import Service from '@/services/ProspeccaoService'
import Helpers from '@/services/HelpersService'
import FormInteracaoProspect from '@/components/Forms/FormInteracaoProspect'

export default {
    name: "FormProspect",
    components: { FormInteracaoProspect },
    props: {
        recno: { type: String, default: null},
        cnpj: { type: String, default: '' }
    },
    data() {
        return {
            carregando: false,
            prospect: {},
            prospectSalvo: {},
            loadingCNPJ: false,
            interacao: {
                popup: false,
                idprospect: null
            },
            avisoDuplicado: false,
            segmentos: [],
            origens: [
                { value: '1', text: 'Email' },
                { value: '2', text: 'Campanha' },
                { value: '3', text: 'Web' },
                { value: '4', text: 'Indicação' },
                { value: '5', text: 'Evento' },
                { value: '6', text: 'Anúncio' },
                { value: '7', text: 'Parceiro' },
                { value: '8', text: 'Relações Públicas' },
                { value: '9', text: 'Seminário' },
                { value: 'A', text: 'Boca a Boca' }
            ],
            tipos: [
                { value: 'F', text: 'Consumidor Final' },
                { value: 'D', text: 'Distribuidora'},
                { value: 'P', text: 'PDV'}
            ],
            segmentos2: [
                { value: '000002', text: 'Privado' },
                { value: '000001', text: 'Público'},
                { value: '000102', text: 'Corporativo'}
            ],
            midias: [
                { value: '000001', text:"WhatsApp" },
                { value: '000002', text:"Skype" },
                { value: '000003', text:"WEB" },
                { value: '000004', text:"Email" },
                { value: '000005', text:"Telefone" },
                { value: '000006', text:"DataBase " }
            ],
            pessoas: [
                { value: 'F', text: 'Física' },
                { value: 'J', text: 'Jurídica' }
            ],
            estados: [
                {value:"AC", text:"AC"},
                {value:"AL", text:"AL"},
                {value:"AP", text:"AP"},
                {value:"AM", text:"AM"},
                {value:"BA", text:"BA"},
                {value:"CE", text:"CE"},
                {value:"DF", text:"DF"},
                {value:"ES", text:"ES"},
                {value:"GO", text:"GO"},
                {value:"MA", text:"MA"},
                {value:"MT", text:"MT"},
                {value:"MS", text:"MS"},
                {value:"MG", text:"MG"},
                {value:"PA", text:"PA"},
                {value:"PB", text:"PB"},
                {value:"PR", text:"PR"},
                {value:"PE", text:"PE"},
                {value:"PI", text:"PI"},
                {value:"RJ", text:"RJ"},
                {value:"RN", text:"RN"},
                {value:"RS", text:"RS"},
                {value:"RO", text:"RO"},
                {value:"RR", text:"RR"},
                {value:"SC", text:"SC"},
                {value:"SP", text:"SP"},
                {value:"SE", text:"SE"},
                {value:"TO", text:"TO"},
            ],
            status: [
                {value:"0", text:"Não Contatado"},
                {value:"1", text:"Qualificado"},
                {value:"2", text:"Interesse"},
                {value:"5", text:"Cliente"},
                {value:"6", text:"Cancelado/Sem Interesse"},
                {value:"7", text:"Desconsiderar"},
            ]
        }
    },
    methods: {
        carregar() {
            if (this.recno) {
                Service.getProspect(this.recno).then(resp => {
                    if (!resp.data.erro) {
                        this.prospect = resp.data.dados
                    }
                })
            }
        }, 

        async salvar() {
            if (!this.$refs.form.validate()) return
            const prospect = this.preparaForm()
            const fn = this.recno ? Service.setProspect : Service.newProspect
            this.carregando = true
            const response = await fn(prospect, this.recno)
            if ((response.status == '201' || response.status == '200')  && !response.data.erro) {
                this.prospectSalvo = response.data.dados
                this.interacao.idprospect = response.data.dados.R_E_C_N_O_
                this.interacao.popup = true
                this.carregando = false
                this.reset()
            }   
            this.carregando = false
        },

        cancelar() {
            this.reset();
            this.carregando = false;
            this.$emit('cancelado', null)
        },

        reset() {
            this.prospect = {
                US_FILIAL: '01',
                US_FAX: '',
                US_CGC: '',
                US_SATIV: '000001',
                US_NREDUZ: '',
                US_LOJA: '01',
                US_TIPO: '',
                US_ORIGEM: 'K',
                US_MIDIA: '',
                US_PESSOA: '',
                US_MUN: '',
                US_BAIRRO: '',
                US_EST: '',
                US_PAIS: '105',
                US_STATUS: '',
                US_DTCAD: '',
                US_HRCAD: '',
                US_MSBLQL: '2',
                US_TEL: '',
                US_EMAIL: '',
                US_SATIV2: '',
                US_COD_MUN: '',
                US_CEP: ''
            }
        },

        preparaForm() {
            let formRest = Object.assign({}, this.prospect)
            formRest.US_TEL = Helpers.somenteNumeros(formRest.US_TEL)
            formRest.US_FAX = Helpers.somenteNumeros(formRest.US_FAX)
            formRest.US_CGC = Helpers.somenteNumeros(formRest.US_CGC)
            formRest.US_CEP = Helpers.somenteNumeros(formRest.US_CEP)
            formRest.US_NREDUZ = formRest.US_NREDUZ.toUpperCase()
            formRest.US_MUN = formRest.US_MUN.toUpperCase()
            if (formRest.US_BAIRRO == '') {
                delete formRest.US_BAIRRO
            }
            if (formRest.US_EMAIL == '') {
                delete formRest.US_EMAIL
            }
            return formRest
        },

        retornoCNPJ(err, data) {
            if (err) {
               this.loadingCNPJ = false
               return 
            }
            this.prospect.US_NOME = data.nome
            this.prospect.US_NREDUZ = data.fantasia
            this.prospect.US_CEP = data.cep
            this.prospect.US_TEL = data.telefone
            this.prospect.US_EMAIL = data.email
            this.buscaEndereco()
            this.loadingCNPJ = false
        },

        async buscaCNPJ() {
            //Verifica duplicidade
            const resp = await Service.cnpjExiste(Helpers.somenteNumeros(this.prospect.US_CGC))
            if (resp.status == '200') {
                this.avisoDuplicado = resp.data.dados.length > 0 ? true : false
            }
            //Consulta Receita
            if (Helpers.somenteNumeros(this.prospect.US_CGC).length != 14) return 
            this.prospect.US_PESSOA = 'J'
            this.loadingCNPJ = true
            Helpers.receitaWS(this.prospect.US_CGC, this.retornoCNPJ);
        },

        async buscaEndereco() {
            if (this.prospect.US_CEP.length != 10) return
            const response = await Helpers.viaCep(this.prospect.US_CEP)
            if (response.status == '200') {
                this.prospect.US_END = response.data.logradouro
                this.prospect.US_BAIRRO = response.data.bairro
                this.prospect.US_MUN = response.data.localidade,
                this.prospect.US_COD_MUN = response.data.ibge.substring(2)
                this.prospect.US_EST = response.data.uf
            }
        },
    },
    watch: {
        recno: {
            deep: true,
            immediate: true,
            handler: function (val, oldVal) {
                this.reset()
                if (val != oldVal)
                    this.carregar()
            }
        },
        cnpj: {
            deep: true,
            immediate: true,
            handler: function (val, oldVal) {
                if (val != oldVal) {
                    this.prospect.US_CGC = val
                    this.buscaCNPJ()
                }
            }
        }
    },
    created() {
        Helpers.comboSegmentos().then(resp => {
            if (resp.status == '200') {
                this.segmentos = resp.data.dados
            }
        })
    }
}
</script>