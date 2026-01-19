import FormTeste from '@/views/formularios/FormTeste'


const routesFormularios = [
    {
        path: '/formularios/formteste',
        name: 'Formulário Teste',
        component: FormTeste,
        props: {can: ''}
    }
]

const menuFormularios = {
    icone: 'mdi-cube',
    titulo: 'Formulários',
    can: true,
    submenus: [
        {
            icone: 'mdi-form-select',
            titulo: 'Formulário TESTE',
            destino: '/formularios/formteste',
            can: true
        }
    ]
}


export { routesFormularios, menuFormularios }