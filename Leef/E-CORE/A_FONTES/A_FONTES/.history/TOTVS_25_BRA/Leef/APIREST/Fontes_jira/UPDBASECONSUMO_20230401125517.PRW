#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#include "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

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

User Function Jirasch(aParam)
	Local cInTime:=TIME()
	Local lAuto		:= ( ValType(aParam) = "A" )
	Private cCadastro	:= 'Leitura APIs de WorkLog'
	Private  dData,dDtaFim,lEnd,cRetErr
	Private __cArqTrab
	cRetErr:=''
	If lAuto // chamada via schedule
		RpcClearEnv()
		RPCSETTYPE(3) // para não consumir licenças
		Conout('aParam__ 1-' + aParam[1] + '  2-'+ aParam[2])
		If RpcSetEnv( aParam[1],aParam[2],,,"FIN","Jirasch",{"SZ2"},,,,)
			dData := date()
			dDtaFim:=date()
			__cArqTrab := GetNextAlias()
			conout("##APILEEFJIRA - UPDATE SCHEDULE CRIANDO TABELA TEMPORARIA ##### ")
			U_NTbJira(__cArqTrab)
			conout("##APILEEFJIRA - UPDATE SCHEDULE EXECUTANDO LEITURA  ##### ")
			ApiJira(dData,dDtaFim,@lEnd,@cRetErr)
			If __oWKLeco <> Nil
				__oWKLeco:Delete()
				__oWKLeco:= Nil
			Endif
			conout("##APILEEFJIRA - UPDATE SCHEDULE #### START IN " + cInTime + " ##### ")
			conout("##APILEEFJIRA - UPDATE SCHEDULE #### END IN " + TIME() + " ##### ")
			conout("##APILEEFJIRA - UPDATE SCHEDULE #### TEMPO EXECUÇÃO "+ELAPTIME(cInTime, TIME())  + " ##### ")
			if len(alltrim(cRetErr))>0
				// cRetWMail:=U_JiraMail(cRetErr)
				//if len(alltrim(cRetWMail))>0
				//		conout("##APILEEFJIRA - UPDATE SCHEDULE #### Erro no envio de E-mail ##### ")
				//			conout("##APILEEFJIRA -  "+cRetWMail)
				//			endif
			endif
		EndIf
		RpcClearEnv()
	endif
Return


