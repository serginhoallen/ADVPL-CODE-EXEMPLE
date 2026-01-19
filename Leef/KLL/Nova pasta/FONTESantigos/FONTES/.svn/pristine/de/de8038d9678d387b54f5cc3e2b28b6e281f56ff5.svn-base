#include "Protheus.ch"

/*/{Protheus.doc} MT116SD1
//Ponto de entrada na Nota de Conhecimento de Frete responsavel pela inclusao de notas de conhecimento de frete.
@author Celso Rene
@since 17/03/2020
@version 1.0
@type function
/*/ 
User Function MT116SD1()

    Local xAlias := PARAMIXB[1]

    Local lRet   := .T. //valid user
    Local _cDesc := Space(30)

    if (_lSelItF == .T.) // selecao de itens no PE_MT115MRK
        _cDesc := Left(Posicione("SB1",1,xFilial("SB1") + (xAlias)->D1_COD , "B1_DESC"),30)
        if MsgYesNo("Deseja incluir o item " + (xAlias)->D1_ITEM + " Produto: "+ (xAlias)->D1_COD + chr(10) + chr(13);
        + " Desc.: " +  Alltrim(_cDesc)  + " ?","# Adicionar o registro no Doc. frete")
            lRet := .T.
        else
            lRet := .F.
        endif
    endif


Return(lRet)
