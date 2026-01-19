#INCLUDE 'PROTHEUS.CH'

//-------------------------------------------------------------------------
/*/{Protheus.doc} ENVCQQUA
Ponto de entrada para cada item a ser distribuído para o CQ

@author  Jean Rehermann - Solutio IT
@since   2019-06-27
@version P12

@return _lRet = .T. ou .F. - Se deve ou não distribuir seguindo critério
/*/
//-------------------------------------------------------------------------

User Function ENVCQQUA()

	Local _lRetCQ := ( IsInCallStack("WMSV073") .And. IsInCallStack("U_WV073FCR") ) .Or.	;
	                   IsInCallStack("MATA681") .Or. IsInCallStack("MATA250") .Or. IsInCallStack("MATA680")

Return( _lRetCQ )