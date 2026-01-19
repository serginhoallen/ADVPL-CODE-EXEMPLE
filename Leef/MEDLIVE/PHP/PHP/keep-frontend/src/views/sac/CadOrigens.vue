<template>
    <v-container fluid>
        <tabela-generica tabela="T1" />
    </v-container>
</template>

<script>
import TabelaGenerica from '@/components/TabelaGenerica'

export default {
    name: "CadOrigens",
    components: {
        TabelaGenerica
    }
}
</script>