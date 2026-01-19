<template>
    <v-card :flat="flat" :width="width" :height="height">        
        <v-card-text class="py-0">
            <div class="container">
                <div class="">{{legenda}}</div>    
                <v-container fluid class="drop-zone" id="dropzone" @drop.prevent="dropHandler" @dragenter.prevent="dragEnterHandler" @dragover.prevent="dragOverHandler">
                    <v-row>
                        <v-col>
                            <v-file-input                                 
                                ref="fileInput"                                 
                                show-size 
                                :hide-input="files == '' || files == undefined" 
                                prepend-icon="mdi-file" 
                                v-model="files"
                                multiple
                                small-chips
                                @change="$emit('fileinput', files)"                               
                            >              
                                <template v-if="chips" v-slot:selection="{ index, text }">
                                    <v-chip                                    
                                        close                                                                        
                                        @click:close="remove(index)">
                                            {{text}}
                                    </v-chip>
                                </template>  
                            </v-file-input>
                        </v-col>
                    </v-row>                       
                </v-container>                           
            </div>           
        </v-card-text>
    </v-card>
</template>

<script>
export default {
    name: 'FileDragDrop',
    props: {  
        name: {
            type: String,
            default: 'fileinput'
        },
        flat: {
            default: false
        },
        width: {
            default: "100%"
        },
        height: {
            default: "100%"
        },
        chips:{
            default: false
        },
        value: { 
            default: function() {
                return []
            } 
        }
    },
    components: {
        
    },
    methods:{
        remove(e){
            this.files.splice(e,1)
        },
        dropHandler(event){
            event.preventDefault()            
            if (event.dataTransfer.items) {                
                for (var i = 0; i < event.dataTransfer.items.length; i++) {                                    
                    if (event.dataTransfer.items[i].kind === 'file') {
                        var file = event.dataTransfer.items[i].getAsFile();                    
                        this.files.push(file)                        
                    }
                }
                this.legenda="Arraste arquivos ou clique no botão para realizar o upload..."
            }else{
                for (var i = 0; i < event.dataTransfer.files.length; i++) {                                
                    this.files.push(event.dataTransfer.files[i])                    
                }
                this.legenda="Arraste arquivos ou clique no botão para realizar o upload..."            
            }
            this.$emit('fileinput', this.files)            
        },
        dragEnterHandler(event){
            event.preventDefault()
        },
        dragOverHandler(event){
            event.preventDefault()
            this.legenda="Solte o arquivo para realizar o upload."
        },
        reseta(){
            this.legenda="Arraste arquivos ou clique no botão para realizar o upload..."
        },
    },
    data(){
        return{
            legenda:"Arraste arquivos ou clique no botão para realizar o upload...",
            files:[]
        }
    },

    watch: {
        files: function(val, oldVal) {
            this.$emit('input', val)
        }
    }
}
</script>

<style scoped>
    .container{
        display:flex;
        flex-direction: column;
        align-items:center;
        justify-content: center;
    }
    .drop-zone{        
        display:flex;
        align-content:center;
        border-color:lightgrey;
        border-width:2px;
        border-style:solid;
        border-radius:10px;
        width:100%
    }
</style>