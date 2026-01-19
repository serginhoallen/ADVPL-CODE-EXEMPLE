#Include "protheus.ch"
#Include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GTCORE01     º Autor ³ Dario Jr	        º Data ³  02/12/17º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³RELATORIO DE PEDIDOS DE COMPRAS PENDENTES DE APROVAÇÃO      º±± 
±±?       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ APROVADORES DE PEDIDO DE COMPRAS                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


/*/{Protheus.doc} GTCORE01
RELATORIO DE PEDIDOS DE COMPRAS PENDENTES DE APROVAÇÃO
@author DARIO JR
@since 02/12/2017
@version 1.0
@table SC7,SY1,SA2,SE4,SCR,SAK,SAL
/*/

USER FUNCTION	GTCORE01()

LOCAL	oReport	:=	Nil
PRIVATE	cPerg	:=	PADR("GTCORE01", Len(SX1->X1_GRUPO), " ")

ValidPerg()

If	!Pergunte(cPerg,.T.)
	Return()
EndIf

oReport := ReportDef()

oReport:PrintDialog()

RETURN
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION	ReportDef()
	LOCAL	oReport
	LOCAL	oSection1 := NIL
	
	oReport := TReport():New("GTCORE01","PEDIDOS DE COMPRAS PENDENTES DE APROVAÇÃO",;
						cPerg,{|oReport| PrintReport(oReport)},;
						"Este relatorio ira imprimir a relacao dos Pedidos de Compras pendentes de aprovação.")
	
	oReport:SetTotalInLine(.F.)
	oReport:HideParamPage()
	oReport:SetPortrait()
	//oReport:SetLandscape()     	
	
	//	Criação da Seção 1 do Relatório
	oSection1 := TRSection():New(oReport,"Pedidos",{"SCR","SC7","SY1","SAK","SAL","SA2","SE4"})
	oSection1:SetTotalInLine(.F.)	

	//	Criação da Seção 2 do Relatório
	oSection2 := TRSection():New(oReport,"Itens do Pedido",{"SCR","SC7","SY1","SAK","SAL","SA2","SE4"})
	oSection2:SetTotalInLine(.F.)	
	
	//	Criação das Celulas da Seção 1 do Relatório
	TRCell():new(oSection1, "C7_FILIAL"	,"QRY"	,'FILIAL'		,,,,)
	TRCell():new(oSection1, "C7_NUM"	,"QRY"	,'NUM. PEDIDO'	,,,,)
	TRCell():new(oSection1, "A2_NREDUZ"	,"QRY"	,'FORNECEDOR'	,,,,)
	TRCell():new(oSection1, "C7_EMISSAO","QRY"	,'EMISSAO'		,,,,)
	TRCell():new(oSection1, "E4_DESCRI"	,"QRY"	,'COND. PAGTO'	,,,,)
	TRCell():new(oSection1, "AK_NOME"	,"QRY"	,'APROVADOR'	,,,,)
	TRCell():new(oSection1, "AL_DESC"	,"QRY"	,'GRUPO APROV.'	,,,,)
	TRCell():new(oSection1, "AL_NIVEL"	,"QRY"	,'NIVEL APROV.'	,,,,)
	TRCell():new(oSection1, "AL_NOME"	,"QRY"	,'APROV. ORIG.'	,,,,)
	TRCell():new(oSection1, "E4_CODIGO"	,"QRY"	,'DIAS REST.'	,,,,)
	
	//	Criação das Celulas da Seção 2 do Relatório
	TRCell():new(oSection2, "Y1_NOME"	,"QRY"	,'SOLICITANTE'	,,,,)
	TRCell():new(oSection2, "C7_ITEM"	,"QRY"	,'ITEM'			,,,,)
	TRCell():new(oSection2, "C7_DESCRI"	,"QRY"	,'DESCR. PROD.'	,,,,)
	TRCell():new(oSection2, "C7_QUANT"	,"QRY"	,'QUANTIDADE'	,,,,)			
	TRCell():new(oSection2, "C7_TOTAL"	,"QRY"	,'TOTAL'		,,,,)
	TRCell():new(oSection2, "C7_OBS"	,"QRY"	,'OBSERVAÇÕES'	,,,,)

	//	Quebra por seção
	oSection1:SetPageBreak(.T.)
	oSection1:SetTotalText(" ")	
	
