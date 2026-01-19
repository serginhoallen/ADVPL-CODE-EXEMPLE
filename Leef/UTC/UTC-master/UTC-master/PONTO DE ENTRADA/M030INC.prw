#Include 'Protheus.ch'

User Function M030INC()

	Local nOpc := 3 // ----> Inclusão

	Local aSA2:={}
	Local aSA1:={}
	Local _cAlias:=""
	Local _aAreaAnt	  := GetArea()
	Local aAux:={}
	local cEstCli := upper(SA1->A1_EST)
	local cMunSc  := Space(TamSX3('A2_MUNSC')[01])
	Private cDir:=""
	Private cDirLoc:=""
	Private _cLogInt:=""
	Private cEnt := Chr(13) + Chr(10)
    Private cNome:=""
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	_cLogInt += "USUARIO LOGADO " + cUserName

	PRIVATE lMsErroAuto := .F.
	Private lMsHelpAuto	:= .T.


	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt += 	U_CAB_LOG()
	_cLogInt += "USUARIO LOGADO " + cUserName
	If PARAMIXB == 3

	Else
		

		If _fCadCli()<0
			_cLogInt += "Não foi possivel incluir o Cliente no Virtualis "
		Else
			_cLogInt += "Não foi possivel incluir o Cliente no Virtualis "
		EndIf

		If MsgYesNo('Deseja replicar este cadastro para Fornecedores?','Réplica Cliente/Fornecedor')
		    /*
			LEEF - Daniel Assis - 26/01/22 - 14:15
			Adicionando rotina para verificar se o cliente é de SC e exigir informar o codigo do Municipio de SC(A2_MUNSC)
			*/
			if cEstCli="SC"
			   cMunSc:=U_LFSCDIME()
			endif
			DbSelectArea("SX3")
			SX3->( dbGoTop() )
			SX3->(DbSetOrder(1))
			SX3->(dbseek("SA1"))

			While SX3->(!eof()) .AND. SX3->X3_ARQUIVO == "SA1"
				IF X3USO(SX3->X3_USADO) .AND.SX3->X3_CONTEXT!="V"
					AADD(aSA1,ALLTRIM(SX3->X3_CAMPO))
				Endif
				dbskip()
			enddo
			SX3->(dbCloseArea())
			RestArea(_aAreaAnt)
			_aAreaAnt	  := GetArea()
			DbSelectArea("SX3")

			SX3->( dbGoTop() )
			SX3->(DbSetOrder(1))
			SX3->(dbseek("SA2"))
			While SX3->(!eof()) .AND. SX3->X3_ARQUIVO == "SA2"
				_cAlias:=ALLTRIM("A1" + SubStr( SX3->X3_CAMPO, 3 ))
				If 	ALLTRIM(SX3->X3_CAMPO) $("A2_LOJA|A2_NOME|A2_NREDUZ|A2_END|A2_BAIRRO|A2_EST|A2_COD_MUN|A2_CEP|A2_DDD|A2_TEL|A2_PAIS|A2_CGC|A2_INSCR|A2_CODPAIS|A2_TRANSP|A2_CONTA|A2_INSCRUR|A2_EMAIL" )
					If ALLTRIM(SX3->X3_CAMPO)=="A2_COD"
					Else
						If SX3->X3_TIPO=="C" .AND. (TAMSX3(_cAlias)[1] > SX3->X3_TAMANHO)
							aAdd(aAux,{ SX3->X3_CAMPO, 	SubStr( &("SA1->" +_cAlias) , 1, SX3->X3_TAMANHO) ,NIL})
						Else
							aAdd(aAux,{ SX3->X3_CAMPO, &("SA1->" +_cAlias) ,NIL})
						EndIf
					EndIf
				ElseIf 	ALLTRIM(SX3->X3_CAMPO) ==	"A2_METODO"
					aAdd(aAux,{ SX3->X3_CAMPO, "I" ,NIL})
				ElseIf 	ALLTRIM(SX3->X3_CAMPO) ==	"A2_IMPORT"
					aAdd(aAux,{ SX3->X3_CAMPO, "N" ,NIL})
				ElseIf 	ALLTRIM(SX3->X3_CAMPO) ==	"A2_CODPAIS"
					aAdd(aAux,{ SX3->X3_CAMPO, &("SA1->" +_cAlias) ,.T.})
				ElseIf 	ALLTRIM(SX3->X3_CAMPO) ==	"A2_TIPO"
					aAdd(aAux,{ SX3->X3_CAMPO, SA1->A1_PESSOA,NIL})
				ElseIf 	ALLTRIM(SX3->X3_CAMPO) ==	"A2_MUNSC"
					aAdd(aAux,{ SX3->X3_CAMPO, cMunSc,NIL})
				EndIf

				dbskip()
			enddo
			SX3->(dbCloseArea())
			RestArea(_aAreaAnt)
			aSA2 := aClone(U_OrdAuto(aAux))
			Begin Transaction

				MsExecAuto({|x,y| mata020(x,y)}, aSA2, nOpc)
			If lMsErroAuto
					MostraErro()
					DisarmTransaction()
					Alert("O fornecedor não foi cadastrado, favor fazer manualmente.")

				else
					If _fCadFor()<0
						_cLogInt += "Não foi possivel incluir o Fornecedor no Virtualis "
					Else
						_cLogInt += "Não foi possivel incluir o Fornecedor no Virtualis "
					EndIf
					Alert("O fornecedor foi cadastrado com sucesso")
				EndIf
			End Transaction
		EndIf
	EndIf
	IF _cLogInt <>""
		U_LOGNOVO (cDir,cNome,_cLogInt)
	EndIf
