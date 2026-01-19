//+--------------------------------------------------------------------+
//| Relatorio que exibe resultados de pesquisas     | Data | 11.09.2014 |
//| Modelo que exibe uma rota por página com seus respectivos clientes
//| Totaliza pelas pergntas selecionadas e mostra se o cliente está
//| enquadrado no modelo de Loja Perfeita.
//+--------------------------------------------------------------------+

#include "protheus.ch"
#include "report.ch"
#include "rwmake.ch"

// -------------------- FUNCAO PRINCIPAL
User Function DW_RELPQ2
	cPerg   := "DW_RELPQ2"
	_ValidPerg()
	Pergunte(cPerg,.T.)
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()
	
	Local oReport
	Local oBreak
	Local cTitulo := 'Relatório de Resultados de Pesquisa - Modelo 2'
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	
	//Sinteticos
	Local oSection5
	Local oSection6
	
	oReport := TReport():New("DW_RELPQ2",cTitulo,cPerg,{|oReport| PrintReport(oReport)},cTitulo)
	oReport:SetTotalInLine(.F.)
	//oReport:SetPortrait()
	oReport:SetLandscape()
	//oReport:lHeaderVisible := .T.
	//oReport:lOnPageBreak := .T.
	
	//------------------------- SESSÃO 1 - ROTA VENDEDOR
	
	oSection1 := TRSection():New(oReport,"Vendedor",{""},,,,,,,.T.,,,,,,,,,,,,)
	//New(oParent,cTitle,uTable,aOrder,lLoadCells,lLoadOrder,uTotalText,lTotalInLine,lHeaderPage,lHeaderBreak,lPageBreak,lLineBreak,nLeftMargin,lLineStyle,nColSpace,lAutoSize,cCharSeparator,nLinesBefore,nCols,nClrBack,nClrFore,nPercentage)
	oSection1:SetTotalInLine(.F.)
	
	
	TRCell():New(oSection1,"A3_COD", 		" ","Rota",	" "							,10,/*lPixel*/,{||      },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"A3_DESC",		" ","Vendedor",	" "  					,45,/*lPixel*/,{||      },"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection1,"1_DES", 		" ","Nome",	" "  					,50,/*lPixel*/,{||      },"LEFT",,,,,,,,.T.)
	
	oBreak := TRBreak():New(oSection1,oSection1:Cell("A3_COD"),"Totais",.F.         ,     ,     .T.)
	//                  New(oParent  ,uBreak                   ,uTitle,lTotalInLine,cName,lPageBreak)
	oSection1:AddBreak(oBreak)
	//TRFunction():New(oSection1:Cell("CODVEND"),/* cID */,"SUM",oBreak,"Total Vendedor",/*cPicture*/,/*uFormula*/,/*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)
	
	//------------------------- SESSÃO 2 - PEQUISA OU CLIENTE
	oSection2 := TRSection():New(oSection1,"Respostas",{""},,,,,,,.T.,,,,,,,,,,,,)
	oSection2:SetTotalInLine(.F.)
	oSection2:SetLeftMargin(3)
	//oSection2:lHeaderVisible := .T.
	//oSection2:lOnPageBreak := .T.
	
	TRCell():New(oSection2,"DT_PESQ", 	" ","Dt.Pes.",  	   		" "				    ,10,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COD_CLI", 	" ","Cod.Cli.",  	   		" "				    ,10,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"CLIENTE", 	" ","Cliente",  	   		" "					,30,/*lPixel*/,{||  	},"LEFT",.T.,,,,,,,.T.)
	
	aPerg := { " "," "," "," "," "," "," "," "," "," "}
	
	_nY := 1
	dbSelectArea("ZZF")
	dbSetOrder(1)
	dbgotop()
	//If dbSeek(xFilial("ZZF")+MV_PAR03)
	While !  EOF() .and. _nY <= 10
		If xFilial("ZZF") = ZZF->ZZF_FILIAL .and. ZZF->ZZF_COD >= MV_PAR04 .and. ZZF->ZZF_COD <= MV_PAR05
			//	AAdd(aPerg,ZZF->ZZF_COD)
			dbSelectArea("ZZG")
			dbSetOrder(1)
			dbSeek(xFilial("ZZG")+MV_PAR03+ZZF->ZZF_COD)
			if found()
				aPerg[_nY] := ZZF->ZZF_COD
				
				_nY ++
			EndIf
		EndIf
		dbSelectArea("ZZF")
		dbSkip()
	EndDo
	
	TRCell():New(oSection2,"COLUNA1", 	" " ,"Per.: "+aPerg[1]," "		,15   ,/*lPixel*/,{|| _aConteu[1]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA2", 	" " ,"Per.: "+aPerg[2]," "		,15   ,/*lPixel*/,{|| _aConteu[2]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA3", 	" " ,"Per.: "+aPerg[3]," "		,15   ,/*lPixel*/,{|| _aConteu[3]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA4", 	" " ,"Per.: "+aPerg[4]," "		,15   ,/*lPixel*/,{|| _aConteu[4]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA5", 	" " ,"Per.: "+aPerg[5]," "		,15   ,/*lPixel*/,{|| _aConteu[5]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA6", 	" " ,"Per.: "+aPerg[6]," "		,15   ,/*lPixel*/,{|| _aConteu[6]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA7", 	" " ,"Per.: "+aPerg[7]," "		,15   ,/*lPixel*/,{|| _aConteu[7]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA8", 	" " ,"Per.: "+aPerg[8]," "		,15   ,/*lPixel*/,{|| _aConteu[8]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA9", 	" " ,"Per.: "+aPerg[9]," "		,15   ,/*lPixel*/,{|| _aConteu[9]  	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"COLUNA10", 	" " ,"Per.: "+aPerg[10]," "	    ,15   ,/*lPixel*/,{|| _aConteu[10] 	},"LEFT",.T.        ,            ,         ,         ,         ,        ,        ,.F.)
	TRCell():New(oSection2,"LOJ_PERF", 	" ","Loja Perf.?",  	   		" "				,11,/*lPixel*/,{|| IIF(_lLojPerf,"Sim","Não")   },"LEFT",,,,,,,,.T.)
	
	
	//------------------------- SESSÃO 3 - TOTALIZADOR de perguntas
	oSection3 := TRSection():New(oSection2,"Totalizador",{""},,,,,,,.T.,,,,,,,,,,,,)
	oSection3:SetTotalInLine(.F.)
	oSection3:SetLeftMargin(6)
	
	TRCell():New(oSection3,"COD"   , 	" ","Cod.Perg.",	" "					       ,10 ,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection3,"DES"   , 	" ","Pergunta" ,	" "						   ,60 ,/*lPixel*/,{||  	},"LEFT",.T.,,,,,,,.T.)
	TRCell():New(oSection3,"TOTAL" , 	" ","Total"    ,	"@E 999,999,999"		   ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection3,"PERC" , 	" ","Perc"     ,	"@Z 999.99%"			   ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	
	
	
	//------------------------- SESSÃO 4 - TOTALIZADOR DA ROTA
	oSection4 := TRSection():New(oSection2,"Totalizador",{""},,,,,,,.T.,,,,,,,,,,,,)
	oSection4:SetTotalInLine(.T.)
	oSection4:SetLeftMargin(6)
	
	TRCell():New(oSection4,"ROTA"       , 	" ","Rota"          ,	" "					       ,10 ,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection4,"SIM"        , 	" ","Loja Perfeita" ,	" "						   ,15 ,/*lPixel*/,{||  	},"LEFT",.T.,,,,,,,.T.)
	TRCell():New(oSection4,"PER_SIM"    , 	" ","Perc"          ,	"@E 999.99%"			   ,10 ,/*lPixel*/,{||  	},"LEFT",.T.,,,,,,,.T.)
	TRCell():New(oSection4,"NAO"        , 	" ","Nao"           ,	" "				           ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection4,"PER_NAO"    , 	" ","Perc"          ,	"@E 999.99%"	           ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection4,"TOTAL"      ,  	" ","Total"         ,	" "          			   ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	
	
	//-----------------------------sinteticos
	
	
	//------------------------- SESSÃO 5 - TOTALIZADOR de perguntas
	oSection5 := TRSection():New(oReport,"Totalizador",{""},,,,,,,.T.,,,,,,,,,,,,)
	oSection5:SetTotalInLine(.F.)
	oSection5:SetLeftMargin(6)
	
	TRCell():New(oSection5,"COD"   , 	" ","Cod.Perg.",	" "					       ,10 ,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection5,"DES"   , 	" ","Pergunta" ,	" "						   ,60 ,/*lPixel*/,{||  	},"LEFT",.T.,,,,,,,.T.)
	TRCell():New(oSection5,"TOTAL" , 	" ","Total"    ,	"@E 999,999,999"		   ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection5,"PERC" , 	" ","Perc"     ,	"@Z 999.99%"			   ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	
	
	
	//------------------------- SESSÃO 6 - TOTALIZADOR DA ROTA
	oSection6 := TRSection():New(oReport,"Totalizador",{""},,,,,,,.T.,,,,,,,,,,,,)
	oSection6:SetTotalInLine(.T.)
	oSection6:SetLeftMargin(6)
	
	TRCell():New(oSection6,"ROTA"       , 	" ","Rota"          ,	" "					       ,10 ,/*lPixel*/,{||  	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection6,"SIM"        , 	" ","Loja Perfeita" ,	" "						   ,15 ,/*lPixel*/,{||  	},"LEFT",.T.,,,,,,,.T.)
	TRCell():New(oSection6,"PER_SIM"    , 	" ","Perc"          ,	"@E 999.99%"			   ,10 ,/*lPixel*/,{||  	},"LEFT",.T.,,,,,,,.T.)
	TRCell():New(oSection6,"NAO"        , 	" ","Nao"           ,	" "				           ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection6,"PER_NAO"    , 	" ","Perc"          ,	"@E 999.99%"	           ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	TRCell():New(oSection6,"TOTAL"      ,  	" ","Total"         ,	" "          			   ,10 ,/*lPixel*/,{|| 		},"RIGHT",,"RIGHT",,,,,,.T.)
	
	
	
Return oReport


// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	
	Local _cQuery := ""
	Local cTitulo := ""
	
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	
	
	If mv_par10 = 1
		oSection1 := oReport:Section(1)
		oSection2 := oReport:Section(1):Section(1)
		oSection3 := oReport:Section(1):Section(1):Section(1)
		oSection4 := oReport:Section(1):Section(1):Section(2)
	Else
		oSection1 := oReport:Section(1)
		oSection2 := oReport:Section(1):Section(1)
		oSection3 := oReport:Section(2) // busca a  seção definida como 5 no inicio
		oSection4 := oReport:Section(3) // busca a  seção definida como 6 no inicio
	Endif
	
	
	_aTot := {}
	_aTotPe := {}
	_aTotCli := {}
	//	oSection1:SetHeaderPage(.F.)
	
	//	oSection1:SetHeaderSection(.F.)
	
	aPerg := { " "," "," "," "," "," "," "," "," "," "}
	
	_nY := 1
	dbSelectArea("ZZF")
	dbSetOrder(1)
	dbgotop()
	//If dbSeek(xFilial("ZZF")+MV_PAR03)
	While !  EOF() .and. _nY <= 10
		If xFilial("ZZF") = ZZF->ZZF_FILIAL .and. ZZF->ZZF_COD >= MV_PAR04 .and. ZZF->ZZF_COD <= MV_PAR05
			//	AAdd(aPerg,ZZF->ZZF_COD)
			dbSelectArea("ZZG")
			dbSetOrder(1)
			dbSeek(xFilial("ZZG")+MV_PAR03+ZZF->ZZF_COD)
			if found()
				aPerg[_nY] := ZZF->ZZF_COD
				
				_nY ++
			EndIf
		EndIf
		dbSelectArea("ZZF")
		dbSkip()
	EndDo
	
	
	DbSelectArea("ZZD")
	ZZD->(DbSetOrder(1))
	DbSeek(xFilial("ZZD")+mv_par03)
	oReport:SetTitle(Alltrim(ZZD->ZZD_DESC) + " | Validade: " + DTOC(ZZD->ZZD_DTINI) + " - " + DTOC(ZZD->ZZD_DTFIM) +;
		"|  Periodo de : " + DTOC(mv_par01) + " até " + DTOC(mv_par02) )
	
	
	//-- SELECT DAS ROTAS
	_cQuery := " SELECT DISTINCT(A1_VEND) "
	_cQuery += " FROM "+RetSQLName("ZZJ")+ " ZZJ, "+RetSQLName("SA1")+" SA1"
	_cQuery += " WHERE ZZJ.D_E_L_E_T_ = '' AND ZZJ_FILIAL = '"+xFilial("ZZJ")+"' "
	_cQuery += " AND SUBSTRING(ZZJ_CODCLI,1,6) = A1_COD "
	_cQuery += " AND SUBSTRING(ZZJ_CODCLI,7,2) = A1_LOJA "
	_cQuery += " AND ZZJ_CDPESQ = '"+MV_PAR03+"' "
	_cQuery += " AND ZZJ_CDPERG BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' "
	_cQuery += " AND ZZJ_DTPESQ BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"' "
	if Empty(mv_par08)
		_cQuery += " AND A1_VEND BETWEEN '"+MV_PAR06+"' AND '"+MV_PAR07+"' "
	Else
		_cQuery += " AND A1_VEND IN (Select A3_COD
		_cQuery += " 				from "+RetSqlName("SA3")+" SA3
		_cQuery += "                where  SA3.D_E_L_E_T_= ''
		_cQuery += "                and A3_SUPER BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR09+"' ) "
	Endif
	
	_cQuery += " GROUP BY A1_VEND "
	_cQuery += " ORDER BY A1_VEND "
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_cQuery),"ROT",.F.,.F.)
	
	dbSelectArea("ROT")
	dbGoTop()
	oReport:SetMeter(ROT->(RecCount()))
	
	if mv_par10 == 1
		oSection1:Init()
	Else
		oSection1:Disable()
	Endif
	//oSection1:SetHeaderSection(.F.)
	
	
	While ! EOF()
		// SEÇÃO 1 ROTAS
		//oReport:SkipLine()
		//oSection1:PrintHeader(.F.,.F.)
		//oReport:FatLine()
		if mv_par10 == 1
			oSection1:Cell("A3_COD")	:SetBlock({|| ROT->A1_VEND })
			oSection1:Cell("A3_DESC")	:SetBlock({|| ALLTRIM(Posicione("SA3",1,xFilial("SA3")+ROT->A1_VEND,"A3_NOME")) })
			oSection1:PrintLine()
		Endif
		// SEÇÃO 2
		// SELECT
		_cQuery := " SELECT DISTINCT ZZJ_DTPESQ, ZZJ_CODCLI  "
		_cQuery += " FROM "+RetSQLName("ZZJ")+ " ZZJ, "+RetSQLName("SA1")+" SA1"
		_cQuery += " WHERE ZZJ.D_E_L_E_T_ = ''
		_cQuery += " AND SUBSTRING(ZZJ_CODCLI,1,6) = A1_COD
		_cQuery += " AND SUBSTRING(ZZJ_CODCLI,7,2) = A1_LOJA
		_cQuery += " AND ZZJ_CDPESQ = '"+MV_PAR03+"' "
		_cQuery += " AND ZZJ_CDPERG BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' "
		_cQuery += " AND ZZJ_DTPESQ BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'
		_cQuery += " AND A1_VEND = '"+ROT->A1_VEND+"' "
		_cQuery += " GROUP BY ZZJ_CODCLI, ZZJ_DTPESQ  "
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_cQuery),"CLI",.F.,.F.)
		dbSelectArea("CLI")
		dbGoTop()
		
		_nLojPerf := 0
		_nNao := 0
		_nSim := 0
		
		if mv_par10 == 1
			_aTot := {}
			_aTotPe := {}
			_aTotCli := {}
			
			
			oReport:SkipLine()
			oSection2:Init()
			
			//	oSection2:SetHeaderSection(.F.)
			// OCULTA E DESABILITA TODAS AS COLUNAS
			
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
			
			oSection2:Cell("COLUNA1" ):Disable()
			oSection2:Cell("COLUNA2" ):Disable()
			oSection2:Cell("COLUNA3" ):Disable()
			oSection2:Cell("COLUNA4" ):Disable()
			oSection2:Cell("COLUNA5" ):Disable()
			oSection2:Cell("COLUNA6" ):Disable()
			oSection2:Cell("COLUNA7" ):Disable()
			oSection2:Cell("COLUNA8" ):Disable()
			oSection2:Cell("COLUNA9" ):Disable()
			oSection2:Cell("COLUNA10" ):Disable()
			
			
			// HABILITA APENAS AS COLUNAS COM INFORMAÇÂO
			For _nN := 1 to Len(aPerg)
				if _nN <= 10
					oSection2:Cell("COLUNA"+alltrim(str(_nN)) ):Enable()
					oSection2:Cell("COLUNA"+alltrim(str(_nN)) ):Show()
				EndIf
			Next
		Else
			oSection2:Disable()
		Endif
		
		While ! EOF()
			
			_dDataPesq := CTOD("")
			if mv_par10 == 1
				
				oSection2:Cell("DT_PESQ")	:SetBlock({|| _dDataPesq })
				oSection2:Cell("COD_CLI")	:SetBlock({|| SubStr(CLI->ZZJ_CODCLI,1,6)+' '+SubStr(CLI->ZZJ_CODCLI,7,2) })
				oSection2:Cell("CLIENTE")	:SetBlock({|| ALLTRIM(Posicione("SA1",1,xFilial("SA1")+SubStr(CLI->ZZJ_CODCLI,1,6)+SubStr(CLI->ZZJ_CODCLI,7,2),"A1_NOME")) })
				
			Endif
			//SELECT DAS RESPOSTAS
			_cQuery := " SELECT DISTINCT ZZJ_DTPESQ, ZZJ_CDPERG, ZZJ_CDPESQ, ZZJ_CDRESP, ZZJ_CODCLI, ZZJ_OBSRES "
			_cQuery += " FROM "+RetSQLName("ZZJ")+ " ZZJ, "+RetSQLName("SA1")+" SA1"
			_cQuery += " WHERE ZZJ.D_E_L_E_T_ = ''
			_cQuery += " AND SUBSTRING(ZZJ_CODCLI,1,6) = A1_COD
			_cQuery += " AND SUBSTRING(ZZJ_CODCLI,7,2) = A1_LOJA
			_cQuery += " AND ZZJ_CDPESQ = '"+MV_PAR03+"' "
			_cQuery += " AND ZZJ_DTPESQ = '"+CLI->ZZJ_DTPESQ+"' "
			_cQuery += " AND ZZJ_CDPERG BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR05+"' "
			_cQuery += " AND A1_VEND = '"+ROT->A1_VEND+"' "
			_cQuery += " AND ZZJ_CODCLI = '"+CLI->ZZJ_CODCLI+"' "
			_cQuery += " ORDER BY ZZJ_DTPESQ, ZZJ_CODCLI, ZZJ_CDPERG	"
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_cQuery),"RES",.F.,.F.)
			dbSelectArea("RES")
			dbGoTop()
			
			
			_dDataPesq := STOD(RES->ZZJ_DTPESQ)
			
			
			_n := 1
			_lLojPerf := .T.
			_aConteu := {" "," "," "," "," "," "," "," "," "," "}
			_nNao := 0
			_nSim := 0
			While !EOF() .and. _n <= 10
				
				If RES->ZZJ_CDRESP = '011' .and. mv_par11 = 1 // Mostrar apenas não
					_aConteu[_n] := "   "
				Else
					_aConteu[_n] := Alltrim(Posicione("ZZH",1,xFilial("ZZH")+ RES->ZZJ_CDRESP,"ZZH_DESC" ))
				Endif
				
				
				If RES->ZZJ_CDRESP $ '012,020'
					_lLojPerf := .F.
					_nNao ++
					//aadd(_aTot,{RES->ZZJ_CDPERG,"Nao"})
				Else
					_nSim ++
					//aadd(_aTot,{RES->ZZJ_CDPERG,"Sim"})
				EndIf
				_n ++
				
				
				//Guardar em outro array as respostas totalizads - Pergunta ,  Resposta, Total
				_nPos :=  aScan(_aTotPe, {|x| x[1]+x[2] = RES->ZZJ_CDPERG+RES->ZZJ_CDRESP})
				
				If _nPos == 0
					aadd(_aTotPe, {RES->ZZJ_CDPERG,RES->ZZJ_CDRESP,1,0})
				Else
					_aTotPe[_nPos][3]++
				Endif
				
				
				dbSelectArea("RES")
				dbSkip()
			EndDo
			
			
			//20151123 - soma lojas perfeitas ou não
			_Rota := Alltrim(Posicione("SA1",1,xFilial("SA1")+ CLI->ZZJ_CODCLI,"A1_VEND" ))
			_nPosCli :=  aScan(_aTotCli, {|x| x[1] = _Rota}) //acumula quantidade de pesquisa
			
			If _lLojPerf
				_nLojPerf ++
				If _nPosCli > 0
					_aTotCli[_nPosCli][2]++
					_aTotCli[_nPosCli][4]++
				Else
					Aadd(_aTotCli,{ _Rota,1,0,1}) //loja perfeita
				Endif
				
			Else //não é loja perfeita
				
				If _nPosCli > 0
					_aTotCli[_nPosCli][3]++
					_aTotCli[_nPosCli][4]++
				Else
					Aadd(_aTotCli,{ _Rota, 0,1,1}) // loja não perfeita
				Endif
			Endif
			
			if mv_par10 == 1
				oSection2:PrintLine()
			Endif
			
			dbSelectArea("RES")
			dbCloseArea()
			
			dbSelectArea("CLI")
			dbSkip()
		EndDo
		dbSelectArea("CLI")
		dbCloseArea()
		
		
		
		//_aTotPe
		_cCdPerg := ""
		_nTot := 0
		_nPerc := 0
		_cDesc  := "" //ALLTRIM(Posicione("ZZF",1,xFilial("ZZf")+_cCdPerg,"ZZF_DESC") )
		
		if mv_par10 == 1
			oSection3:Cell("COD"):SetBlock({|| _cCdPerg })
			oSection3:Cell("DES"):SetBlock({|| _cDesc   })
			oSection3:Cell("TOTAL"):SetBlock({|| _nTot  })
			oSection3:Cell("PERC"):SetBlock({|| _nPerc  })
			
			
			//Totaliza perguntas
			_aTotais := {}
			ASORT(_aTotPe, , , { | x,y | x[1]+x[2] < y[1]+y[2] } )
			//u_showarray(_aTotPe)
			For _nI := 1 to Len(_aTotPe) // loop em cima das perguntas.
				
				_nPos :=  aScan(_aTotais, {|x| x[1] = _aTotPe[_nI][1]})
				If _nPos > 0
					_aTotais[_nPos][2] += _aTotPe[_nI][3]
				Else
					Aadd(_aTotais,{_aTotPe[_nI][1],_aTotPe[_nI][3]})
				Endif
			Next
			
			
			//Calcula percentuais
			For _nI := 1 to Len(_aTotPe)
				
				_nTotal := _aTotais[aScan(_aTotais, {|x| x[1] = _aTotPe[_nI][1]})][2] //busca total de respostas para calcular pecentual
				_aTotPe[_nI][4] := Round((_aTotPe[_nI][3]/_nTotal)*100,2) //Percentual
			Next
			
			
			
			// SEÇÃO 3 - TOTAIS
			
			oReport:SkipLine()
			oSection3:Init()
			
			
			_nw := 1
			_cCdPerg := ""
			_nTot := 0
			_nPerc := 0
			_cDesc  := ""
			_cPergunta:= ""
			While _nw <= Len(_aTotPe)
				
				if _cPergunta <> _aTotPe[_nw][1] //primeiro
					_cCdPerg := _aTotPe[_nw][1]
					_cPergunta  :=_aTotPe[_nw][1]
					_nTot := _aTotais[aScan(_aTotais, {|x| x[1] = _aTotPe[_nw][1]})][2]
					_nPerc := 0
					_cDesc  := ALLTRIM(Posicione("ZZF",1,xFilial("ZZF")+_aTotPe[_nw][1],"ZZF_DESC") )  // nome pergunta
					
					
					oSection3:PrintLine()
					
					
					_cCdPerg := ""
					_nTot  := _aTotPe[_nw][3]
					_nPerc := _aTotPe[_nw][4]
					_cDesc  := Alltrim(Posicione("ZZH",1,xFilial("ZZH")+ _aTotPe[_nw][2],"ZZH_DESC")) // nome resposta
					
					oSection3:PrintLine()
					
				Else
					_cCdPerg := ""
					_nTot    := _aTotPe[_nw][3]
					_nPerc   := _aTotPe[_nw][4]
					_cDesc  := Alltrim(Posicione("ZZH",1,xFilial("ZZH")+ _aTotPe[_nw][2],"ZZH_DESC")) // nome resposta
					
					oSection3:PrintLine()
					
				Endif
				
				_nw++
			Enddo
			
			oSection3:Finish()
	
			//Impressão rotas x clientes x loja perfeita
			ASORT(_aTotCli, , , { | x,y | x[1] < y[1] })
			
		
			oSection4:Cell("ROTA"):SetBlock({|| _aTotCli[n][1] })
			oSection4:Cell("SIM"):SetBlock({|| _aTotCli[n][2]   })
			oSection4:Cell("PER_SIM"):SetBlock({|| (_aTotCli[n][2]/ _aTotCli[n][4])*100   })
			oSection4:Cell("NAO"):SetBlock({|| _aTotCli[n][3]  })
			oSection4:Cell("PER_NAO"):SetBlock({|| (_aTotCli[n][3]/ _aTotCli[n][4])*100  })
			oSection4:Cell("TOTAL"):SetBlock({|| _aTotCli[n][4]  })
			
			oReport:SkipLine()
			oSection4:Init()
			
			For n:=1 to len(_aTotCli)
				oSection4:Printline()
			Next
			oSection4:Finish()
		Endif
		
		dbSelectArea("ROT")
		dbSkip()
		oReport:IncMeter()
	EndDo
	dbSelectArea("ROT")
	dbCloseArea()
	
	
	if mv_par10 == 1
		oSection1:Finish()
		oSection2:Finish()
	Endif
	
	
	//Imprime seções Sinteticas com dados dos arras agrupados
	if mv_par10 == 2
		
		oSection3:Init()
		
		oSection3:Cell("COD"):SetBlock({|| _cCdPerg })
		oSection3:Cell("DES"):SetBlock({|| _cDesc   })
		oSection3:Cell("TOTAL"):SetBlock({|| _nTot  })
		oSection3:Cell("PERC"):SetBlock({|| _nPerc  })
		
		//Totaliza perguntas
		_aTotais := {}
		ASORT(_aTotPe, , , { | x,y | x[1]+x[2] < y[1]+y[2] } )
		//u_showarray(_aTotPe)
		For _nI := 1 to Len(_aTotPe) // loop em cima das perguntas.
			
			_nPos :=  aScan(_aTotais, {|x| x[1] = _aTotPe[_nI][1]})
			If _nPos > 0
				_aTotais[_nPos][2] += _aTotPe[_nI][3]
			Else
				Aadd(_aTotais,{_aTotPe[_nI][1],_aTotPe[_nI][3]})
			Endif
		Next
		
		
		//Calcula percentuais
		For _nI := 1 to Len(_aTotPe)
			
			_nTotal := _aTotais[aScan(_aTotais, {|x| x[1] = _aTotPe[_nI][1]})][2] //busca total de respostas para calcular pecentual
			_aTotPe[_nI][4] := Round((_aTotPe[_nI][3]/_nTotal)*100,2) //Percentual
		Next
		
		
		
		_nw := 1
		_cCdPerg := ""
		_nTot := 0
		_nPerc := 0
		_cDesc  := ""
		_cPergunta:= ""
		
		While _nw <= Len(_aTotPe)
			
			if _cPergunta <> _aTotPe[_nw][1] //primeiro
				_cCdPerg := _aTotPe[_nw][1]
				_cPergunta  :=_aTotPe[_nw][1]
				_nTot := _aTotais[aScan(_aTotais, {|x| x[1] = _aTotPe[_nw][1]})][2]
				_nPerc := 0
				_cDesc  := ALLTRIM(Posicione("ZZF",1,xFilial("ZZF")+_aTotPe[_nw][1],"ZZF_DESC") )  // nome pergunta
				
				
				oSection3:PrintLine()
				
				_cCdPerg := ""
				_nTot  := _aTotPe[_nw][3]
				_nPerc := _aTotPe[_nw][4]
				_cDesc  := Alltrim(Posicione("ZZH",1,xFilial("ZZH")+ _aTotPe[_nw][2],"ZZH_DESC")) // nome resposta
				
				oSection3:PrintLine()
				
			Else
				_cCdPerg := ""
				_nTot    := _aTotPe[_nw][3]
				_nPerc   := _aTotPe[_nw][4]
				_cDesc  := Alltrim(Posicione("ZZH",1,xFilial("ZZH")+ _aTotPe[_nw][2],"ZZH_DESC")) // nome resposta
				
				oSection3:PrintLine()
				
			Endif
			
			_nw++
		Enddo
		
		oSection3:Finish()
		
		//Impressão rotas x clientes x loja perfeita
		ASORT(_aTotCli, , , { | x,y | x[1] < y[1] })
		
		
		oSection4:Cell("ROTA"):SetBlock({|| _aTotCli[n][1] })
		oSection4:Cell("SIM"):SetBlock({|| _aTotCli[n][2]   })
		oSection4:Cell("PER_SIM"):SetBlock({|| (_aTotCli[n][2]/ _aTotCli[n][4])*100   })
		oSection4:Cell("NAO"):SetBlock({|| _aTotCli[n][3]  })
		oSection4:Cell("PER_NAO"):SetBlock({|| (_aTotCli[n][3]/ _aTotCli[n][4])*100  })
		oSection4:Cell("TOTAL"):SetBlock({|| _aTotCli[n][4]  })
		
		oReport:SkipLine()
		oSection4:Init()
		
		For n:=1 to len(_aTotCli)
			oSection4:Printline()
		Next
		oSection4:Finish()
		
		
		
		
		
	Endif
	dbSelectArea("ZZJ")
	dbCloseArea()
Return

//---------------------- PERGUNTAS
Static Function _ValidPerg ()
	local _aRegsPerg := {}
	// código de indenização, cliente, vendedor, e Situação
	//        PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	AADD(_aRegsPerg,{01,"Período de ?      	   ",	"D", 10, 0, "",   	"   ", {},                           ""})
	AADD(_aRegsPerg,{02,"Período ate ?         ",	"D", 10, 0, "",   	"   ", {},                           ""})
	
	AADD(_aRegsPerg,{03,"Pesquisa ?            ",	"S", 3, 0, "",    	"ZZD", {},                           ""})
	
	AADD(_aRegsPerg,{04,"Pesgunta de?          ",	"S", 3, 0, "",    	"ZZF" , {},                           ""})
	AADD(_aRegsPerg,{05,"Pergunta ate?         ",	"S", 3, 0, "",    	"ZZF" , {},                           ""})
	
	AADD(_aRegsPerg,{06,"Vendedor de ?         ",	"S", 3, 0, "",    	"SA3" , {},                           ""})
	AADD(_aRegsPerg,{07,"Vendedor ate?         ",	"S", 3, 0, "",    	"SA3" , {},                           ""})
	
	AADD(_aRegsPerg,{08,"Coordenador de?       ",	"S", 3, 0, "",    	"SA3" , {},                           ""})
	AADD(_aRegsPerg,{09,"Coordenador ate?      ",	"S", 3, 0, "",    	"SA3" , {},                           ""})
	
	AADD(_aRegsPerg,{10,"Impressão             ",	"N", 1, 0, "",    	""    , {"Analítico","Sintético"},                           ""})
	AADD(_aRegsPerg,{11,"Mostrar apenas Não    ",	"N", 1, 0, "",    	""    , {"Sim","Não"},"Se aplica para o Analítico, mostra apenas as respostas Não"})
	
	
	U_ValPerg (cPerg, _aRegsPerg)
	
Return