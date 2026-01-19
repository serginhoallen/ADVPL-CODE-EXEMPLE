#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLSldSBF
Baseada na WMSSaldoSBF, porém pesquisa em qualquer endereço disponível.
WMSSaldoSBF é obrigatório informar um endereço

@type function
@author Rafael Scheibler
@since 27/09/19
@version P12.1.17

@param ExpC1 - Armazem
@param ExpC2 - Endereco
@param ExpC3 - Produto  
@param ExpC4 - Numero de serie
@param ExpC5 - Lote 
@param ExpC6 - Sub-Lote
@param ExpL1 = .T. = Considera os servicos em Cache (executados nesta mesma secao) (*) 
@param ExpL2 = .T. = Considera servicos ja executados aguardando convocacao (*)
@param ExpL3 = .T. = Soma saldo aguardando convocacao (*)
@param ExpL4 = .T. = Subtrai saldo aguardando convocacao (*)
@param ExpL5 = .T. = Considerar saldo do lote/sub-lote sem considerar o parametro MV_WMSTPEN. Passado pela funcao SldPorLote()
@param ExpL6 = .T. = Considerar saldo reservado pela radio frequencia

(*) Parametros utilizados pela funcao  ConSldRF    

@return nRet (numérico)
/*/

User Function KLLSldSBF(cArmazem,cEndereco,cProduto,cNumSerie,cLoteCtl,cNumLote,lCache,lAConvo,lEntra,lSaida,cAcao,lConSldRF,cNumSeq,cDocto,cSerie,cCliFor,cLoja)

Local aAreaAnt := GetArea()
Local aAreaSB8 := SB8->(GetArea())
Local cQuery   := ''
Local cAliasSBF:= ''
Local nRet     := 0
Local aTamSX3  := {}

Default cProduto  := Space(TamSX3("BF_PRODUTO")[1])
Default cLoteCtl  := Space(TamSX3("BF_LOTECTL")[1])
Default cNumLote  := Space(TamSX3("BF_NUMLOTE")[1])
Default cNumSerie := Space(TamSX3("BF_NUMSERI")[1])
Default lCache    := .T.
Default lAConvo   := .T.
Default lEntra    := .T.
Default lSaida    := .T.
Default cAcao     := '1'
Default lConSldRF := .T.
Default cNumSeq   := ''
Default cDocto    := ''
Default cSerie    := ''
Default cCliFor   := ''
Default cLoja     := ''

If cAcao == '1' .Or. cAcao == '2'

	cQuery := "SELECT BF_QUANT, BF_EMPENHO, BF_QEMPPRE, BF_QTSEGUM, BF_EMPEN2, BF_QEPRE2"
	cQuery +=  " FROM "+RetSqlName('SBF')+" SBF"
	cQuery += " WHERE BF_FILIAL  = '"+xFilial('SBF')+"'"
	cQuery +=   " AND BF_LOCAL   = '"+cArmazem+"'"
	//Pode considerar todos os endereços disponíveis
	if !Empty(cEndereco)
		cQuery +=   " AND BF_LOCALIZ = '"+cEndereco+"'"
	endif
	If !Empty(cProduto)
		cQuery += " AND BF_PRODUTO = '"+cProduto+"'"
	EndIf
	If !Empty(cLoteCtl)
		cQuery += " AND BF_LOTECTL = '"+cLoteCtl+"'"
	EndIf
	If !Empty(cNumLote)
		cQuery += " AND BF_NUMLOTE = '"+cNumLote+"'"
	EndIf
	If !Empty(cNumSerie)
		cQuery += " AND BF_NUMSERI = '"+cNumSerie+"'"
	EndIf
	cQuery += " AND D_E_L_E_T_ = ' ' AND BF_QUANT > 0 "
	//cQuery := ChangeQuery(cQuery)
	cAliasSBF := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSBF,.F.,.T.)
	//-- Ajustando o tamanho dos campos da query
	aTamSX3:=TamSx3('BF_QUANT');   TcSetField(cAliasSBF,'BF_QUANT',  'N',aTamSX3[1],aTamSX3[2])
	aTamSX3:=TamSx3('BF_EMPENHO'); TcSetField(cAliasSBF,'BF_EMPENHO','N',aTamSX3[1],aTamSX3[2])
	aTamSX3:=TamSx3('BF_QEMPPRE'); TcSetField(cAliasSBF,'BF_QEMPPRE','N',aTamSX3[1],aTamSX3[2])
	aTamSX3:=TamSx3('BF_QTSEGUM'); TcSetField(cAliasSBF,'BF_QTSEGUM','N',aTamSX3[1],aTamSX3[2])
	aTamSX3:=TamSx3('BF_EMPEN2');  TcSetField(cAliasSBF,'BF_EMPEN2', 'N',aTamSX3[1],aTamSX3[2])
	aTamSX3:=TamSx3('BF_QEPRE2');  TcSetField(cAliasSBF,'BF_QEPRE2', 'N',aTamSX3[1],aTamSX3[2])
	//-- Consulta todos os registros
	While (cAliasSBF)->(!Eof())
		nRet += SBFSaldo(.F.,cAliasSBF)
		(cAliasSBF)->(DbSkip())
	EndDo
	(cAliasSBF)->(DbCloseArea())
	RestArea(aAreaAnt)
	If lConSldRF
		ConSldRF(cArmazem,cEndereco,cProduto,cLoteCtl,cNumLote, @nRet, Nil, Nil,lCache,lAConvo,lEntra,lSaida)
	EndIf
ElseIf cAcao == '3'

	ConSldRF(cArmazem,cEndereco,cProduto,cLoteCtl,cNumLote,@nRet,Nil,Nil,lCache,lAConvo,lEntra,lSaida,cNumSeq,cDocto,cSerie,cCliFor,cLoja)

EndIf

RestArea(aAreaSB8)
RestArea(aAreaAnt)

Return(nRet)
