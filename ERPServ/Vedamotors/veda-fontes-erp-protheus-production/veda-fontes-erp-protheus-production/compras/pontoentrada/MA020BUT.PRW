/*/{Protheus.doc} User Function MA020BUT
    (Ponto de Entrada para inclusão de botões do usuário na barra de ferramentas do cadastro de Fornecedores.)
    @type  User Function
    @author Willian Wamser
    @since 11/07/2022
    @version 1.0.0
    @return aButtons, Array, Array dos contendo os botões
    @see (https://tdn.totvs.com/pages/releaseview.action?pageId=6087595)
    /*/
User Function MA020BUT()
    
    Local aButtons := {} 
    If(INCLUI .or. ALTERA) 
        // botões a adicionar
        If(SuperGetMV("VD475ATIVO",.F.,"/C/D/")=.T.)
                AAdd(aButtons,{ 'CONSULTA',{|| MsgRun("Aguarde, consultando a Receita Federal..","Obtendo dados",{||U_VED475(2,M->A2_CGC)})} , 'Consulta Receita Federal *','CONSULTA' } )
        EndIf
    EndIf

Return (aButtons)
