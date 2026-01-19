#Include "protheus.ch"
#Include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MS520DEL  ºAutor  ³Fabricio Cargnin    º Data ³  08/26/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE após exclusão da NF para ajuste em campos especificos    º±±
±±º          ³ na tabela Z06 (Itens separados expedição)                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function MS520DEL()
************************
Local cQryUpd:=""
/// Limpa a nota fiscal nos registros de separação de pedidos

cQryUpd:=" UPDATE "+RetSqlName("Z06")+" SET Z06_NF = ' ',  Z06_SERIE = ' ' "
cQryUpd+=" WHERE Z06_FILIAL = '"+xFilial("Z06")+"' AND Z06_NF = '"+SF2->F2_DOC+"' AND Z06_SERIE = '"+SF2->F2_SERIE+"'  AND D_E_L_E_T_<>'*' "

TCSQLExec(cQryUpd)

fAjustData()
///

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF2520E   ºAutor  ³Fabricio Cargnin    º Data ³  02/08/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para quando exclusão da NF                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static function fAjustData()
**************************
Local aArea		:= getArea()
Local lAptoFat	:= mv_par04==2
Local cQuery
Local aPeds		:={}
Local i

If lAptoFat
	
	cQuery:=" SELECT D2_PEDIDO, D2_ITEMPV, D2_COD, D2_TES, C9_AGREG " /// Busca dos itens deletados da nota fiscal para o ajuste
	cQuery+=" FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SC9")+" SC9 "
	cQuery+=" WHERE D2_FILIAL='"+xFilial("SD2")+"'"
	cQuery+=" 	AND D2_DOC='"+SF2->F2_DOC+"' "
	cQuery+=" 	AND D2_SERIE='"+SF2->F2_SERIE+"' "
	
	cQuery+=" 	AND C9_FILIAL='"+xFilial("SC9")+"'"
	cQuery+=" 	AND C9_PEDIDO=D2_PEDIDO "
	cQuery+=" 	AND C9_ITEM=D2_ITEMPV "
	cQuery+=" 	AND C9_NFISCAL=D2_DOC "
	cQuery+=" 	AND C9_SERIENF=D2_SERIE "
	
	cQuery+=" 	AND SD2.D_E_L_E_T_='*' "
	cQuery+=" 	AND SC9.D_E_L_E_T_='*' "
	
	If Select("XSD2") <> 0
		XSD2->(dbCloseArea())
	End
	
	TCQuery cQuery Alias XSD2 New
	XSD2->(DbGoTop())
	
	While XSD2->(!EOF())
		fReData()
 		If aScan(aPeds,XSD2->D2_PEDIDO)==0
 		   aadd(aPeds,XSD2->D2_PEDIDO)
 		Endif
		XSD2->(DBSkip())
	End

	For i:=1 to len(aPeds)
		U_VDVerSC9(aPeds[i],.T.)
	Next	
Endif

RestArea(aArea)


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF2520E   ºAutor  ³Fabricio Cargnin    º Data ³  02/08/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para quando exclusão da NF                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fReData()
*************************
Local aArea:=SaveArea1({"SC6","SF4","SC9"})

SC6->(DBSetOrder(1))
SF4->(DBSetOrder(1))
SC9->(DBSetOrder(1))
If SC6->(DBSeek(xFilial("SC6")+XSD2->(D2_PEDIDO+D2_ITEMPV)))
	//	SF4->(DBSeek(xFilial("SF4")+XSD2->D2_TES))
	//	If SF4->F4_ESTOQUE=="S"  //// Nota possui serviço e atualiza estoque
	If SC9->(DBSeek(xFilial("SC9")+SC6->(C6_NUM+C6_ITEM)))
		While SC9->(C9_FILIAL+C9_PEDIDO+C9_ITEM)==xFilial("SC6")+SC6->(C6_NUM+C6_ITEM)
			If Empty(SC9->C9_BLEST) .AND. Empty(SC9->C9_NFISCAL)
				Reclock("SC9",.F.)
				SC9->C9_VDLIBES:="S"
				SC9->C9_AGREG:=XSD2->C9_AGREG
				SC9->(MSUnlock())
			Endif
			SC9->(DBSkip())
		EndDo
		//		Endif
	Endif
Endif


RestArea1(aArea)

Return
