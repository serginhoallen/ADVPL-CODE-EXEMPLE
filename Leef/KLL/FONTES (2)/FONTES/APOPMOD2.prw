#Include "TOTVS.ch"
#Include "TBICONN.ch"
#include 'rwmake.ch'

User Function MT680VAL()

	Local  lRet     := .T.
	Local  cExec    := ""
	Local  cQuery   := ""
	Local  nH6QTDP  := M->H6_QTDPERD
	Local  nH6QTP   := M->H6_QTDPROD
	Local  cH6OP    := Alltrim(M->H6_OP)
	Local  cH6Recu  := Alltrim(M->H6_RECURSO )
	Local  cH6Prod  := Alltrim(M->H6_PRODUTO)
	Local  cH6PT    := Alltrim(M->H6_PT)
	Local  cH6Oper  := Alltrim(M->H6_OPERAC)
	Local  cLocal   := Alltrim(M->H6_LOCAL)
	Local  cAlias   := GetNextAlias()

	//cQuery +=  " SELECT  G2_AUTO "
	//cQuery += " FROM "+RETSQLNAME("SG2")+""
	//cQuery += " WHERE G2_PRODUTO = '"+cH6Prod+"'"
	//cQuery += " AND G2_OPERAC = '"+cH6Oper+"'"
	//DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.) //entra na query
//
	//cExec := alltrim((cAlias)->G2_AUTO)
//
	//If AllTrim(cExec) == "S" .AND. cH6PT == "T"
	if FWAlertYesNo("Deseja que seja apontado manualmente as operações?")
		SEARCHOP(nH6QTDP, cH6OP, cH6Recu, cH6Prod,cH6Oper,cLocal,nH6QTP)
	endif
	//EndIf

Return lRet

Static Function SEARCHOP(nH6QTDP, cH6OP, cH6Recu, cH6Prod,cH6Oper,cLocal,nH6QTP)

	Local cAliasnew := GetNextAlias()
	Local cG2Prod   := cH6Prod
	Local cG2Oper   := cH6Oper
	Local cQuery    := ""
	Local aPT       := {}
	Local aOperac   := {}
	Local lRet      := .F.
	Local lSeek     := .F.

	cQuery += "SELECT G2_PRODUTO, H6_OP,H6_PRODUTO, H6_OPERAC, G2_OPERAC, G2_RECURSO,G2_DESCRI, H6_QTDPROD,H6_PT,H6_LOCAL "
	cQuery += " FROM " +RetSQLName("SG2")+""
	cQuery += " INNER JOIN SH6020 ON (H6_PRODUTO = G2_PRODUTO) "
	cQuery += " WHERE G2_PRODUTO = '"+cG2Prod+"' "
	cQuery += " AND H6_OP = '"+cH6OP+"' "
	cQuery += " AND H6_OPERAC = '"+cG2Oper+"' "
	cQuery += " AND H6_OPERAC = G2_OPERAC "
	cQuery += " AND H6_QTDPROD = '0' "
	cQuery += " ORDER BY  G2_PRODUTO, H6_OP,H6_PRODUTO, H6_OPERAC, G2_OPERAC, G2_RECURSO,G2_DESCRI"
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
	DBSELECTAREA((cAliasnew))
	DBGOTOP()

	If Empty((cAliasnew)->H6_OP)
		cAliasnew := GetNextAlias()
		cQuery:=" SELECT G2_PRODUTO, G2_OPERAC   "
		cQuery+=" FROM "+RetSQLName('SG2')+""
		cQuery+=" WHERE G2_PRODUTO = '"+cG2Prod+"'"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
		DBSELECTAREA((cAliasnew))
		DBGOTOP()
		aadd(aOperac,(cAliasnew)->G2_OPERAC)
		aadd(aPT    ,"T")
		lSeek := .T.
		U_RMATA681(nH6QTDP, cH6OP, cH6Recu, cH6Prod, cH6Oper,aOperac,aPT,cLocal,nH6QTP)
	EndIf

	IF lSeek

		cAliasnew := GetNextAlias()

		cQuery := "SELECT G2_PRODUTO, H6_OP,H6_PRODUTO, H6_OPERAC, G2_OPERAC, G2_RECURSO,G2_DESCRI, H6_QTDPROD,H6_PT,H6_LOCAL "
		cQuery += " FROM " +RetSQLName("SG2")+""
		cQuery += " INNER JOIN SH6020 ON (H6_PRODUTO = G2_PRODUTO) "
		cQuery += " WHERE G2_PRODUTO = '"+cG2Prod+"' "
		cQuery += " AND H6_OP = '"+cH6OP+"' "
		cQuery += " AND H6_OPERAC = '"+cG2Oper+"' "
		cQuery += " AND H6_OPERAC = G2_OPERAC "
		cQuery += " AND H6_QTDPROD = '0' "
		cQuery += " ORDER BY  G2_PRODUTO, H6_OP,H6_PRODUTO, H6_OPERAC, G2_OPERAC, G2_RECURSO,G2_DESCRI"
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

	EndIf

	If !Empty((cAliasnew)->H6_OP)
		Do While !EOF()
			aadd(aOperac,(cAliasnew)->G2_OPERAC)
			aadd(aPT    ,(cAliasnew)->H6_PT)
			lRet := .T.
			dbskip()
		End
	EndIf

	If lRet
		U_RMATA681(nH6QTDP, cH6OP, cH6Recu, cH6Prod, cH6Oper,aOperac,aPT,cLocal,nH6QTP)
	Endif

Return lRet

User Function RMATA681(nH6QTDP, cH6OP, cH6Recu, cH6Prod, cH6Oper,aOperac,aPT,cLocal,nH6QTP)

	Local aVetor := {}
	Local dData
	Local nS     := 1
	Local nOpc   := 3
	Private lMsErroAuto :=.F.
	Private lMsHelpAuto :=.T.

	dData:=dDataBase

	For nS := 1 To len(aOperac)
		aVetor := {;
			{"H6_OP"      ,  cH6OP                  ,NIL},;
			{"H6_PRODUTO" ,  alltrim(cH6Prod)       ,NIL},;
			{"H6_OPERAC"  ,  aOperac[nS]            ,NIL},;
			{"H6_DTAPONT" ,  dData                  ,NIL},;
			{"H6_DATAINI" ,  dData                  ,NIL},;
			{"H6_HORAINI" ,  Time()                 ,NIL},;
			{"H6_DATAFIN" ,  dData                  ,NIL},;
			{"H6_HORAFIN" ,  Time()                 ,NIL},;
			{"H6_PT"      ,  aPT[nS]                ,NIL},;
			{"H6_LOCAL"   , cLocal                  ,NIL},;
			{"H6_QTDPROD" , nH6QTP                  ,NIL}}

		MSExecAuto({|x| mata681(x)},aVetor, nOpc)
	Next
	If lMsErroAuto
		If (!IsBlind())
			MostraErro()
			Return .F.
		Else // EM ESTADO DE JOB
			cError := MostraErro("/dirdoc", "error.log") // ARMAZENA A MENSAGEM DE ERRO
			Return .F.
		ENDIF
	Else
		ConOut(Repl("-", 80))
		ConOut(PadC("Teste MATA681 finalizado com sucesso!", 80))
		ConOut(PadC("Fim: " + Time(), 80))
		ConOut(Repl("-", 80))
	EndIf
Return








