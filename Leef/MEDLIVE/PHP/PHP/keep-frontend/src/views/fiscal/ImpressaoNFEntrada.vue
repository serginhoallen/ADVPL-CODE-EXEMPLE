
<template>
    <v-container fluid>
        <v-row>
            <v-col>
                <v-card>
                    <v-container fluid>
                        <v-row>
                            <v-col>
                                <v-text-field 
                                    dense
                                    label="Chave NFE" 
                                    v-model="chave"            
                                />
                            </v-col>
                            <v-col>
                                <v-btn 
                                    color="secondary"
                                    @click="imprimir"
                                    :loading="imprimindo"
                                >
                                    Imprimir
                                </v-btn>
                            </v-col>
                        </v-row>
                    </v-container>
                </v-card>
            </v-col>
        </v-row>
        <v-alert 
            type="error" 
            :value="alerta.visivel"
            dense 
        >
            {{ alerta.mensagem }}
        </v-alert>
    </v-container>
</template>

<script>
import Service from "@/services/ComprasService";

export default {
    name: "ImpressaoNFEntrada",
    data() {
        return {            
            chave: '',
            imprimindo: false,
            alerta: {
                visivel: false,
                mensagem: ''
            }                
        };
    },
    methods: {
        imprimir() {
            this.imprimindo = true
            Service.ImprimirNF(this.chave).then(resp => {
                const dec = new TextDecoder()
                let json = dec.decode(resp.data)
                try {
                    json = JSON.parse(json)
                } catch {
                    json = { erro: false }
                } finally {
                    if (resp.status == 200 && !json.erro) {
                        var blob = new Blob([resp.data], {type: 'application/pdf'});
                        var fileURL = window.URL.createObjectURL(blob);
                        var fileLink = document.createElement('a');
                        fileLink.href = fileURL;
                        fileLink.setAttribute('download', this.chave +'.pdf');
                        document.body.appendChild(fileLink);
                        fileLink.click();
                        this.chave = '';
                        this.alerta.visivel = false
                    } else {
                        this.alerta.visivel = true
                        this.alerta.mensagem = json.mensagem
                    }
                    this.imprimindo = false
                }
            });   
        }
    }
};
</script>