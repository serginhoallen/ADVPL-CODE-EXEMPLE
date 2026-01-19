#include "protheus.ch"

User function CTB500VLD()

	Local lRet := .T. as Logical

	Processa({||ChkFile(@lRet)},"Validando estrutura do arquivo")

Return lRet

Static Function ChkFile(lRet)

	Local nHandle        as Numeric
	Local cLine,cMsg     AS Char
	Local nLast,nLin     as Numeric


	nHandle := FT_FUse(MV_PAR03)

	if nHandle = -1
		FwAlertWarning("Falha no abertura do arquivo: "+ MV_PAR03)
		return .f.
	endif

	nLast := FT_FLastRec()
	ProcRegua(nLast)
	FT_FGoTop()

	cMsg := ""
	nLin := 1

	While !FT_FEOF()
		cLine  := FT_FReadLn()
		if nLin > nLast
			exit
		endif
		nRecno := FT_FRecno()

		DBSelectArea("CT5")
		DBSetOrder(1)
		IF DBSeek( xFilial("CT5")+ "001")
			cCategDB := alltrim(strtran(CT5_EC09DB,"LERSTR(","SUBSTR(cLine,"))
			cRegDB   := alltrim(strtran(CT5_EC06DB,"LERSTR(","SUBSTR(cLine,"))
			cRoleDB  := alltrim(strtran(CT5_EC07DB,"LERSTR(","SUBSTR(cLine,"))
			cPaisDB  := alltrim(strtran(CT5_EC05DB,"LERSTR(","SUBSTR(cLine,"))
			cEmplDB  := alltrim(strtran(CT5_EC08DB,"LERSTR(","SUBSTR(cLine,"))
		endif

		DBSelectArea("CT5")
		DBSetOrder(1)
		IF dbSeek( xFilial("CT5")+ "002")
			cCategCR := alltrim(strtran(CT5_EC09CR,"LERSTR(","SUBSTR(cLine,"))
			cRegCR   := alltrim(strtran(CT5_EC06CR,"LERSTR(","SUBSTR(cLine,"))
			cRoleCR  := alltrim(strtran(CT5_EC07CR,"LERSTR(","SUBSTR(cLine,"))
			cPaisCR  := alltrim(strtran(CT5_EC05CR,"LERSTR(","SUBSTR(cLine,"))
			cEmplCR  := alltrim(strtran(CT5_EC08CR,"LERSTR(","SUBSTR(cLine,"))
		endif

		if !empty(cCategDB)
			if !EntCUnBlock(&cCategDB,"09")
				cMsg += "Entidade Category DB <b> " + &cCategDB + "</b> encontra-se invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif

		if !empty(cCategCR)
			if !EntCUnBlock(&cCategCR,"09")
				cMsg += "Entidade Category CR <b> " + &cCategCR + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif

		if !empty(cEmplDB)
			if !EntCUnBlock(&cEmplDB,"08")
				cMsg += "Entidade Employee DB <b> " + &cEmplDB + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif

		if !empty(cEmplCR)
			if !EntCUnBlock(&cEmplCR,"08")
				cMsg += "Entidade Employee CR <b> " + &cEmplCR + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif

		if !empty(cRoleCR)
			if !EntCUnBlock(&cRoleDB,"07")
				cMsg += "Entidade Role DB <b> " + &cRoleDB + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif
