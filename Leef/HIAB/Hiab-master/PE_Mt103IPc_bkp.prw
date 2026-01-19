#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: Mt103IPc     || Autor: Luciano Corrêa        || Data: 18/02/14  ||
||-------------------------------------------------------------------------||
|| Descrição: PE após busca de PC na inclusão de Documento de Entrada      ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function Mt103IPc()

Local nItem		:= ParamIxb[ 1 ]
Local nPCod		:= aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_COD' } )
Local nPOP		:= aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_OP'  } )
Local nPosFre 	:= aScan( aHeader, { |x| Alltrim( x[ 2 ] ) == 'D1_VALFRE'} )
Alert("nPosFre = "+str(nPosFre,2))
If nPosFre > 0
   Alert("entrou, >0 com SC7->C7_VALFRE = "+transform(SC7->C7_VALFRE,'@E 999,999.99')) 
   aCols[nItem,nPosFre] := SC7->C7_VALFRE
Endif
Alert("aCols["+str(nitem,3)+","+str( nPosFre )+"] = " + str( aCols[ nItem,nPosFre ] ) )
 SB1->( dbSetOrder( 1 ) )
SB1->( dbSeek( xFilial( 'SB1' ) + aCols[ nItem, nPCod ], .f. ) )

If SB1->B1_TIPO <> 'BN' .and. !Empty( aCols[ nItem, nPOP ] )
	
	aCols[ nItem, nPOP ]	:= Space( Len( SD1->D1_OP ) )
EndIf

Return
