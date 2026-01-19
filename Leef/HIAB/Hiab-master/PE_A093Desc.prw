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
User Function A093Desc()

Public __cDescPro	:= alltrim(ParamIXB[ 2 ])
Public __cDescproc  := ParamIXB[ 1 ]
Public __cDescPro	:= ''
// ENA5012022254311100013500000
Alert("PAramIXB Paramixb[3][i][1] e  Paramixb[3][i][3]  - Serão apresentados apartir de agora, o Len do  Paramixb[3] é " + alltrim(str(len( Paramixb[3]))))

For i := 1 to Len( Paramixb[3] )
 alert(+ AllTrim( Paramixb[3][i][1] ) + ': ' + AllTrim( Paramixb[3][i][3] ) + '/' )
__cDescPro	+= ' ' + AllTrim( Paramixb[3][i][1] ) + ': ' + AllTrim( Paramixb[3][i][3] ) + '/'
Next
Return( 0 )	// para não retornar nada e não perder a descrição padrão...
