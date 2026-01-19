#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ KFAT102  ³ Autor ³ Silvio Cazela         ³ Data ³ 08.11.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Pedidos Por Caminhao (Guia de Carga) Por NF   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 04.08.99 ³ Marcos Martins³ Emissao em faturamento (fora estado/geral) ³±±
±±³ 07.10.99 ³ Silvio Cazela ³ Modificado para pegar quantidade do SC9    ³±±
±±³ Out/2003 ³ Eleandro      ³ Conversao para ap7                         ³±±
±±³ 20.12.10 ³ Jose Vergani  ³ Impressao do peso total da carga e rota    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function KFAT102()
	Local na := 0

	Private cString   := "SF2"
	Private qts       := 04   //Quantidade de Vias Para Impressao da Guia de Carga
	Private cDesc1    := "Este programa tem como objetivo, demostrar os pedidos"
	Private cDesc2    := "informados para cada caminhao por Ordem de Produto."
	Private cDesc3    := ""
	Private tamanho   := "P"
	Private aReturn   := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
	Private nomeprog  := "KFAT102"
	Private aLinha    := {}
	Private nLastKey  := 0
	Private cPerg     := Padr("KFT102",Len(SX1->X1_GRUPO))
	Private _sQuery   := ""
	Private _sQuery2  := ""
	Private _sIn      := ""

	_ValidPerg()
	Pergunte(cPerg,.F.)

	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametro        ³
	//³ mv_par01  Da Nota                          ³
	//³ mv_par02  Ate Nota                         ³
	//³ mv_par03  Serie                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	titulo  := "Guia de Carga - F A T U R A M E N T O - KFAT102"
	cCancel := "***** CANCELADO PELO OPERADOR *****"
	cPerg   := Padr("KFT102",Len(SX1->X1_GRUPO))
	wnrel   := "KFAT102"

	_aVeiculos := {}
	_aCarga := {}
	_cCarga1 := ""
	_cCarga2 := ""
	_dEmissDe := CTOD("")
	_dEmissAte := CTOD("")


	SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)

	If nLastKey == 27
		Set Filter To
		Return
	Endif

	SetDefault(aReturn,cString)

	If nLastKey == 27
		Set Filter To
		Return
	Endif
	/*
	If Empty(mv_par08)
		_sIn := mv_par07
	Else
		_sIn := mv_par07+mv_par08+mv_par09+mv_par10+mv_par11+mv_par12
	EndIf
	
	*/
	_sIn := ''
	If !Empty(mv_par07)
		_sIn += alltrim(mv_par07)
	Endif

	If !Empty(mv_par08)
		_sIn += alltrim(mv_par08)
	Endif

	If !Empty(mv_par09)
		_sIn += alltrim(mv_par09)
	Endif

	If !Empty(mv_par10)
		_sIn += alltrim(mv_par10)
	Endif

	If !Empty(mv_par11)
		_sIn += alltrim(mv_par11)
	Endif

	If !Empty(mv_par12)
		_sIn += alltrim(mv_par12)
	Endif


	_nCont := 1
	Do While _nCont <= mv_par06
		_sQuery := ""
		/*
		If Empty(mv_par03) .And. Empty(mv_par07)
			_sQuery := " SELECT F2.F2_TRANSP, "
			_sQuery += "        F2.F2_DOC, "
			_sQuery += "        F2.F2_VALFAT,"
			_sQuery += "        D2.D2_QUANT, "
			_sQuery += "        D2.D2_QTSEGUM, "
			_sQuery += "        D2.D2_COD, "
			_sQuery += "        D2.D2_DOC, "
			_sQuery += "        B1.B1_UM, "
			_sQuery += "        B1.B1_DESC, "
			_sQuery += "        B1.B1_GRUPO, "
			_sQuery += "        B1.B1_SUBGPO, "
			_sQuery += "        B1.B1_QE, "
			_sQuery += "        B1.B1_PESBRU, " //B1_PESO
			_sQuery += "        F2.F2_CARGA,  "
			_sQuery += "        F2.F2_VEICUL1, "
			_sQuery += "        F2.F2_EMISSAO "
			_sQuery += "   FROM " + RetSqlName("SF2") + " F2, "
			_sQuery += "        " + RetSqlName("SD2") + " D2, "
			_sQuery += "        " + RetSqlName("SB1") + " B1 "
			_sQuery += "  WHERE F2.D_E_L_E_T_ = '' "
			_sQuery += "    AND D2.D_E_L_E_T_ = '' "
			_sQuery += "    AND B1.D_E_L_E_T_ = '' "
			_sQuery += "    AND F2.F2_FILIAL  = '"+xFilial("SF2")+"' "
			_sQuery += "    AND D2.D2_FILIAL  = '"+xFilial("SD2")+"' "
			_sQuery += "    AND B1.B1_FILIAL  = '"+xFilial("SB1")+"' "
			_sQuery += "    AND F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
			If Empty(mv_par15)
				_sQuery += "    AND F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
			Else
				_sQuery += "    AND F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
			Endif
			_sQuery += "    AND F2.F2_SERIE   = '"+mv_par05+"'"
			_sQuery += "    AND D2.D2_DOC     = F2.F2_DOC "
			_sQuery += "    AND D2.D2_COD     = B1.B1_COD "
			_sQuery += " ORDER BY B1.B1_GRUPO, "
			_sQuery += "       B1.B1_SUBGPO, "
			_sQuery += "       B1.B1_COD "
		ElseIf !Empty(mv_par03) .And. Empty(mv_par07)
			_sQuery := "  SELECT B1.B1_GRUPO, "
			_sQuery += "          B1.B1_SUBGPO, "
			_sQuery += "          B1.B1_COD, "
			_sQuery += "          F2.F2_TRANSP, "
			_sQuery += "          F2.F2_DOC, "
			_sQuery += "          F2.F2_VALFAT,"
			_sQuery += "          D2.D2_QUANT, "
			_sQuery += "          D2.D2_QTSEGUM, "
			_sQuery += "          D2.D2_COD, "
			_sQuery += "          D2.D2_DOC, "
			_sQuery += "          B1.B1_UM, "
			_sQuery += "          B1.B1_DESC, "
			_sQuery += "          B1.B1_QE, "
			_sQuery += "          B1.B1_PESBRU, " //B1_PESO
			_sQuery += "          F2.F2_CARGA, "
			_sQuery += "        F2.F2_VEICUL1, "
			_sQuery += "        F2.F2_EMISSAO "
			_sQuery += "     FROM "+RetSqlName("SF2")+" F2, "
			_sQuery += "          "+RetSqlName("SD2")+" D2, "
			_sQuery += "          "+RetSqlName("SB1")+" B1 "
			_sQuery += "    WHERE F2.D_E_L_E_T_ = '' "
			_sQuery += "      AND D2.D_E_L_E_T_ = '' "
			_sQuery += "      AND B1.D_E_L_E_T_ = '' "
			_sQuery += "      AND F2.F2_FILIAL  = '"+xFilial("SF2")+"' "
			_sQuery += "      AND D2.D2_FILIAL  = '"+xFilial("SD2")+"' "
			_sQuery += "      AND B1.B1_FILIAL  = '"+xFilial("SB1")+"' "
			_sQuery += "      AND ( F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
			_sQuery += "       OR F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' ) "
			If Empty(mv_par15)
				_sQuery += "    AND F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
			Else
				_sQuery += "    AND F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
			Endif
			_sQuery += "      AND F2.F2_SERIE   = '"+mv_par05+"' "
			_sQuery += "      AND D2.D2_DOC     = F2.F2_DOC "
			_sQuery += "      AND D2.D2_SERIE   = F2.F2_SERIE "
			_sQuery += "      AND D2.D2_CLIENTE = F2.F2_CLIENTE "
			_sQuery += "      AND D2.D2_LOJA    = F2.F2_LOJA "
			_sQuery += "      AND D2.D2_COD     = B1.B1_COD "
			_sQuery += " ORDER BY B1.B1_GRUPO, "
			_sQuery += "       B1.B1_SUBGPO, "
			_sQuery += "       B1.B1_COD "
		ElseIf Empty(mv_par03) .And. !Empty(mv_par07)
			_sQuery := " SELECT F2.F2_TRANSP, "
			_sQuery += "        F2.F2_DOC, "
			_sQuery += "        F2.F2_VALFAT,"
			_sQuery += "        D2.D2_QUANT, "
			_sQuery += "        D2.D2_QTSEGUM, "
			_sQuery += "        D2.D2_COD, "
			_sQuery += "        D2.D2_DOC, "
			_sQuery += "        B1.B1_UM, "
			_sQuery += "        B1.B1_DESC, "
			_sQuery += "        B1.B1_GRUPO, "
			_sQuery += "        B1.B1_SUBGPO, "
			_sQuery += "        B1.B1_QE, "
			_sQuery += "        B1.B1_PESBRU, " //B1_PESO
			_sQuery += "        F2.F2_CARGA, "
			_sQuery += "        F2.F2_VEICUL1, "
			_sQuery += "        F2.F2_EMISSAO "
			_sQuery += "   FROM " + RetSqlName("SF2") + " F2, "
			_sQuery += "        " + RetSqlName("SD2") + " D2, "
			_sQuery += "        " + RetSqlName("SB1") + " B1 "
			_sQuery += "  WHERE F2.D_E_L_E_T_ = '' "
			_sQuery += "    AND D2.D_E_L_E_T_ = '' "
			_sQuery += "    AND B1.D_E_L_E_T_ = '' "
			_sQuery += "    AND F2.F2_FILIAL  = '"+xFilial("SF2")+"' "
			_sQuery += "    AND D2.D2_FILIAL  = '"+xFilial("SD2")+"' "
			_sQuery += "    AND B1.B1_FILIAL  = '"+xFilial("SB1")+"' "
			_sQuery += "    AND F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
			_sQuery += "    AND F2.F2_SERIE   = '"+mv_par05+"'"
			If Empty(mv_par15)
				_sQuery += "    AND F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
			Else
				_sQuery += "    AND F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
			Endif
			_sQuery += "    AND D2.D2_DOC     = F2.F2_DOC "
			_sQuery += "    AND D2.D2_COD     = B1.B1_COD "
			_sQuery += " ORDER BY B1.B1_GRUPO, "
			_sQuery += "       B1.B1_SUBGPO, "
			_sQuery += "       B1.B1_COD "
		EndIf
		
		*/

		_sQuery := " SELECT F2.F2_TRANSP, " 
		_sQuery += "        F2.F2_DOC, " 
		_sQuery += "        F2.F2_VALFAT," 
		_sQuery += "        D2.D2_QUANT, " 
		_sQuery += "        D2.D2_QTSEGUM, " 
		_sQuery += "        D2.D2_COD, "  
		_sQuery += "        D2.D2_DOC, " 
		_sQuery += "        B1.B1_UM, "    
		_sQuery += "        B1.B1_DESC, " 
		_sQuery += "        B1.B1_GRUPO, " 
		_sQuery += "        B1.B1_SUBGPO, " 
		_sQuery += "        B1.B1_QE, " 
		_sQuery += "        B1.B1_PESBRU, "   //B1_PESO 
		_sQuery += "        F2.F2_CARGA,  " 
		_sQuery += "        F2.F2_VEICUL1, " 
		_sQuery += "        F2.F2_EMISSAO,B1.B1_PRICARG, B1_DCONV " 
		_sQuery += "   FROM "  + RetSqlName("SD2") + " D2 WITH (NOLOCK) " 
		_sQuery +=" INNER JOIN " + RetSqlName("SF2") +  " AS F2 WITH (NOLOCK)" 
		_sQuery +=" ON F2_FILIAL  = D2_FILIAL " 
		_sQuery +=" AND F2_DOC     = D2_DOC" 
		_sQuery +=" AND F2_SERIE   = D2_SERIE" 
		_sQuery +=" AND	F2_CLIENTE = D2_CLIENTE" 
		_sQuery +=" AND	F2_LOJA = D2_LOJA" 
		_sQuery +=" AND	F2.R_E_C_D_E_L_=0" 
		
		_sQuery +=" INNER JOIN "+ RetSqlName("SB1") +  " AS B1 WITH (NOLOCK)" 
		_sQuery +=" ON B1_COD = D2_COD " 
		_sQuery +=" AND B1.B1_FILIAL = ''" 
		_sQuery +=" AND B1.R_E_C_D_E_L_=0" 

		_sQuery += "  WHERE D2.R_E_C_D_E_L_=0 "                               
		_sQuery += "    AND D2.D_E_L_E_T_ = '' " 
		_sQuery += "    AND F2.F2_FILIAL  = '"+xFilial("SF2")+"' " 
		_sQuery += "    AND D2.D2_FILIAL  = '"+xFilial("SD2")+"' " 
		_sQuery += "   AND ( "

		if !Empty(mv_par02) .and. !Empty(mv_par04) // dois intervalos
			_sQuery += "      F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
			_sQuery += "       OR F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
		ElseIf !Empty(mv_par02) // informou 1 intervalo
			_sQuery += "   F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
		Elseif !Empty(mv_par04) // apenas o segundo
			_sQuery += "    F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
		Endif

		If !Empty(_sIN) .and. (!Empty(mv_par02) .or. !Empty(mv_par04))
			_sQuery += "   OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		ElseIf !Empty(_sIN)
			_sQuery += "    OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		ElseIf !Empty(_sIN) .and. (Empty(mv_par02) .and. Empty(mv_par04)) //só foi informado intervalo
			_sQuery += "    F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		Endif

		_sQuery += "   ) "

		_sQuery += "   AND ( "
		If !Empty(mv_par14) .and. Empty(mv_par15)
			_sQuery += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
		ElseIf !Empty(mv_par14) .and. !Empty(mv_par15)
			_sQuery += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
			_sQuery += "    OR F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
		Else
			_sQuery += "    F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
		Endif

		_sQuery += "   ) "

		_sQuery += "    AND F2.F2_SERIE   = '"+mv_par05+"'"
		_sQuery += "    AND D2.D2_DOC     = F2.F2_DOC "
		_sQuery += "    AND D2.D2_COD     = B1.B1_COD "
		_sQuery += " ORDER BY B1.B1_GRUPO, B1.B1_PRICARG, "
		_sQuery += "       B1.B1_SUBGPO, "
		_sQuery += "       B1.B1_COD "


		//_sQuery := ChangeQuery(_sQuery)
		DbUseARea(.t.,"TOPCONN", TcGenQry(,,_sQuery),'TMP',.f.,.f.)

		RptStatus({|| _GuiaFat() })

		dbSelectArea("TMP")
		dbCloseArea()

		dbSelectArea("TMP2")
		dbCloseArea()
		_nCont := _nCont + 1
	Enddo

	Set Device To Screen

	If ( aReturn[5]==1 )
		Set Print to
		dbCommitall()
		ourspool(wnrel)
	EndIf

	MS_Flush()



	_mv_par01 := mv_par01
	_mv_par02 := mv_par02
	_mv_par03 := mv_par03
	_mv_par04 := mv_par04

	_mv_par07 := mv_par07
	_mv_par08 := mv_par08
	_mv_par09 := mv_par09
	_mv_par10 := mv_par10
	_mv_par11 := mv_par11
	_mv_par12 := mv_par12


	//20140506 - Chama envio de rota para MobileIt
	_cPerg := PADR("DWMOBIT", Len(SX1->X1_GRUPO), " ")

	//DAK_FILIAL+DAK_COD+DAK_SEQCAR
	_dEmissDe  := Posicione("DAK",1,xFilial("DAK")+_cCarga1,"DAK_DATA")
	_dEmissAte := Posicione("DAK",1,xFilial("DAK")+_cCarga2,"DAK_DATA")

	_aVeiCar := {}
	for na := 1 to len(_aCarga)

		_cVeiCarg := Posicione("DAK",1,xFilial("DAK")+_aCarga[na],"DAK_CAMINH")

		If Ascan(_aVeiCar,{|x| x[1] == alltrim(_cVeiCarg) } ) == 0
			AADD(_aVeiCar,{alltrim(_cVeiCarg)})
		Endif


	Next

