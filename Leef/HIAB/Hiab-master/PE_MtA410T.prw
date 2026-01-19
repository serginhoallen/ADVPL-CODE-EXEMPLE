#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: MtA410T      || Autor: Luciano Corrêa        || Data: 24/05/13  ||
||-------------------------------------------------------------------------||
|| Descrição: PE chamado na gravacao do Pedido de Vendas                   ||
||-------------------------------------------------------------------------||
|| Uso: Ajuste do vencimento de parcelas se utilizada condição tipo 9      ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function MtA410T()

Local aAreaAtu		:= GetArea()
Local aAreaSC6		:= SC6->( GetArea() )
Local dMaxEntreg	:= CtoD( '' )
Local nNumParc		:= GetMV( 'MV_NUMPARC' )
Local nX
Local dData	:= CtoD( '' )

// verifica se é condição de pagamento tipo 9....
SE4->( dbSetOrder( 1 ) )
SE4->( dbSeek( xFilial( 'SE4' ) + SC5->C5_CONDPAG, .f. ) )

If !( SC5->C5_TIPO $ 'DB' ) .and. SE4->E4_TIPO == '9'
	
	SC6->( dbSetOrder( 1 ) )
	SC6->( dbSeek( xFilial( 'SC6' ) + SC5->C5_NUM, .f. ) )
	
	While SC6->( !Eof() ) .and. SC6->C6_FILIAL == SC5->C5_FILIAL .and. SC6->C6_NUM == SC5->C5_NUM
		
		dMaxEntreg	:= Max( dMaxEntreg, SC6->C6_ENTREG )
		
		SC6->( dbSkip() )
	End
	
	For nX := 1 to nNumParc
		
		cParc	:= AllTrim( Str( nX, 0 ) )
		
		// somente se foi informado o valor da parcela...
		If !Empty( &( 'SC5->C5_PARC' + cParc ) )
			
			dData	:= dMaxEntreg + &( 'SC5->C5_DIAS' + cParc )
			
			If &( 'SC5->C5_DATA' + cParc ) <> dData
				
				SC5->( RecLock( 'SC5', .f. ) )
				&( 'SC5->C5_DATA' + cParc )	:= dData
				SC5->( MsUnlock() )
			EndIf
		EndIf
		
	Next nX
	
EndIf

Restarea( aAreaSC6 )
Restarea( aAreaAtu )

Return
