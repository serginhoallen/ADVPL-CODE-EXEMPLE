#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'topconn.ch'
#include 'parmtype.ch'
#DEFINE cUrl1 "api/latest/worklog/updated?since="          // Lista WorklogID´1   Retorna Array com lista
// Propria API do Plugin do TEMPO , lista até 1000 Id a partir de uma data.
#DEFINE cUrl2 "tempo-timesheets/4/worklogs/%IDWORKLOG%"    //  ex: worklogs/659040  + o numero do WORKLOGID
// Propria API do Plugin do TEMPO - Consulta ID
#DEFINE cUrl3 "intenso/ad/1.0/public/connection/AWS_LDAP/user/%VARIAVELNOME%/field/employeeNumber"
#DEFINE cUrl4 "api/2/issue/%IDISSUE%/worklog/%IDWORKLOG%"
// Propria API do Plugin do TEMPO - Consulta ID
// Maioria dos dados necessários para tabela SZ2.
#DEFINE cUrl5 "tempo-accounts/1/account/key/%AccountKey%"    //  Lista das Contas (Clientes)
#DEFINE cUrl6 "tempo-timesheets/4/worklogs/search"   // Lista WorkLog por data de Criação.
// Definições de Tipos de mensagem

User Function LF2CSV
	Local cPerg := PadR( "JAPI01", 10 )
	Local nOpcA		:= 0
	local nX := 0
	Private cCadastro	:= 'Leitura WorkLog'
	Private  dDataIni,dDataFim,lEnd
	Private oTable := Nil
	Private cTrabSZ2
	Private aStruct	:= SZ2->(DbStruct())
	Private aFields := {}
	aAdd(aFields, {'Z2_INTEGRA','C',3,0}) 	// Está Integrado ?
	aAdd(aFields, {'Z2_EMPRE','C',2,0}) 	// Grupo de Empresa
	aAdd(aFields, {'Z2_PROBLEM','C',150,0}) // Problema/Motivo da Não Integrção
	For nX := 1 To Len(aStruct)
		aAdd(aFields,{aStruct[nX][1], aStruct[nX][2], aStruct[nX][3], aStruct[nX][4]} )
	Next nX
	aStruct:=aFields

	u_MyPutSx1( cPerg ,{"01","Data Inicla WorkLog   ? " ,"Data inicio            ? ","Start Date            ? "  ,"mv_ch1","D", 8,0,"G","   " ,"mv_par01"})
	u_MyPutSx1( cPerg ,{"02","Data Final  WorkLog   ? " ,"Data finale            ? ","End  Date            ? "  ,"mv_ch2","D", 8,0,"G","   " ,"mv_par02"})
	Pergunte(cPerg,.F.)
	FormBatch( cCadastro, {'Esta rotina tem por objetivo consumir API do JIRA/TEMPO/AD.',;
		'Deve ser informada a Data inicial de leitura:',;
		'Ex.: 01/11/21' }, ;
		{{ 5, .T., {|o| Pergunte( cPerg, .t. ) }}, ;
		{ 1, .T., {|o| nOpcA:=1, o:oWnd:End() }}, ;
		{ 2, .T., {|o| o:oWnd:End() }}} )
	If ( nOpcA == 1 )
		dDataIni		:= mv_par01
		dDataFim:=mv_par02
		if  Empty( dDataIni )
			MsgStop( 'Informe  a data inicial !', cCadastro )
			Return
		EndIf
		If oTable <> Nil
			oTable:Delete()
			oTable := Nil
		Endif
		oTable := FWTemporaryTable():New()
		oTable:SetFields(aFields)
		oTable:AddIndex("01", {"Z2_WORKLOG"} )
		oTable:Create()
		cTrabSZ2 := oTable:GetAlias()
		aRetIt:={}
		// Processa( {|lEnd| aRetIt := ApiJira(dDataIni,dDataFim,@lEnd) }, cCadastro, 'Processando JIra Monitor ...' )
		MsAguarde({|lEnd| ApiJira(dDataIni,dDataFim,@lEnd) }, "Aguarde...", "Processando Registros...")

		WLBROW(aStruct)
		If oTable <> Nil
			oTable:Delete()
			oTable := Nil
		Endif
	EndIf
