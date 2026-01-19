#include 'totvs.ch'

/*/{Protheus.doc} ACD170VE
LOCALIZAÇÃO : Function VldEti() - Função auxiliar chamada pela função Separa - Tem como objetivo validar a etiqueta do Produto com Código Interno.
EM QUE PONTO : Chamado no final da validação da leitura da etiqueta interna na rotina do ACDV166. Permite o ajuste no array a qual o sistema utiliza 
para obter informações quanto ao lote, quantidade, armazém e etc.
@type function
@author Bruno Silva
@since 02/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function ACD170VE()

	Local aEtiq := PARAMIXB	
	Local aAreaSB8 := SB8->(GetArea())	
/*		
	dbSelectArea("SB8") 
	SB8->(dbSetOrder(2))
	If SB8->(dbSeek(xFilial("SB8") + CB0->CB0_SLOTE + CB0->CB0_LOTE)) .And.  SB8->B8_EMPENHO > 0		
		RecLock("SB8",.F.)
		SB8->B8_EMPENHO := 0		
		MsUnlock()
	EndIf	
	
	aEtiq[3] := aEtiq[16]
	aEtiq[5] := aEtiq[23]
		
*/		
	RestArea(aAreaSB8)

Return aEtiq