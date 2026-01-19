#Include 'Protheus.ch'

/*/{Protheus.doc} M410LIOK
Ponto de entrada para informar ao usuário/vendedor que está estrapolando as politicas de desconto.
@type function
@author Everson da Costa Almeida
@since 26/08/2016
@version 1.0
@return true, Retorno lógico para validar linha
/*/
User Function M410LIOK()
// GDFIELDGET
	If  GDFIELDGET( "C6_XSTATUS", N ) == "2" .and. ! aCols[N,Len(aHeader)+1]

		MsgInfo( "O percentual de desconto informado é superior ao permitido pelas políticas de desconto da HDA. Contate seu Gestor.", "Atenção!" )	

	Endif
	// U_fTotPed()	//20190426
	// u_CalcImps()
	If (Inclui .OR. Altera) 
	    nCont:=1
        l410PROCDV:=.F.
		While !Empty(ProcName(nCont))
             if ("A410PROCDV"$ProcName(nCont))
        		l410PROCDV:=.T.
			 endif
             nCont++
        EndDo
		if !(l410PROCDV)
		  // LICalcOK()
		endif
	EndIf	
Return .T.




Static Function LICalcOK()
	Local aRelImp   := MaFisRelImp("MATA410",{"SF2","SD2"})
	//Variaveis para obtencao das posicoes dos campos na GetDados
	Local _nO := 0
	Local _nM := 0
	Local nPosPrd    := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRODUTO"})
	Local nPosTes   := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_TES"})
	Local nPosQtVen := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_QTDVEN"})
	Local nPosPrUnt := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_PRUNIT"})
	Local nPosVDes  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALDESC"})
	Local nPosVlr   := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_VALOR"})
	Local nPosAlICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XALICMS"})
	Local nPosBsICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSICMS"})
	Local nPosVlICM := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLICM"})
	Local nPosAlIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XALIPI"})
	Local nPosBsIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSIPI"})
	Local nPosVlIPI := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLIPI"})
	Local nPosBsIss := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSISS"})
	Local nPosVlISS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLISS"})
	Local nPosBsST  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSICST"})
	Local nPosVlST  := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLICST"})
	Local nPosBsPIS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSPIS"})
	Local nPosVlPIS := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLPIS"})
	Local nPosBsCOF := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XBSCOF"})
	Local nPosVlCOF := aScan(aHeader,{|x| Alltrim(x[2]) == "C6_XVLCOF"})

	MaFisIni(M->C5_CLIENTE,;                   // 01 - Codigo Cliente/Fornecedor
	M->C5_LOJACLI,;                        // 02 - Loja do Cliente/Fornecedor
	Iif(M->C5_TIPO $ "D;B", "F", "C"),;    // 03 - C:Cliente , F:Fornecedor
	M->C5_TIPO,;                           // 04 - Tipo da NF
	M->C5_TIPOCLI,;                        // 05 - Tipo do Cliente/Fornecedor
	MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
	,;                                       // 07 - Tipo de complemento
	,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
	"SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
	FunName()/*"MATA461"*/)                               // 10 - Nome da rotina que esta utilizando a funcao

	//Enquanto houver itens


	For _nM:=1 to Len(aCols)
		If  !(aCols[_nM,Len(aHeader)+1]) //  !GDDeleted(_nM)
			//Adiciona o item nos tratamentos de impostos
			MaFisAdd(aCols[_nM][nPosPrd],;    // 01 - Codigo do Produto                    ( Obrigatorio )
			aCols[_nM][nPosTes],;             // 02 - Codigo do TES                        ( Opcional )
			aCols[_nM][nPosQtVen],;          // 03 - Quantidade                           ( Obrigatorio )
			aCols[_nM][nPosPrUnt],;          // 04 - Preco Unitario                       ( Obrigatorio )
			aCols[_nM][nPosVDes],;         // 05 - Desconto
			nil,;           // 06 - Numero da NF Original                ( Devolucao/Benef )
			nil,;         // 07 - Serie da NF Original                 ( Devolucao/Benef )
			0,;                       // 08 - RecNo da NF Original no arq SD1/SD2
			0,;                       // 09 - Valor do Frete do Item               ( Opcional )
			0,;                       // 10 - Valor da Despesa do item             ( Opcional )
			0,;                       // 11 - Valor do Seguro do item              ( Opcional )
			0,;                       // 12 - Valor do Frete Autonomo              ( Opcional )
			aCols[_nM][nPosVlr],;           // 13 - Valor da Mercadoria                  ( Obrigatorio )
			0,;                       // 14 - Valor da Embalagem                   ( Opcional )
			SB1->(RecNo()),;          // 15 - RecNo do SB1
			0)                        // 16 - RecNo do SF4
			MaFisLoad("IT_VALMERC", aCols[_nM][nPosVlr], _nM)                
			// MaFisAlt("IT_PESO", nQtdPeso, nx)
		EndIf  
	Next n

	//Altera dados do cabeçalho
	MaFisAlt("NF_FRETE", M->C5_FRETE)
	MaFisAlt("NF_SEGURO", M->C5_SEGURO)
	MaFisAlt("NF_DESPESA", M->C5_DESPESA) 
	MaFisAlt("NF_AUTONOMO", M->C5_FRETAUT)
	If M->C5_DESCONT > 0
		MaFisAlt("NF_DESCONTO", Min(MaFisRet(, "NF_VALMERC")-0.01, M->C5_DESCONT+MaFisRet(, "NF_DESCONTO")) )
	EndIf
	If M->C5_PDESCAB > 0
		MaFisAlt("NF_DESCONTO", A410Arred(MaFisRet(, "NF_VALMERC")*M->C5_PDESCAB/100, "C6_VALOR") + MaFisRet(, "NF_DESCONTO"))
	EndIf

	//Agora reposiciona nos itens para poder pegar os dados
	nTotalST := 0
	nTotIPI := 0
	nValorTot := 0
	For _nO:=1 to Len(aCols)            
		//Pega os valores
		If !(aCols[_nO,Len(aHeader)+1]) //!GDDeleted(_nO)
			nBasICM    := MaFisRet(_nO, "IT_BASEICM")
			nValICM    := MaFisRet(_nO, "IT_VALICM")
			nValIPI    := MaFisRet(_nO, "IT_VALIPI")
			nAlqICM    := MaFisRet(_nO, "IT_ALIQICM")
			nAlqIPI    := MaFisRet(_nO, "IT_ALIQIPI")
			nValSol    := (MaFisRet(_nO, "IT_VALSOL") /  aCols[_nO][nPosQtVen]) 
			nBasSol    := MaFisRet(_nO, "IT_BASESOL")
			nPrcUniSol := aCols[_nO][nPosPrUnt] + nValSol
			nTotSol    := nPrcUniSol * aCols[_nO][nPosQtVen]
			nTotalST   += MaFisRet(_nO, "IT_VALSOL")
			nTotIPI    += nValIPI
			nValorTot  += aCols[_nO][nPosVlr]
		EndIf
	Next _nO
	nTotFrete := MaFisRet(, "NF_FRETE")
	nTotVal := MaFisRet(, "NF_TOTAL")
	MaFisEnd()

Return
