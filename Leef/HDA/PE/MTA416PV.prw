#Include 'Protheus.ch'

/*/{Protheus.doc} MTA416PV
Descrição retirada do TDN
	APOS GERACAO DO ACOLS NA BAIXA ORCAMENTO
	Executado apos o preenchimento do aCols(PV) na Baixa do Orcamento de Vendas.
	Usar as variaveis _aCols e _aHeader
@type function
@author Everson da Costa Almeida
@since 16/08/2016
@version 1.0
@return nil, nulo
@see http://tdn.totvs.com/pages/releaseview.action?pageId=6784395
/*/
User Function MTA416PV()
	Local nLinha := PARAMIXB
	Local nPosComis1 := 0
	Local nPosComis2 := 0
	Local nPosStatus := 0
	Local nPosDesc  := 0
	Local nPosVlDe  := 0
	Local nPosHDesc := 0
	Local nPosHVlDe := 0
	
	M->C5_XSTATU := SCJ->CJ_XSTATU
	M->C5_VEND1 := SCJ->CJ_XVEND1
	M->C5_VEND2 := SCJ->CJ_XVEND2
	M->C5_HOBSSER := SCJ->CJ_XOBSORC
	

	nPosComis1 := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_COMIS1" } )
	nPosComis2 := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_COMIS2" } )	
	nPosStatus := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_XSTATUS" } )
	
	nPosDesc  := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_DESCONT" } )
	nPosVlDe  := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_VALDESC" } )
	nPosHDesc := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_HDESCON" } )
	nPosHVlDe := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_HVALDES" } )	
	nPosPrUni := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_PRUNIT" } )
	nPosPrVen := aScan( _aHeader, { |x| AllTrim( x[2] ) == "C6_PRCVEN" } )	
	
	
	_aCols[nLinha][nPosComis1] := SCK->CK_XCOMIS1
	_aCols[nLinha][nPosComis2] := SCK->CK_XCOMIS2
	_aCols[nLinha][nPosStatus] := SCK->CK_XSTATUS
	
	// Adicionado valores de % desconto e valor de desconto nos campos de historico
	_aCols[nLinha][nPosHDesc] := _aCols[nLinha][nPosDesc]
	_aCols[nLinha][nPosHVlDe] := _aCols[nLinha][nPosVlDe]
	_aCols[nLinha][nPosPrUni] := _aCols[nLinha][nPosPrVen]
	_aCols[nLinha][nPosDesc]  := 0
	_aCols[nLinha][nPosVlDe]  := 0
Return
