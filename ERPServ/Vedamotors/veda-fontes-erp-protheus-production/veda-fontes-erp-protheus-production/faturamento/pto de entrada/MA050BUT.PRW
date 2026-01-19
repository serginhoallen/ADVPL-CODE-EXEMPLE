/*/{Protheus.doc} User Function MA050BUT
    (Este ponto de entrada pertence à rotina de manutenção do cadastro de transportadoras, MATA050. Ele permite ao usuário adicionar botões à barra no topo da tela.)
    @type User Function
    @author Willian Wamser
    @since 11/07/2022
    @version 1.0.0
    @return aButtons, Array, Array dos contendo os botões
    @see (https://tdn.totvs.com/pages/releaseview.action?pageId=6784257)
    /*/
User Function MA050BUT()
    
    Local aBotao:={}

        If(SuperGetMV("VD475ATIVO",.F.,"/C/D/")=.T.)
            aBotao :={{"POSCLI",{|| MsgRun("Aguarde, consultando a Receita Federal..","Obtendo dados",{||U_VED475(3,M->A4_CGC)})},"Consulta Receita Federal *"}}
        EndIf

Return aBotao

