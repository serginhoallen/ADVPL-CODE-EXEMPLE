<template>
    <v-form
        v-model="valid">
        <v-progress-linear
            v-if="carregando"
            indeterminate
            color="primary" 
        />
        <v-container fluid>
            <v-row>
                <v-col>
                    <v-text-field
                        counter="50"
                        label="Nome do Contato"
                        v-model="contato.U5_CONTAT"
                    />
                </v-col>
                <v-col>
                    <v-autocomplete
                        label="Cliente"
                        return-object
                        hide-selected
                        hide-no-data
                        item-text="A1_NOME"
                        item-value="R_E_C_N_O_"
                        :value="cliente.R_E_C_N_O_"
                        @input="setCliente"
                        :items="clientes"
                        :loading="clientesLoading">
                        <template v-slot:item="{item}">
                            <v-list-item-content v-text="item.A1_COD + '/' + item.A1_LOJA + ' - ' + item.A1_NOME" />
                        </template> 
                    </v-autocomplete>
                </v-col>
                <v-col cols="1">
                    <v-text-field
                        type="number"
                        label="DDD"
                        counter="3" 
                        v-model="contato.U5_DDD"
                    />
                </v-col>
                <v-col>
                    <v-text-field
                        len
                        type="text"
                        label="Telefone" 
                        v-model="contato.U5_FCOM1"
                    />
                </v-col>
            </v-row>
            <v-row>
                <v-col cols="5">
                    <v-text-field
                        counter="100"
                        label="Endereço" 
                        v-model="contato.U5_END"
                    />
                </v-col>
                <v-col>
                    <v-text-field
                        counter="50"
                        label="Bairro" 
                        v-model="contato.U5_BAIRRO"
                    />
                </v-col>
                <v-col>
                    <v-text-field
                        counter="50"
                        label="Município"
                        v-model="contato.U5_MUN" 
                    />
                </v-col>
                <v-col cols="1">
                    <v-select
                        :items="estados"
                        label="Estado"
                        v-model="contato.U5_EST"
                    />
                </v-col>
            </v-row>
            <v-row>
                <v-col cols="4">
                    <v-text-field
                        type="email"
                        label="Email" 
                        counter="60"
                        v-model="contato.U5_EMAIL"
                    />
                </v-col>
                <v-col cols="2">
                    <v-text-field
                        type="date"
                        label="Aniversário"
                        v-model="contato.U5_NIVER" 
                    />
                </v-col>
            </v-row>
            <v-row>            
                <v-spacer/>                                                
                <v-btn
                    color="secondary"
                    class="mr-4"
                    @click="cancelar">
                    Cancelar
                </v-btn>
                <v-btn
                    :disabled="!valid"
                    color="secondary"
                    class="mr-4"
                    @click="salvar">
                    Salvar
                </v-btn>   
            </v-row>
        </v-container>
    </v-form>
</template>

<script>
import Service from '@/services/ClienteService'

export default {
    name: 'FormContato',
    data() {
        return {
            carregando: true,
            contato: {},
            valid: false,
            cliente: { R_E_C_N_O_: 0},
            clientes: [],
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
            entries: [],
            clientesLoading: false,
            clientesSearch: null,
            clientesModel: null
        }
    },
    props: {
        recno: {
            type: Number,
            default: 0
        }
    },
    watch: {
        recno() {
            this.carregar()
        }
    },
    mounted() {
        this.carregar()
    },
    methods: {
        carregar() {
            if (this.recno) {
                Service.getContato(this.recno).then(resp => {
                    const c = resp.data.dados
                    this.contato = {
                        U5_CONTAT: c.U5_CONTAT,
                        U5_CLIENTE: c.U5_CLIENTE,
                        U5_LOJA: c.U5_LOJA,
                        U5_DDD: c.U5_DDD,
                        U5_FCOM1: c.U5_FCOM1,
                        U5_END: c.U5_END,
                        U5_BAIRRO: c.U5_BAIRRO,
                        U5_MUN: c.U5_MUN,
                        U5_EST: c.U5_EST,
                        U5_EMAIL: c.U5_EMAIL,
                        U5_NIVER: c.U5_NIVER,
                        R_E_C_N_O_: c.R_E_C_N_O_
                    }
                    this.carregando = false
                    this.carregarClientes()
                }).catch(() => {
                    this.carregando = false
                })      
            } else {
                this.carregando = false
            }
        },
        carregarClientes() {
            if (this.clientes.length > 0) {
                this.getCliente()
            } else {
                this.clientesLoading = true
                Service.getComboClientes().then(resp => {
                    this.clientes = resp.data.dados;
                    this.getCliente()
                }).finally(() => (this.clientesLoading = false));
            }
        },
        salvar() {
            this.carregando = true;
            if (this.recno) {
                Service.editContato(this.recno, this.contato).then(() => {
                    this.$emit('salvo', this.contato)
                    this.recno = null
                    this.contato = null
                    this.cliente = null
                }).finally(() => (this.clientesLoading = false));
            }
        },
        cancelar() {
            this.$emit('cancelado', this.contato)
            this.recno = null
            this.contato = null
            this.cliente = { R_E_C_N_O_: 0}
            this.carregando = false
        },
        setCliente(cliente) {
            this.contato.U5_CLIENTE = cliente.A1_COD
            this.contato.U5_LOJA = cliente.A1_LOJA
        },
        getCliente() {
            if (this.contato.U5_CLIENTE && this.contato.U5_LOJA) {
                const filter = this.clientes.filter((val) => {
                    return val.A1_COD == this.contato.U5_CLIENTE && val.A1_LOJA == this.contato.U5_LOJA
                })
                if (filter.length > 0) {
                    this.cliente = filter[0]
                } else {
                    this.cliente = {R_E_C_N_O_: 0}
                }
            } else {
                this.cliente = {R_E_C_N_O_: 0}
            }
        }
    },
}
</script>