#INCLUDE 'rwmake.ch'
#INCLUDE 'protheus.ch'

// Leef - Douglas - 09/08/2023 CH67037
// Usado para popular o campo SC2->C2_CLASPRD nas OPs filhas com o conteúdo do campo SC2->C2_CLASPRD da OP Pai

User Function MTA650I()

	Local lRet := .T.
	Local cClaOp
    Local cQuery := ""
	Local aAreaSC2 := SC2->(Getarea())

	If SC2->C2_SEQUEN = "001"
		Return lRet
	Endif

	cNum := SC2->C2_NUM
	cIte := SC2->C2_ITEM

	cQuery := "SELECT C2_NUM,C2_ITEM,C2_SEQUEN,C2_CLASPRD "
	cQuery += "FROM SC2010"
	cQuery += "WHERE C2_NUM = '"+cNum+"' "
	cQuery += "AND C2_ITEM = '"+cIte+"' "
	cQuery += "AND C2_SEQUEN = '001' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),"QSC2",.F.,.T. )
	QSC2->(dbgotop())
	cClaOp:=QSC2->C2_CLASPRD
    QSC2->(dbCloseArea())
    Restarea(aAreaSC2)

	If IsLocked("SC2")
		SC2->C2_CLASPRD := cClaOp
	Else
		Reclock("SC2",.F.)
		SC2->C2_CLASPRD := cClaOp
		MsUnlock()
	Endif
	Restarea(aAreaSC2)
Return lRet
