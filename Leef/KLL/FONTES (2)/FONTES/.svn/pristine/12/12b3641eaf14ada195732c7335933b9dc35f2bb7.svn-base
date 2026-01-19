#INCLUDE 'PROTHEUS.CH'

//-------------------------------------------------------------------------
/*/{Protheus.doc} MA261D3
Ponto de entrada ao final da função de transferência, utilizado para excluir
o registro tipo TR gerado na SD7 pela transferência, para criar o registro
de tipo CP baseado no item da nota de entrada

@author  Jean Rehermann - Solutio IT
@since   2019-08-06
@version P12

@return NIL
/*/
//-------------------------------------------------------------------------
User FUnction MA261D3()

	If IsInCallStack("WMSV073") .And. IsInCallStack("U_WV073FCR")
		RecLock("SD7",.F.)
			dbDelete()
		SD7->( MsUnLock() )
	EndIf

Return