/*
		if !empty(cRoleCR)
			if !EntCUnBlock(&cRoleCR,"07")
				cMsg += "Entidade Role CR <b> " + &cRoleCR + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif

		if !empty(cPaisDB)
			if !EntCUnBlock(&cPaisDB,"05")
				cMsg += "Entidade Pais DB <b> " + &cPaisDB + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif

		if !empty(cPaisCR)
			if !EntCUnBlock(&cPaisCR,"05")
				cMsg += "Entidade Pais CR <b> " + &cPaisCR + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif

		if !empty(cRegDB)
			if !EntCUnBlock(&cRegDB,"06")
				cMsg += "Entidade Role DB <b> " + &cRegDB + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif

		if !empty(cRegCR)
			if !EntCUnBlock(&cRegCR,"06")
				cMsg += "Entidade Role CR <b> " + &cRegCR + "</b> encontra-se Invalida na linha <b>"+ Alltrim(Str(nLin)) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif
		endif
*/
		if !Empty(substr(cLine, 325, 16)) //Account ID CR
			if Z3UnBlock( substr(cLine, 325, 16) )
				cMsg += "Entidade accountID <b> " + substr(cLine, 325, 16) + "</b> encontra-se Invalida na linha <b>"+ Str(nLin) + "</b>. Corrija o arquivo." + CHR(13)+chr(10)
				lRet := .f.
			endif

		elseif  !Empty(substr(cLine, 309, 16)) //Account ID DB

			if Z3UnBlock( substr(cLine, 309, 16) )
				cMsg += "Entidade accountID <b> " + substr(cLine, 309, 16) + "</b> encontra-se Invalida na linha <b>"+ Str(nLin) + "</b>. Corrija o arquivo."+ CHR(13)+chr(10)
				lRet := .f.
			endif

		endif
		//nRecno := FT_FRecno()
		IncProc("Registros " +alltrim(Str(nLin))+"/"+alltrim(str(nLast))) //( "Linha: " + cLine + " - Recno: " + StrZero(nRecno,3) )
		FT_FSKIP()
		nLin++
	End
	// Fecha o Arquivo
	FT_FUSE()

	if !empty(cMsg)
		FwAlertWarning(cMsg)
	endif

return

Static function Z3UnBlock(cId)

	Local lRet := .t. 	  as logical
	Local cQuery, cQrySZ3 as Character
	Local cAlias 		  as Character
	if !empty(cId)
		//Conout('******************************Cache e bind***************')
		cQuery := "SELECT ? FROM " + RetSqlName("SZ3") + " WHERE D_E_L_E_T_ <> ? AND Z3_CODIGO = ? "
		cQuery += " AND Z3_FILIAL = ?"
		oExec := FWExecStatement():New(cQuery)
		oExec:SetUnsafe(1,'Z3_MSBLQL')
		oExec:SetString(2,'*')
		oExec:SetString(3,cId)
		oExec:SetString(4,FwxFilial("SZ3"))

		cQrySZ3 := oExec:GetFixQuery()


		//nTime := Seconds()

		oExec:OpenAlias(@cAlias,'3200','3200')
		//aStruQry	:= &(cAlias)->(dbStruct())
		//Conout('Tempo decorrido - '+ cValToChar(Seconds() - ntime ))
		lRet := (cAlias)->Z3_MSBLQL == "1"

		(cAlias)->(DbCloseArea())

	endif
Return lRet

Static function EntCUnBlock(cId,cEnt)

	Local lRet := .t. 	  as logical
	Local cQuery, cQryCV0 as Character
	Local cAlias 		  as Character
	if !empty(cId)
		//Conout('******************************Cache e bind***************')
		cQuery := "SELECT ? FROM " + RetSqlName("CV0") + " WHERE D_E_L_E_T_ <> ? AND CV0_CODIGO = ?  AND CV0_FILIAL = ? AND CV0_PLANO = ?"

		oExec := FWExecStatement():New(cQuery)
		oExec:SetUnsafe(1,'CV0_BLOQUE')
		oExec:SetString(2,'*')
		oExec:SetString(3,cId)
		oExec:SetString(4,FwxFilial("CV0"))
		oExec:SetString(5,cEnt)

		cQryCV0 := oExec:GetFixQuery()
       /* if alltrim(cId) == "000001601" .and. cEnt == "08"
		   FwAlertWarning(cQryCV0)
		endif 
*/
		//nTime := Seconds()

		oExec:OpenAlias(@cAlias,'1000','1000')
		//aStruQry	:= &(cAlias)->(dbStruct())
		//Conout('Tempo decorrido - '+ cValToChar(Seconds() - ntime ))
		if (cAlias)->(!eof())
			lRet := (cAlias)->CV0_BLOQUE<> "1"
		else
			lRet := .f.
		endif

		(cAlias)->(DbCloseArea())
	endif

Return lRet
