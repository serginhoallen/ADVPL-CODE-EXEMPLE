#Include 'Protheus.ch'
/*/{Protheus.doc} FB906EST
Função auxiliar para calculo de crédito presumido.
@type function
 
@author Everson da Costa Almeida
@since 07/06/2016 
@return numérico, valor de desconto do credito presumido
/*/
User Function FB906EST()
	Local nRet := 0
	If AllTrim( SB1->B1_ORIGEM ) $ "0;4;5;6;7"//SB1->B1_IMPORT == "N"
		
		If SA1->A1_CONTRIB == "2"
	
			If AllTrim( SA1->A1_EST ) <> "RS"
										
				nRet := SB1->B1_MPRESUM
						
			Endif
	
		Endif
	
	Endif	

Return nRet

