<template>
    <v-container fluid style="background-color: #224c62">
        <v-row class="fill-height scroll">
            <v-col>
                <v-sheet height="64">
                    <v-toolbar flat color="primary">
                        <v-btn class="mr-4" color="secondary" @click="setToday">
                            Hoje
                        </v-btn>
                        <v-btn
                            fab
                            small
                            color="secondary"
                            @click="prev"
                            class="mx-3"
                        >
                            <v-icon small>mdi-chevron-left</v-icon>
                        </v-btn>
                        <v-toolbar-title
                            v-if="$refs.calendar"
                            class="white--text headline"
                        >
                            {{ $refs.calendar.title }}
                        </v-toolbar-title>
                        <v-btn
                            fab
                            small
                            color="secondary"
                            @click="next"
                            class="mx-3"
                        >
                            <v-icon small>mdi-chevron-right</v-icon>
                        </v-btn>
                        <v-spacer />
                        <v-btn color="secondary" class="mr-2" @click="addEventManual">Novo Evento</v-btn>
                        <v-menu bottom right>
                            <template v-slot:activator="{ on, attrs }">
                                <v-btn
                                    color="secondary"
                                    v-bind="attrs"
                                    v-on="on"
                                >
                                    <span>{{ typeToLabel[type] }}</span>
                                    <v-icon right>mdi-menu-down</v-icon>
                                </v-btn>
                            </template>
                            <v-list>
                                <v-list-item @click="type = 'day'">
                                    <v-list-item-title>Dia</v-list-item-title>
                                </v-list-item>
                                <v-list-item @click="type = 'week'">
                                    <v-list-item-title
                                        >Semana</v-list-item-title
                                    >
                                </v-list-item>
                                <v-list-item @click="type = 'month'">
                                    <v-list-item-title>Mês</v-list-item-title>
                                </v-list-item>
                            </v-list>
                        </v-menu>
                        <v-btn class="ml-4" color="secondary" @click="$emit('exit')">Fechar</v-btn>
                    </v-toolbar>
                </v-sheet>
                <v-sheet height="65vh">
                    <v-calendar
                        ref="calendar"
                        v-model="focus"
                        color="primary"
                        :events="events"
                        :type="type"
                        locale="pt-BR"
                        event-ripple
                        :event-color="getColor"
                        event-end="fim"
                        event-name="assunto"
                        event-start="inicio"
                        event-more-text="Ver mais..."
                        @click:day="addEvent"
                        @click:event.self="showEvent"
                        @click:more.self="viewDay"
                        @click:date.self="viewDay"
                    >
                    </v-calendar>
                    <v-menu
                        v-model="selectedOpen"
                        :close-on-content-click="false"
                        :close-on-click="false"
                        :activator="selectedElement"
                        max-width="1024px"
                        offset-x
                        right
                        class="scroll"
                        content-class="scroll"
                        max-height="75vh"
                    >
                        <v-card color="grey lighten-3">
                            <v-container fluid>
                                <v-row :style="'margin-top:-13px;background-color:' + selectedEvent.cor">
                                    <v-col>
                                        <v-card-title class="popup-header">
                                            <v-text-field dark label="Assunto" autofocus flat v-model="selectedEvent.assunto"></v-text-field>
                                            <v-spacer />
                                            <v-btn class="mt-n16 mr-n4" icon @click="selectedOpen = false"><v-icon color="white">mdi-close</v-icon></v-btn>
                                        </v-card-title>
                                    </v-col>
                                </v-row>
                                <div style="display: flex; flex-direction: row">
                                    <div>
                                        <v-container fluid>
                                            <v-row dense justify="center">
                                                <v-col cols="6">
                                                    <v-select
                                                        :disabled="selectedEvent.idagendamento != ''"
                                                        label="Tipo"
                                                        :items="[
                                                            {
                                                                text: 'Tarefa',
                                                                value: 'A',
                                                            },
                                                            {
                                                                text: 'Visita',
                                                                value: 'V',
                                                            },
                                                        ]"
                                                        v-model="selectedEvent.tipo_agendamento"
                                                    />
                                                </v-col>
                                            </v-row>
                                            <v-row dense>
                                                <v-col>
                                                    <v-datetime-picker
                                                        label="Início:"
                                                        v-model="
                                                            selectedEvent.inicio
                                                        "
                                                        dateFormat="dd/MM/yyyy"
                                                        :timePickerProps="{
                                                            format: '24hr',
                                                        }"
                                                        :textFieldProps="{
                                                            dense: true,
                                                        }"
                                                        :datePickerProps="{
                                                            locale: 'pt-BR',
                                                            noTitle: true,
                                                        }"
                                                        clearText="Limpar"
                                                    />
                                                </v-col>
                                                <v-col>
                                                    <v-datetime-picker
                                                        label="Fim:"
                                                        v-model="
                                                            selectedEvent.fim
                                                        "
                                                        dateFormat="dd/MM/yyyy"
                                                        :timePickerProps="{
                                                            format: '24hr',
                                                        }"
                                                        :textFieldProps="{
                                                            dense: true,
                                                        }"
                                                        :datePickerProps="{
                                                            locale: 'pt-BR',
                                                            noTitle: true,
                                                        }"
                                                        clearText="Limpar"
                                                    />
                                                </v-col>
                                            </v-row>
                                            <v-row dense>
                                                <v-col>
                                                    <v-textarea
                                                        label="Descrição"
                                                        flat
                                                        v-model="
                                                            selectedEvent.descricao
                                                        "
                                                    ></v-textarea>
                                                </v-col>
                                            </v-row>
                                            <v-row
                                                align-content="center"
                                                dense
                                                justify="center"
                                            >
                                                <v-col cols="2">
                                                    <span
                                                        style="font-size: 15px"
                                                        >Cor da Etiqueta:</span
                                                    >
                                                </v-col>
                                                <v-col>
                                                    <v-color-picker
                                                        style="
                                                            background-color: transparent;
                                                        "
                                                        hide-canvas
                                                        hide-inputs
                                                        hide-mode-switch
                                                        show-swatches
                                                        :swatches="cores"
                                                        v-model="selectedEvent.cor"
                                                    ></v-color-picker>
                                                </v-col>
                                            </v-row>
                                            <v-row dense justify="center">
                                                <div style="display: flex">
                                                    <v-col>
                                                        <v-btn
                                                            color="secondary"
                                                            @click="deletar"
                                                        >
                                                            <v-icon left>mdi-delete</v-icon>
                                                            Excluir
                                                        </v-btn>
                                                    </v-col>
                                                    <v-col>
                                                        <v-btn
                                                            color="secondary"
                                                            @click="salvar"
                                                        >
                                                            <v-icon left>mdi-floppy</v-icon>
                                                            <div
                                                                v-text="selectedEvent.idagendamento == '' ? 'Inserir' : 'Editar'"
                                                            ></div>
                                                        </v-btn>
                                                    </v-col>
                                                </div>
                                            </v-row>
                                        </v-container>
                                    </div>
                                    <div
                                        v-if="selectedEvent.tipo_agendamento == 'V'"
                                    >
                                        <v-container>
                                            <v-row
                                                dense
                                                align-content="center"
                                                justify="center"
                                            >
                                                <v-col cols="5">
                                                    <v-checkbox
                                                        :disabled="
                                                            selectedEvent.idagendamento !=
                                                            ''
                                                        "
                                                        label="Prospect"
                                                        v-model="
                                                            selectedEvent.prospect
                                                        "
                                                    ></v-checkbox>
                                                </v-col>
                                                <v-col cols="">
                                                    <v-select
                                                        label="Meio"
                                                        :items="[
                                                            'Presencial',
                                                            'Remoto',
                                                        ]"
                                                        v-model="
                                                            selectedEvent.meio_comunicacao
                                                        "
                                                    ></v-select>
                                                </v-col>
                                            </v-row>
                                            <v-row
                                                dense
                                                align-content="center"
                                                justify="center"
                                            >
                                                <v-col
                                                    v-if="!selectedEvent.prospect"
                                                >
                                                    <v-autocomplete
                                                        :loading="loadClientes"
                                                        :disabled="selectedEvent.idagendamento != ''"
                                                        label="Cliente"
                                                        :items="clientes"
                                                        item-text="A1_NOME"
                                                        v-model="selectedEvent.entity"
                                                        item-value="R_E_C_N_O_"
                                                        :filter="filterObject"
                                                    >
                                                    <template v-slot:item="data">
                                                        {{ data.item.A1_COD + '/' + data.item.A1_LOJA + ' ' + data.item.A1_NOME + ' (' + data.item.A1_MUN + '-' + data.item.A1_EST + ')' }}
                                                    </template>
                                                    <template v-slot:selection="data">
                                                        {{ data.item.A1_COD + '/' + data.item.A1_LOJA + ' ' + data.item.A1_NOME + ' (' + data.item.A1_MUN + '-' + data.item.A1_EST + ')' }}
                                                    </template>
                                                    </v-autocomplete>
                                                </v-col>
                                                <v-col
                                                    v-if="
                                                        selectedEvent.prospect
                                                    "
                                                >
                                                    <v-autocomplete
                                                        :loading="loadProspects"
                                                        :disabled="
                                                            selectedEvent.idagendamento !=
                                                            ''
                                                        "
                                                        :search-input.sync="
                                                            searchProspect
                                                        "
                                                        label="Prospect"
                                                        cache-items
                                                        :items="prospects"
                                                        placeholder="Digite no mínimo 4 dígitos para pesquisar..."
                                                        no-data-text="Sem resultados"
                                                        item-text="US_NOME"
                                                        v-model="
                                                            selectedEvent.entity
                                                        "
                                                        item-value="R_E_C_N_O_"
                                                    >
                                                        <template
                                                            v-slot:item="{
                                                                item,
                                                            }"
                                                        >
                                                            <span
                                                                class="subtitle-2"
                                                                >{{
                                                                    item.US_COD +
                                                                    "-" +
                                                                    item.US_LOJA +
                                                                    " " +
                                                                    item.US_NOME
                                                                }}
                                                            </span>
                                                        </template>
                                                    </v-autocomplete>
                                                </v-col>
                                            </v-row>
                                            <v-row dense>
                                                <v-col cols="6">
                                                    <v-text-field
                                                        label="Profissional"
                                                        v-model="
                                                            selectedEvent.nome
                                                        "
                                                    ></v-text-field>
                                                </v-col>
                                                <v-col cols="6">
                                                    <v-autocomplete 
                                                        label="Segmento"
                                                        :items="segmentos"
                                                        item-value="X5_CHAVE"
                                                        item-text="X5_DESCRI"
                                                        v-model="selectedEvent.segmento"
                                                    />
                                                </v-col>
                                            </v-row>
                                            <v-row dense>
                                                <v-col>
                                                    <v-text-field
                                                        label="Cargo"
                                                        v-model="
                                                            selectedEvent.cargo
                                                        "
                                                    ></v-text-field>
                                                </v-col>
                                                <v-col>
                                                    <v-text-field
                                                        label="Setor"
                                                        v-model="selectedEvent.setor
                                                        "
                                                    ></v-text-field>
                                                </v-col>
                                            </v-row>
                                            <v-row dense>
                                                <v-col>
                                                    <v-autocomplete 
                                                        label="Especialidade"
                                                        :items="especialidades"
                                                        v-model="selectedEvent.especialidade"
                                                    />
                                                </v-col>
                                            </v-row>
                                            <v-row dense>
                                                <v-col>
                                                    <v-autocomplete 
                                                        label="Fornecedor"
                                                        item-text="A2_NREDUZ"
                                                        item-value="A2_COD"
                                                        :items="fornecedores"
                                                        v-model="selectedEvent.fornecedor"
                                                    />
                                                </v-col>
                                            </v-row>
                                            <v-row
                                                v-if="selectedEvent.idagendamento != '' "
                                                dense
                                            >
                                                <v-col>
                                                    <v-textarea
                                                        label="Desfecho"
                                                        v-model="selectedEvent.conclusao"
                                                    ></v-textarea>
                                                </v-col>
                                            </v-row>
                                            <v-row
                                                v-if="selectedEvent.idagendamento != ''"
                                                dense
                                                justify="center"
                                            >
                                                <v-col>
                                                    <v-menu
                                                        v-model="menuData"
                                                        :close-on-content-click="
                                                            false
                                                        "
                                                        :nudge-right="40"
                                                        transition="scale-transition"
                                                        offset-y
                                                        min-width="290px"
                                                    >
                                                        <template
                                                            v-slot:activator="{
                                                                on,
                                                                attrs,
                                                            }"
                                                        >
                                                            <v-text-field
                                                                v-model="
                                                                    selectedEvent.prox_visita
                                                                "
                                                                label="Próxima Visita"
                                                                prepend-icon="event"
                                                                readonly
                                                                v-bind="attrs"
                                                                v-on="on"
                                                            ></v-text-field>
                                                        </template>
                                                        <v-date-picker
                                                            locale="pt-BR"
                                                            v-model="
                                                                selectedEvent.prox_visita
                                                            "
                                                            @input="
                                                                menuData = false
                                                            "
                                                        ></v-date-picker>
                                                    </v-menu>
                                                </v-col>
                                            </v-row>
                                        </v-container>
                                    </div>
                                </div>
                            </v-container>
                        </v-card>
                    </v-menu>
                </v-sheet>
            </v-col>
        </v-row>
    </v-container>
