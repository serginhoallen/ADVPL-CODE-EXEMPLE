//-------------------------------------------------------------------------
/*/{Protheus.doc} MTA103OK
Ponto de Entrada no final da função A103NFORI() chamada pelo F7 do MATA103

@author  Jean Rehermann - Solutio IT
@since   2019-07-10
@version P12

@return _lOk = .T. : Permite sair da linha | .F. : Não permite sair da linha
/*/
//-------------------------------------------------------------------------
User Function MTA103OK()

	Local _lOk		:= .T.
	Local nPosOp	:= aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_OP" } )
	Local nPosCf	:= aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_CF" } )
	Local nPosTe	:= aScan( aHeader,{|x| AllTrim( x[2] ) == "D1_TES"} )

	Local _cMsg		:= ""

	If !aCols[ n, Len( aHeader ) + 1 ] .And. Empty( aCols[ n, nPosOp ] ) .And.;
	SubStr( AllTrim( aCols[ n, nPosCf ] ), 2, 3 ) $ "902/124" .And.;
	Posicione("SF4",1, xFilial("SF4")+aCols[ n, nPosTe ],"SF4->F4_ESTOQUE")=="S" .And. !IsInCallStack("A103DEVOL")

		MsgAlert("Informar a ordem de produção!", "Atenção")
		_lOk := .F.

	EndIf

	/* 
	#32379 Validação para não permitir produtoS de determinados tipo, com tes que movimenta estoque.
	Mauro - Solutio. 13/05/2022
	*/
	If SB1->B1_TIPO $ "AI,MO,OI,SV" .And. SF4->F4_ESTOQUE == 'S'
		
		_lOk	:= .F.
		_cMsg	:= "O produto informado, é do tipo "+SB1->B1_TIPO
		_cMsg	+= " e o TES controla estoque." + CHR(13) + CHR(10)
		_cMsg	+= " Por favor, verifique!"
		
		MsgAlert(_cMsg,"Atenção!")

		Return(_lOk)
	EndIf

Return _lOk
