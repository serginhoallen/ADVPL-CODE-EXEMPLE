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
	                   
// 	alert("M->B1_COD " + M->B1_COD + " - SB1->B1_COD " + SB1->B1_COD )  
 	if !(SB1->(eof()))
		if (SB1->( RecLock( 'SB1', .F. ) ))
			SB1->B1_DESCEXT	  := SubStr(AllTrim( __cDescPro ),1,(TamSX3("B1_DESCEXT")[1]))
			SB1->B1_DESCHIA   := AllTrim( __cDescPro )
			MsUnlock()
		endif
    else
     	Alert(" Posicionado no EOF na Tabela SB1")
    endif
	/*	 
	SB5->( dbSetOrder( 1 ) )
	If SB5->( !dbSeek( xFilial( 'SB5' ) + SB1->B1_COD, .f. ) )
		
		SB5->( RecLock( 'SB5', .t. ) )
		SB5->B5_FILIAL	:= xFilial( 'SB5' )
		SB5->B5_COD		:= SB1->B1_COD
	Else
		SB5->( RecLock( 'SB5', .f. ) )
	EndIf
	SB5->( FieldPut( SB5->( FieldPos( 'B5_DESCNFE' ) ), substr(SB1->B1_DESCEXT ) )		// descrição utilizada na NF-e...
	SB5->( RecLock() )
	*/  
EndIf
MEnviaMail("033",{B1_FILIAL,B1_COD,B1_DESC,B1_TIPO,B1_LOCPAD,B1_UM,CUSERNAME})   //  Rotina isolada por Assis em 30/10/2019 9:18
Return
