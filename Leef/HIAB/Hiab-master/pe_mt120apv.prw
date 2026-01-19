#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: Mt120Apv     || Autor: Luciano Corrêa        || Data: 17/09/12  ||
||-------------------------------------------------------------------------||
|| Descrição: PE para alterar o grupo de aprovação do Pedido de Compra     ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function Mt120Apv()

Local aAreaAtu	:= GetArea()
Local aAreaSC7	:= SC7->( GetArea() )
Local aAreaSC1	:= SC1->( GetArea() )
Local aAreaSB1	:= SB1->( GetArea() )
Local aAreaSAI	:= SAI->( GetArea() )
Local aAreaSAJ	:= SAJ->( GetArea() )
Local cNumPC	:= SC7->C7_NUM
Local cGrupo	:= ''

SAI->( dbSetOrder( 2 ) )
SAJ->( dbSetOrder( 1 ) )
SB1->( dbSetOrder( 1 ) )
SC1->( dbSetOrder( 1 ) )

SC7->( dbSetOrder( 1 ) )
SC7->( dbSeek( xFilial( 'SC7' ) + cNumPC, .f. ) )

While SC7->( !Eof() ) .and. SC7->C7_FILIAL	== xFilial( 'SC7' ) ;
					  .and. SC7->C7_NUM		== cNumPC ;
					  .and. Empty( cGrupo )
	
	SB1->( dbSeek( xFilial( 'SB1' ) + SC7->C7_PRODUTO, .f. ) )
	
	If !Empty( SC7->C7_NUMSC ) .and. SC1->( dbSeek( xFilial( 'SC1' ) + SC7->C7_NUMSC + SC7->C7_ITEMSC, .f. ) )
		
		SAI->( dbSeek( xFilial( 'SAI' ) + SC1->C1_USER, .f. ) )
		
		While SAI->( !Eof() ) .and. SAI->AI_FILIAL == xFilial( 'SAI' ) ;
							  .and. SAI->AI_USER == SC1->C1_USER
			
			If ( AllTrim( SAI->AI_PRODUTO ) == '*' .or. SAI->AI_PRODUTO == SC7->C7_PRODUTO ) .and. ;
				( AllTrim( SAI->AI_GRUPO ) == '*' .or. SAI->AI_GRUPO == SB1->B1_GRUPO )
				
				SAJ->( dbSeek( xFilial( 'SAJ' ) + SAI->AI_GRUPCOM, .f. ) )
				
				cGrupo	:= SAJ->AJ_GRAPROV
			EndIf
			
			SAI->( dbSkip() )
		End
		
	EndIf
	
	If Empty( cGrupo )
		
		SAJ->( dbSeek( xFilial( 'SAJ' ) + SB1->B1_GRUPCOM, .f. ) )
		
		cGrupo	:= SAJ->AJ_GRAPROV
	EndIf
	
	SC7->( dbSkip() )
End

// se não identificou o grupo, segue o tratamento padrão...
If Empty( cGrupo )
	
	cGrupo	:= SuperGetMv( 'MV_PCAPROV' )
	
	SY1->( dbSetOrder( 3 ) )
	If SY1->( dbSeek( xFilial( 'SY1' ) + RetCodUsr(), .f. ) )
		
		cGrupo	:= If( !Empty( SY1->Y1_GRAPROV ), SY1->Y1_GRAPROV, cGrupo )
	EndIf
EndIf


// altera campo C7_APROV nos itens do pedido... verificar necessidade...
SC7->( dbSeek( xFilial( 'SC7' ) + cNumPC, .f. ) )

While SC7->( !Eof() ) .and. SC7->C7_FILIAL	== xFilial( 'SC7' ) ;
					  .and. SC7->C7_NUM		== cNumPC
	
	SC7->( RecLock( 'SC7', .f.) )
	SC7->C7_APROV	:= cGrupo
	SC7->( MsUnLock() )
	
	SC7->( dbSkip() )
End    

Restarea( aAreaSC7 )
Restarea( aAreaSC1 )
Restarea( aAreaSB1 )
Restarea( aAreaSAI )
Restarea( aAreaSAJ )
Restarea( aAreaAtu )

Return( cGrupo )
