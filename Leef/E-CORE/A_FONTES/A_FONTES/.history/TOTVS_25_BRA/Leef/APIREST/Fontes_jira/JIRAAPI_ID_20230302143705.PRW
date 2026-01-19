#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#include "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
// JiraEndPoint "https://jira.e-core.com/rest/"
#DEFINE cUrl1 "api/latest/worklog/updated?since="          // Lista WorklogID´1   Retorna Array com lista
// Propria API do Plugin do TEMPO , lista até 1000 Id a partir de uma data.
#DEFINE cUrl2 "tempo-timesheets/4/worklogs/%IDWORKLOG%"    //  ex: worklogs/659040  + o numero do WORKLOGID
// Propria API do Plugin do TEMPO - Consulta ID
#DEFINE cUrl3 "intenso/ad/1.0/public/connection/AWS_LDAP/user/%VARIAVELNOME%/field/employeeNumber"
/*
API do plugin Active Directory Attributes Sync.
Dados sobre esta API podem ser encontrados em: https://deviniti.com/support/addon/server/active-directory/latest/rest-api/
A variável $LDAPSERVER na URL da API é o nome da conexão definido em: https://jira.e-core.com/secure/admin/ADIntegrationConfiguration.jspa
Este plugin mapeia o atributo employeeNumber do AD para que seja exibido no perfil de usuário do Jira, por exemplo: https://jira.e-core.com/secure/ViewProfile.jspa
*/
#DEFINE cUrl4 "api/2/issue/%IDISSUE%/worklog/%IDWORKLOG%"
// Propria API do Plugin do TEMPO - Consulta ID
// Maioria dos dados necessários para tabela SZ2.

#DEFINE cUrl5 "tempo-accounts/1/account/key/%AccountKey%"    //  Lista das Contas (Clientes)

#DEFINE cUrl6 "tempo-timesheets/4/worklogs/search"   // Lista WorkLog por data de Criação.

// Definições de Tipos de mensagem
#Define MT_TDEFAULT 0 // Adiciona somente o botão default "Fechar"
#Define MT_TYESNO   1 // Adiciona os botões "Sim" e "Não", focando no "Sim"
#Define MT_TNOYES   2 // Adiciona os botões "Não" e "Sim", focando no "Não"

// Definições de Ícones da mensagem
#Define MT_ISUCCES  "FWSKIN_SUCCES_ICO.PNG" // Ícone Default Sucesso
#Define MT_IALERT   "FWSKIN_ALERT_ICO.PNG"  // Ícone Default Alerta
#Define MT_IERROR   "FWSKIN_ERROR_ICO.PNG"  // Ícone Default Erro
#Define MT_IINFO    "FWSKIN_INFO_ICO.PNG"   // Ícone Default Informação


#include 'parmtype.ch'

#Define CNB	01
#Define SZ3	02
#Define SB1	03

#Define CC		01
#Define CLASSE	02
#Define ITEM	03
#Define EC05	04
#Define EC06	05
#Define EC07	06
#Define EC08	07
#Define EC09	08
#Define CLORCDB	09
#Define CLORCCR 10
#Define OPERD	12
#Define OPERC   11
#Define UNIDORC 13

STATIC __oWKLeco

/*
Em 29/12/21 - em Call com Fernando e Inácio.
Bearer Token usado para autenticação está em posse do usuário protheus.worklogs criado no AD.
Onde consultar o token:
https://jira.e-core.com/secure/ViewProfile.jspa > Personal Access Tokens

O usuário precisa ser membro dos seguintes grupos no AD:
jira-users
plugin-Tempo-Admins
Tempo-Users
*/

