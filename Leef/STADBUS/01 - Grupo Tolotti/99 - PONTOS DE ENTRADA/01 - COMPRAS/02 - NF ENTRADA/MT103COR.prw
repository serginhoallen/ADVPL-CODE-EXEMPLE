#include 'totvs.ch'

/*/{Protheus.doc} MT103COR
Adiciona Regra para inclusao de nova cor de legenda. Rotina MATA103.
Usado em conjunto com o PE MT103LEG.
@type function
@author TOTVS RS - Bruno Silva
@since 29/06/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function MT103COR()

	Local _aCores := PARAMIXB[1]
	Local nL	
	
	//F1_SAGUARD (0=Agurd. Pre-Classif.;1=Aguard. Receb.;2=Recebido).
	
	// Não classificada e F1_SAGUARD = "1"'
	
	// Adiciona condicao ( F1_SAGUARD != "1") em todas as legendas padrão
	
	
	For nL := 1 To Len(_aCores)
		_aCores[nL,1] += " .And. F1_SAGUARD != '1'"	
	Next					
	AAdd(_aCores,{ 'F1_SAGUARD == "1"', 'BR_BRANCO' })  // Aguardando receb.
	 
	 
	 // Ajusta legenda do status Doc. Nao classificado
	 // AAdd(_aCores,{ 'F1_STATCON<>"1" .AND. !EMPTY(F1_STATCON)'	, 'BR_PRETO'	})  // NF Bloq. para Conferencia
	 	 	 
Return _aCores