return

Static Function WLBROW(aStruct)
	Local nX
	local ACOLUMNS := {}
	dbSelectArea( cTrabSZ2 )
	(cTrabSZ2)->(DbGoTop())
	aColumns := {}
	aFilter  := {}
	For nX := 1 To Len(aStruct)
		//Columns
		If	alltrim(aStruct[nX][1]) $'Z2_INTEGRA|Z2_EMPRE|Z2_WORKLOG|Z2_PROBLEM|Z2_EC10|Z2_USERID|Z2_ROLE'
			if "Z2_PROBLEM"$aStruct[nX][1]
				cTitulo := "Problemas"
				cPicU	:= "@!"
			elseif "Z2_EMPRE"$aStruct[nX][1]
				cTitulo := "Empresa"
				cPicU	:= '@!'
			elseif "Z2_INTEGRA"$aStruct[nX][1]
				cTitulo := "INTEGRADO?"
				cPicU	:= '@!'
			else
				cTitulo := RetTitle(aStruct[nX][1])
				cPicU	:= PesqPict("SZ2",aStruct[nX][1])
			endif
//              Aadd(aColumns, {&("cTitulo" ),;
//                      &("'aStruct[" + cvaltochar(nX) + "][1]'") ,;
//                      &("'"+cPicU+"'" ) ,;
//                      &("'aStruct[" + cvaltochar(nX) + "][3]'"),;
//                      &("'aStruct[" + cvaltochar(nX) + "][4]'"),;   
//                      &("'aStruct[" + cvaltochar(nX) + "][2]'"),;
//                      ".T."})     

			AAdd(aColumns,FWBrwColumn():New())
			aColumns[Len(aColumns)]:SetData( &("{||"+aStruct[nX][1]+"}") )
			aColumns[Len(aColumns)]:SetTitle(cTitulo)
			aColumns[Len(aColumns)]:SetSize(aStruct[nX][3])
			aColumns[Len(aColumns)]:SetDecimal(aStruct[nX][4])
			aColumns[Len(aColumns)]:SetPicture(cPicU)
			aColumns[Len(aColumns)]:SetID(aStruct[nX][1] )
			//Filters
			//	aAdd(aFilter, {aStruct[nX][1],cTitulo, aStruct[nX][2], aStruct[nX][3], aStruct[nX][4], cPicU} )
		endif
	Next nX





	//oDlg = TDialog():New(0, 0, 600, 800,,,,,,,,,,.T.)
	//DEFINE MSDIALOG oDlg FROM 0,0 TO oMainWnd:nClientHeight - 70, oMainWnd:nClientWidth - 10 OF oMainWnd PIXEL TITLE "Monitor / Comparador - WorkLogs "

	oBrowse := FWMBrowse():New()
	dbSelectArea( cTrabSZ2 )
	oBrowse:SetTemporary(.T.) //Using Temporary Table
	oBrowse:SetAlias(cTrabSZ2) //Temporary Table Alias
//    oBrowse:SetFields(aColumns)
	oBrowse:AddLegend( "Alltrim(Z2_INTEGRA) == 'SIM'", "GREEN", "Integrado")
	oBrowse:AddLegend( "Alltrim(Z2_INTEGRA) == 'NAO'", "RED", "Somente Jira")
	oBrowse:SetColumns(aColumns)

	oBrowse:SetOnlyFields({'Z2_INTEGRA','Z2_EMPRE','Z2_WORKLOG','Z2_PROBLEM','Z2_EC10','Z2_USERID','Z2_ROLE'})


	oBrowse:setMenuDef('WLBROW')


	//oBrowse:SetUseFilter(.T.) //Using Filter
	//oBrowse:OptionReport(.F.) //Disable Report Print
	// oBrowse:SetOwner()
	oBrowse:SetDescription('Jira2eCore')
	//oBrowse:SetFieldFilter(aFilter) //Set Filters
	//oBrowse:SetFields(aColumns)
	oBrowse:DisableDetails()
	oBrowse:ForceQuitButton()

	oBrowse:Activate()

	//ACTIVATE MSDIALOG oDlg CENTERED

	If oTable <> Nil
		oTable:Delete()
		oTable := Nil
	Endif
Return

