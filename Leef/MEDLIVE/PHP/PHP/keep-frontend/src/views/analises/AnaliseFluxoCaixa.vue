<template>
    <iframe
        class="iframe"
        height="100%"
        width="100%"
        src="https://app.powerbi.com/view?r=eyJrIjoiNzZhNGMyMWQtNzRkNy00Mjk0LTk3ODktMjhjNWM0ZjUxNjMwIiwidCI6ImJlM2QyYmYyLWQ2MzktNGUwOS1hMTc4LWI1ZmJiZDFhOGRjZiJ9"
        frameborder="0"
        allowFullScreen="true">
    </iframe>
</template>

<script>
export default {
    name:'AnaliseFluxoDeCaixa',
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
