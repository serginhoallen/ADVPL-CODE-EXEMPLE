#include 'totvs.ch'
#include "protheus.ch"
#include "report.ch"
#include "rwmake.ch"

// -------------------- FUNCAO PRINCIPAL
User Function DW_GERMOT
	
	cPerg   := "DW_GERMOT"
	_ValidPerg()
	
	Pergunte(cPerg,.F.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()
	
	Local oReport
	Local oBreak
	Local cTitulo:='Relatório de Motivos de Indenizações'
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	aOrdem := {"Modelo 1","Modelo 2"}
	
	oReport := TReport():New("DW_GERMOT",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Este relatório trará informações dos motivos das indenizações.")
	


	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	//oReport:SetLandscape()
	oReport:ShowHeader()
	
	//SESSÃO 1 - tabela de motivos
	oSection1 := TRSection():New(oReport,"Motivos Modelo 1",{""},aOrdem)
	oSection1:SetTotalInLine(.F.)
	
	TRCell():New(oSection1,"ROTA", 		" ","ROTA",	   		" "			      		,7,/*lPixel*/,{|| _vendedor		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA1", 		" ","Coluna 1",	"@E 9,999.99"        	,16,/*lPixel*/,{|| aPrint[1]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA2", 		" ","Coluna 2", "@E 99,999,999.99"    	,16,/*lPixel*/,{|| aPrint[2]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA3", 	    " ","Coluna 3",	"@E 9,999.99"         	,16,/*lPixel*/,{|| aPrint[3]    },"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA4",     	" ","Coluna 4", "@E 99,999,999.99"    	,16,/*lPixel*/,{|| aPrint[4]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA5",     	" ","Coluna 5", "@E 9,999.99"         	,16,/*lPixel*/,{|| aPrint[5]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA6",     	" ","Coluna 6", "@E 99,999,999.99"    	,16,/*lPixel*/,{|| aPrint[6]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA7",     	" ","Coluna 7", "@E 9,999.99"        	,16,/*lPixel*/,{|| aPrint[7]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA8",     	" ","Coluna 8", "@E 99,999,999.99"    	,16,/*lPixel*/,{|| aPrint[8]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA9",     	" ","Coluna 9", "@E 9,999.99"         	,16,/*lPixel*/,{|| aPrint[9]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA10",     	" ","Coluna 10", "@E 99,999,999.99"   	,16,/*lPixel*/,{|| aPrint[10]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA11",     	" ","Coluna 11", "@E 9,999.99"        	,16,/*lPixel*/,{|| aPrint[11]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA12",     	" ","Coluna 12", "@E 99,999,999.99"   	,16,/*lPixel*/,{|| aPrint[12]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"QTOTAL",     	" ","Quant. Total" , "@E 9,999.99"	  	,17,/*lPixel*/,{|| aPrint[13]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"TTOTAL",     	" ","Valor Total" ,"@E 99,999,999.99" 	,17,/*lPixel*/,{|| aPrint[14]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection1,"PER_TOTAL",   	" ","% s/ Total" ,"@E 999.99999" 		,17,/*lPixel*/,{|| aPrint[15]	},"RIGHT",,,,,,,,.T.)
	
	oSection1:Cell("ROTA"):SetBorder("RIGHT",1,,.T.)
	oSection1:Cell("ROTA"):SetBorder("RIGHT",1,,)
				
	//SESSÃO 2 -
	oSection2 := TRSection():New(oReport,"Motivos - Modelo 2",{""},aOrdem)
	oSection2:SetTotalInLine(.F.)
	
	TRCell():New(oSection2,"ROTA", 		" ","ROTA",	   		    " "			,10,/*lPixel*/,{|| _vendedor	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"FATURAMENTO", 	" ","FATURAMENTO","@E 999,999,999.99",20,/*lPixel*/,{|| _fatura		},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA1", 		" ","Coluna 1",	  "@E 99,999,999.99"	,20,/*lPixel*/,{|| aPrint[1]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA2", 		" ","Coluna 2",   "@E 99.99999"     	,20,/*lPixel*/,{|| aPrint[2]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA3", 	    " ","Coluna 3",	  "@E 99,999,999.99"  ,20,/*lPixel*/,{|| aPrint[3]    },"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA4",     	" ","Coluna 4",   "@E 99.99999"     	,20,/*lPixel*/,{|| aPrint[4]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA5",     	" ","Coluna 5",   "@E 99,999,999.99"  ,20,/*lPixel*/,{|| aPrint[5]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA6",     	" ","Coluna 6",   "@E 99.99999"     	,20,/*lPixel*/,{|| aPrint[6]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA7",     	" ","Coluna 7",   "@E 99,999,999.99"  ,20,/*lPixel*/,{|| aPrint[7]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA8",     	" ","Coluna 8",   "@E 99.99999"     	,20,/*lPixel*/,{|| aPrint[8]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA9",     	" ","Coluna 9",   "@E 99,999,999.99"   ,20,/*lPixel*/,{|| aPrint[9]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA10",     	" ","Coluna 10",  "@E 99.99999"     ,20,/*lPixel*/,{|| aPrint[10]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA11",     	" ","Coluna 11",  "@E 99,999,999.99"  ,20,/*lPixel*/,{|| aPrint[11]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA12",     	" ","Coluna 12",  "@E 99.99999"     	,20,/*lPixel*/,{|| aPrint[12]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"TOTAL",     	" ","Total Rota", "@E 999,999,999.99"   ,20,/*lPixel*/,{|| aPrint[13]	},"RIGHT",,,,,,,,.T.)
	TRCell():New(oSection2,"PER_TOTAL",     " ","% Rota",     "@E 99.99999"     	,20,/*lPixel*/,{|| aPrint[14]	},"RIGHT",,,,,,,,.T.)
	
	oSection2:Cell("ROTA"):SetBorder("RIGHT",1,,.T.)
	oSection2:Cell("ROTA"):SetBorder("RIGHT",1,,)
	
	oSection2:Cell("FATURAMENTO"):SetBorder("RIGHT",1,,.T.)
	oSection2:Cell("FATURAMENTO"):SetBorder("RIGHT",1,,)
	
Return oReport


// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	
	Local aVend 	:= {}
	Local aInd 		:= {}
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)
	
	_ordem:=oReport:Section(1):GetOrder()
	If _ordem == 1 
		oReport:SetTitle("Relatório de Indenizações - Periodo de "+ Dtoc(mv_par13) +" até " + Dtoc(mv_par14) +;
				  " - Por Quantidade e Valor")
	Else
		oReport:SetTitle("Relatório de Indenizações  - Periodo de "+ Dtoc(mv_par13) +" até " + Dtoc(mv_par14) +;
				 " - Por Valor e Percentual")
	Endif
	
	
	
		
		cQuery2 := " SELECT A1_VEND,A3_NOME, ZC_CODIGO, ZC_CLIENTE, A1_MUN, ZB_NOMCLI, ZB_DATA,ZB_OBSERV, ZB_SITUA, ZC_MOTIND, SUM(ZC_TOTAL) AS TOTAL"
		cQuery2 += " FROM SZB010 SZB, SA1010 SA1, SA3010 SA3, SZC010 SZC "
		cQuery2 += " WHERE SZB.D_E_L_E_T_ = ' '"
		cQuery2 += " AND SA1.D_E_L_E_T_ = ' '"
		cQuery2 += " AND SA3.D_E_L_E_T_ = ' '"
		cQuery2 += " AND SZC.D_E_L_E_T_ = ' '"
		cQuery2 += " AND ZB_SITUA BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"
		if !Empty(mv_par15)
			cQuery2 += " AND ZB_SITUA IN "+FORMATIN(alltrim(mv_par15), ",")
		Endif
		cQuery2 += " AND ZB_SITUA <> '15' "
		cQuery2 += " AND SA1.A1_COD = SZB.ZB_CLIENTE"
		cQuery2 += " AND SA1.A1_LOJA = SZB.ZB_LOJA"
		cQuery2 += " AND SA1.A1_VEND = SA3.A3_COD "
		cQuery2 += " AND SA1.A1_VEND BETWEEN '" +MV_PAR05+ "' AND '" + MV_PAR06 + "'"
		cQuery2 += " AND SZB.ZB_CLIENTE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
		cQuery2 += " AND SZB.ZB_CODIGO BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
		cQuery2 += " AND ZC_CODIGO = ZB_CODIGO "
		cQuery2 += " AND SZC.ZC_MOTIND BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"
		cQuery2 += " AND SZB.ZB_DATA BETWEEN '" + DTOS(MV_PAR13) + "' AND '" + DTOS(MV_PAR14) + "'"
		cQuery2 += " GROUP BY A1_VEND,A3_NOME, ZC_CODIGO, ZC_CLIENTE, A1_MUN, ZB_NOMCLI, ZB_DATA,ZB_OBSERV, ZB_SITUA, ZC_MOTIND "
		cQuery2 += " ORDER BY SA1.A1_VEND, ZC_CODIGO, ZC_MOTIND, ZB_DATA "

		
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery2),'TRA',.F.,.F.)
	
	//-----------------------MODELO 1 -------------------------------------------
	if _ordem==1
		
		b:=0
		aInd:={}
		aMot := {}
		aVend := {}
		_aTemp := {}
		_CODIGO  := ''
		_CLIENTE := ''
		_NOMCLI  := ''
		_OBSERV  := ''
		_SITUA   := ''
		
		Do While !Eof()
			b:=b+1
			lHide := .F.
			
			//BUSCA MOTIVO
			nMotivo:=ALLTRIM(POSICIONE("SZ4",1,xFilial("SZ4")+AllTrim(TRA->ZC_MOTIND),"Z4_DESCRI"))
			//20190214
			If "ACAO GIRO" $ nMotivo
				nMotivo := StrTran(nMotivo,"ACAO GIRO", "GIRO")
			ElseIf "DEFEITO DE FABRICACAO" $ nMotivo
				nMotivo := StrTran(nMotivo,"DEFEITO DE FABRICACAO", "DEFEITO FABRICACAO")	
			ElseIf "PRAZO DE VALIDADE VENCIDO" $ nMotivo
				nMotivo := StrTran(nMotivo,"PRAZO DE VALIDADE VENCIDO", "PRAZO VALIDADE")	
			ElseIf "DEFEITO DA CONSERVADORA" $ nMotivo
				nMotivo := StrTran(nMotivo,"DEFEITO DA CONSERVADORA", "DEFEITO CONSERV")													
			EndIf
			
			_nPos := ascan(aVend , { |y| y[1]+y[2] == TRA->A1_VEND + nMotivo } )
			If _nPos > 0
				//existe
				aVend[_nPos][3] += 1
				aVend[_nPos][4] += TRA->TOTAL
			else
				aadd(aVend, {TRA->A1_VEND, nMotivo, 1, TRA->TOTAL})
			Endif
			
			If _CODIGO = TRA->ZC_CODIGO .and. _CLIENTE = TRA->ZC_CLIENTE .and. _NOMCLI = TRA->ZB_NOMCLI .and. _OBSERV = TRA->ZB_OBSERV //.and. _SITUA = nSituacao
				lHide := .T.
			EndIf
			
			_CODIGO  := TRA->ZC_CODIGO
			_CLIENTE := TRA->ZC_CLIENTE
			_NOMCLI  := TRA->ZB_NOMCLI
			_OBSERV  := TRA->ZB_OBSERV
			//_SITUA   := nSituacao
			
			DbSelectArea("TRA")
			DbSkip()
			
		EndDo
		
		DbSelectArea("TRA")
		DBCloseARea()
		
		_vendedor := ""
		
		// IMPRESSÃO DE TABELA DE MOTIVOS ************
		
		oSection1:Init()
		oSection1:Cell("COLUNA1"):Hide()
		oSection1:Cell("COLUNA2"):Hide()
		oSection1:Cell("COLUNA3"):Hide()
		oSection1:Cell("COLUNA4"):Hide()
		oSection1:Cell("COLUNA5"):Hide()
		oSection1:Cell("COLUNA6"):Hide()
		oSection1:Cell("COLUNA7"):Hide()
		oSection1:Cell("COLUNA8"):Hide()
		oSection1:Cell("COLUNA9"):Hide()
		oSection1:Cell("COLUNA10"):Hide()
		oSection1:Cell("COLUNA11"):Hide()
		oSection1:Cell("COLUNA12"):Hide()
		
		oSection1:Cell("COLUNA1"):Disable()
		oSection1:Cell("COLUNA2"):Disable()
		oSection1:Cell("COLUNA3"):Disable()
		oSection1:Cell("COLUNA4"):Disable()
		oSection1:Cell("COLUNA5"):Disable()
		oSection1:Cell("COLUNA6"):Disable()'
		oSection1:Cell("COLUNA7"):Disable()
		oSection1:Cell("COLUNA8"):Disable()
		oSection1:Cell("COLUNA9"):Disable()
		oSection1:Cell("COLUNA10"):Disable()
		oSection1:Cell("COLUNA11"):Disable()
		oSection1:Cell("COLUNA12"):Disable()
		
		
		ASORT(aVend, , , { | x,y | x[1] < y[1] } )
		
		_nQuant := 0
		_nValor := 0
		
		if Len(aVend)>0
			_vendedor:= aVend[1][1]

		endif
		
		//Descobre quais serão os cabeçalhos do relatório
		aCabec := {}
		For nx:=1 to len (aVend)
			//nPos := ascan(aCabec , Capital("Quant. " + aVend[nx][2]) )
			nPos := ascan(aCabec , Capital("Qtd " + aVend[nx][2]) )
			if nPos == 0
				//Aadd(aCabec, Capital("Quant. " + aVend[nx][2]) )
				Aadd(aCabec, Capital("Qtd " + aVend[nx][2]) )
			Endif
			//nPos := ascan(aCabec , Capital("Valor " + aVend[nx][2]) )
			nPos := ascan(aCabec , Capital("Vlr " + aVend[nx][2]) )
			if nPos == 0
				//Aadd(aCabec, Capital("Valor " + aVend[nx][2]) )
				Aadd(aCabec, Capital("Vlr " + aVend[nx][2]) )
			Endif
			
		Next
		
		//seta cabeçalhos na seção
		aLinha  := {}
		aLinTmp := {}
		aLinTot := {}
				
		//20190219 - Para reordenar o cabeçalho conforme solicitação
		If Len(aCabec) == 12
			aCabec[1] := "Qtd Giro Rapido 50%"
			aCabec[2] := "Vlr Giro Rapido 50%"
			aCabec[3] := "Qtd Giro Rapido 100%"
			aCabec[4] := "Vlr Giro Rapido 100%"			
			aCabec[5] := "Qtd Prazo Validade"
			aCabec[6] := "Vlr Prazo Validade"
			aCabec[7] := "Qtd Defeito Fabricacao"
			aCabec[8] := "Vlr Defeito Fabricacao"
			aCabec[9] := "Qtd Produto Avariado"
			aCabec[10] := "Vlr Produto Avariado"
			aCabec[11] := "Qtd Defeito Conserv"
			aCabec[12] := "Vlr Defeito Conserv"									
		EndIf
		
		For b := 1 to Len(aCabec)
			oSection1:Cell("COLUNA"+alltrim(str(b))):Enable()
			oSection1:Cell("COLUNA"+alltrim(str(b))):Show()
			oSection1:Cell("COLUNA"+alltrim(str(b))):SetColSpace(50,.t.)
			
			if MOD(b,2)== 0 //par , segunda coluna de valor
				oSection1:Cell("COLUNA"+alltrim(str(b))):SetBorder(4,1,,.T.)
				oSection1:Cell("COLUNA"+alltrim(str(b))):SetBorder(4,1,,)
			Endif
			
			//separa 			
			if Len(aCabec[b]) > 10 
				_cTitulo := " "+substr(aCabec[b],1,Len(aCabec[b])/2) + chr(13) + chr(10)+ substr(aCabec[b],(Len(aCabec[b])/2)+1,Len(aCabec[b]))
			Else
				_cTitulo := " "+aCabec[b]
			Endif
			//oSection1:Cell("COLUNA"+alltrim(str(b))):SetTitle(aCabec[b])
			oSection1:Cell("COLUNA"+alltrim(str(b))):SetTitle(_cTitulo)
		
			//aadd(aLinha  ,Transform(0 ,"@E 9999999.99"))
			//aadd(aLinTot  ,Transform(0 ,"@E 9999999.99"))
		
			aadd(aLinha  , 0)
			aadd(aLinTot , 0)			
		Next
				
		aLinTmp := aClone(aLinha)
		
		//imprime linha com quant/valor
		aPrint := {}
		
		nTotVaRt := 0
		nTotQuRt := 0
		
		nTotGVaRt := 0
		nTotGQuRt := 0
		
		If Len(aVend) > 1
			_vendedor		:= aVend[1][1]
		Endif
		
		//está ordenado por vendedor
		For b := 1 to Len(aVend)
			
			if _vendedor <> aVend[b][1] //Trocou de vendedor, vai imprimir
				
				//seta cabeçalhos na seção
				aPrint := {}
				For z := 1 to 12 //numero de colunas, contando as duas de totais
					if z <= len(aLinha)
						aadd(aPrint,aLinha[z])
					Else
						aadd(aPrint, 0)
					Endif
				Next
		
				aadd(aPrint, nTotQuRt)// coluna de total
				aadd(aPrint, nTotVaRt)// coluna de total
				
				//oSection1:PrintLine()
				
				aadd(_aTemp,{_vendedor,aPrint})
				
				
				aLinha := aClone(aLinTmp) // restaura linha zerada depois de imprimir
				nTotVaRt := 0
				nTotQuRt := 0				
			endif
			
			//acumula valor na coluna
			nPosCabQ := ascan(aCabec , Capital("Qtd " + aVend[b][2])  )
			nPosCabV := ascan(aCabec , Capital("Vlr "  + aVend[b][2])  )
			
			aLinha[nPosCabQ] += aVend[b][3]
			aLinha[nPosCabV] += aVend[b][4]
			 
			aLinTot[nPosCabQ] += aVend[b][3]
			aLinTot[nPosCabV] += aVend[b][4]
			
			nTotQuRt += aVend[b][3]
			nTotVaRt += aVend[b][4]
			
			nTotGQuRt += aVend[b][3]
			nTotGVaRt += aVend[b][4]
		
			if Len(aVend) == b
				_vendedor		:= aVend[b][1]
				//seta cabeçalhos na seção
				aPrint := {}
				For z := 1 to 12 //numero de colunas
					if z <= len(aLinha)
						aadd(aPrint,aLinha[z])
					Else
						aadd(aPrint, 0)
					Endif
				Next
				
				aadd(aPrint, nTotQuRt)// coluna de total
				aadd(aPrint, nTotVaRt)// coluna de total
				
				//oSection1:PrintLine()
				aadd(_aTemp,{_vendedor,aPrint})
				
				aLinha := aClone(aLinTmp) // restaura linha zerada depois de imprimir
				
				nTotVaRt := 0
				nTotQuRt := 0
			endif
			_vendedor		:= aVend[b][1]
			
		Next
		
		
		//imprime ultima linha com totais
		
		//oReport:SkipLine(1)
		//oReport:FatLine()
		aPrint := {}
		_vendedor		:= "Totais"
		For z := 1 to 12 //numero de colunas
			if z <= len(aLinTot)
				aadd(aPrint,aLinTot[z])
			Else
				aadd(aPrint, 0)
			Endif
		Next
		
		aadd(aPrint, nTotGQuRt)
		aadd(aPrint, nTotGVaRt)
		
		//oSection1:PrintLine()
		
		aadd(_aTemp,{_vendedor,aPrint})
		
		//oSection1:Finish()
		
		//20140108 - Imprimie pelo array temporario, para poder calcular ultima coluna com percentual sobre valor total calculado 
		
		_totalGeral := _aTemp[Len(_aTemp)][2][14] //ultima coluna 
		For ny := 1 to len(_aTemp)
			_vendedor := _aTemp[ny][1]
			aPrint    := _aTemp[ny][2]
			
			
			If _vendedor == 'Totais'
				oReport:SkipLine(1)
				oReport:FatLine()
				aadd(aPrint, 100)
			Else
				//calculo ultima coluna com percentual sobre o total
				aadd(aPrint, Round((aPrint[14]/_totalGeral) * 100, 5))
			Endif
			
			oSection1:PrintLine()
		
		
		next
		
		
		
				
	else
		
		//----------------------MODELO 2 --------------------------------

		b:=0
		aInd:={}
		aMot := {}
		aVend := {}
		
		_CODIGO  := ''
		_CLIENTE := ''
		_NOMCLI  := ''
		_OBSERV  := ''
		_SITUA   := ''
		
		Do While TRA->(!Eof())
			b:=b+1
			lHide := .F.
			
			//BUSCA MOTIVO
			nMotivo:=ALLTRIM(POSICIONE("SZ4",1,xFilial("SZ4")+AllTrim(TRA->ZC_MOTIND),"Z4_DESCRI"))
			
			
			_nPos := ascan(aVend , { |y| y[1]+y[2] == TRA->A1_VEND + nMotivo } )
			If _nPos > 0
				//existe
				aVend[_nPos][3] += 1
				aVend[_nPos][4] += TRA->TOTAL
			else
				aadd(aVend, {TRA->A1_VEND, nMotivo, 1, TRA->TOTAL,0})
			Endif
			
			If _CODIGO = TRA->ZC_CODIGO .and. _CLIENTE = TRA->ZC_CLIENTE .and. _NOMCLI = TRA->ZB_NOMCLI .and. _OBSERV = TRA->ZB_OBSERV //.and. _SITUA = nSituacao
				lHide := .T.
			EndIf
			
			_CODIGO  := TRA->ZC_CODIGO
			_CLIENTE := TRA->ZC_CLIENTE
			_NOMCLI  := TRA->ZB_NOMCLI
			_OBSERV  := TRA->ZB_OBSERV
			//_SITUA   := nSituacao
			
			DbSelectArea("TRA")
			DbSkip()
			
		EndDo
		
		DbSelectArea("TRA")
		DBCloseARea()
				
		//COLSULTA DO FATUREMANTO POR VENDEDOR
		cQuery := " SELECT F2_VEND1, SUM(D2_TOTAL) AS VALOR "    
		cQuery += "   FROM "+RetSqlName("SD2")+" D2, "
		cQuery += "        "+RetSqlName("SF4")+" F4, "
		cQuery += "        "+RetSqlName("SF2")+" F2 "
		cQuery += " WHERE D2.D_E_L_E_T_  = '' "    
		cQuery += " AND F2.D_E_L_E_T_  = '' "   
		cQuery += " AND F4.D_E_L_E_T_  = '' "
		cQuery += " AND D2_FILIAL      = '"+xFilial("SD2") + "' " 
		cQuery += " AND F4_FILIAL      = '"+xFilial("SF4")+"' " 
		cQuery += " AND F2_FILIAL      = '"+xFilial("SF2")+"' " 	
		cQuery += " AND D2_EMISSAO     BETWEEN '" + DTOS(MV_PAR13) + "' AND '" + DTOS(MV_PAR14) + "'" 
		cQuery += " AND D2.D2_LOCAL    = '01' "  
		cQuery += " AND D2.D2_TIPO     = 'N' " 
		cQuery += " AND D2.D2_GRUPO    BETWEEN '0001' AND '0007' "     
		cQuery += " AND F2.F2_VEND1 BETWEEN '" +MV_PAR05+ "' AND '" + MV_PAR06 + "'"
		cQuery += " AND D2_DOC         = F2_DOC " 
		cQuery += " AND D2_SERIE       = F2_SERIE  " 
		cQuery += " AND D2_CLIENTE     = F2_CLIENTE "  
		cQuery += " AND D2_LOJA        = F2_LOJA "  
		cQuery += " AND F4_CODIGO      = D2_TES "   
		cQuery += " AND F4.F4_CALCLIT  = 'S' "  
		cQuery += " GROUP BY F2.F2_VEND1 "
		cQuery += " ORDER BY F2.F2_VEND1 "
	
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),'TRB',.F.,.F.)
		
		Do While !Eof()
		   _vend:= TRB->F2_VEND1
			For i:=1 to len(aVend)
				if aVend[i][1] == _vend
					aVend[i][5] := TRB->VALOR
				Endif
			Next		
			DbSelectArea("TRB")
			DbSkip()			
		EndDo
		
		DbSelectArea("TRB")
		DBCloseARea()
		
		 _sQuery := " SELECT A1_VEND, SUM(D1.D1_TOTAL) AS VLRDEV "
		 _sQuery += "   FROM "+RetSqlName("SD1")+" D1, "
		 _sQuery += "        "+RetSqlName("SB1")+" B1, "
		 _sQuery += "        "+RetSqlName("SA1")+" A1 " 
		 _sQuery += "  WHERE D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
		 _sQuery += "    AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
		 _sQuery += "    AND A1.A1_FILIAL  = '"+XFILIAL("SA1")+"' "
		 _sQuery += "    AND D1.D_E_L_E_T_ = '' "
		 _sQuery += "    AND A1.D_E_L_E_T_ = '' "
		 _sQuery += "    AND B1.D_E_L_E_T_ = '' "  
		 _sQuery += "    AND D1.D1_FORNECE = A1.A1_COD "
		 _sQuery += "    AND D1.D1_LOJA    = A1.A1_LOJA " 
		 _sQuery += "    AND D1.D1_TIPO    = 'D' "
		 _sQuery += "    AND D1.D1_CF      IN ('1411','1949') "
		 _sQuery += "    AND D1.D1_COD     = B1.B1_COD "
		 _sQuery += "    AND D1.D1_LOCAL   = '01' "
		 _sQuery += "    AND A1.A1_VEND    BETWEEN '" +MV_PAR05+ "' AND '" + MV_PAR06 + "'"
		 _sQuery += "    AND D1.D1_DATORI BETWEEN '" + DTOS(MV_PAR13) + "' AND '" + DTOS(MV_PAR14) + "'"
		 _sQuery += " GROUP BY A1.A1_VEND "
		 _sQuery += " ORDER BY A1.A1_VEND "
		 
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),'TRC',.F.,.F.)	
		
		Do While !Eof()
		   _vend:= TRC->A1_VEND
			For i:=1 to len(aVend)
				if aVend[i][1] == _vend
					aVend[i][5] := aVend[i][5] - TRC->VLRDEV
				Endif
			Next		
			DbSelectArea("TRC")
			DbSkip()			
		EndDo
		
		DbSelectArea("TRC")
		DBCloseARea()
			
		_vendedor := ""
		_fatura := 0
		// IMPRESSÃO DE TABELA DE MOTIVOS ************
		
		oSection2:Init()
		oSection2:Cell("COLUNA1"):Hide()
		oSection2:Cell("COLUNA2"):Hide()
		oSection2:Cell("COLUNA3"):Hide()
		oSection2:Cell("COLUNA4"):Hide()
		oSection2:Cell("COLUNA5"):Hide()
		oSection2:Cell("COLUNA6"):Hide()
		oSection2:Cell("COLUNA7"):Hide()
		oSection2:Cell("COLUNA8"):Hide()
		oSection2:Cell("COLUNA9"):Hide()
		oSection2:Cell("COLUNA10"):Hide()
		oSection2:Cell("COLUNA11"):Hide()
		oSection2:Cell("COLUNA12"):Hide()		
		
		oSection2:Cell("COLUNA1"):Disable()
		oSection2:Cell("COLUNA2"):Disable()
		oSection2:Cell("COLUNA3"):Disable()
		oSection2:Cell("COLUNA4"):Disable()
		oSection2:Cell("COLUNA5"):Disable()
		oSection2:Cell("COLUNA6"):Disable()'
		oSection2:Cell("COLUNA7"):Disable()
		oSection2:Cell("COLUNA8"):Disable()
		oSection2:Cell("COLUNA9"):Disable()
		oSection2:Cell("COLUNA10"):Disable()
		oSection2:Cell("COLUNA11"):Disable()
		oSection2:Cell("COLUNA12"):Disable()		
	
		
		ASORT(aVend, , , { | x,y | x[1] < y[1] } )
		
		_nQuant := 0
		_nValor := 0
		_vFat:= ""
		if Len(aVend)>0
			_vendedor:= aVend[1][1]
			_fatura	:= aVend[1][5]	
		endif
		
		//Descobre quais serão os cabeçalhos do relatório
		aCabec := {}
		For nx:=1 to len (aVend)
			nPos := ascan(aCabec , Capital("Valor " + aVend[nx][2]) )
			if nPos == 0
				Aadd(aCabec, Capital("Valor " + aVend[nx][2]) )
			Endif
			nPos := ascan(aCabec , Capital("% " + aVend[nx][2]) )
			if nPos == 0
				Aadd(aCabec, Capital("% " + aVend[nx][2]) )
			Endif
		Next
		
		//seta cabeçalhos na seção
		aLinha  := {}
		aLinTmp := {}
		aLinTot := {}
		aLinCab2:= {}
		
		For b := 1 to Len(aCabec)
			oSection2:Cell("COLUNA"+alltrim(str(b))):Enable()
			oSection2:Cell("COLUNA"+alltrim(str(b))):Show()
						
			if MOD(b,2)== 0 //par , segunda coluna de valor
				oSection2:Cell("COLUNA"+alltrim(str(b))):SetBorder(4,1,,.T.)
				oSection2:Cell("COLUNA"+alltrim(str(b))):SetBorder(4,1,,)
			Endif
			
			
			//separa 
			if Len(aCabec[b]) > 10 
				_cTitulo := " "+substr(aCabec[b],1,Len(aCabec[b])/2) + chr(13) + chr(10)+ substr(aCabec[b],(Len(aCabec[b])/2)+1,Len(aCabec[b]))
			Else
				_cTitulo := " "+aCabec[b]
			Endif
			
			oSection2:Cell("COLUNA"+alltrim(str(b))):SetTitle(_cTitulo)
			
			aadd(aLinha  ,0)
			aadd(aLinTot ,0)
			
		Next		
		aLinTmp := aClone(aLinha)
		
		//imprime linha com quant/valor
		aPrint := {}
		
		If Len(aVend) > 1
			_vendedor		:= aVend[1][1]// inicia sem vendedor para impressao
			_fatura			:= aVend[1][5]
		Endif
		
		_nColPTot := 0
		_nColVTot := 0
		
		_nTotPGer := 0
		_nTotTGer := 0
		_nTotFat	:=0
		//está ordenado por cidade
		For b := 1 to Len(aVend)
			
			if _vendedor <> aVend[b][1] //Trocou de cidade, vai imprimir
			  
				//seta cabeçalhos na seção
				aPrint := {}
				
				For z := 1 to 12 //numero de colunas
					if z <= len(aLinha)
						aadd(aPrint,aLinha[z])
					Else
						aadd(aPrint, 0)
					Endif
				Next
				
				aadd(aPrint, _nColVTot)// coluna de total
				aadd(aPrint, _nColPTot)// coluna de total
				
				oSection2:PrintLine()
				
				aLinha := aClone(aLinTmp) // restaura linha zerada depois de imprimir
				
				_nColPTot := 0
				_nColVTot := 0
			endif
			
			//acumula valor na coluna
			nPosCabV := ascan(aCabec , Capital("Valor "  + aVend[b][2])  )
			nPosCabP := ascan(aCabec , Capital("% " + aVend[b][2])  )
			
					
			_nValor := aVend[b][4]
			_nPerc := Round((_nValor/aVend[b][5])*100,2)
			
			aLinha[nPosCabP] += _nPerc
			aLinha[nPosCabV] += _nValor
			
			aLinTot[nPosCabP] += _nPerc
			aLinTot[nPosCabV] += _nValor
			
			_nColPTot += _nPerc
			_nColVTot += _nValor
		
			_nTotPGer += _nPerc
			_nTotTGer += _nValor
			
			
						
			if Len(aVend) == b
				_vendedor		:= aVend[b][1]
				_fatura			:= aVend[b][5]
				//seta cabeçalhos na seção
				aPrint := {}
				For z := 1 to 12 //numero de colunas
					if z <= len(aLinha)
						aadd(aPrint,aLinha[z])
					Else
						aadd(aPrint, 0)
					Endif
				Next
				
				aadd(aPrint, _nColVTot)// coluna de total
				aadd(aPrint, _nColPTot)// coluna de total
				
				oSection2:PrintLine()
				
				aLinha := aClone(aLinTmp) // restaura linha zerada depois de imprimir
				
				_nColPTot := 0
				_nColVTot := 0
		
			endif
			_vendedor		:= aVend[b][1]
			_fatura			:= aVend[b][5]
			
			if _vendedor<>_vFat
				_nTotFat:=_nTotFat + _fatura
				_vFat:=_vendedor
			endif
		Next
		
		//imprime ultima linha com totais
		
		oReport:SkipLine(1)
		oReport:FatLine()
		aPrint := {}
		_vendedor		:= "Totais"
		_fatura			:= _nTotFat
		For z := 1 to 12 //numero de colunas
			if z <= len(aLinTot)
				aadd(aPrint,aLinTot[z])
			Else
				aadd(aPrint, 0)
			Endif
		Next
		
		aadd(aPrint, _nTotTGer)
		//aadd(aPrint, _nTotPGer)
		aadd(aPrint, Round((_nTotTGer/_nTotFat) * 100, 5))
		
		oSection2:PrintLine()
		oSection2:Finish()
		
		
	Endif
	
Return

//---------------------- PERGUNTAS

Static Function _ValidPerg ()
	local _aRegsPerg := {}
	// código de indenização, cliente, vendedor, e Situação
	//        PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	AADD(_aRegsPerg,{01,"Cod. Indenização de ? ",	"S", 6, 0, "",   	"SZB", {},                           ""})
	AADD(_aRegsPerg,{02,"Cod. Indenização até ?",	"S", 6, 0, "",   	"SZB", {},                           ""})
	AADD(_aRegsPerg,{03,"Cliente de ?      	   ",	"S", 6, 0, "",   	"SA1", {},                           ""})
	AADD(_aRegsPerg,{04,"Cliente até ?         ",	"S", 6, 0, "",   	"SA1", {},                           ""})
	AADD(_aRegsPerg,{05,"Vendedor de ?    	   ",	"S", 6, 0, "",   	"SA3", {},                           ""})
	AADD(_aRegsPerg,{06,"Vendedor até ?        ",	"S", 6, 0, "",    	"SA3", {},                           ""})
	AADD(_aRegsPerg,{07,"Situação De?          ",	"S", 2, 0, "",    	"XV" , {},                           ""})
	AADD(_aRegsPerg,{08,"Situação Ate?         ",	"S", 2, 0, "",    	"XV" , {},                           ""})
	AADD(_aRegsPerg,{09,"Motivo de ?     	   ",	"C", 3, 0, "",   	"SZ4", {},                           ""})
	AADD(_aRegsPerg,{10,"Motivo até ?    	   ",	"C", 3, 0, "",   	"SZ4", {},                           ""})
	AADD(_aRegsPerg,{11,"Supervisor de ?  	   ",	"C", 6, 0, "",   	"SA3", {},                           ""})
	AADD(_aRegsPerg,{12,"Supervisor Ate ? 	   ",	"C", 6, 0, "",   	"SA3", {},                           ""})
	AADD(_aRegsPerg,{13,"Data De ?      	   ",	"D", 8, 0, "",   	"   ", {},                           ""})
	AADD(_aRegsPerg,{14,"Data Ate ?     	   ",	"D", 8, 0, "",   	"   ", {},                           ""})
	AADD(_aRegsPerg,{15,"Situação Espec. ?     ",	"C", 30, 0, "",   	"   ", {},"Separado por virgula.      "})
	U_ValPerg (cPerg, _aRegsPerg)
	
Return