static Function ApiJira(dDataIni,dDataFim,lEnd)
	Local cWkLgList:=''
	Local lRet := .T.
	Local kk
	Local lWLcontinua:=.T.
	Local oIssue
	Local cIssue
	Local lenJson
	Local cGerame
	Local oGerame
	Local cCatCod
	Local oProdu
	Local cProdu
	Local cProduto
	Local ixi
	Local cWorklogId:=''
	Local cIssueId  :=''
	Local cUserId   :=''
	Local nDis :=1
	Local aJsonRET:={}
	default dDataIni := ctod('01/11/2021')
	private aJiraDePa :=  {}
	private cListaSem := ''
	dDtaTmp:=dDataIni
	nDis:=dDataFim-dDataIni
	if nDis<=0
		nDis:=1
	endif
	aJsonRET:={}
	While dDtaTmp<=dDataFim
		conout("##AMonitor Jira - Lendo dia  " + dtoc(dDtaTmp))


		cDtaFin:=dtos(dDtaTmp)
		cDtaFin:=left(cDtaFin,4)+'-'+substr(cDtaFin,5,2)+'-'+right(cDtaFin,2)
		xHora:=SubHoras(time(),'01:00:00')
		xdec:=((xhora-int(xHora))*100)
		xHora:=strzero(int(xHora),2)+":"+strzero(xdec,2)+":00"
		cMilSeg:=FWTimeStamp(4,dDataIni,xHora)+'000'
		cUrl1a := cUrl1+cMilSeg
	/* CONSULTA   cUrl1 'api/latest/worklog/updated?since=' + cMilSeg  */ 
		// conout("##APILEEFJIRA - UPDATE SCHEDULE LENDO URL " +cNextPg+" ##### ")
		//aWkLgList:=U_e_Rest(cUrl1a)
		aWkLgList:=U_e_Rest(cUrl6,'{"from":"'+cDtaFin+'","to":"'+cDtaFin+'"}',"POST")
		cWkLgList:=aWkLgList[1,1]
		oWLJson := JsonObject():New()
		cError:= oWLJson:FromJson(cWkLgList)
		IF !Empty(cError)
			conout("##APILEEFJIRA - REST - GET - cWkLgList  ## Erro  =  "+cError)
			ConErr(cError)
			FreeObj(oWLJson)
			lRet := .F.
		else
			lenJson := len(oWLJson)
			if lenJson > 0

				aJsonID:={}
				for ixi := 1 to lenJson
					cWorklogId:=alltrim(cValtoChar(oWLJson[ixi]['originId']))
					dWorklogId:=cValtoChar(iif(Valtype(oWLJson[ixi]['dateUpdated'])<>'U',oWLJson[ixi]['dateUpdated'],0))
					dWorklogId:=stod(strtran(left(dWorklogId,10),'-',''))
					conout("Monitor Jira - No dia " + dtoc(dDtaTmp) + " lendo " + ALLTRIM(CVALTOCHAR( IXI )) +"/"+alltrim(CVALTOCHAR( lenJson ))  + ") id("+cWorklogId+") Updt("+dtoc(dWorklogId)+")" )
					if dWorklogId < (date()-31 )
						loop
					endif
					nRecSZ2:= 0
					cQry := "SELECT R_E_C_N_O_ RECSZ2, SZ21.Z2_DATA ,'01' EMPRESA "
					cQry += "FROM  SZ2010 SZ21 (NOLOCK) "
					cQry += " WHERE SZ21.Z2_WORKLOG = '"+cWorklogId+"' AND SZ21.D_E_L_E_T_<>'*'"
					cQry += "Union "
					cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ22.Z2_DATA,'02' EMPRESA "
					cQry += "FROM  SZ2020 SZ22 (NOLOCK) "
					cQry += " WHERE SZ22.Z2_WORKLOG = '"+cWorklogId+"' AND SZ22.D_E_L_E_T_<>'*'"
					cQry += "Union "
					cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ25.Z2_DATA,'05' EMPRESA "
					cQry += "FROM  SZ2050 SZ25 (NOLOCK) "
					cQry += " WHERE SZ25.Z2_WORKLOG = '"+cWorklogId+"' AND SZ25.D_E_L_E_T_<>'*'"
					If Select("TMP") <> 0
						DBSelectArea("TMP")
						TMP->( DBCloseArea() )
					EndIf
					TCQUERY cQry NEW ALIAS "TMP"
					dbSelectArea("TMP")
					nRecSZ2:= TMP->RECSZ2
					if nRecSZ2 == 0
						//aadd(aJsonID,{cWorklogId,IXI,TMP->EMPRESA,iif(nRecSZ2>0,.T.,.F.),''})
						//              #1       #2        #3                #4          #5
						MsProcTxt("("+dtoc(dDtaTmp)+") Qry2SZ2  ID  " + cValToChar(cWorklogId) + " ("+cValToChar(IXI) +" de " + cValToChar(lenJson) + ")")
						dbSelectArea( cTrabSZ2 )
						RecLock(cTrabSZ2,.T.)
						//	aadd(aJsonID,{cWorklogId,IXI,TMP->EMPRESA,iif(nRecSZ2>0,.T.,.F.),''})
						(cTrabSZ2)->Z2_WORKLOG:=cWorklogId
						(cTrabSZ2)->Z2_EMPRE:=TMP->EMPRESA
						(cTrabSZ2)->Z2_INTEGRA:=iif(nRecSZ2>0,"SIM","NAO")
