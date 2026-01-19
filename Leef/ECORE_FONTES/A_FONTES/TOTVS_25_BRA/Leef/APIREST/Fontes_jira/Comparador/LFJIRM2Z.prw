#INCLUDE "TOTVS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'parmtype.ch'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FILEIO.CH'



User Function LFJIRM2Z()
	Local aArea		    := GetArea()
	Local aCoors := FWGetDialogSize( oMainWnd )
	Private cQry as string
	Private oDlg       as object
	Private nTamM2X		:= TamSX3("M2Z_IDWORK")[1]
	Private oBrwM2Z
	Private cJiraEP 	:= U_GETUENDP(.F.)  // Funcao U_GETUENDP econtra-se no fonte LEEFJTKN.PRW  (Leef Token Jira Software)
	Private aRotina := MenuDef()
	Private cCadastro := "Comparador Jira x Protheus"
	Private aEstMdl   := {}
	Private aCamGrid  := {}
	Private cCampoZ2  := ''
	Private  dDataDe  := FirstDate(Date())
	Private  dDataAt  := LastDate(Date())

	Private cUrl1 := "tempo-timesheets/4/worklogs/%IDWORKLOG%"
	Private cUrl6 := "tempo-timesheets/4/worklogs/search"
	Private cUrl7 := "api/2/worklog/deleted?since="
	Private cUrl8 := "api/2/user?"
	Private cUrl3 := "intenso/ad/1.0/public/connection/AWS_LDAP/user/%VARIAVELNOME%/field/employeeNumber"


	Private MT_ISUCCES := "FWSKIN_SUCCES_ICO.PNG" // icone Default Sucesso
	Private MT_IALERT  := "FWSKIN_ALERT_ICO.PNG"  // icone Default Alerta
	Private MT_IERROR  := "FWSKIN_ERROR_ICO.PNG"  // icone Default Erro
	Private MT_IINFO   := "FWSKIN_INFO_ICO.PNG"   // icone Default Informacao

	Private nCNB	:= 01
	Private nSZ3	:= 02
	Private nSB1	:= 03

	Private nCC			:=01
	Private nCLASSE		:=02
	Private nITEM		:=03
	Private nEC05		:=04
	Private nEC06		:=05
	Private nEC07		:=06
	Private nEC08		:=07
	Private nEC09		:=08
	Private nCLORCDB	:= 09
	Private nCLORCCR	:= 10
	Private nOPERD		:=12
	Private nOPERC  	:= 11
	Private nUNIDORC	:= 13
	Private nProMed 	:= 14
	Private nPlani  	:= 15
	Private LEEF001 := ''
	Private LEEF002 := ''
	Private LEEF003 := ''
	Private LEEF004 := ''

if __LANGUAGE=='SPANISH'	
		LEEF001 := "Integre solo este Worklog o todos los desde la misma Cuenta(NO)? ->"
		LEEF002 := "Atencion"
		LEEF003 := "Integrando"
		LEEF004 := "Inicio del proceso"
	else
		if __LANGUAGE== 'ENGLISH'
			LEEF001 :=  "Integrate only this Worklog(YES) or all from the same Account(NO)? ->"
			LEEF002 :=  "Attention"
			LEEF003 :=  "Integrating"
			LEEF004 :=  "Start of the process"
		else
			LEEF001 :=  "Integrar somente este Worklog(Sim) ou todos da mesma Account(Nao)? -> "
			LEEF002 :=  "Atencao"
			LEEF003 :=  "Integrando"
			LEEF004 :=  "Inicio do Processo"
		endif
	endif


	SETFUNNAME("LFJIRM2Z")
	dbSelectArea("M2X")
	If Select("M2X") == 0
		ChkFile("M2X",.F.,"M2X")
	Else
		dbSelectArea("M2X")
	EndIf
	dbSelectArea("M2Z")
	If Select("M2Z") == 0
		ChkFile("M2Z",.F.,"M2Z")
	Else
		dbSelectArea("M2Z")
	EndIf
	//cRporele:=GetRPORelease()
	oDlg := MSDialog():New(aCoors[1],aCoors[2],aCoors[3],aCoors[4],"Comparador(Jira x M2Z Monitor)",,,,nOr(WS_VISIBLE,WS_POPUP),CLR_BLACK,CLR_WHITE,,,.T.,,,,)
	oBrwM2Z:=FWMBrowse():New()
	oBrwM2Z:SetOwner( oDlg )
	oBrwM2Z:SetAlias('M2Z')
	oBrwM2Z:AddLegend( "Alltrim(M2Z_INTEGR) == 'SIM' .AND. (!(Empty(Alltrim(M2Z_MEDICA))) .or. !(Empty(Alltrim(M2Z_PEDIDO)))) .and.  ('<ID.DEL' $ M2Z_PROBLE )"	, "BR_CANCEL"		, "Id Excluido no JIra e com Medicao/PV")
	oBrwM2Z:AddLegend( "Alltrim(M2Z_INTEGR) == 'SIM' .AND. (!(Empty(Alltrim(M2Z_MEDICA))) .or. !(Empty(Alltrim(M2Z_PEDIDO))))"									, "BLUE"			, "Integrado WorkLog com Medicao/Pedido de Venda.")
	oBrwM2Z:AddLegend( "Alltrim(M2Z_INTEGR) == 'SIM' .AND. (M2Z_EC10 == M2Z_MASTER) .AND. (Empty(Alltrim(M2Z_PROBLE))) .AND. (Empty(Alltrim(M2Z_MEDICA))) "   	, "GREEN"			, "Integrado Billable, Sem Medicao")
	oBrwM2Z:AddLegend( "Alltrim(M2Z_INTEGR) == 'SIM' .AND. (!(M2Z_EC10 == M2Z_MASTER)) .AND. (Empty(Alltrim(M2Z_PROBLE))) "										, "BR_VERDE_ESCURO" , "Integrado Non Billable")
	oBrwM2Z:AddLegend( "Alltrim(M2Z_INTEGR) == 'NAO' .AND. !(Empty(Alltrim(M2Z_PROBLE))) .AND. (Empty(M2Z_EC10)) "												, "BR_PRETO"		, "Sem Account, Somente M2Z(MONJIRA).")
	oBrwM2Z:AddLegend( "Alltrim(M2Z_INTEGR) == 'NAO' .AND. !(Empty(Alltrim(M2Z_PROBLE))) .AND. (!(Empty(M2Z_EC10)))"											, "RED"				, "Com Account, com Problemas, verifique.")
	oBrwM2Z:AddLegend( "Alltrim(M2Z_INTEGR) == 'NAO' .AND. Empty(Alltrim(M2Z_PROBLE)) .AND. (!(Empty(M2Z_EC10)))"												, "YELLOW"			, "Pronto para Integracao")
	oBrwM2Z:AddLegend( "!(Empty(M2Z_USRUPDC))"																													, "BR_VIOLETA"		, "Com historico de alteracoes")
//	oBrwM2Z:SetTimer( {|| GoTulTip() }, 500 )
	//oBrwM2Z:setMenuDef('LFJIRM2Z')
	//oBrwM2Z:DisableReport()
	//oBrwM2Z:SetUseCaseFilter(.T.)
	//oBrwM2Z:SetUseFilter(.T.)
	//oBrwM2Z:SetDescription(cCadastro)
	//oBrwM2Z:ForceQuitButton()
	//SetKey(VK_F9, {|| BugFilter(@cFiltroBro,@oBrwM2Z) })
	//oBrwM2Z:bRClicked    := { |o,x,y| MenuPop(o,x,y) }
	oBrwM2Z:Activate()
	oBrwM2Z:oBrowse:bRClicked := { |o,x,y| MenuPop(o,x,y) }
	// oBrwM2Z:oBrowse:bGotFocus := {|| GoTulTip() }
// 	if !(valtype(oBrwM2Z:lUseDefaultColors) == 'U')
// 		oBrwM2Z:lUseDefaultColors := .F.
// 	endif
///	oBrwM2Z:oBrowse:SetBlkBackColor({|| IIf(!(Empty(M2Z->M2Z_UPDATE)) , CLR_HMAGENTA , Nil )})
//	oBrwM2Z:OBROWSE:BROWLEFTCLICK := {|| GoTulTip() }
	oBrwM2Z:OBROWSE:bLClicked := {|| GoTulTip() }
	ACTIVATE MSDIALOG oDlg CENTERED   // ON INIT EnchoiceBar(oDialog, bOk , bCancel)
	RestArea(aArea)
	//Set Key VK_F9 To
Return

Static Function MenuDef()
	Local aRotina := {}
	//Adicionando opcoes
	ADD OPTION aRotina TITLE 'Get ID.W.Log(Per Acnt/Period)'	ACTION 'U_GTJRDACC(1)'   		OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE 'Ids Updated'    					ACTION 'U_GetJrUpt()' OPERATION MODEL_OPERATION_VIEW ACCESS 0
	ADD OPTION aRotina TITLE 'Confere Jira x M2Z(Horas)'	    ACTION 'U_COMPJXM()' OPERATION MODEL_OPERATION_VIEW ACCESS 0
	ADD OPTION aRotina TITLE 'View Account'  					ACTION 'U_ViewZ3(M2Z->M2Z_EC10)' OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE 'Get ID.W.Log(PerW.L.ID)'		    ACTION 'U_GTJRID()'   		OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE 'Integrar Protheus' 				ACTION 'U_M2Z2SZ2()'  		OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE 'Ids Excluidos'    				ACTION 'U_VERIDDEL' OPERATION MODEL_OPERATION_VIEW ACCESS 0
	ADD OPTION aRotina TITLE 'Visualizar WorkLog Id'     		ACTION 'VIEWDEF.LFJIRM2Z' 	OPERATION MODEL_OPERATION_VIEW ACCESS 0
	ADD OPTION aRotina TITLE 'Update(SZ2->M2Z)' 				ACTION 'U_GTJRDACC(2)' 			OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE 'Check(SZ2->M2Z)'  				ACTION 'U_GTJRDACC(3)' 			OPERATION 4 ACCESS 0
Return(aRotina)


Static Function ModelDef()
	Local oModel	:= Nil
	Local oStJRMN	:= FWFormStruct(1, 'M2Z')
	oModel:=MPFormModel():New('LFJIRM2M')
	oModel:AddFields('M2ZMASTER',,oStJRMN)
	oModel:SetPrimaryKey({"M2Z_IDWORK"})
	oModel:SetDescription("Comparador JIRA x Protheus")

	//Adicionando totalizadores de campos
	bFormula:= {|oModel| Z3M2SUMH(oModel,1)}
	bForm02:= {|oModel| Z3M2SUMH(oModel,2)}
	bForm03:= {|oModel| Z3M2SUMH(oModel,3)}
	//oModel:AddCalc( 'M2ZTOTAIS' , 'M2ZMASTER', 'M2ZMASTER', 'M2Z_HORAS' , 'CCTTHM2Z', 'SUM'   ,/* {|| M2Z->M2Z_DATA >= stod(cDtaIni) .and. M2Z->M2Z_DATA <= stod(cDtaFim)}*/ /*bCondition*/, /*bInitValue*/,'Total de Horas:' /*cTitle*/, /*bFormula /*bFormula*/)
	//oModel:AddCalc( 'M2ZTOTAIS' , 'M2ZMASTER', 'M2ZMASTER', 'M2Z_IDWORK', 'CCQTDM2Z', 'COUNT' ,/* {|| M2Z->M2Z_DATA >= stod(cDtaIni) .and. M2Z->M2Z_DATA <= stod(cDtaFim)}*/ /*bCondition*/, /*bInitValue*/,"Total IDs(Qtd)" /*cTitle*/, /*bForm02 /*bFormula*/)
Return oModel

Static Function ViewDef()
	Local oView
	Local oModel	:= FWLoadModel('LFJIRM2Z')
	Local oStVwJR   := FWFormStruct(2, "M2Z")
	//Local oStruTot   := FWCalcStruct(oModel:GetModel('M2ZTOTAIS'))
	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField('VIEW_JIRA',oStVwJR ,'M2ZMASTER')
	//oView:AddField("VIEW_TOT", oStruTot,'M2ZTOTAIS')
	oView:CreateHorizontalBox('TELA',100)
	oView:CreateVerticalBox('DADOSM2Z',85,'TELA')
	oView:CreateVerticalBox('TELATOT',15,'TELA')
	oView:SetOwnerView('VIEW_JIRA','DADOSM2Z')
Return oView

