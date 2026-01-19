#Include "Topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MA040TOK  ºAutor  ³Microsiga           º Data ³  05/01/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³OK no cadastro de vendedores.                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MA040TOK()
Local lRet:= .T.
Local aArea:= GetArea()
Local cAli:= GetNextAlias()
If Altera
	If A3_COD != M->A3_COD .OR. ;
		A3_SUPER != M->A3_SUPER .OR. ;
		A3_NREDUZ != M->A3_NREDUZ .OR. ;
		A3_NOME != M->A3_NOME .OR. ;
		A3_CELULAR != M->A3_CELULAR .OR. ;
		A3_EMAIL != M->A3_EMAIL
		dbSelectArea("ZZB")
		TCQuery ChangeQuery("SELECT * FROM "+RetSqlName("ZZB")+" ZZB WHERE ZZB_ALIAS = 'SA3' AND ZZB_RECNO = "+cValToChar(SA3->(RECNO()))+" AND "+RetSqlCond("ZZB")) New Alias &(cAli)
		If &(cAli)->(EOF())
			RecLock("ZZB", .T.)
			ZZB->ZZB_FILIAL:= xFilial("ZZB")
			ZZB->ZZB_ALIAS:= "SA3"
			ZZB->ZZB_RECNO:= SA3->(RECNO())
			MsUnLock()
		EndIf
		&(cAli)->(dbCloseArea())
	EndIf
EndIf
RestArea(aArea)
Return lRet