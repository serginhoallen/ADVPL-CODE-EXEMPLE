<template>
    <iframe
        class="iframe"
        width="100%"
        :src="link"
        frameborder="0"
        allowFullScreen="true">
    </iframe>
</template>

<script>
export default {
    name: 'AnaliseContasReceber',
    
    data() {
        return {
            link: 'https://app.powerbi.com/view?r=eyJrIjoiOTNhMGM3Y2MtZGVjNi00ZWYwLWE2ZDItMTZlOTdlYzYzMzg0IiwidCI6ImJlM2QyYmYyLWQ2MzktNGUwOS1hMTc4LWI1ZmJiZDFhOGRjZiJ9'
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