User Function JIRAID
	Local oWriter
	Local  cTmpDEPARA := ''
	Private cCadastro	:= 'Leitura de WorkLog por ID '
	Private  dData,dDtaFim,lEnd
	Private __cArqTrab
	Private cDePara := ''
	Private cDeParX := ''
	Private cWorkLog
	private cInTime
	private cRetErr:=''
	private aJiraDePa :=  {}
	cInTime:=time()

	oFile := FWFileReader():New('\BankTemplates\userjira\JIRAUSER.TXT',.F.)
	if (oFile:Open())
		while (oFile:hasLine())
			cTmpDEPARA:=oFile:GetLine()
			cDePara+=cTmpDEPARA + CRLF
			aadd(aJiraDePa,StrTokArr2(cTmpDEPARA,";", .T.))
		end
	endif
	oFile:Close()
	cDeParX:=cDePara
	SetPrvt("oDlg1","oSay1","oSay2","oMGet1","oBtn1","oMGet2")
	oDlg1      := MSDialog():New( 092,232,635,799,"Atualização JIRA por Worklog",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 004,004,{||"Informe os WorkLogs separados por Ponto-Virgula(;)"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,144,008)
	oSay2      := TSay():New( 136,004,{||"DE->PARA : Users Jira"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,184,012)
	oMGet1     := TMultiGet():New( 016,004,{|u| If(PCount()>0,cWorkLog:=u,cWorkLog)},oDlg1,268,100,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
	oMGet2     := TMultiGet():New( 154,004,{|u| If(PCount()>0,cDePara:=u,cDePara)},oDlg1,268,100,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
	oBtn1      := TButton():New( 120,004,"Atualizar",oDlg1,{||carrega()},072,012,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 120,100,"Sair",oDlg1,{||oDlg1:End()},042,012,,,,.T.,,"",,,,.F. )
	oDlg1:Activate(,,,.T.)
	if !(cDePara == cDeParX)
		oWriter := FWFileWriter():New( '\BankTemplates\userjira\JIRAUSER.TXT', .T.)
		If oWriter:Exists()
			oWriter:Erase()
		EndIf
		If !oWriter:Create()
			MsgAlert('Erro ao criar o arquivo, problema de escrita', "Alteração no JIRAUSER.EXE De-Para")
			Return
		Endif
		If !oWriter:Write(cDePara)
			MsgAlert('Erro ao criar o arquivo, problema de escrita', "Alteração no JIRAUSER.EXE De-Para")
			Return
		Endif
		oWriter:Close()
	endif
Return


static function carrega
	aWorkLog:=StrTokArr2(cWorkLog, ";", .T.)
	if len(aWorkLog)>0
		__cArqTrab := GetNextAlias()
		U_NTbJira(__cArqTrab)
		cRetErr:=''
		Processa( {|lEnd| ApiJira(aWorkLog,@lEnd,@cRetErr) }, cCadastro, 'Processando Consumo de de API-Worklog...' )
		If __oWKLeco <> Nil
			__oWKLeco:Delete()
			__oWKLeco:= Nil
		endif
		conout("##APILEEFJIRA - #### START IN " + cInTime + " ##### "+" # "+alltrim(UsrRetName( RetCodUsr() )))
		conout("##APILEEFJIRA - #### END IN " + TIME() + " ##### ")
		conout("##APILEEFJIRA - #### TEMPO EXECUÇÃO "+ELAPTIME(cInTime, TIME())  + " ##### "+" # "+alltrim(UsrRetName( RetCodUsr() )))
		if len(alltrim(cRetErr))>0
		/*
			if len(Alltrim(cNovoWLID))>0
				cRetErr:=U_LimpaID(cRetErr,cNovoWLID)
			endif
		*/	
			cWorkLog:=cRetErr
			cRetWMail:=U_JiraMail(cRetErr,"# Problemas # Rotina "+cCadastro,"# Usuario - "+alltrim(UsrRetName( RetCodUsr() )))
			if len(alltrim(cRetWMail))>0
				cWorkLog+=cRetWMail
			endif
		endif
	endif
return


static Function ApiJira(aWorklog,lEnd,cRetErr)
	Local lRet := .T.
	Local kk := 0
	Local oIssue
	Local cIssue
	Local cGerame
	Local oGerame
	Local cCatCod
	Local oProdu
	Local cProdu := ''
	Local cProduto := ''
	Local lWLcontinua:=.T.
	Local cWorklogId:=''
	Local cIssueId  :=''
	Local cUserId   :=''
	Local _aParametros := {}
	LOCAL oWorklog
	local cNovoWLID:=''
	Local jj
	Local cListaSem:=''
	default dDtaIni := ctod('01/11/2021')
	conout("### APILEEFJIRA - LEITURA ARRAY COM  "+str(len(aWorkLog ))+ " Id´s ")
	For jj:=1 to len(aWorkLog)
		cWorklogId:=cValtoChar(aWorkLog[jj])
		lWLcontinua:=.T.
		If lEnd
			Alert("Processamento cancelado!")
			Exit
		endif
		if val(cWorklogId) > 0
			cURLWL:=strtran(cUrl2 ,'%IDWORKLOG%',cWorklogId)   // consulta do worklogid
			aWkLgList:=U_e_Rest(cURLWL)
			cOWorklog:=aWkLgList[1,1]
			oJson := JsonObject():new()
			oJson:fromJson(cOWorklog)
			if oJson == NIL
				MsgAlert("Falha ao popular JsonObject do ID " + cWorklogId, " Leitura Jira")
				loop
			endif
			if (oJson:HasProperty("attributes"))
				jRet:= oJson:GetJsonObject("attributes")
				if !(jRet:HasProperty("_OnCall_"))
					cListaSem+="Não Existe _OnCall_ no Json do ID " + cWorklogId + CRLF
					MsgAlert("Não Existe _OnCall_ no Json do ID " + cWorklogId, " Leitura Jira")
					loop
				endif
				if !(jRet:HasProperty("_Role_"))
					cListaSem+="Não Existe _Role_ no Json do ID " + cWorklogId + CRLF
					MsgAlert("Não Existe _Role_ no Json do ID " + cWorklogId, " Leitura Jira")
					loop
				endif
			endif
			cUserId:=''
			cProdu := ''
			cProduto := ''
			cOnRole   := ''
			if !('errorMessages'$cOWorklog)
				conout("### APILEEFJIRA - URL2  SEM ERRO  ")
				if (FWJsonDeserialize(cOWorklog,@oWorklog))
					if !(oJson:HasProperty("attributes"))
						cListaSem+="Não Existe TAG [attributes] no JIRA  -> " + cWorklogId + CRLF + " URL -> "+cURLWL
						loop
					endif
					if !(oJson:HasProperty("issue"))
						cListaSem+="Não Existe TAG [issue] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
						loop
					endif
					jattri:= oJson['attributes']
					jissue:= oJson['issue']
					if !(jissue:HasProperty('id'))
						cListaSem+="Não Existe TAG [issue][id] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
						loop
					else
						cIssueId  :=cValtochar(oJson['issue']['id'])
					endif
					if !(jissue:HasProperty('accountKey'))
						cListaSem+="Não Existe TAG [issue][accountKey] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
						loop
					else
						cAccKey   :=cValtochar(oJson['issue']['accountKey'])
					endif
					if !(jattri:HasProperty('_OnCall_'))
						cListaSem+="Não Existe TAG [attributes][_OnCall_] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
						loop
					else
						cOnCall   :=lower(cValtochar(oJson['attributes']['_OnCall_']['value']))
					endif
					if !(jattri:HasProperty('_Role_'))
						cListaSem+="Não Existe TAG [attributes][_Role_] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
						loop
					else
						cOnRole   :=lower(cValtochar(oJson['attributes']['_Role_']['value']))
					endif
					if !(oJson:HasProperty('started'))
						cListaSem+="Não Existe TAG [started] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
						loop
					else
						cDataIni  :=left(cValtochar(oJson['started']),10)
					endif
					if !(oJson:HasProperty('billableSeconds'))
						cListaSem+="Não Existe TAG [billableSeconds] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
						loop
					else
						cTempoBil :=strzero(((oJson['billableSeconds']/60)/60),5,2)
					endif
					if !(oJson:HasProperty('timeSpentSeconds'))
						cListaSem+="Não Existe TAG [timeSpentSeconds] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
						loop
					else
						cTempoSpt :=strzero(((oJson['timeSpentSeconds']/60)/60),5,2)
					endif
					// cIssueId  :=cValtochar(oWorklog['issue']['id'])
					// cAccKey   :=cValtochar(oWorklog['issue']['accountKey'])
					// cOnCall   :=lower(cValtochar(oWorklog['attributes']['_OnCall_']['value']))
					// cOnRole   :=lower(cValtochar(oWorklog['attributes']['_Role_']['value']))
					// cDataIni  :=left(cValtochar(oWorklog['started']),10)
					// cTempoBil :=strzero(((oWorklog['billableSeconds']/60)/60),5,2)
					// cTempoSpt :=strzero(((oWorklog['timeSpentSeconds']/60)/60),5,2)
					// cIssueId  :=cValtochar(oWorklog['issue']['id'])
					// cAccKey   :=cValtochar(oWorklog['issue']['accountKey'])
					// cOnCall   :=lower(cValtochar(oWorklog['attributes']['_OnCall_']['value']))
					// cOnRole   :=lower(cValtochar(oWorklog['attributes']['_Role_']['value']))
					// cDataIni  :=left(cValtochar(oWorklog['started']),10) // "started": "2021-10-15 09:00:00.000",
					// cTempoBil :=strzero(((oWorklog['billableSeconds']/60)/60),5,2)
					// cTempoSpt :=strzero(((oWorklog['timeSpentSeconds']/60)/60),5,2)
					cCliente  :=left(cAccKey,6)
					FreeObj(oWorklog)
					// assis 220822 - 23:50
					cProdu := ''
					cProduto := ''
					// DICA DO INACIO EM UMA VIEW DO BANCO  15/12/21
					cCodEmp:=''
					cCodFil:=''
					cCliente  :=left(cAccKey,6)
					cCodEmp:=''
					cCodFil:=''
						cCliente  :=left(cAccKey,6)
						cCodEmp:=''
						cCodFil:=''
						aQryAcId:= U_QryAcID(cAccKey,cDataIni)
						cQry    := aQryAcId[1]
						cCodEmp	:= aQryAcId[2]
						cCodFil	:= aQryAcId[3]					
// 					cQry := U_QryAcID(cAccKey,cDataIni)
// 					If Select("TMP") <> 0
// 						DBSelectArea("TMP")
// 						TMP->( DBCloseArea() )
// 					EndIf
// 					TCQUERY cQry NEW ALIAS "TMP"
// 					dbSelectArea("TMP")
// 					COUNT TO nRec
// 					TMP->(DbGoTop())
// 					if left(cAccKey,6) = '000000'  .OR. nRec<=0
// 						cCodEmp:='01'
// 						cCodFil:='0101'
// 					else
// 						cCodEmp:=TMP->EMPRESA
// 						cCodFil:=TMP->FILIAL
// 						cCodCli:=cCliente
// 					endif
// 					TMP->( dbCloseArea())
					if !(Empty(cCodEmp))
    	    	    	/* CONSULTA  cUrl5 "https://jira.e-core.com/rest/tempo-accounts/1/account/key/%AccountKey%"    //  Lista das Contas (Clientes)*/
						cURLWL:=strtran(cUrl5 ,'%AccountKey%',cAccKey)
						aWkLgList:=U_e_Rest(cURLWL)
						cGeratxt:= aWkLgList[1,1]
						oGerame := JsonObject():New()
//						cError:= oGerame:FromJson(cGeratxt)
						aResult:={}
						cError:=U_DoPArser(oGerame,cGeratxt,@aResult)
						if Empty(cError) //  (FWJsonDeserialize(cIssue,@oIssue))
							conout("### APILEEFJIRA - URL5  SEM ERRO  ")
							if aScan(aResult,"['category']['categorytype']['name']")<>0
								if Valtype(oGerame['category']['categorytype']['name'])<>'U'
									cGerame:=iif(upper(oGerame['category']['categorytype']['name'])='BILLABLE','true','false')
									cCatCod:=iif(oGerame['category']['key']$('0110#0310'),'true','false')
									if upper(cGerame) == "FALSE"  .and. upper(oGerame['category']['categorytype']['name']) == ("INTERNO" .or. "INTERNAL")
										cCatCod:=oGerame['category']['key']
									endif
								else
									cXmsgErr+="Não encontrado a categorytype do AccountKey "+cAccKey + CRLF
									cGerame:='false'
									cCatCod:='false'
								endif
							else
								conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Json Erro sem  categorytype do AccountKey")
								cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Json Erro sem  categorytype do AccountKey" + CRLF
								lWLcontinua:=.F.
								cGerame:='false'
								cCatCod:='false'
							endif

						else
							cGerame:='false'
							cCatCod:='false'
						endif
						if cCatCod = '0000'    // 0000 = interno.  empresa 01 , filial 0101
							cCodEmp:='01'
							cCodFil:='0101'
							cCatCod:='true'
						endif
						FreeObj(oGerame)
    	    	    	       		/* CONSULTA  cUrl4 'api/2/issue/%IDISSUE%/worklog/%IDWORKLOG%` */
						if 	lWLcontinua
							cURLWL:=strtran(cUrl4 ,'%IDWORKLOG%',cWorklogId)
							cURLWL:=strtran(cURLWL ,'%IDISSUE%',cIssueId)
							aWkLgList:=U_e_Rest(cURLWL)
							cIssue:=aWkLgList[1,1]
							if !("errorMessages"$cIssue)
								conout("### APILEEFJIRA - URL4  SEM ERRO  - "+cURLWL)
								oIssue := JsonObject():New()
								cError:= oIssue:FromJson(cIssue)
								if Empty(cError)
									cUserId:=oIssue['author']['name']
									// assis 2908/22
									//cCatCod := 'true'
									//
									for kk:=1 to len(aJiraDePa)
										if aJiraDePa[kk,1] == alltrim(cUserId)
											cNovoWLID+="UserID de " + cUserId + " => "+aJiraDePa[kk,2]+cCodFil+CRLF
											cUserId := aJiraDePa[kk,2]
											exit
										endif
									Next
									//
								else
									cUserId:=''
								endif
								FreeObj(oIssue)
								if !(cUserId == '')   //CatCod == 'true'
    	    	   				/* CONSULTA  cUrl3 "intenso/ad/1.0/public/connection/AWS_LDAP/user/%VARIAVELNOME%/field/employeeNumber" */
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
								// assis 220822 - 23:50
								//if !(Empty(cProdu))
								Reclock((__cArqTrab),.T.)
								(__cArqTrab)->Z2_EMPRE:=cCodEmp
								(__cArqTrab)->Z2_FILIAL:=cCodFil
								(__cArqTrab)->Z2_ACCOUNT:=cAccKey
								(__cArqTrab)->Z2_CLIENTE:=cCliente
								(__cArqTrab)->Z2_DATA:=stod(strtran(cDataIni,'-',''))
								(__cArqTrab)->Z2_ROLE:=upper(cOnRole)
								(__cArqTrab)->Z2_USERID:=cUserId
								(__cArqTrab)->Z2_WORKLOG:=cWorklogId
								(__cArqTrab)->Z2_HORAS:=val(cTempoBil)
								(__cArqTrab)->Z2_ONCALL:=iif(cOnCall=='false','2','1')
								(__cArqTrab)->Z2_GERAME:=iif(cGerame=='false','2','1')
								(__cArqTrab)->Z2_CATCODE:=iif(cCatCod=='false','2','1')
								(__cArqTrab)->Z2_PRODUTO:=cProdu
								(__cArqTrab)->Z2_DTENV:=date()
								MSUNLOCK()
								cNovoWLID+="WorkLog ID " + cWorklogId + " na lista para ser adicionado na Empresa "+ cCodEmp + " Filial "+cCodFil+CRLF
								//else
								//	// assis 220822 - 23:50
								//	conout("WorkLog ID " + cWorklogId + ",IssueID "+cIssueId+", AccountID "+cAccKey+ " ERRO - SEM Z2_PRODUTO , Não achou no AD -> " + cUserId)
								//	cRetErr+="WorkLog ID " + cWorklogId + ",IssueID "+cIssueId+", AccountID "+cAccKey+ " ERRO - SEM Z2_PRODUTO , Não achou no AD -> " + cUserId + " URL -> " +cURLWL+ CRLF
								//endif
							else
								conout("WorkLog ID " + cWorklogId + ",IssueID "+cIssueId+", AccountID "+cAccKey+ " ERRO JsonRetorno:  " + cIssue)
								cRetErr+="WorkLog ID " + cWorklogId + ",IssueID "+cIssueId+", AccountID "+cAccKey+ " ERRO JsonRetorno:  " + cIssue + CRLF
							endif
						endif
					else
						conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " não existe contrato válido no Protheus")
						cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " não existe contrato válido no Protheus" + CRLF
					endif
				endif
			endif
		endif
	Next
	(__cArqTrab)->(DbGobottom())
	if len(cListaSem) >0
		conout("cListaSem -> " + cListaSem)
		cRetWMail:=U_JiraMail(cListaSem,"# CRITICO ! # JIRA FALTA TAGS ","# Usuario - "+alltrim(UsrRetName( RetCodUsr() )))
	endif
	if len(cRetErr)>0
		Alert(cRetErr)
	endif
	IF (__cArqTrab)->(recno())>0
		aXEmp:={'01','02','03','05'}
		kk:=1
		for kk:=1 to len(aXEmp)
			aEMPZ2:={}
			(__cArqTrab)->(Dbsetorder(1))
			(__cArqTrab)->(DbGoTop())
			(__cArqTrab)->(Dbseek(aXEmp[kk]))
			if !((__cArqTrab)->(eof()))
				cCodEmp:=aXEmp[kk]
				cCodFil:=(__cArqTrab)->(Z2_FILIAL)
			else
				cCodEmp:=''
				cCodFil:=''
			endif
			while !((__cArqTrab)->(eof())) .and. (__cArqTrab)->(Z2_EMPRE) = cCodEmp
				if (__cArqTrab)->(Z2_FILIAL) <> cCodFil
					if len(aEMPZ2)>0
						_aParametros := {cCodEmp,aEMPZ2,cCodFil}
						conout("### APILEEFJIRA - STARTJOB -  INICIANDO GRAVACAO DA EMPRESA "+cCodEmp+ " Filial:"+cCodFil + " DENTRO DO WHILE" )
						cRetErr+=StartJob("U_ECO10",GetEnvServer(),.T.,_aParametros)
						conout("### APILEEFJIRA - STARTJOB -  FINALIZANDO GRAVACAO DA EMPRESA "+cCodEmp+ " Filial:"+cCodFil + " DENTRO DO WHILE" )
						aEMPZ2:={}
						cCodFil:=(__cArqTrab)->(Z2_FILIAL)
					endif
				endif
				aCmpZ2:={}
				aadd(aCmpZ2,{'Z2_FILIAL' ,(__cArqTrab)->(Z2_FILIAL)})
				aadd(aCmpZ2,{'Z2_ACCOUNT',(__cArqTrab)->(Z2_ACCOUNT)})
				aadd(aCmpZ2,{'Z2_CLIENTE',(__cArqTrab)->(Z2_CLIENTE)})
				aadd(aCmpZ2,{'Z2_DATA'   ,(__cArqTrab)->(Z2_DATA)})
				aadd(aCmpZ2,{'Z2_ONCALL' ,(__cArqTrab)->(Z2_ONCALL)})
				aadd(aCmpZ2,{'Z2_ROLE'   ,(__cArqTrab)->(Z2_ROLE)})
				aadd(aCmpZ2,{'Z2_USERID' ,(__cArqTrab)->(Z2_USERID)})
				aadd(aCmpZ2,{'Z2_WORKLOG',(__cArqTrab)->(Z2_WORKLOG)})
				aadd(aCmpZ2,{'Z2_HORAS'  ,(__cArqTrab)->(Z2_HORAS)})
				aadd(aCmpZ2,{'Z2_GERAME' ,(__cArqTrab)->(Z2_GERAME)})
				aadd(aCmpZ2,{'Z2_CATCODE',(__cArqTrab)->(Z2_CATCODE)})
				aadd(aCmpZ2,{'Z2_PRODUTO',(__cArqTrab)->(Z2_PRODUTO)})
				aadd(aCmpZ2,{'Z2_DTENV'  ,(__cArqTrab)->(Z2_DTENV)})
				aadd(aEMPZ2,aCmpZ2)
				(__cArqTrab)->(Dbskip())
			end do
			if len(aEMPZ2)>0
				_aParametros := {cCodEmp,aEMPZ2,cCodFil}
				conout("### APILEEFJIRA - STARTJOB -  INICIANDO GRAVACAO DA EMPRESA "+cCodEmp+ " Filial:"+cCodFil )
				cRetErr+=StartJob("U_ECO10",GetEnvServer(),.T.,_aParametros)
				conout("### APILEEFJIRA - STARTJOB -  FINALIZANDO GRAVACAO DA EMPRESA "+cCodEmp+ " Filial:"+cCodFil )
			endif
		next
	endif
	(__cArqTrab)->(DbClosearea())
Return lRet




//oDlg1      := MSDialog():New( 092,232,380,802,"Atualização JIRA por Worklog",,,.F.,,,,,,.T.,,,.T. )
//oSay1      := TSay():New( 004,004,{||"Informe os WorkLogs separados por Ponto-Virgula(;)"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,144,008)
//oMGet1     := TMultiGet():New( 016,004,{|u| If(PCount()>0,cWorkLog:=u,cWorkLog)},oDlg1,268,100,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
//oBtn1      := TButton():New( 120,004,"Atualizar",oDlg1,{||carrega()},072,012,,,,.T.,,"",,,,.F. )
//oBtn2      := TButton():New( 120,100,"Sair",oDlg1,{||oDlg1:End()},042,012,,,,.T.,,"",,,,.F. )
//oDlg1:Activate(,,,.T.)