RETURN	oReport
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////////////////////////////////////////////
STATIC FUNCTION	PrintReport(oReport)

	Local	cQry		:=	""
	Local	oSection1	:=	oReport:Section(1)
	Local	oSection2	:=	oReport:Section(2)
	Local	_cEnt		:=	Chr(13)	+	Chr(10)						
	
	cQry := "	SELECT																		"	+	_cEnt
	cQry += "		C7_FILIAL	AS	'FILIAL'												,"	+	_cEnt
 	cQry += "		C7_NUM		AS	'NUM_PEDIDO'											,"	+	_cEnt
 	cQry += "		C7_ITEM		AS	'ITEM'													,"	+	_cEnt
 	cQry += "		C7_DESCRI	AS	'DESCR_PROD'											,"	+	_cEnt
 	cQry += "		C7_QUANT	AS	'QUANTIDADE'											,"	+	_cEnt
 	cQry += "		C7_TOTAL	AS	'TOTAL'													,"	+	_cEnt
 	cQry += "		C7_OBS		AS	'OBSERVACOES'											,"	+	_cEnt
 	cQry += "		A2_NREDUZ	AS	'FORNECEDOR'											,"	+	_cEnt
 	cQry += "		Y1_NOME		AS	'SOLICITANTE'											,"	+	_cEnt
 	cQry += "		C7_EMISSAO	AS	'EMISSAO'												,"	+	_cEnt
 	cQry += "		E4_CODIGO	AS	'COD_COND_PAGTO'										,"	+	_cEnt
 	cQry += "		E4_DESCRI	AS	'COND_PAGTO'											,"	+	_cEnt
 	cQry += "		AK_NOME		AS	'APROVADOR'												,"	+	_cEnt
 	cQry += "		AL_DESC		AS	'GRUPO_APROV'											,"	+	_cEnt
 	cQry += "		AL_NIVEL	AS	'NIVEL_APROV'											,"	+	_cEnt
 	cQry += "		AL_NOME		AS	'APROV_ORIG'											"	+	_cEnt
 	cQry += "	FROM			SC7010														"	+	_cEnt
 	cQry += "		INNER JOIN	SY1010														"	+	_cEnt
 	cQry += "		ON			Y1_FILIAL			=	SUBSTRING(C7_FILIAL,1,4)			"	+	_cEnt
 	cQry += "		AND			Y1_USER				=	C7_USER								"	+	_cEnt
 	cQry += "		INNER JOIN	SA2010														"	+	_cEnt
 	cQry += "		ON			A2_COD				=	C7_FORNECE							"	+	_cEnt
 	cQry += "		AND			A2_LOJA				=	C7_LOJA								"	+	_cEnt
 	cQry += "		INNER JOIN	SE4010														"	+	_cEnt
 	cQry += "		ON			E4_CODIGO			=	C7_COND								"	+	_cEnt
 	cQry += "		INNER JOIN	SCR010														"	+	_cEnt
 	cQry += "		ON			CR_FILIAL			=	C7_FILIAL							"	+	_cEnt
 	cQry += "		AND			CR_NUM				=	C7_NUM								"	+	_cEnt
 	cQry += "		INNER JOIN	SAK010														"	+	_cEnt
 	cQry += "		ON			AK_FILIAL			=	CR_FILIAL							"	+	_cEnt
 	cQry += "		AND			AK_USER				=	CR_USER								"	+	_cEnt
 	cQry += "		INNER JOIN	SAL010														"	+	_cEnt
 	cQry += "		ON			AL_FILIAL			=	CR_FILIAL							"	+	_cEnt
 	cQry += "		AND			(AL_USER			=	CR_USER	OR	AL_USER	=	CR_USERORI)	"	+	_cEnt
 	cQry += "		AND			AL_NIVEL			=	CR_NIVEL							"	+	_cEnt
 	cQry += "	WHERE			C7_FILIAL			BETWEEN	'"	+	MV_PAR01		+	"'	AND	'"	+	MV_PAR02		+	"'		"	+	_cEnt
 	cQry += "		AND			C7_EMISSAO			BETWEEN	'"	+	DTOS(MV_PAR03)	+	"'	AND	'"	+	DTOS(MV_PAR04)	+	"'		"	+	_cEnt
 	cQry += "		AND			C7_NUM				BETWEEN	'"	+	MV_PAR05		+	"'	AND	'"	+	MV_PAR06		+	"'"			+	_cEnt
 	cQry += "		AND			C7_QUJE				<	C7_QUANT							"	+	_cEnt
 	cQry += "		AND			C7_CONAPRO			=	'B'									"	+	_cEnt
 	cQry += "		AND			CR_DATALIB			=	''									"	+	_cEnt
 	cQry += "		AND			SCR010.D_E_L_E_T_	=	''									"	+	_cEnt
 	cQry += "		AND			SAK010.D_E_L_E_T_	=	''									"	+	_cEnt
 	cQry += "		AND			SAL010.D_E_L_E_T_	=	''									"	+	_cEnt
 	cQry += "		AND			SC7010.D_E_L_E_T_	=	''									"	+	_cEnt
	cQry += "	ORDER BY		FILIAL,SOLICITANTE,APROVADOR,NIVEL_APROV,APROV_ORIG			"	+	_cEnt
	
	MemoWrite("C:\temp\GTCORE01.txt", cQry)

	//Se o alias estiver aberto, irei fechar, isso ajuda a evitar erros
	If Select("QRY") <> 0
		DbSelectArea("QRY")
		QRY->(dbCloseArea())
	EndIf
	
	TCQUERY cQry NEW ALIAS "QRY"
	
	dbSelectArea("QRY")
	QRY->(dbGoTop())	
	Count to nCount
	oReport:SetMeter(nCount)
	QRY->(dbGoTop())	

	//Irei percorrer todos os registros
	While ! QRY->(Eof())
		
		If oReport:Cancel()
			MsgAlert("Impressão cancelada pelo usuário.")
			Exit
		EndIf
		
		cDiaRest	:=		POSICIONE("SE4",1,XFILIAL("SE4") + QRY->COD_COND_PAGTO,"E4_COND")
		cDiaRest	:=		SUBSTR(cDiaRest,1,IIF(AT(',',cDiaRest) <> 0,AT(',',cDiaRest),LEN(cDiaRest)))
		cDiaRest	:=		VAL(cDiasRest)
		
		oSection1:Init()
		oReport:IncMeter()
		IncProc("Imprimindo Pedido"+ Alltrim(QRY->(NUM_PEDIDO)))

		oSection1:Cell("C7_FILIAL"):SetValue(QRY->FILIAL)
		oSection1:Cell("C7_NUM"):SetValue(QRY->NUM_PEDIDO)
		oSection1:Cell("A2_NREDUZ"):SetValue(QRY->FORNECEDOR)
		oSection1:Cell("C7_EMISSAO"):SetValue(QRY->EMISSAO)
		oSection1:Cell("E4_DESCRI"):SetValue(QRY->COND_PAGTO)
		oSection1:Cell("E4_CODIGO"):SetValue(cDiasRest)
		oSection1:Cell("AK_NOME"):SetValue(QRY->APROVADOR)
		oSection1:Cell("AL_DESC"):SetValue(QRY->GRUPO_APROV)
		oSection1:Cell("AL_NIVEL"):SetValue(QRY->NIVEL_APROV)
		oSection1:Cell("AL_NOME"):SetValue(QRY->APROV_ORIG)
		oSection1:Cell("AL_NOME"):SetValue(QRY->APROV_ORIG)
		oSection1:Printline()
		
			oSection2:Init()
			oReport:IncMeter()
		
			IncProc("Imprimindo Item"+ Alltrim(QRY->(NUM_PEDIDO + "" +  ITEM)))
			oSection2:Cell("Y1_NOME"):SetValue(QRY->SOLICITANTE)
			oSection2:Cell("C7_ITEM"):SetValue(QRY->ITEM)
			oSection2:Cell("C7_DESCRI"):SetValue(QRY->DESCR_PROD)
			oSection2:Cell("C7_QUANT"):SetValue(QRY->QUANTIDADE)			
			oSection2:Cell("C7_TOTAL"):SetValue(QRY->TOTAL)
			oSection2:Cell("C7_OBS"):SetValue(QRY->OBSERVACOES)
			
			oSection2:Printline()
			oSection2:Finish()
			oReport:ThinLine()
 		QRY->(dbSkip()) 				 		 		 				
	Enddo

	oSection1:Finish()

