#include 'totvs.ch'

#include "totvs.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "fileio.CH"
#INCLUDE "FWPrintSetup.ch"

//MATA415

#DEFINE DMPAPER_A4 9
#DEFINE MAXMENLIN  140                                              // Maximo de caracteres por linha de dados adicionais - Obs
#DEFINE MAXMENLIN1 58                                               // Maximo de caracteres por linha de dados adicionais - Desc
#DEFINE MAXMENLIN2 40                                               // Maximo de caracteres por linha de dados adicionais - Nome Empresa
#DEFINE MAXMENLIN3 15                                               // Maximo de caracteres por linha de dados adicionais - Cod Produto
#DEFINE MAXPRODPAG 6                                                // Maximo de produtos por pagina
#DEFINE MAXTAMCOD  10                                               // Maximo de caracteres por linha de Codigo do Produto
#DEFINE MAXTAMPRD  55                                               // Maximo de caracteres por linha de Descricao do Produto
#DEFINE MAXTAMOBS  160                                              // Maximo de caracteres por linha de observacao
#DEFINE LIMITE1PRD 43                                               // Maximo de produtos por pagina
#DEFINE LIMITE2PRD 49                                               // Maximo de produtos por pagina


/*/{Protheus.doc} FB603FAT
Impressão do relatorio de Listagem de Faturamento
@type function
@author Bruno Silva
@since 28/03/2017
@version 1.0
@return Nil, Nulo
/*/
User Function FB603FAT()

	Private _cRotina   := 'Relatório Listagem de Faturamento'
	Private cPerg   := PADR("FB603FAT", LEN(SX1->X1_GRUPO), " ")
		
	ValidPerg()
	If Pergunte(cPerg,.T.,_cRotina)
		Processa({ || fImprime()}, "Aguarde...", "Imprimindo" )
	EndIf

Return

/*/{Protheus.doc} fImprime
Funcao princial que gera PDF do relatório.
@type function
@author Bruno Silva
@since 28/03/2017
@version 1.0
@return Nil, Nulo
/*/Static Function fImprime()

	Local nCont  := 1
	Local cEnt := CHR(13) + CHR(10)		
	Local cStartPath := "C:\temp\"
	Local _cNomePDF := "Listagem_Faturamento_"+ DTOS(Date())
	Local lFirst
	
	Private _oBrush  := TBrush():New( "" , ( 204 + ( 204 * 256 ) + ( 204 * 65536 ) )     )
	Private _nLin
	Private _nTotFat := 0
