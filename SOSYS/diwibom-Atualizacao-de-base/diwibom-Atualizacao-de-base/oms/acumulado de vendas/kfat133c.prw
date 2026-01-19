#include "RWMAKE.CH"
#include "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT133C ³ Autor ³ Silvio Cazela         ³ Data ³19.04.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recalculo de Acumulados de Vendas                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Kibon S/A                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function KFAT133C()


	Private _aArqTrb := {}
	Private cPerg    := Padr("KF133C",Len(SX1->X1_GRUPO))

	_ValidPerg()
	Pergunte(cPerg,.F.)

	@ 200,001 TO 450,550 DIALOG oDlg TITLE "Recalculo de Acumulados"
	@ 005,005 to 100,267
	@ 020,010 Say OemToAnsi("Esta rotina ira recalcular os acumulados de clientes, substituindo registros ") Size 250,10
	@ 030,010 Say OemToAnsi("na tabela de acumulados, baseados nas informacoes contidas nas tabelas de    ") Size 250,10
	@ 040,010 Say OemToAnsi("itens de notas fiscais.")                                                       Size 250,10
	@ 108,180 BMPBUTTON TYPE 05 ACTION Pergunte(cPerg,.T.)
	@ 108,210 BMPBUTTON TYPE 01 ACTION Processa({|lCanc|xRoda()})
	@ 108,240 BMPBUTTON TYPE 02 ACTION Close(oDlg)
	ACTIVATE DIALOG oDlg CENTERED

	u_ArqTrb ("FechaTodos",,,,_aArqTrb)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento da Funcao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function xRoda()

	Local aArea   := GetArea()
	Local _aArea1 := {}
	Local _aArea2 := {}
	Local _sQuery := ""
	Local cAliasV := GetNextAlias()
	Local cAliasD := GetNextAlias()
	Local cArqTrb := GetNextAlias()
	Local cAliasTMP := GetNextAlias()
	Local cAliasSA1 := GetNextAlias()
	
	//20230606 - Troca_Segunda_Unidade

	cQuery := " SELECT * FROM SA1010 "
	cQuery += " WHERE D_E_L_E_T_ = '' AND A1_MSBLQL = '2' "
	cQuery += "   AND A1_COD BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
	cQuery += " ORDER BY A1_COD "
	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasSA1,.F.,.F.)
	Do While !(cAliasSA1)->(Eof())
	
		cArqTrb := GetNextAlias()
		//CRIA E POPULA O ARQUIVO TEMPORARIO
		u_ArqTrb ("Cria", cArqTrb, {{"TRB_CLIN"   ,"C", 006, 0},;  // Codigo do cliente
		{"TRB_LOJA"   ,"C", 002, 0},;  // Loja do cliente
		{"TRB_GRUPO"  ,"C", 004, 0},;  // Grupo do produto
		{"TRB_SUBGRP" ,"C", 002, 0},;  // Subgrupo do produto
		{"TRB_DATA"   ,"C", 006, 0},;  // Data de emissao / devolucao
		{"TRB_TOTLIT" ,"N", 016, 2},;  // Total de Litros
		{"TRB_TOTVAL" ,"N", 016, 2}},; // Total em Reais
		{"TRB_CLIN+TRB_LOJA+TRB_DATA+TRB_GRUPO+TRB_SUBGRP"},;  //INDICE -> CLIENTE + LOJA + DATA + GRUPO + SUBGRUPO
		_aArqTrb)
		
		cAliasV := GetNextAlias()
		// Calculo do faturamento em litros por cliente
		_aArea1 := GetArea()
		_sQuery := ""
		_sQuery += " SELECT D2_CLIENTE, "
		_sQuery += "        D2_LOJA, "
		_sQuery += "        B1_GRUPO, "
		_sQuery += "        B1_SUBGPO, "
		_sQuery += "        SUBSTRING(D2_EMISSAO,1,6) AS DTA, "
		//Troca_Segunda_Unidade _sQuery += "        SUM(D2.D2_QTSEGUM) AS TOTLIT, "
		_sQuery += "        SUM(ROUND(D2.D2_QUANT * B1.B1_DCONV,3)) AS TOTLIT, "
		//_sQuery += "        SUM(D2.D2_QTSEGUM) AS TOTLIT, "
		_sQuery += "        SUM(D2.D2_TOTAL)   AS TOTVAL "
		_sQuery += " FROM " + RetSqlName("SD2") + " D2, "
		_sQuery += "      " + RetSqlName("SF4") + " F4, "
		_sQuery += "      " + RetSqlName("SB1") + " B1 "
		_sQuery += " WHERE D2.D_E_L_E_T_ = '' "
		_sQuery += "   AND F4.D_E_L_E_T_ = '' "
		_sQuery += "   AND B1.D_E_L_E_T_ = '' "
		_sQuery += "   AND D2.D2_FILIAL  = '"+XFILIAL("SD2")+"' "
		_sQuery += "   AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
		_sQuery += "   AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
		_sQuery += "   AND D2.D2_TES     = F4.F4_CODIGO "
		_sQuery += "   AND F4.F4_CALCLIT = 'S' "
		_sQuery += "   AND B1.B1_COD     = D2.D2_COD"
		_sQuery += "   AND D2.D2_EMISSAO BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'"
		_sQuery += "   AND D2.D2_CLIENTE BETWEEN '"+(cAliasSA1)->A1_COD+"' AND '"+(cAliasSA1)->A1_COD+"'"
		_sQuery += "   AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "	
		_sQuery += " GROUP BY D2_CLIENTE, "
		_sQuery += "          D2_LOJA, "
		_sQuery += "          SUBSTRING(D2_EMISSAO,1,6), "
		_sQuery += "          B1_GRUPO, "
		_sQuery += "          B1_SUBGPO "
		_sQuery += " ORDER BY D2_CLIENTE, "
		_sQuery += "          D2_LOJA, "
		_sQuery += "          SUBSTRING(D2_EMISSAO,1,6), "
		_sQuery += "          B1_GRUPO, "
		_sQuery += "          B1_SUBGPO "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cAliasV,.F.,.F.)
		Do While !(cAliasV)->(Eof())
	
			//ATUALIZA O ARQUIVO TEMPORARIO
			DbSelectArea(cArqTrb)
			DbSetOrder(1)
			If ((cArqTrb)->(DbSeek((cAliasV)->D2_CLIENTE+(cAliasV)->D2_LOJA+(cAliasV)->DTA+(cAliasV)->B1_GRUPO+(cAliasV)->B1_SUBGPO)))
				RecLock(cArqTrb,.F.)
				(cArqTrb)->TRB_TOTLIT += (cAliasV)->TOTLIT
				(cArqTrb)->TRB_TOTVAL += (cAliasV)->TOTVAL
			Else
				RecLock(cArqTrb,.T.)
				(cArqTrb)->TRB_CLIN   := (cAliasV)->D2_CLIENTE
				(cArqTrb)->TRB_LOJA   := (cAliasV)->D2_LOJA
				(cArqTrb)->TRB_DATA   := (cAliasV)->DTA
				(cArqTrb)->TRB_GRUPO  := (cAliasV)->B1_GRUPO
				(cArqTrb)->TRB_SUBGRP := (cAliasV)->B1_SUBGPO
				(cArqTrb)->TRB_TOTLIT := (cAliasV)->TOTLIT
				(cArqTrb)->TRB_TOTVAL := (cAliasV)->TOTVAL
			EndIf
			MsUnlock(cArqTrb)
	
			(cAliasV)->(DbSkip())
		EndDo
		RestArea(_aArea1)
		//MemoWrite("D:\ACUMULA.TXT",cQuery)
	
		//U_SHOWTRB(cArqTrb)
		cAliasD := GetNextAlias()
		// Devolucoes
		_aArea2 := GetArea()
		_sQuery := ""
		_sQuery += " SELECT D1.D1_FORNECE, "
		_sQuery += "        D1.D1_LOJA, "
		_sQuery += "        D1.D1_GRUPO, "
		_sQuery += "        B1_SUBGPO,"
		_sQuery += "        SUBSTRING(D1_DTDIGIT,1,6) AS DTA,"
		//Troca_Segunda_Unidade _sQuery += "        SUM(D1.D1_QTSEGUM) AS TOTLIT, "
		_sQuery += "        SUM(ROUND(D1.D1_QUANT*B1.B1_DCONV,3)) AS TOTLIT, "
		//_sQuery += "        SUM(D1.D1_QTSEGUM) AS TOTLIT, "
		_sQuery += "	     SUM(D1.D1_TOTAL)   AS TOTDEV "
		_sQuery += " FROM " + RetSqlName("SD1") + " D1 ,"
		_sQuery += "      " + RetSqlName("SF4") + " F4 ,"
		_sQuery += "      " + RetSqlName("SB1") + " B1 "
		_sQuery += " WHERE D1.D_E_L_E_T_ = '' "
		_sQuery += "   AND F4.D_E_L_E_T_ = '' "
		_sQuery += "   AND B1.D_E_L_E_T_ = '' "
		_sQuery += "   AND D1.D1_FILIAL  = '"+XFILIAL("SD1")+"' "
		_sQuery += "   AND F4.F4_FILIAL  = '"+XFILIAL("SF4")+"' "
		_sQuery += "   AND B1.B1_FILIAL  = '"+XFILIAL("SB1")+"' "
		_sQuery += "   AND D1.D1_TES     = F4.F4_CODIGO "
		_sQuery += "   AND F4.F4_CALCLIT = 'S' "
		_sQuery += "   AND D1.D1_TIPO    = 'D' "
		_sQuery += "   AND D1.D1_CF      = '1411' "
		_sQuery += "   AND D1.D1_COD     = B1.B1_COD "
		_sQuery += "   AND D1.D1_LOCAL   = '01' "
		_sQuery += "   AND D1.D1_DTDIGIT BETWEEN '"+dtos(mv_par01)+"' AND '"+dtos(mv_par02)+"'"
		_sQuery += "   AND D1.D1_FORNECE BETWEEN '"+(cAliasSA1)->A1_COD+"' AND '"+(cAliasSA1)->A1_COD+"'"
		_sQuery += "   AND B1.B1_GRUPO   BETWEEN '0001' AND '0007' "
		_sQuery += " GROUP BY D1_FORNECE, "
		_sQuery += "          D1_LOJA, "
		_sQuery += "          SUBSTRING(D1_DTDIGIT,1,6), "
		_sQuery += "          D1_GRUPO, "
		_sQuery += "          B1_SUBGPO "
		_sQuery += " ORDER BY D1_FORNECE, "
		_sQuery += "          D1_LOJA, "
		_sQuery += "          SUBSTRING(D1_DTDIGIT,1,6), "
		_sQuery += "          D1_GRUPO, "
		_sQuery += "          B1_SUBGPO "
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,_sQuery),cAliasD,.F.,.F.)
		Do While !(cAliasD)->(Eof())
	
			//ATUALIZA O ARQUIVO TEMPORARIO
			DbSelectArea(cArqTrb)
			DbSetOrder(1)
			If ((cArqTrb)->(DbSeek((cAliasD)->D1_FORNECE+(cAliasD)->D1_LOJA+(cAliasD)->DTA+(cAliasD)->D1_GRUPO+(cAliasD)->B1_SUBGPO)))
				RecLock(cArqTrb,.F.)
				(cArqTrb)->TRB_TOTLIT -= (cAliasD)->TOTLIT
				(cArqTrb)->TRB_TOTVAL -= (cAliasD)->TOTDEV
			EndIf
			MsUnlock(cArqTrb)
	
			(cAliasD)->(DbSkip())
	
		EndDo
		RestArea(_aArea2)
	
		//U_SHOWTRB(cArqTrb)
	
		//ATUALIZA O ARQUIVO TEMPORARIO
		DbSelectArea(cArqTrb)
		ProcRegua((cArqTrb)->(RecCount()))
	
		DbSelectArea(cArqTrb)
		(cArqTrb)->(DbGoTop())
	
		DbSelectArea(cArqTrb)
		(cArqTrb)->(DbSetOrder(1))
		Do While !(cArqTrb)->(EOF())
	
			IncProc("Recalculando Acumulados - Cliente "+(cArqTrb)->TRB_CLIN+"/"+(cArqTrb)->TRB_LOJA)
	
			DbSelectArea("SZY")
			DbSetorder(1)
			If (DbSeek(xFilial("SZY")+(cArqTrb)->TRB_CLIN+(cArqTrb)->TRB_LOJA+(cArqTrb)->TRB_DATA+(cArqTrb)->TRB_GRUPO+(cArqTrb)->TRB_SUBGRP))
				If ZY_REF <> "N"
					RecLock("SZY",.F.)
					SZY->ZY_LITROS	:= (cArqTrb)->TRB_TOTLIT
					SZY->ZY_VALOR	:= (cArqTrb)->TRB_TOTVAL
					SZY->ZY_REF		:= "S"
					MsUnLock("SZY")
				EndIf
			Else
				RecLock("SZY",.T.)
				SZY->ZY_FILIAL	:= xFilial("SZY")
				SZY->ZY_CLI		:= (cArqTrb)->TRB_CLIN
				SZY->ZY_LOJA	:= (cArqTrb)->TRB_LOJA
				SZY->ZY_NOMCLI	:= fBuscaCpo("SA1",1,xFilial("SA1")+(cArqTrb)->TRB_CLIN+(cArqTrb)->TRB_LOJA,"A1_NOME")
				SZY->ZY_ANO		:= Subs((cArqTrb)->TRB_DATA,1,4)
				SZY->ZY_MES		:= Subs((cArqTrb)->TRB_DATA,5,2)
				SZY->ZY_LITROS	:= (cArqTrb)->TRB_TOTLIT
				SZY->ZY_VALOR	:= (cArqTrb)->TRB_TOTVAL
				SZY->ZY_REF		:= "S"
				SZY->ZY_GRUPO  := (cArqTrb)->TRB_GRUPO
				SZY->ZY_SUBGPO := (cArqTrb)->TRB_SUBGRP
				MsUnLock("SZY")
			Endif
	
			u_FB115FAT((cArqTrb)->TRB_CLIN,(cArqTrb)->TRB_LOJA)
	
			(cArqTrb)->(DbSkip())
		End Do
		
		cAliasTMP := GetNextAlias()
		cQuery := " SELECT ZY_CLI, ZY_LOJA, ZY_ANO, SUM(ZY_LITROS) ZY_LITROS " 
		cQuery += " FROM SZY010 "
		cQuery += " WHERE D_E_L_E_T_ = '' " 
		cQuery += "   AND ZY_CLI BETWEEN '"+(cAliasSA1)->A1_COD+"' AND '"+(cAliasSA1)->A1_COD+"'"
		cQuery += "   AND ZY_ANO BETWEEN '"+ Subs(dtos(mv_par01),1,4) + "' AND '" + Subs(dtos(mv_par02),1,4) + "'"
		cQuery += " GROUP BY ZY_CLI, ZY_LOJA, ZY_ANO "
		cQuery += " ORDER BY ZY_ANO "
		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasTMP,.F.,.F.)
		DbSelectArea(cAliasTMP)
		ProcRegua((cAliasTMP)->(RecCount()))
		Do While !(cAliasTMP)->(Eof())
			DbSelectArea("SA1")
			DbSeek(xFilial("SA1") + (cAliasTMP)->ZY_CLI + (cAliasTMP)->ZY_LOJA)
			If SA1->A1_COD + SA1->A1_LOJA == (cAliasTMP)->ZY_CLI + (cAliasTMP)->ZY_LOJA
				If Reclock("SA1", .F.)
					Do Case
						Case (cAliasTMP)->ZY_ANO == "2003"
							SA1->A1_LITRAG7 := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2004"
							SA1->A1_LITRAG8 := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2005"
							SA1->A1_LITRAG9 := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2006"
							SA1->A1_LITRAGA := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2007"
							SA1->A1_LITRAGB := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2008"
							SA1->A1_LITRAGC := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2009"
						    SA1->A1_LITRAGD := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2010"
						   SA1->A1_LITRAGE  := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2011"
						   SA1->A1_LITRAGF	:= (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2012"
						   SA1->A1_LITRAGG  := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2013"
						   SA1->A1_LITRAGH  := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2014"
						   SA1->A1_LITRAGI  := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2015"
						   SA1->A1_LITRAGJ  := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2016"
						   SA1->A1_LITRAGK  := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2017"
						   SA1->A1_LITRAGL  := (cAliasTMP)->ZY_LITROS
						Case (cAliasTMP)->ZY_ANO == "2018" 
						   SA1->A1_LITRAGM  := (cAliasTMP)->ZY_LITROS		   
					EndCase
					MsUnlock()
				EndIf
			EndIf
			(cAliasTMP)->(DbSkip())
		End Do
		(cAliasSA1)->(DbSkip())
	End Do
	Close(oDlg)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _ValidPerg()

	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

	_aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05 F3  GRPSXG
	AADD(_aRegs,{cPerg, "01", "Da data                      ?", "",    "",    "mv_ch1", "D", 08, 0,  0,     "G", "",	 "mv_par01", "",				"",			  "",			    "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",		 "",		 "",	 "",    ""})
	AADD(_aRegs,{cPerg, "02", "Ate a data                   ?", "",    "",	  "mv_ch2", "D", 08, 0,  0,     "G", "",	 "mv_par02", "",				"",			  "",			    "",	 "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",	    "",		 "",		 "",	 "",    ""})
	AADD(_aRegs,{cPerg, "03", "Do cliente                   ?", "",    "",	  "mv_ch3", "C", 06, 0,  0,     "G", "",	 "mv_par03", "",				"",			  "",			    "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",	 "",		 "",		 "",		 "",	 "SA1", ""})
	AADD(_aRegs,{cPerg, "04", "Ate o cliente                ?", "",    "",	  "mv_ch4", "C", 06, 0,  0,     "G", "",	 "mv_par04", "",				"",			  "",			    "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",		 "",		 "",		 "",	 "SA1", ""})

	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock ("SX1", .T.)
		Else
			RecLock ("SX1", .F.)
		EndIf
		For _j := 1 to FCount()
			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut (_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock("SX1")
	Next

	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	Do While ! EOF() .and. x1_grupo == cPerg
		If ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			RecLock("SX1", .F.)
			DbDelete()
			MsUnlock("SX1")
		Endif
		DbSkip()
	Enddo

	RestArea(_aArea)
Return