Return


// -- Perguntas SX1
Static Function ValidPerg()
	Local _aHelp := {}
	Local _aRegs := {}
	Local _i
	Local _j
	
   //GRUPO  ORDEM    PERGUNTA                              SPA ENG VARIAVEL  TP   TAMANHO                   DEC PRES   GSC VALID  VAR01      DEF01 DEFSPA  DEFENG   CNT01   VAR02    DEF02  DEFSPA2   DEFENG2   CNT02    VAR03          DEF03     DEFSPA3       DEFENG3        CNT03    VAR04      DEF04  DEFSPA4   DEFENG4  CNT04   VAR05      DEF05      DEFSPA5          DEFENG5  CNT05   F3   PYME
	AADD (_aRegs, {cPerg, "01"  , "Filial de "         , "" , "",  "mv_ch1", "C", 6                       ,  0,    0,  "G", ""  , "mv_par01",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "02"  , "Filial ate "        , "" , "",  "mv_ch2", "C", 6                       ,  0,    0,  "G", ""  , "mv_par02",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})				
	AADD (_aRegs, {cPerg, "03"  , "Dt Emi. Ped. de "   , "" , "",  "mv_ch3", "D", 8                       ,  0,    0,  "G", ""  , "mv_par03",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "04"  , "Dt Emi. Ped. até "  , "" , "",  "mv_ch4", "D", 8                       ,  0,    0,  "G", ""  , "mv_par04",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",    "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "05"  , "Num. Ped. de "      , "" , "",  "mv_ch5", "C", 3                       ,  0,    0,  "G", ""  , "mv_par05",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "",""    , ""})
	AADD (_aRegs, {cPerg, "06"  , "Num. Ped. até "     , "" , "",  "mv_ch6", "C", 3                       ,  0,    0,  "G", ""  , "mv_par06",  "" ,  "",   "",  "",  "",    "",  "",      "",      "", "",      "",       "",           "",  "",  "",     "",    "",    "",  "",  "",   "",     "",        "", "",""    , ""})		
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelp = {}
	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	AADD(_aHelp, {"01", {"Informe a filial inicial.               ", "                                        ", "                                        "}})
	AADD(_aHelp, {"02", {"Informe a filial final.                 ", "                                        ", "                                        "}})
	AADD(_aHelp, {"03", {"Informe a data inicial do período de Emissao do Pedido", "                                        ", "                                        "}})
	AADD(_aHelp, {"04", {"Informe a data final do período de Emissao do Pedido.      ", "                                        ", "                                        "}})
	AADD(_aHelp, {"05", {"Informe o Pedido inicial.                  ", "                                        ", "                                        "}})
	AADD(_aHelp, {"06", {"Informe o Pedido final.                    ", "                                        ", "                                        "}})	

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
		PutSX1Help ("P." + alltrim(cPerg) + _aHelp [i, 1] + ".", _aHelp [i, 2], {}, {})
	Next

Return