import axios from "axios";

// Full config:  https://github.com/axios/axios#request-config
// axios.defaults.baseURL = process.env.baseURL || process.env.apiUrl || '';
// axios.defaults.headers.common['Authorization'] = AUTH_TOKEN;
// axios.defaults.headers.post['Content-Type'] = 'application/x-www-form-urlencoded';

let config = {
    baseURL: process.env.VUE_APP_API_URL,
    //baseURL: 'http://keepapi.medlive.local/api',
    // timeout: 60 * 1000, // Timeout
    withCredentials: false, // Check cross-site Access-Control
};

const _axios = axios.create(config);
const _axiosExt = axios.create();

_axios.interceptors.request.use(
    function(config) {
        // Do something before request is sent
        if (config.url.search('login') == -1) {
            config.headers['Authorization'] = 'Bearer ' + $cookies.get('access_token') // eslint-disable-line no-use-before-define
        }
        return config;
    },
    function(error) {
        // Do something with request error
        return Promise.reject(error);
    }
);

// Add a response interceptor
_axios.interceptors.response.use(
    function(response) {
        // Do something with response data
        return response;
    },
    function(error) {
        if (error.response.status === 401) {            
            error = {
                error: 'Não autorizado'
            }
        }
        console.log(error)
        return Promise.reject(error);
    }
);

export {_axiosExt as httpExt };
export default _axios;