static Function ApiJira(dDtaIni,dDtaFim,lEnd,cRetErr)
	Local cWkLgList:=''
	Local lRet := .T.
	Local kk
	Local aArrWL
	Local oArrWL
	Local oWorklog
	Local cOWorklog
	Local oIssue
	Local cIssue
	Local aWkLgList:={}
	Local cGerame
	Local oGerame
	Local cCatCod
	Local oProdu
	Local cProdu
	Local cProduto
	Local nCountWL
	Local cWorklogId:=''
	Local cIssueId  :=''
	Local cUserId   :=''
	Local cMilSeg := ''
	Local cNextPg := ''
	Local cXmsgErr := ''
	Local lLastPg := .F.
	Local cListaSem:=''

	Local _aParametros := {}
	default dDtaIni := ctod('01/11/2021')
	private aJiraDePa :=  {}
	oFile := FWFileReader():New('\BankTemplates\userjira\JIRAUSER.TXT')
	if (oFile:Open())
		while (oFile:hasLine())
			aadd(aJiraDePa,StrTokArr2(oFile:GetLine(),";", .T.))
		end
	endif
	oFile:Close()

	xHora:=SubHoras(time(),'01:00:00')
	xdec:=((xhora-int(xHora))*100)
	xHora:=strzero(int(xHora),2)+":"+strzero(xdec,2)+":00"
	conout("##APILEEFJIRA - UPDATE SCHEDULE LENDO A PARTIR DE :" +cvaltochar(xHora)+" ##### ")
	cMilSeg:=FWTimeStamp(4,dDtaIni,xHora)+'000'
	cUrl1a := cUrl1+cMilSeg
	cNextPg:=cUrl1a
	/* CONSULTA   cUrl1 'api/latest/worklog/updated?since=' + cMilSeg  */ 
	conout("##APILEEFJIRA - UPDATE SCHEDULE LENDO URL " +cNextPg+" ##### ")
	While !(Empty(cNextPg)) .and. !(lEnd)
		aWkLgList:=U_e_Rest(cNextPg)    //  #### CONSUMO URL1  - Parametro SINCE ?  
		cWkLgList:=aWkLgList[1,1]

		oJson := JsonObject():New()
		cError:= oJson:FromJson(cWkLgList)
		IF Empty(cError)
			conout("##APILEEFJIRA - UPDATE SCHEDULE - cWkLgList  ## VAI TESTAR O JSON "+cNextPg)
			aArrWL:= iif(Valtype(oJson['values'])<>'U',oJson['values'],Nil)
			conout("##APILEEFJIRA - UPDATE SCHEDULE - cWkLgList  ## passou o objeto para -> oArrWL - com "+alltrim(cValtochar(len(aArrWL)))+" elementos")
			cNextPg :=oJson['nextPage']
			lLastPg :=oJson['lastPage']
			if !(lLastPg)
				cNextPg:= STRTRAN(cNextPg,"https://jira.e-core.com/rest/",'')
			else
				cNextPg:=''
			endif
			cUrl1a:=cNextPg
			aDatah:=u_xTimeStamp(right(alltrim(cUrl1a),13))
		else
			conout("##APILEEFJIRA - UPDATE SCHEDULE - cWkLgList  ## Erro  =  "+cError)
			ConErr(cError)
			setRestFault(400)
			lLastPg := .T.
			lRet := .F.
		endif
		FreeObj(oJson)
		if lRet
			For nCountWL := 1 to len(aArrWL)
				If lEnd
					//Alert("Processamento cancelado!")
					Exit
				Endif
				oArrWL:=aArrWL[nCountWL]
				cWorklogId:=cValtoChar(iif(Valtype(oArrWL['worklogId'])<>'U',oArrWL['worklogId'],0))
				dWorklogId:=cValtoChar(iif(Valtype(oArrWL['updatedTime'])<>'U',oArrWL['updatedTime'],0))
				aDatah:=u_xTimeStamp(dWorklogId)
				if aDatah[1] > dDtaFim
					nCountWL :=len(aArrWL)
					cNextPg:=''
					exit
				endif
				if val(cWorklogId) > 0
					conout("##APILEEFJIRA - REST - UPDATE SCHEDULE  WORKLOGID "+cWorklogId+"  in " + dWorklogId )
			        /* CONSULTA   cUrl2 'tempo-timesheets/4/worklogs/%IDWORKLOG%' */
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
							conout("cListaSem -> " + cListaSem)
							MsgAlert("Não Existe _OnCall_ no Json do ID " + cWorklogId, " Leitura Jira")
							loop
						endif
						if !(jRet:HasProperty("_Role_"))
							cListaSem+="Não Existe _Role_ no Json do ID " + cWorklogId + CRLF
							conout("cListaSem -> " + cListaSem)
							MsgAlert("Não Existe _Role_ no Json do ID " + cWorklogId, " Leitura Jira")
							loop
						endif
					endif

					if !('errorMessages'$cOWorklog)
						if (FWJsonDeserialize(cOWorklog,@oWorklog))
							if !(oJson:HasProperty("attributes"))
								cListaSem+="FAlta [attributes] no JIRA  -> " + cWorklogId + CRLF + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							endif
							if !(oJson:HasProperty("issue"))
								cListaSem+="Falta [issue] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							endif
							jattri:= oJson['attributes']
							jissue:= oJson['issue']
							if !(jissue:HasProperty('id'))
								cListaSem+="Falta [issue][id] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cIssueId  :=cValtochar(oJson['issue']['id'])
							endif
							if !(jissue:HasProperty('accountKey'))
								cListaSem+="Falta [issue][accountKey] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cAccKey   :=cValtochar(oJson['issue']['accountKey'])
							endif
							if !(jattri:HasProperty('_OnCall_'))
								cListaSem+="Falta [attributes][_OnCall_] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cOnCall   :=lower(cValtochar(oJson['attributes']['_OnCall_']['value']))
							endif
							if !(jattri:HasProperty('_Role_'))
								cListaSem+="Falta [attributes][_Role_] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cOnRole   :=lower(cValtochar(oJson['attributes']['_Role_']['value']))
							endif
							if !(oJson:HasProperty('started'))
								cListaSem+="Falta [started] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cDataIni  :=left(cValtochar(oJson['started']),10)
							endif
							if !(oJson:HasProperty('billableSeconds'))
								cListaSem+="Falta [billableSeconds] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cTempoBil :=strzero(((oJson['billableSeconds']/60)/60),5,2)
							endif
							if !(oJson:HasProperty('timeSpentSeconds'))
								cListaSem+="Falta [timeSpentSeconds] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
								conout("cListaSem -> " + cListaSem)
								loop
							else
								cTempoSpt :=strzero(((oJson['timeSpentSeconds']/60)/60),5,2)
							endif
							FreeObj(oWorklog)
							cCliente  :=left(cAccKey,6)
							cCodEmp:=''
							cCodFil:=''
							aQryAcId:= U_QryAcID(cAccKey,cDataIni)
							cQry    := aQryAcId[1]
							cCodEmp	:= aQryAcId[2]
							cCodFil	:= aQryAcId[3]
							if !Empty(cCodEmp)
                            /* CONSULTA  cUrl5 "https://jira.e-core.com/rest/tempo-accounts/1/account/key/%AccountKey%"    //  Lista das Contas (Clientes)*/
								cURLWL:=strtran(cUrl5 ,'%AccountKey%',cAccKey)
								aWkLgList:=U_e_Rest(cURLWL)
								cGeratxt:= aWkLgList[1,1]
								oGerame := JsonObject():New()
								aResult:={}
								cError:=U_DoPArser(oGerame,cGeratxt,@aResult)
