#include 'totvs.ch'

/*/{Protheus.doc} MT250MNU
LOCALIZAÇÃO   :  Executado na função MATA250(), rotina responsavel pelo apontamento de produção simples. 
DESCRIÇÃO : O ponto de entrada 'MT250MNU' é utilizado para adicionar botões ao Menu Principal do apontamento de produção simples.
@type function
@author Bruno Silva
@since 14/02/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/User Function MT250MNU()

	aAdd(aRotina ,{"Reimpressão Etiq.","U_FB104EST()"	, 0 , 1,0,.F.} )

Return