/*	For nx:=1 to len(_aVeiCar)
		If !Empty(_aVeiculos[nx])
			U_GravaSX1(_cPerg, "01", "      ")
			U_GravaSX1(_cPerg, "02", "ZZZZZZ")
			//U_GravaSX1(_cPerg, "03", STOD(_aVeiculos[nx][2]))
			//U_GravaSX1(_cPerg, "04", STOD(_aVeiculos[nx][2]))
			U_GravaSX1(_cPerg, "03", _dEmissDe)
			U_GravaSX1(_cPerg, "04", _dEmissAte)
			U_GravaSX1(_cPerg, "05", "      ")
			U_GravaSX1(_cPerg, "06", "ZZZZZZ")
			U_GravaSX1(_cPerg, "07", _aVeiCar[nx][1])
			U_GravaSX1(_cPerg, "08", _aVeiCar[nx][1])
			U_GravaSX1(_cPerg, "09", _mv_par01)
			U_GravaSX1(_cPerg, "10", _mv_par02)
			U_GravaSX1(_cPerg, "11", _mv_par03)
			U_GravaSX1(_cPerg, "12", _mv_par04)
			U_GravaSX1(_cPerg, "13", _mv_par07)
			U_GravaSX1(_cPerg, "14", _mv_par08)
			U_GravaSX1(_cPerg, "15", _mv_par09)
			U_GravaSX1(_cPerg, "16", _mv_par10)
			U_GravaSX1(_cPerg, "17", _mv_par11)
			U_GravaSX1(_cPerg, "18", _mv_par12)
			U_DWMOBIT()
		Endif
	Next
*/	



	/*For nx:=1 to len(_aVeiculos)
		If !Empty(_aVeiculos[nx])
			U_GravaSX1(_cPerg, "01", "      ")
			U_GravaSX1(_cPerg, "02", "ZZZZZZ")
			//U_GravaSX1(_cPerg, "03", STOD(_aVeiculos[nx][2]))
			//U_GravaSX1(_cPerg, "04", STOD(_aVeiculos[nx][2]))
			U_GravaSX1(_cPerg, "03", _dEmissDe)
			U_GravaSX1(_cPerg, "04", _dEmissAte)
			U_GravaSX1(_cPerg, "05", "      ")
			U_GravaSX1(_cPerg, "06", "ZZZZZZ")
			U_GravaSX1(_cPerg, "07", _aVeiculos[nx][1])
			U_GravaSX1(_cPerg, "08", _aVeiculos[nx][1])
			U_GravaSX1(_cPerg, "09", _mv_par01)
			U_GravaSX1(_cPerg, "10", _mv_par02)
			U_GravaSX1(_cPerg, "11", _mv_par03)
			U_GravaSX1(_cPerg, "12", _mv_par04)
			U_GravaSX1(_cPerg, "13", _mv_par07)
			U_GravaSX1(_cPerg, "14", _mv_par08)
			U_GravaSX1(_cPerg, "15", _mv_par09)
			U_GravaSX1(_cPerg, "16", _mv_par10)
			U_GravaSX1(_cPerg, "17", _mv_par11)
			U_GravaSX1(_cPerg, "18", _mv_par12)
			U_DWMOBIT()
		Endif
	Next*/
	
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFAT102   ºAutor  ³Microsiga           º Data ³  01/25/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _GuiaFat()

	dbselectarea("TMP")
	DbGoTOp()

	cbcont := 0
	cbtxt  := space(10)
	cabec1 := replic(".",80)
	cabec2 := ""
	li     := 80
	m_pag  := 01
	xSgpo  := B1_SUBGPO
	pQi1   := 0
	pQit1  := 0
	pQit2  := 0
	pesot  := 0
	pesot1 := 0
	qTrans := qCarga:= Space(6)
	litros := 0

	cabec1      := " QTDE NOME DO PRODUTO                UM                                         "
	cabec2      := ""

	nTipo  := IIF(aReturn[4]==1,15,18)

	SetRegua(LastRec())


	If Li>58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif

	@ Li,000 psay "Guia de Carga - F A T U R A M E N T O - KFAT102"
	li := li + 1
	@ Li,000 psay "Data     : "+dtoc(ddatabase)
	li := li + 1
	If Empty(mv_par03)
		@ li,000 psay "Da Nota : "+mv_par01+" a "+mv_par02+" Serie "+mv_par05
	Else
		@ li,000 psay "Primeiro Intervalo De: "+mv_par01+" A "+mv_par02+" Serie: "+mv_par05
		li++
		@ li,000 psay "Segundo Intervalo  De: "+mv_par03+" A "+mv_par04+" Serie: "+mv_par05
	EndIf

	_sIn := ''
	If !Empty(mv_par07)
		_sIn += alltrim(mv_par07)
	Endif

	If !Empty(mv_par08)
		_sIn += alltrim(mv_par08)
	Endif

	If !Empty(mv_par09)
		_sIn += alltrim(mv_par09)
	Endif

	If !Empty(mv_par10)
		_sIn += alltrim(mv_par10)
	Endif

	If !Empty(mv_par11)
		_sIn += alltrim(mv_par11)
	Endif

	If !Empty(mv_par12)
		_sIn += alltrim(mv_par12)
	Endif

	li++

	If !Empty(_sIn)
		@ li,000 psay "Nota Especifica: "
		If Len(_sIn) <= 60
			@ li,018 psay _sIn
			li++
		Else
			nFaixa :=1
			While nFaixa  < len (_sIn)

				If nFaixa+60 > len (_sIn)
					@ li,018 psay Substring(_sIn,nFaixa, len(_sIn))
					li++
				Else
					@ li,018 psay Substring(_sIn,nFaixa, 60)
					li++
				Endif
				nFaixa += 60
			Enddo

		Endif

	Endif



	If Empty(mv_par13)
		@ li,000 psay "Da Carga : "+mv_par13+" a "+mv_par14
	Else
		@ li,000 psay "Cargas Especificas: "+mv_par15
		li++
	EndIf

	li := li + 2

	cQuebra := .T.
	qtSeca := 0 //20211114 - Marchi - Desconsiderar grupo 004 - Seca do total de volumes, cfe solicitado por Diogo

	While (!eof())

		IF lEnd
			@Li,001 Psay "******CANCELADO PELO OPERADOR******"
			EXIT
		ENDIF

		IncRegua()

		If Li>58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		Endif


		If B1_GRUPO > '0001' .and. cQuebra //.AND. B1_SUBGPO <> '07'
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			cQuebra := .F.
		Endif

		//Verificar veiculos distintos para envio do mobileit
		//If Ascan(_aVeiculos, alltrim(F2_VEICUL1)) == 0_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem})

		/*If Ascan(_aVeiculos,{|x| x[1]+x[2] == alltrim(F2_VEICUL1)+F2_EMISSAO } ) == 0
		AADD(_aVeiculos,{alltrim(F2_VEICUL1),F2_EMISSAO})
	Endif*/
	
	If Ascan(_aVeiculos,{|x| x[1] == alltrim(F2_VEICUL1) } ) == 0
		AADD(_aVeiculos,{alltrim(F2_VEICUL1)})
	Endif
	
	
	If Ascan(_aCarga,alltrim(F2_CARGA) ) == 0
		AADD(_aCarga,alltrim(F2_CARGA))
	Endif
		
		
	/*//20150129 - seta data inicial e final para mandara para o envio do MobileIt
	if Empty(_dEmissDe)
		_dEmissDe  := F2_EMISSAO
	Endif
	
	if Empty(_dEmissAte)
		_dEmissAte := F2_EMISSAO
	Endif
	
	_dEmissDe := IIF(F2_EMISSAO < _dEmissDe, F2_EMISSAO, _dEmissDe)
	_dEmissAte := IIF(F2_EMISSAO > _dEmissAte, F2_EMISSAO, _dEmissAte)*/
	
	
	//20150423 // define a maior e menor carga para buscar a data de emissão de cada 
	if Empty(_cCarga1)
		_cCarga1  := F2_CARGA
	Endif
	
	if Empty(_cCarga2)
		_cCarga2  := F2_CARGA
	Endif
	
	_cCarga1 := IIF(F2_CARGA < _cCarga1, F2_CARGA, _cCarga1)
	_cCarga2 := IIF(F2_CARGA > _cCarga2, F2_CARGA, _cCarga2)
	
	
	
	
	qt   := qtp  :=  0
	yy   := alltrim(B1_DESC)
	um   := alltrim(B1_UM)
	_Sub := B1_SUBGPO
	_Descri := B1_DESC
	_cod := ALLTRIM(D2_COD)

	Do while yy == alltrim(B1_DESC)
		
		
		//20211114 - Marchi - Desconsiderar grupo 004 - Seca do total de volumes, cfe solicitado por Diogo
		If B1_GRUPO == '0004' // Linha Seca
			qtSeca += D2_QUANT
		EndIf

		qt:=qt+D2_QUANT
		qtp:=qtp+(D2_QUANT*B1_PESBRU)
		litros := litros + ROUND(D2_QUANT*B1_DCONV,3) //Troca_Segunda_Unidade (D2_QTSEGUM)
		_Descri := B1_DESC
		dbskip()
	Enddo
	//  @ li,000	psay chr(27)+ chr(69)
	
	//Código 84162696  Cookies & Cream e Sorveteria
	//Código 84169036  Sorveteria Chocoflocos
	
	
	if _Sub $ "07/10/11/20/22/34/35/36/37/38" .and. !("4X2L" $ _Descri)// .AND. !(alltrim(_cod) $ "84162396/84169036") //apenas por 30 dias
		_qt2 := qt/4
		//20140116 - Solicitado pelo Diogo que não imprimisse mais informação de volumes fracionados
		//@ li,000	psay str(qt,5)+SPACE(02)+yy+replic(".",30-len(yy))+SPACE(01)+um+SPACE(01)+str(_qt2,6,2)
		@ li,000	psay str(qt,5)+SPACE(02)+yy+replic(".",30-len(yy))+SPACE(01)+um //+SPACE(01)+str(_qt2,6,2)
	elseif _Sub $ "12"
		_qt2 := qt/6
		//20140116 - Solicitado pelo Digo que não imprimisse mais informação de volumes fracionados
		//@ li,000	psay str(qt,5)+SPACE(02)+yy+replic(".",30-len(yy))+SPACE(01)+um+SPACE(01)+str(_qt2,6,2)
		@ li,000	psay str(qt,5)+SPACE(02)+yy+replic(".",30-len(yy))+SPACE(01)+um //+SPACE(01)+str(_qt2,6,2)
	elseif "4X2L" $ _Descri
		@ li,000	psay str(qt,5)+SPACE(02)+yy+replic(".",30-len(yy))+SPACE(01)+um //+SPACE(01)+str(qt,6,2)
		
	else/*if alltrim(_cod) $ "84162396/84169036" //20160425 - apenas por 30 dias 
		_qt2 := NoRound(qt/4,0)
		_resto :=  Mod(qt,4)
		_valor := val(alltrim(STR(_qt2,5)) + '.' + alltrim(STR(_resto,5)))

		@ li,000	psay str(qt,5) +SPACE(02)+yy+replic(".",30-len(yy))+SPACE(01)+um  + SPACE(05) + str(_qt2,3) + ' FARDOS' + SPACE(02) + STR(_resto,5) + ' UNIDADES'              //+SPACE(01)+str(qt,6,2)	
		//@ li,000	psay str(_qt2,5) +SPACE(02)+yy+replic(".",30-len(yy))+SPACE(01)+"CX"  + SPACE(05) + IIF(_resto > 0 , STR(_resto,5) + ' UNIDADES',"")              //+SPACE(01)+str(qt,6,2)
		qt := qt/4
	else*/
		_qt2 := 0
		@ li,000	psay str(qt,5)+SPACE(01)+yy+replic(".",30-len(yy))+SPACE(01)+um
	endif
	

	
	/*
	84154973/84157077/84154949/84154954
	*/	

		//@ li,000	psay chr(27)+ chr(70)
		pQi1   := pQi1   + qt
		pQit1  := pQit1  + qt
		pQit2  := pQit2  + qt
		pesot  := pesot  + qtp
		pesot1 := pesot1 + qtp

		li := li + 1

		If ( xSgpo<>B1_SUBGPO ) .or. ( Eof() ) //.or. ( qTrans <> F2_TRANSP )
			xx:=alltrim(str(pQit2))//xx:=alltrim(str(pQit2,7))
			@ li,000 psay replic("-",77-len(xx))+xx
			pQit2 := 0
			li := li + 1
			xSgpo := B1_SUBGPO
		EndIf

	End

	li := li + 1

	If Li>58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif

	@ li, 000 psay "TOTAL DA CARGA-> VOLUMES: "+cValToChar(pQi1 - qtSeca)+" LITROS: "+cValToChar(litros)+" PESO TOTAL: "+cValToChar(pEsot) //20211114 - Marchi - Desconsiderar grupo 004 - Seca do total de volumes, cfe solicitado por Diogo. Era //@ li, 000 psay "TOTAL DA CARGA-> VOLUMES: "+cValToChar(pQi1)+" LITROS: "+cValToChar(litros)+" PESO TOTAL: "+cValToChar(pEsot)
