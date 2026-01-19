#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: MT093B1      || Autor: Luciano Corrêa        || Data: 20/12/12  ||
||-------------------------------------------------------------------------||
|| Descrição: PE no Configurador de Produtos ao salvar o cadastro          ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
User Function MT093B1()

If !Empty( __cDescpro )
	
	SB1->( RecLock( 'SB1', .f. ) )
	SB1->B1_DESCEXT	:= AllTrim( __cDescPro )
	SB1->( MsUnlock() )
	
	/*
	SB5->( dbSetOrder( 1 ) )
	If SB5->( !dbSeek( xFilial( 'SB5' ) + SB1->B1_COD, .f. ) )
		
		SB5->( RecLock( 'SB5', .t. ) )
		SB5->B5_FILIAL	:= xFilial( 'SB5' )
		SB5->B5_COD		:= SB1->B1_COD
	Else
		SB5->( RecLock( 'SB5', .f. ) )
	EndIf
	//SB5->B5_DESCNFE	:= SB1->B1_DESCEXT
	SB5->( FieldPut( SB5->( FieldPos( 'B5_DESCNFE' ) ), SB1->B1_DESCEXT ) )		// descrição utilizada na NF-e...
	SB5->( RecLock() )
	*/
EndIf

MEnviaMail("033",{B1_FILIAL,B1_COD,B1_DESC,B1_TIPO,B1_LOCPAD,B1_UM,CUSERNAME})

Return()