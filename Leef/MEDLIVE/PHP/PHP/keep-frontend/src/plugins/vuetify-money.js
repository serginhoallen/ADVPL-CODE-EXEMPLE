import Vue from "vue";
import VuetifyMoney from "vuetify-money";

Vue.use(VuetifyMoney, {
    locale: "pt-BR",
    prefix: "R$",
    suffix: "",
    length: 14,
    precision: 2
});

export default VuetifyMoney;