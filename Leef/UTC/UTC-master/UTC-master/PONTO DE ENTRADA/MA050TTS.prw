
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
// PROGRAMA: MA050TTS  
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//DESCRIÇÃO: Ponto de entrada executado durante a transação e posterior as gravações da tabela 
//   de transportadora. Ele permite que o desenvolvedor preencha campos customizados.
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//    AUTOR: Nícolas Vartha Chinellato  			DATA:  28/10/2015                             
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//  CONTATO: nicolas.chinellato@totvs.com.br											
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//|         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                  
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|     Programador		|   Data   | Motivo da Alteracao                         
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------
//|           			|		   |                                     
//+---------------------+----------+---------------------------------------------------------------------------------------------------------------------------------------------

#xTranslate .Table => "SA4"  

User Function MA050TTS()
	Local cEnter	:= CHR(13) + CHR(10) 
	Local cQuery1	:= " "

	Local cRecno	:= (.Table)->(Recno())
	
	Local lRet := .T.
	Local nMetodo := ""

	If INCLUI
		nMetodo := "I"
	Else
		If ALTERA
		nMetodo := "A"
		Else 
			If	(!INCLUI .And. !ALTERA)
				nMetodo := "E"
			EndIf
		EndIf
	EndIf
	
	If GetMV("MV_BASEINT") == "P"
		_cServInt := "IntegracaoServer.dbo."
	Else
		_cServInt := "IntegracaoServer_Prototipo.dbo."	
	EndIf
	
	
	RecLock((.Table),.F.)
	(.Table)->A4_METODO := nMetodo
	(.Table)->A4_IMPORT := "N"
	(.Table)->(Msunlock())

	// Cria registro 
	Begin transaction
		cQuery1 += " INSERT INTO " + _cServInt + "TRANSPORTADORES" + cEnter
		cQuery1 += " SELECT * " + cEnter
		cQuery1 += " FROM " + RetSQLName(.Table) + " " + .Table + " " + cEnter 
		cQuery1 += " WHERE " + .Table + ".R_E_C_N_O_ = '" + cValToChar(cRecno) + "'" + cEnter 
		cQuery1 += "   AND " + .Table + ".D_E_L_E_T_ <> '*' " + cEnter
		
		Memowrite("C:\TEMP\QueryTeste.txt", cQuery1)
		
		TCSQLExec (cQuery1)
	End transaction			
	
Return 