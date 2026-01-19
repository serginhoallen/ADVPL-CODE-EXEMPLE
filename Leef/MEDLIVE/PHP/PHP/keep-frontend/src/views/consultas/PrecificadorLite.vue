<template>
    <iframe
        class="iframe"
        height="100%"
        width="100%"
        src="http://consultas.medlive.local/precificador_lite/"
        frameborder="0"
        allowFullScreen="true">
    </iframe>
</template>

<script>
export default {
    name:'PrecificadorLite',
    data() {
        return {
        }
    },

    methods: {},
}
</script>

<style scoped>
.iframe {
    width: 100%;
    height: 92vh;
}
</style>