</template>

<script>
import Service from "@/services/UsuarioService.js";
import Helper from "@/services/HelpersService.js";
import notify from "devextreme/ui/notify";
import moment from "moment";

export default {
    name: "Agenda",
    components: {},
    data() {
        return {
            searchProspect: "",
            focus: "",
            type: "month",
            typeToLabel: {
                month: "Mês",
                week: "Semana",
                day: "Dia",
            },
            cores: [
                ["#607D8B", "#212121", "#550000"],
                ["#ba34eb", "#FF0000", "#FF6F00"],
                ["#43A047", "#00AA00", "#005500"],
                ["#03A9F4", "#00AAAA", "#005555"],
                ["#0000FF", "#0000AA", "#000055"],
            ],
            especialidades: [
                { value: '1', text: 'Endocrinologista' },
                { value: '2', text: 'Pediratra' },
                { value: '3', text: 'Estética' },
                { value: '4', text: 'Cirurgião Dentista' },
                { value: '5', text: 'Cirurgião Plástico' },
                { value: '6', text: 'Dermatologista' },
            ],
            selectedEvent: {},
            selectedElement: null,
            selectedOpen: false,
            events: [],
            clientes: [],
            fornecedores: [],
            segmentos: [],
            loadClientes: false,
            loadProspects: false,
            prospects: [],
            menuData: false,
        };
    },
    mounted() {
        this.$refs.calendar.checkChange();
        this.buscaEventos();
        this.buscaClientes();
        this.buscaFornecedores();
        this.buscaSegmentos();
    },
    created() {
        const d = {};
        document.addEventListener("mousedown", (e) => {
            const closestDialog = e.target.closest(".v-menu__content");
            if (
                e.button === 0 &&
                closestDialog != null &&
                e.target.classList.contains("popup-header")
            ) {
                // element which can be used to move element
                d.el = closestDialog; // element which should be moved
                d.mouseStartX = e.clientX;
                d.mouseStartY = e.clientY;
                d.elStartX = d.el.getBoundingClientRect().left;
                d.elStartY = d.el.getBoundingClientRect().top;
                d.el.style.position = "fixed";
                d.el.style.margin = 0;
                d.oldTransition = d.el.style.transition;
                d.el.style.transition = "none";
            }
        });
        document.addEventListener("mousemove", (e) => {
            if (d.el === undefined) return;
            d.el.style.left =
                Math.min(
                    Math.max(d.elStartX + e.clientX - d.mouseStartX, 0),
                    window.innerWidth - d.el.getBoundingClientRect().width
                ) + "px";
            d.el.style.top =
                Math.min(
                    Math.max(d.elStartY + e.clientY - d.mouseStartY, 0),
                    window.innerHeight - d.el.getBoundingClientRect().height
                ) + "px";
        });
        document.addEventListener("mouseup", () => {
            if (d.el === undefined) return;
            d.el.style.transition = d.oldTransition;
            d.el = undefined;
        });
        setInterval(() => {
            // prevent out of bounds
            const dialog = document.querySelector(".v-menu__content");
            if (dialog === null) return;
            dialog.style.left =
                Math.min(
                    parseInt(dialog.style.left),
                    window.innerWidth - dialog.getBoundingClientRect().width
                ) + "px";
            dialog.style.top =
                Math.min(
                    parseInt(dialog.style.top),
                    window.innerHeight - dialog.getBoundingClientRect().height
                ) + "px";
        }, 100);
    },

    watch: {
        searchProspect(val) {
            val && val.length > 4 && this.querySelections(val);
        },
    },

    methods: {
        querySelections(v) {
            this.loadingProspect = true;
            Helper.comboProspects(v)
                .then((res) => {
                    this.prospects = res.data.dados;
                })
                .finally(() => (this.loadProspects = false));
        },

        async salvar() {
            if (this.selectedEvent.prospect)
                this.selectedEvent.recno_sus = this.selectedEvent.entity;
            if (!this.selectedEvent.prospect)
                this.selectedEvent.recno_sa1 = this.selectedEvent.entity;
            this.selectedEvent.timed =
                this.selectedEvent.fim - this.selectedEvent.inicio == 86340000
                    ? true
                    : false;
            this.selectedEvent.inicio = moment(
                this.selectedEvent.inicio
            ).format("YYYY-MM-DD HH:mm:ss");
            this.selectedEvent.fim = moment(this.selectedEvent.fim).format(
                "YYYY-MM-DD HH:mm:ss"
            );
            if (this.selectedEvent.prox_visita != null)
                this.selectedEvent.prox_visita = moment(
                    this.selectedEvent.prox_visita
                ).format("YYYY-MM-DD HH:mm:ss");
            if (this.selectedEvent.idagendamento == "") {
                await Service.insereAgendamento(this.selectedEvent).then(
                    (res) => {
                        if (res.data.erro) {
                            return notify(
                                "Problema ao Inserir: " + res.mensagem,
                                "info",
                                5000
                            );
                        }
                    }
                );
            } else {
                this.selectedEvent.finalizado = (this.selectedEvent.conclusao ? this.selectedEvent.conclusao.length : 0) > 0;
                await Service.editaAgendamento(
                    this.selectedEvent.idagendamento,
                    this.selectedEvent
                ).then((res) => {
                    if (res.data.erro) {
                        return notify(
                            "Problema ao editar: " + res.mensagem,
                            "info",
                            5000
                        );
                    }
                });
            }
            notify("Salvo com sucesso", "info", 5000);
            this.events = [];
            this.buscaEventos();
            this.selectedElement = null;
            this.selectedEvent = {};
            this.selectedOpen = false;
        },

        deletar() {
            if (!this.selectedEvent.idagendamento) {
                this.selectedEvent = {};
                this.events.pop();
                this.selectedOpen = false;
            } else if (confirm("Deseja realmente excluir esse agendamento?")) {
                Service.deletaAgendamento(
                    this.selectedEvent.idagendamento
                ).then((res) => {
                    if (!res.data.erro) {
                        notify(
                            "Agendamento deletado com sucesso",
                            "success",
                            5000
                        );
                        this.selectedOpen = false;
                        this.buscaEventos();
                    }
                });
            }
        },

        buscaFornecedores(){
            Helper.comboFornecedores().then(resp =>{
                if (resp.status == '200') {
                    this.fornecedores = resp.data.dados
                }
            })
        },

        buscaSegmentos(){
            Helper.comboSegmentos().then(resp => {
                if (resp.status == '200') {
                    this.segmentos = resp.data.dados
                }   
            })
        },

        buscaEventos() {
            Service.listaAgendamentos().then((res) => {
                this.events = res.data.dados;
            });
        },

        buscaClientes() {
            this.loadClientes = true;
            Helper.comboClientes().then((res) => {
                this.clientes = res.data.dados;
                this.loadClientes = false;
            });
        },

        getColor: (event) => {
            return event.cor;
        },

        addEvent(event) {
            if (this.events.length != 0)
                if (!this.events[this.events.length - 1].idusuario)
                    this.events.pop();
            let newEvent = {
                assunto: "Novo Evento",
                tipo_agendamento: "A",
                inicio: new Date(event.date + " 00:00"),
                fim: new Date(event.date + " 23:59"),
                timed: false,
                cor: "#224c62",
                idagendamento: "",
            };
            this.events.push(newEvent);
            this.selectedEvent = newEvent;
        },

        showEvent({ nativeEvent, event }) {
            const open = () => {
                this.selectedEvent = event;
                if (event.recno_sa1 != null)
                    this.selectedEvent.entity = event.recno_sa1;
                if (event.recno_sus != null) {
                    this.selectedEvent.entity = event.recno_sus;
                    this.selectedEvent.prospect = true;
                    this.loadProspects = true;
                    Helper.getSingleProspect(event.recno_sus).then((res) => {
                        this.prospects = res.data.dados;
                        this.loadProspects = false;
                    });
                }
                this.selectedEvent.inicio = new Date(this.selectedEvent.inicio);
                this.selectedEvent.fim = new Date(this.selectedEvent.fim);
                this.selectedElement = nativeEvent.target;
                this.selectedOpen = true;
            };
            if (this.selectedOpen) {
                this.selectedOpen = false;
                setTimeout(open, 10);
            } else {
                open();
            }
            nativeEvent.stopPropagation();
        },

        addEventManual(event) {
            if (this.events.length != 0)
                if (!this.events[this.events.length - 1].idusuario)
                    this.events.pop();
            let newEvent = {
                assunto: "Novo Evento",
                tipo_agendamento: "A",
                inicio: new Date(this.$moment().format('YYYY-MM-DD') + " 00:00"),
                fim: new Date(this.$moment().format('YYYY-MM-DD') + " 23:59"),
                timed: false,
                cor: "#224c62",
                idagendamento: "",
            };
            this.events.push(newEvent);
            this.selectedEvent = newEvent
            this.selectedElement = event.target;
            this.selectedOpen = true;
        },


        viewDay({ date }) {
            this.focus = date;
            this.type = "day";
        },

        setToday() {
            this.focus = "";
        },
        prev() {
            this.$refs.calendar.prev();
        },
        next() {
            this.$refs.calendar.next();
        },

        filterObject(item, queryText, itemText) {
            return (
                item.A1_COD.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1 || item.A1_NOME.toLocaleLowerCase().indexOf(queryText.toLocaleLowerCase()) > -1
            );
        }
    },
};
</script>

<style lang="scss" scoped>
    .v-menu__content .popup-header {
        cursor: move;
    }

    .v-menu__content .popup-header:active {
        cursor: move;
    }
</style>