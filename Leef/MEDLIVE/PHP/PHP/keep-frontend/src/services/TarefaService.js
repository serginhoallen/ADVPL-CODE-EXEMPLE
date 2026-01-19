import http from '@/plugins/axios';

class TarefaService {
    getTarefas(idusuario = null, abertas = false, encerradas = false, tipo = false, setor= false, semdadosorigem = false, motivo = false){
        let params = { with: '[ "usuario.setor:id,valor", "usuario:idusuario,nome,idsetor", "interacoes","motivo:id,valor"]', filtro: [] }
        if (idusuario) {
            params.filtro.push(['idusuario', '=', idusuario])
        }
        if (abertas) {
            params.abertas = true
        }
        if (encerradas) {
            params.encerradas = true
        }
        if (tipo) {
            params.filtro.push(['tipo', '=', tipo])
        }
        if (setor) {
            params.setor = setor
        }
        if (semdadosorigem) {
            params.semdadosorigem = semdadosorigem
        }
        if (motivo) {
            params.motivo = motivo
        }

        params.filtro = JSON.stringify(params.filtro)
        return http.get('tarefas', {
            params
        })
    }

    newTarefa(dados){
        return http.post('tarefas', dados)
    }

    newInteracaoTarefa(dados){
        return http.post('tarefas/interacoes', dados)
    }

    getInteracaoTarefa(idtarefa){
        return http.get('tarefas/interacoes', {
            params: {
                filtro: JSON.stringify(['idtarefa','=', idtarefa]),
                with: 'usuario'
            }
        })
    }

    concluirTarefa(id){
        return http.put('tarefas/' + id, {
            concluir: true
        })
    }

    getTarefasTI(page, perpage, filter, order, opened = false, onlysector = false, mine = false, semresponsavel = true, naoaprovadas = false, apenasdesenv = false) {
        return http.get('ti/tarefas', {
            params: {
                page: page,
                order: order,
                filtro: filter,
                perpage: perpage,
                with: '["categoria:id,valor","setor:id,valor","responsavel:idusuario,nome,foto","equipe:id,valor","origem:id,valor","status:id,valor","natureza:id,valor","prioridade:id,valor","status:id,valor","subcategoria:id,valor","origem:id,valor","tarefa.usuario","arquivos"]',
                abertas: opened,
                setor: onlysector,
                minhas: mine,
                semresponsavel: semresponsavel,
                naoaprovadas: naoaprovadas,
                apenasdesenv: apenasdesenv
            }
        }) 
    }

    newTarefaTI(dados){
        let form = new FormData()
        Object.keys(dados).forEach(key => {
            if (key == 'arquivos') {
                for (let index = 0; index < dados.arquivos.length; index++) {
                    let file = dados.arquivos[index];
                    form.append('arquivos[' + index + ']', file);
                }
            } else {
                form.append(key, dados[key])
            }
        })
        return http.post('ti/tarefas', form, {
            headers: {'Content-Type': 'multipart/form-data' }
        })
    }

    editTarefaTI(id, dados){
        dados.idresponsavel = dados.idresponsavel == 0 ? null : dados.idresponsavel
        dados.idequipe = dados.idequipe == 0 ? null : dados.idequipe
        dados.idcategoria = dados.idcategoria == 0 ? null : dados.idcategoria
        dados.idsubcategoria = dados.idsubcategoria == 0 ? null : dados.idsubcategoria
        dados.idorigem = dados.idorigem == 0 ? null : dados.idorigem
        dados.idstatus = dados.idstatus == 0 ? null : dados.idstatus
        dados.idnatureza = dados.idnatureza == 0 ? null : dados.idnatureza
        dados.idprioridade = dados.idprioridade == 0 ? null : dados.idprioridade
        dados.idusuario = dados.idusuario == 0 ? null : dados.idusuario
        dados.idsetor = dados.idsetor == 0 ? null : dados.idsetor
        return http.put('ti/tarefas/' + id, dados)
    }

    updSequencia(tarefas) {
        return http.post('ti/tarefas/updsequencia', tarefas)
    }

    finalizar(dados) {
        return http.post('ti/tarefas/finalizar', dados)
    }

    cancelar(dados) {
        return http.post('ti/tarefas/cancelar', dados)
    }

    anexarArquivos(dados) {
        let form = new FormData()
        Object.keys(dados).forEach(key => {
            if (key == 'arquivos') {
                for (let index = 0; index < dados.arquivos.length; index++) {
                    let file = dados.arquivos[index];
                    form.append('arquivos[' + index + ']', file);
                }
            } else {
                form.append(key, dados[key])
            }
        })
        return http.post('ti/tarefas/anexar', form, {
            headers: {'Content-Type': 'multipart/form-data' }
        })
    }

    delAnexo(id) {
        return http.delete('ti/tarefas/arquivo/' + id);
    }

    pararTarefa(idtarefa, interacao, esforco = null) {
        return http.post('ti/tarefas/parar', {
            idtarefa: idtarefa,
            interacao: interacao,
            esforco: esforco
        })
    }

    iniciarTarefa(idtarefa) {
        return http.post('ti/tarefas/executar', {
            idtarefa: idtarefa
        })
    }

    aprovarTarefa(dados) {
        return http.post('ti/tarefas/aprovar', dados)
    }

    recusarTarefa(dados) {
        return http.post('ti/tarefas/recusar', dados)
    }
    
}

export default new TarefaService;