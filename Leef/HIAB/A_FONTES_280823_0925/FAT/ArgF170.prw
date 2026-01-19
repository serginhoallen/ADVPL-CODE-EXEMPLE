#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: ArgF170      || Autor: Luciano Corrêa        || Data: 24/05/13  ||
||-------------------------------------------------------------------------||
|| Descrição: Função para sugerir data de vencimento no Pedido de Venda    ||
||-------------------------------------------------------------------------||
|| Uso: Gatilho C5_DIASn -> C5_DATAn = u_ArgF170()                         ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function ArgF170()

Local cVar	:= ReadVar()
Local cParc	:= SubStr( cVar, At( 'DIAS', cVar ) + 4 )
Local nDias	:= &( cVar )
Local dData	:= CtoD( '' )
Local nX
Local nPEntreg	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'C6_ENTREG' } )

// somente se foi informado o valor da parcela...
If !Empty( &( 'M->C5_PARC' + cParc ) )
	
	For nX := 1 to Len( aCols )
		
		If !aCols[ nX, Len( aHeader )+1 ]
			
			// dData	:= Max( aCols[ nX, nPEntreg ] + nDias, dData )
			dData	:= dDatabase + nDias
		EndIf
		
	Next nX
	
EndIf

Return( dData )

/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: ArgF171      || Autor: Luciano Corrêa        || Data: 25/06/13  ||
||-------------------------------------------------------------------------||
|| Descrição: Função para sugerir data de vencimento no Pedido de Venda    ||
||-------------------------------------------------------------------------||
|| Uso: Gatilho C5_DATAn -> C5_DIASn = u_ArgF171()                         ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function ArgF171()

Local cVar	:= ReadVar()
Local cParc	:= SubStr( cVar, At( 'DATA', cVar ) + 4 )
Local dData	:= &( cVar )
Local nDias	:= 0
Local nX
Local nPEntreg	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'C6_ENTREG' } )

// somente se foi informado o valor da parcela...
If !Empty( &( 'M->C5_PARC' + cParc ) )
	
	For nX := 1 to Len( aCols )
		
		If !aCols[ nX, Len( aHeader )+1 ]
			
			//nDias	:= Max( dData - aCols[ nX, nPEntreg ], nDias )
			nDias	:= dData - dDatabase
		EndIf
		
	Next nX
	
EndIf

Return( nDias )