/*		
	// Query que retorna os totais faturadeos e devoluções mês a mês	
	cQry := " SELECT TESTE.ANOMES, SUM(TESTE.TOT_FAT) AS TOT_FAT, SUM(TESTE.TOT_DEV) AS TOT_DEV FROM ( " + cEnt
	cQry += " SELECT FT_FILIAL,FT_NFISCAL,FT_SERIE,FT_CLIEFOR,FT_LOJA, " + cEnt
	cQry += " ( " + cEnt
	cQry += " 	SELECT SUM(SFT2.FT_VALCONT)-SUM(SFT2.FT_VALIPI)-SUM(SFT2.FT_ICMSRET) AS TOT_FAT FROM " + RetSqlName("SFT") + " SFT2 " + cEnt
	cQry += " 	WHERE SFT2.D_E_L_E_T_ <> '*'  " + cEnt
	cQry += " 	AND SFT2.FT_CFOP IN ( " + GetMv("FB_SLISTFA") + ") " + cEnt
	cQry += " 	AND SFT2.FT_FILIAL  = SFT.FT_FILIAL " + cEnt
	cQry += " 	AND SFT2.FT_NFISCAL = SFT.FT_NFISCAL " + cEnt
	cQry += " 	AND SFT2.FT_SERIE   = SFT.FT_SERIE " + cEnt
	cQry += " 	AND SFT2.FT_CLIEFOR = SFT.FT_CLIEFOR " + cEnt
	cQry += " 	AND SFT2.FT_LOJA    = SFT.FT_LOJA	 " + cEnt
	cQry += " 	GROUP BY SFT2.FT_FILIAL,SFT2.FT_NFISCAL,SFT2.FT_SERIE,SFT2.FT_CLIEFOR,SFT2.FT_LOJA " + cEnt
	cQry += " 	 " + cEnt
	cQry += " ) AS TOT_FAT " + cEnt
	cQry += " , " + cEnt
	cQry += " (	 " + cEnt
	cQry += " 	SELECT SUM(SFT3.FT_VALCONT)-SUM(SFT3.FT_VALIPI)-SUM(SFT3.FT_ICMSRET) AS TOT_DEV FROM " + RetSqlName("SFT") + " SFT3 " + cEnt
	cQry += " 	WHERE SFT3.D_E_L_E_T_ <> '*'  " + cEnt
	cQry += " 	AND SFT3.FT_CFOP IN ( " + GetMv("FB_DLISTFA") + ") " + cEnt
	cQry += " 	AND SFT3.FT_FILIAL  = SFT.FT_FILIAL " + cEnt
	cQry += " 	AND SFT3.FT_NFISCAL = SFT.FT_NFISCAL " + cEnt
	cQry += " 	AND SFT3.FT_SERIE   = SFT.FT_SERIE " + cEnt
	cQry += " 	AND SFT3.FT_CLIEFOR = SFT.FT_CLIEFOR " + cEnt
	cQry += " 	AND SFT3.FT_LOJA    = SFT.FT_LOJA " + cEnt
	cQry += " 	GROUP BY SFT3.FT_FILIAL,SFT3.FT_NFISCAL,SFT3.FT_SERIE,SFT3.FT_CLIEFOR,SFT3.FT_LOJA " + cEnt

	cQry += " ) AS TOT_DEV ,SUBSTRING(SFT.FT_ENTRADA,1,6) AS ANOMES " + cEnt
	cQry += " FROM " + RetSqlName("SFT") + " SFT " + cEnt
	cQry += " WHERE SFT.D_E_L_E_T_ <> '*'  " + cEnt
	cQry += " AND SFT.FT_DTCANC = '' " + cEnt
	cQry += " AND SFT.FT_ENTRADA BETWEEN '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + "' " + cEnt
	cQry += " AND SFT.FT_FILIAL BETWEEN '" + mv_par04 + "' AND '" + mv_par04 + "' " + cEnt
	cQry += " AND SFT.FT_CFOP IN ("+ GetMv("FB_SLISTFA") + "," + GetMv("FB_DLISTFA") +")  " + cEnt
	cQry += " GROUP BY FT_FILIAL,FT_NFISCAL,FT_SERIE,FT_CLIEFOR,FT_LOJA,FT_ENTRADA " + cEnt
	cQry += " ) TESTE " + cEnt
	cQry += " GROUP BY TESTE.ANOMES " + cEnt
	cQry += " ORDER BY TESTE.ANOMES " + cEnt
*/	

cQry := " SELECT ANOMES, SUM(TOT_FAT) AS TOT_FAT, SUM(TOT_DEV) AS TOT_DEV FROM( " + cEnt
cQry += "  	SELECT SUBSTRING(SF22.F2_EMISSAO,1,6) AS ANOMES,SUM(SD22.D2_VALBRUT)-SUM(SD22.D2_VALIPI)-SUM(SD22.D2_ICMSRET) AS TOT_FAT, 0 AS TOT_DEV FROM " + RetSqlName("SF2") + " SF22  " + cEnt
cQry += " 			INNER JOIN " + RetSqlName("SD2") + " SD22 ON SD22.D2_FILIAL  = SF22.F2_FILIAL  " + cEnt
cQry += " 								  AND SD22.D2_DOC     = SF22.F2_DOC  " + cEnt
cQry += " 								  AND SD22.D2_SERIE   = SF22.F2_SERIE  " + cEnt
cQry += " 								  AND SD22.D2_CLIENTE = SF22.F2_CLIENTE  " + cEnt
cQry += " 								  AND SD22.D2_LOJA    = SF22.F2_LOJA  " + cEnt
cQry += "  	WHERE SF22.D_E_L_E_T_ <> '*'    " + cEnt
cQry += "	AND SD22.D_E_L_E_T_ <> '*' " + cEnt
cQry += "	AND SF22.F2_EMISSAO BETWEEN  '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + "' " + cEnt
cQry += "	AND SF22.F2_FILIAL BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' " + cEnt
cQry += "  	AND ( SD22.D2_CF  IN     ( " + GetMv("FB_SLISTFA") + ") " + cEnt
cQry += " 	OR SD22.D2_TES IN ( " +GetMv("FB_LISTES")+ " ) ) " + cEnt
cQry += " 	GROUP BY SUBSTRING(SF22.F2_EMISSAO,1,6)  " + cEnt