Return




Static Function _fCadCli()
	Local cQuery    := ""
	Local nStatus:=0
	Local cServInt := ''

	If 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		Return
	EndIf
	If GetMV("MV_BASEINT") == "P"
		cServInt := "IntegracaoServer.dbo."
	Else
		cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf

	//Alert('Passou.')
	RecLock("SA1",.F.)
	SA1->A1_METODO := "I"
	SA1->A1_IMPORT := "N"
	SA1->(MsUnlock())
	//	BEGIN TRANSACTION
	cQuery := "INSERT INTO " + cServInt + "CLIENTES "
	cQuery += " ( "
	cQuery += " A1_COD,A1_NOME,A1_LOJA,A1_DTCAD,A1_HRCAD,A1_IMPORT,A1_METODO,A1_CGC,A1_INSCR,A1_NREDUZ,"
	cQuery += " A1_END,A1_BAIRRO,A1_CEP,A1_CODPAIS,A1_COD_MUN,A1_EST,A1_TEL,A1_DDD,A1_FAX,A1_PFISICA,"
	cQuery += " A1_INSCRM,A1_OBSERV,A1_DTNASC,A1_EMAIL,A1_HPAGE,A1_MSBLQL,A1_CONTRIB,A1_COMPLEM," //IMPDATA,IMPHORA,
	cQuery += " A1_NR_END,A1_PAIS,A1_MUN,A1_CONTA,A1_NATUREZ,A1_PESSOA,A1_TIPO,A1_DDI,A1_TIDVIRTU "
	cQuery += " ) "
	cQuery += " SELECT "
	cQuery += " A1_COD,A1_NOME,A1_LOJA,A1_DTCAD,A1_HRCAD,A1_IMPORT,A1_METODO,A1_CGC,A1_INSCR,A1_NREDUZ,"
	cQuery += " A1_END,A1_BAIRRO,A1_CEP,A1_CODPAIS,A1_COD_MUN,A1_EST,A1_TEL,A1_DDD,A1_FAX,A1_PFISICA,"
	cQuery += " A1_INSCRM,A1_OBSERV,A1_DTNASC,A1_EMAIL,A1_HPAGE,A1_MSBLQL,A1_CONTRIB,A1_COMPLEM," //IMPDATA,IMPHORA,
	cQuery += " A1_NR_END,A1_PAIS,A1_MUN,A1_CONTA,A1_NATUREZ,A1_PESSOA,A1_TIPO,A1_DDI,A1_TIDVIRT "
	cQuery += " FROM "
	cQuery +=  RetSqlTab("SA1")
	cQuery += " WHERE SA1.D_E_L_E_T_ <> '*' "
	cQuery += "  AND SA1.R_E_C_N_O_  = " + cValToChar(SA1->(RECNO()))

	_cLogInt += cQuery +cEnt

	nStatus:= TCSQLExec(cQuery)

	if (nStatus < 0)
		conout("TCSQLError() " + TCSQLError())
		_cLogInt +="TCSQLError() " + TCSQLError() + cEnt
	endif



