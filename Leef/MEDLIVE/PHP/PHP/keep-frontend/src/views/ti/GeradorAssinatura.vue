
<template>
    <base-card>
        <v-container fluid>
                <v-row>
                    <v-col cols="4">
                        <v-text-field hint="Nome do Colaborador. Ex: João da Silva" label="Nome" @change="atualiza" v-model="nome"></v-text-field>
                    </v-col>
                </v-row>
                <v-row>
                    <v-col cols="2">
                        <v-text-field hint="Setor do Colaborador. Ex: Logística" label="Setor" @change="atualiza"  v-model="setor"></v-text-field>
                    </v-col>
                    <v-col cols="2">
                        <v-text-field hint="Cargo do Colaborador. Ex: Auxiliar de Logística" label="Cargo" @change="atualiza"  v-model="cargo"></v-text-field>
                    </v-col>
                </v-row>
                <v-row>
                    <v-col cols="4">
                        <v-text-field hint="Email do Colaborador. Ex: jsilva@medlive.com.br" label="Email" @change="atualiza"  v-model="email" type="mail"></v-text-field>
                    </v-col>
                </v-row>
                <v-row>
                    <v-col cols="2">
                        <v-checkbox v-model="comercial" @change="atualiza" label="Usuário Comercial"></v-checkbox>
                    </v-col>
                    <v-col cols="2">
                        <v-text-field hint="Ramal do Colaborador. Ex: 7600" v-model="ramal" @change="atualiza"  label="Ramal"></v-text-field>
                    </v-col>
                </v-row>
                <v-row>
                    <v-btn class="ma-2" color="secondary" href="http://keepapi.medlive.local/storage/documentos/manual.pdf" target="_blank"><v-icon left>mdi-file-cog-outline</v-icon> Manual para Alteração</v-btn>
                    <v-btn class="ma-2" color="secondary" @click="download"><v-icon left>mdi-download</v-icon>Download</v-btn>
                    <v-btn class="ma-2" color="secondary" @click="copiar"><v-icon left>mdi-pencil</v-icon>Copiar</v-btn>
                </v-row>
                <v-row>
                    <h2 class="ml-4" style="color:#5a6870 ">Preview:</h2>
                </v-row>
                <div id = "preview">/</div>
        </v-container>

    </base-card>
</template>

<style scoped>
</style>

<script>
import BaseCard from '@/components/BaseCard'

