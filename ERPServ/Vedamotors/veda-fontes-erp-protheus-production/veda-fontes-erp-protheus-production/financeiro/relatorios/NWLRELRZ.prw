#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOPCONN.CH'

User Function NWLRELRZ()
	
	Private cPerg := "NWLRELRZ"
	
	AjustaSX1(cPerg)
	
	Pergunte(cPerg,.T.)
	
	If mv_par05 == 1
		// Monta a Estrutura do TReport
		oReport := ReportDef()
		// Print Dialog = Janela de Impresão....
		oReport:PrintDialog()
	Else
		//Chama o mesmo relatorio por enquanto
		// Monta a Estrutura do TReport
		oReport := ReportDef()
		// Print Dialog = Janela de Impresão....
		oReport:PrintDialog()
//	
//		// Monta a Estrutura do TReport
//		oReportS := SReportDef()
//		// Print Dialog = Janela de Impresão....
//		oReportS:PrintDialog()
	EndIf

Return

// Monta  a Estrutura do TReport
Static Function ReportDef()
	***************************
	
	Private oReport
	
	//Declaração do Objeto TReport
	oReport := TReport():NEW("NWLRELRZ" ,"Razonete por Processo - Analítico" ,cPerg, {|oReport|PrintReport(oReport)} ,"")
	
	oReport:lHeaderVisible:= .T. // Habilita a impressao do Cabeçalho
	oReport:lFooterVisible:= .T. // Habilita a impressao do Rodapé
	oReport:SetTotalInLine(.F.)
	oReport:setlandscape()
	oReport:cFontBody := "Courier New"
	oReport:nFontBody := 8
	
	//Declaração da Secção
	// Section de OP
	//oSecZ0 := TRSection():New(oReport,"Natureza", {"SED,SW6"})
	oSecZ0 := TRSection():New(oReport,"Natureza", {"SED,CTD"})
	TRCELL():NEW(oSecZ0 , "ED_CODIGO"  , "SED" , "Código"     ,,50)
	TRCELL():NEW(oSecZ0 , "ED_DESCRIC" , "SED" , "OP"         ,,100)
	TRCELL():NEW(oSecZ0 , "ED_OPOBSE"  , "SED" , "Observacao" ,,210)
	TRCELL():NEW(oSecZ0 , "SALDO"      , "SED" , "Saldo"      ,,1000,.F.,,,,)
	
	oSecZ1 := TRSection():New(oSecZ0, "Titulos" , {"SE5"})
	TRCELL():NEW(oSecZ1 , "E5_RECPAG"  , "SE5" , "Carteira"   ,,20,.F.,,,,)
	TRCELL():NEW(oSecZ1 , "E5_DATA"    , "SE5" , "Emissão"    ,,25,.F.,,,,)
	TRCELL():NEW(oSecZ1 , "E5_NUMERO"  , "SE5" , "Titulo"     ,,30,.F.,,,,)
	TRCELL():NEW(oSecZ1 , "E5_TIPO"    , "SE5" , "Tipo"       ,,20,.F.,,,,)
	TRCELL():NEW(oSecZ1 , "E5_PARCELA" , "SE5" , "Parcela"    ,,15,.F.,,,,)
	TRCELL():NEW(oSecZ1 , "E5_DATAB"   , "SE5" , "Baixa"      ,,25,.F.,,,,)
	TRCELL():NEW(oSecZ1 , "E5_CLIFOR"  , "SE5" , "Histórico"  ,,TamSx3("E5_HISTOR")[1],.F.,,,,)
	TRCELL():NEW(oSecZ1 , "E5_VALORD"  , "SE5" , "Debito"     ,"@E 999,999,999.99999",TamSx3("E2_VLCRUZ")[1]+5,.F.,,,,"RIGHT")
	TRCELL():NEW(oSecZ1 , "E5_VALORC"  , "SE5" , "Crédito"    ,"@E 999,999,999.99999",TamSx3("E2_VLCRUZ")[1]+5,.F.,,,,"RIGHT")
	TRCELL():NEW(oSecZ1 , "E5_VALOR"   , "SE5" , "Valor"      ,"@E 999,999,999.99999",TamSx3("E2_VLCRUZ")[1]+5,.F.,,,,"RIGHT")
	
	// Não Imprime a Pagina de Parametros por padrão.
	oReport:lParamPage := .F.
	oReport:GetOrientation(1)
	oSecZ0:SetLeftMargin(1)
	oSecZ1:SetLeftMargin(2)

Return oReport

