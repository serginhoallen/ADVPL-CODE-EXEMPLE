#Include 'topconn.ch'
#Include 'protheus.ch'

User Function PS101FIN(cDoc,cSerie,cFornece,cLoja,cModo)
Local cQuery := "" 
//Local cMVCONTSOC := GetMv("MV_CONTSOC")
Local nMVDIAFUN := GetMv("MV_DIAFUN")
Local lMVRNDFUN := GetMv("MV_RNDFUN") == .T.
Local cParc := ''
Local aSE2 := {}
Local cForFun := padr(alltrim(GetMv("MV_FORINSS")),len(SE2->E2_FORNECE))
Local cLojFun := '00'
Local cErro := ''
Local cLinha := ''
Local cLojFun := PadR( "00", Len( SE2->E2_LOJA ), "0" ) 
Local cMailErro := Alltrim(GetMv("MV_MAILFIN"))	
Local aErros := {}
Local dDiaVenc := ddatabase
Local cNaturez := GetMv("MV_CSS")
Local aAreaSE2 := SE2->(GetArea())
Local nAliquota := GetMv("PS_ALQFUN")
Local nValor := 0
Local nValSF1 := 0


If Empty(nAliquota) .or. Empty(nMVDIAFUN) .or. empty(cForFun) .or. empty(cNaturez) .or. !IsInCallStack("U_FB103INT") .or. !IsInCallStack("U_FB116INT") 
	Return
Endif