export default {
    name: 'CadastroAtivos',
    components: {
        BaseCard,
    },
    data() {
        return {
            nome:'',
            cargo:'',
            setor:'',
            ramal:'',
            email: '',
            comercial:false,
        }
    },
    mounted() {
        this.atualiza()
    },
    methods:{
        atualiza(){
            let html = `
            <table border="0" cellspacing="0" style="margin-bottom:0;">
            <tr><td><img src="http://www.medlive.com.br/wp-content/themes/medlive/img/mdl-bar.png" width="780" height="4" alt=""/>
            </td></tr></table><table border="0" cellspacing="0" style="margin-top:0;"><tbody><tr>
            <td width="250" valign="middle"><img  src="http://www.medlive.com.br/wp-content/themes/medlive/img/mdl-logo.png" width="210" height="61" alt="Medlive"/>
            </td><td width="320" valign="top"><p style="font-family:Arial;font-size:15px;color:#0099b0;">
            <strong>${this.nome}</strong>
            <br/>${this.setor} | ${this.cargo}</p><p style="font-family:Arial;font-size:15px;color:#5a6870;">
            <small>(51) 3718-7600 | <a href="mailto:${this.email}" style="color:#5a6870;text-decoration:none;">${this.email}</a>
            </small></p><p style="font-family:Arial;font-size:15px;color:#5a6870;">
            <small>Canal de Denúncias:
            <a href="mailto:etica@medlive.com.br" style="color:#5a6870;text-decoration:none;">
                etica@medlive.com.br
            </a>
            </small>
            </p><p style="font-family:Arial;font-size:15px;color:#5a6870;"><small>Medilar Imp. e Dist. de Prod.<br/>Médico-Hospitalares S/A</small>
            <br/><small><span style="font-family:Arial;color:#0099b0;"><a style="color:#0099b0;text-decoration:none;" href="http://www.medlive.com.br">
            <strong>medlive</strong>.com.br</a></span></p></small></td>
            <td style="width: 110px; text-align: center;">
                <img width="92" height="153" id="gptw2020" alt="Medlive" src="http://www.medlive.com.br/wp-content/themes/medlive/img/selo-gptw2020.jpg"/>
            </td>`
            if(this.comercial == true){
                html+=`<td width="130"><img src="http://www.medlive.com.br/wp-content/themes/medlive/img/mdl-atend.png" width="105" height="108" style="text-decoration:none;"><br><p style="font-family:Arial;font-size:15px;color:#0099b0;">(51) 3718-${this.ramal}</p></a></small></p></td></tr></tbody></table>`
            }else{
                html += '</tr></tbody></table>'
            }
            html += `<table><tbody><tr><td style="font-size:10px; text-align:justify" width="900"><i>Esta mensagem contém informações confidenciais e destinadas exclusivamente ao uso do(s) destinatário(s) indicado(s).
            Também pode ser legalmente privilegiada e protegida.
            Se você não for o destinatário pretendido, é estritamente proibida qualquer distribuição, divulgação, cópia ou outro uso desta mensagem, seu conteúdo e quaisquer anexos.
            Se você recebeu esta mensagem por engano, notifique o remetente imediatamente e exclua a mensagem e todos os anexos do seu sistema.
            <br>
            This message contains information that is confidential and intended solely for the use of the stated addressee(s).
            It may also be legally privileged.
            If you are not the intended recipient any distribution, disclosure, copying or other use of this message, its contents and any attachments is strictly prohibited.
            If you have received this message in error, please notify the sender immediately and then delete the message and any attachments from your system.</i></td></tr></tbody></table>`
            document.getElementById('preview').innerHTML = html
        },
        download() {
            let html = `
            <table border="0" cellspacing="0" style="margin-bottom:0;">
            <tr><td><img src="http://www.medlive.com.br/wp-content/themes/medlive/img/mdl-bar.png" width="780" height="4" alt=""/>
            </td></tr></table><table border="0" cellspacing="0" style="margin-top:0;"><tbody><tr>
            <td width="250" valign="middle"><img  src="http://www.medlive.com.br/wp-content/themes/medlive/img/mdl-logo.png" width="210" height="61" alt="Medlive"/>
            </td><td width="320" valign="top"><p style="font-family:Arial;font-size:15px;color:#0099b0;">
            <strong>${this.nome}</strong>
            <br/>${this.setor} | ${this.cargo}</p><p style="font-family:Arial;font-size:15px;color:#5a6870;">
            <small>(51) 3718-7600 | <a href="mailto:${this.email}" style="color:#5a6870;text-decoration:none;">${this.email}</a>
            </small></p><p style="font-family:Arial;font-size:15px;color:#5a6870;">
            <small>Canal de Denúncias:
            <a href="mailto:etica@medlive.com.br" style="color:#5a6870;text-decoration:none;">
                etica@medlive.com.br
            </a>
            </small>
            </p><p style="font-family:Arial;font-size:15px;color:#5a6870;"><small>Medilar Imp. e Dist. de Prod.<br/>Médico-Hospitalares S/A</small>
            <br/><small><span style="font-family:Arial;color:#0099b0;"><a style="color:#0099b0;text-decoration:none;" href="http://www.medlive.com.br">
            <strong>medlive</strong>.com.br</a></span></p></small></td>
            <td style="width: 110px; text-align: center;">
                <img width="92" height="153" id="gptw2020" alt="Medlive" src="http://www.medlive.com.br/wp-content/themes/medlive/img/selo-gptw2020.jpg"/>
            </td>`
            if(this.comercial == true){
                html+=`<td width="130"><img src="http://www.medlive.com.br/wp-content/themes/medlive/img/mdl-atend.png" width="105" height="108" style="text-decoration:none;"><br><p style="font-family:Arial;font-size:15px;color:#0099b0;">(51) 3718-${this.ramal}</p></a></small></p></td></tr></tbody></table>`
            }else{
                html += '</tr></tbody></table>'
            }
            html += `<table><tbody><tr><td style="font-size:10px; text-align:justify" width="900"><i>Esta mensagem contém informações confidenciais e destinadas exclusivamente ao uso do(s) destinatário(s) indicado(s).
            Também pode ser legalmente privilegiada e protegida.
            Se você não for o destinatário pretendido, é estritamente proibida qualquer distribuição, divulgação, cópia ou outro uso desta mensagem, seu conteúdo e quaisquer anexos.
            Se você recebeu esta mensagem por engano, notifique o remetente imediatamente e exclua a mensagem e todos os anexos do seu sistema.
            <br>
            This message contains information that is confidential and intended solely for the use of the stated addressee(s).
            It may also be legally privileged.
            If you are not the intended recipient any distribution, disclosure, copying or other use of this message, its contents and any attachments is strictly prohibited.
            If you have received this message in error, please notify the sender immediately and then delete the message and any attachments from your system.</i></td></tr></tbody></table>`

            var element = document.createElement('a');
            element.setAttribute('href', 'data:text/plain;charset=utf-8,' + encodeURIComponent(html));
            element.setAttribute('download', 'assinatura_gptw.html');
            element.style.display = 'none';
            document.body.appendChild(element);
            element.click();
            document.body.removeChild(element);
        },
        copiar(){
            if(window.getSelection){
                let sel = window.getSelection();
                let range = document.createRange();
                range.selectNode(document.getElementById("preview"));
                sel.removeAllRanges();
                sel.addRange(range);
            } else {
                let range = document.body.createTextRange();
                range.moveToElementText(document.getElementById("preview"));
                range.select()
            }
            document.execCommand("copy")
        }
    }
}
</script>