// Função que processa os Dados.
Static Function PrintReport(oReport)
	local oFont16N  := TFont():New("ARIAL",16,16,,.T.,,,,.T.,.F.)
	Local nLin      := 0
	Local ncol      := 0
	local oFont12N  := TFont():New("ARIAL",12,12,,.T.,,,,.T.,.F.)
	Local iCountReg := 0
	
	Local aSaldoIt := {}
	
	Private cTitulo:= "RAZONETE POR OP"
	Private oSecZ0 := oReport:Section(1)
	Private oSecZ1 := oReport:Section(1):Section(1)
	Private cArm   :=""
	Private nSal   := 0
	
	// Pega o proximo alias disponivel
	cAliasZ0 := GetNextAlias()

	cQuery := " SELECT DISTINCT(E1_ZCODOP) CODIGO, CTD_ITEM CONTA " + CRLF
	cQuery += " FROM " + RetSqlName("SE1") + " SE1" + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("CTD") + " CTD ON CTD.CTD_FILIAL = SE1.E1_FILIAL AND CTD.CTD_ITEM = SE1.E1_ZCODOP AND CTD.D_E_L_E_T_ = '' " + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("SA1") + " SA1 ON (SA1.A1_COD = SE1.E1_CLIENTE)" + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " SE1.D_E_L_E_T_ = '' AND " + CRLF
	cQuery += " SE1.E1_FILIAL = '" + xFilial("SE1") + "' AND" 
	cQuery += " E1_ZCODOP BETWEEN '" +mv_par01+ "' AND '"+mv_par02+"' AND " + CRLF
	cQuery += " E1_EMISSAO BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' AND " + CRLF
	cQuery += " E1_CLIENTE BETWEEN '" +mv_par06+ "' AND '"+mv_par08+"' AND " + CRLF	
	cQuery += " E1_LOJA BETWEEN '" +mv_par07+ "' AND '"+mv_par09+"' AND " + CRLF
	cQuery += " E1_ZCODOP <> ' ' " + CRLF
	//cQuery += " E1_BAIXA <> '' " + CRLF
	
	cQuery += " UNION  " + CRLF
	
	cQuery += " SELECT DISTINCT(E2_ZCODOP) CODIGO, CTD_ITEM CONTA " + CRLF
	cQuery += " FROM " + RetSqlName("SE2") + " SE2 " + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("CTD") + " CTD ON CTD.CTD_FILIAL = SE2.E2_FILIAL AND CTD.CTD_ITEM = SE2.E2_ZCODOP AND CTD.D_E_L_E_T_ = '' " + CRLF	
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("SA2") + " SA2 ON (SA2.A2_COD = SE2.E2_FORNECE) " + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " SE2.D_E_L_E_T_ = '' AND " + CRLF
	cQuery += " SE2.E2_FILIAL = '" + xFilial("SE2") + "' AND"
	cQuery += " E2_ZCODOP BETWEEN '" +mv_par01+ "' AND '"+mv_par02+"' AND " + CRLF
	cQuery += " E2_EMISSAO BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' AND " + CRLF
	cQuery += " E2_ZCODOP <> ' ' " + CRLF 
	//cQuery += " E2_BAIXA <> '' " + CRLF

	cQuery += " UNION  " + CRLF

	cQuery += " SELECT DISTINCT(E5_ZCODOP) CODIGO, CTD_ITEM CONTA " + CRLF
	cQuery += " FROM " + RetSqlName("SE5") + " SE5 " + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("CTD") + " CTD ON CTD.CTD_FILIAL = SE5.E5_FILIAL AND CTD.CTD_ITEM = SE5.E5_ZCODOP AND CTD.D_E_L_E_T_ = '' " + CRLF	
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("SA1") + " SA1 ON (SA1.A1_COD = SE5.E5_CLIENTE) " + CRLF
	cQuery += " WHERE "  + CRLF
	cQuery += " SE5.D_E_L_E_T_ = '' AND " + CRLF
	cQuery += " SE5.E5_FILIAL = '" + xFilial("SE5") + "' AND"
	cQuery += " E5_ZCODOP BETWEEN '" +mv_par01+ "' AND '"+mv_par02+"' AND " + CRLF
	cQuery += " E5_DATA BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' AND" + CRLF
	cQuery += " E5_CLIFOR BETWEEN '" +mv_par06+ "' AND '"+mv_par08+"' AND " + CRLF	
	cQuery += " E5_LOJA BETWEEN '" +mv_par07+ "' AND '"+mv_par09+"' AND " + CRLF
	cQuery += " E5_ZCODOP <> ' ' " + CRLF
	cQuery += " ORDER BY CODIGO"	 + CRLF
		
	If Select(cAliasZ0) <> 0
		(cAliasZ0)->(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasZ0,.T.,.T.)
	
	//Conta qtd de registros
	Count to nQtd01
	
	//SetRegua()
	ProcRegua(nQtd01)
	
	(cAliasZ0)->(dbGoTop())
	
	If nQtd01 > 0
		i:=1
		oSecZ0:Init()
		While !(cAliasZ0)->(EOF())
		
			//Se não achar item contabil cadastrado com o codigo do processo
			CTD->(dbSetOrder(1))
			IF !CTD->(DbSeek(xFilial("CTD")+ Alltrim((cAliasZ0)->CODIGO) ) )
				(cAliasZ0)->(dbSkip())
				Loop							
			Endif
			
			oSecZ0:Cell("ED_CODIGO"):SetValue((cAliasZ0)->CODIGO)
						
			oSecZ0:Cell("ED_DESCRIC"):SetValue( (cAliasZ0)->CODIGO )
			
			oSecZ0:Cell("ED_OPOBSE"):SetValue( "" ) //Observação

			nSalCont := SALDOITEM("ZZZZZZZZZZZZZZZZZZZ","ZZZZZZZZZ",Alltrim((cAliasZ0)->CONTA),mv_par04,"01","1",1)

			nSaldoAnt:=FinNat1((cAliasZ0)->CODIGO,CTOD('01/01/00'),(mv_par03-1),1,1,.T.,.F.)
			
			oSecZ0:Cell("SALDO"):SetValue(Alltrim("Saldo Anterior: "+Alltrim(Transform(nSaldoAnt,"@E 999,999,999.99"))))
			
			oReport:Line()
			oSecZ0:PrintLine()
			cAliasZ1 := GetNextAlias()
			If Select(cAliasZ1) <> 0
				(cAliasZ1)->(dbCloseArea())
			EndIf
			
			cQuery1:="	SELECT '' DATA1,E5_RECPAG CART,E5_NUMERO TITULO,E5_HISTOR CLIFOR,E5_LOJA LOJA,E5_VALOR VALOR,E5_DATA B,E5_PARCELA P, 'SE5' TAB,E5_MOEDA TIP,E5_MOTBX MOTBX, E5_TIPO TIPO " + CRLF
			cQuery1+="	FROM "+RetSqlName("SE5")+" SE5 WHERE " + CRLF 
			cQuery1+="	E5_FILIAL = '"+xFilial("SE5")+"' " + CRLF
			cQuery1+="	AND E5_DATA BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' " + CRLF
			cQuery1+="	AND (E5_ZCODOP = '"+(cAliasZ0)->CODIGO+"') " + CRLF
			cQuery1+="	AND SE5.D_E_L_E_T_='' " + CRLF
			cQuery1+="	AND SE5.E5_SITUACA <> 'C' " + CRLF
			cQuery1+="	AND ( E5_MOTBX IN ('NOR','DEB','DEP','EXP','CMP','   ') OR (E5_MOTBX ='CMP' AND E5_TIPO <> 'PA')) " + CRLF
			cQuery1+="	ORDER BY B, SE5.R_E_C_N_O_ " + CRLF
			
			If Select(cAliasZ1) <> 0
				(cAliasZ1)->(dbCloseArea())
			EndIf
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery1),cAliasZ1,.T.,.T.)
			
			(cAliasZ1)->(dbGoTop())
			lCabConv:= .F. // Imprime cabeçalho do itens  S ou N
			// Imprime os dados enquanto tiver itens
			oSecZ1:Init()
			While (cAliasZ1)->(!EOF())
			
				iCountReg++
				//IncRegua( 'Processando Registro: '+ alltrim(str(iCountReg,12,0)))
				IncProc()
			
				oReport:Line()
				oSecZ1:Cell("E5_DATA"):SetValue(sfForDate((cAliasZ1)->DATA1))
				oSecZ1:Cell("E5_DATAB"):SetValue(sfForDate((cAliasZ1)->B))
				oSecZ1:Cell("E5_NUMERO"):SetValue((cAliasZ1)->TITULO)
	
				oSecZ1:Cell("E5_TIPO"):SetValue((cAliasZ1)->TIPO)
	
				oSecZ1:Cell("E5_PARCELA"):SetValue((cAliasZ1)->P)
				If Alltrim((cAliasZ1)->TAB) = 'SE5'
					if Alltrim((cAliasZ1)->CART) = 'R'//Alterar... 

						If Alltrim((cAliasZ1)->MOTBX) = "DAC"
							oSecZ1:Cell("E5_VALORC"):SetValue()
							oSecZ1:Cell("E5_VALORD"):SetValue((cAliasZ1)->VALOR*-1)
							nSaldoAnt:=nSaldoAnt -(cAliasZ1)->VALOR
							oSecZ1:Cell("E5_VALOR"):SetValue(nSaldoAnt)
							oSecZ1:Cell("E5_RECPAG"):SetValue("CA")
							oSecZ1:Cell("E5_CLIFOR"):SetValue((cAliasZ1)->CLIFOR)

						Elseif Alltrim((cAliasZ1)->MOTBX) $ "NOR/DEB"
							oSecZ1:Cell("E5_VALORC"):SetValue((cAliasZ1)->VALOR)
							oSecZ1:Cell("E5_VALORD"):SetValue()
							nSaldoAnt:=nSaldoAnt +(cAliasZ1)->VALOR
							oSecZ1:Cell("E5_VALOR"):SetValue(nSaldoAnt)
							oSecZ1:Cell("E5_RECPAG"):SetValue("Receber")
							oSecZ1:Cell("E5_CLIFOR"):SetValue((cAliasZ1)->CLIFOR)
						Elseif Alltrim((cAliasZ1)->MOTBX) == "CMP"
							oSecZ1:Cell("E5_VALORD"):SetValue((cAliasZ1)->VALOR * -1)
							oSecZ1:Cell("E5_VALORC"):SetValue()
							nSaldoAnt := nSaldoAnt +((cAliasZ1)->VALOR)
							oSecZ1:Cell("E5_VALOR"):SetValue(nSaldoAnt)
							oSecZ1:Cell("E5_RECPAG"):SetValue("Compensacao")
							oSecZ1:Cell("E5_CLIFOR"):SetValue((cAliasZ1)->CLIFOR)
						Else
							oSecZ1:Cell("E5_VALORC"):SetValue((cAliasZ1)->VALOR)
							oSecZ1:Cell("E5_VALORD"):SetValue()
							nSaldoAnt:=nSaldoAnt +(cAliasZ1)->VALOR
							oSecZ1:Cell("E5_VALOR"):SetValue(nSaldoAnt)
							oSecZ1:Cell("E5_RECPAG"):SetValue("Receber")
							oSecZ1:Cell("E5_CLIFOR"):SetValue((cAliasZ1)->CLIFOR)
						EndIf
					Else
						If Alltrim((cAliasZ1)->MOTBX) $ "NOR/DEB/DEP/EXP"
							oSecZ1:Cell("E5_VALORD"):SetValue((cAliasZ1)->VALOR*-1)
							oSecZ1:Cell("E5_VALORC"):SetValue()
							nSaldoAnt:=nSaldoAnt +((cAliasZ1)->VALOR *-1)
							oSecZ1:Cell("E5_VALOR"):SetValue(nSaldoAnt)
							oSecZ1:Cell("E5_RECPAG"):SetValue("Pagar")
							oSecZ1:Cell("E5_CLIFOR"):SetValue((cAliasZ1)->CLIFOR)
							
						Elseif Alltrim((cAliasZ1)->MOTBX) == "CMP"
							oSecZ1:Cell("E5_VALORD"):SetValue()
							oSecZ1:Cell("E5_VALORC"):SetValue((cAliasZ1)->VALOR)
							nSaldoAnt:=nSaldoAnt +((cAliasZ1)->VALOR)
							oSecZ1:Cell("E5_VALOR"):SetValue(nSaldoAnt)
							oSecZ1:Cell("E5_RECPAG"):SetValue("Compensacao")
							oSecZ1:Cell("E5_CLIFOR"):SetValue((cAliasZ1)->CLIFOR)
						Else
							oSecZ1:Cell("E5_VALORD"):SetValue((cAliasZ1)->VALOR*-1)
							oSecZ1:Cell("E5_VALORC"):SetValue()
							nSaldoAnt:=nSaldoAnt +((cAliasZ1)->VALOR *-1)
							oSecZ1:Cell("E5_VALOR"):SetValue(nSaldoAnt)
							oSecZ1:Cell("E5_RECPAG"):SetValue("CA")
							oSecZ1:Cell("E5_CLIFOR"):SetValue((cAliasZ1)->CLIFOR)
						EndIf
					EndIf
				EndIf

				oReport:Line()
				oReport:Section(1):Section(1):PrintLine()
				(cAliasZ1)->(dbSkip())
			EndDo
			oReport:SkipLine()  //branco
			oReport:PrintText(Alltrim("Saldo total Financeiro OP: "+Alltrim(Transform(nSaldoAnt,"@E 999,999,999.99"))),oReport:Row(),oSecZ1:Cell("E5_DATA"):ColPos())
			oReport:SkipLine()  // pula linha
			oReport:PrintText(Alltrim("Saldo total Contabil   OP: "+Alltrim(Transform(nSalCont,"@E 999,999,999.99"))),oReport:Row(),oSecZ1:Cell("E5_DATA"):ColPos())
			oReport:SkipLine()  // pula linha
			oSecZ1:Finish()
			oReport:SkipLine()  //branco
			oReport:SkipLine()  //branco
			(cAliasZ0)->(dbSkip())
		EndDo
		oSecZ0:Finish()
	EndIf
	