cQry += "	UNION " + cEnt

	
cQry += "  	SELECT SUBSTRING(SF13.F1_DTDIGIT,1,6) AS ANOMES,0 AS TOT_FAT, SUM(SD13.D1_TOTAL) AS TOT_DEV FROM " + RetSqlName("SF1") + " SF13  " + cEnt
cQry += " 				INNER JOIN " + RetSqlName("SD1") + " SD13 ON SD13.D1_FILIAL  = SF13.F1_FILIAL  " + cEnt
cQry += " 								  AND SD13.D1_DOC		  = SF13.F1_DOC  " + cEnt
cQry += " 								  AND SD13.D1_SERIE		  = SF13.F1_SERIE  " + cEnt
cQry += " 								  AND SD13.D1_FORNECE	  = SF13.F1_FORNECE  " + cEnt
cQry += " 								  AND SD13.D1_LOJA		  = SF13.F1_LOJA  " + cEnt
cQry += "  	WHERE SF13.D_E_L_E_T_ <> '*' " + cEnt
cQry += "	AND SD13.D_E_L_E_T_ <> '*'   " + cEnt
cQry += "  	AND SD13.D1_CF IN ( " + GetMv("FB_DLISTFA") + ") " + cEnt
cQry += "  	AND SF13.F1_TIPO = 'D' " + cEnt
cQry += "	AND SF13.F1_DTDIGIT BETWEEN '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + "' " + cEnt
cQry += "	AND SF13.F1_FILIAL BETWEEN  '" + mv_par03 + "' AND '" + mv_par04 + "' " + cEnt
cQry += "  	GROUP BY SUBSTRING(SF13.F1_DTDIGIT,1,6)  " + cEnt
cQry += "	) TESTE  " + cEnt
cQry += " GROUP BY ANOMES " + cEnt

	Memowrite("C:\temp\FB603FAT.txt",cQry)			
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQry), "TRB", .F., .T.)
	dbSelectArea("TRB")

	ProcRegua(TRB->(RecCount()))
	TRB->(dbGoTop())

	//U_ShowTRB("TRB")

	oFont06N := TFont():New( "Arial",, 06,,.T.)
	oFont06  := TFont():New( "Arial",, 06,,.F.)
	oFont07N := TFont():New( "Arial",, 07,,.T.)
	oFont07  := TFont():New( "Arial",, 07,,.F.)
	oFont08N := TFont():New( "Arial",, 08,,.T.)
	oFont08  := TFont():New( "Arial",, 08,,.F.)
	
	oFont09N := TFont():New( "Arial",, 09,,.T.)
	oFont09  := TFont():New( "Arial",, 09,,.F.)
	
	oFont11  := TFont():New( "Arial",, 11,,.F.)
	oFont11N := TFont():New( "Arial",, 11,,.T.)
	
	oFont12  := TFont():New( "Arial",, 12,,.F.)
	oFont12N := TFont():New( "Arial",, 12,,.T.)
	
	oFont14  := TFont():New( "Arial",, 14,,.F.)
	oFont14N := TFont():New( "Arial",, 14,,.T.)
	
	//Validacoes de setup
		
	cStartPath := "C:\temp\"
	_cNomePDF := "Listagem_Faturamento_"+ DTOS(Date())
	
	oRelat := FWMSPrinter():New(_cNomePDF,IMP_PDF,.F.,cStartPath,.T. /*lDisabeSetup*/,,@oRelat,,,,,.T.)
	//oRelat := FWMSPrinter():New("Listagem_Faturamento_"+ DTOS(Date()) ,IMP_PDF,.F., ,.T.)
	oRelat:SetResolution(72)
	//oRelat:SetLandscape()
	oRelat:SetPortrait()
	oRelat:SetPaperSize(9)
	oRelat:SetMargin(02,02,02,02)
	oRelat:SetFont(oFont06)
	//oRelat:SetUp()	
	oRelat:SetPaperSize(9)
	//oRelat:cPathPDF := "C:\TEMP\Listagem_Faturamento_"+ DTOS(Date())+".PDF"
			
	If TRB->(Eof())
		Alert('Sem informacoes a serem impressas!')
		TRB->(dbCloseArea())
		Return
	EndIf
	
	fImpCabec()
	lFirst := .T.
	_nLin := 165
	While !TRB->(EoF())
		
		// Titulos das colunas
		If lFirst					
			fImpTitulo()
			lFirst := .F.
		EndIf
		
		fImpItem()
																	
		TRB->(dbSkip())

	EndDo	
	
	fImpTotal()
	
	fImpRoda()
	
	oRelat:EndPage()
	oRelat:Preview()
	
	TRB->(dbCloseArea())

