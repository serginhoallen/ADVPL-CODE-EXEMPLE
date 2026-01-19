#include "protheus.ch"

Static __cNBords := ""

User Function F240Fil()
	Local cPEF240Fil := ""
	Local cMVZZUsFil := GetMV("MV_ZZUSFIL",, "")

	If  !Empty(cMVZZUsFil) .And. !(cFilAnt $ cMVZZUsFil)
		If GetMV( "MV_F240QRY" ,.T.,.F.)
			cPEF240Fil := "E2_ZZTPGTO <> '" + Space(Len(SE2->E2_ZZTPGTO)) + "' AND E2_ZZUSFIL = '" + PadR(Upper(cUserName), 15) + "'"
		Else
			cPEF240Fil := "E2_ZZTPGTO <> '" + Space(Len(SE2->E2_ZZTPGTO)) + "' .AND. E2_ZZUSFIL = '" + PadR(Upper(cUserName), 15) + "'"
		EndIf
	EndIf
Return(cPEF240Fil)

User Function F240Ind()
	aIndTemp := {CriaTrab(,.F.)}
	
	SE2->(DbOrderNickname("SE2ZZTPGTO"))
	
	//IndRegua(cAliasSE2, aIndTemp[1], SE2->(IndexKey()),,, "Indexando arquivo....")
	
	//MsgInfo("O Ponto de entrada F240IND foi executado e esta posicionado no indice qeu foi criado")
//Return(aIndTemp)
return(SE2->(IndexOrd()))

User Function F240TBOR(cOldPort, cPort)
	Local cE2ZZTPgto := (cAliasSe2)->E2_ZZTPGTO
	Local nSkipRecNo := 1   
	Local nForSkip   := 0
	//Local 
	
	If AllTrim(cModPgto) == '99'  && Personalizado
		RecLock("SEA",.F.)
			SEA->EA_MODELO := IIf(!Empty((cAliasSe2)->E2_ZZTPGTO), (cAliasSe2)->E2_ZZTPGTO, SEA->EA_MODELO)
		SEA->(MsUnlock())
	EndIf
	
	(cAliasSe2)->(DBSkip())
	
	While (cAliasSe2)->(!Eof()) /*.And. (cAliasSe2)->E2_FILIAL == xFilial("SE2")*/ .And. (cAliasSE2)->E2_OK <> cMarca
		(cAliasSe2)->(DBSkip())
		nSkipRecNo++
	End
	
	__cNBords += IIf(!(cNumBor $ __cNBords), cNumBor + Chr(13) + Chr(10), "")
	
	If (cAliasSe2)->(!Eof()) /*.And. (cAliasSe2)->E2_FILIAL == xFilial("SE2")*/ .And. (cAliasSe2)->E2_ZZTPGTO <> cE2ZZTPgto
		cNumBor := Soma1(cNumBor, Len(cNumBor))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica numero do ultimo Bordero Gerado                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !MayIUseCode("E2_NUMBOR" /*+ xFilial("SE2")*/ + cNumBor, cUserName)  //verifica se esta na memoria, sendo usado
			cNumBor := Soma1(cNumBor, Len(cNumBor))
		EndDo
	EndIf
	    
	For nForSkip := 1 To nSkipRecNo
		(cAliasSe2)->(DBSkip(-1))
	Next
Return(Nil)

User Function F240Bord()
	//U_MsgInf("Borderôs de pagamento:" + Chr(13) + Chr(10) + __cNBords, "Atenção", "Final de processamento")
	MsgInfo("Borderôs de pagamento:" + Chr(13) + Chr(10) + __cNBords, "Atenção", "Final de processamento")
	
	__cNBords := ""
		
Return(Nil)