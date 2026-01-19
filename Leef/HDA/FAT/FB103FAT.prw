#include 'totvs.ch'

/*/{Protheus.doc} FB103FAT
Funcao que gera valores para os campos A1_VEND e A1_VEND2.
Chamada no Incializador padrão destes campos.
@type function
@author Bruno Silva - TRS
@since 12/09/2016
@version 1.0
@param cCampo, character, "1" = Campo A1_VEND, 2= Campo A1_HVEND2
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB103FAT(cCampo)
	Local _aArea := GetArea()
	Local cCodVend := ""	
	
	dbSelectArea("SA3")
	SA3->(dbSetOrder(7)) // A3_FILIAL + A3_CODUSR
	If SA3->(dbSeek(xFilial("SA3") +  __CUSERID ))
		
		//20180428 -Fernando Pagno de Lima -Sol. 5065
		//Adicionada nova opção de Representante Novo no teste
		//If SA3->A3_XTPVEND == "1" // Representante	
		If SA3->A3_XTPVEND $ "1-4-5-6" // Representante ou Representante Novo
			If cCampo == "1"			
				cCodVend := SA3->A3_COD
			ElseIf cCampo == "2"			
				cCodVend := SA3->A3_SUPER
			EndIf
		ElseIf SA3->A3_XTPVEND == "2" // Gestor Comercial
			If cCampo == "1"			
				cCodVend := SA3->A3_HVINCVE
			ElseIf cCampo == "2"			
				cCodVend := SA3->A3_COD
			EndIf
		EndIf
	EndIf		
		
	RestArea(_aArea)
Return cCodVend