User Function GTJRID()
	Private cCadastro	:= 'Leitura de WorkLog por ID '
	Private dData,dDtaFim,lEnd
	Private __cArqTrab
	Private cDePara := ''
	Private cDeParX := ''
	Private oSay
	Private cWorkLog
	private cInTime
	private cRetErr:=''
	cInTime:=time()
	private lDsct := .T.
	SetPrvt("oDlg1","oSay1","oSay2","oMGet1","oBtn1","oMGet2")
	oDlg1      := MSDialog():New( 092,232,635,799,"Atualizacao JIRA por Worklog",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 004,004,{||"Informe os WorkLogs separados por Ponto-Virgula(;)"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,144,008)
	oMGet1     := TMultiGet():New( 016,004,{|u| If(PCount()>0,cWorkLog:=u,cWorkLog)},oDlg1,536,100,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
	//oMGet2     := TMultiGet():New( 154,004,{|u| If(PCount()>0,cDePara:=u,cDePara)},oDlg1,268,100,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
	oBtn1      := TButton():New( 120,004,"Atualizar",oDlg1,{||FwMsgRun(NIL, {|oSay| carrega(cWorkLog,oSay)}, "Processing", "Starting process..."),oDlg1:End()},072,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 120,100,"Sair",oDlg1,{||oDlg1:End()},042,012,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)
Return

static function carrega(cWorkLog,oSay)
	local nkk := 1
	Local 	cWorkLogId:=''
	Local aWorkLog:=StrTokArr2(cWorkLog, ";", .T.)
	default oSay := Nil
	if len(aWorkLog)>0
		for nkk:=1 to len(aWorklog)
			cWorkLogId:=aWorklog[nkk]
			M2Z->(DbSetOrder(1))
			M2Z->(DbSeek(cWorklogId))
			GETWLID(cWorklogId,oSay,Nil)
		next
		// for nkk:=1 to len(aWorklog)
		// 	cWorkLogId:=aWorklog[nkk]
		// 	IntMasJP({cWorkLogid},oSay)
		// next
	endif
return

User Function TTHM2Z()
	Local aArrM2Z 	:= {}
	Local aPrmBox 	:= {}
	Local aRet		:= {}
	Local aJiArr	:= {}
	Local cAccKey := ''
	Local cAccPBox :=  space(TamSX3("Z3_CODIGO")[1] )
	Private cCadastro	:= ''
	Private dDataIni,dDataFim,lEnd
	cCadastro	:= 'Totalizador M2Z'
	aAdd(aPrmBox, {1, "Data De",  dDataDe,   "", ".T.", "", ".T.",  80, .F.})
	aAdd(aPrmBox, {1, "Data Ate", dDataAt,   "", ".T.", "", ".T.",  80, .T.})
	aAdd(aPrmBox, {1, "Account ID",cAccPBox, "", ".T.", "", ".T.", 120, .F.})
	if ParamBox(aPrmBox, cCadastro , @aRet, /*bOk*/, /*aButtons*/, /*lCentered*/, /*nPosx*/, /*nPosy*/, /*oDlgWizard*/, /*cLoad*/, .F., .F.)
		dDataIni	:= aRet[1]
		dDataFim	:= aRet[2]
		cAccKey 	:= alltrim(aRet[3])
		if  Empty( dDataIni ) .or.  Empty( dDataFim )
			MsgStop( 'Informe  a data inicial !', cCadastro )
			Return
		EndIf
		Processa( {|lEnd| aJiArr := U_LFAddJr(dDataIni,dDataFim,cAccKey) }, cCadastro, 'Processando Busca de Horas no JIRA  ...' )
		//Return({aAllId,aAccID,aPrjID,aUsrID,nTotHor})
		//cAccKey:=''
		Processa( {|lEnd| aArrM2Z:=TTM2Z(dDataIni,dDataFim,cAccKey) }, cCadastro, 'Processando Acumulo de Horas da M2Z ...' )
		MontaLstB(aArrM2Z,'Account',cCadastro,aJiArr[2],aJiArr[5])
	endif
return

User Function GetJrUpt(_dData,_cHora)
	Local cHora		:= TIME()
	Local dData		:= date()
	Local cLock 	:= 'UpWLJIRA'
	Local aRet 		:= {}
	Local aPrmBox	:= {}
	Default _dData	:= Nil
	Default _cHora  := Nil
	Private cCadastro	:= 'WorkLog Updated ...'
	Private oSay 		:= Nil
	Private oGrid		:= Nil
	Private lContinua	:= .F.
	if _dData == Nil
		cHora		:= TIME()
		dData		:= date()
		aRet 		:= {}
		aPrmBox	:= {}
		aAdd(aPrmBox, {1, "Updated(date)  ",  dData,  "", ".T.", "", ".T.", 80,  .F.})
//		aAdd(aPrmBox, {1, "Time            ", cHora,  "", ".T.", "", ".T.", 80,  .T.})
		aHora:= {"00","01","02","03","04","05","06","07","08","09","10","11","12","13","14","15","16","17","18","19","20","21","22","23"}
		aMinuto :={"00","01","02","03","04","05","06","07","08","09","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31","32","33","34","35","36","37","38","39","40","41","42","43","44","45","46","47","48","49","50","51","52","53","54","55","56","57","58","59"}
		cSeekHr :=Strzero(val(left(time(),2)),2)
		cSeekMn :=strzero(val(Substr(time(),4,2)),2)
		nPosHor := aScan(aHora, { |X| X == cSeekHr  })
		nPosMin := aScan(aMinuto, { |X| X == cSeekMn  })
		aAdd(aPrmBox,{2,"Hora",nPosHor,aHora,20,"",.T.})
		aAdd(aPrmBox,{2,"Minuto",nPosMin,aMinuto,20,"",.T.})
		if ParamBox(aPrmBox, cCadastro , @aRet, /*bOk*/, /*aButtons*/, /*lCentered*/, /*nPosx*/, /*nPosy*/, /*oDlgWizard*/, /*cLoad*/, .F., .F.)
			nHr:=val(cvaltoChar(aRet[2]))+1
			nMin:=val(cvaltoChar(aRet[3]))+1
			dData	:= aRet[1]
			cHora	:= aHora[nHr]+":"+aMinuto[nMin]+":"+"00"
			lContinua := .T.
		endif
	else
		cHora		:=	_cHora
		dData		:= 	_dData
		lContinua		:= .T.
	endif
	//		cHora := DecTime(time(),1, 0, 0)
	if lContinua
		Processa( {|lEnd| M2ZAtu(cLock,dData,cHora,oSay,oGrid) }, "Jira Update("+dtoc(dData)+" "+cHora+ ")", 'Processando Consumo de de API-Worklog...' )
		oBrwM2Z:Refresh()

	endif
return


Static Function M2ZAtu(cLock,dData,cHora,oSay,oGrid)
	Local cUptUrl := 'api/2/worklog/updated?since='  // 1682704800000
	Local cMilSeg	:= FWTimeStamp(4,dData,cHora)+'000'
	Local ixi		:= 0
	Local lSchedul := isblind()
	Local aWInt		:= {}
	If LockByName(cLock,.F.,.F.)
		cMilSeg	:= FWTimeStamp(4,dData,cHora)+'000'
		cUrlUpt := cUptUrl + cMilSeg
		aWkLgList	:= U_JiraRest(cUrlUpt)
		cWkLgList	:= aWkLgList[1,1]
		oWLJson := JsonObject():New()
		cError:= oWLJson:FromJson(cWkLgList)
		IF Empty(cError)
			lPage:=  .F.
			lPrima:= .T.
			nPagWL := 0
			aWInt:={}
			do while !(lPage)
				nPagWL++
				if !(lPrima) .and. !(lPage)
					aWkLgList	:= U_JiraRest(cUrlUpt)
					cWkLgList	:= aWkLgList[1,1]
					oWLJson 	:= JsonObject():New()
					oWLJson:FromJson(cWkLgList)
				endif
				lPrima:=.F.
				aWLPart := oWLJson['values']
				lPage 	:= oWLJson['lastPage']
				if oWLJson:HasProperty("nextPage")
					cUrlUpt := oWLJson['nextPage']
					cUrlUpt:=STRTRAN( cUrlUpt, cJiraEP,'' )
				endif
				nTamJson := len(aWLPart)
				if nTamJson > 0
					if !(lSchedul)
						procregua(nTamJson)
					endif
					for ixi := 1 to nTamJson
						oArrWL:=aWLPart[ixi]
						cWorklogId:=alltrim(cvaltochar(iif(oArrWL:HasProperty("worklogId"),oArrWL['worklogId'],'0')))
						if alltrim(cWorklogId) ==  '0'
							loop
						endif
						cWorklogId:=PadR( cWorklogId,TamSX3("M2Z_IDWORK")[1] )
						if Empty(alltrim(cWorklogId))
							loop
						endif
						if !(lSchedul)
							incproc("Leitura IdWorkLog: "+cWorkLogId)
							if mod(ixi,10) == 0
								ProcessMessages()
							endif
						endif
						M2Z->(DbSetOrder(1))
						M2Z->(DbSeek(cWorklogId))
						cListaSem:=GETWLID(cWorklogId,oSay,oGrid,ixi,           ,    ,    ,.T.)
						//if (U_M2ZCku(oArrWL,cListaSem))
						if len(alltrim(cListaSem)) == 0
							if lSchedul
								conout("Schedule - Worklog ID "+cWorklogId)
							endif
							M2Z->(DbSetOrder(1))
							if M2Z->(DbSeek(cWorklogId))
								aadd(aWInt,{cWorkLogId,M2Z->M2Z_EMPRE,M2Z->M2Z_FILIAL})
							endif
						endif
						//ENDIF
						UptWLID(cWorkLogid,cListaSem,.T.,.F.)
					next
				ENDIF
				FreeObj(oWLJson)
			end do
			if len(aWInt) > 0
				conout("(linha 359- LFJIRM2Z - inicio do FwMsgRun(NIL, {|oSay| IntMasJP(aWInt,oSay,.F.)},LEEF003,LEEF004) ")
				FwMsgRun(NIL, {|oSay| IntMasJP(aWInt,oSay,.T.)},LEEF003,LEEF004)
			endif
		else
			conout("##APILEEFJIRA - REST - GET - cWkLgList  ## Erro  =  "+cError)
			ConErr(cError)
			MsgInfo(cError , "ERRO- CONSUMO API JIRA ")
		endif
		FreeObj(oWLJson)
		UnLockByName(cLock,.F.,.F.)
	else
		FWAlertInfo("Requisicao Bloqueada, Ja existe uma busca de Worklog em execucao, Aguarde alguns minutos e tente novamente.","Controle de Semafaro Jira(M2Z)")
	endif
	UnLockByName(cLock,.F.,.F.)
Return



user Function VerUpt(_dData,_cHora)
	Local cUptUrl := 'api/2/worklog/updated?since='  // 1682704800000
	Local cHora		:= TIME()
	Local dData		:= date()
	Local cMilSeg	:= ''
	Default _dData	:= Nil
	Default _cHora  := Nil
	Private lContinua	:= .F.
	cHora		:=	_cHora
	dData		:= 	_dData
	cMilSeg		:= FWTimeStamp(4,dData,cHora)+'000'
	cUrlUpt 	:= cUptUrl + cMilSeg
	aWkLgList	:= U_JiraRest(cUrlUpt)
	cWkLgList	:= aWkLgList[1,1]
	oWLJson 	:= JsonObject():New()
	cError:= oWLJson:FromJson(cWkLgList)
	IF Empty(cError)
		lPage:=  .F.
		lPrima:= .T.
		nIdUpt := 0
		aWInt:={}
		do while !(lPage)
			if !(lPrima) .and. !(lPage)
				aWkLgList	:= U_JiraRest(cUrlUpt)
				cWkLgList	:= aWkLgList[1,1]
				oWLJson 	:= JsonObject():New()
				oWLJson:FromJson(cWkLgList)
			endif
			lPrima:=.F.
			aWLPart := oWLJson['values']
			lPage 	:= oWLJson['lastPage']
			if oWLJson:HasProperty("nextPage")
				cUrlUpt := oWLJson['nextPage']
				cUrlUpt:=STRTRAN( cUrlUpt, cJiraEP,'' )
			endif
			nIdUpt += len(aWLPart)
			FreeObj(oWLJson)
		enddo
	endif
	FreeObj(oWLJson)
return(nIdUpt)




User Function GTJRDACC(nTPO)
	Local nTamACNID := TamSx3("Z3_CODIGO")[1]
	Local aZ2NoM2 	:= {}
	Local aPrmBox 	:= {}
	Local aRet		:= {}
	Local cLock := 'GetWLJIRA'
	Local aRetLei	:= {}
	Private cCadastro	:= 'Leitura WorkLog por Data e Account'
	Private dDataIni,dDataFim,lEnd
	Private __cArqTrab
	Private cAccID := space(nTamACNID)
	Private oSay := Nil
	if nTPO == 2
		cCadastro	:= 'Update SZ2 - M2Z(sem consumir API)'
	endif
	aAdd(aPrmBox, {1, "Data De",  dDataDe,  "", ".T.", "", ".T.", 80,  .F.})
	aAdd(aPrmBox, {1, "Data Ate", dDataAt,  "", ".T.", "", ".T.", 80,  .T.})
	if nTPO == 1
		aAdd(aPrmBox, {1, "Account ID",cAccID, "", ".T.", "", ".T.", 120, .F.})
	endif
	if ParamBox(aPrmBox, cCadastro , @aRet, /*bOk*/, /*aButtons*/, /*lCentered*/, /*nPosx*/, /*nPosy*/, /*oDlgWizard*/, /*cLoad*/, .F., .F.)
		dDataIni	:= aRet[1]
		dDataFim	:= aRet[2]
		if len(aRet) > 2
			cAccID 		:= aRet[3]
		endif
		if  Empty( dDataIni ) .or.  Empty( dDataFim )
			MsgStop( 'Informe  a data inicial !', cCadastro )
			Return
		EndIf
		if nTPO == 1
			If LockByName(cLock,.F.,.F.)
				__cArqTrab := GetNextAlias()
				dDtIni:=date()
				cHrIni:=time()
				Processa( {|lEnd| aRetLei:=WLDifAcn(dDataIni,dDataFim,cAccID) }, cCadastro, 'Processando Consumo de de API-Worklog...' )
				UnLockByName(cLock,.F.,.F.)
				nIdPos:=U_VerUpt(dDtIni,cHrIni)
				cDigEsse:=iif(nIdPos>1,"s","")
				cTxtAdd:=iif(nIdPos>0,"Detectado apos o Inicio do processo("+dtoc(dDtIni)+"/"+cHrIni+") 'Update"+cDigEsse+"' no Jira de "+alltrim(cvaltochar(nIdPos))+" WorkLog"+cDigEsse+".",'')
				if  Len(aRetLei) > 0
					cTexto1:= "Finalizada a Leitura de "+alltrim(cvaltochar(aRetLei[1]))+" Worklogs." + CRLF
					if Len(aRetLei) > 1
						cTexto1+= "Existem "+alltrim(cvaltochar(aRetLei[2]))+" Ids com problemas."+ CRLF + cTxtAdd
					endif
					FWAlertSuccess(cTexto1 , "Leitura Worklogs Jira")
				else
					FWAlertSuccess("Finalizada Operacao", "Leitura Worklogs Jira")

				endif
			else
				FWAlertInfo("Requisicao Bloqueada, Ja existe uma busca de Worklog em execucao, Aguarde alguns minutos e tente novamente.","Controle de Semafaro Jira(M2Z)")
			endif
		elseif nTPO == 2
			aIDWL:={}
			oSay:=Nil
			nREcM2Z:=M2Z->(Recno())
			nORdM2Z:=M2Z->(Dbsetorder())
			// M2Z->(DbSetOrder(2))
			// M2Z->(DbSeek(dDataIni))
			// Do while !(M2Z->(eof())) .and.  M2Z->M2Z_DATA<=dDataFim
			// 	aadd(aIDWL,M2Z->M2Z_IDWORK )
			// 	M2Z->(Dbskip())
			// enddo
			M2Z->(DbGoto(nREcM2Z))
			FwMsgRun(NIL, {|oSay| SZ2M2Z(dDataIni,dDataFim,oSay) }, "Processing", "Starting process: Update SZ2->M2Z.")
		elseif nTPO == 3
			FwMsgRun(NIL, {|oSay| aZ2NoM2:=U_CKZ2MNJ(dDataIni,dDataFim,oSay,'M2Z010') }, "Processing", "Process: ID in SZ2, missing M2Z.")
			if len(aZ2NoM2) > 0
				SHOWNOM2Z(aZ2NoM2)
			else
				FWAlertInfo("Nao ha ID's das SZ2(01,02,03,05) que nao constem na M2Z(M2Z)", "Check SZ2(all)->M2Z")
			endif
		endif
	EndIf
Return


Static Function SHOWNOM2Z( aOptions )
	Local oDlgPgt
	Local aListBox1 := {}
	Local oListBox1
	DEFINE MSDIALOG oDlgPgt TITLE "WorkLogID na SZ2 e Nao constam na M2Z" FROM C(327),C(448) TO C(556),C(845) PIXEL
	aListBox1:= aOptions
	@ C(005),C(005) ListBox oListBox1 Fields HEADER "ID","Base","Contrato","Data" Size C(190),C(115) Of oDlgPgt Pixel ColSizes 20,10,30,30
	oListBox1:SetArray( aListBox1 )
	oListBox1:bLine := { || { aListBox1[ oListBox1:nAT, 01 ], aListBox1[ oListBox1:nAT, 02 ], aListBox1[ oListBox1:nAT, 03 ], aListBox1[ oListBox1:nAT, 04 ] } }
	ACTIVATE MSDIALOG oDlgPgt CENTERED
Return

Static function IntMasJP(aWLAPTO,oSay,lGetJira,lSchedul,lUpd,lDel,ctxt)
	local loSay := .F.
	Local aEmps:=U_LFBase()
	local nll := 0
	local kk := 0
	local cProblem:=''
	Default oSay := NIL
	default lGetJira:= .F.
	default lSchedul:= isblind()
	Default lUpd 	:= .T.
	Default lDel	:= .F.
	default ctxt    := ''
	lSchedul := isblind()
	ctxt := iif(Empty(ctxt),"integrando Worklog ID : ",ctxt)
	loSay :=!(oSay == Nil)
	For kk := 1 to len(aEmps)
		cEmp:=aEmps[kk]
		aWLEMP:={}
		Aeval(aWLAPTO,{|X| iif(X[2] == cEmp,aadd(aWLEMP,X),Nil)})
		aWLID:={}
		cCodEmp:=''
		cCodFil :=''
		nTotWL:=len(aWLEMP)
		cTotWl:=Alltrim(str(nTotWL,0))
		For nll:=1 to nTotWL
			lIntWLID:=.F.
			cProblem:=''
			cWorklogId:=aWLEMP[nll,1]
			if loSay
				oSay:SetText("Step #1 - Soft Checking ID("+alltrim(cvaltochar(cWorkLogid))+" - "+Alltrim(str(nll,0))+"/"+cTotWl+") - Base: ("+cEmp+")")
				if mod(nll,5) == 0
					ProcessMessages()
				endif
			endif
			M2Z->(DbSetOrder(1))
			M2Z->(DbSeek(cWorklogId))
			aRetUpWl		:=U_JrZ2ID(cWorkLogid)
			cRegAtu 		:=aRetUpWl[1]
			lIntWLID:=(cRegAtu == "SIM")
			if lGetJira //.and. aWLAPTO[nll,2] == cEmp
				cProblem:=GETWLID(cWorklogId,oSay,Nil,,,.F.,.F.,.F.)
			endif
			if !(Empty(alltrim(cProblem)))  .and. lIntWLID
				U_UptDel(cWorklogId,.T./*SZ2*/,.F./*M2Z*/)
			endif
			if empty(cProblem)
				aadd(aWLID,{cWorklogId,aWLEMP[nll,2],aWLEMP[nll,3]})
				if len(aWLID) == 1
					cCodEmp := aWLEMP[nll,2]
					cCodFil :=aWLEMP[nll,3]
				endif
			endif
		Next nll
		if len(aWLID) >0
			_aParametros :=Jir2Arr(AWLID)
			cCodEmp := _aParametros[1]
			cCodFil := _aParametros[3]
			if loSay
				oSay:SetText("Step #2 Updating Base " + cCodEmp + " with "+alltrim(cvaltochar(len(_aParametros[2])))+ " Id's")
				ProcessMessages()
			endif
			xRetEC10:= Nil
			conout("### APILEEFJIRA (IntMasJP) -  INICIANDO GRAVACAO DA EMPRESA "+ _aParametros[1]+ " Filial:"+ _aParametros[3] + " IntMasJP - LFJIRM2Z" )
			xRetEC10:=StartJob("U_ECO11",GetEnvServer(),.T.,_aParametros)
			conout("### APILEEFJIRA (IntMasJP) -  FINALIZANDO GRAVACAO DA EMPRESA "+ _aParametros[1]+ " Filial:"+ _aParametros[3] + "IntMasJP - LFJIRM2Z" )
			nTotID:=len(AWLID)
			For nll:=1 to nTotID
				if loSay
					oSay:SetText("Step #3 Checking Id in SZ2 / Updating M2Z (Id "+alltrim(cvaltochar(nll)) +'/'+alltrim(cvaltochar(nTotID))+ ")")
					if mod(nll,5) == 0 .or. nll == 1
						ProcessMessages()
					endif
				endif
				cWorkLogid:=AWLID[ nll,1]
				UptWLID(cWorkLogid,'',.T.,.F.)
			Next
		endif
	NExt kk
return


static function JirIntP(lShowMsg,lGetJira,lSchedul,lUpd,lDel,dDataWrkLog,cWorkLogId)
	Local aGetJP:=getarea()
	Default cWorkLogid 	:= M2Z->M2Z_IDWORK
	default lShowMsg 	:= .F.
	default lGetJira 	:= .F.
	default lSchedul 	:= .F.
	default lUpd		:= .T.
	Default lDel		:= .F.
	Default dDataWrkLog := ctod('')
	IntegraJP(cWorkLogid,lShowMsg,lGetJira,lSchedul,lUpd,lDel,dDataWrkLog)
	restarea(aGetJP)
return

Static function IntegraJP(cWorkLogid,lShowMsg,lGetJira,lSchedul,lUpd,lDel,dDataWrkLog)
	Local _aParametros := {}
	//local cProblema := ''
	local xRetEC10:= Nil
	local lIntegra := .T.
	Local lContinua := .T.
	default lShowMsg := .F.
	default lGetJira := .F.
	default lSchedul := .F.
	default lUpd		:= .T.
	Default lDel		:= .F.
	default dDataWrkLog := ctod('')
	M2Z->(DbsetOrder(1))
	if M2Z->(DbSeek(cWorklogId))
//	if !(M2Z->(eof()))
		if lIntegra .and. !(lDel)
			_aParametros :=Jir2Arr(cWorkLogid)
			cProblem:=alltrim(M2Z->M2Z_PROBLE)
			if lSchedul
				if (cEmpAnt == _aParametros[1])
					cCodEmp := _aParametros[1]
					cCodFil := _aParametros[3]
				else
					lContinua := .f.
				endif
			else
				cCodEmp := _aParametros[1]
				cCodFil := _aParametros[3]
			endif
			if lIntegra .and. empty(cProblem)
				xRetEC10:= Nil
				conout("### LFJIRM2Z(IntegraJP) - STARTJOB -  INICIANDO GRAVACAO DA EMPRESA "+ _aParametros[1]+ " Filial:"+ _aParametros[3] )
				xRetEC10:=StartJob("U_ECO11",GetEnvServer(),.T.,_aParametros)
				conout("### LFJIRM2Z(IntegraJP) -  FINALIZANDO GRAVACAO DA EMPRESA "+ _aParametros[1]+ " Filial:"+ _aParametros[3]  )
				UptWLID(cWorkLogid,xRetEC10,.T.,.F.)
			endif
		else
			UptWLID(cWorkLogid,'',.T.,.F.)
		endif
	endif
return


USer Function RegM2Z(cWorkLogId,cJson)
	M2Z->(DbsetOrder(1))
	if !(M2Z->(DbSeek(cWorklogId)))
		if RecLock("M2Z",.T.)
			M2Z->M2Z_IDWORK	:= cWorklogId
			M2Z->M2Z_JSON	:= alltrim(cvaltochar(cJson))+iif(!(isblind()),"#_#"+alltrim(UsrRetName( RetCodUsr() ))+"#_#"+"||"+"_DATA:"+dtoc(date())+"_HORA:"+time()+"||O.S.User:"+U_OSUser(),"#_#"+'Schedule'+"#_#")
			M2Z->M2Z_INTEGR := "NAO"
			M2Z->(Msunlock())
		endif
	endif
return




static Function GrvWL(cWorklogId,cAccKey,cCliente,dDataIni,cOnRole,nTempoBil,cOnCall,cGerame,cCatCod,cListaSem,cCodEmp,cCodFil,cUserId,cProdu,cContrato,cRevisao,cAccAux,aRetEtc,cPlanilha,cLojaCli,cOWorklog,lOnlyPrbl,cProjeto,cIssueId,nUniUptd,cUpter,cUsrMalU)
	local areaGRV := getarea()
	Local lRet As Logical
	Local cRet As Character
	Private nTamM2X		:= TamSX3("M2Z_IDWORK")[1]
	Private nKX			:= 0
	Private bObject 		:= {|| JsonObject():New()}
	Private oJSon1 		:= Nil
	Private oJSon2 		:= Nil
	Private aRetCmp		:= {.F.,''}
	Private cTxtDif		:= ''
	default cAccKey		:= ''
	default cCliente	:= ''
	default dDataIni	:= ''
	default cOnRole		:= ''
	default nTempoBil	:= ''
	default cOnCall		:= ''
	default cGerame		:= ''
	default cCatCod		:= ''
	default cListaSem	:= ''
	default cCodEmp		:= ''
	default cCodFil 	:= ''
	default cUserId		:= ''
	default cProdu		:= ''
	default cAccAux		:= ''
	default aRetEtc		:= {}
	default cLojaCli	:= '01'
	default cProjeto	:= ''
	default cIssueId	:= ''
	default aWrkUpt		:= {}
	default nUniUptd	:= 0
	if alltrim(cCodEmp) == ''
		cCodEmp:='01'
		cCodFil:='0101'
	endif
	if len(aRetEtc) < 14
		aRetEtc:=array(14)
		aRetEtc[nCC]       := ''
		aRetEtc[nCLASSE]       := ''
		aRetEtc[nITEM]       := ''
		aRetEtc[nEC05]       := ''
		aRetEtc[nEC06]       := ''
		aRetEtc[nEC07]       := ''
		aRetEtc[nEC08]       := ''
		aRetEtc[nEC09]       := ''
		aRetEtc[nUNIDORC]       := ''
		aRetEtc[nCLORCDB]       := ''
		aRetEtc[nCLORCCR]       := ''
		aRetEtc[nOPERC]       := ''
		aRetEtc[nOPERD]	       := ''
		aRetEtc[nProMed]	       := ''
	endif
	lRet:=.F.
	lNovo:=.T.
	M2Z->(DbsetOrder(1))
	If (M2Z->(DbSeek(cWorklogId)))
		lNovo:=.F.
	endif
	if RecLock("M2Z",lNovo)
		if lNovo
			M2Z->M2Z_IDWORK:=cWorklogId
			M2Z->M2Z_JSON	:= alltrim(cvaltochar(cOWorklog))+iif(!(isblind()),"#_#"+alltrim(UsrRetName( RetCodUsr() ))+"#_#"+"||"+"_DATA:"+dtoc(date())+"_HORA:"+time()+"||O.S.User:"+U_OSUser(),"#_#"+'Schedule'+"#_#")
			M2Z->M2Z_INTEGR := "NAO"
		endif
		M2Z->M2Z_EC10			:=cAccKey
		M2Z->M2Z_CLIENT			:=cCliente
		M2Z->M2Z_LOJA 			:=cLojaCli
		M2Z->M2Z_DATA			:=dDataIni
		M2Z->M2Z_ROLE			:=cOnRole
		M2Z->M2Z_HORAS			:=nTempoBil
		M2Z->M2Z_ONCALL			:=cOnCall
		M2Z->M2Z_GERAME			:=cGerame
		M2Z->M2Z_CATCOD			:=cCatCod
		M2Z->M2Z_CONTRA			:=cContrato
		M2Z->M2Z_REVISA			:=cRevisao
		M2Z->M2Z_PROBLE 		:=cListaSem
		M2Z->M2Z_EMPRE			:=cCodEmp
		M2Z->M2Z_FILIAL			:=cCodFil
		M2Z->M2Z_USERID			:=cUserId
		M2Z->M2Z_PRODUT 		:=cProdu
		M2Z->M2Z_DTENV			:=date()
		M2Z->M2Z_MASTER 		:=cAccAux
		M2Z->M2Z_HRSMED 		:=iif(cGerame=='1',nTempoBil,0)
		M2Z->M2Z_CC				:= aRetEtc[nCC]
		M2Z->M2Z_CLASSE			:= aRetEtc[nCLASSE]
		M2Z->M2Z_ITEM			:= aRetEtc[nITEM]
		M2Z->M2Z_EC05			:= aRetEtc[nEC05]
		M2Z->M2Z_EC06			:= aRetEtc[nEC06]
		M2Z->M2Z_EC07			:= aRetEtc[nEC07]
		M2Z->M2Z_EC08			:= iif(empty(aRetEtc[nEC08]),cProdu,aRetEtc[nEC08])
		M2Z->M2Z_EC09			:= aRetEtc[nEC09]
		M2Z->M2Z_UNIDOR			:= aRetEtc[nUNIDORC]
		M2Z->M2Z_CLORCD 		:= aRetEtc[nCLORCDB]
		M2Z->M2Z_CLORCC 		:= aRetEtc[nCLORCCR]
		M2Z->M2Z_OPERC  		:= aRetEtc[nOPERC]
		M2Z->M2Z_OPERD  		:= aRetEtc[nOPERD]
		M2Z->M2Z_PROMED  		:= cOnRole
		M2Z->M2Z_PLANIL		  	:= cPlanilha
		M2Z->M2Z_PROJET			:= cProjeto
		M2Z->M2Z_ISSUE			:= cIssueId
		cRet:=''
		oJSon1	:= eVAL(bObject)
		oJSon2	:= eVAL(bObject)
		oJSon1:FromJson(U_cleanJsn(M2Z->M2Z_JSON))
		oJSon2:FromJson(cOWorklog)
		lRet := Nil
		lRet := !(framework.types.json.Compare(oJson1, oJson2, @cRet))
		If lRet
			M2Z->M2Z_USRUPDC		:=cUsrMalU
			M2Z->M2Z_JSONUP			:=cOWorklog
		endif
		M2Z->(MsUnlock())
		if lRet
			If Select("M2X") <> 0
				M2X->(DbSetOrder(1))
				if !(M2X->(DbSeek(PADR(cWorklogId,nTamM2X)+str(nUniUptd,15,0))))
					if M2X->(RecLock("M2X",.T.))
						M2X->M2X_IDWORK		:=cWorklogId
						M2X->M2X_UPDATE		:=nUniUptd
						M2X->M2X_USRUPD		:=cUsrMalU
						M2X->M2X_JSON		:=cOWorklog
						M2X->(MSUNLOCK())
					endif
				endif
			endif
		EndIf
		FReeObj(oJSon2)
		FReeObj(oJSon1)

	endif
	restarea(areaGRV)
Return

User Function M2Z2SZ2(lAllNo)
	Local cAccount  := M2Z->M2Z_EC10
	Local aCmpRet 	:= {}
	Local aCmpNRet  := {}
	Local cQry 		:= ''
	Local cOnlyAcc 	:=" desta Account
	Local aSavAre	:= FWGETAREA()
	Default lAllNo := .F.
	Private oSay := Nil
	if lAllNo
		cQry := "SELECT MJIRA.M2Z_IDWORK,MJIRA.M2Z_INTEGR,MJIRA.M2Z_EMPRE,MJIRA.M2Z_FILIAL "
		cQry += " FROM  M2Z010 MJIRA (NOLOCK) "
		cQry += " WHERE MJIRA.M2Z_INTEGR = 'NAO' AND MJIRA.M2Z_PROBLE = ''  AND MJIRA.M2Z_EC10 <> '' AND MJIRA.D_E_L_E_T_<>'*'"
		If Select("TMPJR") <> 0
			DBSelectArea("TMPJR")
			TMPJR->( DBCloseArea() )
		EndIf
		TCQUERY cQry NEW ALIAS "TMPJR"
		TMPJR->(DbGotop())
		aCmpNRet:={}
		if !(TMPJR->(eof()))
			Do while !(TMPJR->(eof()))
				aadd(aCmpNRet,{TMPJR->M2Z_IDWORK,TMPJR->M2Z_EMPRE,TMPJR->M2Z_FILIAL})
				TMPJR->(DbSkip())
			Enddo
		endif
		TMPJR->( dbCloseArea() )
		FwRestArea(aSavAre)
		if len(aCmpNRet) >0
			IF msgbox("Forcando a integracao de "+alltrim(str(len(aCmpNRet)))+" Ids Criticados e nao integrados, Confirma ? ",LEEF002,"YESNO")
				FwMsgRun(NIL, {|oSay| IntMasJP(aCmpNRet,oSay,.T.)},LEEF003,LEEF004)
			endif
			oBrwM2Z:Refresh()
		endif
	else
		// cRegAtu	:=U_JrZ2ID(cWorkLogId)[1]
		// M2Z->(DbSetOrder(1))
		// M2Z->(Dbseek(cWorkLogId))
		// if !(M2Z->M2Z_INTEGR == cRegAtu)
		// 	if M2Z->(Reclock("M2Z",.F.))
		// 		M2Z->M2Z_INTEGR	:= cRegAtu
		// 		M2Z->(MsUnlock())
		// 	endif
		// endif
		IF msgbox(LEEF001+cAccount,LEEF002,"YESNO")
			aadd(aCmpRet,{M2Z->M2Z_IDWORK,M2Z->M2Z_EMPRE,M2Z->M2Z_FILIAL})
		else
			aCmpRet := {}
			nRecMJ := M2Z->(Recno())
			M2Z->(DbSetORder(2))
			M2Z->(DbGoTop())
			cDIniMas:=dtos(M2Z->M2Z_DATA)
			M2Z->(DbGoBottom())
			cDFimMas:=dtos(M2Z->M2Z_DATA)
			M2Z->(DbGoto(nRecMJ))
			nYrRead:=year(date())
			nMtRead:=month(date())
			if month(date()) == 1
				nYrRead:= nYrRead-1
				nMtRead:= 12
			else
				nMtRead:=nMtRead -1
			endif
			cMes:=strzero(nMtRead,2)
			cAno:=alltrim(cvaltoChar(nYrRead))
			cQry := "SELECT MJIRA.M2Z_IDWORK,MJIRA.M2Z_INTEGR,MJIRA.M2Z_EMPRE,MJIRA.M2Z_FILIAL "
			cQry += " FROM  M2Z010 MJIRA (NOLOCK) "
			cQry += " WHERE MJIRA.M2Z_DATA >= '"+cDIniMas+"' AND MJIRA.M2Z_DATA <= '"+cDFimMas+"' AND MJIRA.M2Z_EC10 = '"+cAccount+"' AND MJIRA.D_E_L_E_T_<>'*'"
			If Select("TMPJR") <> 0
				DBSelectArea("TMPJR")
				TMPJR->( DBCloseArea() )
			EndIf
			TCQUERY cQry NEW ALIAS "TMPJR"
			TMPJR->(DbGotop())
			if TMPJR->(eof())
				MSGINFO(  "Nenhum WorkLog para integrar "+ cOnlyAcc ,'Atencao' )
			else
				Do while !(TMPJR->(eof()))
					if TMPJR->(M2Z_INTEGR) <>  'SIM'
						aadd(aCmpRet,{TMPJR->M2Z_IDWORK,TMPJR->M2Z_EMPRE,TMPJR->M2Z_FILIAL})
					else
						aadd(aCmpNRet,{TMPJR->M2Z_IDWORK,TMPJR->M2Z_EMPRE,TMPJR->M2Z_FILIAL})
					endif
					TMPJR->(DbSkip())
				Enddo
			endif
			TMPJR->( dbCloseArea() )
		endif
		FwRestArea(aSavAre)
		if len(aCmpRet) >0
			if len(aCmpRet)>1
				IF msgbox("Nesta Account existem "+alltrim(str(len(aCmpRet)))+" para serem integrados, Confirma ? ",LEEF002,"YESNO")
					FwMsgRun(NIL, {|oSay| IntMasJP(aCmpRet,oSay,.T.)},LEEF003,LEEF004)
				endif
			else
				FwMsgRun(NIL, {|oSay| IntMasJP(aCmpRet,oSay,.T.)},LEEF003,LEEF004)
			endif
			oBrwM2Z:Refresh()
		endif
		if len(aCmpNRet) >0
			if len(aCmpNRet)>1
				IF msgbox("Nesta Account existem "+alltrim(str(len(aCmpNRet)))+" Ja integrados, Deseja Atualizar essse Registros ? ",LEEF002,"YESNO")
					FwMsgRun(NIL, {|oSay| IntMasJP(aCmpNRet,oSay,.F.)},LEEF003,LEEF004)
				endif
			else
				FwMsgRun(NIL, {|oSay| IntMasJP(aCmpNRet,oSay,.T.)},LEEF003,LEEF004)
			endif
			oBrwM2Z:Refresh()
		endif
	endif
	FwRestArea(aSavAre)
return


static Function Jir2Arr(xWorklogId)
	local aCmpZ2 := {}
	local aCmpit := {}
	Local cCmpZ2 := ''
	Local cCodEmp:= M2Z->M2Z_EMPRE
	Local cCodFil:= M2Z->M2Z_FILIAL
	Local aStrZ2 := SZ2->(DbStruct())
	Local nKK := 0
	Local cTipo := ''
	Local aWorkL := {}
	Local nII := 0
	cTipo:=Valtype(xWorklogId)
	if cTipo == "C"
		M2Z->(DbsetOrder(1))
		M2Z->(DbSeek(xWorklogId))
		aadd(aWorkL,{xWorklogId,M2Z->M2Z_EMPRE,M2Z->M2Z_FILIAL})
		cCodEmp:= M2Z->M2Z_EMPRE
		cCodFil:= M2Z->M2Z_FILIAL
	elseif cTipo == "A"
		aWorkL:=xWorklogId
		cCodEmp:= aWorkL[1,2]
		cCodFil:= aWorkL[1,3]
	endif
	For nII:=1 to len(aWorkL)
		cWorklogId:=aWorkL[nII,1]
		M2Z->(DbsetOrder(1))
		if M2Z->(DbSeek(cWorklogId))
			aCmpit:={}
			For nKK:=1 to len(aStrZ2)
				cCmpZ2 := alltrim(aStrZ2[nKK,1])
				cMONJIRA:="M2Z->"+iif((cCmpZ2 == 'Z2_WORKLOG'),'M2Z_IDWORK','M2Z_'+substr(cCmpZ2,4,6))
				if !(cCmpZ2 == 'Z2_FILIAL')
					aadd(aCmpit,{cCmpZ2,&cMONJIRA})
				endif
			NExt nKK
			aadd(aCmpZ2,aCmpit)
		endif
	Next nII
return({cCodEmp,aCmpZ2,cCodFil})
/*/{Protheus.doc} LFDHUnx
Converte Data/Hora Unix (segundos desde 1970-01-01).
@type function
@version 1.0
@author Daniel Assis
@since 8/18/2024
@param nTempo, numeric, Segundos desde 1970-01-01, unix date-time
@return variant, retorna array com 2 posicoes, array[1]=data(tipo date), array[2]=Hora(tipo caracter)
/*/
User function LFDHUnx(nTempo)
Return({(CToD("01/01/1970") +  Int(nTempo/86400)),(SecsToTime(Int(nTempo%86400)))})

Static Function GetColuna(cCampo,cTitulo,cTipo,cPicture,nAlign,nSize,nDecimal)
	Local aColuna		:= {}
	Local bData			:= &("{||" + cCampo +"}")
	Default nAlign		:= 1
	Default nSize		:= 20
	Default nDecimal	:= 0
	Default cTipo		:= "C"
	aColuna := {cTitulo,bData,cTipo,cPicture,nAlign,nSize,nDecimal,.F.,{||.T.},.F.,{||.T.},NIL,{||.T.},.F.,.F.,{}}
Return aColuna


Static Function UptWLID(cWorkLogid,xRetJir,lUpd,lDel,dWorklogId)
	local aAreUPD 		:= Getarea()
	local cRegAtu 		:= "NAO"
	local cEmpresa		:= '01'
	local c_Brach 		:= '0101'
	Local cPedido 		:= ''
	Local cMedicao		:= ''
	local dDataZ2 		:= ctod('')
	local aRetUpWl 		:= {'','','','',ctod('')}
	Local lTemPV   		:= .F.
	Local lTemMD   		:= .F.
	Local nRecSZ2		:= 0
	Local lPodeDel		:= .F.
	Default xRetJir 	:= ''
	Default lUpd		:= .T.
	Default lDel 		:= .F.
	Default dWorklogId 	:= ctod('')
	xRetJir 			:= alltrim(cValToChar(xRetJir))
	aRetUpWl			:= U_JrZ2ID(cWorkLogid)
	cRegAtu 			:= aRetUpWl[1]
	cEmpresa			:= aRetUpWl[2]
	cPedido 			:= aRetUpWl[3]
	cMedicao			:= aRetUpWl[4]
	dDataZ2 			:= aRetUpWl[5]
	c_Brach 			:= aRetUpWl[6]
	nRecSZ2				:= aRetUpWl[7]
	lTemPV   			:= !(Empty(cPedido))
	lTemMD   			:= !(Empty(cMedicao))
	lPodeDel			:= (!(lTemPV) .and. !(lTemMD))
	if lUpd .or. lDel
		M2Z->(DbSetorder(1))
		if (M2Z->(DbSeek(cWorklogId)))
			RecLock("M2Z",.F.)
			M2Z->M2Z_INTEGR:=cRegAtu
			if !(Empty(xRetJir))
				M2Z->M2Z_PROBLE := xRetJir
			endif
			M2Z->(MsUnlock())
			if !(Empty(xRetJir))
				lDel := .T.
			endif
		ENDIF
		if lDel
			if lPodeDel
				U_UptDel(cWorklogId,.T.,.F.,,xRetJir)
			endif
		endif
	endif
	restarea(aAreUPD)
return(aRetUpWl)




static function GETWLID(cWorklogId,oSay,oGrid,ixi,dDataWrkLog,lUpd,lDel,lIntegra)
	Local cTMPWKL := ''
	Local lOutDtCntr := .F.
	Private cWorker := ''
	Private cListaSem	:= ''
	Private cCodEmp		:= '01'
	Private cCodFil		:= '0101'
	Private cCatCod		:= ''
	Private cGerame		:= ''
	Private cProdu		:=''
	Private cContrato 	:= ''
	Private cRevisao  	:= ''
	Private cIssueId  	:=''
	Private cUserId   	:=''
	Private kk 			:=1
	Private lNovo 		:= .T.
	Private cUrlWLID 		:= cUrl1
	Private cURLWL		:= strtran(cUrlWLID ,"%IDWORKLOG%",cWorklogId)
	Private aGetJIRA  	:= getArea()
	Private lExcluido		:=.F.
	Private cBase   		:= ''
	Private lTemPV   		:= .F.
	Private lTemMD		:= .F.
	Private lInterno      := .F.
	Private aRetUpWl		:={}
	Private cCliente 	:=''
	Private dDataWl   := ctod('')
	Private lSchedul  := isblind()
	Default oGrid 		:= Nil
	Default oSay		:= Nil
	Default ixi			:= 1
	Default dDataWrkLog := ctod('')
	Default lUpd := .T.
	Default lDel := .F.
	Default lIntegra := .T.
	aWkLgList	:= U_JiraRest(cURLWL)
	cOWorklog	:= aWkLgList[1,1]
	if Valtype(cOWorklog) == "J"
		cTMPWKL:= cOWorklog:toJson()
	elseif 	Valtype(cOWorklog) == "C"
		cTMPWKL:= cOWorklog
	endif
	if ('errorMessages'$cTMPWKL)
		lExcluido:=.T.
	endif
	if (lExcluido)
		cListaSem:="<ID.DEL> Excluido no Jira"
		U_UptDel(cWorklogId,.T.,.F.,,cListaSem)
	else
		if !empty(cWorklogId)
			M2Z->(DbSetOrder(1))
			M2Z->(DbSeek(cWorklogId))
			if !Empty(cRetIDWL:=alltrim(U_MnJRec(cTMPWKL)))
				if cRetIDWL == alltrim(cWorklogId)
					M2Z->(DbSetOrder(1))
					M2Z->(DbSeek(cWorklogId))
					aRVldWl:=VldWlJ(cOWorklog,lSchedul,cWorklogId)
					cListaSem	:=aRVldWl[1]
					cWorkLogId	:=aRVldWl[2]
					lOK:=aRVldWl[3]
					lOutDtCntr := aRVldWl[4]
//		if len(alltrim(cListaSem)) == 0
					if (U_M2ZCku(cTMPWKL,cListaSem))
						if lOk .and. lIntegra  .and.  len(alltrim(cListaSem)) == 0
							JirIntP(.T.,.F.,lSchedul,.T.,,,cWorkLogId)
						else
							M2Z->(DbSetOrder(1))
							if M2Z->(DbSeek(cWorklogId))
								_cEmpresa:=M2Z->M2Z_EMPRE
								_c_Brach:=M2Z->M2Z_FILIAL
							else
								_cEmpresa:='01'
								_c_Brach:='0101'
							endif
						endif
						if lOutDtCntr   /// WORKLOGID FORA DAS DATAS LIMITES DO CONTRATO
							//U_UptDel(cWorklogId,.F.,.F.,,cListaSem)
							UptWLID(cWorklogId,cListaSem,.T.,.F.)
						endif
					endif
				endif
			endif
		endif
	endif
	restarea (aGetJIRA)
return(cListaSem)

static Function WLDifAcn(dDataIni,dDataFim,cAccID,lSchedul)
	Local cWkLgList:=''
	Local lRet := .T.
	Local nLenJson := 0
	Local ixi
	Local aIdBug := {}
	Local 			aWInt:={}
	local oWLJson := Nil
	default dDataIni := ctod('01/04/2024')
	default lSchedul   := isblind()
	private cListaSem := ''
	Private cWorker := ''
	Private cCodEmp		:= '01'
	Private cCodFil		:= '0101'
	Private cCatCod		:= ''
	Private cGerame		:= ''
	Private cProdu		:=''
	Private cContrato 	:= ''
	Private cRevisao  	:= ''
	Private cIssueId  	:=''
	Private cUserId   	:=''
	Private kk 			:=1
	Private lNovo 		:= .T.
	Private aGetJIRA  	:= getArea()
	Private lExcluido		:=.F.
	Private cBase   		:= ''
	Private lTemPV   		:= .F.
	Private lTemMD		:= .F.
	Private lInterno      := .F.
	Private aRetUpWl		:={}
	Private cCliente 	:=''
	Private dDataWl   := ctod('')
	Default oGrid 		:= Nil
	Default oSay		:= Nil
	Default ixi			:= 1
	Default dDataWrkLog := ctod('')
	default cAccID := ''
	//Converte para ISO 8601
	cDtaIni := FWDateTo8601(dDataIni) //Resultado: "2022-04-04"
	cDtaFin:= FWDateTo8601(dDataFim) //Resultado: "2022-04-04"
	cVarBusca:='{"from":"'+cDtaIni+'","to":"'+cDtaFin+'"'
	if !(Empty(cAccID))
		cVarBusca += ',"accountKey":["'+cAccID+'"]'
	endif
	cVarBusca+='}'
	aWkLgList	:= U_JiraRest(cUrl6,cVarBusca,"POST")
	cWkLgList	:= aWkLgList[1,1]
	oWLJson := JsonObject():New()
	cError:= oWLJson:FromJson(cWkLgList)
	IF !Empty(cError)
		conout("##APILEEFJIRA - REST - GET - cWkLgList  ## Erro  =  "+cError)
		ConErr(cError)
		FreeObj(oWLJson)
		lRet := .F.
	else
		nLenJson := len(oWLJson)
		aadd(aIdBug,nLenJson)
		aadd(aIdBug,0)
		if nLenJson > 0
			aJsonID:={}
			if !(lSchedul)
				procregua(nLenJson)
			endif
			aWInt:={}
			for ixi := 1 to nLenJson
				cOWorklog:=oWLJson[ixi]
				if !Empty(cWorklogId:=U_MnJRec(cOWorklog))
					if ixi ==1
						incproc("Leitura de  "+dtoc(dDataIni)+ " ate "+dtoc(dDataFim)+iif(!(Empty(cAccID))," Account "+ cAccID ,"")+ " WorkLog: "+cWorkLogId)
					Endif
					if !(lSchedul)
						incproc("Leitura de  "+dtoc(dDataIni)+ " ate "+dtoc(dDataFim)+iif(!(Empty(cAccID))," Account "+ cAccID ,"")+ " WorkLog: "+cWorkLogId)
						if mod(ixi,10) == 0
							ProcessMessages()
						endif
					endif
					aRVldWl		:=VldWlJ(cOWorklog,lSchedul,cWorklogId)
					cListaSem	:=aRVldWl[1]
					lOutDtCntr 	:= aRVldWl[4]
					M2Z->(DbSetOrder(1))
					if M2Z->(DbSeek(cWorklogId))
						if len(alltrim(cListaSem)) == 0
							aadd(aWInt,{cWorkLogId,M2Z->M2Z_EMPRE,M2Z->M2Z_FILIAL})
						else
							aIdBug[2]++
							UptWLID(cWorklogId,cListaSem,.T.,.F.)
						endif
					endif
					if lOutDtCntr // .and. alltrim(M2Z->M2Z_INTEGR) == "SIM"
						//U_UptDel(cWorklogId,.T.,.F.,,cListaSem)
						UptWLID(cWorklogId,cListaSem,.T.,.F.)
					endif
				endif
			Next IXI
			FreeObj(oWLJson)
			if len(aWInt) > 0
				FwMsgRun(NIL, {|oSay| IntMasJP(aWInt,oSay,.T.)},LEEF003,LEEF004)
			endif
		endif
	endif
return(aIdBug)

Static Function VldWlJ(xOWorklog,lSchedul,cWorklogId)
	local kk 			:= 1
	Local lNonBill 		:= .T.
	Local lInterno 		:= .F.
	Local oWLIDJS 		:=NIL
	Local cOWorklog 	:= ''
	Local lExcluido		:=.F.
	Local cGerame		:='1'
	Local cCodEmp		:= '01'
	Local cCodFil		:= '0101'
	Local cCatCod		:= ''
	Local cProdu		:=''
	Local cContrato 	:= ''
	Local cLojaCli		:= ''
	Local cRevisao  	:= ''
	Local cPlanilha		:= ''
	Local nLimite		:= 0
	Local cIssueId  	:=''
	Local lOutDtCntr	:= .F.
	Local nLk			:=0
	Local cUserId   	:=''
	Local lAccSZ3		:= .F.
	Local cProjeto := ''
	Local lRet 			:=.F.
	Local aRetEtc		:={}
	Local lOnlyPrbl:=.F.
	Local aJiraDePa 	:= iif( FINDFUNCTION("U_AD2JU"),U_AD2JU(),{})
	Local cUsrMail		:= ''
	Local cWorker 		:= ''
	Local cUpter		:= ''
	Local cUsrMalU		:= ''
	Local aUsrRet		:= {}
	Local aWrkUpt		:= {}
	Local nUniUptd		:= 0
	Local dDtaStr		:= ctod('')
	Local dDtaEnc		:= ctod('')
	Local cSituac		:= ''


	//local lSchedul		:= isblind()
	if valType(xOWorklog) == "J"
		cOWorklog:= xOWorklog:toJson()
	else
		cOWorklog:=	xOWorklog
	endif
	oWLIDJS:=JsonObject():new()
	oWLIDJS:fromJson(cOWorklog)
	if Valtype(cOWorklog) == 'C'
		if ('errorMessages'$cOWorklog)
			lExcluido:=.T.
		endif
	endif
	if (lExcluido)
		U_UptDel(cWorklogId,.T.,.T.,,"<Excluido no Jira>")
	else
		cCliente  	:= '000000'
		cLojaCli  	:= '01'
		cCodEmp 	:= '01'
		cCodFil 	:= '0101'
		cProjeto	:= ''
		cContrato 	:= ''
		cRevisao  	:= ''
		cListaSem 	:= ''
		cIssueId  	:= ''
		cUsrMail	:= ''
		cWorker 	:= ''
		cUpter		:= ''
		cUsrMalU	:= ''
		aUsrRet		:= {}
		aRetEtc		:= {}
		aWrkUpt		:= {}
		lOutDtCntr 	:= .F.
		cGerame		:='1'
		cSituac 	:=  'XX'
		dDtaStr		:= ctod('')
		dDtaEnc		:= ctod('')

		nUniUptd:=0
		if oWLIDJS:HasProperty("tempoWorklogId")
			cWorklogId:=alltrim(cvaltochar(iif(oWLIDJS:HasProperty("tempoWorklogId"),oWLIDJS['tempoWorklogId'],'0')))
		elseif 	oWLIDJS:HasProperty("worklogId")
			cWorklogId:=alltrim(cvaltochar(iif(oWLIDJS:HasProperty("worklogId"),oWLIDJS['worklogId'],'0')))
		endif
		nUniUptd:=U_calcJ2U(oWLIDJS['dateUpdated'])
		dWorklogId:=cValtoChar(iif(Valtype(oWLIDJS['dateUpdated'])<>'U',oWLIDJS['dateUpdated'],0))
		dWorklogId:=Fw8601ToDate(left(dWorklogId,10))
		if !(oWLIDJS:HasProperty("attributes"))
			AdMSg(@cListaSem,"Falta Attributes ")
		endif
		if !(oWLIDJS:HasProperty("issue"))
			AdMSg(@cListaSem,"Falta Issue ")
		endif
		cUserId:=''
		if (oWLIDJS:HasProperty("worker"))
			cWorker:=alltrim((oWLIDJS['worker']))
			cJirUsr:=Nil
			cUsrNam:=Nil
			if "JIRAUSER"$cWorker
				cJirUsr:=cWorker
			else
				cUsrNam:=cWorker
			endif
			aUsrRet :=U_xGetUsu(cJirUsr,cUsrNam)
			cUserId :=aUsrRet[1]
			cUsrMail:= aUsrRet[3]
		else
			AdMSg(@cListaSem, "Falta Worker ")
		endif
		if (oWLIDJS:HasProperty("updater"))
			cUpter:=alltrim((oWLIDJS['updater']))
			cJirUsr:=Nil
			cUsrNam:=Nil
			if "JIRAUSER"$cUpter
				cJirUsr:=cUpter
			else
				cUsrNam:=cUpter
			endif
			aUsrRet :=U_xGetUsu(cJirUsr,cUsrNam)
			cUpter :=aUsrRet[1]
			cUsrMalU:= aUsrRet[3]
		endif
		for kk:=1 to len(aJiraDePa)
			if aJiraDePa[kk,1] == alltrim(cUserId)
				cUserId := aJiraDePa[kk,2]
			endif
		Next
		jattri:= oWLIDJS['attributes']
		jissue:= oWLIDJS['issue']
		if !(jissue:HasProperty('id'))
			AdMSg(@cListaSem,"Falta [issue][id] ")
		else
			cIssueId  :=cValtochar(oWLIDJS['issue']['id'])
		endif
		if !(jissue:HasProperty('accountKey'))
			AdMSg(@cListaSem,"Falta [accountKey] ")
			cAccKey   :=''
		else
			cAccKey   :=cValtochar(oWLIDJS['issue']['accountKey'])
			cCliente  :=left(cAccKey,6)
		endif
		if !(jattri:HasProperty('_OnCall_'))
			//AdMSg(@cListaSem,"Falta  [attributes][_OnCall_]  ")
			cOnCall   :=''
		else
			cOnCall   :=lower(cValtochar(oWLIDJS['attributes']['_OnCall_']['value']))
		endif
		if !(jattri:HasProperty('_Role_'))
			AdMSg(@cListaSem,"Falta  [attributes][_Role_] ")
			cOnRole   :=''
		else
			cOnRole   :=lower(cValtochar(oWLIDJS['attributes']['_Role_']['value']))
		endif
		if !(oWLIDJS:HasProperty('started'))
			AdMSg(@cListaSem,"Falta  [started] ")
			cDataIni  :=''
		else
			cDataIni  :=left(cValtochar(oWLIDJS['started']),10)
		endif
		if (jissue:HasProperty('projectKey'))
			cProjeto:=oWLIDJS['issue']['key']
		endif
		if !(oWLIDJS:HasProperty('billableSeconds'))
			AdMSg(@cListaSem," Falta [billableSeconds] ")
			cTempoBil :=''
		else
			cTempoBil :=strzero(((oWLIDJS['billableSeconds']/60)/60),11,7)
		endif
		if !(oWLIDJS:HasProperty('timeSpentSeconds'))
			AdMSg(@cListaSem,"Falta [timeSpentSeconds] ")
			cTempoSpt :=''
		else
			cTempoSpt :=strzero(((oWLIDJS['timeSpentSeconds']/60)/60),11,7)
		endif
		cAccKey   	:=PadR(cAccKey,TamSX3("Z3_CODIGO")[1] )
		cAcntMstr 	:= cAccKey
		lInterno	:= .F.
		lNonBill	:= .T.
		lAccSZ3		:= .F.
		// Novas Validacoes - 15/04/24
		aIntBilA	:= {lInterno,lNonBill,cAccKey}
		aIntBilA	:= U_JrRgInt(cAcckey) // Retorno:{lInterno, lNonBill,cAccKey} (Account master(sz3) caso houver, senao retorna a mesma.)
		lInterno	:= aIntBilA[1]
		lNonBill	:= aIntBilA[2]
		cAccKey		:= aIntBilA[3]
		lAccSZ3		:= aIntBilA[4]
		cProdu		:= U_JrEcUsr(cUserId)
		if lNonBill
			cGerame		:='2'
		endif
		if lInterno
			cGerame		:='2'
		endif
		// Assis 230424
		if upper(alltrim(cOnRole)) == "NONE"
			if !(lInterno) .and. !(lNonBill)
				AdMSg(@cListaSem,"Role=NONE ")
			endif
		endif
		if !(lAccSZ3) .and. !Empty(cAccKey) .and. !Empty(cAcntMstr)
			AdMSg(@cListaSem,"Account nao encontrada na SZ3("+cAcntMstr+")")
			cAccKey := cAcntMstr
		endif
		cOnRole				:=upper(cOnRole)
		nTempoBil			:=val(cTempoBil)
		cOnCall				:=iif(cOnCall=='false','2','1')
		cCatCod				:=iif(lNonBill,'2','1')
		dDataIni			:=stod(strtran(cDataIni,'-',''))
		if lAccSZ3  //1168576
			aDatCN9			:= U_LFGetAcc(cAccKey,cProdu,cOnrole,cCliente,cGerame,dDataIni) // analisar , 11/04/2024
			nACCN9 			:=  len(aDatCN9)
			if nACCN9 == 1  .and. !(Empty(cAccKey))
				cCodEmp		:= aDatCN9[1,1] // Emp
				cCodFil		:= aDatCN9[1,2] // Filial
				cContrato 	:= aDatCN9[1,3]                  // := aDatCN9[3] // cContrato'
				cRevisao  	:= aDatCN9[1,4]                  // := aDatCN9[4] // cRevisao'
				cPlanilha	:= aDatCN9[1,8]
				nLimite		:= aDatCN9[1,9]
				cLojaCli	:= aDatCN9[1,10]
				lOutDtCntr	:= aDatCN9[1,11]
				cSituac		:= aDatCN9[1,12]
				dDtaStr		:= aDatCN9[1,5]
				dDtaEnc		:= aDatCN9[1,6]
				aRetEtc 	:= aDatCN9[1,7]
			elseif nACCN9 > 1
				AdMSg(@cListaSem," Account " + cAccKey + " in multiples contracts status Valid (05)")
				for  kk:= 1 to nACCN9
					AdMSg(@cListaSem," Contract/Company/Branch = >  " +aDatCN9[kk,3] + "/" + aDatCN9[kk,1] + "/" + aDatCN9[kk,2])
				next
			elseif nACCN9 == 0
				if empty(cAcntMstr)
					AdMSg(@cListaSem," Account " + cAccKey + ' not found in contracts. ' )
				endif
			endif
			// Assis nova regra caso tem ACCout,n'ao seja interno e contrato vazio = nao integrar  22/11/2024
			// caso ID 1169323- Contrato com data expirada e Finalizado Situacao '07'/'08', assim passando na Query que filtrra situacao '05'
			// Tambem teve o agravante que nao chagamos a ver, mas iria dar problema onde o usuario
			// digitou na ROLE a descricao do produto ao inves do Cod. de produto (itens contrato)
			// )5=Vigente;06=Paralisa.;07=Sol. Finaliza o;08=Finali
			if !(lInterno) .and. !(Empty(cAccKey)) .and. empty(cContrato)
				if  !(cSituac   == 'XX')
					if cSituac  == '07'
						//	AdMSg(@cListaSem,"No valid contract. Status 07 - Sol. Finalizacao (Start:" + dtoc(dDtaStr)+ "->End:" + dtoc(dDtaEnc)+")")
					elseif cSituac  == '08'
						//	AdMSg(@cListaSem,"No valid contract. Status 08 - Finalizado (Start:" + dtoc(dDtaStr)+ "->End:" + dtoc(dDtaEnc)+")")
					endif
				endif
			endif
			if lOutDtCntr // regrta dora das datas de Vigencia
				AdMSg(@cListaSem," ID in a no valid contract(Expired) Start:" + dtoc(dDtaStr)+ "->End:" + dtoc(dDtaEnc)+" " + cContrato  )
			endif
			aadd(aRetEtc,cOnRole)
		else
			aRetEtc:={}
		endif
		aRetCHKid 	:= U_ChkJrZ2(cWorkLogid)
		lOnlyPrbl	:= .F.  // Somente Problemas, Seme necessidade de Excluir
		lOnlyOne 	:= aRetCHKid[1]  // Somente em uma Base ?
		lNewWkr 	:= aRetCHKid[3]  // e um Novo Worklog Id ?
		aRetDpl:=aRetCHKid[2]  //cEmpresa,c_Brach,cContrato,cPedido,cMedicao,nRecSZ2
		if (lOnlyOne)           //  ##### ID SOMENTE EM UMA BASE  #####
			if !(lNewWkr)       // ID Ja EXISTENTE
				lTemPV :=!(empty(aRetDpl[1,4]))
				lTemMD := !(empty(aRetDpl[1,5]))
				//lPodeDel := (!(lTemMD) .and.!(lTEmPV))
				if (lTemMD .or. lTEmPV)
					AdMSg(@cListaSem,iif(lTemMD,"Medido("+aRetDpl[1,5]+") "," ")+iif(lTemPV,"PV("+aRetDpl[1,4]+") "," ")+iif(!(lTEmMD .and. lTemPV),"Exlcuir WorkLog na Base("+cCodEmp+")"," "))
					lOnlyPrbl:=.T.
				endif
				//else
				// 	aCmpit:={}
				// 	aCmpZ2:={}
				// 	_aParametros:=Array(4)
				// 	aadd(aCmpit,{'Z2_WORKLOG',cWorkLogid})
				// 	aadd(aCmpZ2,aCmpit)
				// 	_aParametros[2]:=aCmpZ2
				// 	_aParametros[1]:=aRetDpl[1,1]
				// 	_aParametros[3]:=aRetDpl[1,2]
				// 	_aParametros[4]:=.T.
				// 	xRetEC10:= Nil
				// 	conout("### LFJIRM2Z(Excluir) - STARTJOB - ID EM OUTRA BASE - EXCLUINDO O ANTERIOR "+ _aParametros[1]+ " Filial:"+ _aParametros[3] + " VLDWL" )
				// 	xRetEC10:=StartJob("U_ECO11",GetEnvServer(),.T.,_aParametros)
				// 	conout("### LFJIRM2Z(Exlcuir) - STARTJOB - FINALIZADA A EXCLUSAO NA EMPRESA "+ _aParametros[1]+ " Filial:"+ _aParametros[3] + " VLDWL" )
				// 	if !(Empty(xRetEC10))
				// 		AdMSg(@cListaSem,xRetEC10)
				// 	endif
				// endif
			endif
		else         //  #####  MESMO ID EM 2 BASES  #####
			cTxt:=""
			For nLk:=1 to len(aRetDpl)
				//cEmpresa,c_Brach,cContrato,cPedido,cMedicao,nRecSZ2
				lTemPV :=!(empty(aRetDpl[nLK,4]))
				lTemMD := !(empty(aRetDpl[nLk,5]))

				lIdAnothr:= !(cCodEmp == aRetDpl[nLk,1])
				lPodeDel := (!(lTemMD) .and.!(lTEmPV))


				if (lTemMD .or. lTEmPV)
					AdMSg(@cListaSem,"Id -> Base("+aRetDpl[nlk,1]+") "+iif(lTemMD,"Medido("+aRetDpl[1,5]+") "," ")+iif(lTemPV,"PV("+aRetDpl[1,4]+") "," "))
					lOnlyPrbl:=.T.
				else
					aCmpit:={}
					aCmpZ2:={}
					_aParametros:=Array(4)
					aadd(aCmpit,{'Z2_WORKLOG',cWorkLogid})
					aadd(aCmpZ2,aCmpit)
					_aParametros[2]:=aCmpZ2
					_aParametros[1]:=aRetDpl[nLk,1]
					_aParametros[3]:=aRetDpl[nLk,2]
					_aParametros[4]:=.T.
					xRetEC10:= Nil
					conout("### LFJIRM2Z - STARTJOB - ID EM OUTRA BASE - EXCLUINDO O ANTERIOR "+ _aParametros[1]+ " Filial:"+ _aParametros[3] + " VLDWL" )
					xRetEC10:=StartJob("U_ECO11",GetEnvServer(),.T.,_aParametros)
					conout("### LFJIRM2Z - STARTJOB - FINALIZADA A EXCLUSAO NA EMPRESA "+ _aParametros[1]+ " Filial:"+ _aParametros[3] + " VLDWL" )
					if !(Empty(xRetEC10))
						AdMSg(@cListaSem,xRetEC10)
					endif
				endif
			Next
		Endif
		aRetMNJ:=u_Chk2MNJ(cWorkLogid)
		if len(aRetMnj)>0
			if !(aRetMNJ[1])
				aRetDpl:=aRetMNJ[2]
				For nLk:=1 to len(aRetDpl)
					//cEmpresa,c_Brach,cContrato,cPedido,cMedicao,nRecSZ2
					lTemPV := !(empty(aRetDpl[nLK,4]))
					lTemMD := !(empty(aRetDpl[nLk,5]))
					nRecMnj:= aRetDpl[nLk,6]
					cMNJInt:= aRetDpl[nLk,7]
					if Empty(cMNJInt) .or. cMNJInt == "NAO"
						U_UptDel(cWorklogId,.T. /*lSz2*/,.T. /*lMz2*/,nRecMnj)
					endif
				Next
			endif
		endif
		GrvWL(cWorklogId,cAccKey,cCliente,dDataIni,cOnRole,nTempoBil,cOnCall,cGerame,cCatCod,cListaSem,cCodEmp,cCodFil,cUserId,cProdu,cContrato,cRevisao,cAcntMstr,aRetEtc,cPlanilha,cLojaCli,cOWorklog,lOnlyPrbl,cProjeto,cIssueId,nUniUptd,cUpter,cUsrMalU)
		FreeObj(oWLIDJS)
		lRet:=Empty(cListaSem)
	endif
return({cListaSem,cWorklogId,lRet,lOutDtCntr})


static function AdMSg(cVarMsg,cMsgAdic)
//	if !Empty(cVarMsg)
//		cVarMsg += CRLF
//	ENDIF
	cVarMsg += cMsgAdic
return



static function JRMGetID(cWorkLogid,lBusca)
	local aAreUPD := getarea()
	Local nRecSZ2:= 0
	Local aCmpRet := {}
	Local nXX := 1
	Local cCampo:= ''
	Local cDados := ''
	Local cQry := "SELECT R_E_C_N_O_ RECSZ2, SZ21.Z2_DATA,SZ21.Z2_PEDIDO Z2_PEDIDO,SZ21.Z2_MEDICAO Z2_MEDICAO,'01' EMPRESA "
	default lBusca := .F.
	cQry += "FROM  SZ2010 SZ21 (NOLOCK) "
	cQry += " WHERE SZ21.Z2_WORKLOG = '"+cWorklogId+"' AND SZ21.D_E_L_E_T_<>'*'"
	if MsFile('SZ2020')
		cQry += "Union "
		cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ22.Z2_DATA,SZ22.Z2_PEDIDO Z2_PEDIDO,SZ22.Z2_MEDICAO Z2_MEDICAO,'02' EMPRESA "
		cQry += "FROM  SZ2020 SZ22 (NOLOCK) "
		cQry += " WHERE SZ22.Z2_WORKLOG = '"+cWorklogId+"' AND SZ22.D_E_L_E_T_<>'*'"
	endif
	if MsFile('SZ2030')
		cQry += "Union "
		cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ23.Z2_DATA,SZ23.Z2_PEDIDO Z2_PEDIDO,SZ23.Z2_MEDICAO Z2_MEDICAO,'03' EMPRESA "
		cQry += "FROM  SZ2030 SZ23 (NOLOCK) "
		cQry += " WHERE SZ23.Z2_WORKLOG = '"+cWorklogId+"' AND SZ23.D_E_L_E_T_<>'*'"
	endif
	if MsFile('SZ2050')
		cQry += "Union "
		cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ25.Z2_DATA,SZ25.Z2_PEDIDO Z2_PEDIDO,SZ25.Z2_MEDICAO Z2_MEDICAO,'05' EMPRESA "
		cQry += "FROM  SZ2050 SZ25 (NOLOCK) "
		cQry += " WHERE SZ25.Z2_WORKLOG = '"+cWorklogId+"' AND SZ25.D_E_L_E_T_<>'*'"
	endif
	If Select("TMP") <> 0
		DBSelectArea("TMP")
		TMP->( DBCloseArea() )
	EndIf
	TCQUERY cQry NEW ALIAS "TMP"
	dbSelectArea("TMP")
	cMedicao := alltrim(TMP->Z2_MEDICAO)
	cPedido  := alltrim(TMP->Z2_PEDIDO)
	//dData    := STOD(TMP->Z2_DATA)
	nRecSZ2  := TMP->RECSZ2
	TMP->( dbCloseArea() )
	if nRecSZ2 > 0
		if !Empty(cMedicao)
			aadd(aCmpRet,{'M2Z_MEDICA',cMedicao})
		endif
		if !Empty(cPedido)
			aadd(aCmpRet,{'M2Z_PEDIDO',cPedido})
		endif
		if len(aCmpRet) > 0
			ProcessMessages() // FORcA O DESCONGELAMENTO DO SMARTCLIENT
			nRecMNJ:=M2Z->(recno())
			M2Z->(DbSetOrder(1))
			if M2Z->(DbSeek(cWorklogId))
				if Reclock("M2Z",.F.)
					For nXX:= 1 to len(aCmpRet)
						cCampo :=aCmpRet[nXX,1]
						cDados :=aCmpRet[nXX,2]
						M2Z->(&cCampo) := cDados
					Next
					M2Z->(MSUNLOCK())
				endif
			endif
			M2Z->(DbGoto(nRecMNJ))
			// if !Empty(dData)
			// 	aadd(aCmpRet,{'Z2_DATA',dData})
			// endif
		endif
	endif
	restarea(aAreUPD)
return(aCmpRet)


static function SZ2M2Z(dDtaIni,dDtaFim,oSay)
	local aAreUPD := getarea()
	Local aCmpRet := {}
	Local cQry := ""
	Local nRecMNJ:=M2Z->(recno())
	Local cProblem := ''
	cQry := "SELECT R_E_C_N_O_ RECSZ2, SZ21.Z2_DATA,SZ21.Z2_PEDIDO Z2_PEDIDO,SZ21.Z2_MEDICAO Z2_MEDICAO,'01' EMPRESA,SZ21.Z2_WORKLOG Z2_WORKLOG "
	cQry += "FROM  SZ2010 SZ21 (NOLOCK) "
	cQry += " WHERE SZ21.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ21.Z2_MEDICAO<>'' AND SZ21.D_E_L_E_T_<>'*'"
	if MsFile('SZ2020')
		cQry += "Union "
		cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ22.Z2_DATA,SZ22.Z2_PEDIDO Z2_PEDIDO,SZ22.Z2_MEDICAO Z2_MEDICAO,'02' EMPRESA,SZ22.Z2_WORKLOG Z2_WORKLOG "
		cQry += "FROM  SZ2020 SZ22 (NOLOCK) "
		cQry += " WHERE SZ22.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ22.Z2_MEDICAO<>'' AND SZ22.D_E_L_E_T_<>'*'"
	endif
	if MsFile('SZ2030')
		cQry += "Union "
		cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ23.Z2_DATA,SZ23.Z2_PEDIDO Z2_PEDIDO,SZ23.Z2_MEDICAO Z2_MEDICAO,'03' EMPRESA,SZ23.Z2_WORKLOG Z2_WORKLOG "
		cQry += "FROM  SZ2030 SZ23 (NOLOCK) "
		cQry += " WHERE SZ23.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ23.Z2_MEDICAO<>'' AND SZ23.D_E_L_E_T_<>'*'"
	endif
	if MsFile('SZ2050')
		cQry += "Union "
		cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ25.Z2_DATA,SZ25.Z2_PEDIDO Z2_PEDIDO,SZ25.Z2_MEDICAO Z2_MEDICAO,'05' EMPRESA,SZ25.Z2_WORKLOG Z2_WORKLOG "
		cQry += "FROM  SZ2050 SZ25 (NOLOCK) "
		cQry += " WHERE SZ25.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ25.Z2_MEDICAO<>'' AND SZ25.D_E_L_E_T_<>'*'"
	endif

	If Select("TMPZ2M2") <> 0
		DBSelectArea("TMPZ2M2")
		TMP->( DBCloseArea() )
	EndIf
	TCQUERY cQry NEW ALIAS "TMPZ2M2"
	nRecTMP:=0
	dbSelectArea("TMPZ2M2")
	COUNT TO nRecTMP
	TMPZ2M2->(DbGoTop())
	nkk:=0
	Do while !(TMPZ2M2->(eof()))
		cMedicao   	:= alltrim(TMPZ2M2->Z2_MEDICAO)
		cPedido    	:= alltrim(TMPZ2M2->Z2_PEDIDO)
		cBase 		:= TMPZ2M2->EMPRESA
		cWorklogId 	:= TMPZ2M2->Z2_WORKLOG
		nkk++
		if (!(Empty(cMedicao))  .or. !(Empty(cPedido)))
			oSay:SetText("Update ID "+cWorklogId+" - Base("+cBase+") ("+alltrim(cValtochar(nkk))+"/"+alltrim(cValtochar(nRecTMP))+")")
			if mod(nkk,10) == 0
				ProcessMessages() // FORcA O DESCONGELAMENTO DO SMARTCLIENT
			endif
			M2Z->(DbSetOrder(1))
			if M2Z->(DbSeek(cWorklogId))
				if Reclock("M2Z",.F.)
					M2Z->M2Z_PEDIDO := cPedido
					M2Z->M2Z_MEDICA:= cMedicao
					M2Z->(MsUnlock())
				endif
			else
				cProblem:=GETWLID(cWorklogId)
			endif
		endif
		TMPZ2M2->(DbSkip())
	enddo
	TMPZ2M2->( dbCloseArea() )
	M2Z->(DbGoto(nRecMNJ))
	restarea(aAreUPD)
return(aCmpRet)

User Function ViewZ3(cAccKey)
	Local cTextA := "Visualizar Accout "+alltrim(cvaltochar(cAccKey))
	Local cTextB := "Abrindo Visualizacao de Account ID"
	Local aArea := FWGetArea()
	Local cFunBkp := FunName()
	DbSelecTArea("SZ3")
	SZ3->(DBSetOrder(1))
	IF SZ3->(DBSeek(xFilial("SZ3")+cAccKey))
		SetFunName("ECOA040")
		FwMsgRun(Nil,{||FwExecView(cTextA,"ECOA040",MODEL_OPERATION_VIEW,,{|| .T.}) },Nil,cTextB)
		SetFunName(cFunBkp)
	endif
	FWRestArea(aArea)
Return

User Function ContrV(nRecno)
	Local cModel	:= ''
	Local lRet		:= .F.
	local cContr:=''
	Local cRevis:=''
	Local aArea := FWGetArea()
	Local cFunBkp := FunName()
	if M2Z->(Recno()) <> nRecno
		M2Z->(DbGoto(nRecno))
	endif
	if !(M2Z->(eof()))
		cContr:=M2Z->M2Z_CONTRA
		cRevis:=M2Z->M2Z_REVISA
		CN9->(DbsetOrder(1))
		lRet:= CN9->( DbSeek(xFilial("CN9")+cContr+cRevis))
		If lRet
			DbSelectArea("CN9")
			CNA->(dbSetOrder(1))
			CNA->( DbSeek( FWxFilial("CNA",CN9->CN9_FILCTR) + CN9->(CN9_NUMERO + CN9_REVISA)))
			CNF->(dbSetOrder(2))
			CNF->(DbGotop())
			CNF->(dbSeek(xFilial("CNF")+ cContr+cRevis))
			SetFunName("CNTA300")
			cModel := "CNTA301"
			FwMsgRun(Nil,{||FWExecView("Visualizar",cModel,MODEL_OPERATION_VIEW,,{|| .T.}) },Nil,"Abrindo Visualizacao do Contrato... Aguarde")
			SetFunName(cFunBkp)
		EndIf
	endif
	FWRestArea(aArea)
Return

Static Function TTM2Z(dDtaINI,dDtaFIM,cReadAcc)
	Local aArrRet	:= {}
	Local cQry		:= ''
	Local aGetArr:=getarea()
	default cReadAcc:= ''
	cQry:=" SELECT MJIRA.ACCOUNT, SUM(MJIRA.HORAS) AS HORAS, COUNT(MJIRA.WLIDWORK) AS QTD "
	cQry+=" FROM "
	cQry+=" ( "
	cQry+=" SELECT M2Z.M2Z_MASTER AS ACCOUNT, ROUND(M2Z.M2Z_HORAS, 6) AS HORAS, M2Z.M2Z_IDWORK AS WLIDWORK FROM M2Z010 M2Z (NOLOCK) "
	cQry+=" WHERE M2Z.D_E_L_E_T_<>'*'  "
	if len(alltrim(cReadAcc)) >0
		cQry += " AND M2Z.M2Z_MASTER = '"+ cReadAcc+"' "
	endif
	cQry += " AND M2Z.M2Z_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND M2Z.M2Z_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += " ) AS MJIRA "
	cQry += " GROUP BY MJIRA.ACCOUNT "
	If Select("TMPJR") <> 0
		DBSelectArea("TMPJR")
		TMPJR->( DBCloseArea() )
	EndIf
	TCQUERY cQry NEW ALIAS "TMPJR"
	TMPJR->(DbGotop())
	if !(TMPJR->(eof()))
		Do while !(TMPJR->(eof()))
			aadd(aArrRet,{TMPJR->(ACCOUNT),TMPJR->(HORAS),TMPJR->(QTD)})
			TMPJR->(DbSkip())
		Enddo
	endif
	TMPJR->(DBCloseArea())
	restarea(aGetArr)
return(aArrRet)

Static Function MontaLstB(aMaior,_cCapt,CTITULO,aArrJir,nTOTJIR)
	Local nMM
	Local nEle:=len(aMaior)
	Local NTOTHOT := 0
	Local aMenor := aArrJir
	aBkMaior:=aMaior
	aBkJira :=aArrJir
	cCapMai:="M2Z"
	cCapMen:="Jira"
	if len(aMaior) < len (aArrJir)
		aMaior:=aArrJir
		aMenor:=aBkMaior
		cCapMai:="Jira"
		cCapMen:="M2Z"
	endif
	nEle:=len(aMaior)
	aHeadLst:={_cCapt,cCapMen+'(h)',cCapMai+'(h)'}
	aListBox1:={}
	if nEle >0
		For nMM:=1 to nEle
			cAccSeek:=aMaior[nMM,1]
			nScan := 0
			If (nScan := aScan(	aMenor, { |x| 	alltrim(x[1]) == alltrim(cAccSeek) }))  >  0
				aadd(aListBox1,{cAccSeek,Transform(aMenor[nScan,2],'@E 99,999.99'),Transform(aMaior[nMM,2],'@E 99,999.99')})
			else
				aadd(aListBox1,{cAccSeek,'NOT EXIST',Transform(aMaior[nMM,2],'@E 99,999.99')})
			endif
			NTOTHOT+=iif((cCapMai == "M2Z"),aMaior[nMM,2],iif(nScan >0,aMenor[nScan,2],0))
		NExt
		Define MSDialog  oDlgTemp Title cTitulo From 0, 0 To 280, 395 Pixel
		oDlgTemp:cToolTip := "Tela Com Totais de Horas Entre datas "

		@ C(005),C(005) ListBox oListBox1 Fields HEADER _cCapt,cCapMen+'(h)',cCapMai+'(h)'  Size C(120),C(80) Of oDlgTemp Pixel ColSizes 20,20,20
		oListBox1:aHeaders:=aHeadLst
		oListBox1:SetArray( aListBox1 )
		oListBox1:bLine := { || { aListBox1[ oListBox1:nAT, 01 ], aListBox1[ oListBox1:nAT, 02 ], aListBox1[ oListBox1:nAT, 03 ]} }


		@ 113, 5 Say oSay Prompt "Total(h) M2Z : "+ Transform(nTotHot,'@E 999,999.99') Size  100, 08 Of oDlgTemp Pixel
		@ 125, 5 Say oSay Prompt "Total(h) JIRA: "+ Transform(nTOTJIR,'@E 999,999.99') Size  100, 08 Of oDlgTemp Pixel

		@ 135, 5 Button oButCanc Prompt "Sair"   Size 32, 12 Pixel Action (oDlgTemp:End() ) ;
			Message "Sair da janela" Of oDlgTemp

		Activate MSDialog oDlgTemp Center

	endif
Return



User function HaveLog(cIDWORK)
	Local nTamM2X		:= TamSX3("M2Z_IDWORK")[1]
	local aSavSel:= M2X->(FwGetarea())
	local lTEmLog	:=(M2X->(Dbseek(PADR(cIDWORK,nTamM2X))))
	FwRestArea(aSavSel)
return(lTemLog)

static function GoTulTip
	Local cMsgPrb	:= ''
	Local cWrkId 	:= ''
	Local cMsg 		:= ''
	cMsgPrb	:= alltrim(M2Z->M2Z_PROBLE)
	cWrkId 	:= M2Z->M2Z_IDWORK
	cMsg 		:= 'Id : '+ cWrkID + CRLF+ 'Problema: '+ cMsgPrb
	oBrwM2Z:OBROWSE:cToolTip := cMsg
return

Static Function MenuPop(o,x,y)
	Local oMenu as object
	Local oMenuItem := {}
	Local cMsgPrb	:= alltrim(M2Z->M2Z_PROBLE)
	Local cWrkId 	:= M2Z->M2Z_IDWORK
	Local cUsuario	:= M2Z->M2Z_USERID
	Local  nTamM2X		:= TamSX3("M2Z_IDWORK")[1]
	local lTEmLog	:=(M2X->(Dbseek(PADR(cWrkId,nTamM2X))))
	MENU oMenu POPUP
	if len(cMsgPrb) > 0
		aAdd( oMenuItem, MenuAddItem('('+cWrkId+')-Mostrar Problema' ,,, .T.,,,, oMenu,{ || Alert('Problema :' + CRLF + cMsgPrb) },,,,,{|| .T.} ) )
	endif
	if lTEmLog
		aAdd( oMenuItem, MenuAddItem('Log ID ' ,,, .T.,,,, oMenu,{ || U_M2ZLOG(cWrkID,cUsuario) },,,,,{|| .T.} ) )
	endif
	if !(Empty(M2Z->M2Z_EC10))
		aAdd( oMenuItem, MenuAddItem('Account View' ,,, .T.,,,, oMenu,{ || U_ViewZ3(M2Z->M2Z_EC10)    						},,,,,{|| .T.} ) )
	endif
	if (!(Empty(M2Z->M2Z_CONTRA)) .and. (M2Z->M2Z_EMPRE == cEmpAnt))
		aAdd( oMenuItem, MenuAddItem('Contract View' ,,, .T.,,,, oMenu,{ || U_ContrV(M2Z->(Recno()))    						},,,,,{|| .T.} ) )
	endif
	if (M2Z->M2Z_INTEGR == 'NAO')
		aAdd( oMenuItem, MenuAddItem("Integrar este ID/Account?"    ,,, .T.,,,, oMenu,{ || U_M2Z2SZ2()  						},,,,,{|| .T.} ) )
		aAdd( oMenuItem, MenuAddItem("Integrar Todos Aptos ?"    ,,, .T.,,,, oMenu,{ || U_M2Z2SZ2(.T.)  						},,,,,{|| .T.} ) )
	endif
	aAdd( oMenuItem, MenuAddItem('View Json'      		,,, .T.,,,, oMenu,{ || U_LFVwJsn('M2Z','M2Z_JSON')  		},,,,,{|| .T.} ) )
	aAdd( oMenuItem, MenuAddItem("Check Issue "    ,,, .T.,,,, oMenu,{ || U_LFCnfIss(M2Z->M2Z_DATA,M2Z->M2Z_ISSUE)	},,,,,{|| .T.} ) ) // Funcoes encontran-se no fonte LeefAudit.prw
	LeefMnuJir(@oMenuItem,@oMenu)
	ENDMENU
	oMenu:Activate(x, y - 180, o)
Return( Nil )

static function LeefMnuJir(oMenuItem,oMenu)
	if  u_leefer()
		lTemJirAdt:= FINDFUNCTION("U_LFJIRADT")
		lTemJToken:= FINDFUNCTION("U_JIRATKN")
		if (lTemJToken .or. lTemJirAdt)
			nPosSubm:=len(oMenuItem)+1
			aAdd( oMenuItem, MenuAddItem("Leef Tools" 					,,, .T.,,,, oMenu     			,{ ||							},,,,,{|| .T.} ) )
			if lTemJirAdt
				aAdd( oMenuItem, MenuAddItem("Audit Jira (So Leefers)"     	,,, .T.,,,, oMenuItem[nPosSubm]	,{ || U_LFJirAdt(M2Z->M2Z_ISSUE)},,,,,{|| .T.} ) ) // Funcoes encontran-se no fonte LeefAudit.prw
			endif
			if lTemJToken
				aAdd( oMenuItem, MenuAddItem("EndPoint /Token (So Leefers)"	,,, .T.,,,, oMenuItem[nPosSubm]	,{ || U_JIRATKN()  				},,,,,{|| .T.} ) ) // Funcoes encontran-se no fonte LEEFJTKN.prw
			endif
		endif
	endif
Return

User Function VERIDDEL
	local aGetJIRA  := getArea()
	Private oSay 		:= Nil
	Private cCadastro	:= 'Listar ID WorkLog Excluidos '
	Private lOnlynotI   := .F.
	Private dDataIni,dDataFim
	cHora		:= TIME()
	dData		:= date()
	aRet 		:= {}
	aPrmBox	:= {}
	aAdd(aPrmBox, {1, "Excluidos desde " ,  dData,  "", ".T.", "", ".T.", 80,  .F.})
	if ParamBox(aPrmBox, cCadastro , @aRet, /*bOk*/, /*aButtons*/, /*lCentered*/, /*nPosx*/, /*nPosy*/, /*oDlgWizard*/, /*cLoad*/, .F., .F.)
		dDataIni	:= aRet[1]
		if  Empty( dDataIni )
			MsgStop( 'Informe  a data inicial !', cCadastro )
		else
			FwMsgRun(NIL, {|oSay| U_LfIdDel(dDataIni,Nil,oSay)}, "Processing", "Starting process...")
		EndIf
	EndIf
	restarea(aGetJIRA)
return

User Function SCHDM2Z(aParam)
	Local cHoraIni 	:= "00:30:00"
	Local dDataIni 	:= date()
	Local cInTime	:= TIME()
	Local cLock 	:= 'SCHDM2Z'
	private lAuto	:= ( ValType(aParam) = "A" )
	cHoraIni 		:= DecTime(cInTime,0,30, 0)
	if lAuto
		RpcClearEnv()
		RPCSETTYPE(3) // para nao consumir licencas
		Conout(' U_SCHDM2Z - Iniciando busca por Deleted aParam__ 1-' + aParam[1] + '  2-'+ aParam[2])
		If RpcSetEnv( aParam[1],aParam[2],,,"FIN","SCHDM2Z",{"SZ3","M2Z","M2X","SZ2"},,,,)
			If LockByName(cLock,.F.,.F.)
				conout("## e-Core - WorkLogId Excluido - U_SCHDM2Z(LFJIRM2Z) - #### START IN " + cInTime + " #####  # SCHEDULE #")
				Conout("## e-Core - U_SCHDM2Z -> Executando em "+dtoc(date()) + ' '+ TIME()+ " - Busca de WorkLog deleteados desde :" + cHoraIni)
				U_LfIdDel(dDataIni,cHoraIni,Nil)
				conout("## e-Core - WorkLogId Excluido - U_SCHDM2Z(LFJIRM2Z) - #### END IN " + TIME() + " #####  # SCHEDULE #")
				conout("## e-Core - WorkLogId Excluido - U_SCHDM2Z(LFJIRM2Z) - #### TEMPO EXECUcaO "+ELAPTIME(cInTime, TIME())  + " #####  # SCHEDULE #")
			else
				CONOUT("Controle de Semafaro Jira(M2Z) - Requisicao Bloqueada, Rotina ja esta em Execucao Chave-semafaro('"+cLock+"'). Aguarde alguns minutos e tente novamente.")
			endif
			UnLockByName(cLock,.F.,.F.)
		else
			Conout('U_SCHDM2Z - PROBLEMAS AO ABRIR A EMPRESA  -> aParam__ 1-' + aParam[1] + '  2-'+ aParam[2])
		endif
		RpcClearEnv()
	endif
Return

User Function SCHJM2Z(aParam)
	//Local lOnlynotI := .T.
	Local dDataIni  := date()
	local lSchedul	:= .T.
	Local cLock := 'SCHGJIRA'
	RpcClearEnv()
	RPCSETTYPE(3) // para nao consumir licencas
	Conout('U_SCHJM2Z - aParam__ 1-' + aParam[1] + '  2-'+ aParam[2])
	If RpcSetEnv( aParam[1],aParam[2],,,"GCT","U_SCHJM2Z",{"SZ3","M2Z","M2X","SZ2"},,,,)
		If LockByName(cLock,.F.,.F.)
			Conout("U_SCHJM2Z -> Executando em "+dtoc(date()) + ' '+ TIME()+ " -Verificando Worklogs.")
			WLDifAcn(dDataIni,dDataIni,Nil,lSchedul)
		else
			CONOUT("Requisicao Bloqueada, Ja existe uma busca de Worklog em execucao, Aguarde alguns minutos e tente novamente.Controle de Semafaro Jira(M2Z)")
		endif
		UnLockByName(cLock,.F.,.F.)
	endif
	Conout("U_SCHJM2Z -> Stoping "+dtoc(date()) + ' '+ TIME())
	RpcClearEnv()
return


User Function SCHUM2Z(aParam)
	Local dDataIni  := date()
	Local cLock := 'SCHUM2Z'
	RpcClearEnv()
	RPCSETTYPE(3) // para nao consumir licencas
	conout('## e-Core - U_SCHUM2Z - Iniciando busca por Updated aParam__ 1-' + aParam[1] + '  2-'+ aParam[2])
	If RpcSetEnv( aParam[1],aParam[2],,,"GCT","U_SCHUM2Z",{"SZ3","M2Z","M2X","SZ2"},,,,)
		If LockByName(cLock,.F.,.F.)
			cHora := DecTime(time(),0,30, 0)
			conout("## e-Core - U_SCHUM2Z -> Executando em "+dtoc(date()) + ' '+ TIME()+ " - Busca de WorkLog atualizados desde :" + cHora)
			M2ZAtu(cLock,dDataIni,cHora,Nil,Nil)
			conout("## e-Core - U_SCHUM2Z -> Termino em "+dtoc(date()) + ' '+ TIME())
		else
			CONOUT("Requisicao Bloqueada, Ja existe uma busca de Worklog em execucao, Aguarde alguns minutos e tente novamente.Controle de Semafaro Jira(M2Z)")
		endif
		UnLockByName(cLock,.F.,.F.)
	endif
	Conout("U_SCHUM2Z -> Stoping "+dtoc(date()) + ' '+ TIME())
	RpcClearEnv()
return

User Function AD2JU
	Local aJU2AD :={}
	oFile := FWFileReader():New('\BankTemplates\userjira\JIRAUSER.TXT')
	if (oFile:Open())
		while (oFile:hasLine())
			aadd(aJU2AD,StrTokArr2(oFile:GetLine(),";", .T.))
		end
	endif
	oFile:Close()
return(aJU2AD)