//@ li, 019 psay "VOLUMES: "+cValToChar(pQi1) //alltrim(str(pQi1,7))
//@ li, 027 psay "LITROS: "+cValToChar(litros) //alltrim(str(litros,8,2))
//@ li ,038 psay "PESO TOTAL: "+cValToChar(pEsot) //alltrim(str(pEsot,7))
//@ li ,038 psay " Quilos / " +alltrim(str(litros,8,2))
/*
_sQuery2 := ""
If Empty(mv_par03) .And. Empty(mv_par07)
	_sQuery2 := " SELECT A1.A1_MUN, "
	_sQuery2 += "        COUNT(*) AS QTNF "
	_sQuery2 += "   FROM "+RetSqlName("SA1")+" A1, "
	_sQuery2 += "        "+RetSqlName("SF2")+" F2 "
	_sQuery2 += "  WHERE A1.A1_COD     = F2.F2_CLIENTE AND "
	_sQuery2 += "        A1.A1_LOJA    = F2.F2_LOJA AND "
	_sQuery2 += "        A1.A1_FILIAL  = '" + xFilial('SA1') + "' AND "
	_sQuery2 += "        A1.D_E_L_E_T_ = '' AND "
	_sQuery2 += "        F2.F2_DOC     BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND "
	_sQuery2 += "        F2.F2_SERIE   = '"+mv_par05+"' "
	If Empty(mv_par15)
		_sQuery2 += "    AND F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
	Else
		_sQuery2 += "    AND F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
	Endif
	_sQuery2 += "    AND F2.D_E_L_E_T_ = '' AND "
	_sQuery2 += "        F2.F2_FILIAL  = '"+xFilial('SF2')+"' "
	_sQuery2 += " GROUP BY A1.A1_MUN "
	_sQuery2 += " ORDER BY A1.A1_MUN "
ElseIf !Empty(mv_par03) .And. Empty(mv_par07)
	_sQuery2 += "  SELECT A1.A1_MUN, COUNT(F2.F2_DOC) AS QTNF "
	_sQuery2 += "     FROM "+RetSqlName("SA1")+" A1, "
	_sQuery2 += "          "+RetSqlName("SF2")+" F2 "
	_sQuery2 += "    WHERE A1.A1_COD     = F2.F2_CLIENTE AND "
	_sQuery2 += "          A1.A1_LOJA    = F2.F2_LOJA AND "
	_sQuery2 += "          A1.A1_FILIAL  = '"+ xFilial('SA1') + "' AND "
	_sQuery2 += "          A1.D_E_L_E_T_ = '' AND "
	_sQuery2 += "          ( F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' OR "
	_sQuery2 += "            F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' ) AND "
	_sQuery2 += "          F2.F2_SERIE   = '"+mv_par05+"' "
	If Empty(mv_par15)
		_sQuery2 += "    AND F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
	Else
		_sQuery2 += "    AND F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
	Endif
	_sQuery2 += "       AND F2.D_E_L_E_T_ = '' AND "
	_sQuery2 += "          F2.F2_FILIAL  = '"+xFilial('SF2')+"' "
	_sQuery2 += " GROUP BY A1.A1_MUN "
ElseIf Empty(mv_par03) .And. !Empty(mv_par07)
	_sQuery2 := " SELECT A1.A1_MUN, "
	_sQuery2 += "        COUNT(*) AS QTNF "
	_sQuery2 += "   FROM "+RetSqlName("SA1")+" A1, "
	_sQuery2 += "        "+RetSqlName("SF2")+" F2 "
	_sQuery2 += "  WHERE A1.A1_COD     = F2.F2_CLIENTE AND "
	_sQuery2 += "        A1.A1_LOJA    = F2.F2_LOJA AND "
	_sQuery2 += "        A1.A1_FILIAL  = '" + xFilial('SA1') + "' AND "
	_sQuery2 += "        A1.D_E_L_E_T_ = '' AND "
	_sQuery2 += "        F2.F2_DOC     IN "+FORMATIN(ALLTRIM(_sIn),";")
	_sQuery2 += "    AND F2.F2_SERIE   = '"+mv_par05+"' "
	If Empty(mv_par15)
		_sQuery2 += "    AND F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
	Else
		_sQuery2 += "    AND F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
	Endif
	_sQuery2 += "    AND F2.D_E_L_E_T_ = '' AND "
	_sQuery2 += "        F2.F2_FILIAL  = '"+xFilial('SF2')+"' "
	_sQuery2 += " GROUP BY A1.A1_MUN "
	_sQuery2 += " ORDER BY A1.A1_MUN "
EndIf
*/


	_sQuery2 := ""

	_sQuery2 := " SELECT A1.A1_MUN, "
	_sQuery2 += "        COUNT(*) AS QTNF "
	_sQuery2 += "   FROM "+RetSqlName("SA1")+" A1 WITH (NOLOCK) 	 "

	_sQuery2+=" INNER JOIN " +RetSqlName("SF2")+ " F2 WITH (NOLOCK) "
	_sQuery2+="  ON A1.A1_COD     = F2.F2_CLIENTE "
	_sQuery2+="  AND A1.A1_LOJA    = F2.F2_LOJA "
	_sQuery2+="  AND     F2.F2_SERIE   = '"+mv_par05+"'"
	_sQuery2+="  AND F2.R_E_C_D_E_L_=0"


	_sQuery2 += "  WHERE A1.A1_FILIAL  = '  ' "
	_sQuery2 += "  AND A1.R_E_C_D_E_L_=0"
	_sQuery2 += "   AND F2.F2_SERIE   = '"+mv_par05+"' "
	_sQuery2 += "   AND ( "

	if !Empty(mv_par02) .and. !Empty(mv_par04) // dois intervalos
		_sQuery2 += "      F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
		_sQuery2 += "       OR F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
	elseIf !Empty(mv_par02) // informou 1 intervalo
		_sQuery2 += "   F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
	Elseif !Empty(mv_par04) // apenas o segundo
		_sQuery2 += "    F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
	Endif

	If !Empty(_sIN) .and. (!Empty(mv_par02) .or. !Empty(mv_par04))
		_sQuery2 += "   OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
	ElseIf !Empty(_sIN)
		_sQuery2 += "    OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
	ElseIf !Empty(_sIN) .and. (Empty(mv_par02) .and. Empty(mv_par04)) //só foi informado intervalo
		_sQuery2 += "    F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
	Endif

	_sQuery2 += "   ) "

	_sQuery2 += "   AND ( "
	If !Empty(mv_par14) .and. Empty(mv_par15)
		_sQuery2 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
	ElseIf !Empty(mv_par14) .and. !Empty(mv_par15)
		_sQuery2 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
		_sQuery2 += "    OR F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
	Else
		_sQuery2 += "    F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
	Endif

	_sQuery2 += "   ) "

	_sQuery2 += "    AND F2.D_E_L_E_T_ = '' AND "
	_sQuery2 += "        F2.F2_FILIAL  = '"+xFilial('SF2')+"' "
	_sQuery2 += " GROUP BY A1.A1_MUN "
	_sQuery2 += " ORDER BY A1.A1_MUN "


	//_sQuery2 += ChangeQuery(_sQuery2)
	DbUseArea(.t.,"TOPCONN", TcGenQry(,,_sQuery2),'TMP2',.f.,.f.)

	RptStatus({|| _GuiaFat1() })

