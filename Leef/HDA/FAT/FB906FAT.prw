#include 'totvs.ch'

/*/{Protheus.doc} FB906FAT
Retorna filtro em formato string para a consulta padrão 'SA3'
@type function
@author Bruno Silva - TRS
@since 16/09/2016
@version 1.0
@return ${return}, ${return_description}
@example
#U_FB906FAT()
@see (links_or_references)
/*/

User Function FB906FAT()
	dbSelectArea("SA3")
	SA3->( dbOrderNickName( "HDA_SA3" ) )	
	If SA3->(MsSeek(xFilial("SA3") + __cUserID))			
		
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == "1" // Representante	
		If SA3->A3_XTPVEND $ "1-4-5-6" // Representante	
			Return ( " SA3->A3_COD == '" + SA3->A3_COD + "'" )		
		ElseIf SA3->A3_XTPVEND == "2" // Gestor			
			Return ( " SA3->A3_SUPER == '" + SA3->A3_COD + "'" )
		Endif
	Endif
Return ''