<template>
    <v-app>
        <nav-bar v-if="!['Login'].includes($route.name)" class="white--text"></nav-bar>
        <side-bar v-if="!['Login'].includes($route.name)" class="white--text"></side-bar>
        <v-main style="background-color: white; color:white" class="align-start">
            <v-container fluid class="fill-height align-content-start justify-start"
                         v-if="!['Login'].includes($route.name)">
                <router-view></router-view>
            </v-container>
            <router-view v-else></router-view>
            <dlg-cliente-inativo v-model="$store.getters.bloqueioClienteInativo" />
        </v-main>
    </v-app>
</template>

<script>
import ptMessages from "devextreme/localization/messages/pt.json";
import config from 'devextreme/core/config';
import {locale, loadMessages} from "devextreme/localization";
import moment from 'moment';

import NavBar from './components/NavBar'
import SideBar from './components/SideBar'
import DlgClienteInativo from './components/DlgClienteInativo'

export default {
    name: 'App',
    components: {
        NavBar,
        SideBar,
        DlgClienteInativo
    },
    created() {
        loadMessages(ptMessages);
        locale('pt');
        config({defaultCurrency: 'BRL'});

        this.$store.dispatch('verificaInativos')
        this.$store.dispatch('loadParametros')
    },
}


</script>

<style>
body::-webkit-scrollbar {
    width: 0.5em;
    height: 0.6em
}

body::-webkit-scrollbar-track {
    background-color: rgb(101, 147, 161);
    box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
    -webkit-box-shadow: inset 0 0 6px rgba(0, 0, 0, 0.3);
}

body::-webkit-scrollbar-thumb {
    background-color: rgb(9, 75, 94);
    outline: 1px solid rgb(9, 75, 94);
}

*, input, select, textarea, option, button {
    outline: none !important;
}

</style>
