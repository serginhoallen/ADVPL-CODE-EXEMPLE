#include 'totvs.ch'
#include "protheus.ch"
#include "report.ch"
#include "rwmake.ch"

// -------------------- FUNCAO PRINCIPAL
User Function DWRFAT01
	aVend 	:= {}
	aVend1 	:= {}
	cPerg   := "DWRFAT01"
	_ValidPerg()
	
	Pergunte(cPerg,.F.)
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
Return

// -------------------- FUNCAO INTERNA
Static Function ReportDef()
	
	Local oReport
	Local oBreak
	Local cTitulo:='Relatório Mix Gold Take Home/Impulso'
	Local oSection1
	Local oSection2
	Local oSection3
	Local oSection4
	
	oReport := TReport():New("DWRFAT01",cTitulo,cPerg,{|oReport| PrintReport(oReport)},"Relatório Mix Gold Take Home/Impulso.")
	
	oReport:SetTotalInLine(.F.)
	oReport:SetPortrait()
	oReport:ShowHeader()
	
	//SESSÃO 1 - ANALITICO IMPULSE
	oSection1 := TRSection():New(oReport," ",{""})
	oSection1:SetTotalInLine(.F.)
	
	TRCell():New(oSection1,"VENDEDOR"	, 		" ","Vendedor"		,	   		      	,20,/*lPixel*/,{|| aVend[x,1]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"CODCLI"		, 		" ","Cód.Cliente"	,         			,10,/*lPixel*/,{|| aVend[x,2]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"RAZAOSOCIAL", 		" ","Razão Social"	,    				,40,/*lPixel*/,{|| aVend[x,3]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"POTENCIAL"	, 	    " ","Potencial"		,       			,10,/*lPixel*/,{|| aVend[x,4]   },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"TPNEGOCIO"	,     	" ","TP.Negócio"	,   				,10,/*lPixel*/,{|| aVend[x,5]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"CANAL"    	,     	" ","Canal"	        ,   				,10,/*lPixel*/,{|| aVend[x,6]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"MIXGOLD"	,     	" ","Mix Gold"		,          			,10,/*lPixel*/,{|| aVend[x,7]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"EAN"		,     	" ","Qtde.EAN"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,8]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA1"	,     	" ","Coluna 1"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,9]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA2"	,     	" ","Coluna 2"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,10]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA3"	,     	" ","Coluna 3"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,11]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA4"	,     	" ","Coluna 4"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,12]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA5"	,     	" ","Coluna 5"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,13]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA6"	,     	" ","Coluna 6"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,14]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA7"	,     	" ","Coluna 7"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,15]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA8"	,     	" ","Coluna 8"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,16]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA9"	,     	" ","Coluna 9"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,17]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA10"	,     	" ","Coluna 10"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,18]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA11"	,     	" ","Coluna 11"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,19]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA12"	,     	" ","Coluna 12"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,20]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA13"	,     	" ","Coluna 13"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,21]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA14"	,     	" ","Coluna 14"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,22]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA15"	,     	" ","Coluna 15"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,23]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA16"	,     	" ","Coluna 16"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,24]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA17"	,     	" ","Coluna 17"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,25]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA18"	,     	" ","Coluna 18"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,26]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA19"	,     	" ","Coluna 19"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,27]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection1,"COLUNA20"	,     	" ","Coluna 20"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend[x,28]	},"LEFT",,,,,,,,.T.)
	
	//SESSÃO2 - ANALITICO TAKE HOME
	oSection2 := TRSection():New(oReport," ",{""})
	oSection2:SetTotalInLine(.F.)
	
	TRCell():New(oSection2,"VENDEDOR"	, 		" ","Vendedor"		,	   		      	,20,/*lPixel*/,{|| aVend1[x,1]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"CODCLI"		, 		" ","Cód.Cliente"	,         			,10,/*lPixel*/,{|| aVend1[x,2]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"RAZAOSOCIAL", 		" ","Razão Social"	,    				,40,/*lPixel*/,{|| aVend1[x,3]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"POTENCIAL"	, 	    " ","Potencial"		,       			,10,/*lPixel*/,{|| aVend1[x,4]  },"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"CANAL"	    ,     	" ","Canal"     	,   				,10,/*lPixel*/,{|| aVend1[x,5]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"TPNEGOCIO"	,     	" ","TP.Negócio"	,   				,10,/*lPixel*/,{|| aVend1[x,6]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"MIXGOLD"	,     	" ","Mix Gold"		,          			,10,/*lPixel*/,{|| aVend1[x,7]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"EAN"		,     	" ","Qtde.EAN"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,8]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA1"	,     	" ","Coluna 1"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,9]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA2"	,     	" ","Coluna 2"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,10]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA3"	,     	" ","Coluna 3"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,11]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA4"	,     	" ","Coluna 4"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,12]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA5"	,     	" ","Coluna 5"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,13]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA6"	,     	" ","Coluna 6"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,14]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA7"	,     	" ","Coluna 7"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,15]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA8"	,     	" ","Coluna 8"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,16]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA9"	,     	" ","Coluna 9"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,17]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA10"	,     	" ","Coluna 10"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,18]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA11"	,     	" ","Coluna 11"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,19]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA12"	,     	" ","Coluna 12"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,20]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA13"	,     	" ","Coluna 13"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,21]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA14"	,     	" ","Coluna 14"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,22]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA15"	,     	" ","Coluna 15"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,23]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA16"	,     	" ","Coluna 16"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,24]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA17"	,     	" ","Coluna 17"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,25]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA18"	,     	" ","Coluna 18"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,26]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA19"	,     	" ","Coluna 19"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,27]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection2,"COLUNA20"	,     	" ","Coluna 20"		, "@E 999,999.99"   ,20,/*lPixel*/,{|| aVend1[x,28]	},"LEFT",,,,,,,,.T.)
	
	//SESSÃO3 - SINTETICO IMPULSE
	oSection3 := TRSection():New(oReport," ",{""})
	oSection3:SetTotalInLine(.F.)
	
	
	TRCell():New(oSection3,"COLUNA1"	, 		" ","Coluna 1"		,	   		      	,40,/*lPixel*/,{|| aTotMix[z][1]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection3,"COLUNA2"	, 		" ","Coluna 2"		,         			,20,/*lPixel*/,{|| aTotMix[z][2]	},"RIGHT",,,,,,,,.T.)
	//TRCell():New(oSection3,"COLUNA3"	, 		" ","Coluna 3"		,    				,40,/*lPixel*/,{|| col3	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection3,"COLUNA4"	, 	    " ","Coluna 4"		,       			,10,/*lPixel*/,{|| col4 },"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection3,"COLUNA5"	,     	" ","Coluna 5"		,   				,10,/*lPixel*/,{|| col5	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection3,"COLUNA6"	,     	" ","Coluna 6"		,   				,10,/*lPixel*/,{|| col6	},"LEFT",,,,,,,,.T.)
	
	//SESSÃO4 - SINTETICO TAKE HOME
	oSection4 := TRSection():New(oReport," ",{""})
	oSection4:SetTotalInLine(.F.)
	
	
	TRCell():New(oSection4,"COLUNA1"	, 		" ","Coluna 1"		,	   		      	,40,/*lPixel*/,{|| aTotMix1[z][1]	},"LEFT",,,,,,,,.T.)
	TRCell():New(oSection4,"COLUNA2"	, 		" ","Coluna 2"		,         			,20,/*lPixel*/,{|| aTotMix1[z][2]	},"RIGHT",,,,,,,,.T.)
	//TRCell():New(oSection4,"COLUNA3"	, 		" ","Coluna 3"		,    				,40,/*lPixel*/,{|| col3	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection4,"COLUNA4"	, 	    " ","Coluna 4"		,       			,10,/*lPixel*/,{|| col4 },"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection4,"COLUNA5"	,     	" ","Coluna 5"		,   				,10,/*lPixel*/,{|| col5	},"LEFT",,,,,,,,.T.)
	//TRCell():New(oSection4,"COLUNA6"	,     	" ","Coluna 6"		,   				,10,/*lPixel*/,{|| col6	},"LEFT",,,,,,,,.T.)
	
	
Return oReport


// -------------------- FUNCAO INTERNA
Static Function PrintReport(oReport)
	
	
	Local aProd		:= {}
	Local aProd1		:= {}
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)
	Local oSection3 := oReport:Section(3)
	Local oSection4 := oReport:Section(4)
	//_ordem:=oReport:Section(1):GetOrder()
	oReport:SetTitle("Relatório Mix Gold  - Periodo de "+ Dtoc(mv_par01) +" até " + Dtoc(mv_par02))
	
	
	//--------------------------------------------------------------------------------- ANALITICOS IMPULSE
	
	//SELECIONA OS PRODUTOS DISPONIVEIS NA SELEÇÃO DE DADOS NO PERIODO
	//CÓDIGO PRODUTO
	cQuery := " SELECT DISTINCT D2_COD, B1_DESC "
	cQuery += " FROM " + RetSqlTab("SD2,SF4,SF2,SA3,SA1,SB1")
	cQuery += " WHERE " + RetSqlFil("SD2,SF4,SF2")
	cQuery += " AND A3_FILIAL		= ' ' "
	cQuery += " AND A1_FILIAL		= ' ' "
	cQuery += " AND B1_FILIAL		= ' ' "
	cQuery += " AND " + RetSqlDel("SD2,SF4,SF2,SA3,SA1,SB1")
	cQuery += " AND D2_LOCAL		= '01' "
	cQuery += " AND D2_TIPO			= 'N' "
	cQuery += " AND D2_DOC			= F2_DOC "
	cQuery += " AND D2_SERIE		= F2_SERIE"
	cQuery += " AND D2_CLIENTE		= F2_CLIENTE"
	cQuery += " AND D2_LOJA			= F2_LOJA"
	cQuery += " AND F4_CODIGO		= D2_TES"
	cQuery += " AND F4_DUPLIC		= 'S' "
	cQuery += " AND F2_VEND1		= A3_COD"
	cQuery += " AND D2_CLIENTE		= A1_COD"
	cQuery += " AND D2_LOJA			= A1_LOJA"
	cQuery += " AND D2_COD			= B1_COD"
	cQuery += " AND B1_KTPPALM		= 'M'"
	cQuery += " AND D2_GRUPO    BETWEEN '0001' AND '0001'" //GRUPO 1
	cQuery += " AND D2_EMISSAO  BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
	cQuery += " AND F2_VEND1    BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
	cQuery += " AND D2_CLIENTE  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	cQuery += " ORDER BY B1_DESC"
	aProd := U_Qry2Array(cQuery)
	
	If Len(aProd) > 0
		//SELECIONA DADOS VENDEDOR-CLIENTE-PRODUTO
		//Vendedor	Código do Cliente	Razão Social	Potencial	Tipo de Negócio	Comprador Mix Gold	Qtde. EAN Comprado, qnt produto
		cQuery1 := " SELECT F2_VEND1, A3_NOME, D2_CLIENTE, A1_NOME, A1_KNVPOTE AS POTENCIAL, A1_CODCAN,  A1_CANAL , B1_MIXGOLD, D2_COD, B1_DESC, SUM(D2_QUANT) AS QNT "
		cQuery1 += " FROM " + RetSqlTab("SD2,SF4,SF2,SA3,SA1,SB1")
		cQuery1 += " WHERE " + RetSqlFil("SD2,SF4,SF2")
		cQuery1 += " AND A3_FILIAL		= ' ' "
		cQuery1 += " AND A1_FILIAL		= ' ' "
		cQuery1 += " AND B1_FILIAL		= ' ' "
		cQuery1 += " AND " + RetSqlDel("SD2,SF4,SF2,SA3,SA1,SB1")
		cQuery1 += " AND D2_LOCAL		= '01' "
		cQuery1 += " AND D2_TIPO		= 'N' "
		cQuery1 += " AND D2_DOC			= F2_DOC "
		cQuery1 += " AND D2_SERIE		= F2_SERIE"
		cQuery1 += " AND D2_CLIENTE		= F2_CLIENTE"
		cQuery1 += " AND D2_LOJA		= F2_LOJA"
		cQuery1 += " AND F4_CODIGO		= D2_TES"
		cQuery1 += " AND F4_DUPLIC		= 'S' "
		cQuery1 += " AND F2_VEND1		= A3_COD"
		cQuery1 += " AND D2_CLIENTE		= A1_COD"
		cQuery1 += " AND D2_LOJA		= A1_LOJA"
		cQuery1 += " AND D2_COD			= B1_COD"
		cQuery1 += " AND B1_KTPPALM		= 'M'"
		cQuery1 += " AND D2_GRUPO    BETWEEN '0001' AND '0001'" //GRUPO 1
		cQuery1 += " AND D2_EMISSAO  BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
		cQuery1 += " AND F2_VEND1    BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
		cQuery1 += " AND D2_CLIENTE  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
		cQuery1 += " GROUP BY F2_VEND1, A3_NOME, D2_CLIENTE, A1_NOME, A1_KNVPOTE, A1_CODCAN, A1_CANAL, B1_MIXGOLD, D2_COD, B1_DESC"
		cQuery1 += " ORDER BY F2_VEND1, D2_CLIENTE, D2_COD"
		
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery1),'TRA',.F.,.F.)
		
		//MONTA ARRAY DE DADOS
		while !eof()
			_nPos := ascan(aVend , { |y| y[2] == TRA->D2_CLIENTE } )
			
			If _nPos > 0
				_nPosVend := ascan(aVend , { |y| y[2] == TRA->D2_CLIENTE } )
				_nPosProd := ascan(aProd , { |y| y[1] == TRA->D2_COD } )
				
				if _nPosProd > 0
					aVend[_nPosVend][_nPosProd+8] := TRA->QNT
				endif
			else
				//Vendedor	Cód.Cliente	Razão Social	Potencial	Tipo de Negócio	Comprador Mix Gold	Qtde. EAN Comprado
				sTpNeg 		:= Left(fbuscacpo('SX5',1,xfilial('SX5')+'ZI'+TRA->A1_CANAL,'X5_DESCRI'),50)
				sCanal 		:= Left(fbuscacpo('SX5',1,xfilial('SX5')+'ZE'+TRA->A1_CODCAN,'X5_DESCRI'),50)
				sCompGold	:= "Não" //iif ((TRA->B1_MIXGOLD) == 'S', "Sim", "Não") //será alterado depois
				nEAN		:= 0
				
				aadd(aVend, {TRA->A3_NOME, TRA->D2_CLIENTE, TRA->A1_NOME,TRA->POTENCIAL,sTpNeg,sCanal,sCompGold,nEAN,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}) //20 POSIÇÕES DE PRODUTOS MÁXIMOS
				_nPosVend := ascan(aVend , { |y| y[2] == TRA->D2_CLIENTE } )
				_nPosProd := ascan(aProd , { |y| y[1] == TRA->D2_COD } )
				
				if _nPosProd > 0 .AND. _nPosVend > 0
					aVend[_nPosVend][_nPosProd+8] := TRA->QNT
				endif
			Endif
			
			TRA->(dbSkip())
		EndDo
		DBSelectArea("TRA")
		dbclosearea()
		
		//INDICA A QUANTIDADE DE EAN COMPRADO
		nProd	:= Len(aProd) + 8
		cont	:=0
		
		For i:=1 to Len(aVend)
			For j:= 9 to nProd
				_codPrCol := alltrim(aProd[j-8,1])
				if (aVend[i,j] <> 0  .and. aVend[i,4] $ "P/G") .or. ;
					(aVend[i,j] <> 0  .and. aVend[i,4] $ "S/B" .and. !_codPrCol $ mv_par09  )  //produto são do MixGold
					cont := cont + 1
				endif
			Next
			//verifica quem atindigiu o indicep para ser Mix Gold
			if aVend[i][4] $ "P/G" .and. cont >= 8
				aVend[i][7] := "Sim"
			ElseIf aVend[i][4] $ "B/S" .and. cont >= 5 
				aVend[i][7] := "Sim"
			Endif
			aVend[i][8] := cont
			cont		:=0
		Next
		
		
		//---------------------------------------------- ANALITICOS
		if MV_PAR07 == 1
			
			//----------------------------------------------- IMPRESSÃO ANALITICO IMPULSE
			oReport:PrintText("ANALÍTICO IMPULSE",,50)
			oReport:PrintText(" ",,50)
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
			oSection1:Cell("COLUNA13"):Hide()
			oSection1:Cell("COLUNA14"):Hide()
			oSection1:Cell("COLUNA15"):Hide()
			oSection1:Cell("COLUNA16"):Hide()
			oSection1:Cell("COLUNA17"):Hide()
			oSection1:Cell("COLUNA18"):Hide()
			oSection1:Cell("COLUNA19"):Hide()
			oSection1:Cell("COLUNA20"):Hide()
			
			oSection1:Cell("COLUNA1"):Disable()
			oSection1:Cell("COLUNA2"):Disable()
			oSection1:Cell("COLUNA3"):Disable()
			oSection1:Cell("COLUNA4"):Disable()
			oSection1:Cell("COLUNA5"):Disable()
			oSection1:Cell("COLUNA6"):Disable()
			oSection1:Cell("COLUNA7"):Disable()
			oSection1:Cell("COLUNA8"):Disable()
			oSection1:Cell("COLUNA9"):Disable()
			oSection1:Cell("COLUNA10"):Disable()
			oSection1:Cell("COLUNA11"):Disable()
			oSection1:Cell("COLUNA12"):Disable()
			oSection1:Cell("COLUNA13"):Disable()
			oSection1:Cell("COLUNA14"):Disable()
			oSection1:Cell("COLUNA15"):Disable()
			oSection1:Cell("COLUNA16"):Disable()
			oSection1:Cell("COLUNA17"):Disable()
			oSection1:Cell("COLUNA18"):Disable()
			oSection1:Cell("COLUNA19"):Disable()
			oSection1:Cell("COLUNA20"):Disable()
			
			For a:= 1 to Len(aProd)
				oSection1:Cell("COLUNA"+alltrim(str(a))):Enable()
				oSection1:Cell("COLUNA"+alltrim(str(a))):Show()
				sTitulo := aProd[a,2]
				oSection1:Cell("COLUNA"+alltrim(str(a))):SetTitle(sTitulo)
			Next
			
			For x:=1 to Len (aVend)
				oSection1:PrintLine()
			Next
			
			oSection1:Finish()
		Endif
		//---------------------------------------------------------------- FINAL DE IMPRESSÃO ANALITICO IMPULSE
		
	Endif
	
	
	
	//--------------------------------------------------------------------------------- TAKE HOME
	
	//SELECIONA OS PRODUTOS DISPONIVEIS NA SELEÇÃO DE DADOS NO PERIODO
	//CÓDIGO PRODUTO
	cQuery := " SELECT DISTINCT D2_COD, B1_DESC "
	cQuery += " FROM " + RetSqlTab("SD2,SF4,SF2,SA3,SA1,SB1")
	cQuery += " WHERE " + RetSqlFil("SD2,SF4,SF2")
	cQuery += " AND A3_FILIAL		= ' ' "
	cQuery += " AND A1_FILIAL		= ' ' "
	cQuery += " AND B1_FILIAL		= ' ' "
	cQuery += " AND " + RetSqlDel("SD2,SF4,SF2,SA3,SA1,SB1")
	cQuery += " AND D2_LOCAL		= '01' "
	cQuery += " AND D2_TIPO			= 'N' "
	cQuery += " AND D2_DOC			= F2_DOC "
	cQuery += " AND D2_SERIE		= F2_SERIE"
	cQuery += " AND D2_CLIENTE		= F2_CLIENTE"
	cQuery += " AND D2_LOJA			= F2_LOJA"
	cQuery += " AND F4_CODIGO		= D2_TES"
	cQuery += " AND F4_DUPLIC		= 'S' "
	cQuery += " AND F2_VEND1		= A3_COD"
	cQuery += " AND D2_CLIENTE		= A1_COD"
	cQuery += " AND D2_LOJA			= A1_LOJA"
	cQuery += " AND D2_COD			= B1_COD"
	cQuery += " AND (B1_KTPPALM	 = 'M' OR B1_FLEX	 = 'S')"
	cQuery += " AND D2_GRUPO    BETWEEN '0002' AND '0002'" //GRUPO 2
	cQuery += " AND D2_EMISSAO  BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
	cQuery += " AND F2_VEND1    BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
	cQuery += " AND D2_CLIENTE  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	cQuery += " ORDER BY B1_DESC"
	aProd1 := U_Qry2Array(cQuery)
	
	if Len(aProd1) > 0
		//SELECIONA DADOS VENDEDOR-CLIENTE-PRODUTO
		//Vendedor	Código do Cliente	Razão Social	Potencial	Tipo de Negócio	Comprador Mix Gold	Qtde. EAN Comprado, qnt produto
		cQuery1 := " SELECT F2_VEND1, A3_NOME, D2_CLIENTE, A1_NOME, A1_KNVPOTE AS POTENCIAL, A1_CODCAN,  A1_CANAL , B1_MIXGOLD, D2_COD, B1_DESC, SUM(D2_QUANT) AS QNT "
		cQuery1 += " FROM " + RetSqlTab("SD2,SF4,SF2,SA3,SA1,SB1")
		cQuery1 += " WHERE " + RetSqlFil("SD2,SF4,SF2")
		cQuery1 += " AND A3_FILIAL		= ' ' "
		cQuery1 += " AND A1_FILIAL		= ' ' "
		cQuery1 += " AND B1_FILIAL		= ' ' "
		cQuery1 += " AND " + RetSqlDel("SD2,SF4,SF2,SA3,SA1,SB1")
		cQuery1 += " AND D2_LOCAL		= '01' "
		cQuery1 += " AND D2_TIPO		= 'N' "
		cQuery1 += " AND D2_DOC			= F2_DOC "
		cQuery1 += " AND D2_SERIE		= F2_SERIE"
		cQuery1 += " AND D2_CLIENTE		= F2_CLIENTE"
		cQuery1 += " AND D2_LOJA		= F2_LOJA"
		cQuery1 += " AND F4_CODIGO		= D2_TES"
		cQuery1 += " AND F4_DUPLIC		= 'S' "
		cQuery1 += " AND F2_VEND1		= A3_COD"
		cQuery1 += " AND D2_CLIENTE		= A1_COD"
		cQuery1 += " AND D2_LOJA		= A1_LOJA"
		cQuery1 += " AND D2_COD			= B1_COD"
		cQuery1 += " AND (B1_KTPPALM	 = 'M' OR B1_FLEX	 = 'S') "
		cQuery1 += " AND D2_GRUPO    BETWEEN '0002' AND '0002'" //GRUPO 2
		cQuery1 += " AND D2_EMISSAO  BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
		cQuery1 += " AND F2_VEND1    BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
		cQuery1 += " AND D2_CLIENTE  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
		cQuery1 += " GROUP BY F2_VEND1, A3_NOME, D2_CLIENTE, A1_NOME, A1_KNVPOTE, A1_CODCAN,A1_CANAL, B1_MIXGOLD, D2_COD, B1_DESC"
		cQuery1 += " ORDER BY F2_VEND1, D2_CLIENTE, D2_COD"
		
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery1),'TRA',.F.,.F.)
		
		//MONTA ARRAY DE DADOS
		while !eof()
			_nPos := ascan(aVend1 , { |y| y[2] == TRA->D2_CLIENTE } )
			
			If _nPos > 0
				_nPosVend := ascan(aVend1 , { |y| y[2] == TRA->D2_CLIENTE } )
				_nPosProd := ascan(aProd1 , { |y| y[1] == TRA->D2_COD } )
				
				if _nPosProd > 0
					aVend1[_nPosVend][_nPosProd+8] := TRA->QNT
				endif
			else
				//Vendedor	Cód.Cliente	Razão Social	Potencial	Tipo de Negócio	Comprador Mix Gold	Qtde. EAN Comprado
				sTpNeg 		:= Left(fbuscacpo('SX5',1,xfilial('SX5')+'ZI'+TRA->A1_CANAL,'X5_DESCRI'),50)
				sCanal 		:= Left(fbuscacpo('SX5',1,xfilial('SX5')+'ZE'+TRA->A1_CODCAN,'X5_DESCRI'),50)
				sCompGold	:= "Não"//iif ((TRA->B1_MIXGOLD) == 'S', "Sim", "Não")
				nEAN		:= 0
				
				aadd(aVend1, {TRA->A3_NOME, TRA->D2_CLIENTE, TRA->A1_NOME, TRA->POTENCIAL,sTpNeg,sCanal, sCompGold,nEAN,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}) //20 POSIÇÕES DE PRODUTOS MÁXIMOS
				_nPosVend := ascan(aVend1 , { |y| y[2] == TRA->D2_CLIENTE } )
				_nPosProd := ascan(aProd1 , { |y| y[1] == TRA->D2_COD } )
				
				if _nPosProd > 0 .AND. _nPosVend > 0
					aVend1[_nPosVend][_nPosProd+8] := TRA->QNT
				endif
			Endif
			
			TRA->(dbSkip())
		EndDo
		DBSelectArea("TRA")
		dbclosearea()
		
		//INDICA A QUANTIDADE DE EAN COMPRADO
		nProd	:= Len(aProd1) + 8
		cont	:=0
		
		For i:=1 to Len(aVend1)
			For j:= 9 to nProd
				if aVend1[i,j] <> 0
					cont := cont + 1
				endif
			Next
			//verifica quem atindigiu o indicep para aser Mix Gold
			if cont >= 10
				aVend1[i][7] := "Sim"
			Endif
			aVend1[i][8] := cont
			cont		:=0
		Next
		
		
		
		DBSelectArea("TRA")
		dbclosearea()
		
		
		
		//---------------------------------------------- ANALITICOS
		if MV_PAR07 == 1
			
			//----------------------------------------------- IMPRESSÃO ANALITICO IMPULSE
			oReport:PrintText(" ",,50)
			oReport:PrintText(" ",,50)
			oReport:PrintText(" ",,50)
			oReport:PrintText("IMPRESSÃO ANALÍTICO TAKE HOME",,50)
			oReport:PrintText(" ",,50)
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
			oSection2:Cell("COLUNA13"):Hide()
			oSection2:Cell("COLUNA14"):Hide()
			oSection2:Cell("COLUNA15"):Hide()
			oSection2:Cell("COLUNA16"):Hide()
			oSection2:Cell("COLUNA17"):Hide()
			oSection2:Cell("COLUNA18"):Hide()
			oSection2:Cell("COLUNA19"):Hide()
			oSection2:Cell("COLUNA20"):Hide()
			
			oSection2:Cell("COLUNA1"):Disable()
			oSection2:Cell("COLUNA2"):Disable()
			oSection2:Cell("COLUNA3"):Disable()
			oSection2:Cell("COLUNA4"):Disable()
			oSection2:Cell("COLUNA5"):Disable()
			oSection2:Cell("COLUNA6"):Disable()
			oSection2:Cell("COLUNA7"):Disable()
			oSection2:Cell("COLUNA8"):Disable()
			oSection2:Cell("COLUNA9"):Disable()
			oSection2:Cell("COLUNA10"):Disable()
			oSection2:Cell("COLUNA11"):Disable()
			oSection2:Cell("COLUNA12"):Disable()
			oSection2:Cell("COLUNA13"):Disable()
			oSection2:Cell("COLUNA14"):Disable()
			oSection2:Cell("COLUNA15"):Disable()
			oSection2:Cell("COLUNA16"):Disable()
			oSection2:Cell("COLUNA17"):Disable()
			oSection2:Cell("COLUNA18"):Disable()
			oSection2:Cell("COLUNA19"):Disable()
			oSection2:Cell("COLUNA20"):Disable()
			
			For a:= 1 to Len(aProd1)
				oSection2:Cell("COLUNA"+alltrim(str(a))):Enable()
				oSection2:Cell("COLUNA"+alltrim(str(a))):Show()
				sTitulo := aProd1[a,2]
				oSection2:Cell("COLUNA"+alltrim(str(a))):SetTitle(sTitulo)
			Next
			
			For x:=1 to Len (aVend1)
				oSection2:PrintLine()
			Next
			
			oSection2:Finish()
		Endif
		//---------------------------------------------------------------- FINAL DE IMPRESSÃO ANALITICO TAKE HOME
	Endif
	
	
	
	//---------------------------------------------------- IMPRESSÃO SINTETICOS
	
	if MV_PAR07 == 2
		
		
		oReport:PrintText(" ",,50)
		oReport:PrintText("IMPRESSÃO SINTÉTICO IMPULSE",,50)
		oReport:PrintText(" ",,50)
		
		//cQuery1 := SqlSint(mv_par08,.F.)
		
		//DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery1adin	admin),'TRA',.F.,.F.)
		
		//aDados := U_Qry2Array(cQuery1)
		
		
		aTotMix := {}  // takehome
		aTotMix1 := {} //impulso
		nPosSin := 0
		
		if MV_PAR08 == 1 //rota
			oSection3:Cell("COLUNA1"):SetTitle("Vendedor")
			nPosSin := 1
		elseif MV_PAR08 == 2  //TIPO DE NEGOCIO
			oSection3:Cell("COLUNA1"):SetTitle("Tipo Negócio")
			nPosSin := 5
		elseif MV_PAR08 == 3  //potencial
			oSection3:Cell("COLUNA1"):SetTitle("Potencial")
			nPosSin := 4
		Endif
		oSection3:Cell("COLUNA2"):SetTitle("Qnt.Atingida")
		
		For nx := 1 to len(aVend)
			
			if aVend[nx][7] = 'Sim' // apenas que são mix gold
				//20151008 - gera um totalizador para os vendedor
				nPos := aScan(aTotMix, {|x| x[1] ==aVend[nx][nPosSin]}) //pesquisa o agrupador definido
				
				if nPos==0
					aadd(aTotMix, {aVend[nx][nPosSin], 1})
				Else
					aTotMix[nPos][2]++
				Endif
			Endif
		Next
		
		//imprime o sintetico do take home
		oSection3:Init()
		For z := 1 to Len(aTotMix)
			oSection3:PrintLine()
		Next
		oSection3:Finish()
		
		
		//-------------------------------------------------------------------- FIM IMPRESSÃO SINTETICOS TAKE HOME
		
		oReport:PrintText(" ",,50)
		oReport:PrintText("IMPRESSÃO SINTÉTICO TAKE HOME",,50)
		oReport:PrintText(" ",,50)
		
		//cQuery1 := SqlSint(mv_par08,.T.)
		
		//DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery1),'TRA',.F.,.F.)
		
		//aDados := U_Qry2Array(cQuery1)
		
		cont:=0
		if MV_PAR08 == 1 //rota
			oSection4:Cell("COLUNA1"):SetTitle("Vendedor")
			nPosSin := 1
		elseif MV_PAR08 == 2  //TIPO DE NEGOCIO
			oSection4:Cell("COLUNA1"):SetTitle("Tipo Negócio")
			nPosSin := 5
		elseif MV_PAR08 == 3  //potencial
			oSection4:Cell("COLUNA1"):SetTitle("Potencial")
			nPosSin := 4
		Endif
		oSection4:Cell("COLUNA2"):SetTitle("Qnt.Atingida")
		
		For nx := 1 to len(aVend1)
			
			if aVend1[nx][7] = 'Sim' // apenas que são mix gold
				//20151008 - gera um totalizador para os vendedor
				nPos := aScan(aTotMix1, {|x| x[1] ==aVend1[nx][nPosSin]}) //pesquisa o agrupador definido
				
				if nPos==0
					aadd(aTotMix1, {aVend1[nx][nPosSin], 1})
				Else
					aTotMix1[nPos][2]++
				Endif
			Endif
		Next
		
		//imprime o sintetico do take home
		oSection4:Init()
		For z := 1 to Len(aTotMix1)
			oSection4:PrintLine()
		Next
		oSection4:Finish()
		
		
		
	Endif
	
	
	