//								cError:= oGerame:FromJson(cGeratxt)
								if Empty(cError) //  (FWJsonDeserialize(cIssue,@oIssue))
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
										conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Json ERRO - categorytype do AccountKey")
										cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Json ERRO - categorytype do AccountKey" + CRLF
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
								endif
								FreeObj(oGerame)
                       		/* CONSULTA  cUrl4 'api/2/issue/%IDISSUE%/worklog/%IDWORKLOG%` */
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
								else
									conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ cIssue)
									cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " ERRO JsonRetorno:  " + cIssue + CRLF

								endif
							else
								conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " não existe contrato válido no Protheus")
								cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " não existe contrato válido no Protheus" + CRLF
							endif
						endif
					else
						cRetErr+="WorkLog ID " + cWorklogId + " Messagem de Erro no retorno do Json." + CRLF
					endif
				endif
			Next
		endif
	enddo


// Mensagem , de falta user no AD 
//	"Falta employeeNumber no cadastro do usuário no AD.  Pedir para o Tie deIT preencher o campo(employeeNumber)."




	(__cArqTrab)->(DbGobottom())
	conout("Criticando o clistaSem , se está vazio. ")
	if len(cListaSem) >0
		conout("Enviando E-mail do cListaSem ")
		cRetWMail:=U_JiraMail(cListaSem,"# CRITICO ! # JIRA FALTA TAGS ",iif(isblind(),"# VIA SCHEDULE - JIRASCH ","# Usuario - "+alltrim(UsrRetName( RetCodUsr() ))))
		//cRetWMail:=U_JiraMail(cListaSem,"# Problemas # Rotina JIRA UPDATE  #",iif(isblind(),"# VIA SCHEDULE - JIRASCH ","# Usuario - "+alltrim(UsrRetName( RetCodUsr() ))) )
//		cRetWMail:=U_JiraMail(cListaSem,"# Problemas # Rotina "+cCadastro,"# Usuario - "+alltrim(UsrRetName( RetCodUsr() )))
	endif

	IF (__cArqTrab)->(recno())>0
		aXEmp:={'01','02'}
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
		(__cArqTrab)->(DbClosearea())
	else
		(__cArqTrab)->(DbClosearea())
	endif
Return lRet
