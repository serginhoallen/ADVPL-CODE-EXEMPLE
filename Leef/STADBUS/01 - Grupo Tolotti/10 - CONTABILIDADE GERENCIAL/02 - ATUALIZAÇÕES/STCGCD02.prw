#Include "Protheus.ch"
/*/{Protheus.doc} STCGCD02
Incremento do Histórico no Lançamento Padrão
@type function
@version 
@author dario.junior
@since 24/09/2020
@param cOpc, character, Opção da Função (1 - Identificação da Filial, 2 - Dados do registro processado)
@param xParam1, param_type, Tabela em uso (1 - SD3, 2 - SD3)
@param xParam2, param_type, Disponível para outros casos futuros
@return dependende do caso, (1 - Retorna descrição personalizada da filial, 2 - Retorna dados do registro posicionado que está sendo contabilizado)
/*/
User Function STCGCD02(cOpc,xParam1,xParam2)
    Local xRet
    Do Case
    Case    cOpc    =   "1"   //Incrementa Histórico da Contabilização com a descrição da Filial
        xRet    :=  ""
        If  'Matriz' $ FwFilialName(,XFILIAL(xParam1),1)
            xRet    +=  Substr("Filial: Matriz" + Space(40),1,40)
        Else
            xRet    +=  Substr(StrTran(FwFilialName(,XFILIAL(xParam1),1),"Filial: ",'') + Space(40),1,40)
        EndIf
    Case    cOpc    =   "2"   //Incrementa Histórico da Contabilização com os dados do registro processado
        xRet    :=  ""
        If xParam1  =   "SD3"
            If Empty(SB1->B1_CTADESP)   .Or.    Empty(SD3->D3_CC)
                xRet    +=  Substr(""   + "Produto: "   + AllTrim(SD3->D3_COD)           + Space(40),1,40)
                xRet    +=  Substr(""   + "Descricao: "    + AllTrim(Substr(SB1->B1_DESC,1,39)) + Space(40),1,40)
                xRet    +=  Substr(""  + "Dt.Emissao: " + DtoC(SD3->D3_EMISSAO)            + Space(40),1,40)
                If  !Empty(SD3->D3_ORDEM)
                    xRet    +=  Substr(""   + "O.S: "        + SD3->D3_ORDEM                    + Space(40),1,40)
                EndIf
                xRet    +=  Substr(""   + "Usuario: "    + AllTrim(SD3->D3_USUARIO) + ""   + Space(40),1,40)
            Endif
        Endif
    EndCase
Return(xRet)
