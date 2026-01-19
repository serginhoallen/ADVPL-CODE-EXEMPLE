#INCLUDE "TOTVS.CH"

User Function SVArray( uArray )

	Local cValTypeuArray := ValType( uArray )
	Local aArray
	Private cTmsg:=''
	Private cNSPA:=''

	Begin Sequence

		IF !( cValTypeuArray $ "A/O" )
			Break
		EndIF

		IF ( cValTypeuArray == "O" )
			aArray := ClassDataArr( uArray )
		Else
			aArray := uArray
		EndIF
		SaveArr( @cTmsg , aArray ) //Aqui chamamos a função para salvar o Array

	End Sequence

Return( cTmsg )


Static Function SaveArr( cTmsg , aArray )

	Local cElemType

	Local uCntSave

	Local nLoop
	Local nLoops
	nLoops := Len( aArray )
	uCntSave :=    cNSPA + ( "A" + StrZero( nLoops , 10 ) ) + cNSPA
	cTmsg += uCntSave + CRLF
    cNSPA := cNSPA + ' '
	For nLoop := 1 To nLoops
		cElemType := ValType( aArray[ nLoop ] )
        cTmsg += cElemType+">  " 
		IF ( cElemType $ "A/O" ) //Aqui efetuamos a chamada recursiva
		    cNSPA := cNSPA + ' '
			IF ( cElemType == "A" )
				SaveArr( @cTmsg , aArray[ nLoop ] )
			Else
				SaveArr( @cTmsg , ClassDataArr( aArray[ nLoop ] ) )
			EndIF
		    cNSPA := left(cNSPA , len(cNSPA)-1)
		Else
			IF ( cElemType == "B" )
				uCntSave := GetCBSource( aArray[ nLoop ] )
			ElseIF ( cElemType == "C" )
				uCntSave := aArray[ nLoop ]
			ElseIF ( cElemType == "D" )
				uCntSave := Dtos( aArray[ nLoop ] )
			ElseIF ( cElemType == "L" )
				uCntSave := IF( aArray[ nLoop ] , ".T." , ".F." )
			ElseIF ( cElemType == "N" )
				uCntSave := Transform( aArray[ nLoop ] , RetPictVal( aArray[ nLoop ] ) )
			EndIF
			uCntSave := cNSPA + ( cElemType + StrZero( Len( uCntSave ) , 5 ) + uCntSave )
			cTmsg+= uCntSave + CRLF
		EndIF
	Next nLoop

Return( NIL )
