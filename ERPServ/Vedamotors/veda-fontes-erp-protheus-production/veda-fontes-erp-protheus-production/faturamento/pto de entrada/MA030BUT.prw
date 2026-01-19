
/*/{Protheus.doc} User Function MA030BUT
    (Este ponto de entrada pertence à rotina de cadastro de clientes  para a opção “Referências”, MATA030. Ele permite ao usuário adicionar botões à barra no topo da tela.)
    @type User Function
    @author Willian Wamser
    @since 11/07/2022
    @version 1.0.0
    @return aButtons, Array, Array dos contendo os botões
    @see (https://tdn.totvs.com/pages/releaseview.action?pageId=6784246)
    /*/
User Function MA030BUT()
    
    Local aBotao:={}

    If(INCLUI .or. ALTERA)  //2 - Visualização / 3 - inclusão / 4 - Alteração / 5 - Exclusão

        If(SuperGetMV("VD475ATIVO",.F.,"/C/D/")=.T.)
            aBotao :={{"POSCLI",{|| MsgRun("Aguarde, consultando a Receita Federal..","Obtendo dados",{||U_VED475(1,M->A1_CGC)})},"Consulta Receita Federal *"}}
        EndIf

    EndIf

Return aBotao

