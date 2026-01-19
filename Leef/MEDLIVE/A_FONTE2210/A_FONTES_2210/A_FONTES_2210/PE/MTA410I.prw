#INCLUDE "PROTHEUS.CH"

User Function MTA410I()
    Local aArea := SC6->(GetArea())
    Local cParam := GetMv("MV_MTA410I", .T., "N")

    If SC5->C5_CLIENTE == '029078' .And. cParam == 'S'
        DBSelectArea("SB2")
        DBSetOrder(1)
   //     DBSeek(xFilial("SB2") + SC6->C6_PRODUTO + '01') Alterado chamado 1632

        DBSeek(xFilial("SB2") + SC6->C6_PRODUTO + SC6->C6_LOCAL)

        If Found()
            RecLock("SC6",.F.)
            SC6->C6_PRCVEN := SB2->B2_CM1
            SC6->C6_VALOR := SB2->B2_CM1 * SC6->C6_QTDVEN
            MsUnLock()
        EndIf
    EndIf

    RestArea(aArea)
Return