Return


Static Function SqlSint(_par08, lTake)
	
	Local cQuery1 := ""
	Local nQuan  := IIf(lTake, 5, 8)
	
	
	
	if _par08 == 1 //rota
		cQuery1 := " SELECT F2_VEND1, A3_NOME, A1_KNVPOTE,  D2_CLIENTE, Count(D2_COD) AS SKU"
	elseif _par08 == 2 //tipo
		cQuery1 := " SELECT  A1_CANAL AS TIPO_NEGOCIO, A1_KNVPOTE, D2_CLIENTE, Count(D2_COD) AS SKU  "
	elseif _par08 == 3 //potencial
		cQuery1 := " SELECT  A1_KNVPOTE AS POTENCIAL,  D2_CLIENTE, Count(D2_COD) AS SKU "
	endif
	cQuery1 += " FROM " + RetSqlTab("SD2,SF4,SF2,SA3,SA1,SB1")
	cQuery1 += " WHERE " + RetSqlFil("SD2,SF4,SF2")
	cQuery1 += " AND A3_FILIAL		= ' ' "
	cQuery1 += " AND A1_FILIAL		= ' ' "
	cQuery1 += " AND B1_FILIAL		= ' ' "
	cQuery1 += " AND " + RetSqlDel("SD2,SF4,SF2,SA3,SA1,SB1")
	cQuery1 += " AND D2_LOCAL		= '01' "
	cQuery1 += " AND D2_TIPO		= 'N' "
	cQuery1 += " AND D2_DOC			= F2_DOC "
	cQuery1 += " AND D2_SERIE		= F2_SERIE"
	cQuery1 += " AND D2_CLIENTE		= F2_CLIENTE"
	cQuery1 += " AND D2_LOJA		= F2_LOJA"
	cQuery1 += " AND F4_CODIGO		= D2_TES"
	cQuery1 += " AND F4_DUPLIC		= 'S' "
	cQuery1 += " AND F2_VEND1		= A3_COD"
	cQuery1 += " AND D2_CLIENTE		= A1_COD"
	cQuery1 += " AND D2_LOJA		= A1_LOJA"
	cQuery1 += " AND D2_COD			= B1_COD"
	If lTake
		cQuery1 += " AND B1_KTPPALM		IN ('M','F') "
		cQuery1 += " AND D2_GRUPO    BETWEEN '0002' AND '0002'" //GRUPO 2
	Else
		cQuery1 += " AND B1_KTPPALM		IN ('M') "
		cQuery1 += " AND D2_GRUPO    BETWEEN '0001' AND '0001'" //GRUPO 2
	Endif
	cQuery1 += " AND D2_EMISSAO  BETWEEN '"+DTOS(MV_PAR01)+"' AND '"+DTOS(MV_PAR02)+"'"
	cQuery1 += " AND F2_VEND1    BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"
	cQuery1 += " AND D2_CLIENTE  BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'"
	if MV_PAR08 == 1 //rota
		cQuery1 += " GROUP BY F2_VEND1, A3_NOME, A1_KNVPOTE,  D2_CLIENTE "
		cQuery1 += " HAVING COUNT( D2_COD)>="+Alltrim(str(nQuan))
		cQuery1 += " ORDER BY F2_VEND1 "
	elseif MV_PAR08 == 2 //tipo
		cQuery1 += " GROUP BY A1_CANAL, A1_KNVPOTE, D2_CLIENTE "
		cQuery1 += " HAVING COUNT( D2_COD)>="+Alltrim(str(nQuan))
		cQuery1 += " ORDER BY A1_CANAL "
	elseif MV_PAR08 == 3 //potencial
		cQuery1 += " GROUP BY A1_KNVPOTE , D2_CLIENTE"
		cQuery1 += " HAVING COUNT( D2_COD)>="+Alltrim(str(nQuan))
		cQuery1 += " ORDER BY A1_KNVPOTE "
	endif
	
	
