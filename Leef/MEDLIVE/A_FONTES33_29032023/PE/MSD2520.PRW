#include "protheus.ch"
/*/{Protheus.doc} MSD2520
description
@type function
@version 
@author Carlos Galimberti
@since 09/11/2020
@return return_type, return_description
/*/
User Function MSD2520

	Local aArea := GetArea()


	if SuperGetMV("MV_SPARK",.F.)

		u_pe_MSD2520() // Integracao WMS.
	endif
	RestArea(aArea)

Return
