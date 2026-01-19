/*/{Protheus.doc} User Function CRM980MDef
    (A finalidade do ponto de entrada CRM980MDef é permitir inclusão de novas funcionalidades em Ações Relacionadas no browse de clientes.)
    @type  Function
    @author Willian Wamser
    @since 22/06/2023
    @version 1.0.0
    @param param_name, param_type, param_descr
    @return aRotina, Array, Novas funcionalidades para utilização no browse de clientes.
        Este ponto retorna um array sendo que cada elemento é um campo memo a ser tratado pelo cadastro.
        Cada elemento é composto por outro array com 2 elementos: 1 - Nome da Funcionalidade. / 2 - Função / 3 - Operação
    @see (https://tdn.totvs.com/pages/releaseview.action?pageId=285649735)
    /*/
User Function CRM980MDef()
Local aRotina := {}
//----------------------------------------------------------------------------------------------------------
// [n][1] - Nome da Funcionalidade
// [n][2] - Função de Usuário
// [n][3] - Operação (1-Pesquisa; 2-Visualização; 3-Inclusão; 4-Alteração; 5-Exclusão)
// [n][4] - Acesso relacionado a rotina, se esta posição não for informada nenhum acesso será validado
//----------------------------------------------------------------------------------------------------------

aAdd(aRotina,{"Cons. Dev/Ben.","U_VED405(SA1->A1_COD,SA1->A1_LOJA)",2,0})
aAdd(aRotina,{"Log ped. Atrasados","U_VED466(SA1->A1_COD)",2,0})

Return( aRotina )