//					(cTrabSZ2)->Z2_FILIAL:=xFilial()
						MSUNLOCK()
					endif
					TMP->( dbCloseArea() )
				Next IXI
				IF ISblind()
					conout("Irá listar aJsonID com -> "+cvaltochar(len(aJsonID))+" de "+cvaltochar(lenJson))
					for ixi := 1 to lenJson
						cListaSem:=''
						lWLcontinua:=.T.
						cWorklogId:=alltrim(cValtoChar(oWLJson[ixi]['originId']))
						dbSelectArea( cTrabSZ2 )
						DbSetorder(1)
						if !((cTrabSZ2)->(DbSeek(cWorklogId)))
							loop
						endif

						MsProcTxt("("+dtoc(dDtaTmp)+")Leitura do WorkLog ID  " + cValToChar(cWorklogId) + " ("+cValToChar(IXI) +" de " + cValToChar(lenJson) + ")")
						if val(cWorklogId) > 0
							if !(oWLJson[ixi]:HasProperty("attributes"))
								cListaSem := " Falta Attributes(IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)

								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
									endif
									MSUNLOCK()
								endif
								loop
							endif
							if !(oWLJson[ixi]:HasProperty("issue"))
								cListaSem := " Falta Issue(IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
									endif
									MSUNLOCK()
								endif
								loop
							endif
							jattri:= oWLJson[ixi]['attributes']
							jissue:= oWLJson[ixi]['issue']
							if !(jissue:HasProperty('id'))
								cListaSem := " Falta [issue][id](IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
									endif
									MSUNLOCK()
								endif
								loop
							else
								cIssueId  :=cValtochar(oWLJson[ixi]['issue']['id'])
							endif
							if !(jissue:HasProperty('accountKey'))
								cListaSem := " Falta [issue][accountKey](IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
									endif
									MSUNLOCK()
								endif
								loop
							else
								cAccKey   :=cValtochar(oWLJson[ixi]['issue']['accountKey'])
							endif
							if !(jattri:HasProperty('_OnCall_'))
								cListaSem := " Falta  [attributes][_OnCall_] (IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
										MSUNLOCK()
									endif
								endif
								loop
							else
								cOnCall   :=lower(cValtochar(oWLJson[ixi]['attributes']['_OnCall_']['value']))
							endif
							if !(jattri:HasProperty('_Role_'))
								cListaSem := " Falta  [attributes][_Role_] (IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
										MSUNLOCK()
									endif
								endif
								loop
							else
								cOnRole   :=lower(cValtochar(oWLJson[ixi]['attributes']['_Role_']['value']))
							endif
							if !(oWLJson[ixi]:HasProperty('started'))
								cListaSem := " Falta  [started] (IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
										MSUNLOCK()
									endif
								endif
								loop
							else
								cDataIni  :=left(cValtochar(oWLJson[ixi]['started']),10)
							endif
							if !(oWLJson[ixi]:HasProperty('billableSeconds'))
								cListaSem := " Falta  [billableSeconds] (IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
										MSUNLOCK()
									endif
								endif
								loop
							else
								cTempoBil :=strzero(((oWLJson[ixi]['billableSeconds']/60)/60),5,2)
							endif
							if !(oWLJson[ixi]:HasProperty('timeSpentSeconds'))
								cListaSem := " Falta  [timeSpentSeconds] (IT Team) "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
										MSUNLOCK()
									endif
								endif
								loop
							else
								cTempoSpt :=strzero(((oWLJson[ixi]['timeSpentSeconds']/60)/60),5,2)
							endif
							cListaSem := ''
							cCliente  :=left(cAccKey,6)
							dbSelectArea( cTrabSZ2 )
							(cTrabSZ2)->(DbSetorder(1))
							if (cTrabSZ2)->(DbSeek(cWorklogId))
								if RecLock(cTrabSZ2,.F.)
									(cTrabSZ2)->Z2_EC10:=cAccKey
									(cTrabSZ2)->Z2_CLIENTE:=cCliente
									(cTrabSZ2)->Z2_DATA:=stod(strtran(cDataIni,'-',''))
									(cTrabSZ2)->Z2_ROLE:=upper(cOnRole)
									(cTrabSZ2)->Z2_HORAS:=val(cTempoBil)
									(cTrabSZ2)->Z2_ONCALL:=iif(cOnCall=='false','2','1')
									(cTrabSZ2)->Z2_GERAME:=iif(cGerame=='false','2','1')
									(cTrabSZ2)->Z2_CATCODE:=iif(cCatCod=='false','2','1')
									(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
									MSUNLOCK()
								endif
							endif
							cCliente  :=left(cAccKey,6)
							cCodEmp:=''
							cCodFil:=''
							aQryAcId:= U_QryAcID(cAccKey,cDataIni)
							cQry    := aQryAcId[1]
							cCodEmp	:= aQryAcId[2]
							cCodFil	:= aQryAcId[3]
							if !Empty(cCodEmp)
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_EMPRE:=cCodEmp
										MSUNLOCK()
									endif
								endif
								conout("WorkLog ID " + cWorklogId + " na lista para ser adicionado na Empresa "+ cCodEmp + " Filial "+cCodFil)
								cURLWL:=strtran(cUrl5 ,'%AccountKey%',cAccKey)
								aWkLgList:= U_e_Rest(cURLWL)
								cGeratxt:=aWkLgList[1,1]
								oGerame := JsonObject():New()
								aResult:={}
								cError:=U_DoPArser(oGerame,cGeratxt,@aResult)
								if Empty(cError)
									if aScan(aResult,"['category']['categorytype']['name']")<>0
										//if (type("oGerame['category']['categorytype']['name']") <> 'U')
										if Valtype(oGerame['category']['categorytype']['name']) <> 'U'
											cGerame:=iif(upper(oGerame['category']['categorytype']['name'])='BILLABLE','true','false')
											cCatCod:=iif(oGerame['category']['key']$('0110#0310'),'true','false')
											if upper(cGerame) == "FALSE"  .and. upper(oGerame['category']['categorytype']['name']) == ("INTERNO" .or. "INTERNAL")
												cCatCod:=oGerame['category']['key']
											endif
										else
											cListaSem := "  AccountID "+cAccKey+ " Não encontrado "
											dbSelectArea( cTrabSZ2 )
											DbSetorder(1)
											if (cTrabSZ2)->(DbSeek(cWorklogId))
												if RecLock(cTrabSZ2,.F.)
													(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
												endif
												MSUNLOCK()
											endif
											lWLcontinua:=.F.
											cGerame:='false'
											cCatCod:='false'
										endif
									else
										cListaSem := "  AccountID "+cAccKey+ " Json ERRO -(IT TEAM) "
										dbSelectArea( cTrabSZ2 )
										DbSetorder(1)
										if (cTrabSZ2)->(DbSeek(cWorklogId))
											if RecLock(cTrabSZ2,.F.)
												(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
											endif
											MSUNLOCK()

										endif
										lWLcontinua:=.F.
										cGerame:='false'
										cCatCod:='false'
									endif
								else
									cListaSem := "  AccountID "+cAccKey+ " Json ERRO -(IT TEAM) URL-> "+cURLWL
									dbSelectArea( cTrabSZ2 )
									DbSetorder(1)
									if (cTrabSZ2)->(DbSeek(cWorklogId))
										if RecLock(cTrabSZ2,.F.)
											(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
										endif
										MSUNLOCK()
									endif
									lWLcontinua:=.F.
									cGerame:='false'
									cCatCod:='false'
								endif
								if cCatCod = '0000'    // 0000 = interno.  empresa 01 , filial 0101
									cCodEmp:='01'
									cCodFil:='0101'
								endif
								FreeObj(oGerame)
								if lWLcontinua
									cURLWL:=strtran(cUrl4 ,'%IDWORKLOG%',cWorklogId)
									cURLWL:=strtran(cURLWL ,'%IDISSUE%',cIssueId)
									aWkLgList:=U_e_Rest(cURLWL)
									cIssue:=aWkLgList[1,1]
									if !("errorMessages"$cIssue)
										oIssue := JsonObject():New()
										cError:= oIssue:FromJson(cIssue)
										if Empty(cError)
											cUserId:=oIssue['author']['name']
											for kk:=1 to len(aJiraDePa)
												if aJiraDePa[kk,1] == alltrim(cUserId)
													cUserId := aJiraDePa[kk,2]
													exit
												endif
											Next

										else
											cUserId:=''
										endif
										FreeObj(oIssue)
										if !(cUserId == '')   //CatCod == 'true'
											cURLWL:=strtran(cUrl3 ,'%VARIAVELNOME%',cUserId)   // consulta do worklogid
											aWkLgList:=U_e_Rest(cURLWL)
											cProduto :=aWkLgList[1,1]
											oProdu := JsonObject():New()
											cError:= oProdu:FromJson(cProduto)
											if Empty(cError)
												cProdu:=oProdu['employeeNumber']
											else
												cProdu:=''
											endif
											FreeObj(oProdu)
										else
											cProdu:= cOnRole
										endif
									else
										cListaSem := "  ,IssueID "+cIssueId+", AccountID "+cAccKey+ " (IT TEAM) ERRO JsonRetorno:  " + cIssue +" "
										dbSelectArea( cTrabSZ2 )
										DbSetorder(1)
										if (cTrabSZ2)->(DbSeek(cWorklogId))
											if RecLock(cTrabSZ2,.F.)
												(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
											endif
											MSUNLOCK()
										endif
									endif
								endif
							else
								cListaSem += " ,IssueID "+cIssueId+", AccountID "+cAccKey+ " não existe contrato válido no Protheus "
								dbSelectArea( cTrabSZ2 )
								DbSetorder(1)
								if (cTrabSZ2)->(DbSeek(cWorklogId))
									if RecLock(cTrabSZ2,.F.)
										(cTrabSZ2)->Z2_PROBLEM := alltrim((cTrabSZ2)->Z2_PROBLEM) +  cListaSem
									endif
									MSUNLOCK()
								endif
							endif
						endif
					Next
				ENDIF
				FreeObj(oWLJson)
			endif
		endif
		// dDtaTmp:=dDataFim
		dDtaTmp++
	enddo
Return()








//  User Function ACC00004()
//  
//  Local aArea   := GetArea()
//  Local oBrowse
//  Local aColCnx := AddFields()
//      oBrowse := FWMBrowse():New()
//      DBSelectArea(cTrabSZ2)   
//  	(cTrabSZ2)->(DBGoTop()) 
//  	oBrowse:SetAlias(cTrabSZ2)
//      oBrowse:setMenuDef('ACC00004')    
//  	oBrowse:SetOnlyFields({'Z2_WORKLOG','Z2_PROBLEM','Z2_EMPRE','Z2_EC10','Z2_USERID','Z2_INTEGRA'})
//  	oBrowse:AddLegend( "Alltrim(Z2_INTEGRA) == 'SIM'", "GREEN", "Integrado")
//  	oBrowse:AddLegend( "Alltrim(Z2_INTEGRA) == 'NAO'", "RED", "Somente Jira")    
//  	oBrowse:SetDescription('Monitor / Comparador WorkLog Jira - > Protheus(e-Core)')
//  	oBrowse:DisableDetails()
//      oBrowse:ForceQuitButton()
//  
//  	//oBrowse:ColumnsFields(aColumns)
//  	
//       RestArea(aArea)
//  return oBrowse
//  


// #include 'protheus.ch'
// #include 'fwmvcdef.ch'
// 
// /*/{Protheus.doc} ACC00004
//     Tela de log de integração
//     @type User Function
//     @author Fernando Oliveira Feres
//     @since 22/10/2020
//     @version 1.0
//     @param param, param_type, param_descr
//     @return return, return_type, return_description
//     @example
//     (examples)
//     @see (links_or_references)
//     /*/
// User Function ACC00004()
// 
// Local aArea   := GetArea()
// Local oBrowse
// Local aColCnx := AddFields()
//     
//     DBSelectArea("ZKV")
//     ZKV->(DBSetIndex(RetSqlName("ZKV")+"2"))
//     ZKV->(DBSetOrder(2))
//     OrdDescend(2,RetSqlName("ZKV")+"2" , .T.)
//     ZKV->(DBGoTop())
// 
//     oBrowse := FWMBrowse():New()
//     DBSelectArea("ZKV")    
// 
//     oBrowse:SetAlias("ZKV")
//     oBrowse:SetFields(aColCnx)
//     oBrowse:setMenuDef('ACC00004')    
// 
//     oBrowse:SetOnlyFields({'ZKV_ID','ZKV_LAYOUT','ZKV_ETAPA','ZKV_DATAIN','ZKV_HORAIN','ZKV_HRINI2','ZKV_HRINI3','ZKV_HRINI4','ZKV_HRINI5','ZKV_NUMPAR'})
// 
//     oBrowse:AddLegend("ZKV_ETAPA == '1'", "BLUE", "Requisitando")
//     oBrowse:AddLegend("ZKV_ETAPA == '2'", "ORANGE","Preparando dados")
//     oBrowse:AddLegend("ZKV_ETAPA == '3'", "PINK", "Enviando")
//     oBrowse:AddLegend("ZKV_ETAPA == '4'", "YELLOW", "Processando")
//     oBrowse:AddLegend("ZKV_ETAPA == '5'", "GREEN", "Concluído")
//     
// 	oBrowse:SetDescription('Log de Integracao')
// 	oBrowse:DisableDetails()
//     oBrowse:ForceQuitButton()
// 
//    // oBrowse:Activate()
// 
//      RestArea(aArea)
// return oBrowse
// 
// Static Function AddFields()
// 
//     Local aColumns 	:= {}
//     Local cDic      := "SX3"
//     Local cAliasTmp := "SX3TST"
//     Local cFiltro   := ""
// 
//     cFiltro := "X3_CAMPO == 'ZKV_ID'     .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_LAYOUT' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_ETAPA'  .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_DATAIN' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HORAIN' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI2' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI3' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI4' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_HRINI5' .OR." 
//     cFiltro += "X3_CAMPO == 'ZKV_NUMPAR' "
// 
//     cAliasTmp := "SX3TST"
//     
//     OpenSXs(NIL, NIL, NIL, NIL, NIL, cAliasTmp, cDic, NIL, .F.)
//     (cAliasTmp)->(DbSetFilter({|| &(cFiltro)}, cFiltro))
//     (cAliasTmp)->(DbGoTop())
//     
//     While ! (cAliasTmp)->(Eof())
//         If X3Uso( &("(cAliasTmp)->X3_USADO")) .And. cNivel >= &("(cAliasTmp)->X3_NIVEL")
//         
//             Aadd(aColumns, {&("(cAliasTmp)->X3_TITULO"),;
//                     &("(cAliasTmp)->X3_CAMPO"),;
//                     &("(cAliasTmp)->X3_PICTURE"),;
//                     &("(cAliasTmp)->X3_TAMANHO"),;
//                     &("(cAliasTmp)->X3_DECIMAL"),;   
//                     &("(cAliasTmp)->X3_TIPO"),;
//                     ".T."})     
//                                         
//         EndIf        
//         
//         (cAliasTmp)->(dbSkip())
//     EndDo
// 
// Return(aColumns)
