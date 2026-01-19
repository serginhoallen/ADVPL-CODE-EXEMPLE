#INCLUDE "PROTHEUS.CH"

/*/{Protheus.doc} M410IDel
description: Ponto de entrada para validar a exclusão do item.
@type function
@version 
@author tevez
@since 09/09/2020
@return return_type, return_description
/*/
// MACHADO 27/05/21
User Function M410lDel()
 Local aArea := GetArea()
Local lRet := .T.

 lRet := u_vldBlqWMS(M->C5_NUM/*cPedido*/, aCols[N,1]/*cItem*/)
 RestArea(aArea)
Return lRet
