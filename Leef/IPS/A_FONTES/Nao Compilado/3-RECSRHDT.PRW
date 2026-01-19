#INCLUDE "PROTHEUS.CH"

//RH_FILIAL+RH_MAT+DTOS(RH_DATABAS)+DTOS(RH_DATAINI)

User Function RECSRHDT()

	Local cQuery  := ""
	Local cAlias1 := ""
	Local cAlias2 := ""

	cQuery := "SELECT R_E_C_N_O_"
	cQuery += " FROM "+ RetSqlName("SRH")
	cQuery += " WHERE D_E_L_E_T_ <> '*'"
	cQuery += " AND RH_DTRECIB <> ' '"
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),(cAlias1 := GetNextAlias()),.F.,.T.)
	
	While !(cAlias1)->( Eof() )
		
		cQuery := "SELECT RH_DTRECIB"
		cQuery += " FROM SRH_BKP"
		cQuery += " WHERE D_E_L_E_T_ <> '*'"
		cQuery += " AND R_E_C_N_O_ = '"+ Str((cAlias1)->R_E_C_N_O_) +"'"

		//cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),(cAlias2 := GetNextAlias()),.F.,.T.)

		While !(cAlias2)->( Eof() )

			SRH->( dbGoTo( (cAlias1)->R_E_C_N_O_ ) )
			SRH->( RecLock("SRH",.F.) )
			SRH->RH_DTRECIB := Stod( (cAlias2)->RH_DTRECIB )
			SRH->( MsUnLock() )
			
			(cAlias2)->( dbSkip() )
		End
		(cAlias2)->( dbCloseArea() )

		(cAlias1)->( dbSkip() )
	End

	(cAlias1)->( dbCloseArea() )

	MsgAlert("Concluído")
	
Return