Return

/*/{Protheus.doc} fImpCabec
Função que gera o cabeçalho do relatório.
@type function
@author Bruno Silva
@since 04/04/2017
@version 1.0
@return Nil, Nulo
/*/Static Function fImpCabec()

	Local cLogo :=  "logoorc.jpg"//FisxLogo("1")
	Local cEmp  := AllTrim(SM0->M0_NOMECOM)
	Local cCnpj := cValToChar(Transform(AllTrim(SM0->M0_CGC),"@R 99.999.999/9999-99"))
	Local cInsE := AllTrim(SM0->M0_INSC)

	oRelat:StartPage()

	// Linha horizontal		
	oRelat:Line( 020, 05, 020, 590, , "-5")

	//logo
	//oRelat:SayBitmap(42,26,cLogo,184,44)
	oRelat:SayBitmap(42,440,cLogo,120,30)
	
	//FWMsPrinter(): SayAlign ( < nRow>, < nCol>, < cText>, [ oFont], [ nWidth], [ nHeigth], [ nClrText], [ nAlignHorz], [ nAlignVert ] )
	
	//Dados Empresa		
	/*
	oRelat:SayAlign( 25,  250 ,"Relatório de Listagem de Faturamento ", oFont14N,200 , 14,, 0, 0 )	
	oRelat:SayAlign( 48,  250 ,"Empresa: ", oFont11,60 , 14,, 0, 0 )	
	oRelat:SayAlign( 48,  290 ,cEmp , oFont11N,200 , 14,, 0, 0 )				
 	oRelat:SayAlign( 65,  250 ,"CNPJ: ", oFont11,60 , 14,, 0, 0 )
 	oRelat:SayAlign( 65,  280 ,cCnpj, oFont11N,80 , 14,, 0, 0 )		
 	oRelat:SayAlign( 65,  380 ,"Insc. Estadual: ", oFont11,60 , 14,, 0, 0 )	
 	oRelat:SayAlign( 65,  440 ,cInsE, oFont11N,100 , 14,, 0, 0 ) 	
 	oRelat:SayAlign( 82,  250 ,"Período: ", oFont11,60 , 14,, 0, 0 )	
 	oRelat:SayAlign( 82,  285 ,DTOC(MV_PAR01) + " até " +DTOC(MV_PAR02), oFont11N,130 , 14,, 0, 0 )
 	*/
oRelat:SayAlign( 25,  050 ,"Relatório de Listagem de Faturamento ", oFont14N,200 , 14,, 0, 0 )
oRelat:SayAlign( 48,  050 ,"Empresa: ", oFont11,60 , 14,, 0, 0 )
oRelat:SayAlign( 48,  090 ,cEmp , oFont11N,250 , 14,, 0, 0 )
oRelat:SayAlign( 65,  050 ,"CNPJ: ", oFont11,60 , 14,, 0, 0 )
oRelat:SayAlign( 65,  080 ,cCnpj, oFont11N,80 , 14,, 0, 0 )
oRelat:SayAlign( 65,  180 ,"Insc. Estadual: ", oFont11,60 , 14,, 0, 0 )
oRelat:SayAlign( 65,  240 ,cInsE, oFont11N,100 , 14,, 0, 0 )
oRelat:SayAlign( 82,  050 ,"Período: ", oFont11,60 , 14,, 0, 0 )
oRelat:SayAlign( 82,  085 ,DTOC(MV_PAR01) + " até " +DTOC(MV_PAR02), oFont11N,130 , 14,, 0, 0 )
 	
 	// Linha horizontal
oRelat:Line( 110, 05, 110, 590, , "-5")

	//box cinza ap
	//oRelat:FillRect({101, 22, 110, 833}, _oBrush)

Return

