<template>
    <v-card>
        <v-toolbar dark color="primary" dense class="mb-3">
            <v-toolbar-title>
                Cadastrar Interação
            </v-toolbar-title>
        </v-toolbar>
        <v-card-text style="max-height: 400px; overflow-y: scroll">
            <v-progress-linear
                v-if="carregando"
                indeterminate
                color="primary" 
            />
            <v-form
                ref="form">
                <v-expansion-panels hover v-model="panel" multiple>
                    <v-expansion-panel>
                        <v-expansion-panel-header>Geral</v-expansion-panel-header>
                        <v-expansion-panel-content>
                            <v-row>
                                <v-col>
                                    <v-select 
                                        :rules="[$store.state.rules.requiredString]" 
                                        style="max-width:400px" 
                                        dense 
                                        :items="tipos" 
                                        v-model="interacao.tipo" 
                                        label="Tipo" 
                                    />
                                </v-col>
                                <v-col>
                                    <v-select
                                        :rules="[$store.state.rules.requiredString]"
                                        style="max-width:400px"
                                        dense
                                        :items="origens"
                                        v-model="interacao.origem"
                                        label="Origem"
                                    />
                                </v-col>
                                <v-col>
                                    <v-select
                                        :rules="[$store.state.rules.requiredString]"
                                        style="max-width:400px"
                                        dense
                                        :items="formas_interacao"
                                        v-model="interacao.forma_interacao"
                                        label="Forma de Interação"
                                    />
                                </v-col>
                            </v-row>
                            <v-row>
                                <v-col>
                                    <v-textarea 
                                        label="Interação" 
                                        v-model="interacao.interacao"
                                        :rules="[$store.state.rules.requiredString]"
                                    />
                                </v-col>
                            </v-row>
                            <v-row>
                                <v-col>
                                    <v-select
                                        :rules="[$store.state.rules.requiredString]"
                                        style="max-width:200px"
                                        dense
                                        :items="status"
                                        v-model="interacao.etapa_funil"
                                        label="Status"
                                    />
                                </v-col>
                            </v-row>
                        </v-expansion-panel-content>
                    </v-expansion-panel>
                    <v-expansion-panel>
                        <v-expansion-panel-header>Informações do Contato</v-expansion-panel-header>
                        <v-expansion-panel-content>
                            <v-row>
                                <v-col cols="2">
                                    <v-select
                                        style="max-width:400px"
                                        dense
                                        :items="cargos_contato"
                                        v-model="interacao.contato_cargo"
                                        label="Cargo do Contato">
                                    </v-select>
                                </v-col>
                                <v-col cols="5">
                                    <v-text-field
                                        dense
                                        counter="50"
                                        label="Nome do Contato"
                                        v-model="interacao.contato_nome" 
                                    />
                                </v-col>
                                <v-col cols="5">
                                    <v-text-field
                                        dense
                                        counter="50"
                                        label="Email do Contato"
                                        v-model="interacao.contato_email" 
                                    />
                                </v-col>
                            </v-row>
                            <v-row>
                                <v-col>
                                    <v-text-field
                                        dense
                                        counter="20"
                                        label="Telefone do Contato"
                                        v-model="interacao.contato_telefone" 
                                        v-mask="['(##) ####-####', '(##) #####-####']"
                                    />
                                </v-col>
                                <v-col>
                                    <v-select
                                        style="max-width:400px"
                                        dense
                                        multiple
                                        :items="dias_uteis"
                                        v-model="interacao.melhores_dias"
                                        label="Melhores dias para contato">
                                    </v-select>
                                </v-col>
                                <v-col>
                                    <v-select
                                        style="max-width:400px"
                                        dense
                                        multiple
                                        :items="horas_uteis"
                                        v-model="interacao.melhores_horarios"
                                        label="Melhores horários para contato">
                                    </v-select>
                                </v-col>
                                <v-col>
                                    <v-datetime-picker 
                                        label="Criar lembrete para o dia:" 
                                        v-model="lembrete"
                                        dateFormat="dd/MM/yyyy"
                                        :timePickerProps="{ format: '24hr' }"
                                        :textFieldProps="{ dense: true }"
                                    />
                                </v-col>
                            </v-row>
                        </v-expansion-panel-content>
                    </v-expansion-panel>
                </v-expansion-panels>
            </v-form>
        </v-card-text>
        <v-card-actions>
            <v-container fluid>
                <v-row justify="end">
                    <v-btn class="mx-2" @click="cancelar" color="secondary" dark>Cancelar</v-btn>
                    <v-btn :loading="salvando" class="mx-2" @click="salvar" color="secondary" dark>Salvar</v-btn>
                </v-row>
            </v-container>
        </v-card-actions>
        <v-snackbar v-model="snackbar" :color="snackcolor">{{ mensagem }}</v-snackbar>
    </v-card>
</template>

<script>
import Service from '@/services/ProspeccaoService'
import Helpers from '@/services/HelpersService'

