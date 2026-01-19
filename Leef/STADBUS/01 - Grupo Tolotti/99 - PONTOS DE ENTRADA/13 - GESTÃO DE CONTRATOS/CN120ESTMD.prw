#include 'totvs.ch'
#Include 'Protheus.ch'

User Function CN120ESTMD()

	Local aArea := GetArea()
	Local cQry
	Local aRet
	Local i
						
	dbSelectArea("SZF")
//	SZF->(dbSetOrder(1))
	
	// Busca os itens da tabela SZF
	cQry := " SELECT R_E_C_N_O_ "
	cQry += " FROM "+ RetSQLName("SZF") +" SZF "
	cQry += " WHERE SZF.D_E_L_E_T_ = '' "
	cQry += " AND ZF_FILIAL = '"+ xFilial("SZF") +"' " 
	cQry += " AND ZF_NUMMED = '"+ CND->CND_NUMMED +"' "
	// Atualiza o campo ZF_FLAG Medição
	aRet := U_Qry2Array(cQry)
	For nI := 1 To Len(aRet)
		SZF->(dbGoTo(aRet[nI,1]))
		If SZF->(RecNo()) ==  aRet[nI,1]
			RecLock("SZF", .F.)
			SZF->ZF_FLAG := "1"
			SZF->ZF_NUMMED := ""
			SZF->ZF_ITEMMED := ""
			MsUnlock()		
		EndIf
	Next
		
	RestArea(aArea)
				
Return