/*/{Protheus.doc} fImpTitulo
Funcao que faz a impressao dos titulos das colunas.
@type function
@author Bruno Silva
@since 05/04/2017
@version 1.0
@return Nil, Nulo
/*/Static Function fImpTitulo()
	
	//box cinza 
	//oRelat:FillRect({150, 160, 165, 440}, _oBrush)

	//box Mes Referencia
	oRelat:Box(150,160,165,300)		
	//box cinza 
	oRelat:FillRect({151, 161, 164, 299}, _oBrush)
	oRelat:SayAlign( 153,  165 ,"Mês referência", oFont11N,80 , 14,, 0, 0 )
	
	
	// Box Faturamento
	oRelat:Box(150,300,165,440)
	//box cinza 
	oRelat:FillRect({151, 301, 164, 439}, _oBrush)
	oRelat:SayAlign( 153,  305 ,"Faturamento", oFont11N,60 , 14,, 0, 0 )
		
Return


Static Function fImpItem()
	Local cQuant  := Transform(TRB->TOT_FAT - TRB->TOT_DEV,"@E 999,999,999.99")
	Local cMesRef := fNomeMes(SubStr(TRB->ANOMES,5,2)) + "/" + SubStr(TRB->ANOMES,1,4)		
	
	If _nLin >= 670
		_nLin := 165
		fImpTitulo()
	EndIf	
	
	// Box Mes Ref
	oRelat:Box(_nLin,160,_nLin+15,300)
	oRelat:SayAlign( _nLin+3,  165 ,cMesRef, oFont11,100 , 14,, 0, 0 )
	 
	// Box Faturamento	
	oRelat:Box(_nLin,300,_nLin+15,440)		
	oRelat:SayAlign( _nLin+3,  375 ,cQuant, oFont11,220 , 14,, 3, 0 )
 	 	
 	_nLin += 15
 	
 	_nTotFat += (TRB->TOT_FAT - TRB->TOT_DEV) 	 	
	 	  	 	 				
Return

/*/{Protheus.doc} fImpTotal
Funcao que faz a impressao do total faturado.
@type function
@author Bruno Silva
@since 05/04/2017
@version 1.0
@return Nil, Nulo
/*/Static Function fImpTotal()
	Local cTotal := Transform(_nTotFat,"@E 999,999,999.99")
	oRelat:Box(_nLin,300,_nLin+15,440)
	oRelat:SayAlign( _nLin+3,  375 ,cTotal, oFont11,220 , 14,, 3, 0 )
Return

