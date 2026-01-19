#include 'rwmake.ch'
/*___________________________________________________________________________
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||-------------------------------------------------------------------------||
|| Função: A093Desc     || Autor: Luciano Corrêa        || Data: 20/12/12  ||
||-------------------------------------------------------------------------||
|| Descrição: PE no Configurador de Produtos para concatenar a Descrição   ||
||-------------------------------------------------------------------------||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯*/
//PARAMIXB[1]	 	Caracter	 	String contendo o código do produto a ser manipulado.



User Function A093Desc()

Local aArea    := GetArea() //abre o consumo de registros da rotina, posiciona em registros, locks etc
Local i             := 0
Local cCod          := ParamIXB[ 1 ]
Public __cDescPro	:= alltrim(ParamIXB[ 2 ])
Public __cDescproc  := ParamIXB[ 1 ]
Public __cDescPro	:= ''
// ENA5012022254311100013500000
//Alert("PAramIXB Paramixb[3][i][1] e  Paramixb[3][i][3]  - Serão apresentados apartir de agora, o Len do  Paramixb[3] é " + alltrim(str(len( Paramixb[3]))))


For i := 1 to Len( Paramixb[3] )


 //alert(+ AllTrim( Paramixb[3][i][1] ) + ': ' + AllTrim( Paramixb[3][i][3] ) + '/' )
__cDescPro	+= ' ' + AllTrim( Paramixb[3][i][1] ) + ': ' + AllTrim( Paramixb[3][i][3] ) + '/'



Next
//ALERT(__cDescPro)
DbSelectArea("SB1")
DbSetOrder(1)
DBSEEK( xFILIAL("SB1")+cCod)

If !Empty( __cDescpro ) .and.EMPTY(SB1->B1_DESCHIA).AND.!(SB1->(eof()))
	                   
	//alert("M->B1_COD " + M->B1_COD + " - SB1->B1_COD " + SB1->B1_COD )  
 	
	if (SB1->( RecLock( 'SB1', .F. ) ))
			SB1->B1_DESCEXT	  := SubStr(AllTrim( __cDescPro ),1,(TamSX3("B1_DESCEXT")[1]))
			SB1->B1_DESCHIA   := AllTrim( __cDescPro )
			MsUnlock()
		
    else
     	Alert(" NO BLOQUEOOU")
    endif
endif
RestArea( aArea ) //libera os registros da aArea
Return( 0 )	// para não retornar nada e não perder a descrição padrão...