Return

//FUNCAO QUE CONTROLA A IMPRESSAO
Static Function _GuiaFat1()
	Local i := 0

	dbselectarea("TMP")

	cbcont   := 0
	cbtxt    := space(10)
	cabec1   := replic(".",80)
	cabec2   := ""
	xSgpo    := B1_SUBGPO
	pQi1     := 0
	pQit1    := 0
	pQit2    := 0
	pesot    := 0
	pesot1   := 0
	qTrans   := Space(6)
	qCarga   := Space(6)
	litros   := 0
	_xValTot := 0
	_zDoc    := "######"

	cabec1      := " QTDE NOME DO PRODUTO                UM                                         "
	cabec2      := ""

	SetRegua(LastRec())

	_aCid := {} // cidades onde ha entrega
	_aQtd := {} // quantidade de notas fiscais por cidade

	do While ( !eof() )
		IncRegua()

		qt :=  qtp  :=  0
		yy := trim(B1_DESC)
		um :=Alltrim(B1_UM)
		Do while yy==trim(B1_DESC)
			qt:=qt+D2_QUANT
			qtp:=qtp+(D2_QUANT*B1_PESBRU)
			dbskip()
		Enddo

	enddo

	li := li + 1

	If Li>58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif

	DbSelectArea('TMP2')
	DbGoTop()

	li++

	If Li>58
		//Li := 01
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif

	@ li, 10 pSay 'Cidade           Qtd NFs'

	li++

	_nQtNf := 0
	Do While !eof()
		If Li>58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		Endif
		@ li,10 pSay TMP2->A1_MUN + '    ' + tran(TMP2->QTNF,'9999')
		_nQtNf := _nQtNf + TMP2->QTNF
		li++
		DbSkip()
	EndDo
	li++

	//If Li>58
	//   Li := 01
	//Endif

	li++

	@ li,10 pSay 'Qt Total de NFs    ' + tran(_nQtNf,'9999')
	li++
	@ li,00 pSay '__________________________________________________________________________'
	//li := 80

	pQi1  := 0
	pesot := 0

	li++
	li++
	@ li, 45 pSay '------------- VOLUMES -------------'
	li++
	//****************QNT. DE PEDIDOS LIBERADOS******************

	@ li, 00 pSay 'Cidade'
	@ li, 30 pSay 'Qtd.Ped.'
	@ li, 40 pSay 'Total  Impulse  Take_Home  Scooping'
	@ li, 00 pSay '__________________________________________________________________________'
	li++
	li++

	cQuery3 := " SELECT A1_MUN, A1_EST,COUNT(DISTINCT F2_DOC)  AS NOTAS, SUM (D2_QUANT) AS VOLUME "
	cQuery3 += " FROM "+RetSqlName("SA1")+ " AS A1 WITH (NOLOCK)"

	cQuery3 += " INNER JOIN " +RetSqlName("SF2")+ " AS F2 WITH (NOLOCK) "
	cQuery3 += "	ON F2_CLIENTE =A1_COD "
	cQuery3 += "   AND F2.F2_LOJA = A1.A1_LOJA   "
	cQuery3 += "   AND F2.F2_SERIE   = '0'  "
	cQuery3 += "   AND F2.R_E_C_D_E_L_=0"

	cQuery3 += "  INNER JOIN " +RetSqlName("SD2")+ " AS D2 WITH (NOLOCK)"
	cQuery3 += "	 ON D2_FILIAL =F2_FILIAL"
	cQuery3 += "	AND D2_DOC =F2_DOC"
	cQuery3 += "	AND D2_SERIE =F2_SERIE  "
	cQuery3 += "	AND	D2_CLIENTE =F2_CLIENTE "
	cQuery3 += "	AND	D2_LOJA = F2_LOJA "
	cQuery3 += "	AND	D2.R_E_C_D_E_L_=0"

	cQuery3 += " WHERE A1_FILIAL = '  '  "
	cQuery3 += " AND A1_LOJA = F2_LOJA "
	cQuery3 += " AND A1.R_E_C_D_E_L_=0"
	cQuery3 += " AND F2_FILIAL = '"+xFilial("SF2")+"'"
	cQuery3 += " AND D2_FILIAL = '"+xFilial("SD2")+"'"

	//cQuery3 += " AND ((F2_DOC BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "') OR (F2_DOC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "')) "

	cQuery3 += "   AND ( "

	if !Empty(mv_par02) .and. !Empty(mv_par04) // dois intervalos
		cQuery3 += "      F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
		cQuery3 += "       OR F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
	elseIf !Empty(mv_par02) // informou 1 intervalo
		cQuery3 += "   F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
	Elseif !Empty(mv_par04) // apenas o segundo
		cQuery3 += "    F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
	Endif

	If !Empty(_sIN) .and. (!Empty(mv_par02) .or. !Empty(mv_par04))
		cQuery3 += "   OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
	ElseIf !Empty(_sIN)
		cQuery3 += "    OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
	ElseIf !Empty(_sIN) .and. (Empty(mv_par02) .and. Empty(mv_par04)) //só foi informado intervalo
		cQuery3 += "    F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
	Endif

	cQuery3 += "   ) "

	cQuery3 += "   AND ( "
	If !Empty(mv_par14) .and. Empty(mv_par15)
		cQuery3 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
	ElseIf !Empty(mv_par14) .and. !Empty(mv_par15)
		cQuery3 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
		cQuery3 += "    OR F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
	Else
		cQuery3 += "    F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
	Endif

	cQuery3 += "   ) "


	cQuery3 += " GROUP BY A1_MUN, A1_EST "
	cQuery3 += " ORDER BY A1_MUN "

	PEDIDOS = U_Qry2Array(cQuery3)

	//VARIAVEIS DOS TOTAIS RODAPE
	nImpulseTot	:=0
	n_Take		:=0
	nTotGer		:=0
	nScooping	:=0
	nPed		:=0

	For i:=1 to len(PEDIDOS)
		If li>55
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		Endif

		_nTotal := 0

		@ li,00 pSay AllTrim(PEDIDOS[i,1]) + ' - ' +AllTrim(PEDIDOS[i,2])
		@ li,30 pSay PEDIDOS[i,3]

		nPed:= nPed + PEDIDOS[i,3]

		//TMP5 = Impulse
		cQuery4 := " SELECT SUM(D2_QUANT) AS D2_QUANT "
		cQuery4 += " FROM "+RetSqlName("SA1")+" AS A1 WITH (NOLOCK) "

		cQuery4 += " INNER JOIN "+RetSqlName("SF2")+" AS F2 WITH (NOLOCK) "
		cQuery4 += " ON F2_CLIENTE =A1_COD "
		cQuery4 += " AND F2.F2_LOJA = A1.A1_LOJA    "
		cQuery4 += " AND F2.F2_SERIE   = '0'   "
		cQuery4 += " AND F2.R_E_C_D_E_L_=0 "

		cQuery4 += " INNER JOIN "+RetSqlName("SD2")+" AS D2 WITH (NOLOCK)"
		cQuery4 += " ON D2_FILIAL = F2_FILIAL "
		cQuery4 += " AND D2_DOC = F2_DOC "
		cQuery4 += " AND D2_SERIE = F2_SERIE    "
		cQuery4 += " AND	D2_CLIENTE = F2_CLIENTE  "
		cQuery4 += " AND	D2_LOJA = F2_LOJA  "
		cQuery4 += " AND	D2.R_E_C_D_E_L_=0 "

		cQuery4 += " WHERE A1.D_E_L_E_T_ = '' "
		cQuery4 += " AND A1.R_E_C_D_E_L_=0 "
		cQuery4 += " AND F2_FILIAL = '"+xFilial('SF2')+"'"  "
		cQuery4 += " AND F2.D_E_L_E_T_ = '' "
		cQuery4 += " AND A1_MUN = '" + PEDIDOS[i,1] + "' "
		cQuery4 += " AND D2_GRUPO = '0001' "
		//cQuery4 += " AND ((D2_DOC BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "')OR (D2_DOC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04+"')) "


		cQuery4 += "   AND ( "

		if !Empty(mv_par02) .and. !Empty(mv_par04) // dois intervalos
			cQuery4 += "      F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
			cQuery4 += "       OR F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
		ElseIf !Empty(mv_par02) // informou 1 intervalo
			cQuery4 += "   F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
		Elseif !Empty(mv_par04) // apenas o segundo
			cQuery4 += "    F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
		Endif

		If !Empty(_sIN) .and. (!Empty(mv_par02) .or. !Empty(mv_par04))
			cQuery4 += "   OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		ElseIf !Empty(_sIN)
			cQuery4 += "    OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		ElseIf !Empty(_sIN) .and. (Empty(mv_par02) .and. Empty(mv_par04)) //só foi informado intervalo
			cQuery4 += "    F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		Endif

		cQuery4 += "   ) "



		cQuery4 += "   AND ( "
		If !Empty(mv_par14) .and. Empty(mv_par15)
			cQuery4 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
		ElseIf !Empty(mv_par14) .and. !Empty(mv_par15)
			cQuery4 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
			cQuery4 += "    OR F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
		Else
			cQuery4 += "    F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
		Endif

		cQuery4 += "   ) "

		cQuery4 += " GROUP BY A1.A1_MUN, A1_EST "

		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery4),"TMP5",.f.,.f.)

		IF TMP5->D2_QUANT > 0
			@ li,50 pSay TMP5->D2_QUANT // - 1
		ELSE
			@ li,50 pSay 0
		endif

		nImpulseTot:= nImpulseTot+TMP5->D2_QUANT
		_nTotal += TMP5->D2_QUANT //- 1

		//TMP6 - Take Home
		cQuery5 := " SELECT SUM(D2_QUANT) AS D2_QUANT "
		cQuery5 += " FROM "+RetSqlName("SA1")+" AS A1 WITH (NOLOCK)"

		cQuery5 += " INNER JOIN "+RetSqlName("SF2")+" AS F2 WITH (NOLOCK) "
		cQuery5 += " ON F2_CLIENTE =A1_COD "
		cQuery5 += " AND F2.F2_LOJA = A1.A1_LOJA    "
		cQuery5 += " AND F2.F2_SERIE   = '0'   "
		cQuery5 += " AND F2.R_E_C_D_E_L_=0 "

		cQuery5 += " INNER JOIN "+RetSqlName("SD2")+" AS D2 WITH (NOLOCK)"
		cQuery5 += " ON D2_FILIAL =F2_FILIAL "
		cQuery5 += " AND D2_DOC =F2_DOC "
		cQuery5 += " AND D2_SERIE =F2_SERIE    "
		cQuery5 += " AND	D2_CLIENTE =F2_CLIENTE  "
		cQuery5 += " AND	D2_LOJA = F2_LOJA  "
		cQuery5 += " AND	D2.R_E_C_D_E_L_=0 "

		cQuery5 += " WHERE  A1_FILIAL = '  ' "
		cQuery5 += " AND A1.R_E_C_D_E_L_=0 "
		cQuery5 += " AND F2_FILIAL = '"+xFilial('SF2')+"'"
		cQuery5 += " AND A1_MUN = '" + PEDIDOS[i,1] + "' "
		cQuery5 += " AND D2_GRUPO = '0002' "

		//cQuery5 += " AND ((D2_DOC BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "')OR (D2_DOC BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04+"')) "


		cQuery5 += "   AND ( "

		if !Empty(mv_par02) .and. !Empty(mv_par04) // dois intervalos
			cQuery5 += "      F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
			cQuery5 += "       OR F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
		elseif !Empty(mv_par02) // informou 1 intervalo
			cQuery5 += "   F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
		Elseif !Empty(mv_par04) // apenas o segundo
			cQuery5 += "    F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"

		Endif

		If !Empty(_sIN) .and. (!Empty(mv_par02) .or. !Empty(mv_par04))
			cQuery5 += "   OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		ElseIf !Empty(_sIN)
			cQuery5 += "    OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		ElseIf !Empty(_sIN) .and. (Empty(mv_par02) .and. Empty(mv_par04)) //só foi informado intervalo
			cQuery5 += "    F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		Endif

		cQuery5 += "   ) "



		cQuery5 += "   AND ( "
		If !Empty(mv_par14) .and. Empty(mv_par15)
			cQuery5 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
		ElseIf !Empty(mv_par14) .and. !Empty(mv_par15)
			cQuery5 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
			cQuery5 += "    OR F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
		Else
			cQuery5 += "    F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
		Endif
		cQuery5 += "   ) "

		cQuery5 += " GROUP BY A1.A1_MUN, A1_EST "

		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery5),"TMP6",.f.,.f.)

		IF TMP6->D2_QUANT > 0
			@ li,60 pSay TMP6->D2_QUANT
		ELSE
			@ li,60 pSay 0
		endif

		n_Take:= n_Take+TMP6->D2_QUANT

		_nTotal += TMP6->D2_QUANT

		//TMP6 - Scooping
		cQuery6 := " SELECT SUM(D2_QUANT) AS D2_QUANT "
		cQuery6 += " FROM "+RetSqlName("SA1")+" AS A1 WITH (NOLOCK) "

		cQuery6 += " INNER JOIN " +RetSqlName("SF2")+ " AS F2 WITH (NOLOCK)"
		cQuery6 += "  ON F2_CLIENTE =A1_COD
		cQuery6 += " AND F2.F2_LOJA = A1.A1_LOJA
		cQuery6 += " AND F2.F2_SERIE   = '0'
		cQuery6 += " AND F2.R_E_C_D_E_L_=0

		cQuery6 += " INNER JOIN "+RetSqlName("SD2")+ " AS D2 WITH (NOLOCK)"
		cQuery6 += " ON D2_FILIAL =F2_FILIAL"
		cQuery6 += " AND D2_DOC =F2_DOC"
		cQuery6 += " AND D2_SERIE =F2_SERIE   "
		cQuery6 += " AND	D2_CLIENTE =F2_CLIENTE "
		cQuery6 += " AND	D2_LOJA = F2_LOJA "
		cQuery6 += " AND	D2.R_E_C_D_E_L_=0"
		
		cQuery6 += " WHERE A1_FILIAL = '  '  "
		cQuery6 += " AND A1.R_E_C_D_E_L_=0 "
		cQuery6 += " AND F2_FILIAL = '"+xFilial('SF2')+"'"
		cQuery6 += " AND A1_MUN = '" + PEDIDOS[i,1] + "' "
		cQuery6 += " AND D2_GRUPO = '0003' "

		cQuery6 += "   AND ( "
		if !Empty(mv_par02) .and. !Empty(mv_par04) // dois intervalos
			cQuery6 += "      F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' "
			cQuery6 += "       OR F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'  "
		ElseIf !Empty(mv_par02) // informou 1 intervalo
			cQuery6 += "   F2.F2_DOC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
		Elseif !Empty(mv_par04) // apenas o segundo
			cQuery6 += "    F2.F2_DOC BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"

		Endif

		If !Empty(_sIN) .and. (!Empty(mv_par02) .or. !Empty(mv_par04))
			cQuery6 += "   OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		ElseIf !Empty(_sIN)
			cQuery6 += "    OR F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		ElseIf !Empty(_sIN) .and. (Empty(mv_par02) .and. Empty(mv_par04)) //só foi informado intervalo
			cQuery6 += "    F2.F2_DOC IN "+FORMATIN(ALLTRIM(_sIn),";")
		Endif

		cQuery6 += "   ) "

		cQuery6 += "   AND ( "
		If !Empty(mv_par14) .and. Empty(mv_par15)
			cQuery6 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
		ElseIf !Empty(mv_par14) .and. !Empty(mv_par15)
			cQuery6 += "    F2.F2_CARGA BETWEEN '"+mv_par13+"' AND '"+mv_par14+"' "
			cQuery6 += "    OR F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
		Else
			cQuery6 += "    F2.F2_CARGA IN "+FORMATIN(ALLTRIM(mv_par15),";")
		Endif
		cQuery6 += "   ) "

		cQuery6 += " GROUP BY A1.A1_MUN, A1_EST "

		DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery6),"TMP7",.f.,.f.)

		IF TMP7->D2_QUANT > 0
			@ li,70 pSay TMP7->D2_QUANT
		ELSE
			@ li,70 pSay 0
		endif

		nScooping := nScooping+TMP7->D2_QUANT
		_nTotal += TMP7->D2_QUANT

		if _nTotal <= 0
			_nTotal := 1
		endif

		@ li,42 pSay _nTotal

		nTotGer := nTotGer+_nTotal

		dbselectarea("TMP5")
		dbclosearea()
		dbselectarea("TMP6")
		dbclosearea()
		dbselectarea("TMP7")
		dbclosearea()

		li++
	Next
	@ li, 00 pSay '__________________________________________________________________________'
	li++

	// TOTAIS GERAIS
	@ li, 00 pSay 'TOTAIS:'
	@ li, 30 psay nPed
	@ li, 41 pSay nTotGer
	@ li, 50 pSay nImpulseTot
	@ li, 60 pSay n_Take
	@ li, 70 pSay nScooping

	li++
	@ li, 00 pSay '__________________________________________________________________________'
	li++
