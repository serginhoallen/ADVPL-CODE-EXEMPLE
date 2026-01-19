#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RWMAKE.CH"

/*/{Protheus.doc} GP410DES
	https://centraldeatendimento.totvs.com/hc/pt-br/articles/4413634091031--RH-Linha-Protheus-GPE-Utiliza%C3%A7%C3%A3o-do-Ponto-de-Entrada-GP410DES
	@type  Static Function
	@author user
	@since date
	@version version
	@return Nil, Nulo
	@example
	(examples)
	@see (links_or_references)
	/*/

User Function GP410DES()
Local lRet := .T.

If cEmpAnt == "02"
	If SRA->RA_XCALCLQ == "2"
		lRet := .F.
	Endif
Endif

Return lRet
