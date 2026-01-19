<template>
    <v-card color="grey lighten-3">   
        <v-container fluid>  
            <v-row :style="'margin-top:-13px;background-color:' + event.cor">
                <v-col>
                    <v-card-title class="popup-header">                                                                                  
                        <v-text-field dark label="Assunto" autofocus flat v-model="event.assunto"></v-text-field>                                    
                        <v-spacer/>                                   
                        <v-btn class="mt-n16 mr-n4" icon @click="$emit('exit')">
                            <v-icon color="white">mdi-close</v-icon>
                        </v-btn>                                 
                    </v-card-title>
                </v-col>
            </v-row>   
            <div style="display:flex; flex-direction:row"> 
                <div>
                    <v-container fluid>
                        <v-row dense justify="center">
                            <v-col cols="6"> 
                                <v-select label="Tipo" v-model="event.tipo_agendamento" :items="[{text:'Tarefa', value:'A'}, {text:'Visita', value:'V'}]" readonly></v-select>
                            </v-col>
                        </v-row>                                        
                        <v-row dense>
                            <v-col>                                        
                                <v-datetime-picker 
                                    label="Início:" 
                                    v-model="event.inicio"
                                    dateFormat="dd/MM/yyyy"
                                    :timePickerProps="{ format: '24hr' }"
                                    :textFieldProps="{ dense: true }"
                                    :datePickerProps="{ locale:'pt-BR', noTitle:true}"
                                    clearText="Limpar"                                            
                                />
                            </v-col>
                            <v-col>
                                <v-datetime-picker 
                                    label="Fim:" 
                                    v-model="event.fim"
                                    dateFormat="dd/MM/yyyy"
                                    :timePickerProps="{ format: '24hr' }"
                                    :textFieldProps="{ dense: true }"
                                    :datePickerProps="{ locale:'pt-BR', noTitle:true}"
                                    clearText="Limpar"
                                />                                                                                                                                                                       
                            </v-col>
                        </v-row>                                       
                        <v-row dense>
                            <v-col>
                                <v-textarea label="Descrição" flat v-model="event.descricao"></v-textarea> 
                            </v-col>    
                        </v-row>
                        <v-row align-content="center" dense justify="center">
                            <v-col cols="2">
                                <span style="font-size:15px">Cor da Etiqueta:</span>                                                                               
                            </v-col>    
                            <v-col>
                                <v-color-picker style="background-color:transparent" hide-canvas hide-inputs hide-mode-switch show-swatches :swatches="cores" v-model="event.cor"></v-color-picker>
                            </v-col>
                        </v-row>
                        <v-row dense justify="center">
                            <div style="display:flex">
                                    <v-col>                                                    
                                    <v-btn color="secondary" @click="$emit('exit')">
                                        <v-icon left>mdi-delete</v-icon>
                                        Cancelar
                                    </v-btn>   
                                </v-col>                            
                                <v-col>
                                    <v-btn color="secondary" @click="salvar">
                                        <v-icon left>mdi-floppy</v-icon>    
                                        Inserir                                              
                                    </v-btn>                                                     
                                </v-col>
                            </div>
                        </v-row>
                    </v-container>
                </div>
                <div v-if="event.tipo_agendamento == 'V'">
                    <v-container>
                        <v-row dense align-content="center" justify="center">
                            <v-col cols="5">
                                <v-checkbox readonly label="Prospect" v-model="prospect"></v-checkbox>
                            </v-col>
                            <v-col cols="">
                                <v-select label="Meio" :items="['Presencial', 'Remoto']" v-model="event.meio_comunicacao"></v-select>
                            </v-col>
                        </v-row>                                            
                        <v-row dense align-content="center" justify="center">
                            <v-col>
                                <v-text-field      
                                    readonly                                                                  
                                    :label="prospect ? 'Prospect' : 'Cliente'"                                                                         
                                    v-model="entity"
                                >
                                </v-text-field>                                                
                            </v-col>
                        </v-row>
                        <v-row dense>
                            <v-col>
                                <v-text-field label="Profissional" v-model="event.nome"></v-text-field>
                            </v-col>                                                 
                        </v-row>
                        <v-row dense>
                            <v-col>
                                <v-text-field label="Cargo" v-model="event.cargo"></v-text-field>
                            </v-col>                                                 
                            <v-col>
                                <v-text-field label="Setor" v-model="event.setor"></v-text-field>
                            </v-col>                                                 
                        </v-row>                       
                    </v-container>                                        
                </div>
            </div>     
        </v-container>                                                                             
    </v-card>                
</template>

<script>
import Service from '@/services/UsuarioService'
import notify from 'devextreme/ui/notify';
import moment from 'moment'

export default {
    name: 'FormEventoAgenda',
    props: {
        prospect: {
            type: Boolean
        },
        entity: {
            type: String
        },
        recno: {
            type: String
        }
    },
    data() {
        return {
            event: {
                cor:"#224c62",
                inicio: new Date(),
                fim: new Date(),
                tipo_agendamento: "V"
            },
            cores:[
                ['#607D8B', '#212121', '#550000'],
                ['#ba34eb', '#FF0000', '#FF6F00'],
                ['#43A047', '#00AA00', '#005500'],
                ['#03A9F4', '#00AAAA', '#005555'],
                ['#0000FF', '#0000AA', '#000055'],
            ],
        }
    },   
    watch: {
        recno: {
            deep: true,
            immediate: true,
            handler: function () {
                this.reset()                
            }
        }
    },
    methods: {
        reset(){
            this.event = {
                cor:"#224c62",
                inicio: new Date(),
                fim: new Date(),
                tipo_agendamento: "V",
                descricao:"",
                cargo:"",
                nome:"",
                setor:"",
                meio_comunicacao:"",
                assunto:""
            }
        },
        salvar(){
            if(this.prospect) this.event.recno_sus = this.recno
            if(!this.prospect) this.event.recno_sa1 = this.recno
            this.event.timed = (this.event.fim - this.event.inicio) == 86340000 ? true : false
            this.event.inicio = moment(this.event.inicio).format('YYYY-MM-DD HH:mm:ss')
            this.event.fim = moment(this.event.fim).format('YYYY-MM-DD HH:mm:ss')                          
            Service.insereAgendamento(this.event).then(res=>{
                if(res.data.erro){                        
                    return notify("Problema ao Inserir: " + res.mensagem, "error", 5000)
                }
                notify("Salvo com sucesso", "success", 5000)
                this.$emit('exit')
            })                                         
        },
    },
}
</script>