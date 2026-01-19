#INCLUDE 'PROTHEUS.CH'

//-------------------------------------------------------------------------
/*/{Protheus.doc} MA260NFQ
Ponto de entrada na rotina de transferência, utilizo para não gerar os
registros na inspeção de entrada, pois o mesmo será criado baseado na
operação de transferência e preciso criar baseado no item da nota.

@author  Jean Rehermann - Solutio IT
@since   2019-08-06
@version P12

@return _lRet = .T. ou .F. - Se deve gerar o registro na QEK
/*/
//-------------------------------------------------------------------------

User Function MA260NFQ()

	Local lRet := !( IsInCallStack("WMSV073") .And. IsInCallStack("U_WV073FCR") )

Return lRet
