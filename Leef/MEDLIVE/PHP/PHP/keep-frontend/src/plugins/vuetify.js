import Vue from 'vue';
import Vuetify from 'vuetify/lib';

Vue.use(Vuetify);

export default new Vuetify({    
    theme:{
        themes:{
            light:{
                primary:"#224c62",
                secondary:"#59828f",
                accent:"#00aabc",
                anchor:"#068b99",
                error:"#ff0033",
                info:"#6b6a6e",
                success:"#22bb33",
                warning:"#edb10c"
            },
            dark:{
                primary:"#0c1f29",
                secondary:"#2e4147",
                accent:"white",
                anchor:"white",
                error:"#ff0000",
                info:"#6b6a6e",
                success:"#3da336",
                warning:"#edb10c"
            }
        },
        dark: false
    }    
})  