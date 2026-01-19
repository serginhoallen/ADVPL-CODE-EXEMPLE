#INCLUDE "TOTVS.CH"
User Function MA410MNU()
	Local cStrLeef1	:=iif(__LANGUAGE=='PORTUGUESE','(e)Invoices','(e)Invoices')
	Local cStrLeef2	:=iif(__LANGUAGE=='PORTUGUESE','Invoice Modelo 1','Invoice Model 1')
	Local cStrLeef3	:=iif(__LANGUAGE=='PORTUGUESE','Invoice Modelo 2','Invoice Model 2')
	Local cStrLeef4	:=iif(__LANGUAGE=='PORTUGUESE','Invoice Modelo 3','Invoice Model 3')

	Local cStrLeef5	:=iif(__LANGUAGE=='PORTUGUESE','Enviar nvoice','Send Invoice')
	Local cStrLeef6	:=iif(__LANGUAGE=='PORTUGUESE','Preview Invoice','Preview Invoice')
	Local aBotao 	:= {}
	Local aBotaop 	:= {}
	Local aBotaoe 	:= {}
	if cEmpAnt == '01'
		aadd(aRotina, { "Gerar Boleto Online Santander ", "U_PreSnt", 0, 4})   //   Rotina posiciona na SE1 "U_SntOnlx(.T.)"
		Aadd(aRotina, { "Imprimir Boleto (Santader Cob.On.Xml) ", "U_LFBOLPV",   0 , 4, 0, NIL } )
	endif
	if nModulo == 69
		if cEmpAnt == '02'
			aadd(aBotaop, {cStrLeef2, "U_SendMd(1,.F.)", 0, 4})
			aadd(aBotaop, {cStrLeef3, "U_SendMd(2,.F.)", 0, 4})
			aadd(aBotaop, {cStrLeef4, "U_SendMd(3,.F.)", 0, 4})
			aadd(aBotaoe, {cStrLeef2, "U_SendMd(1,.T.)", 0, 4})
			aadd(aBotaoe, {cStrLeef3, "U_SendMd(2,.T.)", 0, 4})
			aadd(aBotaoe, {cStrLeef4, "U_SendMd(3,.T.)", 0, 4})
			aadd(aBotao, {cStrLeef5, aBotaoe, 0, 4})
			aadd(aBotao, {cStrLeef6, aBotaoP, 0, 4})
			Aadd(aRotina, { cStrLeef1 , aBotao,   0 , 4, 0, NIL } )
		endif
	endif
Return


User Function  SendMd(nModInv,lEnvia)
	Local aC5Area:=GETAREA()
	Local cStraLeef1:=iif(__LANGUAGE=='PORTUGUESE','Pedido sem Nota(Invoice), ','sales order without invoice')
	Local cStraLeef2:=iif(__LANGUAGE=='PORTUGUESE','Aviso','Warning')
	Local cStraLeef3:=iif(__LANGUAGE=='PORTUGUESE',"Não está posicionado na Tabela de Pedidos de Venda","It is not positioned in the Sales Order Table (SC5)")
	Default lEnvia := .F.
	if FindFunction("u_lfversao")
		u_lfversao()
	endif
	If Alias() != "SC5"
		MsgInfo(cStraLeef3, cStraLeef2)
		Return
	EndIf
	If !Empty(SC5->C5_NOTA)
		dbSelectArea("SF2")
		dbSetOrder(1)
		If dbSeek(xFilial("SF2")+SC5->C5_NOTA+SC5->C5_SERIE+SC5->C5_CLIENT+SC5->C5_LOJACLI)
			if nModInv == 1
				U_ECOR030(lEnvia)
			elseif nModInv == 2
				U_ECOR040(lEnvia)
			elseif nModInv == 3
				U_ECOR050(lEnvia)
			endif
		else
			MsgInfo(cStraLeef1, cStraLeef2)
		endif
	endif
	Restarea(aC5Area)
return


User Function MA410COR()
	Local aCores := PARAMIXB
 	 aIns(aCores,2)
	 aCores[2]:={"U_TemSnt().And.C5_LIBEROK=='S'.AND.!(Empty(C5_NOTA))","BR_PINK","Boleto Santander Emitido"}		
//	aadd(aCores,{"U_TemSnt().AND.(C5_LIBEROK=='S'.Or.C5_LIBEROK=='E').And.!(Empty(C5_NOTA))","BR_PINK","Boleto Santander Emitido"})
//	aadd(aCores,{"U_TemSnt().AND.(C5_LIBEROK=='S'.Or.C5_LIBEROK=='E').And.!(Empty(C5_NOTA))","BR_PINK","Boleto Santander Emitido"})
return( aCores )
// "Empty(C5_LIBEROK).And.Empty(C5_NOTA) .And. Empty(C5_BLQ)"
// "!Empty(C5_NOTA).Or.C5_LIBEROK=='E' .And. Empty(C5_BLQ)"
// "!Empty(C5_LIBEROK).And.Empty(C5_NOTA).And. Empty(C5_BLQ)"
// "C5_BLQ == '1'"
// "C5_BLQ == '2'"


User Function MA410LEG()
	Local aLegNew := ParamIXB
	AADD( aLegNew, {"BR_PINK","Pedido Encerrado e com Boleto Santander Emitido"} )
Return( aLegNew )

User Function TemSnt
	Local aAliaSNT  := GetArea()
	Local cSeek  	:= ""
	Local lRet		:= .F.
	If !Empty(SC5->C5_NOTA)
		cC5Fil:=SC5->C5_FILIAL
		SF2->(dbSetOrder(1))
		If SF2->(dbSeek(cC5Fil+SC5->C5_NOTA+SC5->C5_SERIE+SC5->C5_CLIENT+SC5->C5_LOJACLI))
			cSeek := cC5Fil
			cSeek += PadR( SF2->F2_CLIENTE, TamSX3("E1_CLIENTE")[01])
			cSeek += PadR( SF2->F2_LOJA   , TamSX3("E1_LOJA")[01])
			cSeek += PadR( SF2->F2_PREFIXO, TamSX3("E1_PREFIXO")[01])
			cSeek += PadR( SF2->F2_DOC    , TamSX3("E1_NUM")[01])
			cSeek += "  "
			cSeek += "NF"
			SE1->(dbSetOrder(2))
			If SE1->(dbSeek(cSeek))
				if (SE1->(FieldPos("E1_CBBANCO")) == 0 )
					//msgbox("Santander Cobrança Online Xml não está implementado",cTitTela, "ALERT")
				else
					if (SE1->(FieldPos("E1_TICKET")) > 0 )
						if len(alltrim(SE1->E1_TICKET))>0
							lRet:= .T.
						endif
					endif
				endif
			endif
		endif
	endif
	restarea(aAliaSNT)
Return(lRet)

