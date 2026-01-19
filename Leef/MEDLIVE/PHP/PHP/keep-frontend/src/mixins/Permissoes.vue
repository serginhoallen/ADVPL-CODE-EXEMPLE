<script>
  export default {
    methods: {
      $can(permissionName) {
        return this.$store.state.permissoes.indexOf(permissionName) !== -1;
      },
    },
  };
</script>