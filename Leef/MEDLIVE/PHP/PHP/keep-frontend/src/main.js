import 'devextreme/dist/css/dx.common.css';
import 'devextreme/dist/css/dx.material.blue.light.compact.css';
import "./plugins/vuetify-money.js";
import Vue from 'vue'
import VueCookies from 'vue-cookies'
import DatetimePicker from 'vuetify-datetime-picker'
import VueTheMask from 'vue-the-mask'
import App from './App.vue'
import router from './router'
import store from './store'
import money from 'v-money'
import env from '@/env/enviroment'
import vuetify from './plugins/vuetify'
import moment from 'moment';

Vue.use(VueCookies)
Vue.use(DatetimePicker)
Vue.$cookies.config('7d')

Vue.use(money, {
    precision: 2,
    decimal: ",",
    thousands: ".",
    prefix: "R$ ",
    masked: false
})

Vue.prototype.$moment = moment

Vue.use(VueTheMask, {
    masked: true
})

Vue.config.productionTip = env.production

new Vue({
    router,
    store,
    vuetify,
    render: h => h(App)
}).$mount('#app')
