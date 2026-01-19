#INCLUDE "TOTVS.CH"

User function FA280QRY() 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFA60qry   บAutor  ณEdnei R. Silva      บ Data ณ 09/10/16    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ O ponto de entrada FA280QRY permite a inclusใo de uma condiบฑฑ
ฑฑบ          ณ ็ใo adicional na Query.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FA280QRY                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
LOCAL cQuery:="1=1" 

Local cRetorno  := ""
Local PAR01_BKP := MV_PAR01
Local PAR02_BKP := MV_PAR02

	Pergunte( "ZENFA460" ) 

	cRetorno := " E1_ZENCTRO = '"  + MV_PAR01  + "'" 

	// Filtra titulos marcado como bloqueado	                                  
	If MV_PAR02 == 1
		cRetorno += "  AND E1_ZENBLOQ <> '1' "
	Endif	
		                                                  
	//Alert( cRetorno )
	
	// Restaura os MVPAR originais do Pergunte( "AFI460" )
    MV_PAR01 := PAR01_BKP
    MV_PAR02 := PAR02_BKP
	
	cQuery:=" E1_ZENBLOQ    <>'1' "

Return cRetorno

