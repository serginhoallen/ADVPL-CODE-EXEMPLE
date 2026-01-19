#INCLUDE "PROTHEUS.CH"

User Function ORDSRHDT()

	Local cQuery  := ""
	Local cAlias1 := ""
	Local cAlias2 := ""
	Local dData1  := dDataBase

	cQuery := "SELECT RH_MAT, RH_DTRECIB, COUNT(*)"
	cQuery += " FROM "+ RetSqlName("SRH")
	cQuery += " WHERE D_E_L_E_T_ <> '*' "
	cQuery += " AND RH_DTRECIB <> ' ' "
	cQuery += " GROUP BY RH_MAT,RH_DTRECIB "
	cQuery += " HAVING COUNT(*) > 1 "
	cQuery += " ORDER BY RH_MAT, RH_DTRECIB ASC "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),(cAlias1 := GetNextAlias()),.F.,.T.)
	
	While !(cAlias1)->( Eof() )

		dData1 := Stod( (cAlias1)->RH_DTRECIB )
		
		cQuery := "SELECT R_E_C_N_O_ FROM "+ RetSqlName("SRH")
		cQuery += " WHERE D_E_L_E_T_ <> '*' "
		cQuery += " AND RH_MAT = '"+ (cAlias1)->RH_MAT +"' "
		cQuery += " AND RH_DTRECIB = '"+ (cAlias1)->RH_DTRECIB +"' "
		cQuery += " ORDER BY RH_DTRECIB ASC "

		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),(cAlias2 := GetNextAlias()),.F.,.T.)

		While !(cAlias2)->( Eof() )

			SRH->( dbGoTo( (cAlias2)->R_E_C_N_O_ ) )
			SRH->( RecLock("SRH",.F.) )
			SRH->RH_DTRECIB := dData1
			SRH->( MsUnLock() )
			
			dData1 += 1
			
			(cAlias2)->( dbSkip() )
		End
		(cAlias2)->( dbCloseArea() )

		(cAlias1)->( dbSkip() )
	End

	(cAlias1)->( dbCloseArea() )

	MsgAlert("Concluído")
	
Return