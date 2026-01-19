#INCLUDE "PROTHEUS.CH"


User function Geratab()
	local ll := 1
	local cScript := ""
	local cDiret  := "\script\"
	local cQuery  := ""
	local cTable  := ""
	local cCamp   := ""


	cQuery := "SELECT * "
	cQuery += " FROM SX2020 "
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),SOSX,.T.,.T.)

	DBSELECTAREA(SOSX)
	DBGOTOP()
	If (SOSX)->(BOF()).AND.(SOSX)->(EOF())
		For ll:=1 to len(SOSX)
			CHKFILE(SOSX[ll])
			DbSelectarea(SOSX[ll])
			DbGotop()
			Alert("Tabela " + SOSX + ' OK !')
			cTable := (SOSX)->X2_CHAVE

			// Quando iniciar com 'S' Pegar da posicao 2 até 3 para obter o prefixo do campo, caso contrato pegar as 3 posicoes

			IF LEFT(cTable,1) == "S"
				cCamp := RIGHT( cCamp, 2 )
			ENDIF

			// SCRIPT T-SQL
			// INSERT INTO XXX020( CAMPO1,CAMPO2,CAMPO3,...)
			// SELECT CAMPO1,CAMPO2,CAMPO3,... FROM XXX010 WHERE D_E_L_E_T_ = ''

			cScript := "SCRIPT T-SQL"
			cScript += " INSERT INTO "+cTable+"020( CAMPO1,CAMPO2,CAMPO3,...)"
			cScript += " SELECT CAMPO1,CAMPO2,CAMPO3,...
            cScript += " FROM "+cTable+"010''"
            cScript += " WHERE D_E_L_E_T_ = ''"

		Next local
		if !cDiret
			FWMakeDir( cDiret )
		endif
		MEMOWRIT( "\script\script"+cTable+".txt", cScript   )
	endif
Return
