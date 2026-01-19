#include 'totvs.ch'

/*/{Protheus.doc} A250FSD4
(long_description)
@type function
@author Bruno Silva
@since 19/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function A250FSD4()

Local lRet := .T.

If Posicione("SB1",1,xFilial("SB1") + SD4->D4_COD, "B1_RASTRO") $ 'L.S'
     lRet := .F.
     //MsgAlert(SD4->D4_COD,Posicione("SB1",1,xFilial("SB1") + SD4->D4_COD, "B1_RASTRO"))
Endif  
          
Return lRet