/*/{Protheus.doc} fNomeMes
Funcao que retorna o mes em extenso e o anoo da data.
@type function
@author bruno.silva
@since 30/03/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function fImpRoda()
	Local cData := "Nova Petrópolis, "
	// Data
	cData += cValtoChar(Day(dDataBase)) + " de "
	//alert(cValtoChar(Month(dDataBase)))
	cData += CapitalAce(fNomeMes(cValtoChar(Month(dDataBase)))) + " de " + cValtoChar(Year(dDataBase)) +"."
	
	oRelat:SayAlign( 670,  340 ,cData, oFont12,200 , 14,, 1, 0 )
	
	// Assinaturas
	oRelat:Line( 740, 65, 740, 65+220, , "-5")
	oRelat:SayAlign( 745,  65 ,Alltrim(Upper(MV_PAR05)), oFont14,220 , 14,, 2, 0 )
	oRelat:SayAlign( 758,  65 ,Alltrim(Upper(MV_PAR06)), oFont12,220 , 14,, 2, 0 )
	oRelat:SayAlign( 771,  65 ,"CPF "+ Transform(MV_PAR07,"999.999.999-99"), oFont11,220 , 14,, 2, 0 )
		
	oRelat:Line( 740, 330, 740, 330+220, , "-5")
	oRelat:SayAlign( 745, 330 ,Alltrim(Upper(MV_PAR08)), oFont14,220 , 14,, 2, 0 )
	oRelat:SayAlign( 758, 330 ,Alltrim(Upper(MV_PAR09)), oFont12,220 , 14,, 2, 0 )
	oRelat:SayAlign( 771, 330 ,"CPF "+ Transform(MV_PAR10,"999.999.999-99"), oFont11,220 , 14,, 2, 0 )	
Return

/*/{Protheus.doc} fNomeMes
Funcao que retorna o mes em extenso e o anoo da data.
@type function
@author bruno.silva
@since 30/03/2017
@version 1.0
@return cNomeMes, Mês por estenso.
/*/Static Function fNomeMes(cMes)

	Local cNomeMes := ""
	
	If cMes == "01" .Or. cMes == "1" 
		cNomeMes := "JANEIRO"
	ElseIf cMes == "02" .Or. cMes == "2"
		cNomeMes := "FEVEREIRO"
	ElseIf cMes == "03"	 .Or. cMes == "3"
		cNomeMes := "MARÇO"
	ElseIf cMes == "04"	 .Or. cMes == "4"
		cNomeMes := "ABRIL"
	ElseIf cMes == "05"	 .Or. cMes == "5"
		cNomeMes := "MAIO"
	ElseIf cMes == "06"	 .Or. cMes == "6"
		cNomeMes := "JUNHO"
	ElseIf cMes == "07"	 .Or. cMes == "7"
		cNomeMes := "JULHO"
	ElseIf cMes == "08"	 .Or. cMes == "8"
		cNomeMes := "AGOSTO"
	ElseIf cMes == "09"	 .Or. cMes == "9"
		cNomeMes := "SETEMBRO"
	ElseIf cMes == "10"	 
		cNomeMes := "OUTUBRO"
	ElseIf cMes == "11"	 
		cNomeMes := "NOVEMBRO"
	ElseIf cMes == "12"	 
		cNomeMes := "DESEMBRO"
	EndIf

	//cNomeMes += "/"+ SubStr(TRB->ANOMES,1,4)
Return cNomeMes



/*/{Protheus.doc} ValidPerg
Funcao que faz a manutenção das perguntas no arquivo SX1.
@type function
@author Bruno Silva
@since 28/03/2017
@version 1.0
@return Nil, Nulo
/*/
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local i
	Local _j
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO           DEC  PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME
	AADD (_aRegs, {cPerg, "01"  , "Dt Faturam. De "      , "" , "",  "mv_ch1", "D", 10    			,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "02"  , "Dt Faturam. Ate "     , "" , "",  "mv_ch2", "D", 10      		,  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})
	
	AADD (_aRegs, {cPerg, "03"  , "Filial De "           , "" , "",  "mv_ch3", "C", 4      			,  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SM0"    , ""})
	AADD (_aRegs, {cPerg, "04"  , "Filial De "           , "" , "",  "mv_ch4", "C", 4      			,  0,    0,  "G", ""  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","SM0"    , ""})
	
	AADD (_aRegs, {cPerg, "05"  , "Nome Sócio Adm."      , "" , "",  "mv_ch5", "C", 60      		,  0,    0,  "G", ""  , "mv_par05",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "06"  , "Cargo Sócio Adm."     , "" , "",  "mv_ch6", "C", 40     			,  0,    0,  "G", ""  , "mv_par06",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "07"  , "CPF Sócio Adm."       , "" , "",  "mv_ch7", "C", 14              ,  0,    0,  "G", ""  , "mv_par07",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , "","", "","@E 999.999.999-99"})
	
	AADD (_aRegs, {cPerg, "08"  , "Nome Contador Resp."  , "" , "",  "mv_ch8", "C", 60      		,  0,    0,  "G", ""  , "mv_par08",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "09"  , "CRC Contador Resp."   , "" , "",  "mv_ch9", "C", 40     		    ,  0,    0,  "G", ""  , "mv_par09",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "","   "    , ""})
	AADD (_aRegs, {cPerg, "10"  , "CPF Contador Resp."   , "" , "",  "mv_cha", "C", 14              ,  0,    0,  "G", ""  , "mv_par10",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "","   "    , "","", "","@E 999.999.999-99"})
			
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	//AADD(_aHelp, {"01", {"Selecione o número do Pedido de Compra. ", "                                        ", "                                        "}})
	//AADD(_aHelp, {"02", {"Selecione o número do Pedido de Compra. ", "                                        ", "                                        "}})		

	SX1->(DbSetOrder(1))
	For _i := 1 to Len(_aRegs)
		Reclock("SX1",!SX1->(MsSeek(cPerg+_aRegs[_i,2])))
		For _j := 1 to FCount()
            //Grava os dados do array nos campos, menos CNT e PRESEL.
			If _j <= Len(_aRegs[_i]) .and. left(fieldname(_j), 6) != "X1_CNT" .and. fieldname(_j) != "X1_PRESEL"
				FieldPut(_j,_aRegs[_i,_j])
			Endif
		Next
		MsUnlock()
	Next
	
	// Gera helps das perguntas
	For i := 1 to Len(_aHelp)
		PutSX1Help("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next
	
Return



 