export default {
    name: 'FormInteracaoProspeccao',
    props: {
        recno: {
            type: Number,
            default: null
        },
        recnoProspect: {
            default: null
        },
        recnoDatasus: {
            default: null
        }
    },
    data() {
        return {
            panel: [0],
            interacao: {},
            salvando: false,
            lembrete: '',
            carregando: false,
            snackbar: false,
            mensagem: '',
            snackcolor: 'success',
            tipos: [
                {value:"Ativo", text:"Ativo"},
                {value:"Receptivo", text:"Receptivo"},
            ],
            origens: [
                {value:"Datasus", text:"Datasus"},
                {value:"Google", text:"Google"},
                {value:"Telefone", text:"Telefone"},
                {value:"Email", text:"Email"},
                {value:"Redes Sociais", text:"Redes Sociais"},
                {value:"Portais", text:"Portais"}
            ],
            formas_interacao: [
                {value:"WhatsApp", text: 'WhatsApp'},
                {value:"Skype", text: 'Skype'},
                {value:"Telefone", text:"Telefone"},
                {value:"Email", text:"Email"},
                {value:"Visita", text:"Visita"}
            ],
            status: [
                {value:"Não Contatado", text:"Não Contatado"},
                {value:"Qualificado", text:"Qualificado"},
                {value:"Interesse", text:"Interesse"},
                {value:"Cliente", text:"Cliente"},
                {value:"Cancelado/Sem Interesse", text:"Cancelado/Sem Interesse"},
                {value:"Desconsiderar", text:"Desconsiderar"}
            ], 
            cargos_contato: [
                {value:"Comprador", text:"Comprador"},
                {value:"Farmaceutico", text:"Farmaceutico"},
                {value:"Enfermeiro", text:"Enfermeiro"},
                {value:"Financeiro", text:"Financeiro"},
                {value:"Médico Técnico", text:"Médico Técnico"},
                {value:"Administrador", text:"Administrador"},
                {value:"Diretor", text:"Diretor"}
            ],
            dias_uteis: [
                {value:"Segunda", text:"Segunda-feira"},
                {value:"Terça", text:"Terça-feira"},
                {value:"Quarta", text:"Quarta-feira"},
                {value:"Quinta", text:"Quinta-feira"},
                {value:"Sexta", text:"Sexta-feira"},
                {value:"Sábado", text:"Sábado"},
            ],
            horas_uteis: [
                {value:"6", text:"6h"},
                {value:"7", text:"7h"},
                {value:"8", text:"8h"},
                {value:"9", text:"9h"},
                {value:"10", text:"10h"},
                {value:"11", text:"11h"},
                {value:"12", text:"12h"},
                {value:"13", text:"13h"},
                {value:"14", text:"14h"},
                {value:"15", text:"15h"},
                {value:"16", text:"16h"},
                {value:"17", text:"17h"},
                {value:"18", text:"18h"},
                {value:"19", text:"19h"},
                {value:"20", text:"20h"},
                {value:"21", text:"21h"},
                {value:"22", text:"22h"},
            ]
        }
    },

    watch: {
        recno: {
            deep: true,
            immediate: true,
            handler: function () {
                this.reset();
                this.carregar()
            }
        }
    },
    methods: {
        carregar() {
            this.carregando = true
            if (this.recno) {
                Service.getInteracao(this.recno).then(resp => {
                    this.interacao = resp.data.dados
                    this.interacao.melhores_dias = this.interacao.melhores_dias.split(',')
                    this.interacao.melhores_horarios = this.interacao.melhores_horarios.split(',')
                    this.carregando = false
                })
            } else {
                this.carregando = false
            }
        },
        salvar() {
            if (!this.$refs.form.validate()) return 
            this.salvando = true
            let interacao = this.preparaForm()
            let fn = this.recno ? Service.setInteracao : Service.newInteracao
            this.carregando = true
            interacao.melhores_dias = interacao.melhores_dias ? interacao.melhores_dias.join(',') : ''
            interacao.melhores_horarios = interacao.melhores_horarios ? interacao.melhores_horarios.join(',') : ''
            fn(interacao, this.recno).then(resp => {
                if (!resp.data.erro) {
                    if (this.lembrete) {
                        const dados = {
                            agendado_para: this.lembrete,
                            lembrete: interacao.interacao
                        }
                        Service.newLembrete(dados).finally(() => {
                            this.carregando = false
                            this.lembrete = ''
                        })
                        this.mensagem = resp.data.dados.mensagem
                        this.snackcolor = resp.data.erro ? 'danger' : 'success'
                        this.snackbar = true
                        this.carregando = false;
                        this.reset()
                        this.$emit('salvo', resp.data.dados)
                    } else {
                        this.carregando = false;
                        this.reset()
                        this.$emit('salvo', resp.data.dados)
                    }
                } else {
                    this.carregando = false;
                    this.mensagem = resp.data.dados.mensagem
                    this.snackcolor = resp.data.erro ? 'danger' : 'success'
                    this.snackbar = true
                }
                this.salvando = false
            });
        },
        cancelar() {
            this.reset()
            this.$emit('cancelado')
        },
        reset() {
            this.interacao = {
                idinteracao: 0,
                datahora: null,
                interacao: null,
                idprospect: null,
                idestab_datasus: null,
                idusuario: null,
                usuario: null,
                tipo: null,
                origem: null,
                forma_interacao: null,
                etapa_funil: null,
                contato_cargo: null,
                contato_nome: null,
                contato_email: null,
                contato_telefone: null,
                melhores_dias: null,
                melhores_horarios: null
            }
        },
        preparaForm() {
            let formRest = Object.assign({}, this.interacao)
            formRest.contato_telefone = Helpers.somenteNumeros(formRest.contato_telefone)
            formRest.idprospect = this.recnoProspect
            formRest.idestab_datasus = this.recnoDatasus
            return formRest
        }
    },
}
</script>