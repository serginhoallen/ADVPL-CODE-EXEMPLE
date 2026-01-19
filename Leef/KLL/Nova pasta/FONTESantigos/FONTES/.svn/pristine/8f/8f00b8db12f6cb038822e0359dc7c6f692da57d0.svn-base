//-------------------------------------------------------------------------
/*/{Protheus.doc} PNEU002
Ponto de Entrada no final da função A103NFORI() chamada pelo F7 do MATA103

@author  Jean Rehermann - Solutio IT
@since   2019-07-10
@version P12

@return Nil
/*/
//-------------------------------------------------------------------------
User Function PNEU002()

	Local nPosLocal := aScan( aHeader,{|x| AllTrim( x[2] ) == 'D1_LOCAL' } )
	Local nPosNfOri := aScan( aHeader,{|x| AllTrim( x[2] ) == 'D1_NFORI' } )
	Local nPosCf    := aScan( aHeader,{|x| AllTrim( x[2] ) == 'D1_CF' } )

	// Valida o tipo da nota, se TES tem poder de terceiros, se foi selecionada nota original e se a CFOP é de serviço ou retorno de beneficiamento
	If cTipo $ "N" .And. SF4->F4_PODER3 == "D" .And. !Empty( aCols[ n, nPosNfOri ] ) .And. SubStr( AllTrim( aCols[ n, nPosCf ] ), 2, 3 ) $ "902/124"
		aCols[ n, nPosLocal ] := "10"
	Endif

Return Nil