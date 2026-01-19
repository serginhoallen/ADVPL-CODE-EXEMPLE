<template>
    <v-container fluid class="col align-content-start justify-start fill-height">
        <v-row>
            <v-col>
                <chamados-pendentes-aprovacao />
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <card-liberacao-fichas />
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <card-tarefas />
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <clientes-inativando-table />
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <card-minhas-fichas :hide-no-data="true" />
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <card-aprovacoes-despesas />
            </v-col>
        </v-row>
        <v-row>
            <v-col>
                <card-despesas-a-d-m />
            </v-col>
        </v-row>
    </v-container>
</template>

<script>
import ClientesInativandoTable from '@/components/Cards/ClientesInativandoTable';
import CardMinhasFichas from '@/components/Cards/CardMinhasFichas';
import CardLiberacaoFichas from '../components/Cards/CardLiberacaoFichas.vue';
import ChamadosPendentesAprovacao from '../components/Cards/ChamadosPendentesAprovacao.vue';
import CardTarefas from '../components/Cards/CardTarefas.vue';
import CardAprovacoesDespesas from '../components/Cards/CardAprovacoesDespesas.vue';
import CardDespesasADM from '../components/Cards/CardDespesasADM.vue';

export default {
    name: "HomePage",
    components: {
        ClientesInativandoTable,
        CardMinhasFichas,
        CardLiberacaoFichas,
        ChamadosPendentesAprovacao,
        CardTarefas,
        CardAprovacoesDespesas,
        CardDespesasADM
    },

    data() {
        return {
        }
    },
    mounted() {
        this.$store.commit(
            "changeProfilePic",
            JSON.parse(localStorage.usuario).foto
        );
        setTimeout(() => (this.searchItem = this.ramais));
    },
    
};
</script>
