#include 'totvs.ch'

/*/{Protheus.doc} OS010END
Ponto de entrada após a inclusão, alteração ou exclusão da tabela de preço.
@type function
@author Bruno Silva
@since 21/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function OS010END()
	Local nModo := PARAMIXB[1] // 1=Tabela ; 2=Produto
	Local nOpc := PARAMIXB[2] // 3=Inclusao ; 4=Alteraçao ; 5=Exclusao
	Local aArea := GetArea()	
		
	// Rotina que atuliza campo B1_HTABPRC		
	U_FB108FAT(nOpc)

	RestArea(aArea)	
Return


