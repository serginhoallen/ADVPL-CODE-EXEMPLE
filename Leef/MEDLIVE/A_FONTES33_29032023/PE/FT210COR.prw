#Include 'Protheus.ch'

/*/{Protheus.doc} FT210COR
(long_description)
@type function
@author alisson.totvs
@since 23/10/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

User Function FT210COR()
	Local aCores := ParamIXB
	
	aCores:= {{"C5_MBLQSF == '1'",'BR_VIOLETA' },;
			  {"C5_BLQ == '1'",'BR_AZUL' },;
			  {"C5_BLQ == '2'",'BR_MARROM' }}

Return aCores

