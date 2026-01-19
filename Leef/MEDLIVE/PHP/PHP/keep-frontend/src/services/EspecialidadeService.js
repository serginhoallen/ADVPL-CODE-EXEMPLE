import http from '@/plugins/axios';

class EspecialidadeService {
    getEspecialidadesDatasus() {
        return http.get('datasus/especialidades')
    }

    getEspecialidadesMedlive() {
        return http.get('comercial/especialidades')
    }

    postEspecialidadesMedlive(dados) {
        return http.post('comercial/especialidades', dados)
    }

    showEspecialidade(idespecialidade) {
        return http.get(`comercial/especialidades/${idespecialidade}`)
    }

    listaProdutos(idespecialidade) {
        return http.get('protheus/produtos', {
            params: {
                colunas: 'B1_FILIAL,B1_COD,B1_DESC,R_E_C_N_O_',
                filtro: '["B1_FILIAL","=","0101"]',
                custom: 'especialidade:' + idespecialidade
            }
        })
    }

    vincDatasus(idmedlive, iddatasus, op) {
        return http.post('comercial/especialidades/vinculardatasus', {
            idmedlive: idmedlive,
            iddatasus: iddatasus,
            opcao: op
        })
    }

    vincProduto(idespecialidade, idproduto, op) {
        return http.post('comercial/especialidades/vincularproduto', {
            idespecialidade: idespecialidade,
            recno_sb1: idproduto,
            opcao: op
        })
    }
}

export default new EspecialidadeService;