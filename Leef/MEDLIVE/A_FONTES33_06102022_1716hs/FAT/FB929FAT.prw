#Include 'Protheus.ch'

/*/{Protheus.doc} FB929FAT
Função chamada por gatilho para preencher campo de imposto ICMS-ST
@author Maurício Cemin Dani
@since 22/03/2018
@version 1.0
@param _cCliente,_cLoja,_cProduto,_cTes,_nQuant,_nPreco
@return _nRet
/*/

User Function FB929FAT(_cCliente,_cLoja,_cProduto,_cTes,_nQuant,_nPreco)
	
	Local _cCliente := _cCliente
	Local _cLoja    := _cLoja
	Local _cProduto := _cProduto
	Local _cTes	    := _cTes
	Local _cEst	    := ""
	Local _cTpCli   := ""
	Local _nQuant   := _nQuant
	Local _nPreco   := _nPreco
	Local _cRotina  := ""
	
	Local _aArea   := GetArea()
	
	Local _nRet     := 0
	//Alert('teste')
	If IsInCallStack("MATA410") //Pedido de Venda
		If !Empty(M->C5_CLIENTE) .AND. !Empty(M->C5_LOJACLI)
			If !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_TIPO)

				If !Empty(GDFieldGet("C6_PRODUTO")) .AND. !Empty(GDFieldGet("C6_TES")) .AND. !Empty(GDFieldGet("C6_QTDVEN")) .AND.	!Empty(GDFieldGet("C6_PRCVEN"))
					_cCliente := M->C5_CLIENTE
					_cLoja	 := M->C5_LOJACLI
					_cProduto := GDFieldGet("C6_PRODUTO")
					_cTes	 := GDFieldGet("C6_TES")
					_nQuant   := GDFieldGet("C6_QTDVEN")
					_nPreco   := GDFieldGet("C6_PRCVEN")
					_cEst	 := SA1->A1_EST
					_cTpCli   := SA1->A1_TIPO
					_cRotina	 := "MATA410"
					
				Else
					Return _nRet
				EndIf
			Else
				Return _nRet
			EndIf
		Else
			Return _nRet
		EndIf		
	ElseIf IsInCallStack("TMKA271") //callcenter
		If !Empty(M->UA_CLIENTE) .AND. !Empty(M->UA_LOJA)
			If !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_TIPO)

				If !Empty(GDFieldGet("UB_PRODUTO")) .AND. !Empty(GDFieldGet("UB_TES")) .AND. !Empty(GDFieldGet("UB_QUANT")) .AND.	!Empty(GDFieldGet("UB_VRUNIT"))
					_cCliente := M->UA_CLIENTE
					_cLoja	  := M->UA_LOJA
					_cProduto := GDFieldGet("UB_PRODUTO")
					_cTes	  := GDFieldGet("UB_TES")
					_nQuant   := GDFieldGet("UB_QUANT")
					_nPreco   := GDFieldGet("UB_VRUNIT")
					_cEst	  := SA1->A1_EST
					_cTpCli   := SA1->A1_TIPO
					_cRotina  := "TMKA271"
				Else
					Return _nRet
				EndIf
			Else
				Return _nRet
			EndIf
		Else
			Return _nRet
		EndIf		
	ElseIf "FB501TMK" == AllTrim(FUNNAME())
		If !Empty(_cCliente) .AND. !Empty(_cLoja)
			SA1->(dbSetOrder(1))
			SA1->(MsSeek(xFilial("SA1")+_cCliente+_cLoja))
			If !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_TIPO)

				If !Empty(_cProduto) .AND. !Empty(_cTes) .AND. !Empty(_nQuant) .AND.	!Empty(_nPreco)
					_cCliente := _cCliente
					_cLoja	 := _cLoja
					_cProduto := _cProduto
					_cTes	 := _cTes
					_nQuant   := _nQuant
					_nPreco   := _nPreco
					_cEst	 := SA1->A1_EST
					_cTpCli   := SA1->A1_TIPO
					_cRotina	 := "TMKA271"
				Else
					Return _nRet
				EndIf
			Else
				Return _nRet
			EndIf
		Else
			Return _nRet
		EndIf				
	EndIf
	
	If MaFisFound()
		
		MaFisSave()
		
		MaFisEnd()
		
	Endif
	
	MaFisIni(;
	_cCliente,;		// 1-Codigo Cliente/Fornecedor
	_cLoja,;			// 2-Loja do Cliente/Fornecedor
	"C",;			// 3-C:Cliente , F:Fornecedor
	"N",;			// 4-Tipo da NF
	_cTpCli,;	    // 5-Tipo do Cliente/Fornecedor
	Nil,;			// 6-Relacao de Impostos que suportados no arquivo
	Nil,;			// 7-Tipo de complemento
	Nil,;			// 8-Permite Incluir Impostos no Rodape .T./.F.
	Nil,;			// 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
	_cRotina,;		// 10-Nome da rotina que esta utilizando a funcao
	Nil,;			// 11-Tipo de documento
	Nil,;			// 12-Especie do documento
	"";				// 13- Codigo e Loja do Prospect
	)
	
	MaFisAdd(;
	_cProduto,;     		// 1-Codigo do Produto ( Obrigatorio )
	_cTes,;  			// 2-Codigo do TES ( Opcional )
	_nQuant,;   			// 3-Quantidade ( Obrigatorio )
	_nPreco,;    		// 4-Preco Unitario ( Obrigatorio )
	0,; 				// 5-Valor do Desconto ( Opcional )
	"",;    			// 6-Numero da NF Original ( Devolucao/Benef )
	"",;				// 7-Serie da NF Original ( Devolucao/Benef )
	0,;   				// 8-RecNo da NF Original no arq SD1/SD2
	0,;    				// 9-Valor do Frete do admin	Item ( Opcional )
	0,;     			// 10-Valor da Despesa do item ( Opcional )
	0,;     			// 11-Valor do Seguro do item ( Opcional )
	0,;     			// 12-Valor do Frete Autonomo ( Opcional )
	Round( _nQuant * _nPreco, 2 ),;	// 13-Valor da Mercadoria ( Obrigatorio )
	0;
	)
	
	_nRet := MaFisRet(1 ,"IT_VALSOL" ) 

	RestArea(_aArea)

Return _nRet

