#include 'protheus.ch'
#Include "Totvs.ch"

/*/{Protheus.doc} MATA632
//Rotina para geracao e impressao de etiquetas de expedicao

@author Rafael Scheibler
@since 06/05/2021
@version 12.1.25
@type function
/*/
User Function KLLVSG2()

Local lRet   := .t.
Local cTipos := GETMV("ES_TIPOSG2")

Local aAreaSB1 := SB1->(GetArea())

IF INCLUI .and. "MATA632" $ FUNNAME() //VALIDA O PRODUTO SELECIONADO - MP NAO PODE SER INCLUIDO
    
    DBSelectArea("SB1")
    DbSetOrder(1)
    DBSeek(xFilial("SB1")+M->G2_PRODUTO)
    IF SB1->B1_TIPO $ cTipos
        lRet := .t.
    else
        lRet := .f.
        MsgAlert("Produto do tipo "+SB1->B1_TIPO+" não é permitido! Consulte a Controladoria","A T E N Ç Ã O")
    ENDIF

ENDIF

RestArea(aAreaSB1)

Return lRet