Return()

///////////////////////////////////////////////////////////////////////////////////////////////////////////////
// - RELATORIO SINTÉTICO
///////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Monta  a Estrutura do TReport (Sintético)
Static Function SReportDef()
	
	Private oReportS
	
	//Declaração do Objeto TReport
	oReportS := TReport():NEW("OPM06R03" ,"Razonete por Processo - Sintético" ,cPerg, {|oReportS|SPrintReport(oReportS)} ,"")
	
	oReportS:lHeaderVisible:= .T. // Habilita a impressao do Cabeçalho
	oReportS:lFooterVisible:= .T. // Habilita a impressao do Rodapé
	oReportS:SetTotalInLine(.F.)
	oReportS:setlandscape()
	oReportS:cFontBody := "Courier New"
	oReportS:nFontBody := 8
	
	//Declaração da Secção
	// Section de OP
	oSecS0 := TRSection():New(oReportS,"Natureza", {"SED,SW6"}  )
	TRCELL():NEW(oSecS0 , "ED_CODIGO"  ,"SED","Código"  ,,50)
	TRCELL():NEW(oSecS0 , "ED_DESCRIC" ,"SED","OP"      ,,300)
	//TRCELL():NEW(oSecS0 , "A1_CLIENTE" ,"SA1","Cliente" ,,210)
	//TRCELL():NEW(oSecS0 , "SALDO"      ,"SED","Saldo"      ,,700,.F.,,,,)
	TRCELL():NEW(oSecS0 , "SALDO"      ,"SE5","Saldo Anterior"   ,"@E 9,999,999,999.99999",60,.F.,,,,"RIGHT")
	TRCELL():NEW(oSecS0 , "E5_VALORD"  ,"SE5","Debito"           ,"@E 9,999,999,999.99999",60,.F.,,,,"RIGHT")
	TRCELL():NEW(oSecS0 , "E5_VALORC"  ,"SE5","Crédito"          ,"@E 9,999,999,999.99999",60,.F.,,,,"RIGHT")
	TRCELL():NEW(oSecS0 , "E5_VALOR"   ,"SE5","Saldo Atual"      ,"@E 9,999,999,999.99999",60,.F.,,,,"RIGHT")
	TRCELL():NEW(oSecS0 , "E5_VALCTB"  ,"SE5","Saldo Contabil"   ,"@E 9,999,999,999.99999",60,.F.,,,,"RIGHT")
	//TRCELL():NEW(oSecS0 , "E5_VALOR"   ,"SE5","Saldo Atual"      ,"@E 9,999,999,999.99999",TamSx3("E2_VLCRUZ")[1]+5,.F.,,,,"RIGHT")
	
	// Não Imprime a Pagina de Parametros por padrão.
	oReportS:lParamPage := .F.
	oReportS:GetOrientation(1)
	oSecS0:SetLeftMargin(1)
	//oSecZ1:SetLeftMargin(2)
