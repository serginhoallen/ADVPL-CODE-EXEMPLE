#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} AMCOMA01
Preenche com "0" a direita

@type		function
@author		Eurai Rapelli
@since 		2020.08.07

@obs		Atualização 2020.08.07. Eurai Rapelli - #58209 - #58162 - Mascara campo CSERIE
/*/
User Function AMCOMA01()
cSerie := Padl(AllTrim(cSerie),TamSX3('F1_SERIE')[01],'0')
Return( .T. )