Return nStatus

Static Function _fCadFor()

	Local cRecno := ""
	Local cServInt := ''
	Local cQuery1 := ''
	Local nStatus:=0
	Local aArSA2:=GetArea()
	If GetMV("MV_BASEINT") == "P"
		cServInt := "IntegracaoServer.dbo."
	Else
		cServInt := "IntegracaoServer_Prototipo.dbo."
	EndIf
	DbSelectArea('SA2')
	cRecno:= SA2->(LastRec())
	_cLogInt += "**************************************************************************************" +cEnt
	_cLogInt += "******************************** CADATRO DE FORNECEDOR********************************" +cEnt
	_cLogInt += "**************************************************************************************" +cEnt
	Begin transaction
		cQuery1 := " INSERT INTO " + cServInt + "FORNECEDORES "
		cQuery1 += " ( "
		cQuery1 += " A2_NOME,A2_COD,A2_LOJA,A2_NREDUZ,A2_END,A2_BAIRRO,A2_EST,A2_COD_MUN,A2_MUN,A2_CEP,A2_TIPO,A2_CGC,A2_DDI,A2_DDD,A2_TEL,A2_INSCR,A2_INSCRM,"
		cQuery1 += " A2_PAIS,A2_EMAIL,A2_MSBLQL,A2_COMPLEM,A2_CODPAIS,A2_CONTA,A2_NR_END,A2_PFISICA,A2_IMPORT,A2_METODO," //IMPHORA,IMPDATA, "
		cQuery1 += " A2_NATUREZ,A2_TIDVIRTU "
		cQuery1 += " ) "
		cQuery1 += " SELECT  "
		cQuery1 += " A2_NOME,A2_COD,A2_LOJA,A2_NREDUZ,A2_END,A2_BAIRRO,A2_EST,A2_COD_MUN,A2_MUN,A2_CEP,A2_TIPO,A2_CGC,A2_DDI,A2_DDD,A2_TEL,A2_INSCR,A2_INSCRM,"
		cQuery1 += " A2_PAIS,A2_EMAIL,A2_MSBLQL,A2_COMPLEM,A2_CODPAIS,A2_CONTA,A2_NR_END,A2_PFISICA,A2_IMPORT,A2_METODO," //IMPHORA,IMPDATA, "
		cQuery1 += " A2_NATUREZ,A2_TIDVIRT "
		cQuery1 += " FROM " + RetSqlTab("SA2")
		cQuery1 += " WHERE SA2.R_E_C_N_O_ = " + cValToChar(cRecno)
		cQuery1 += "   AND SA2.D_E_L_E_T_ <> '*' "
		_cLogInt +=cQuery1+cEnt
		//Memowrite("C:\TEMP\ReplicaForn.txt", cQuery1)

		nStatus := TCSQLExec (cQuery1)

		if (nStatus < 0)
			conout("TCSQLError() " + TCSQLError())
			_cLogInt +="TCSQLError() " + TCSQLError() + cEnt


		endif
	End transaction
	RestArea(aArSA2)
Return nStatus






