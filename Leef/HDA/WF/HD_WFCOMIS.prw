#Include 'Protheus.ch'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

#DEFINE ENTER CHR(13)+CHR(10)

User Function HD_WFCOMIS()

	Private dtini := ""
	Private dtfim := ""
	Private cPerg := "HD_WFCOMIS"
		
	ValidPerg()
	If Pergunte(cPerg, .T.)	
		dtini := DToS(mv_par01)
		dtfim := DToS(mv_par02)
		
		Envia()
	EndIf
Return

User Function HD_COMISAUT()
	
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0102' TABLES 'SC5, SC6'
	
	Private dtini		:= DToS(FirstDate(Date())) 
	Private dtfim		:= DToS(LastDay(Date()))
	
	Envia()
	
	RESET ENVIRONMENT

Return
	
Static Function Envia()

	Local cAliasTMP		:= GetNextAlias()
	Private oProcess	:= Nil
	Private _sQuery	:= ""
	Private nValIR		:= 0 //20190301
	Private nMinIR		:= GetMV("MV_VLRETIR") //20190301
	Private lCalcIR		:= ""
	//PutMv("MV_WFCOMIS", date())

	DbSelectArea("SA3")
	DbSetOrder(1)
	DbGoTop()
	
	cQuery := " SELECT A3_COD, A3_NREDUZ, A3_EMAIL FROM " + RetSQLTab("SA3")
	cQuery += " WHERE D_E_L_E_T_ = '' "
	cQuery += "   AND A3_FILIAL = '" + xFilial("SA3") + "' "
	If mv_par06 == 1
		cQuery += "   AND A3_COD NOT LIKE 'G%' "
		If !Empty(mv_par04) .OR. !Empty(mv_par05)
			cQuery += "   AND A3_COD BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "' " 
		EndIf
	ElseIf mv_par06 == 2
		cQuery += "   AND A3_COD LIKE 'G%' "
		If !Empty(mv_par04) .OR. !Empty(mv_par05)
			cQuery += "   AND A3_COD BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "' " 
		EndIf
	EndIf
	cQuery += " ORDER BY A3_COD "
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasTMP, .F., .T.)

	While !EOF() 

		//conout("Vend: " + SA3->A3_COD)
		conout("Vend: " + (cAliasTMP)->A3_COD)
		_sQuery := "SELECT E3_FILIAL,E3_BASE, E3_COMIS, E3_VEND, E3_PORC, A3_NREDUZ, E3_PREFIXO,E3_NUM, E3_PARCELA,E3_TIPO,E3_CODCLI,E3_LOJA,E3_AJUSTE,E3_BAIEMI,E3_EMISSAO,E3_DATA, E3_PEDIDO, A3_FORNECE " + ENTER
		_sQuery += " FROM SE3010 SE3 LEFT JOIN SA3010 SA3 ON A3_COD = E3_VEND " + ENTER
		_sQuery += "  AND SA3.D_E_L_E_T_ = '' " + ENTER
		_sQuery += " WHERE SE3.D_E_L_E_T_ = '' " + ENTER  
		_sQuery += "   AND E3_EMISSAO BETWEEN '" + dtini + "' AND '" + dtfim + "' " + ENTER
		//_sQuery += "   AND E3_VEND = '" + AllTrim(SA3->A3_COD) + "' " + ENTER
		_sQuery += "   AND E3_VEND = '" + AllTrim((cAliasTMP)->A3_COD) + "' " + ENTER
		_sQuery += " ORDER BY E3_FILIAL,E3_VEND,E3_CODCLI,E3_LOJA,E3_PREFIXO,E3_NUM,E3_PARCELA "

		DbUseArea(.T., "TOPCONN", TCGenQry(,,_sQuery), "_SE3", .F., .T.)
		
		DBSelectArea("_SE3")
		dbgotop()

		_totcom := 0
		_totbas := 0

		IF !Empty(_SE3->E3_FILIAL) //se não achar nenhum título, não envia workflow...

			oProcess := Nil
			oProcess := TWFProcess():New( "COMISSOES", "HDA - COMISSOES" )
			oProcess:NewTask("Comissoes", "\workflow\fontes\HD_WFCOMIS.html")
			oProcess:cSubject := "HDA - Comissoes"	
		
			oHtml :=oProcess:oHTML
			
			//oHtml:ValByName( "xvendedor", AllTrim(SA3->A3_COD) + " - " + AllTrim(SA3->A3_NREDUZ))
			oHtml:ValByName( "xvendedor", AllTrim((cAliasTMP)->A3_COD) + " - " + AllTrim((cAliasTMP)->A3_NREDUZ))
					
			While !Eof()
				lCalcIR  := Posicione("SA2",1,xFilial("SA2") + _SE3->A3_FORNECE, "A2_CALCIRF") //20190301
				_nomeCli := posicione("SA1", 1, xFilial("SA1") + _SE3->E3_CODCLI + _SE3->E3_LOJA, "A1_NOME")
				
				AAdd( (oHtml:ValByName( "p.prefixo"   )), _SE3->E3_PREFIXO)
				AAdd( (oHtml:ValByName( "p.titulo"	)), _SE3->E3_NUM)
				AAdd( (oHtml:ValByName( "p.parcela"	)), iif(empty(_SE3->E3_PARCELA),"-",_SE3->E3_PARCELA))
				AAdd( (oHtml:ValByName( "p.cliente"	)), alltrim(_nomeCli) + " - " + alltrim(_SE3->E3_CODCLI) + "/" + alltrim(_SE3->E3_LOJA))
				AAdd( (oHtml:ValByName( "p.datacomis"	)), Dtoc(STOD(_SE3->E3_EMISSAO)) )
				AAdd( (oHtml:ValByName( "p.vencimento")), DToC(Posicione("SE1",1,xFilial("SE3")+_SE3->E3_PREFIXO+_SE3->E3_NUM+_SE3->E3_PARCELA,"E1_VENCREA")))
				AAdd( (oHtml:ValByName( "p.databaixa"	)), DToC(Posicione("SE1",1,xFilial("SE3")+_SE3->E3_PREFIXO+_SE3->E3_NUM+_SE3->E3_PARCELA,"E1_BAIXA")))
				AAdd( (oHtml:ValByName( "p.datapagto"	)), Dtoc(STOD(_SE3->E3_DATA)) )
				AAdd( (oHtml:ValByName( "p.pedido"	)), _SE3->E3_PEDIDO )
				AAdd( (oHtml:ValByName( "p.vlrtitulo"	)), Transform(posicione("SE1", 1, xFilial("SE3") + _SE3->E3_PREFIXO + _SE3->E3_NUM + _SE3->E3_PARCELA+"NF", "E1_VALOR"), "@E 999,999.99"))
				AAdd( (oHtml:ValByName( "p.vlrbase"	)), Transform(_SE3->E3_BASE,"@E 999,999.99")) 
				AAdd( (oHtml:ValByName( "p.comissao"	)),Transform(_SE3->E3_PORC,"@E 999,999.99"))
				AAdd( (oHtml:ValByName( "p.vlrcomissao")), Transform(_SE3->E3_COMIS,"@E 999,999.99"))
				AAdd( (oHtml:ValByName( "p.tipo"		)), _SE3->E3_BAIEMI )                								                
                                         
				_totcom := _totcom + _SE3->E3_COMIS
				_totbas := _totbas + _SE3->E3_BASE

				DBSelectArea("_SE3")
				dbskip()
			enddo

			AAdd( (oHtml:ValByName( "p.prefixo"   )), "-")
			AAdd( (oHtml:ValByName( "p.titulo"	)), "-")
			AAdd( (oHtml:ValByName( "p.parcela"	)), "-")
			AAdd( (oHtml:ValByName( "p.cliente"	)), "-")
			AAdd( (oHtml:ValByName( "p.datacomis"	)), "-")
			AAdd( (oHtml:ValByName( "p.vencimento")), "-")
			AAdd( (oHtml:ValByName( "p.databaixa"	)), "-")
			AAdd( (oHtml:ValByName( "p.datapagto"	)), "-")
			AAdd( (oHtml:ValByName( "p.pedido"		)), "-")
			AAdd( (oHtml:ValByName( "p.vlrtitulo"	)), "Total da Base: ")
			AAdd( (oHtml:ValByName( "p.vlrbase"		)), Transform (_totbas, "@E 999,999,999.99"))
			AAdd( (oHtml:ValByName( "p.comissao"	)), "Total de Comissão: ")
			AAdd( (oHtml:ValByName( "p.vlrcomissao"	)), Transform (_totcom, "@E 999,999,999.99"))
			AAdd( (oHtml:ValByName( "p.tipo"		)), "-")
			
			If lCalcIR == "1"				
				If mv_par03 > 0
					nValIR := _totcom * (mv_par03/100) 
					If nValIR  > nMinIR	
						AAdd( (oHtml:ValByName( "p.prefixo"   )), "-")
						AAdd( (oHtml:ValByName( "p.titulo"	)), "-")
						AAdd( (oHtml:ValByName( "p.parcela"	)), "-")
						AAdd( (oHtml:ValByName( "p.cliente"	)), "-")
						AAdd( (oHtml:ValByName( "p.datacomis"	)), "-")
						AAdd( (oHtml:ValByName( "p.vencimento")), "-")
						AAdd( (oHtml:ValByName( "p.databaixa"	)), "-")
						AAdd( (oHtml:ValByName( "p.datapagto"	)), "-")
						AAdd( (oHtml:ValByName( "p.pedido"		)), "-")
						AAdd( (oHtml:ValByName( "p.vlrtitulo"	)), "Total IR: ")
						AAdd( (oHtml:ValByName( "p.vlrbase"		)), Transform (nValIR, "@E 999,999,999.99"))
						AAdd( (oHtml:ValByName( "p.comissao"	)), "Total (-) IR: ")
						AAdd( (oHtml:ValByName( "p.vlrcomissao"	)), Transform ((_totcom-nValIR), "@E 999,999,999.99"))
						AAdd( (oHtml:ValByName( "p.tipo"		)), "-")
					EndIf				
				EndIf
			EndIf
			
			oProcess:cFromName := "HDA"
			//oProcess:cFromAddr := "report.protheus@hda.ind.br" alterado para 
			oProcess:cFromAddr := "katia@hda.ind.br"    // chamado 50418 - leef - machado
			
			If mv_par07 == 1
				oProcess:cTo := mv_par08 //+ ";marco.aurelio@dwtti.com.br"
			Else
				oProcess:cTo := AllTrim((cAliasTMP)->A3_EMAIL) + ";" + mv_par08 //+ ";marco.aurelio@dwtti.com.br"
			EndIf
			
			oProcess:Start()
			oProcess:Free()
			oProcess:Finish()
			
            alert('enviou')

			DBSelectArea("_SE3")
			DBCloseArea()	
		else
			DBSelectArea("_SE3")
			dbclosearea()
		endif	
		
		dbselectarea((cAliasTMP))//dbselectarea("SA3")
		dbskip()		
	enddo 
Return

Static Function ValidPerg()
    Local i
	Local j
	cAlias := Alias()
	aRegs  := {}

	//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01
	AADD(aRegs,{cPerg,"01","Data De		?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Data Até	?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"03","Alíquota IR	?","","","mv_ch3","N",05,2,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(aRegs,{cPerg,"04","Vendedor De	?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
	AADD(aRegs,{cPerg,"05","Vendedor Até?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"06","Tipo?		","","","mv_ch6","C",15,0,0,"C","","mv_par06","Representantes","Representantes","Representantes","","","Gestores","Gestores","Gestores","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"07","Envia vendedores?","","","mv_ch7","C",15,0,0,"C","","mv_par07","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"08","E-mail cópia","","","mv_ch8","C",60,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next

	DbSelectArea(cAlias)
	Return


Return(.T.)
