<template>
    <base-card class="base-card" :height="height">
        <template v-slot:header>
            <slot name="header">                                
            </slot>
            <div class="search_bar">
                <v-text-field                
                    v-model="search"
                    prepend-icon="mdi-magnify"
                    :label="labelSearch"
                    height="25px"                    
                    single-line                    
                    hide-details
                ></v-text-field>
            </div>            
        </template>
        <template>    
            <v-data-table 
                :dense="dense"
                :headers="headers"
                :items="dados"
                :search="search"    
                :items-per-page="itemsPerPage"    
            >
                <template v-for="(h, index) in headers" v-slot:[`item.${h.value}`]="{ item }">
                    <div v-if="h.type === 'money'" :key="index">
                        <money readonly :value="item[h.value]"></money>
                    </div>
                    <div v-if="!h.type" :key="index">
                        {{item[h.value]}}
                    </div>
                </template>
                <template v-slot:item.action="{ item }">
                    <div style="display:flex">
                        <v-icon v-if="functionEdit" medium @click="functionEdit(item)" color="blue">
                            mdi-pencil
                        </v-icon>
                        <v-icon v-if="functionDelete" medium @click="functionDelete(item)" color="red">
                            mdi-delete
                        </v-icon>     
                    </div>                                   
                </template>
                <template v-slot:item.A1_TEL>
                    <v-btn icon color="pink">
                        <v-icon color="green">mdi-phone</v-icon>
                    </v-btn>
                </template>
            </v-data-table>
        </template>
    </base-card>    
</template>

<script>
import BaseCard from './BaseCard'
export default {
    inheritAttrs: false,
    name: 'TableCard',
    components:{
        BaseCard
    },    
    props:{
        headers: {
            type: Array
        },
        height: {
            type: String
        },
        dados: {
            type: Array
        },
        itemsPerPage: {
            type: String
        },
        dense: {
            type: String
        },
        altura: {
            type: Number
        },
        largura: {
            type: Number
        },
        labelSearch: {
            type: String
        },
        functionDelete: {
            type: Function
        },
        functionEdit: {
            type: Function
        },
        loading: {
            type: Boolean,
            default: true
        }
    },
    data(){
        return{
            search: ""
        }
    }
}
</script>

<style scoped>

</style>