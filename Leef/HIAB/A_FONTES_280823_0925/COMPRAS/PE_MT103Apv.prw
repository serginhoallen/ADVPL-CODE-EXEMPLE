#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: Mt103Apv     || Autor: Luciano Corrêa        || Data: 17/09/12  ||
||-------------------------------------------------------------------------||
|| Descrição: PE para alterar o grupo de aprovação de Documento de Entrada ||
||            quando ultrapassa Tolerância de Recebimento                  ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function Mt103Apv()

Local aAreaAtu	:= GetArea()
Local aAreaSC7	:= SC1->( GetArea() )
Local cGrupo	:= ''
Local nX
Local nPPedido	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'D1_PEDIDO' } )
Local nPItemPC	:= aScan( aHeader, { |x| AllTrim( x[ 2 ] ) == 'D1_ITEMPC' } )

SC7->( dbSetOrder( 1 ) )

For nX := 1 to Len( aCols )
	
	If !aCols[ nX, Len( aHeader )+1 ]
		
		SC7->( dbSeek( xFilial( 'SC7' ) + aCols[ nX, nPPedido ] + aCols[ nX, nPItemPC ], .f. ) )
		
		cGrupo	:= SC7->C7_APROV
	EndIf
	
	If !Empty( cGrupo )
		
		Exit
	EndIf
	
Next nX

// se não identificou o grupo, segue o tratamento padrão...
If Empty( cGrupo )
	
	cGrupo	:= SuperGetMv( 'MV_NFAPROV' )
EndIf

Restarea( aAreaSC7 )
Restarea( aAreaAtu )

Return( cGrupo )