Return

//Cria Perguntas no SX1
Static Function _ValidPerg()

	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0

	_aRegs = {}

	//         GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID VAR01       DEF01     DEFSPA1       DEFENG1         CNT01 VAR02 DEF02       DEFSPA2       DEFENG2         CNT02 VAR03 DEF03          DEFSPA3           DEFENG3           CNT03 VAR04 DEF04          DEFSPA4          DEFENG4            CNT04 VAR05 DEF05    DEFSPA5   DEFENG5  CNT05  F3 GRPSXG
	AADD(_aRegs,{cPerg, "01","Intervalo Nota De             ?", "",    "",    "mv_ch1", "C", 09, 0,  0,     "G", "",   "mv_par01", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF2", ""})
	AADD(_aRegs,{cPerg, "02","Intervalo Nota Ate            ?", "",    "",    "mv_ch2", "C", 09, 0,  0,     "G", "",   "mv_par02", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF2", ""})
	AADD(_aRegs,{cPerg, "03","Intervalo Nota De             ?", "",    "",    "mv_ch3", "C", 09, 0,  0,     "G", "",   "mv_par03", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF2", ""})
	AADD(_aRegs,{cPerg, "04","Intervalo Nota Ate            ?", "",    "",    "mv_ch4", "C", 09, 0,  0,     "G", "",   "mv_par04", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "SF2", ""})
	AADD(_aRegs,{cPerg, "05","Serie                         ?", "",    "",    "mv_ch5", "C", 03, 0,  0,     "G", "",   "mv_par05", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "06","Numero de Vias                ?", "",    "",    "mv_ch6", "N", 02, 0,  0,     "G", "",   "mv_par06", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "07","Notas Especificas             ?", "",    "",    "mv_ch7", "C", 60, 0,  0,     "G", "",   "mv_par07", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "08","Notas Especificas             ?", "",    "",    "mv_ch8", "C", 60, 0,  0,     "G", "",   "mv_par08", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "09","Notas Especificas             ?", "",    "",    "mv_ch9", "C", 60, 0,  0,     "G", "",   "mv_par09", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "10","Notas Especificas             ?", "",    "",    "mv_cha", "C", 60, 0,  0,     "G", "",   "mv_par10", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "11","Notas Especificas             ?", "",    "",    "mv_chb", "C", 60, 0,  0,     "G", "",   "mv_par11", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "12","Notas Especificas             ?", "",    "",    "mv_chc", "C", 60, 0,  0,     "G", "",   "mv_par12", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "", ""})
	AADD(_aRegs,{cPerg, "13","Carga De                      ?", "",    "",    "mv_chd", "C", 06, 0,  0,     "G", "",   "mv_par13", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "DAK", ""})
	AADD(_aRegs,{cPerg, "14","Carga Ate                     ?", "",    "",    "mv_che", "C", 06, 0,  0,     "G", "",   "mv_par14", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "DAK", ""})
	AADD(_aRegs,{cPerg, "15","Carga Especifica              ?", "",    "",    "mv_chf", "C", 40, 0,  0,     "G", "",   "mv_par15", "",           "",           "",           "",   "",   "",           "",           "",           "",   "",   "",              "",              "",              "",   "",   "",              "",              "",              "",   "",   "",      "",      "",      "",   "DAK", ""})

	//            Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	//AADD(_aHelps, {"02", {"Informe o texto do help aqui (linha 1)  ", "Informe o texto do help aqui (linha 2) ", ""Informe o texto do help aqui (linha 3) "}})  // ... pode-se criar mais linhas, se necessario.
	AADD(_aHelps, {"01", {"Informe aqui o inicio do primeiro in-   ", "tervalo de notas fiscais para o calcu- ", "lo do guia de cargas das notas fiscais."}})
	AADD(_aHelps, {"02", {"Informe aqui o final do primeiro inter- ", "valo de notas fiscais para o calculo   ", "do guia de cargas das notas fiscais.   "}})
	AADD(_aHelps, {"03", {"Informe aqui o inicio do segundo inter- ", "valo de notas fiscais para o calculo   ", "do guia de cargas das notas fiscais.   ", "Caso nao haja dois intervalos favor ", "deixar este campo vazio. "}})
	AADD(_aHelps, {"04", {"Informe aqui o final do segundo inter-  ", "valo de notas fiscais para o calculo   ", "do guia de cargas das notas fiscais.   ", "Caso nao haja dois intervalos favor ", "deixar este campo vazio. "}})
	AADD(_aHelps, {"05", {"Informe aqui a serie das notas fiscais  ", "a serem consideradas para a montagem do", "guia de carga das notas fiscais.       "}})
	AADD(_aHelps, {"06", {"Informe aqui o numero que indica a quan-", "tidade de vias a serem impressas.      ", "                                       "}})
	AADD(_aHelps, {"07", {"Informe aqui o somente o intervalo as   ", "notas fiscais que devem ser impressas. ", "Ex: 001;0003;009                       "}})
	AADD(_aHelps, {"08", {"Informe aqui a continuacao do intervalo ", " das notas fiscais a serem  impressas. ", "Ex: 001;0003;009                       "}})
	AADD(_aHelps, {"09", {"Informe aqui a continuacao do intervalo ", " das notas fiscais a serem  impressas. ", "Ex: 001;0003;009                       "}})
	AADD(_aHelps, {"10", {"Informe aqui a continuacao do intervalo ", " das notas fiscais a serem  impressas. ", "Ex: 001;0003;009                       "}})
	AADD(_aHelps, {"11", {"Informe aqui a continuacao do intervalo ", " das notas fiscais a serem  impressas. ", "Ex: 001;0003;009                       "}})
	AADD(_aHelps, {"12", {"Informe aqui a continuacao do intervalo ", " das notas fiscais a serem  impressas. ", "Ex: 001;0003;009                       "}})
	AADD(_aHelps, {"13", {"Informe aqui a carga inicial            ", "                                       ", "                                       "}})
	AADD(_aHelps, {"14", {"Informe aqui a carga final              ", "                                       ", "                                       "}})
	AADD(_aHelps, {"15", {"Informe as cargas especificas a serem   ", " impressas. Ex: 000567;000590          ", "                                       "}})

	DbSelectArea ("SX1")
	DbSetOrder (1)
	For _i := 1 to Len (_aRegs)
		If ! DbSeek (cPerg + _aRegs [_i, 2])
			RecLock ("SX1", .T.)
		else
			RecLock ("SX1", .F.)
		endif
		For _j := 1 to FCount ()

			// Campos CNT nao sao gravados para preservar conteudo anterior.
			If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
				FieldPut (_j, _aRegs [_i, _j])
			Endif
		Next
		MsUnlock ()

	Next

	// Deleta do SX1 as perguntas que nao constam em _aRegs
	DbSeek (cPerg, .T.)
	do while ! eof () .and. x1_grupo == cPerg
		if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
			reclock ("SX1", .F.)
			dbdelete ()
			msunlock ()
		endif
		dbskip ()
	enddo

	// Gera helps das perguntas
	For _i := 1 to Len (_aHelps)
		PutSX1Help ("P." + cPerg + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
	Next

	restarea(_aArea)

Return
