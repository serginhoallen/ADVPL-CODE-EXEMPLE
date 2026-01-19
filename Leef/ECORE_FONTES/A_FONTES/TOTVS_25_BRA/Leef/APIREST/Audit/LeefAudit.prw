#include 'protheus.ch'
#include 'protheus.ch'
#Include "FwMvcDef.CH"
#include "APWIZARD.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

User Function LFJirAdt(cParIssue)
	Local aActn			:={}
	Local aCtgry		:={}
	Local cUser    		:= space(20)
	Local dDATde   		:= date()-60
	Local dDATate  		:= Ctod('')
	Local cIssue   		:= space(10)
	Local cProjeto 		:= space(20)
	Local lHasButton 	:= .T.
	Local cJiraTkn  	:= space(60)
	Local cJiraEdP    	:= space(60)
	Local lTemChvCx 	:= .F.

	default cParIssue 	:= space(10)
	Private cUIdAudit 	:= ''
	Private lUsrAudit	:= .F.
	Private cCombo1		:= ''
	Private cCombo2		:= ''
	Private aDados 		:= {}
	Private aHeader		:= {}
	Private aRetAudit 	:= {}
	Private oSay 		:= Nil
	Private oLBAudit 	:= Nil
	Private lRunDblClick:= .T.
	Private ahedAudt 	:= {'Author','Categoria','Ação','Data','Hora',"IpOrigem","Sistema","Metodo",'(a)It.Afetados','(a)Atributos Extra'}
	cIssue := cParIssue

	aAdd(aCtgry,"None")
	aAdd(aCtgry,"login")
	aAdd(aCtgry,"dvcs")
	aAdd(aCtgry,"Auditing")
	aAdd(aCtgry,"permissions")
	aAdd(aCtgry,"issue")
	aAdd(aCtgry,"search")

	aAdd(aActn,"None")
	aAdd(aActn,"Audit Log search performed")
	aAdd(aActn,"User login successful")
	aAdd(aActn,"Scheduled sync of organizations performed")
	aAdd(aActn,"Access to issue denied")
	aAdd(aActn,"Issue created")
	aAdd(aActn,"JQL search performed")
	aAdd(aActn,"Access to project denied")
	aAdd(aActn,"Comment added to issue")
	aAdd(aActn,"Issue link created")
	aAdd(aActn,"Issue link deleted")
	aAdd(aActn,"Issue deleted")
	aAdd(aActn,"Request type updated")
	aAdd(aActn,"Field removed from the screen's tab")
	aAdd(aActn,"Object schema role membership changed")
	aAdd(aActn,"Secure admin access granted")
	cCombo1	:= aCtgry[1]
	cCombo2	:= aActn[1]
	if !(lUsrAudit:=(Leefer() .or. (RetCodUsr() == '000000')))
		FWAlertinfo("Acesso não autorizado ao Leef Audit Jira", "LAJ - Leef Audit Jira")
		return
	endif
	cJiraTkn  	:= padr(U_GETOKEN(.F.) ,60)
	cJiraEdP    := padr(U_GETUENDP(.F.),60)
	lTemChvCx 	:= (!(empty(alltrim(cJiraEdP))) .and. !(empty(alltrim(cJiraTkn))))
	if !(lTemChvCx)
		FWAlertWarning("Sem dados de Conexão , EndPoint da API e Token de usuário com permissão de Audit na API."+ CRLF + "Informe o EndPoint e Token valido.","Leef Audit Jira")
		U_JIRATKN()
		cJiraTkn  	:= padr(U_GETOKEN(.F.) ,60)
		cJiraEdP    := padr(U_GETUENDP(.F.),60)
		lTemChvCx 	:= (!(empty(alltrim(cJiraEdP))) .and. !(empty(alltrim(cJiraTkn))))
		if !(lTemChvCx)
			FWAlertError("Problema ao ler os dados dos Parâmetros: EndPoint e Token.","Leef Audit Jira")
			return
		endif
	endif
	SetPrvt("oDlg1","oGrp1","oSay1","oSay2","oBmp1","oSay4","oSay3","oSay5","oSay6","oSay7","oCBox1","oCBox2")
	SetPrvt("oGet2","oGet3","oGet4","oGet5","oFld1","oGrp2","oBtn1","oBtn2","oBtn3","oBtn4","oGet1","oBmp2")
	oDlg1      := MSDialog():New( 092,232,615,989,"Audit JIIRA",,,.F.,,,,,,.T.,,,.T. )
	oGrp1      := TGroup():New( 005,004,095,290,"  Parâmetros da Consulta  ",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oBmp2      := TBitmap():New( 015,195,70,28,,"LeefLogo.png",.T.,oGrp1,,,.F.,.T.,,"",.T.,,.T.,,.F. )
	oBmp1      := TBitmap():New( 055,195,76,026,,"jiralogo.png",.t.,oGrp1,,,.F.,.T.,,"",.T.,,.T.,,.F. )
//	oBmp2      := TBitmap():New( 015,195,70,28,,"\jira\GLeefLogo.png",.T.,oGrp1,,,.F.,.T.,,"",.T.,,.T.,,.F. )
//	oBmp1      := TBitmap():New( 055,195,76,026,,"\jira\jiralogo.png",.t.,oGrp1,,,.F.,.T.,,"",.T.,,.T.,,.F. )

	oSay3      := TSay():New( 018,008,{||"From  :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,023,008)
	oGet2      := TGet():New( 017,040,{|u| if(PCount()>0,dDATde:=u,dDATde)}     ,oGrp1,060,008,'',          ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dDATde",, ,,lHasButton  )

	oSay5      := TSay():New( 030,008,{||"To :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,023,008)
	oGet3      := TGet():New( 029,040,{|u| if(PCount()>0,dDATate:=u,dDATate)}   ,oGrp1,060,008,'',          ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dDATate",,,,lHasButton  )

	oSay1      := TSay():New( 042,008,{||"Category :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,027,008)
	oCBox1     := TComboBox():New( 041,040,{|u|if(PCount()>0    , cCombo1     :=u, cCombo1     )},aCtgry ,097,010,oGrp1  ,,{|| /*TrocaDif(cCombo1)*/ },,,,.T.,,,,,,,,,'cCombo1')

	oSay2      := TSay():New( 055,008,{||"Action :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
	oCBox2     := TComboBox():New( 0053,040,{|u|if(PCount()>0    , cCombo2     :=u, cCombo2     )},aActn  ,097,010,oGrp1  ,,{|| /*TrocaDif(cCombo2)*/ },,,,.T.,,,,,,,,,'cCombo2')

	oSay6      := TSay():New( 067,008,{||"Issue :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,028,008)
	oGet4      := TGet():New( 065,040,{|u| if(PCount()>0,cIssue:=u,cIssue)}     ,oGrp1,097,008,'',          ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cIssue",,)

	oSay7      := TSay():New( 079,008,{||"Project :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,028,008)
	oGet5      := TGet():New( 077,040,{|u| if(PCount()>0,cProjeto:=u,cProjeto)} ,oGrp1,097,008,'',          ,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cProjeto",,)

	oGrp2      := TGroup():New( 005,295,095,368," Ações ",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
	oBtn3      := TButton():New( 015,300,"Consultar Issue"      ,oGrp2,{|| U_LFCnfIss(date(),cIssue)},063,012,,,,.T.,,"",,,,.F. )
	oBtn1      := TButton():New( 035,300,"Busca dados Auditoria",oGrp2,{|| FwMsgRun(NIL, {|oSay| FreeOBj(oLBAudit), aRetAudit:=APIConex(dDATde,dDATate,cIssue,cProjeto,aActn[oCBox2:nAt],aCtgry[oCBox1:nAt],cUser,oSay), montagem()  }, "Processing", "Geting Audit Data.") },063,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 055,300,"Sair"                 ,oGrp2,{|| oDlg1:end()},063,012,,,,.T.,,"",,,,.F. )

//	oBtn4      := TButton():New( 035,300,"Consultar User "      ,oGrp2,{||},063,012,,,,.T.,,"",,,,.F. )
//	oBtn1      := TButton():New( 055,300,"Busca dados Auditoria",oGrp2,{|| FwMsgRun(NIL, {|oSay| FreeOBj(oLBAudit), aRetAudit:=APIConex(dDATde,dDATate,cIssue,cProjeto,aActn[oCBox2:nAt],aCtgry[oCBox1:nAt],cUser,oSay), montagem()  }, "Processing", "Geting Audit Data.") },063,012,,,,.T.,,"",,,,.F. )
	oBtn4      := TButton():New( 075,300,"Configuração"         ,oGrp2,{|| U_JIRATKN() },063,012,,,,.T.,,"",,,,.F. )

//	aRetAudit:=APIConex(dDATde,dDATate,cIssue,cProjeto,aActn[oCBox2:nAt],aCtgry[oCBox1:nAt],cUser,oSay)
//	montagem()
	oBtn3:Disable()  // Issue
	oDlg1:Activate(,,,.T.)
	FreeOBj(oLBAudit)
	FreeObj(oDlg1)


REturn

static function CarctHttp()
	Local aChgCarct := {}
	aadd(aChgCarct,{',','%2C'})
	aadd(aChgCarct,{':','%3A'})
	aadd(aChgCarct,{' ','%20'})
return(aChgCarct)



Static Function APIConex(dDtFrom,dDtTo,cIssue,cProjeto,cVarActn,cVarCtgr,cUserId,oSay)
	Local bObject 	    := {|| JsonObject():New()}
	Local oCnxApiAdt    := Nil
	Local UrlAudit	    := "auditing/1.0/events?"
	Local cFromTSMP	    := ''
	Local cToTSMP	    := ''
	Local cVarAftObj    := ''
	Local cVarLimt	    := "1000"
	Local cVarSep       := "&"
	Local nkk           := 0
	//Local nLL           := 0
	Local cVaruserIds   := ''
	//Local cNUserId      := ''
	Local cVarQryPar    := ''
	Local aChgCarct 	:= CarctHttp()
	Local oRegJson      := Nil
	Local cTmStmp       := ''
	Local cNome         := ''
	Local cNumId        := ''
	Local cIpOrig       := ''
	Local cSystem       := ''
	Local cMetodo       := ''
	Local cCatgr        := ''
	Local cAction       := ''
	Local aLogAudit		:={}
	Local lUltPag		:= .F.
	Local lSay			:= .F.
	Local cNxtPgLnk		:= ''

	Default dDtFrom     := date()
	Default dDtTo       := date()
	Default cVarActn 	:= '' // "Issue deleted"
	Default cVarCtgr 	:= "issue"
	Default cUserId     := ''
	Default oSay := Nil
	lSay := !(oSay==Nil)
	if lSay
		ctxt:='Standardizing search variables'
		oSay:SetText(ctxt)
		ProcessMessages()
	endif

	if !(Empty(cProjeto))
		cVarQryPar := "PROJECT," + alltrim(cProjeto)
	endif
	if !(Empty(cIssue))
		cVarQryPar   := "ISSUE," + alltrim(cIssue)
	endif
	cVarAftObj	:=cVarQryPar
	cVaruserIds := ''
	cFromTSMP	:= FWDateto8601(dDtFrom)+"T00:00:01.000000000Z"
	if !(empty(dDtTo))
		cToTSMP	    := FWDateto8601(dDtTo)+"T23:59:59.000000000Z"
	endif

	cVarLimt	:= "1000"
	cQryPrm:="from="+cFromTSMP
	if !(Empty(cToTSMP))
		cQryPrm+=cVarSep+"to="+cToTSMP
	endif
	if !(Empty(cVarActn)) .and.!(upper(alltrim(cVarActn)) == 'NONE')
		cQryPrm+=cVarSep+"actions="+cVarActn
	endif
	if !(Empty(cVarCtgr)) .and.!(upper(alltrim(cVarCtgr)) == 'NONE')
		cQryPrm+=cVarSep+"categories="+cVarCtgr
	endif
	if !(Empty(cVarAftObj))
		cQryPrm+=cVarSep+"affectedObject="+cVarAftObj
	endif
	if !(Empty(cUIdAudit)) .and. !(alltrim(cUIdAudit) == "NULO")
		cQryPrm+=cVarSep+'userIds='+cUIdAudit
	endif
	if !(Empty(cVarLimt))
		cQryPrm+=cVarSep+"limit="+cVarLimt
	endif
	aeVal(aChgCarct,{|X| cQryPrm := StrTran(cQryPrm,X[1],X[2])})
	if lSay
		ctxt:='Consuming JIRA Audit API'
		oSay:SetText(ctxt)
		ProcessMessages()
	endif
	cNxtPgLnk := UrlAudit+cQryPrm
	Do while !(lUltPag)

		cRetJson :=U_JiraRest(cNxtPgLnk)
		if lSay
			ctxt:='Checking API return'
			oSay:SetText(ctxt)
			ProcessMessages()
		endif
		oCnxApiAdt := eVAL(bObject)
		oCnxApiAdt:FromJson(cRetJson[1,1])
		if (oCnxApiAdt:HasProperty('entities'))
			if (oCnxApiAdt:HasProperty('pagingInfo'))
				oPgInfo	:= oCnxApiAdt['pagingInfo']
				if oPgInfo:HasProperty('lastPage')
					lUltPag	 := oPgInfo['lastPage']
					if !(lUltPag)
						cNxtPgLnk:= oPgInfo['nextPageLink']
						cNxtPgLnk:=StrTran(cNxtPgLnk,"https://jira.e-core.com/rest/",'')
					endif
				endif
			endif
			if lSay
				ctxt:='Starting data reading.'
				oSay:SetText(ctxt)
				ProcessMessages()
			endif
			aEntts := oCnxApiAdt['entities']
			NtotREg:= len(aEntts)
			For nkk:=1 to NtotREg
				oRegJson :=aEntts[nkk]
				if Mod(nkk,5) == 0
					if lSay
						ctxt:='Handling return data, Processing a Array('+alltrim(cvaltoChar(nkk))+'/'+alltrim(cvaltoChar(NtotREg))+')'
						oSay:SetText(ctxt)
						ProcessMessages()
					endif
				endif
				cTmStmp  := oRegJson['timestamp']
				aRetData := UTCToLocal( dtos(Fw8601ToDate(left(cTmStmp,10))), substr(cTmStmp,12,8) )
				cNome 	 := oRegJson['author']['name']
				cNumID	 := oRegJson['author']['id']
				cIpOrig  := oRegJson["source"]
				cSystem  := oRegJson["system"]
				cMetodo  := oRegJson["method"]
				cCatgr	 := oRegJson['type']['category']
				cAction	 := oRegJson['type']['action']
				// Bloco que busca o que foi afetado na transação
				aItAfect:={}   // Array que irá acumular os dados
				if (oRegJson:HasProperty('affectedObjects'))
					if valtype(oRegJson['affectedObjects']) == 'A'
						//aAffctdObj:=oRegJson['affectedObjects']
						aItAfect:=oRegJson['affectedObjects']
						//For nLL:=1 to len(aAffctdObj)
						//	oObjAft:=aAffctdObj[nLL]
						//	aadd(aItAfect,{oObjAft['name'],oObjAft['type'],oObjAft['id']})
						//	FreeObj(oObjAft)
						//Next
					endif
				endif
				// Bloco que busca os Atrributos extras
				aExtraAtr:={}   // Array que irá acumular os dados
				if (oRegJson:HasProperty('extraAttributes'))
					if valtype(oRegJson['extraAttributes']) == 'A'
						//aAffctdObj:=oRegJson['extraAttributes']
						aExtraAtr:=oRegJson['extraAttributes']
						//For nLL:=1 to len(aAffctdObj)
						//	oObjAft:=aAffctdObj[nLL]
						//	if !(Upper("atlassian.audit.event.") $ Upper(oObjAft['nameI18nKey']))
						//		aadd(aExtraAtr,{oObjAft['nameI18nKey'],oObjAft['name'],oObjAft['value']})
						//	endif
						//	FreeObj(oObjAft)
						//Next
					endif
				endif
				AAdd(aLogAudit,{cNome,cNumId,cCatgr,cAction,aRetData[1],aRetData[2],cIpOrig,cSystem,cMetodo,aItAfect,aExtraAtr})
				FreeObj(oRegJson)
			Next
			if !(lUltPag)
				if !(FWAlertYesNo("Foram Lidos 1000 Registros, "+aRetData[1] + "." + CRLF + "Continuar lendo mais registros (1000) ?" ,"Consumo API Audit Jira"))
					lUltPag:= .T.
				endif
			endif
		else
			lUltPag	 := .T.
			if lSay
				ctxt:='Unexpected return'
				oSay:SetText(ctxt)
				ProcessMessages()
			endif
		endif
		FreeObj(oCnxApiAdt)
	enddo
Return({aLogAudit,ahedAudt})


User Function LFCnfIss(dDatIni,cIssue)
	Local UrlAIssue:= 'api/2/issue/'+alltrim(cIssue)+'/worklog/'
	Local cRetJson := ''
	Local bObject 	:= {|| JsonObject():New()}
	Local  oCnxApiCfr := eVAL(bObject)
	Local cTitJir := "Conferência da Issue( "+alltrim(cIssue)+" )"
	Local cNumID := ''
	Local lAudita := .F.
	Local cTxtMsg := ''
	Local cRetWrk := ''
	Default dDatIni := date()
	cRetJson :=U_JiraRest(UrlAIssue)
	if valtype(cRetJson)  == 'A'
		cRetWrk  := cRetJson[1,1]
	endif
	if !(Empty(cRetWrk))
		oCnxApiCfr:FromJson(cRetWrk)
		if oCnxApiCfr:HasProperty('errorMessages')
			if len(oCnxApiCfr['errorMessages']) > 0
				cNumID := alltrim(cvaltochar(oCnxApiCfr['errorMessages'][1]))
				lAudita := .T.
			endif
		elseif oCnxApiCfr:HasProperty('startAt')
			cNumID :='Issue Exist ! '+ CRLF
			if oCnxApiCfr:HasProperty('total')
				cNumID += "Total : "+alltrim(cValtoChar(oCnxApiCfr['total']))+" Worklogs."
			endif
		endif
		if !(lAudita)
			FWAlertinfo(cNumID, cTitJir)
			oViewJsn := LfViewJsn():New()
			oViewJsn:ShowDlg(cRetWrk,'Issue - ' +alltrim(cIssue),,.T.,'id')
			FreeObj(oViewJsn)
		else
			if FWAlertYesNo("Maybe the IssueID could be deleted."+CRLF+"Do you want to know who and when ?" + CRLF + "Check issue in Audit Jira ?", cTitJir + " Not Exist." )
				cTxtMsg:= LFChkDel(dDatIni,alltrim(cIssue))
				FWAlertinfo(cTxtMsg,cTitJir)
			endif
		endif
	endif
	FreeObj(oCnxApiCfr)
return

Static Function LFChkDel(dDatIni,cIssue)
	Local cQryPrm := ''
	Local bObject 	:= {|| JsonObject():New()}
	Local oCnxApiAdt := eVAL(bObject)
	Local UrlAudit	 := "auditing/1.0/events?"
	// Query Parameters
	Local cVarActn 	 := '' // å"Issue deleted"
	Local cVarCtgr 	 := "issue"
	Local cVarLimt	 := "1000"
	Local cVarSep    := "&"
	Local cFromTSMP	 := fwdateTO8601(firstDay(dDatIni))+"T00:00:01.000000000Z"
	Local cVarAftObj := 'ISSUE,'+alltrim(cIssue)

	Local     cdata:=''
	Local     cHora:=''
	Local cMsgRet := ''
	Local nkk := 0
	Local cRetWrk := ''

	Local aChgCarct 	:= CarctHttp()

	cQryPrm:="from="+cFromTSMP
	if !(Empty(cVarActn))
		cQryPrm+=cVarSep+"actions="+cVarActn
	endifå
	if !(Empty(cVarCtgr))
		cQryPrm+=cVarSep+"categories="+cVarCtgr
	endif
	if !(Empty(cVarAftObj))
		cQryPrm+=cVarSep+"affectedObject="+cVarAftObj
	endif
	if !(Empty(cVarLimt))
		cQryPrm+=cVarSep+"limit="+cVarLimt
	endif
	aeVal(aChgCarct,{|X| cQryPrm := StrTran(cQryPrm,X[1],X[2])})
	cRetJson := U_JiraRest(UrlAudit+cQryPrm)
	if valtype(cRetJson)  == 'A'
		cRetWrk  := cRetJson[1,1]
	endif
	oCnxApiAdt:FromJson(cRetJson[1,1])
	aEntts := oCnxApiAdt['entities']
	For nkk:=1 to len(aEntts)
		oRegJson:=aEntts[nkk]
		cTmStmp := oRegJson['timestamp']
		cdata	:=dtoc(Fw8601ToDate(left(cTmStmp,10)))
		cHora	:=substr(cTmStmp,12,8)
		cNome 	:= oRegJson['author']['name']
		cNumId 	:= oRegJson['author']['id']
		cCatgr	:= oRegJson['type']['category']
		cAction	:= oRegJson['type']['action']
		cMsgRet := 'Author    : ' + cNome + CRLF + ;
			'ID : ' + cNumId	    + CRLF + ;
			'Categoria : ' + cCatgr	    + CRLF + ;
			'Ação      : '+ cAction	+ CRLF + ;
			'Data      : '+ cdata + ' ' + cHora + CRLF
		FreeObj(oRegJson)
	Next
	FreeObj(oCnxApiAdt)
Return(cMsgRet)


Static Function Montagem()
	Local aHdr		:= {}
	Local lCont := .F.
	Local nTT := 0
	Local bLine := {||}
	Local cbLine:='{ '
	Local aCamp    := {"Author","ID","Categoria","Ação","Data","Hora","IpOrigem","Sistema","Metodo"}
	FreeOBj(oLBAudit)
	oLBAudit:= Nil
	aDados 	:= aRetAudit[1]
	aHeader	:= aRetAudit[2]
	aeval(aHeader,{|X| iif(!('(a)'$ X) ,aadd(aHdr,X),Nil)}) // Evita Campos qu serão Array
	If Len(aDados) > 0
		aCmpBlin:={}
		nTT:=0
		aeval(aDados[1],{|X| nTT++ , iif(!(valtype(X) == 'A'),aadd(aCmpBlin, 'aDados[oLBAudit:nAt, '+alltrim(cvaltochar(int(nTT)))+']'),Nil)})
		cbLine:='{ '
		nTT:=0
		aeval(aCmpBlin,{|X| nTT++ , cbLine += iif(nTT==5,'Stod('+X+')',X) + ", "})
		cbLine:= left(cbLine,len(cbLine)-2) + ' }'
		bLine:= {|| &cbLine }
		if Valtype(oLBAudit) == "U"
			oLBAudit:= TCBrowse():New(097,004,375,155,,aCamp,{20,20,20,20,20,20,20,20},oDlg1,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
		endif
		oLBAudit:SetArray(aDados)
		oLBAudit:bLine 			:= bLine
		oLBAudit:bHeaderClick 	:= {|oObj,nCol| LFHeadOrd(@oLBAudit, @aDados, nCol), lRunDblClick := !lRunDblClick, oLBAudit:Refresh()}
		oLBAudit:lHScroll   	:= .F. // NoScroll
		oLBAudit:bRClicked 		:= { |o,x,y| MenuPO1(o,x,y) }
		oLBAudit:refresh()
	endif
Return


Static Function MenuPop(o,x,y,oDlgTmp)
	Local oMenu as object
	Local oMenuItem := {}
	Local oObJson := Nil
	Local nPox := oLBAudit:nAt
	Local bObject 	:= {|| JsonObject():New()}
	Local cTitulo	:= "Ctgry:" + aDados[nPox,3]+" - Action : "+alltrim(aDados[nPox,4])+" - "+cValtochar(aDados[nPox,5])+ " " + aDados[nPox,6]

	//Alert("posicao = "+cvaltochar(oLBAudit:nAt))
	MENU oMenu POPUP
	if len(aDados[nPox,10]) > 0
		oObJson:= eVal(bObject)
		oObJson['Afetados']:=aDados[nPox,10]
		aAdd( oMenuItem, MenuAddItem('Itens Afetados (Pos='+cvaltochar(oLBAudit:nAt)+')',,, .T.,,,, oMenu,{ || U_FaFdos(oObJson,oDlgTmp,cTitulo) },,,,,{|| .T.} ) )

	endif
	if len(aDados[nPox,11]) > 0
		oObJson:= eVal(bObject)
		oObJson['Atributos']:=aDados[nPox,11]
		aAdd( oMenuItem, MenuAddItem('Atributos Extras (Pos='+cvaltochar(oLBAudit:nAt)+')',,, .T.,,,, oMenu,{|| U_FaFdos(oObJson,oDlgTmp,cTitulo) },,,,,{|| .T.} ) )
	endif
	ENDMENU
	oMenu:Activate(x, y , o)
Return()

Static Function MenuPO1(o,x,y)
	Local lTemAtr := .F.
	Local lTemAft := .F.
	Local oObJsAft := Nil
	Local oObJsAtr := Nil
	Local nPox := oLBAudit:nAt
	Local bObject 	:= {|| JsonObject():New()}
	Local cTitulo	:= "Ctgry:" + aDados[nPox,3]+" - Action : "+alltrim(aDados[nPox,4])+" - "+cValtochar(aDados[nPox,5])+ " " + aDados[nPox,6]
	if len(aDados[nPox,11]) > 0
		lTemAtr := .T.
		oObJsAtr:= eVal(bObject)
		oObJsAtr['Atributos']:=aDados[nPox,11]
	endif
	if len(aDados[nPox,10]) > 0
		lTemAft := .T.
		oObJsAft:= eVal(bObject)
		oObJsAft['Afetados']:=aDados[nPox,10]
	endif
	if lTemAft .or. lTemAtr
		oMenu := TMenu():New(0,0,0,0,.T.)
		if lTemAft
			oTMenuIte1 := TMenuItem():New(o,'Itens Afetados'  ,,,,{||u_FaFdos(oObJsAft,o,cTitulo) },,,,,,,,,.T.)
			oMenu:Add(oTMenuIte1)
		endif
		if lTemAtr
			oTMenuIte2 := TMenuItem():New(o,'Atributos Extras',,,,{||U_FaFdos(oObJsAtr,o,cTitulo) },,,,,,,,,.T.)
			oMenu:Add(oTMenuIte2)
		endif
		oMenu:Activate(x, y , o)
	endif
Return()

USer function FaFdos(cJson,oDlgTmp,ctitulo)
	Local oViewJsn := Nil
	oViewJsn := LfViewJsn():New()
	oViewJsn:ShowDlg(cJson,ctitulo,,.T.,'name')
	FreeObj(oViewJsn)
	oViewJsn := Nil
Return

static function LFHeadOrd(oList, aArray, nColClick,lLeg)
	Static nColAnt
	Static lInvOrd
	DEFAULT lLeg := .F.
	if nColAnt == nil
		nColAnt := 0
		lInvOrd := .F.
	endif
	if (nColAnt == nColClick)
		lInvOrd := !(lInvOrd)
	endif
	if  lLeg
		if nColClick == 0
			return
		endif
	endif
	if lInvOrd
		Asort(aArray,,, { |x,y| x[nColClick] > y[nColClick] })
	else
		Asort(aArray,,, { |x,y| x[nColClick] < y[nColClick] })
	endif
	oList:Refresh()
	nColAnt := nColClick
Return


Static Function SetVTime()
	Local aHora:= {"00","01","02","03","04","05","06","07","08","09","10","11","12","13","14","15","16","17","18","19","20","21","22","23"}
	Local aMinuto :={"00","01","02","03","04","05","06","07","08","09","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30","31","32","33","34","35","36","37","38","39","40","41","42","43","44","45","46","47","48","49","50","51","52","53","54","55","56","57","58","59"}
	Local cSeekHr :=Strzero(val(left(time(),2)),2)
	Local cSeekMn :=strzero(val(Substr(time(),4,2)),2)
	Local nPosHor := aScan(aHora, { |X| X == cSeekHr  })
	Local nPosMin := aScan(aMinuto, { |X| X == cSeekMn  })
	Local aRtVTme := {}
	aAdd(aRtVTme,{"Hora",nPosHor,aHora})
	aAdd(aRtVTme,{"Minuto",nPosMin,aMinuto})
return(aRtVTme)


Static Function Leefer()
return(('LEEF'$Upper(usrFullName (RetCodUsr ( ) ))  .or. 'LEEF'$Upper(usrRetMail (RetCodUsr ( ) ))))