Return cQuery1
//---------------------- PERGUNTAS

Static Function _ValidPerg ()
	local _aRegsPerg := {}
	
	//        PERGUNT                           TIPO TAM DEC VALID F3     Opcoes                        Help
	AADD(_aRegsPerg,{01,"Período De ?      	      ",	"D", 8, 0, "",   	"   ", {},                           ""})
	AADD(_aRegsPerg,{02,"Período Ate ?     	      ",	"D", 8, 0, "",   	"   ", {},                           ""})
	AADD(_aRegsPerg,{03,"Vendedor de ?    	      ",	"S", 6, 0, "",   	"SA3", {},                           ""})
	AADD(_aRegsPerg,{04,"Vendedor até ?           ",	"S", 6, 0, "",    	"SA3", {},                           ""})
	AADD(_aRegsPerg,{05,"Cliente de ?      	      ",	"S", 6, 0, "",   	"SA1", {},                           ""})
	AADD(_aRegsPerg,{06,"Cliente até ?            ",	"S", 6, 0, "",   	"SA1", {},                           ""})
	AADD(_aRegsPerg,{07,"Tipo			          ",	"N", 1, 0, "",   	"   ", {"Analitico","Sintetico"},                           ""})
	AADD(_aRegsPerg,{08,"TP.Sintetico		      ",	"N", 1, 0, "",   	"   ", {"Rota","Tipo","Potencial"},                           ""})
	AADD(_aRegsPerg,{09,"Nao Cons. S/B no Impulse.",	"C", 30, 0, "",   	"   ", {},                           ""})
	
	
	U_ValPerg (cPerg, _aRegsPerg)
	
Return
