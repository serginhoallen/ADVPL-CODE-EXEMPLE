#Include 'Totvs.ch'

// User Function GCTPEDCPO()
// aRet:={{"C5_NATUREZ","C5_DESC1"},{"C6_DESCRI","C6_TPWORK","C6_TES","C6_VALDESC","C6_DESCON","C6_QTDVEN","C6_PRCVEN","C6_VALOR","C6_QTDLIB","C6_DTAINI","C6_DTAFIM"}}
// Return aRet

/*{Protheus.doc} GCTPEDCPO()
    Possibilita ao desenvolvedor determinar quais campos podem ser modificados pelo usuário quando um pedido de venda é oriundo do SIGAGCT.
*/
User Function GCTPEDCPO()
	Local aResult   := Array(2)
	Local aEcCmpC5  := {"C5_NATUREZ","C5_DESC1"}
	Local aEcCmpC6  := {"C6_DESCRI","C6_TPWORK","C6_TES","C6_VALDESC","C6_DESCON","C6_QTDVEN","C6_PRCVEN","C6_VALOR","C6_QTDLIB","C6_DTAINI","C6_DTAFIM"}
	Local nKK       := 1
	If (FindFunction('GCTPVCpos'))
		aResult := GCTPVCpos() //Função retorna os campos liberados pelo padrão(incluindo os campos de usuário)
		for nKK:=1 to len(aEcCmpC5)
			cCmpC5:=aEcCmpC5[nKK]
			If ( nScan := AsCan( aResult[1], { |X| X == cCmpC5 } ) ) ==  0
				AADD(aResult[1],cCmpC5)
			endif
		Next
		for nKK:=1 to len(aEcCmpC6)
			cCmpC6:=aEcCmpC6[nKK]
			If ( nScan := AsCan( aResult[2], { |X| X == cCmpC6 } ) ) ==  0
				AADD(aResult[2],cCmpC6)
			endif
		NExt
	Else
        /*Também é possível inicializar o vetor inteiramente:*/
		aResult[1] := aEcCmpC5
		aResult[2] := aEcCmpC6
	EndIf
	// Exemplo
	//  aAdd(aResult[1], "C5_TRANSP")//Adiciona campo a ser liberado no cabeçalho(SC5)
	//  aAdd(aResult[2], "C6_TES")//Adiciona campo a ser liberado nos detalhes(SC6)
Return aResult
