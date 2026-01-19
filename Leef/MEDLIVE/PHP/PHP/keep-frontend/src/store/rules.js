export default {
    state: () => ({
        requiredString: (v) => !!v || 'Campo não pode ser vazio!',
        requiredNumber: (v) => {
            return parseFloat(v.replace(',','.')) != 0 || 'Campo não pode ser zero!'
        }
    })
}