Return oReportS

// Função que processa os Dados.
Static Function SPrintReport(oReportS)
	local oFont16N := TFont():New("ARIAL",16,16,,.T.,,,,.T.,.F.)
	Local nLin      := 0
	Local ncol      := 0
	local oFont12N := TFont():New("ARIAL",12,12,,.T.,,,,.T.,.F.)
	
	Private cTitulo:= "RAZONETE POR OP - SINTÉTICO"
	Private oSecS0 := oReportS:Section(1)
	//Private oSecZ1 := oReport:Section(1):Section(1)
	Private cArm   :=""
	Private nSal   :=0
	
	// Pega o proximo alias disponivel
	cAliasZ0 := GetNextAlias()
	
	cQuery := " SELECT DISTINCT(E1_ZCODOP) CODIGO, ZZ7_CONTA CONTA " + CRLF
	cQuery += " FROM " + RetSqlName("SE1") + " SE1" + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("ZZ7") + " ZZ7 ON ZZ7.ZZ7_FILIAL = SE1.E1_FILIAL AND ZZ7.ZZ7_CODOP = SE1.E1_ZCODOP AND ZZ7.D_E_L_E_T_ = '' AND ZZ7.ZZ7_DTFIM = '' " + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("SA1") + " SA1 ON (SA1.A1_COD = SE1.E1_CLIENTE)" + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " SE1.D_E_L_E_T_ = '' AND " + CRLF
	cQuery += " SE1.E1_FILIAL = '" + xFilial("SE1") + "' AND "
	cQuery += " ZZ7.ZZ7_DTFIM = '' AND " + CRLF
	cQuery += " E1_ZCODOP BETWEEN '" +mv_par01+ "' AND '"+mv_par02+"' AND " + CRLF
	cQuery += " E1_EMISSAO BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' AND " + CRLF
	cQuery += " E1_CLIENTE BETWEEN '" +mv_par06+ "' AND '"+mv_par08+"' AND " + CRLF	
	cQuery += " E1_LOJA BETWEEN '" +mv_par07+ "' AND '"+mv_par09+"' AND " + CRLF
	cQuery += " E1_ZCODOP <> ' ' " + CRLF
	cQuery += " AND E1_BAIXA <> '' " + CRLF
	
	cQuery += " UNION  " + CRLF
	
	cQuery += " SELECT DISTINCT(E2_ZCODOP) CODIGO, ZZ7_CONTA CONTA " + CRLF
	cQuery += " FROM " + RetSqlName("SE2") + " SE2 " + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("ZZ7") + " ZZ7 ON ZZ7.ZZ7_FILIAL = SE2.E2_FILIAL AND ZZ7.ZZ7_CODOP = SE2.E2_ZCODOP  AND ZZ7.D_E_L_E_T_ = '' AND ZZ7.ZZ7_DTFIM = '' " + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("SA2") + " SA2 ON (SA2.A2_COD = SE2.E2_FORNECE) " + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " SE2.D_E_L_E_T_ = '' AND " + CRLF
	cQuery += " SE2.E2_FILIAL = '" + xFilial("SE2") + "' AND"
	cQuery += " ZZ7.ZZ7_DTFIM = '' AND " + CRLF
	cQuery += " E2_ZCODOP BETWEEN '" +mv_par01+ "' AND '"+mv_par02+"' AND " + CRLF
	cQuery += " E2_EMISSAO BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' AND " + CRLF
	cQuery += " E2_ZCODOP <> ' ' " + CRLF
	cQuery += " AND E2_BAIXA <> '' " + CRLF
		
	cQuery += " UNION  " + CRLF
	
	cQuery += " SELECT DISTINCT(E5_ZCODOP) CODIGO, ZZ7_CONTA CONTA " + CRLF
	cQuery += " FROM " + RetSqlName("SE5") + " SE5 " + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("ZZ7") + " ZZ7 ON ZZ7.ZZ7_FILIAL = SE5.E5_FILIAL AND ZZ7.ZZ7_CODOP = SE5.E5_ZCODOP  AND ZZ7.D_E_L_E_T_ = '' AND ZZ7.ZZ7_DTFIM = '' " + CRLF
	cQuery += " LEFT OUTER JOIN  " + RetSqlName("SA1") + " SA1 ON (SA1.A1_COD = SE5.E5_CLIENTE) " + CRLF
	cQuery += " WHERE "  + CRLF
	cQuery += " SE5.D_E_L_E_T_ = '' AND " + CRLF
	cQuery += " SE5.E5_FILIAL = '" + xFilial("SE5") + "' AND"
	cQuery += " ZZ7.ZZ7_DTFIM = '' AND " + CRLF
	cQuery += " E5_ZCODOP BETWEEN '" +mv_par01+ "' AND '"+mv_par02+"' AND " + CRLF
	cQuery += " E5_DATA BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' " + CRLF
	cQuery += " AND   E5_CLIFOR = '' AND " + CRLF
	cQuery += " E5_ZCODOP <> ' ' " + CRLF
	cQuery += " ORDER BY CODIGO"	 + CRLF
		
	If Select(cAliasZ0) <> 0
		(cAliasZ0)->(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasZ0,.T.,.T.)
	
	//Conta qtd de registros
	Count to nQtd01
	
	(cAliasZ0)->(dbGoTop())
	
	If nQtd01 > 0
		i:=1
		oSecS0:Init()
		While !(cAliasZ0)->(EOF())
			SW6->(dbSetOrder(1))
			SW6->(DbSeek(xFilial("SW6")+ Alltrim((cAliasZ0)->CODIGO) ) )
			
			if !(SW6->W6_CLIENTE >= mv_par06 .and. SW6->W6_CLIENTE <= mv_par08 .and. SW6->W6_ZCLILJ >= mv_par07 .and. SW6->W6_ZCLILJ <= mv_par09) 
				(cAliasZ0)->(dbSkip())
				Loop							
			Endif
			
			oSecS0:Cell("ED_CODIGO"):SetValue((cAliasZ0)->CODIGO)
	
			//ZZ7->(dbSetOrder(1))
			//ZZ7->(DbSeek(xFilial("ZZ7")+ Alltrim((cAliasZ0)->CODIGO) ) )

			oSecS0:Cell("ED_DESCRIC"):SetValue( (cAliasZ0)->CODIGO + " - " + SW6->W6_CLINOME )
			
			//<<<<<<<<<< - Criar campo observação na tabela ZZ7 e buscar de lá
			//oSecZ0:Cell("ED_OPOBSE"):SetValue( Alltrim(ZZ7->ZZ7_OBS))
			//<<<<<<<<<<
			
			aSdoContabil := SdoContabil(Alltrim((cAliasZ0)->CONTA),mv_par04,"01","1")
			
			nSaldoAnt:=FinNat1((cAliasZ0)->CODIGO,CTOD('01/01/00'),(mv_par03-1),1,1,.T.,.F.)
			
			//oSecZ0:Cell("SALDO"):SetValue(Alltrim("Saldo Anterior: "+Alltrim(Transform(nSaldoAnt,"@E 999,999,999.99"))))
			oSecS0:Cell("SALDO"):SetValue(nSaldoAnt)
			
			nSalCont:=aSdoContabil[1]

			nTValorD := 0
			nTValorC := 0
			nSaldoAtu := nSaldoAnt
			
			cAliasZ1 := GetNextAlias()
			If Select(cAliasZ1) <> 0
				(cAliasZ1)->(dbCloseArea())
			EndIf
			cQuery1:="	SELECT '' DATA1,E5_RECPAG CART,E5_NUMERO TITULO,E5_HISTOR CLIFOR,E5_LOJA LOJA,E5_VALOR VALOR,E5_DATA B,E5_PARCELA P, 'SE5' TAB,E5_MOEDA TIP,E5_MOTBX MOTBX, E5_TIPO TIPO " + CRLF
			cQuery1+="	FROM "+RetSqlName("SE5")+" SE5 " + CRLF
			cQuery1+="	WHERE E5_FILIAL	= '"+xFilial("SE5")+"' " + CRLF
			cQuery1+="	AND   E5_DATA    BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' " + CRLF
			cQuery1+="	AND   E5_ZCODOP = '"+(cAliasZ0)->CODIGO+"' " + CRLF
			cQuery1+="	AND   SE5.D_E_L_E_T_='' " + CRLF
			cQuery1+="	AND   SE5.E5_SITUACA <> 'C' " + CRLF
			cQuery1+="	AND  ( E5_MOEDA IN('CA','RE') OR (E5_MOTBX IN ('DAC','NOR'))) " + CRLF
			
			/*
			
				Comentado eliandro em 16/07/2015. Pois, segundo o guilherme, títulos com baixa parcial esta listando como totalmente baixa.
				Por isso inclui o motivo de baixa 'NOR' na query do SE5 e passo a considerar a movimentação das baixas ao invés do SE1.
			
			cQuery1+="	UNION ALL " + CRLF
			
			cQuery1+=" SELECT E1_EMISSAO DATA1,'R' CART,E1_NUM TITULO,E1_HIST CLIFOR,E1_LOJA LOJA,E1_VALOR VALOR,E1_BAIXA B ,E1_PARCELA P, 'SE1' TAB,' ' TIP,' 'MOTBX, ' ' TIPO " + CRLF
			cQuery1+="	FROM "+RetSqlName("SE1")+" SE1 " + CRLF
			cQuery1+="	WHERE E1_FILIAL	= '"+xFilial("SE1")+"' " + CRLF
			cQuery1+="	      AND   E1_EMISSAO    BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' " + CRLF
			//cQuery1+="	      AND   E1_BAIXA  BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' " + CRLF
			cQuery1+="	      AND   E1_ZCODOP = '"+(cAliasZ0)->CODIGO+"' " + CRLF
			cQuery1+="       AND   SE1.E1_BAIXA <> '' " + CRLF
			cQuery1+="       AND   SE1.D_E_L_E_T_ = '' " + CRLF
			cQuery1+="       AND NOT EXISTS(SELECT * FROM "+RetSqlName("SE5")+" SE5 " + CRLF
			cQuery1+="                       WHERE SE5.D_E_L_E_T_ != '*' " + CRLF
			cQuery1+="                             AND SE5.E5_FILIAL  = SE1.E1_FILIAL " + CRLF
			cQuery1+="                   		   AND SE5.E5_NUMERO  = SE1.E1_NUM " + CRLF
			cQuery1+="                   		   AND SE5.E5_PREFIXO = SE1.E1_PREFIXO " + CRLF
			cQuery1+="                   		   AND SE5.E5_PARCELA = SE1.E1_PARCELA " + CRLF
			cQuery1+="                   		   AND SE5.E5_CLIFOR  = SE1.E1_CLIENTE " + CRLF
			cQuery1+="                   		   AND SE5.E5_LOJA    = SE1.E1_LOJA " + CRLF
			cQuery1+="                   		   AND SE5.E5_MOTBX = 'DAC') " + CRLF
			
			*/
			
			cQuery1+="	UNION ALL " + CRLF
			
			cQuery1+="	SELECT E2_EMISSAO DATA1,'P' CART,E2_NUM TITULO,E2_HIST CLIFOR,E2_LOJA LOJA,E2_VALOR VALOR,E2_BAIXA B,E2_PARCELA P, 'SE2' TAB, '' TIP, ' 'MOTBX, ' ' TIPO " + CRLF
			cQuery1+="	FROM "+RetSqlName("SE2")+" SE2 " + CRLF
			cQuery1+="	WHERE E2_FILIAL	= '"+xFilial("SE2")+"' " + CRLF
			cQuery1+="	AND   E2_EMISSAO    BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' " + CRLF
			//cQuery1+="	AND   E2_BAIXA BETWEEN '" +DtoS(mv_par03)+ "' AND '"+DtoS(mv_par04)+"' " + CRLF
			cQuery1+="	AND   E2_ZCODOP = '"+(cAliasZ0)->CODIGO+"' " + CRLF
			cQuery1+="AND   SE2.E2_BAIXA <> '' " + CRLF
			cQuery1+="	AND   SE2.D_E_L_E_T_=''   " + CRLF
			cQuery1+="        AND NOT EXISTS(SELECT * FROM "+RetSqlName("SE5")+" SE5 " + CRLF
			cQuery1+="                       WHERE SE5.D_E_L_E_T_ != '*' " + CRLF
			cQuery1+="                            AND SE5.E5_FILIAL  = SE2.E2_FILIAL " + CRLF
			cQuery1+="                   		   AND SE5.E5_NUMERO  = SE2.E2_NUM " + CRLF
			cQuery1+="                   		   AND SE5.E5_PREFIXO = SE2.E2_PREFIXO " + CRLF
			cQuery1+="                   		   AND SE5.E5_PARCELA = SE2.E2_PARCELA " + CRLF
			cQuery1+="                   		   AND SE5.E5_CLIFOR  = SE2.E2_FORNECE " + CRLF
			cQuery1+="                   		   AND SE5.E5_LOJA    = SE2.E2_LOJA " + CRLF
			cQuery1+="                   		   AND SE5.E5_MOTBX = 'DAC') "		 + CRLF
			cQuery1+="	ORDER BY B " + CRLF
			
			If Select(cAliasZ1) <> 0
				(cAliasZ1)->(dbCloseArea())
			EndIf
			dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery1),cAliasZ1,.T.,.T.)
			
			(cAliasZ1)->(dbGoTop())
			While (cAliasZ1)->(!EOF())
				If Alltrim((cAliasZ1)->TAB) = 'SE5'
					if Alltrim((cAliasZ1)->TIP) = 'RE'                                         
						If Alltrim((cAliasZ1)->CART) = 'R'//Alterar Se tipode baixa = "DAC"    
							If Alltrim((cAliasZ1)->MOTBX) = "DAC"
								nTValorD += ((cAliasZ1)->VALOR * (-1))
								nSaldoAtu:=nSaldoAtu -(cAliasZ1)->VALOR
							Else
								nTValorC += (cAliasZ1)->VALOR
								nSaldoAtu:=nSaldoAtu +(cAliasZ1)->VALOR
							EndIf
						Else
							If Alltrim((cAliasZ1)->MOTBX) = "DAC"
								nTValorC += ((cAliasZ1)->VALOR * (-1))
								nSaldoAtu:=nSaldoAtu -((cAliasZ1)->VALOR*-1)
							Else
								nTValorD += ((cAliasZ1)->VALOR * (-1))
								nSaldoAtu:=nSaldoAtu +((cAliasZ1)->VALOR*-1)
							EndIf
						EndIf
					Else
						if Alltrim((cAliasZ1)->CART) = 'R'//Alterar... 
							If Alltrim((cAliasZ1)->MOTBX) = "DAC"
								nTValorD += ((cAliasZ1)->VALOR * (-1))
								nSaldoAtu:=nSaldoAtu -(cAliasZ1)->VALOR
							Else
								nTValorC += (cAliasZ1)->VALOR
								nSaldoAtu:=nSaldoAtu +(cAliasZ1)->VALOR
							EndIf
						Else
							If Alltrim((cAliasZ1)->MOTBX) = "DAC"
								nTValorC += ((cAliasZ1)->VALOR * (-1))
								nSaldoAtu:=nSaldoAtu -((cAliasZ1)->VALOR *-1)
							Else
								nTValorD += ((cAliasZ1)->VALOR * (-1))
								nSaldoAtu:=nSaldoAtu +((cAliasZ1)->VALOR *-1)
							EndIf
						EndIf
					EndIf
				EndIf
				If Alltrim((cAliasZ1)->TAB) = 'SE1'
					nTValorC += (cAliasZ1)->VALOR
					nSaldoAtu:=nSaldoAtu +(cAliasZ1)->VALOR
				ElseIf Alltrim((cAliasZ1)->TAB) = 'SE2'
					nTValorD += ((cAliasZ1)->VALOR * (-1))
					nSaldoAtu:=nSaldoAtu+((cAliasZ1)->VALOR *-1)
				EndIf
				(cAliasZ1)->(dbSkip())
			EndDo
			
			oSecS0:Cell("E5_VALORD"):SetValue( (nTValorD*(-1)) )
			oSecS0:Cell("E5_VALORC"):SetValue(nTValorC)
			oSecS0:Cell("E5_VALOR"):SetValue(nSaldoAtu)
			
			oSecS0:Cell("E5_VALCTB"):SetValue(nSalCont)

			oReportS:Line()
			oSecS0:PrintLine()


