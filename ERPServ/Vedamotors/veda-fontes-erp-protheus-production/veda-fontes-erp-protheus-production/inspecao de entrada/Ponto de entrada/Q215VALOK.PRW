/*/{Protheus.doc} User Function Q215VALOK
    (Utilizado para criar uma validação na confirmação da tela de resultados(Q215VALOK).)
    @type  Function
    @author Willian Wamser
    @since 10/03/2023
    @version 1.0.0
    @return CodeBlock contendo as validações que serão feitas na confirmação da tela de resultados.
    @see (https://tdn.totvs.com/pages/releaseview.action?pageId=6802955)
    /*/
User Function Q215VALOK()
    
    local lRet := .T.
    Local aProduto:={}

    aProduto:=U_ConsuSB1(M->QEK_PRODUT)

    If(aProduto[1][4]=='MP'.and. (M->QEK_LOTVED=='' .or. Empty(M->QEK_LOTVED)))
    
        Alert("O produto '"+AllTrim(M->QEK_PRODUT)+"' é uma matéria prima, por favor, preencha o campo 'Lt. Veda 1'.")
        lRet:=.F.
    
    EndIf

Return {|| lRet}
