#Include "Topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MNTA0804  ºAutor  ³Ezequiel Pianegonda º Data ³  05/01/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³OK na validacao dos campos quando o bem e alterado          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MNTA0804()
Local lRet:= .T.
Local aArea:= GetArea()
Local cAli:= GetNextAlias()
If Altera
	If ST9->T9_PROPRI = 'D'
		If ST9->T9_CODBEM != M->T9_CODBEM .OR. ;
			ST9->T9_DMODCON != M->T9_DMODCON .OR. ;
			ST9->T9_SITBEM != M->T9_SITBEM .OR. ;
			ST9->T9_TIPO != M->T9_TIPO .OR. ;
			ST9->T9_FABRICA != M->T9_FABRICA .OR. ;
			ST9->T9_VOLTS != M->T9_VOLTS .OR. ;
			ST9->T9_DTCOMPR != M->T9_DTCOMPR .OR. ;
			ST9->T9_CLIENTE != M->T9_CLIENTE .OR. ;
			ST9->T9_DSTATUS != M->T9_DSTATUS .OR. ;
			ST9->T9_DADESIV != M->T9_DADESIV
	
			dbSelectArea("ZZB")
			TCQuery ChangeQuery("SELECT * FROM "+RetSqlName("ZZB")+" ZZB WHERE ZZB_ALIAS = 'ST9' AND ZZB_RECNO = "+cValToChar(ST9->(RECNO()))+" AND "+RetSqlCond("ZZB")) New Alias &(cAli)
			If &(cAli)->(EOF())
				RecLock("ZZB", .T.)
				ZZB->ZZB_FILIAL:= xFilial("ZZB")
				ZZB->ZZB_ALIAS:= "ST9"
				ZZB->ZZB_RECNO:= ST9->(RECNO())
				MsUnLock()
			EndIf
			&(cAli)->(dbCloseArea())
		EndIf
	EndIf
EndIf
RestArea(aArea)
Return lRet