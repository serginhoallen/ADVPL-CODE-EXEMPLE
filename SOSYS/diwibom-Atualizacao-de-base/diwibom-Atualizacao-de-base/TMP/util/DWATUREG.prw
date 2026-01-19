#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TOTVS.CH'
#include "tbiconn.ch"
#INCLUDE "RWMAKE.CH"  

user function DWATUREG()
	
	Local cAliasCL := GetNextAlias()
	
	cQuery := "SELECT * "
	cQuery += " FROM " + RetSqlName("ACO") + " ACO "
	cQuery += " where ACO.D_E_L_E_T_ = '' "

	DbUseArea(.t.,'TOPCONN',TcGenQry(,,cQuery), cAliasCL,.F.,.F.)
	
	While !(cAliasCL) -> (eof ())	
	
		DbSelectArea("SA1")
		dbSetOrder(1)
		
		If DbSeek(xFilial("SA1") + (cAliasCL)->ACO_CODCLI + (cAliasCL)->ACO_LOJA)

			Dbselectarea("ACO")
			dbSetOrder(1)
		
			If DbSeek(xFilial("ACO")+(cAliasCL)->ACO_CODREG)
				RecLock("ACO",.F.)
				// Diogo pediu para não atualizar mais a condição de pagto
				//ACO->ACO_CONDPG := SA1->A1_COND
				ACO->ACO_CODTAB := SA1->A1_TABELA
				MsUnLock()
			EndIf
		  
		EndIf
				
		(cAliasCL)->(DbSkip())
	EndDo
	
Return 