If cModo == 'I'
	cQuery := " SELECT "
	cQuery += " SA2.A2_TIPORUR,SF4.F4_BSRURAL,SF1.F1_EMISSAO, SUM(SD1.D1_TOTAL) TOTAL, SUM(SD1.D1_VALFRE) VALFRE, SUM(SD1.D1_SEGURO) SEGURO, SUM(SD1.D1_DESPESA) DESPESA "
	cQuery += " FROM "
	cQuery += RetSqlTab("SF1,SD1,SF4,SB1,SA2")
	cQuery += " WHERE "
	cQuery += RetSqlFil("SF1,SD1,SF4,SB1,SA2")
	cQuery += " AND SF1.F1_DOC = '"+cDoc+"' "
	cQuery += " AND SF1.F1_SERIE = '"+cSerie+"' "
	cQuery += " AND SF1.F1_FORNECE = '"+cFornece+"' "
	cQuery += " AND SF1.F1_LOJA = '"+cLoja+"' "
	cQuery += " AND SD1.D1_DOC = SF1.F1_DOC "
	cQuery += " AND SD1.D1_SERIE = SF1.F1_SERIE "
	cQuery += " AND SD1.D1_FORNECE = SF1.F1_FORNECE "
	cQuery += " AND SD1.D1_LOJA = SF1.F1_LOJA "
	cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES"
	cQuery += " AND SF4.F4_CONTSOC = '1' "
	cQuery += " AND SF4.F4_DUPLIC = 'N' "
	cQuery += " AND SB1.B1_COD = SD1.D1_COD "
	cQuery += " AND SB1.B1_CONTSOC = 'S' "
	cQuery += " AND SA2.A2_COD = SF1.F1_FORNECE "
	cQuery += " AND SA2.A2_LOJA = SF1.F1_LOJA "
	cQuery += " AND SA2.A2_TIPORUR <> '' "
	cQuery += " AND SA2.A2_TIPO <> 'X' "
	cQuery += " AND "+RetSqlDel("SF1,SD1,SF4,SB1,SA2") 
	cQuery += " GROUP BY SA2.A2_TIPORUR, SF4.F4_BSRURAL,SF1.F1_EMISSAO" 
	TcQuery cQuery new alias _FUN
	If !_FUN->(EOF())
	
		cParc := _UltParc(cDoc,cSerie,cForFun,cLojFun)
		While !_FUN->(EOF())                    
			dDiaVenc := Stod(_FUN->F1_EMISSAO)
			dDiaVenc := lastday(dDiaVenc)+20
			dDiavenc := datavalida(dDiaVenc,.F.)
			//nAliquota := IIf( AT(_FUN->A2_TIPORUR,"FL") > 0 , Val(aPFunRur[ AT(_FUN->A2_TIPORUR,"FL") ]) , 0 )
			aSE2 := {}
			aadd(aSE2,{"E2_FILIAL",xfilial("SE2"),NIL})
			aadd(aSE2,{"E2_PREFIXO",cSerie,NIL})
			aadd(aSE2,{"E2_NUM",cDoc,NIL})
			aadd(aSE2,{"E2_PARCELA",cParc,NIL})
			aadd(aSE2,{"E2_PARCCSS",cParc,NIL})
			aadd(aSE2,{"E2_TIPO",'TX ',NIL})
			aadd(aSE2,{"E2_NATUREZ",cNaturez,NIL})
			aadd(aSE2,{"E2_FORNECE",cForFun,NIL})
			aadd(aSE2,{"E2_LOJA",cLojFun,NIL})
			aadd(aSE2,{"E2_VENCTO",dDiaVenc,NIL})
			aadd(aSE2,{"E2_TITPAI",cSerie+cDoc+'  NF '+cFornece+cLoja,NIL})
			If _FUN->F4_BSRURAL == '1'
				nValor := _FUN->TOTAL*nAliquota/100
			Else 
				nValor := (_FUN->TOTAL+_FUN->VALFRE+_FUN->SEGURO+_FUN->DESPESA)*nAliquota/100
			Endif
			aadd(aSE2,{"E2_VALOR",nValor,NIL})
	
			lmserroauto := .f.
			lmshelpauto := .t.
			MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aSE2,, 3) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão 
			
			If lMsErroAuto
				//MostraErro()
				MostraErro("\LogIntg\", "ErroIncSE2_funrural.txt")
				FT_FUse('\LogIntg\ErroIncSE2_funrural.txt')
				FT_FGOTOP()
				cErro := ""
				While !FT_FEOF()
					cLinha := Alltrim(FT_FReadLn())
					If 'Invalido' $ cLinha .OR. 'Erro' $ cLinha .OR. 'E2_NUM' $ cLinha .OR. 'E2_PARCELA' $ cLinha .OR. 'E2_FORNECE' $ cLinha .OR. 'E2_LOJA' $ cLinha
						cErro += '; ' + cLinha				
					EndIf
					FT_FSKIP()  
				EndDo
				FT_FUse()
				
				MemoWrite("C:\Temp\FBIMPSE2_funrural.txt",cQry )			
					
				If !Empty(cErro)
					Conout(cErro)
					//u_EnviaWF("Erro rotina PS101FIN.",aErros, cMailErro)
				EndIf	
				cErro := ""
				
			Else
				Conout("O título funrural foi incluído com sucesso!")
				nValSF1 += nValor
			Endif
			cParc := Soma1(cParc)
			_FUN->(DbSkip())
		End 
		If nValSF1 > 0
			RecLock("SF1",.F.)
			SF1->F1_CONTSOC := nValSF1
			SF1->(MsUnlock())
		Endif                 
	Endif
	_FUN->(DbCloseArea())
Else
	cQuery := " SELECT "
	cQuery += " SE2.E2_PREFIXO,SE2.E2_NUM,SE2.E2_PARCELA,SE2.E2_TIPO,SE2.E2_FORNECE,SE2.E2_LOJA "
	cQuery += " FROM "
	cQuery += RetSqlTab("SE2")
	cQuery += " WHERE "
	cQuery += RetSqlFil("SE2")
	cQuery += " AND SE2.E2_PREFIXO = '"+cSerie+"'"
	cQuery += " AND SE2.E2_NUM = '"+cDoc+"'"
	cQuery += " AND SE2.E2_FORNECE = '"+cForFun+"' "
	cQuery += " AND SE2.E2_LOJA = '"+cLojFun+"' "
	cQuery += " AND SE2.E2_TIPO = 'TX' "
	cQuery += " AND SE2.E2_TITPAI = '"+cSerie+cDoc+'  NF '+cFornece+cLoja+"' "
	cQuery += " AND "+RetSqlDel("SE2")
	TcQuery cQuery New Alias _EXC
	While !_EXC->(EOF())
		aSe2 := {}
		aadd(aSE2,{"E2_FILIAL",xfilial("SE2"),NIL})
		aadd(aSE2,{"E2_PREFIXO",_EXC->E2_PREFIXO,NIL})
		aadd(aSE2,{"E2_NUM",_EXC->E2_NUM,NIL})
		aadd(aSE2,{"E2_PARCELA",_EXC->E2_PARCELA,NIL})
		aadd(aSE2,{"E2_TIPO",_EXC->E2_TIPO,NIL})
		aadd(aSE2,{"E2_FORNECE",_EXC->E2_FORNECE,NIL})
		aadd(aSE2,{"E2_LOJA",_EXC->E2_LOJA,NIL})
		lmserroauto := .f.
		lmshelpauto := .t.
		MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aSE2,, 5) // 3 - Inclusao, 4 - Alteração, 5 - Exclusão 
		If lMsErroAuto
			MostraErro()
		Endif
		_EXC->(DbSkip())
	End
	_EXC->(DbCloseArea())
Endif

RestArea(aAreaSE2)
Return

Static Function _UltParc(cDoc,cSerie,cForFun,cLojFun)
Local cRet := ''
Local cQuery := ""

cQuery := " SELECT "
cQuery += " ISNULL(MAX(E2_PARCELA),'') MAXPAR "
cQuery += " FROM "
cQuery += RetSqlTab("SE2")
cQuery += " WHERE "
cQuery += RetSqlFil("SE2")
cQuery += " AND SE2.E2_PREFIXO = '"+cSerie+"'"
cQuery += " AND SE2.E2_NUM = '"+cDoc+"'"
cQuery += " AND SE2.E2_FORNECE = '"+cForFun+"' "
cQuery += " AND SE2.E2_LOJA = '"+cLojFun+"' "
cQuery += " AND SE2.E2_TIPO = 'TX' "
cQuery += " AND "+RetSqlDel("SE2")
TcQuery cQuery new alias _MAX
_MAX->(DbGoTop())
If !_MAX->(EOF())
	cRet := _MAX->MAXPAR
Endif
_MAX->(DbCloseArea())  
If Empty(cRet)
	cRet := '01'
Else
	cRet := Soma1(cRet)
Endif
Return cRet