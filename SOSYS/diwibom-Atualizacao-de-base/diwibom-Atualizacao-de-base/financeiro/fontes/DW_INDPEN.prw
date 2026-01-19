#include "protheus.ch"
#include "report.ch"
#include "rwmake.ch"

// -------------------- FUNCAO PRINCIPAL
User Function DW_INDPEN
	
	cPerg   := "DW_INDPEN"
	_ValidPerg()
	
	Pergunte(cPerg,.F.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()
	
	Local oReport
	Local oBreak
	Local cTitulo:='Relatório de Indenizações Pendentes'
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	
	oReport := TReport():New("DW_INDPEN",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Este relatório trará informações das indenizações pendentes.")
	                     
	
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	//oReport:SetLandscape()
	oReport:ShowHeader()
	
	//SESSÃO 1 - vendedor
	
	oSection1 := TRSection():New(oReport,"Vendedor",{""})
		
	TRCell():New(oSection1,"CODVEND", 		" ","Código",	" "						,10,/*lPixel*/,{|| aVend[a, 1] },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"VENDEDOR", 		" ","Vendedor",	" "  					,60,/*lPixel*/,{|| aVend[a, 2] },"LEFT",,,,,,,,.T.)
	
	oBreak := TRBreak():New(oSection1,oSection1:Cell("CODVEND"),"Total Vendedor",.F.         ,     ,     .T.)
	//New(oParent  ,uBreak                   ,uTitle,lTotalInLine,cName,lPageBreak)
	oSection1:AddBreak(oBreak)
	//TRFunction():New(oSection1:Cell("CODVEND"),/* cID */,"SUM",oBreak,"Total Vendedor",/*cPicture*/,/*uFormula*/,/*lEndSection*/,.T./*lEndReport*/, .T. /*lEndPage*/)
	
	oSection1:SetTotalInLine(.F.)
	
	
	//SESSÃO 2 - Indenizações
	oSection2 := TRSection():New(oSection1,"Indenização",{""})
	oSection2:SetTotalInLine(.F.)
	
	TRCell():New(oSection2,"CODIND", 	" ","Cod.Ind.",	   			" "						,8,/*lPixel*/,{|| aInd[b, 1] 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"CODCLI", 	" ","Cod.Cli.",  	   		""						,8,/*lPixel*/,{|| aInd[b, 2] 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"CLIENTE", 	" ","Nome",  				" "						,20,/*lPixel*/,{|| aInd[b, 3] 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"DATA", 		" ","Data Criação",  				" "						,12,/*lPixel*/,{|| aInd[b, 5] 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"OBS", 		" ","Observação",  			" "						,25,/*lPixel*/,{|| aInd[b, 7] 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"DT_SITUA", 	" ","Dt. Situa",  			" "						,16,/*lPixel*/,{|| aInd[b, 10] 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"SITUACAO", 	" ","Situação",  			" "						,16,/*lPixel*/,{|| aInd[b, 9] 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"MOTIVO", 	" ","Motivo",  				" "						,20,/*lPixel*/,{|| aInd[b, 6] 	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"TOTAL", 	" ","Valor",  				"@E 999,999.99"	        ,13,/*lPixel*/,{|| aInd[b, 4] 	},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection2,"MUNICIPIO", " ","Mun..",	   			" "						,30,/*lPixel*/,{|| TRA->A1_MUN  },"LEFT",,,,,,,,.T.)
	
	TRFunction():New(oSection2:Cell("TOTAL"),/* cID */,"SUM",    ,"Total Motivo",,,,.F.,.F.)
	
	
	//SESSÃO 3 - Resumo Cidade
	//oSection3 := TRSection():New(oSection1,"Cidades X Motivos",{""})
	//oSection3:SetTotalInLine(.F.)
	
	//TRCell():New(oSection3,"CIDADE", 	" ","Cidade",	   			" "						,30,/*lPixel*/,{|| aCid[b, 1] 	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection3,"MOTIVO", 	" ","Motivo",	   			" "						,30,/*lPixel*/,{|| aCid[b, 2] 	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection3,"QUANT", 	" ","Quant.",  	   	     	"@E 999,999.99"	       	,10,/*lPixel*/,{|| aCid[b, 3] 	},"RIGHT",,,,,,,,.T.)
	//TRCell():New(oSection3,"TOTAL", 	" ","Total",    	   		"@E 999,999.99"	        ,10,/*lPixel*/,{|| aCid[b, 4] 	},"RIGHT",,,,,,,,.T.)
	
	//SESSÃO 4 - Resumo Motivos
	//oSection4 := TRSection():New(oSection1,"Totais Motivos",{""})
	//oSection4:SetTotalInLine(.F.)
	
	//TRCell():New(oSection4,"MOTIVO", 	" ","Motivo",	   			" "						,30,/*lPixel*/,{|| aMot[b, 1] 	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection4,"QUANT", 	" ","Quant.",  	   	     	""						,10,/*lPixel*/,{|| aMot[b, 2] 	},"RIGHT",,,,,,,,.T.)
	//TRCell():New(oSection4,"TOTAL", 	" ","Total",    	   		"@E 999,999.99"	       	,10,/*lPixel*/,{|| aMot[b, 3] 	},"RIGHT",,,,,,,,.T.)
	
	
	//SESSÃO 5 - tabela de motivos
	oSection5 := TRSection():New(oSection1,"Cidades X Motivos",{""})
	oSection5:SetTotalInLine(.F.)
	
	TRCell():New(oSection5,"CIDADE", 		" ","CIDADE",	   			" "			,20,/*lPixel*/,{|| _cidade		},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA1", 		" ","Coluna 1",	   		" "			,20,/*lPixel*/,{|| aPrint[1]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA2", 		" ","Coluna 2",  	   	" "	       	,20,/*lPixel*/,{|| aPrint[2]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA3", 	    " ","Coluna 3",			" "	        ,20,/*lPixel*/,{|| aPrint[3]    },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA4",     	" ","Coluna 4", 		" "	        ,20,/*lPixel*/,{|| aPrint[4]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA5",     	" ","Coluna 5", 		" "	        ,20,/*lPixel*/,{|| aPrint[5]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA6",     	" ","Coluna 6", 		" "	        ,20,/*lPixel*/,{|| aPrint[6]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA7",     	" ","Coluna 7", 		" "	        ,20,/*lPixel*/,{|| aPrint[7]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA8",     	" ","Coluna 8", 		" "	        ,20,/*lPixel*/,{|| aPrint[8]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA9",     	" ","Coluna 9", 		" "	        ,20,/*lPixel*/,{|| aPrint[9]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"COLUNA10",     	" ","Coluna 10", 		" "	        ,20,/*lPixel*/,{|| aPrint[10]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"TOTAL",     	" ","TOTAL CIDADE"    , " "	        ,20,/*lPixel*/,{|| aPrint[11]	},"LEFT",,,,,,,,.T.)
	
Return oReport


// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	
	
	Local aVend 	:= {}
	Local aInd 		:= {}
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(1):Section(1)
	//Local oSection3 := oReport:Section(1):Section(2)
	//Local oSection4 := oReport:Section(1):Section(3)
	Local oSection5 := oReport:Section(1):Section(2)
	
	oReport:SetTitle("Relatório de Indenizações Pendentes - Periodo de "+ Dtoc(mv_par13) +" até " + Dtoc(mv_par14))

	
	//SELECIONA OS BESN A SEREM CONSULTADOS
	cQuery := " SELECT DISTINCT SA1.A1_VEND,A3_NOME"
	cQuery += " FROM SZB010 SZB, SA1010 SA1, SA3010 SA3"
	cQuery += " WHERE SZB.D_E_L_E_T_ = ' '"
	cQuery += " AND SA1.D_E_L_E_T_ = ' '"
	cQuery += " AND SA3.D_E_L_E_T_ = ' '"
	cQuery += " AND ZB_SITUA BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"
	
	if !Empty(mv_par15)
		cQuery += " AND ZB_SITUA IN "+FORMATIN(alltrim(mv_par15), ",")
	Endif
	
	cQuery += " AND ZB_SITUA <> '15' " //20160114 - desconsidera canceladas
	
	cQuery += " AND SA1.A1_COD = SZB.ZB_CLIENTE"
	cQuery += " AND SA1.A1_LOJA = SZB.ZB_LOJA"
	cQuery += " AND SA1.A1_VEND = SA3.A3_COD "
	cQuery += " AND SA1.A1_VEND BETWEEN '" +MV_PAR05+ "' AND '" + MV_PAR06 + "'"
	cQuery += " AND SZB.ZB_CLIENTE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	cQuery += " AND SZB.ZB_CODIGO BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	//cQuery += " AND SZB.ZB_MOTIND BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"
	//20140807 - filtro por supervisor também
	cQuery += " AND SA3.A3_SUPER BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR12 + "'"
	cQuery += " AND SZB.ZB_DATA BETWEEN '" + DTOS(MV_PAR13) + "' AND '" + DTOS(MV_PAR14) + "'"
	
	cQuery += " ORDER BY SA1.A1_VEND, A3_NOME "
	VEND = U_Qry2Array(cQuery)
	
	oReport:SetMeter(Len(VEND))
	
	
	For a:=1 to LEN(VEND)
		
		AADD(aVEND, {VEND[a,1] ,VEND[a,2]})
		
		oSection1:Init()
		oSection1:SetHeaderSection(.T.)
			
		oReport:IncMeter()
			
		oSection1:Cell("CODVEND")	:SetBlock({|| aVEND[a, 1]})
		oSection1:Cell("VENDEDOR")	:SetBlock({|| aVEND[a, 2]})
		oSection1:PrintLine()
		
		//20170316 - incluida coluna com informação da data da alteraçao do status da indenizaçaõ (Tasbela ZZK)
		cQuery2 := " SELECT * , ( 
		cQuery2 += " 	select TOP 1 ZZK_DATA from "+RetSqlName("ZZK")+" ZZK " 
		cQuery2 += "	where ZZK.D_E_L_E_T_ = ''  "
		cQuery2 += "	and ZZK.ZZK_CODIGO = TABELA.ZC_CODIGO "
		cQuery2 += "	and ZZK.ZZK_STATUS = TABELA.ZB_SITUA "
		cQuery2 += "	order by ZZK_DATA DESC )  AS DATA_SITUA " //consulta data
		cQuery2 += " From "
		cQuery2 += " (SELECT A1_VEND,A3_NOME, ZC_CODIGO, ZC_CLIENTE, A1_MUN, ZB_NOMCLI, ZB_DATA,ZB_OBSERV, ZB_SITUA, ZC_MOTIND, SUM(ZC_TOTAL) AS TOTAL"
		cQuery2 += " FROM "+RetSqlName("SZB")+" SZB, "+RetSqlName("SA1")+" SA1, "+RetSqlName("SA3")+" SA3, "+RetSqlName("SZC")+" SZC "
		cQuery2 += " WHERE SZB.D_E_L_E_T_ = ' '"
		cQuery2 += " AND SA1.D_E_L_E_T_ = ' '"
		cQuery2 += " AND SA3.D_E_L_E_T_ = ' '"
		cQuery2 += " AND SZC.D_E_L_E_T_ = ' '"
		cQuery2 += " AND ZB_SITUA BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "'"
		if !Empty(mv_par15)
			cQuery2 += " AND ZB_SITUA IN "+FORMATIN(alltrim(mv_par15), ",")
		Endif
		cQuery2 += " AND ZB_SITUA <> '15' " //20160114 - desconsidera canceladas
		cQuery2 += " AND SA1.A1_COD = SZB.ZB_CLIENTE"
		cQuery2 += " AND SA1.A1_LOJA = SZB.ZB_LOJA"
		cQuery2 += " AND SA1.A1_VEND = SA3.A3_COD "
		cQuery2 += " AND SA1.A1_VEND = '"+aVEND[a, 1]+ "'"
		cQuery2 += " AND SZB.ZB_CLIENTE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "'"
		cQuery2 += " AND SZB.ZB_CODIGO BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "'"
		cQuery2 += " AND ZC_CODIGO = ZB_CODIGO "
		
		//Filtro por motivo 20140408
		cQuery2 += " AND SZC.ZC_MOTIND BETWEEN '" + MV_PAR09 + "' AND '" + MV_PAR10 + "'"
		
		//20140807
		cQuery2 += " AND SZB.ZB_DATA BETWEEN '" + DTOS(MV_PAR13) + "' AND '" + DTOS(MV_PAR14) + "'"
		
		cQuery2 += " GROUP BY A1_VEND,A3_NOME, ZC_CODIGO, ZC_CLIENTE, A1_MUN, ZB_NOMCLI, ZB_DATA,ZB_OBSERV, ZB_SITUA, ZC_MOTIND ) TABELA "
		cQuery2 += " ORDER BY A1_VEND, ZC_CODIGO, ZC_MOTIND, ZB_DATA "
		
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery2),'TRA',.F.,.F.)
		
		oSection2:Init()
		oSection2:SetHeaderSection(.T.)
		b:=0
		aInd:={}
		aMot := {}
		aCid := {}
		
		_CODIGO  := ''
		_CLIENTE := ''
		_NOMCLI  := ''
		_OBSERV  := ''
		_SITUA   := ''
		
		Do While !Eof()
			b:=b+1
			lHide := .F.
			
			nSituacao := POSICIONE("SX5",1,XFILIAL("SX5")+"XV"+TRA->ZB_SITUA, "X5_DESCRI")
			// DESCRIÇÃO DA SITUAÇÃO 1=Aguard. Impressao;2=Recolhe/Confere;3=Aguard.Laudo;4=Aguard.Liberacao;5=Nao Liberado;6=Liberado;7=Pag. Parcial;8=Pag. Total
			/*IF TRA->ZB_SITUA =='1'
				nSituacao:= 'Aguard.Impressão'
			elseif TRA->ZB_SITUA =='2'
				nSituacao:='Recolhe/Confere'
			elseif TRA->ZB_SITUA =='3'
				nSituacao:='Aguard.Laudo'
			elseif TRA->ZB_SITUA =='4'
				nSituacao:='Aguard. Liberação'
			elseif TRA->ZB_SITUA =='5'
				nSituacao:='Não Liberado'
			elseif TRA->ZB_SITUA =='6'
				nSituacao:='Liberado'
			elseif TRA->ZB_SITUA =='7'
				nSituacao:='Pag. Parcial'
			elseif TRA->ZB_SITUA =='8'
				nSituacao:='Pag. Total'
			else
				nSituacao:= ''
			endif */
		
		
		
		
		//BUSCA MOTIVO
		nMotivo:=ALLTRIM(POSICIONE("SZ4",1,xFilial("SZ4")+AllTrim(TRA->ZC_MOTIND),"Z4_DESCRI"))
		
		if Empty(nMotivo) //tenta achar nos antigos
			nMotivo:=ALLTRIM(POSICIONE("SZ4",1,"XX"+AllTrim(TRA->ZC_MOTIND),"Z4_DESCRI"))			//Motivo antigo
		Endif
		
		
		//20140807 - acumula cidades e motivos
		_nPos := ascan(aMot , { |x| x[1] == nMotivo } )
		If _nPos > 0
			//existe
			aMot[_nPos][2] += 1
			aMot[_nPos][3] += TRA->TOTAL
		else
			aadd(aMot, {nMotivo, 1,  TRA->TOTAL})
		Endif
		
		
		_nPos := ascan(aCid , { |y| y[1]+y[2] == TRA->A1_MUN+nMotivo } )
		If _nPos > 0
			//existe
			aCid[_nPos][3] += 1
			aCid[_nPos][4] += TRA->TOTAL
		else
			aadd(aCid, {TRA->A1_MUN, nMotivo, 1, TRA->TOTAL})
		Endif
		
		oSection2:Cell("CODIND")	:SetBlock({|| TRA->ZC_CODIGO })
		oSection2:Cell("CODCLI")	:SetBlock({|| TRA->ZC_CLIENTE })
		oSection2:Cell("CLIENTE")	:SetBlock({|| TRA->ZB_NOMCLI })
		oSection2:Cell("DATA")		:SetBlock({|| StoD(TRA->ZB_DATA)})
		oSection2:Cell("OBS")		:SetBlock({|| TRA->ZB_OBSERV })
		oSection2:Cell("DT_SITUA")	:SetBlock({|| STOD(TRA->DATA_SITUA)})
		oSection2:Cell("SITUACAO")	:SetBlock({|| nSituacao})
		oSection2:Cell("MOTIVO")	:SetBlock({|| nMotivo })
		oSection2:Cell("TOTAL")		:SetBlock({|| TRA->TOTAL })
		oSection2:Cell("MUNICIPIO")	:SetBlock({|| TRA->A1_MUN })
		
		
		If _CODIGO = TRA->ZC_CODIGO .and. _CLIENTE = TRA->ZC_CLIENTE .and. _NOMCLI = TRA->ZB_NOMCLI .and. _OBSERV = TRA->ZB_OBSERV .and. _SITUA = nSituacao
			lHide := .T.
		EndIf
		
		
		
		If ! lHide
			oSection2:Cell("CODIND")	:Show()
			oSection2:Cell("CODCLI")	:Show()
			oSection2:Cell("CLIENTE")	:Show()
			oSection2:Cell("DATA")		:Show()
			oSection2:Cell("OBS")		:Show()
			oSection2:Cell("DT_SITUA")	:Show()
			oSection2:Cell("SITUACAO")	:Show()
			oSection2:Cell("MOTIVO")	:Show()
			oSection2:Cell("TOTAL")		:Show()
			oSection2:Cell("MUNICIPIO")	:Show()
		Else
			oSection2:Cell("CODIND")	:Hide()
			oSection2:Cell("CODCLI")	:Hide()
			oSection2:Cell("CLIENTE")	:Hide()
			oSection2:Cell("DATA")		:Hide()
			oSection2:Cell("OBS")		:Hide()
			oSection2:Cell("DT_SITUA")	:Hide()
			oSection2:Cell("SITUACAO")	:Hide()
			oSection2:Cell("MOTIVO")	:Show()
			oSection2:Cell("MUNICIPIO")	:Show()
		EndIf
		
		oSection2:PrintLine()
		
		_CODIGO  := TRA->ZC_CODIGO
		_CLIENTE := TRA->ZC_CLIENTE
		_NOMCLI  := TRA->ZB_NOMCLI
		_OBSERV  := TRA->ZB_OBSERV
		_SITUA   := nSituacao
		
		DbSelectArea("TRA")
		DbSkip()
		
	EndDo
	
	oReport:SkipLine(2)
	
	DbSelectArea("TRA")
	DBCloseARea()
	oSection2:Finish()
	
	
	//imprime resumos.
	_cCidade := ""
	
	
	/*	lHide := .F.
	For b := 1 to Len(aCid)
		
		If _cCidade = aCid[b][1]
			lHide := .T.
		EndIf
		
		If ! lHide
			oSection3:Cell("CIDADE"):Show()
		Else
			oSection3:Cell("CIDADE"):Hide()
			lHide := .F.
		Endif
		oSection3:Init()
		//oSection3:PrintLine()
		
		_cCidade = aCid[b][1]
	Next
	oSection3:Finish()
	
	For b := 1 to Len(aMot)
		oSection4:Init()
		oSection4:PrintLine()
	Next
	oSection4:Finish() */
	
	
	
	//********* 13/08/2014 - IMPRESSÃO DE TABELA DE MOTIVOS ************
	
	oSection5:Init()
	oSection5:Cell("COLUNA1"):Hide()
	oSection5:Cell("COLUNA2"):Hide()
	oSection5:Cell("COLUNA3"):Hide()
	oSection5:Cell("COLUNA4"):Hide()
	oSection5:Cell("COLUNA5"):Hide()
	oSection5:Cell("COLUNA6"):Hide()
	oSection5:Cell("COLUNA7"):Hide()
	oSection5:Cell("COLUNA8"):Hide()
	oSection5:Cell("COLUNA9"):Hide()
	oSection5:Cell("COLUNA10"):Hide()
	
	oSection5:Cell("COLUNA1"):Disable()
	oSection5:Cell("COLUNA2"):Disable()
	oSection5:Cell("COLUNA3"):Disable()
	oSection5:Cell("COLUNA4"):Disable()
	oSection5:Cell("COLUNA5"):Disable()
	oSection5:Cell("COLUNA6"):Disable()'
	oSection5:Cell("COLUNA7"):Disable()
	oSection5:Cell("COLUNA8"):Disable()
	oSection5:Cell("COLUNA9"):Disable()
	oSection5:Cell("COLUNA10"):Disable()
	
	
	ASORT(aCid, , , { | x,y | x[1] > y[1] } )
	
	_nQuant := 0
	_nValor := 0
	
	if Len(aCid)>0
		_cidade:= aCid[1][1]
	endif
	
	//Descobre quais serão os cabeçalhos do relatório
	aCabec := {}
	For nx:=1 to len (aCid)
		nPos := ascan(aCabec , aCid[nx][2] )
		if nPos == 0
			Aadd(aCabec, aCid[nx][2] )
		Endif
	Next
	
	//seta cabeçalhos na seção
	aLinha  := {}
	aLinTmp := {}
	aLinTot := {}
	aLinCab2:= {}
	
	For b := 1 to Len(aCabec)
		oSection5:Cell("COLUNA"+alltrim(str(b))):Enable()
		oSection5:Cell("COLUNA"+alltrim(str(b))):Show()
		oSection5:Cell("COLUNA"+alltrim(str(b))):SetTitle(aCabec[b])
		aadd(aLinha  ,Transform(0 ,"@E 999.99") +"|"+Transform(0, "@E 999,999.99"))
		aadd(aLinTot  ,Transform(0 ,"@E 999.99") +"|"+Transform(0, "@E 999,999.99"))
		aadd(aLinCab2, "Quant.     Valor")
	Next
	
	aLinTmp := aClone(aLinha)
	
	//imprime linha com quant/valor
	_cidade		:= "       "
	aPrint := {}
	For z := 1 to 10 //numero de colunas
		if z <= len(aLinCab2)
			aadd(aPrint,aLinCab2[z])
		Else
			aadd(aPrint, "")
		Endif
	Next
	
	aadd(aPrint, "Quant.     Valor")
	
	oSection5:PrintLine()
	
	If Len(aCid) > 1
		_cidade		:= aCid[1][1]
	Endif
	_nColQTot := 0
	_nColTTot := 0
	_cTotalLin := Transform(0 ,"@E 999.99") +"|"+Transform(0, "@E 999,999.99")
	_cTotalGer := Transform(0 ,"@E 999.99") +"|"+Transform(0, "@E 999,999.99")
	
	//está ordenado por cidade
	For b := 1 to Len(aCid)
		
		if _cidade <> aCid[b][1] //Trocou de cidade, vai imprimir
			
			
			//seta cabeçalhos na seção
			aPrint := {}
			For z := 1 to 10 //numero de colunas
				if z <= len(aLinha)
					aadd(aPrint,aLinha[z])
				Else
					aadd(aPrint, "")
				Endif
			Next
			
			aadd(aPrint, _cTotalLin)// coluna de total
			
			oSection5:PrintLine()
			
			aLinha := aClone(aLinTmp) // restaura linha zerada depois de imprimir
			
			_cTotalLin := Transform(0 ,"@E 999.99") +"|"+Transform(0, "@E 999,999.99")
		endif
		
		//acumula valor na coluna
		nPosCab := ascan(aCabec , aCid[b][2]  )
		
		_aTemp := RetVal(aLinha[nPosCab])
		
		_nQuant :=  _aTemp[1]
		_nValor :=  _aTemp[2]
		
		_nQuant += aCid[b][3]
		_nValor += aCid[b][4]
		
		aLinha[nPosCab] := Transform(_nQuant ,"@E 999.99") +"|"+Transform(_nValor, "@E 999,999.99")
		
		//acumula nos totais
		_aTemp := RetVal(aLinTot[nPosCab])
		
		_nQuaTot :=  _aTemp[1]
		_nValTot :=  _aTemp[2]
		
		_nQuaTot += aCid[b][3]
		_nValTot += aCid[b][4]
		
		aLinTot[nPosCab]  := Transform(_nQuaTot ,"@E 999.99") +"|"+Transform(_nValTot, "@E 999,999.99")
		
		
		//acumula nos totais da linha
		_aTemp := RetVal(_cTotalLin)
		
		_nColQTot :=  _aTemp[1]
		_nColTTot :=  _aTemp[2]
		
		_nColQTot += aCid[b][3]
		_nColTTot += aCid[b][4]
		
		_cTotalLin  := Transform(_nColQTot ,"@E 999.99") +"|"+Transform(_nColTTot, "@E 999,999.99")
		
		//acumula nos totais geral
		_aTemp := RetVal(_cTotalGer)
		
		_nColQTot :=  _aTemp[1]
		_nColTTot :=  _aTemp[2]
		
		_nColQTot += aCid[b][3]
		_nColTTot += aCid[b][4]
		
		_cTotalGer  := Transform(_nColQTot ,"@E 999.99") +"|"+Transform(_nColTTot, "@E 999,999.99")
		
		
		
		if Len(aCid) == b
			_cidade		:= aCid[b][1]
			//seta cabeçalhos na seção
			aPrint := {}
			For z := 1 to 10 //numero de colunas
				if z <= len(aLinha)
					aadd(aPrint,aLinha[z])
				Else
					aadd(aPrint, "")
				Endif
			Next
			
			aadd(aPrint, _cTotalLin)// coluna de total
			
			oSection5:PrintLine()
			
			aLinha := aClone(aLinTmp) // restaura linha zerada depois de imprimir
			
			_cTotalLin := Transform(0 ,"@E 999.99") +"|"+Transform(0, "@E 999,999.99")
		endif
		_cidade		:= aCid[b][1]
		
	Next
	
	//imprime ultima linha com totais
	
	oReport:SkipLine(1)
	oReport:FatLine()
	aPrint := {}
	_cidade		:= "Totais"
	For z := 1 to 10 //numero de colunas
		if z <= len(aLinTot)
			aadd(aPrint,aLinTot[z])
		Else
			aadd(aPrint, "")
		Endif
	Next
	
	aadd(aPrint, _cTotalGer)
	oSection5:PrintLine()
	oSection5:Finish()
	
Next

/*For b := 1 to Len(aCid)

if _cidade <> aCid[b][1] //Trocou de cidade, vai imprimir
	
	_validade		:= PADL( _vQnt , 6 , ' ' ) + PADL( _vVal , 10 , ' ' )
	_avariado		:= PADL( _aQnt , 6 , ' ' ) + PADL( _aVal , 10 , ' ' )
	_conservadora	:= PADL( _cQnt , 6 , ' ' ) + PADL( _cVal , 10 , ' ' )
	_fabricacao		:= PADL( _fQnt , 6 , ' ' ) + PADL( _fVal , 10 , ' ' )
	
	oSection5:Cell("CIDADE")		:SetBlock({|| _cidade })
	oSection5:Cell("COLUNA"+str(nx)):SetBlock({|| atotais[nx] })
	oSection5:Cell("VALIDADE")		:SetBlock({|| _validade })
	oSection5:Cell("AVARIADO")		:SetBlock({|| _avariado })
	oSection5:Cell("CONSERVADORA")	:SetBlock({|| _conservadora })
	oSection5:Cell("FABRICACAO")	:SetBlock({|| _fabricacao  })
	oSection5:PrintLine()
	_cQnt:= 0
	_cVal:= 0
	_aQnt:= 0
	_aVal:= 0
	_fQnt:= 0
	_fVal:= 0
	_vQnt:= 0
	_vVal:= 0
endif



if allTrim(aCid[b][2]) == "DEFEITO DA CONSERVADORA"
	_cQnt:= aCid[b][3]
	_cVal:= aCid[b][4]
elseif allTrim(aCid[b][2]) == "PRODUTO AVARIADO"
	_aQnt:= aCid[b][3]
	_aVal:= aCid[b][4]
elseif allTrim(aCid[b][2]) == "DEFEITO DE FABRICACAO"
	_fQnt:= aCid[b][3]
	_fVal:= aCid[b][4]
elseif allTrim(aCid[b][2]) == "PRAZO DE VALIDADE VENCIDO"
	_vQnt:= aCid[b][3]
	_vVal:= aCid[b][4]
endif

if Len(aCid) == b
	_validade		:= PADL( _vQnt , 6 , ' ' ) + PADL( _vVal , 10 , ' ' )
	_avariado		:= PADL( _aQnt , 6 , ' ' ) + PADL( _aVal , 10 , ' ' )
	_conservadora	:= PADL( _cQnt , 6 , ' ' ) + PADL( _cVal , 10 , ' ' )
	_fabricacao		:= PADL( _fQnt , 6 , ' ' ) + PADL( _fVal , 10 , ' ' )
	
	oSection5:Cell("CIDADE")		:SetBlock({|| aCid[b][1] })
	oSection5:Cell("VALIDADE")		:SetBlock({|| _validade })
	oSection5:Cell("AVARIADO")		:SetBlock({|| _avariado })
	oSection5:Cell("CONSERVADORA")	:SetBlock({|| _conservadora })
	oSection5:Cell("FABRICACAO")	:SetBlock({|| _fabricacao  })
	oSection5:PrintLine()
	
endif
_cidade		:= aCid[b][1]

Next
oSection5:Finish()

Next
*/


oSection1:Finish()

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


static function RetVal(cString)
	
	
	local _aRet := {}
	
	If !Empty(cString)
		
		_aTemp := STRTOKARR(cString,"|")
		
		_aTemp[1]:= StrTran(_aTemp[1],".")
		_aTemp[1]:= StrTran(_aTemp[1],",",".")
		aadd(_aRet, Val( _aTemp[1]))
		
		
		_aTemp[2]:= StrTran(_aTemp[2],".")
		_aTemp[2]:= StrTran(_aTemp[2],",",".")
		aadd(_aRet, Val( _aTemp[2]))
		
	Endif
	
Return _aRet