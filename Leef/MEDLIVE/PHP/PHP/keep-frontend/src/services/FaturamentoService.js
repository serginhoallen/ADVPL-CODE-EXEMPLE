import http from '@/plugins/axios';

class FaturamentoService {
    getNotas(page, perpage, filter, order) {
        return http.get('protheus/notassaida', {
            params: {
                colunas: 'F2_DOC,F2_EMISSAO,F2_CLIENTE,F2_LOJA,F2_CHVNFE,R_E_C_N_O_',
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,
                with: 'cliente:A1_COD,A1_LOJA,A1_NOME,A1_CGC'
            }
        })
    }

    imprimirDanfe(chave) {
        const form = new FormData;
        form.append('chave', chave);
        return http.post('nfe/imprimir', form, {
            headers: {'Content-Type': 'multipart/form-data' },
            responseType: 'arraybuffer'
        })
    }

    getNotasSemCarga(vendedor = null, nucleo = null) {
        return http.get('protheus/notassaida/semcarga', {
            params: {
                vendedor: vendedor,
                nucleo: nucleo
            }
        })
    }
}

export default new FaturamentoService;