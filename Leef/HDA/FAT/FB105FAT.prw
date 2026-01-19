#include 'totvs.ch'

/*/{Protheus.doc} FB105FAT
Funcao que retonorna o percentual de comissao
@type function
@author totvs.servico
@since 06/12/2016
@version 1.0
@param cRotina, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
U_FB105FAT("MATA410")
U_FB105FAT("MATA415")
@see (links_or_references)
/*/
User Function FB105FAT(cRotina)
	Local cDescont := 0	
	If cRotina == "MATA410"
		cDescont := ABS(M->C6_PRCVEN*100/GDFIELDGET('C6_PRUNIT',N)-100)
	ElseIf cRotina == "MATA415"
		cDescont := ABS(M->C6_PRCVEN*100/GDFIELDGET('C6_PRUNIT',N)-100)
	EndIf	
	If cDescont > 99.99
		cDescont := 0
	EndIf
Return cDescont