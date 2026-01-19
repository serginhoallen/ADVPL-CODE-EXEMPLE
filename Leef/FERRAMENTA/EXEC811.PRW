#INCLUDE 'PROTHEUS.CH'

User Function EXEC811(aParam)

	Local aDefin
	Local cFiltro
	Local nBusca
	Local cLayout
	Local dDtaLimit := date() +7
    Local aArea := GetArea()

	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .F.

	cQuery += "SELECT E1_FILIAL , E1_NUM, E1_VENCREA , E1_EMISSAO, E1_LOJA, E1_VALOR, E1_TIPO, E1_SERIE"
	cQuery += " FROM SE1010"
	cQuery += " WHERE E1_EMISSAO = 020230101"
	cQuery += " AND D_E_L_E_T_<>'*'"
	MEMOWRIT( "C:\TEMP\querysergio.sql", cQuery )
	TCQUERY cQuery NEW ALIAS "SE1"
	DBSELECTAREA( SE1 )
	DBSEEK(SE1->E1_VENCREA)
	If SE1->(E1_VENCREA == dDtaLimit)
		Return nBusca
		SE1->(DBCloseArea(aArea))

	EndIf

	aDefin := {}
	aSize(aDefin, 17)
	For nBusca:= 16 to Len(aDefin)
		cLayout := aDefin

		aDefin[01] := "      " //Código do cliente De (tipo caracter)
		aDefin[02] := "  " //Loja do cliente De (tipo caracter)
		aDefin[03] := "ZZ" //Código do cliente Até (tipo caracter)
		aDefin[04] := "ZZZZZZ" //Loja do cliente Até (tipo caracter)
		aDefin[05] := cToD("01/01/2023") //Data de emissão De (tipo data)
		aDefin[06] := cToD("01/01/2033") //Data de emissão Até (tipo data)
		aDefin[07] := cToD("01/01/2023") //Data de referência (tipo data)
		aDefin[08] := 0 //Valor de (tipo numérico)
		aDefin[09] := 9999999 //Valor Até (tipo numérico)
		aDefin[10] := "1" //(tipo caracter) - IMPORTANTE:  SEMPRE 2 PARA NÃO APRESENTAR TELA DE SELEÇÃO DE FILIAIS
		aDefin[11] := "1" //Títulos a vencer (tipo caracter  sendo "1" = Sim ou "2" = Não)
		aDefin[12] := "1" //Considera valor (tipo caracter sendo "1" = Total ou  "2" = Saldo)
		aDefin[13] := "2" //(tipo caracter) - IMPORTANTE: SEMPRE 2 PARA NÃO APRESENTAR TELA DE SELEÇÃO DE SITUAÇÃO DE COBRANÇA
		aDefin[14] := {} //(tipo array) - IMPORTANTE: ENVIAR ARRAY VAZIO
		aDefin[15] := "" //(tipo caracter) - IMPORTANTE: SEMPRE VAZIO
		aDefin[16] := "" //Código do layout da carta a ser utilizado (tipo caracter)
		aDefin[17] := "1" //Considera clientes bloqueados (A1_MSBLQL) no filtro. Espera-se conteúdo "1" para considerar clientes bloqueados ou "2" para considerar apenas clientes ativos

		DBSELECTAREA("SE1")
		SE1->(DBSetorder(1))
		DBSEEK(SE1->E1_FILIAL)
		if SE1->(E1_FILIAL = "0104")
			aDefin[16] := "010"
			SE1->(DBCloseArea(aArea))
		endIf
		DBSELECTAREA("SE1020")
		SE1->(DBSetorder(1))
		if (aDefin <> cLayout)
			aDefin[16] := "002"
			SE1->(DBCloseArea(aArea))
		endIf
		DBSELECTAREA("SE1050")
		SE1->(DBSetorder(1))
		if (aDefin <> cLayout)
			aDefin[16] := "001"
			SE1->(DBCloseArea(aArea))
		endIf
