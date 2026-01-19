#Include 'Protheus.ch'

/*User Function MTALCDOC()
	lOCAL cQuery:=""
	Local lRet := .F.
	Local aDoc := PARAMIXB[1]
	Local cDoc := PARAMIXB[1,1]
	Local cCR_TIPO:= PARAMIXB[1,2]
	Local cCR_TOTAL:= PARAMIXB[1,3]
	Local cCR_APROV:= PARAMIXB[1,4]
	Local cGrupo:= PARAMIXB[1,6]
	Local dData := PARAMIXB[2]
	Local nTp := PARAMIXB[3]
	Private _cLogInt := ""
	Private _cCRLF 	   := Chr(13) + Chr(10)
	Private cDir:=""
	Private cDirLoc:=""
	cDir:=U_CriarPasta(cDirLoc)
	_cLogInt+="*************************************************************************************" +_cCRLF
	_cLogInt+="*                               INICIO                                               *" +_cCRLF
	_cLogInt+="*PONTO DE ENTRADA PARA VALIDAR PRODUTOS DO ATIVO IMOBILIZADO SOLITANDO APROVAÇÃO     *"+_cCRLF
	_cLogInt+="**************************************************************************************"+_cCRLF
	If nTp=1



//    U_WF_ALCADAS()

//4-DBM_FILIAL+DBM_TIPO+DBM_NUM+DBM_ITEM+DBM_GRUPO+DBM_ITGRP+DBM_USER+DBM_USAPRO



			_cLogInt+="Inclusão do documento" +_cCRLF
			cQuery:="SELECT B1_TIPO FROM SC7010 INNER JOIN SB1010 ON C7_PRODUTO =B1_COD WHERE SB1010.D_E_L_E_T_ ='' AND SC7010.D_E_L_E_T_ ='' AND C7_NUM ='" +aDoc[1] + "'"

			If Select("Q_SC7") > 0
				Q_SC7->(DbCloseArea())
			EndIf
			cQuery := ChangeQuery(cQuery)
			DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"Q_SC7",.F.,.T.)
			DbSelectArea("Q_SC7")

			While !Q_SC7->(EOF()) .AND. Q_SC7->B1_TIPO="AI"
				//ALERT(Q_SC7->B1_TIPO)
				cQuery:="SELECT * FROM SAL010 WHERE D_E_L_E_T_='' AND  AL_COD ='" +aDoc[6] + "'"
				If Select("Q_SAL") > 0
					Q_SAL->(DbCloseArea())
				EndIf
				cQuery := ChangeQuery(cQuery)
				DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"Q_SAL",.F.,.T.)
				DbSelectArea("Q_SAL")
				While !Q_SAL->(EOF())
					If Q_SAL->AL_COD = aDoc[6]
						_cLogInt+="Encontrado grupo de aprovador na tabela SAL" + xFilial("SAL")+aDoc[6] +_cCRLF
						dbSelectArea("SCR")
						dbSetOrder(2)
						DbGoTop()
						_cLogInt+="VALIDANDO SE RGISTRO JA EXISTE NA SCR: " + (xFilial("SCR")+PadR(aDoc[2],TamSX3("CR_TIPO")[1])+ PadR(ALLTRIM(aDoc[1]),TamSX3("CR_NUM")[1]) + PadR(ALLTRIM(Q_SAL->AL_USER),TamSX3("CR_USER")[1]))  +_cCRLF
						//CR_FILIAL+CR_TIPO+CR_NUM+CR_USER
						If dbSeek(xFilial("SCR")+PadR(aDoc[2],TamSX3("CR_TIPO")[1])+ PadR(ALLTRIM(aDoc[1]),TamSX3("CR_NUM")[1]) + PadR(ALLTRIM(Q_SAL->AL_USER),TamSX3("CR_USER")[1]))
							_cLogInt+="REGISTRO JA EXISTE "+  _cCRLF
						ELSE
							_cLogInt+="REGISTRO NÃO EXISTE  "+  _cCRLF
							BEGIN TRANSACTION

								cQuery :="INSERT INTO SCR010"
								cQuery+="([CR_FILIAL]"
								cQuery+=   ",[CR_NUM]"
								cQuery+=",[CR_TIPO]"
								cQuery+=",[CR_USER]"
								cQuery+= ",[CR_APROV]"
								cQuery+=",[CR_GRUPO]"
								cQuery+=",[CR_ITGRP]"
								cQuery+=",[CR_NIVEL]"
								cQuery+=",[CR_STATUS]"
								cQuery+=",[CR_EMISSAO]"
								cQuery+=",[CR_TOTAL]"
								cQuery+=",[CR_DATALIB]"
								cQuery+=",[CR_OBS]"
								cQuery+=",[CR_USERLIB]"
								cQuery+=",[CR_LIBAPRO]"
								cQuery+= ",[CR_VALLIB]"
								cQuery+=",[CR_TIPOLIM]"
								cQuery+=",[CR_WF]"
								cQuery+=",[CR_MOEDA]"
								cQuery+=",[CR_TXMOEDA]"
								cQuery+= ",[CR_USERORI]"
								cQuery+=",[CR_APRORI]"
								cQuery+=",[CR_FLUIG]"
								cQuery+=",[CR_PRAZO]"
								cQuery+=",[CR_AVISO]"
								cQuery+=",[CR_ULTAVIS]"
								cQuery+=",[CR_ESCALON]"
								cQuery+=",[CR_ESCALSP]"
								cQuery+=",[CR_SCHED]
								cQuery+=",[R_E_C_N_O_])"
								//--------
								cQuery+="SELECT TOP 1  [CR_FILIAL]"
								cQuery+=   ",[CR_NUM]"
								cQuery+=",[CR_TIPO]"
								cQuery+=",'" + Q_SAL->AL_USER + "'"
								cQuery+= ",'" + Q_SAL->AL_APROV + "'"
								cQuery+=",[CR_GRUPO]"
								cQuery+=",[CR_ITGRP]"
								cQuery+=",'" + Q_SAL->AL_NIVEL + "'"
								cQuery+=",[CR_STATUS]"
								cQuery+=",[CR_EMISSAO]"
								cQuery+=",[CR_TOTAL]"
								cQuery+=",[CR_DATALIB]"
								cQuery+=",[CR_OBS]"
								cQuery+=",[CR_USERLIB]"
								cQuery+=",[CR_LIBAPRO]"
								cQuery+= ",[CR_VALLIB]"
								cQuery+=",[CR_TIPOLIM]"
								cQuery+=",[CR_WF]"
								cQuery+=",[CR_MOEDA]"
								cQuery+=",[CR_TXMOEDA]"
								cQuery+= ",[CR_USERORI]"
								cQuery+=",[CR_APRORI]"
								cQuery+=",[CR_FLUIG]"
								cQuery+=",[CR_PRAZO]"
								cQuery+=",[CR_AVISO]"
								cQuery+=",[CR_ULTAVIS]"
								cQuery+=",[CR_ESCALON]"
								cQuery+=",[CR_ESCALSP]"
								cQuery+=",[CR_SCHED]"
								cQuery+=",(SELECT max(R_E_C_N_O_)  +1   FROM SCR010) "
								cQuery+=" FROM [SCR010] WHERE [CR_NUM]='"+ aDoc[1] + "' AND CR_GRUPO='" + Q_SAL->AL_COD + "'"
								TCSQLExec (cQuery)
								_cLogInt+="QUERY EXECUTADA "+  _cCRLF
								_cLogInt+=cQuery+  _cCRLF
								_cLogInt+= _cCRLF
							END TRANSACTION
						ENDIF
					ENDIF
					Q_SAL-> (dbSkip())
				ENDDO
				Q_SAL->(DbCloseArea())

				Q_SC7-> (dbSkip())
			ENDDO
			Q_SC7->(DbCloseArea())

	EndIf
	_cLogInt+="******************************************************************************"
	_cLogInt+="*                               FIM                                        *"
	_cLogInt+="******************************************************************************"
	Memowrite(cDir +  AllTrim(DtoS(Date())) +"_" + StrTran(SubStr(Time(),1,5),':','') + "_" + "MTALCDOC" + ".txt", _cLogInt)
Return

