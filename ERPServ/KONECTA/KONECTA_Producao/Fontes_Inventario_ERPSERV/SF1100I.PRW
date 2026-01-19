#INCLUDE "PROTHEUS.CH"
// -------------------------------------------------------------------------------------
/*/{Protheus.doc} SF1140I
Gravação do campo XACT no Cabeçalho da Nota
@param: Nil
@author: MBarros
@since: 06/08/2021
@Uso: A GERADORA
/*/
// -------------------------------------------------------------------------------------
USER Function SF1100I

Local aAreaSF1  := SF1->(GetArea())
Local aAreaSD1  := SD1->(GetArea())
Local aAreaAtu  := GetArea()

// GRAVA CAMPO ACT
IF SF1->(FIELDPOS("F1_XACT")) > 0 .AND. Type("cNumAct") == "C"
    Reclock("SF1",.F.)
    SF1->F1_XACT := cNumAct
    SF1->(MsUnLock())

    SE2->(DbSetOrder(6))
    cChaveSE2 := SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_PREFIXO + SF1->F1_DOC
    SE2->(DbSeek( xFilial("SE2")+ cChaveSE2,.F.))
    While ! SE2->(Eof()) .AND. cChaveSE2 == SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO + SE2->E2_NUM .AND. SE2->E2_FILIAL == xFilial("SE2")
        RecLock("SE2",.F.)
        SE2->E2_XACT := cNumAct
        SE2->(MsUnLock())
        SE2->(DbSkip(+1))
    END

ENDIF

RestArea(aAreaSF1)
RestArea(aAreaSD1)
RestArea(aAreaAtu)
Return .T.
