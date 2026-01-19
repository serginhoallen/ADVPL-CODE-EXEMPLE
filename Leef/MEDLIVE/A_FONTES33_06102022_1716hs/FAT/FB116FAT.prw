#Include 'Protheus.ch'

/*/{Protheus.doc} fb116fat
tela para consulta de produtos de acordo com a classe/subclasse
@type functionadmin
@author Mauricio Cemin Dani
@since 18/09/2018
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see
(links_or_references)
@obs
/*/

User Function FB116FAT()
 	nRet := 0

 	If SB1->B1_MFPRECO == "2"
 		nRet := SB1->B1_CUSTD
 	Else
 		nRet := SB1->B1_UPRC
 	EndIf
 	
Return nRet

