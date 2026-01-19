#INCLUDE "PROTHEUS.CH"

User Function AVACTFIM()

	Local cPCMed    := PARAMIXB[1]
	Local aPCMed    := PARAMIXB[2]
	Local nEvent    := PARAMIXB[3]
	Local cQuery    := ""
	LocaL cC8Num    := SC8->C8_NUM
	Local aC8Fil    := {}
	Local aC8Num    := {}
	Local aC8Total  := {}
	Local aC8Item   := {}
	Local nX        := 1
	Local nY        := 1
	Local nZ        := 1
	Local nA        := 1
	Local cAliasnew := GetNextAlias()
	Static nOpcao   := 1
	Static cC7Num   := ""
	Static oProcess 

	//-- Inicio das Validações de Usuário
	If  nEvent == 4

		For nX := 1 to len(aPCMed)
			aadd(aC8Fil,aPCMed[nX][1])
			aadd(aC8Num,aPCMed[nX][2])
			aadd(aC8Total,aPCMed[nX][4])
		Next

		For nY := 1 to len(aPCMed)

			cAliasnew := GetNextAlias()

			cQuery += " SELECT C8_FILIAL,C8_NUM,C8_TOTAL, C8_NUMPED,C8_ITEM,C8_PRODUTO "
			cQuery += " FROM SC8010 C8 "
			cQuery += " WHERE C8_NUM = '"+cC8Num+"'"
			cQuery += " AND C8_NUMPED <> 'XXXXXX' "
			cQuery += " AND C8.R_E_C_D_E_L_=0 "
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.)

			if  (cAliasnew)->(!EOF())
				aadd(aC8Item,(cAliasnew)->C8_ITEM)
			Endif

			DbSelectArea('SC7')
			DbSetOrder(14)

			For nZ := 1 to len(aC8Item)
				If DBSEEK(xFilial('SC7')+aC8Num[nY]+aC8Item[nZ])
					RecLock(('SC7'),.F.)
					SC7->C7_VALOR := aC8Total[nZ]
					MsUnLock()
				Endif
			Next

			aC8Item := {}

		Next


	Endif

Return
