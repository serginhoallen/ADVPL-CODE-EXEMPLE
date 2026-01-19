#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE 'TOPCONN.CH'

User Function EXEC811(aParam)

	Local aDefin
	Local cFiltro
	Local nBusca
	Local cLayout
	Local dDtaLimit := date() +7
	Local cQuery  := ""
	Local cAliasnew := GetNextAlias()
	local cF811Emp 	:=aParam[1]
	local cF811Fil  :=aParam[2]
	Private lMsErroAuto := .F.
	Private lAutoErrNoFile := .F.
/*

tem que preparar o ambiente

*/


	cQuery := "SELECT E1_FILIAL , E1_NUM, E1_VENCREA , E1_EMISSAO, E1_LOJA, E1_VALOR, E1_TIPO, E1_SERIE, E1_SALDO, E1_BAIXA, R_E_C_N_O_ AS RECNOE1 "
	cQuery += " FROM "+retsqlname("SE1")
	cQuery += " WHERE E1_VENCREA = '"+DTOS(dDtaLimit)+"'"
	cQuery += " AND E1_SALDO > 0"
	cQuery += " AND D_E_L_E_T_<>'*'"
	cQuery += " ORDER BY E1_FILIAL"
	MEMOWRIT( "C:\TEMP\querysergio.sql", cQuery )
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)
	//
	DBSELECTAREA(cAliasnew)
	(cAliasnew)->(DBGOTOP())

	Do while !((cAliasnew)->(eof()))
		aDefin:=array(17)
		cLayout := aDefin

		aDefin[01] := xse1->e1_cliente  //Código do cliente De (tipo caracter)
		aDefin[02] := xse1->e1_loja     //Loja do cliente De (tipo caracter)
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
		SE1->(DBGOTO( (cAliasnew)->RecnoSe1) )
		lTemTit:=.F.
		if cF811Emp == '01'
			if cF811Fil = "0104"
				aDefin[16] := "010"
				lTemTit:=.T.
			if cF811Fil = "0101"
			endIf
		elseif cF811Emp == '02'
			if cF811Fil = "0101"
				aDefin[16] := ""
			endIf
		elseif cF811Emp == '05'
		endif
		if lTemTit
			MSExecAuto({|a,b,c,d| FINA811(a,b,c,d)}, 0, aDefin, NIL, cFiltro)
			
		endif
		DBSELECTAREA(cAliasnew)
		(cAliasnew)->(dbskip())
	ENDdo

	dbclosearea("XSE1")

	If (lMsErroAuto)
		MostraErro()

		ConOut(Repl("-", 80))
		ConOut(PadC("FINA460 automatic routine ended with error", 80))
		ConOut(PadC("Ends at: " + Time(), 80))
		ConOut(Repl("-", 80))
	Else
		ConOut(Repl("-", 80))
		ConOut(PadC("FINA460 automatic routine successfully ended", 80))
		ConOut(PadC("Ends at: " + Time(), 80))
		ConOut(Repl("-", 80))
	EndIf

	RESET ENVIRONMENT

Return