//			oReport:SkipLine()  //branco
//			oReport:PrintText(Alltrim("Saldo total Financeiro OP: "+Alltrim(Transform(nSaldoAnt,"@E 999,999,999.99"))),oReport:Row(),oSecZ1:Cell("E5_DATA"):ColPos())
//			oReport:SkipLine()  // pula linha
//			oReport:PrintText(Alltrim("Saldo total Contabil   OP: "+Alltrim(Transform(nSalCont,"@E 999,999,999.99"))),oReport:Row(),oSecZ1:Cell("E5_DATA"):ColPos())
//			oReport:SkipLine()  // pula linha
//			oSecZ1:Finish()
//			oReport:SkipLine()  //branco
//			oReport:SkipLine()  //branco

			(cAliasZ0)->(dbSkip())
		EndDo
		oSecS0:Finish()
	EndIf
	
Return()

//----------------------------------------------------------------------------------------------------------------
Static Function AjustaSX1(cPerg)
	Local aTam	:= {}
	
	aHelpPor := {}
	aAdd( aHelpPor, "Informar a OP Inicial   " )
	aTam	:= TamSX3("E1_ZCODOP")
	//PutSx1(cPerg, "01","Da OP ? : ","","","mv_ch1",aTam[3],aTam[1],aTam[2],0,"G","","ZZ7","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})
	PutSx1(cPerg, "01","Da OP ? : ","","","mv_ch1",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,{},{})
	
	aHelpPor := {}
	aAdd( aHelpPor, "Informar a OP Final   " )
	aTam	:= TamSX3("E1_ZCODOP")
	//PutSx1(cPerg, "02","Até a OP ? : ","","","mv_ch2",aTam[3],aTam[1],aTam[2],0,"G","","ZZ7","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{},{})
	PutSx1(cPerg, "02","Até a OP ? : ","","","mv_ch2",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,{},{})
	
	aHelpPor := {}
	aAdd( aHelpPor, "Data Inicial   " )
	aTam	:= TamSX3("E1_VENCREA")
	PutSx1(cPerg, "03","Data de ? : ","","","mv_ch3",aTam[3],aTam[1],aTam[2],0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,{},{})
	
	aHelpPor := {}
	aAdd( aHelpPor, "Data Final   " )
	aTam	:= TamSX3("E1_VENCREA")
	PutSx1(cPerg, "04","Data até ? : ","","","mv_ch4",aTam[3],aTam[1],aTam[2],0 ,"G","","","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,{},{})

	aHelpPor := {}
	aAdd( aHelpPor, "Tipo Relatório" )
	PutSx1(cPerg, "05","Tipo Relatório?","","","mv_ch5","C",01,00,00,"C","","","","","mv_par05","Analítico","","","","Sintético","","","","","","","","","","","",aHelpPor,{},{})
	
	aTam := TamSX3("E1_CLIENTE")	
	PutSx1(cPerg,"06",OemToAnsi("Cliente De?"),"","","mv_ch6",aTam[3],aTam[1],aTam[2],0,"G","","SA1","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,{},{})
	aTam := TamSX3("A1_LOJA")
	PutSx1(cPerg,"07",OemToAnsi("Loja De?"),"","","mv_ch7",aTam[3],aTam[1],aTam[2],0,"G","","SA1","","","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,{},{})
	aTam := TamSX3("E1_CLIENTE")	
	PutSx1(cPerg,"08",OemToAnsi("Cliente Ate?"),"","","mv_ch8",aTam[3],aTam[1],aTam[2],0,"G","","SA1","","","mv_par08","","","","","","","","","","","","","","","","",aHelpPor,{},{})
	aTam := TamSX3("A1_LOJA")
	PutSx1(cPerg,"09",OemToAnsi("Loja Ate?"),"","","mv_ch9",aTam[3],aTam[1],aTam[2],0,"G","","SA1","","","mv_par09","","","","","","","","","","","","","","","","",aHelpPor,{},{})
Return

/*
* FORMATA A DATA
*/
Static Function sfForDate(cData)
	Local cRet:=""
	iF !Empty(cData)
		dData := StoD(cData)
		nDia := Day(dData)
		nMes := Month(dData)
		nAno := Year(dData)
		aMes := {"jan","fev","mar","abr","mai","jun","jul","ago","set","out","nov","dez"}
		cRet := StrZero(nDia,2)+"/"+Alltrim(StrZero(nMes,2))+"/"+Alltrim(STR(nAno))
	EndIf
Return cRet

Static Function FinNat1(cZCODOP,dDataIni,dDataFim,nMoeda,nTipoData,lConsDtBas,lConsProvis)
	Local nRetorno  := 0
	Local cQuery1 	  := ""
	Local cQuery2 	  := ""
	Local cAliasSE1 := "QrySE1"//GetNextAlias()
	Local cAliasSE2 := "QrySE2"//GetNextAlias()
	Local cAliasSE3 := "QrySE3"//GetNextAlias()
	Local cAliasSE4 := "QrySE4"//GetNextAlias()
	
	dDataIni  := DataWindow(dDataIni)
	dDataFim  := DataWindow(dDataFim)
	dDataIni  := If(Empty(dDataIni),FirstDay(dDataBase),dDataIni)
	dDataFim  := If(Empty(dDataFim),LastDay(dDataBase) ,dDataFim)
	
	cQuery1 := " SELECT SUM(E1_VALOR) VALOR "
	cQuery1 += " FROM "   + RetSqlName("SE1") + " SE1 "
	cQuery1 += " WHERE SE1.E1_FILIAL = '" + xFilial("SE1") + "' AND "
	cQuery1 += " E1_EMISSAO >= '" + DToS(dDataIni) + "' AND E1_EMISSAO <= '" + DToS(dDataFim) + "' AND E1_ZCODOP = '"+cZCODOP+"' AND "
	cQuery1 += " SE1.E1_BAIXA <> '' AND "
	cQuery1 += " SE1.D_E_L_E_T_ = '' "
	cQuery1 +="        AND NOT EXISTS(SELECT * FROM "+RetSqlName("SE5")+" SE5 "
	cQuery1 +="                       WHERE SE5.D_E_L_E_T_ != '*' "
	cQuery1 +="                            AND SE5.E5_FILIAL  = SE1.E1_FILIAL "
	cQuery1 +="                   		   AND SE5.E5_NUMERO  = SE1.E1_NUM "
	cQuery1 +="                   		   AND SE5.E5_PREFIXO = SE1.E1_PREFIXO "
	cQuery1 +="                   		   AND SE5.E5_PARCELA = SE1.E1_PARCELA "
	cQuery1 +="                   		   AND SE5.E5_CLIFOR  = SE1.E1_CLIENTE "
	cQuery1 +="                   		   AND SE5.E5_LOJA    = SE1.E1_LOJA "
	cQuery1 +="                   		   AND SE5.E5_MOTBX   = 'DAC') "
			
	If Select(cAliasSE1) <> 0
		(cAliasSE1)->(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasSE1,.T.,.T.)
	(cAliasSE1)->(dbGoTop())
	
	cQuery2 := " SELECT SUM(E2_VALOR) VALOR "
	cQuery2 += " FROM "   + RetSqlName("SE2") + " SE2 "
	cQuery2 += " WHERE SE2.E2_FILIAL = '" + xFilial("SE2") + "' AND "
	cQuery2 += " E2_EMISSAO >= '" + DToS(dDataIni) + "' AND E2_EMISSAO <= '" + DToS(dDataFim) + "' AND E2_ZCODOP = '"+cZCODOP+"' AND "
	cQuery2 += " SE2.E2_BAIXA <> '' AND "
	cQuery2 += " SE2.D_E_L_E_T_ = '' "
	cQuery2 +="        AND NOT EXISTS(SELECT * FROM "+RetSqlName("SE5")+" SE5 "
	cQuery2 +="                       WHERE SE5.D_E_L_E_T_ != '*' "
	cQuery2 +="                            AND SE5.E5_FILIAL  = SE2.E2_FILIAL "
	cQuery2 +="                   		   AND SE5.E5_NUMERO  = SE2.E2_NUM "
	cQuery2 +="                   		   AND SE5.E5_PREFIXO = SE2.E2_PREFIXO "
	cQuery2 +="                   		   AND SE5.E5_PARCELA = SE2.E2_PARCELA "
	cQuery2 +="                   		   AND SE5.E5_CLIFOR  = SE2.E2_FORNECE "
	cQuery2 +="                   		   AND SE5.E5_LOJA    = SE2.E2_LOJA "
	cQuery2 +="                   		   AND SE5.E5_MOTBX   = 'DAC') "
	
	If Select(cAliasSE2) <> 0
		(cAliasSE2)->(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery2),cAliasSE2,.T.,.T.)
	(cAliasSE2)->(dbGoTop())
	
	cQuery3:="	SELECT SUM(E5_VALOR) VALOR "
	cQuery3+="	FROM "+RetSqlName("SE5")+" SE5 "
	cQuery3+="	WHERE E5_FILIAL	= '"+xFilial("SE5")+"' "
	cQuery3+="	AND   E5_DATA    BETWEEN '" +DtoS(dDataIni)+ "' AND '"+DtoS(dDataFim)+"' "
	cQuery3+="	AND   E5_ZCODOP =  '"+cZCODOP+"' "
	cQuery3+="	AND   SE5.D_E_L_E_T_='' "
	cQuery3+="	AND   SE5.E5_SITUACA <> 'C' "
	cQuery3+="	AND   E5_RECPAG = 'R'"
	//cQuery3+="	AND   E5_MOEDA IN('CA','RE')"
	
	If Select(cAliasSE3) <> 0
		(cAliasSE3)->(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery3),cAliasSE3,.T.,.T.)
	(cAliasSE3)->(dbGoTop())
	
	cQuery4:="	SELECT SUM(E5_VALOR) VALOR "
	cQuery4+="	FROM "+RetSqlName("SE5")+" SE5 "
	cQuery4+="	WHERE E5_FILIAL	= '"+xFilial("SE5")+"' "
	cQuery4+="	AND   E5_DATA    BETWEEN '" +DtoS(dDataIni)+ "' AND '"+DtoS(dDataFim)+"' "
	cQuery4+="	AND   E5_ZCODOP =  '"+cZCODOP+"' "
	cQuery4+="	AND   SE5.D_E_L_E_T_='' "
	cQuery4+="	AND   SE5.E5_SITUACA <> 'C' "
	cQuery4+="	AND   E5_RECPAG = 'P'"
	//cQuery4+="	AND   E5_MOEDA IN('CA','RE')"
	
	If Select(cAliasSE4) <> 0
		(cAliasSE4)->(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery4),cAliasSE4,.T.,.T.)
	(cAliasSE4)->(dbGoTop())
	
	nRetorno:=((cAliasSE1)->VALOR + (cAliasSE3)->VALOR)- ((cAliasSE2)->VALOR + (cAliasSE4)->VALOR)
	
Return(nRetorno)
