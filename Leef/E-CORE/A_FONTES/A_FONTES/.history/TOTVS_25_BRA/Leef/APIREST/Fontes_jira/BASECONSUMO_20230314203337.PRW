#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#include "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'AP5MAIL.CH'
#include 'FINA811.CH'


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

User Function JiraLisy
	Local cPerg := PadR( "JAPI01", 10 )
	Local nOpcA		:= 0
	Local cInTime:=TIME()
	Private cCadastro	:= 'Leitura WorkLog por Data (Somente inclusão ID Inexistentes)'
	Private  dDataIni,dDataFim,lEnd
	Private __cArqTrab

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
		__cArqTrab := GetNextAlias()
		U_NTbJira(__cArqTrab)
		Processa( {|lEnd| ApiJira(dDataIni,dDataFim,@lEnd) }, cCadastro, 'Processando Consumo de de API-Worklog...' )
		If __oWKLeco <> Nil
			__oWKLeco:Delete()
			__oWKLeco:= Nil
		Endif
		conout("##APILEEFJIRA - #### START IN " + cInTime + " ##### "+" # "+alltrim(UsrRetName( RetCodUsr() )))
		conout("##APILEEFJIRA - #### END IN " + TIME() + " ##### ")
		conout("##APILEEFJIRA - #### TEMPO EXECUÇÃO "+ELAPTIME(cInTime, TIME())  + " ##### "+" # "+alltrim(UsrRetName( RetCodUsr() )))
	EndIf
Return


static Function ApiJira(dDataIni,dDataFim,lEnd)
	Local cWkLgList:=''
	Local lRet := .T.
	Local kk
	Local cNewID:=''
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
	Local _aParametros := {}
	local cNovoWLID:=''
	local cRetErr:=''
	Local nDis :=1
	default dDataIni := ctod('01/11/2021')
	private aJiraDePa :=  {}
	private cListaSem := ''
	oFile := FWFileReader():New('\BankTemplates\userjira\JIRAUSER.TXT')
	if (oFile:Open())
		while (oFile:hasLine())
			aadd(aJiraDePa,StrTokArr2(oFile:GetLine(),";", .T.))
		end
	endif
	oFile:Close()
	dDtaTmp:=dDataIni
	nDis:=dDataFim-dDataIni
	if nDis<=0
		nDis:=1
	endif
	procregua(nDis)
	While dDtaTmp<=dDataFim
		incproc("Lendo no JIRA Dia "+dtoc(dDtaTmp))
		cDtaFin:=dtos(dDtaTmp)
		cDtaFin:=left(cDtaFin,4)+'-'+substr(cDtaFin,5,2)+'-'+right(cDtaFin,2)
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
					cWorklogId:=cValtoChar(oWLJson[ixi]['originId'])
					cQry := "SELECT R_E_C_N_O_ RECSZ2, SZ21.Z2_DATA ,'01' EMPRESA "
					cQry += "FROM  SZ2010  SZ21 "
					cQry += " WHERE SZ21.Z2_WORKLOG = '"+cWorklogId+"' AND SZ21.D_E_L_E_T_<>'*' AND SZ21.Z2_MEDICAO <> ''"
					cQry += "Union "
					cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ22.Z2_DATA,'02' EMPRESA "
					cQry += "FROM  SZ2020 SZ22 "
					cQry += " WHERE SZ22.Z2_WORKLOG = '"+cWorklogId+"' AND SZ22.D_E_L_E_T_<>'*' AND SZ22.Z2_MEDICAO <> ''"
					cQry += "Union "
					cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ25.Z2_DATA,'05' EMPRESA "
					cQry += "FROM  SZ2050 SZ25 "
					cQry += " WHERE SZ25.Z2_WORKLOG = '"+cWorklogId+"' AND SZ25.D_E_L_E_T_<>'*' AND SZ25.Z2_MEDICAO <> ''"
					If Select("TMP") <> 0
						DBSelectArea("TMP")
						TMP->( DBCloseArea() )
					EndIf
					TCQUERY cQry NEW ALIAS "TMP"
					dbSelectArea("TMP")
					nRecSZ2:= TMP->RECSZ2
					TMP->( dbCloseArea() )
						/*###########################################################################*/
					if nRecSZ2<=0
						aadd(aJsonID,{cWorklogId,IXI})
						conout("Acumulando array com ID -> "+cvaltochar(cWorklogId)+" # "+alltrim(UsrRetName( RetCodUsr() )))
					endif
					// conout("APIJIRA ## TESTANDO Passando " + cvaltochar(IXI))
				Next IXI
				conout("Irá listar aJsonID com -> "+cvaltochar(len(aJsonID))+" de "+cvaltochar(lenJson))
				for ixi := 1 to len(aJsonID)
					lWLcontinua:=.T.
					nPosIXI:=aJsonID[IXI,2]
					cWorklogId:=cValtoChar(oWLJson[nPosIXI]['originId'])
					If lEnd
						Alert("Processamento cancelado!")
						Exit
					Endif
					if val(cWorklogId) > 0
						conout("Leitura linha 212 do ID -> "+cvaltochar(cWorklogId)+" # "+alltrim(UsrRetName( RetCodUsr() )))
						lAtribu:=oWLJson[nPosIXI]:HasProperty('attributes')
						lOnCall:=oWLJson[nPosIXI]['attributes']:HasProperty('_OnCall_')
						lRole:=oWLJson[nPosIXI]['attributes']:HasProperty('_Role_')
						if !((lAtribu .and. lOnCall .and. lRole))
							conout("WorkLog ID " + cWorklogId + ", Verifique Attributes-> onCall ou Role faltando.")
							cRetErr+="WorkLog ID " + cWorklogId + ", Verifique Attributes-> onCall ou Role faltando."+ CRLF
							loop
						endif
						if !(oWLJson[nPosIXI]:HasProperty("attributes"))
							cListaSem+="Não Existe TAG [attributes] no JIRA  -> " + cWorklogId + CRLF + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						endif
						if !(oWLJson[nPosIXI]:HasProperty("issue"))
							cListaSem+="Não Existe TAG [issue] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						endif
						jattri:= oWLJson[nPosIXI]['attributes']
						jissue:= oWLJson[nPosIXI]['issue']
						if !(jissue:HasProperty('id'))
							cListaSem+="Não Existe TAG [issue][id] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						else
							cIssueId  :=cValtochar(oWLJson[nPosIXI]['issue']['id'])
						endif
						if !(jissue:HasProperty('accountKey'))
							cListaSem+="Não Existe TAG [issue][accountKey] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						else
							cAccKey   :=cValtochar(oWLJson[nPosIXI]['issue']['accountKey'])
						endif
						if !(jattri:HasProperty('_OnCall_'))
							cListaSem+="Não Existe TAG [attributes][_OnCall_] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						else
							cOnCall   :=lower(cValtochar(oWLJson[nPosIXI]['attributes']['_OnCall_']['value']))
						endif
						if !(jattri:HasProperty('_Role_'))
							cListaSem+="Não Existe TAG [attributes][_Role_] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						else
							cOnRole   :=lower(cValtochar(oWLJson[nPosIXI]['attributes']['_Role_']['value']))
						endif
						if !(oWLJson[nPosIXI]:HasProperty('started'))
							cListaSem+="Não Existe TAG [started] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						else
							cDataIni  :=left(cValtochar(oWLJson[nPosIXI]['started']),10)
						endif
						if !(oWLJson[nPosIXI]:HasProperty('billableSeconds'))
							cListaSem+="Não Existe TAG [billableSeconds] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						else
							cTempoBil :=strzero(((oWLJson[nPosIXI]['billableSeconds']/60)/60),5,2)
						endif
						if !(oWLJson[nPosIXI]:HasProperty('timeSpentSeconds'))
							cListaSem+="Não Existe TAG [timeSpentSeconds] no JIRA  -> " + cWorklogId + CRLF  + " URL -> "+cURLWL
							conout("cListaSem -> " + cListaSem)
							loop
						else
							cTempoSpt :=strzero(((oWLJson[nPosIXI]['timeSpentSeconds']/60)/60),5,2)
						endif
//						cIssueId  :=cValtochar(oWLJson[nPosIXI]['issue']['id'])
//						cAccKey   :=cValtochar(oWLJson[nPosIXI]['issue']['accountKey'])
//						cOnCall   :=lower(cValtochar(oWLJson[nPosIXI]['attributes']['_OnCall_']['value']))
//						cOnRole   :=lower(cValtochar(oWLJson[nPosIXI]['attributes']['_Role_']['value']))
//						cDataIni  :=left(cValtochar(oWLJson[nPosIXI]['started']),10) // "started": "2021-10-15 09:00:00.000",
//						cTempoBil :=strzero(((oWLJson[nPosIXI]['billableSeconds']/60)/60),5,2)
//						cTempoSpt :=strzero(((oWLJson[nPosIXI]['timeSpentSeconds']/60)/60),5,2)
						//						cQry := " SELECT ECE.EMPRESA,ECE.FILIAL,ECE.CLIENTE "
//						cQry += " FROM  VW_PROTHEUSEMPFIL ECE "
//						cQry += " WHERE ECE.ACCOUNTID = '"+cAccKey+"' "
						cCliente  :=left(cAccKey,6)
						cCodEmp:=''
						cCodFil:=''
						aQryAcId:= U_QryAcID(cAccKey,cDataIni)
						cQry    := aQryAcId[1]
						cCodEmp	:= aQryAcId[2]
						cCodFil	:= aQryAcId[3]
// 						U_QryAcID(cAccKey,cDataIni)
// 						If Select("TMP") <> 0
// 							DBSelectArea("TMP")
// 							TMP->( DBCloseArea() )
// 						EndIf
// 						TCQUERY cQry NEW ALIAS "TMP"
// 						dbSelectArea("TMP")
// 						COUNT TO nRec
// 						TMP->(DbGoTop())
// 						if left(cAccKey,6) = '000000'  .OR. nRec<=0
// 							cCodEmp:='01'
// 							cCodFil:='0101'
// 						else
// 							cCodEmp:=TMP->EMPRESA
// 							cCodFil:=TMP->FILIAL
// 							cCodCli:=cCliente
// 						endif
// 						TMP->( dbCloseArea() )
						//  ####  NOVO AJUSTE EM 01/03/2023 - ANALISE DE TODA A MEDICAO DE CONTRATO E CUSTOMIZADOS
						if !Empty(cCodEmp)
						/*########### CONFERE SZ2 PARA SOMENTE WorkLogID inexstente #################
							cQry := " SELECT R_E_C_N_O_ RECSZ2 "
							cQry += " FROM  SZ2"+cCodEmp+"0  SZ2"
							//cQry += " WHERE Z2_FILIAL='" + cCodFil + "'"
							cQry += " WHERE SZ2.Z2_WORKLOG = '"+cWorklogId+"' "
							cQry += " AND SZ2.D_E_L_E_T_=''"
							If Select("TMP") <> 0
								DBSelectArea("TMP")
								TMP->( DBCloseArea() )
							EndIf
							TCQUERY cQry NEW ALIAS "TMP"
							dbSelectArea("TMP")
							nRecSZ2:= TMP->RECSZ2
							TMP->( dbCloseArea() )
						/*###########################################################################*/
							// if nRecSZ2<=0
								conout("WorkLog ID " + cWorklogId + " na lista para ser adicionado na Empresa "+ cCodEmp + " Filial "+cCodFil)
								cURLWL:=strtran(cUrl5 ,'%AccountKey%',cAccKey)
								aWkLgList:= U_e_Rest(cURLWL)
								cGeratxt:=aWkLgList[1,1]
								oGerame := JsonObject():New()
								// nova função de parse em array com a linha de estrutura, facilitará a comparação. 
								aResult:={}
								cError:=U_DoPArser(oGerame,cGeratxt,@aResult)
								/*
								cError:= oGerame:FromJson(cGeratxt)
								*/
							if Empty(cError)
								if aScan(aResult,"['category']['categorytype']['name']")<>0
									//if (type("oGerame['category']['categorytype']['name']") <> 'U')
									if Valtype(oGerame['category']['categorytype']['name']) <> 'U'
										cGerame:=iif(upper(oGerame['category']['categorytype']['name'])='BILLABL
										E','true','false')
										cCatCod:=iif(oGerame['category']['key']$('0110#0310'),'true','false')
										if upper(cGerame) == "FALSE"  .and. upper(oGerame['category']['categorytype']['name']) == ("INTERNO" .or. "INTERNAL")
											cCatCod:=oGerame['category']['key']
										endif
									else
										conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Não encontrado a categorytype do AccountKey")
										cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Não encontrado a categorytype do AccountKey" + CRLF
										lWLcontinua:=.F.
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
								cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " Erro no Json de retorno URL-> "+cURLWL + CRLF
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
									cNovoWLID+="WorkLog ID " + cWorklogId + " na lista para ser adicionado na Empresa "+ cCodEmp + " Filial "+cCodFil+CRLF
								else
									conout("WorkLog ID " + cWorklogId + ",IssueID "+cIssueId+", AccountID "+cAccKey+ " ERRO JsonRetorno:  " + cIssue)
									cRetErr+="WorkLog ID " + cWorklogId + ",IssueID "+cIssueId+", AccountID "+cAccKey+ " ERRO JsonRetorno:  " + cIssue + CRLF
								endif
							endif
							//else
							// conout("WorkLog ID " + cWorklogId + " Existente. (Não Registrar)")
							//endif
						else
							conout("WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " não existe contrato válido no Protheus")
							cRetErr+="WorkLog ID " + cWorklogId + ", AccountID "+cAccKey+ " não existe contrato válido no Protheus" + CRLF
						endif
					endif
				Next
				FreeObj(oWLJson)
			endif
		endif
		dDtaTmp++
	enddo
	(__cArqTrab)->(DbGobottom())
	IF (__cArqTrab)->(recno())>0
		aXEmp:={'01','02','03','05'}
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
		if len(Alltrim(cNovoWLID))>0
			cNewID:=U_LimpaID(cNovoWLID,cRetErr)
			if len(Alltrim(cNewID))>0
				cRetWMail:=U_JiraMail(cNewID,"# Adicionados ("+dtoc(dDataIni)+"-"+dtoc(dDataFim)+")","# Usuario - "+alltrim(UsrRetName( RetCodUsr() )))
				if len(alltrim(cRetWMail))>0
					//		Alert("Erro ao enviar e-mail" + CRLF + cvaltochar(cRetWMail))
				endif|
			endif
		endif
	endif
	(__cArqTrab)->(DbClosearea())
	if len(Alltrim(cRetErr))>0
		cRetWMail:=U_JiraMail(cRetErr,"*ERROS* ("+dtoc(dDataIni)+"-"+dtoc(dDataFim)+")","# Usuario - "+alltrim(UsrRetName( RetCodUsr() )))
		if len(alltrim(cRetWMail))>0
			//	Alert("Erro ao enviar e-mail" + CRLF + cvaltochar(cRetWMail))
		endif
	endif
	if len(cListaSem) >0
		conout("Enviando E-mail do cListaSem ")
		cRetWMail:=U_JiraMail(cListaSem,"# CRITICO ! # JIRA FALTA TAGS ",iif(isblind(),"# VIA SCHEDULE - JIRASCH ","# Usuario - "+alltrim(UsrRetName( RetCodUsr() ))))
//		cRetWMail:=U_JiraMail(cListaSem,"# Problemas # Rotina JIRA UPDATE  #",iif(isblind(),"# VIA SCHEDULE - BASECONSUMO ","# BASECONSUMO - Usuario - "+alltrim(UsrRetName( RetCodUsr() ))) )
//		cRetWMail:=U_JiraMail(cListaSem,"# Problemas # Rotina "+cCadastro,"# Usuario - "+alltrim(UsrRetName( RetCodUsr() )))
	endif
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} xTimeStamp
Testes da FWTimeStamp
@author Daniel Mendes
@since 20/04/2021
@version 1.0
/*/
//-------------------------------------------------------------------
user function xTimeStamp(cTimeStamp)
	local nDate as numeric
	local nTime as numeric
	local nHour as numeric
	local nMin as numeric
	local nSec as numeric
	local dDate as date
	local cTime as char
	default cTimeStamp := FWTimeStamp(4)
	nDate := ((((Val(cTimeStamp) / 1000)  / 60)  / 60 )  / 24)
//nDate := Val(cTimeStamp) / 60 / 60 / 24
	nTime := nDate - Int(nDate)
	nDate := Int(nDate)
	nHour := nTime * 24
	nMin := (nHour - Int(nHour)) * 60
	nHour := Int(nHour) -3 //TIMEZONE, pode verificar esse cálculo de outra forma...
	nSec := Int((nMin - Int(nMin)) * 60) //Pode ser usado o Ceiling...
	nMin := Int(nMin)
	dDate := CtoD("01/01/1970") + nDate
	cTime := StrZero(nHour, 2) + ":" + StrZero(nMin, 2) + ":" + StrZero(nMin, 2)
	// ConOut(dDate, cTime)
return({dDate,ctime})

/*
User Function FUAtualizaDados()
   Local _aParametros := {}
   _aParametros := {"01","02","000001","04"}
   StartJob("U_FUTesteJob()",GetEnvServer(),.F.,_aParametros)
Return
*/
// Esta funcao e a funcao chamada pela funcao StartJob
//		StartJob("U_ECO10()",GetEnvServer(),.F.,_aParametros)

User Function ECO10(paramixb)
	Local _cEmpresa := paramixb[1] // Usar o paramixb
	Local _aEMPZ2   := paramixb[2]
	Local _cFilial  := paramixb[3]
	Local cMsgFinal:=''
	Local aRet		:= {}
	Local aErro		:= {}
	Local aQuery	:= {}
	Local lOK		:= .T.
	local nX
	Local cMsg		:= ""
	Local cZ2Fil	:= ""
	Local cQuery	:= ""
	Local cAliasQry	:= ''
	Local cQuery2	:= ""
	Local cAliasCNB	:= ''
	Local cProduto	:= ""
	Local cRole		:= ""
	Local cData		:= ""
	Local cCliente	:= ""
	Local cLoja		:= "01"
	Local cUsuario	:= ""
	Local cDataEnv	:= ""
	Local cContrato	:= ""
	Local cRevisao	:= ""
	Local cPlanilha := ""
	Local cAcnID	:= ""
	Local cCC		:= ""
	Local dStartWork  :=CTOD("")
	Local dEndWork    := CTOD("")
	Local cClasse	:= ""
	Local cItem		:= ""
	Local cEC05		:= ""
	Local cEC06		:= ""
	Local cEC07		:= ""
	Local cEC08		:= ""
	Local cEC09		:= ""
	Local cWorklogID	:= ""
	Local cOnCall	:= ""
	Local LL
	Local cGeraMe	:= ""
	Local cCatCode	:= ""
	Local cDataWork	:= ""
	Local cErro		:= ""
	Local cItemPl	:= ""
	Local cDtIni	:= ""
	Local cDtFim	:= ""
	Local cProMed	:= ""
	Local lMedido	:= .T.
	Local lGrava	:= .T.
	Local cError := ''
	Local nACCOUNT 	:= 0
	Local nCLIENTE 	:= 0
	Local nDATA 	:= 0
	Local nONCALL 	:= 0
	Local nROLE 	:= 0
	Local nUSERID 	:= 0
	Local nWORKLOG 	:= 0
	Local nHORAS 	:= 0
	Local nGERAME 	:= 0
	Local nCATCODE 	:= 0
	Local nPRODUTO 	:= 0
	Local nDTENV 	:= 0
	Private nLimite   :=0
   /* A maioria das funcoes que sao chamadas de Job devem usar o prepare environment */
	// Memowrit("C:\temp\ECO10.txt","Acesso o JOB")
	RpcClearEnv()
	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial
	For LL:=1  to len( _aEmpZ2 )
		_aCmpZ2   := _aEmpZ2[LL]
		if nACCOUNT = 0
			nACCOUNT := aScan(_aCmpZ2,{|x| x[1] == "Z2_ACCOUNT"})
			nCLIENTE := aScan(_aCmpZ2,{|x| x[1] == "Z2_CLIENTE"})
			nDATA := aScan(_aCmpZ2,{|x| x[1] == "Z2_DATA"})
			nONCALL := aScan(_aCmpZ2,{|x| x[1] == "Z2_ONCALL"})
			nROLE := aScan(_aCmpZ2,{|x| x[1] == "Z2_ROLE"})
			nUSERID := aScan(_aCmpZ2,{|x| x[1] == "Z2_USERID"})
			nWORKLOG := aScan(_aCmpZ2,{|x| x[1] == "Z2_WORKLOG"})
			nHORAS := aScan(_aCmpZ2,{|x| x[1] == "Z2_HORAS"})
			nGERAME := aScan(_aCmpZ2,{|x| x[1] == "Z2_GERAME"})
			nCATCODE := aScan(_aCmpZ2,{|x| x[1] == "Z2_CATCODE"})
			nPRODUTO := aScan(_aCmpZ2,{|x| x[1] == "Z2_PRODUTO"})
			nDTENV := aScan(_aCmpZ2,{|x| x[1] == "Z2_DTENV"})
		endif
		nLimite :=0
		aRet		:= {}
		aErro		:= {}
		aQuery		:= {}
		lOK		:= .T.
		cMsg		:= ""
		cZ2Fil		:= ""
		cQuery		:= ""
		cAliasQry	:= GetNextAlias()
		cQuery2	:= ""
		cAliasCNB	:= GetNextAlias()
		cProduto	:= ""
		cRole		:= ""
		cData		:= ""
		cCliente	:= ""
		cLoja		:= "01"
		cUsuario	:= ""
		cDataEnv	:= ""
		cContrato	:= ""
		cRevisao	:= ""
		cPlanilha := ""
		cAcnID	:= ""
		cCC		:= ""
		dStartWork  :=CTOD("")
		dEndWork    := CTOD("")
		cClasse	:= ""
		cItem		:= ""
		cEC05		:= ""
		cEC06		:= ""
		cEC07		:= ""
		cEC08		:= ""
		cEC09		:= ""
		cWorklogID	:= ""
		cMessErr:=''
		cOnCall	:= ""
		cGeraMe	:= ""
		cCatCode	:= ""
		cDataWork	:= ""
		cErro		:= ""
		cItemPl	:= ""
		cDtIni	:= ""
		cDtFim	:= ""
		cProMed	:= ""
		lMedido	:= .T.
		lGrava	:= .T.
		cError 	:= ''
		cDataWork	:=_aCmpZ2[nDATA,2]
		//Memowrit("C:\temp\ECO10.txt","Acesso o JOB " + cDataWork)
		// Validacao dos campos obrigatorios
		If	Empty( _aCmpZ2[nWORKLOG,2] )		.Or.;
				Empty( _aCmpZ2[nCLIENTE,2] )	.Or.;
				Empty( _aCmpZ2[nDATA,2] )		.Or. ;
				Empty( _aCmpZ2[nACCOUNT,2] )	.Or.;
				Empty( _aCmpZ2[nPRODUTO,2] )	.Or. ;
				Empty( _aCmpZ2[nUSERID,2] )		.Or. ;
				ValType( _aCmpZ2[nHORAS,2] )  == "U" .Or. ;
				ValType( _aCmpZ2[nGERAME,2] ) == "U" .Or.;
				ValType( _aCmpZ2[nCATCODE,2] ) == "U"
			cMessErr+="Campos obrigatorios nao preenchidos. " + CRLF
		ElseIf DToC(cDataWork) == "  /  /  " //.Or. DToC(SToD(cDataEnv)) == "  /  /  "
			cMessErr+="Data invalida."+ CRLF
		ElseIf ValType( _aCmpZ2[nHORAS,2] ) <> "N"
			cMessErr+="Valor referenta a hora e invalido."+ CRLF
		ElseIf ValType(_aCmpZ2[nDTENV,2] ) = "U" .or. Empty( _aCmpZ2[nDTENV,2] )
			cMessErr+="Data de Envio com Conteudo NULO"+ CRLF
		Else
			cUsuario	:= AllTrim(  _aCmpZ2[nUSERID,2] )
			cDataEnv	:= dtos(_aCmpZ2[nDTENV,2])
			cProduto	:= AllTrim(  _aCmpZ2[nPRODUTO,2] )
			cRole		:= Iif( !Empty( _aCmpZ2[nROLE,2]),AllTrim(  _aCmpZ2[nROLE,2] ),"NONE" )
			cAcnID		:= AllTrim(  _aCmpZ2[nACCOUNT,2] )
			cCliente	:= AllTrim(  _aCmpZ2[nCLIENTE,2] )
			cWorklogID	:= AllTrim(  _aCmpZ2[nWORKLOG,2] )
			nNHoras		:= _aCmpZ2[nHORAS,2]
			cDataWork	:= dtos(_aCmpZ2[nDATA,2])
			cAcnIDOri	:= AllTrim(  _aCmpZ2[nACCOUNT,2] )
			cOnCall:=_aCmpZ2[nONCALL,2]
			cGeraMe:=_aCmpZ2[nGERAME,2]
			cCatCode:=alltrim(_aCmpZ2[nCATCODE,2])

			// Valida o account, o produto e o cliente
			cAcnIDAux:=Posicione("SZ3",1,xFilial("SZ3")+cAcnID,"Z3_MASTER")
			If !Empty(cAcnIDAux)
				cAcnID:=cAcnIDAux
			End
			//valida se os cadastros enviados existem na base
			cErro := WS10Valida( cAcnID, cProduto, cCliente , _cEmpresa, _cFilial, cUsuario)
			if ! empty(cErro)
				CONOUT('##APILEEFJIRA## LEEF_WORKLOG ## BASECONSUMO ## EMPRESA '+_cEmpresa+'- retorno do  WS10Valida com a cErro=' + cErro)
			endif
			If Empty( cErro )

				aAdd( aQuery,cProduto )
				aAdd( aQuery,cRole )

				For nX := 1 to 2
					// CONOUT('##APILEEFJIRA## For Next da query com  -> ' + aQuery[nX] )

					If Empty( cContrato ) // se nao achou contrato

						cQuery := " SELECT CN9.CN9_NUMERO,"
						cQuery += "	       CN9.CN9_REVISA,"
						cQuery += "	       CNB.CNB_ITEM,"
						cQuery += "	       CNC_LOJACL,"
						cQuery += "	       CNB_NUMERO,"
						cQuery += "	       CNB_LIMITE,"
						cQuery += "	       CN9_DTINIT,"
						cQuery += "	       CN9_DTFIM"
						cQuery += "	  FROM " + RetSQLName("CN9") + " CN9,"
						cQuery += "		   " + RetSQLName("CNC") + " CNC,"
						cQuery += "		   " + RetSQLName("CNB") + " CNB"
						cQuery += "	 WHERE CN9.CN9_FILIAL  = '" + xFilial("CN9") + "'"
						cQuery += "	   AND CN9.CN9_ACNID   = '" + cAcnID + "'"
						cQuery += "	   AND CN9.CN9_SITUAC  IN ('05','07','08') "
						cQuery += "    AND '" + cDataWork + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
						//cQuery += "	   AND (CN9_DTECOR='' OR '"+cDataWork+"' <= CN9_DTECOR )"
						//cQuery += "    AND '" + cDataWork + "' BETWEEN CN9.CN9_DTINIT AND CN9.CN9_DTFIM"
						cQuery += "	   AND CNC.CNC_FILIAL  = '" + xFilial("CNC") + "'"
						cQuery += "	   AND CNC.CNC_CLIENT  = '" + cCliente + "'"
						//cQuery += "	   AND CNC.CNC_LOJACL  = '01'"
						cQuery += "	   AND CNC.CNC_NUMERO  = CN9.CN9_NUMERO"
						cQuery += "	   AND CNC.CNC_REVISA  = CN9.CN9_REVISA"
						cQuery += "	   AND CNB.CNB_FILIAL  = '" + xFilial("CNB") + "'"
						cQuery += "	   AND CNB.CNB_CONTRA  = CN9.CN9_NUMERO"
						cQuery += "	   AND CNB.CNB_REVISA  = CN9.CN9_REVISA"
						cQuery += "	   AND CNB.CNB_PRODUT  = '" + aQuery[nX] + "'"
						cQuery += "	   AND CNC.D_E_L_E_T_ <> '*'"
						cQuery += "	   AND CN9.D_E_L_E_T_ <> '*'"
						cQuery += "	   AND CNB.D_E_L_E_T_ <> '*'"
						cnomSQL:="ecom010_CN9"+fWTIMESTAMP(1)"
						// MemoWrite("\"+cNomSql+".sql",cQuery)

						dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )

						cContrato	:= ( cAliasQry )->CN9_NUMERO
						cRevisao	:= ( cAliasQry )->CN9_REVISA
						cLoja		:= ( cAliasQry )->CNC_LOJACL
						cPlanilha   := ( cAliasQry )->CNB_NUMERO
						nLimite     := ( cAliasQry )->CNB_LIMITE
						dStartWork  := STOD(( cAliasQry )->CN9_DTINIT )
						dEndWork    := STOD(( cAliasQry )->CN9_DTFIM)
						//CONOUT('##APILEEFJIRA## Saindo da query  (285) -> ' + cnomSQL + ' com contrato = ' + cContrato )

						If !Empty( cContrato ) // se achou o contrato
							cProMed := aQuery[nX]
						EndIf

						( cAliasQry )->( dbCloseArea() )

					EndIf

				Next nX

//				CONOUT('##APILEEFJIRA## Saindo for NExt  (743) Gerame -> ' + cGeraMe + ' com contrato = ' + cContrato )
				If cGeraMe=="1".and.Empty(cContrato) //obrigatario achar contrato
					cMessErr+="Nao foi possivel encontrar contrato." + CRLF
				end
				if empty(cMessErr)
					// Entidades contabeis
					//aRet := WS10Regras( cContrato, cRevisao, cAcnID, cProduto, cRole )
					CONOUT('##APILEEFJIRA## Consultando CNF  (646) Empresa: '+_cEmpresa+') Gerame -> ' + cGeraMe + ' com contrato = ' + cContrato + ' ' + cEmpAnt)
					aRet := WS10Regras( cContrato, cRevisao, cAcnIDOri, cProduto, cRole,cCliente )
					cQuery := " SELECT CNF_DTAINI,"
					cQuery += "        CNF_DTAFIM,"
					cQuery += "        CNF_PARCEL "
					cQuery += "   FROM " + RetSQLName("CNF") + " CNF"
					cQuery += "  WHERE CNF_FILIAL='" + xFilial("CNF") + "'"
					cQuery += "    AND CNF_CONTRA='" + cContrato + "'"
					cQuery += "    AND CNF_REVISA='" + cRevisao + "'"
					cQuery += "    AND CNF_NUMPLA='" +cPlanilha + "'"
					cQuery += "    AND '" + cDataWork + "' BETWEEN CNF_DTAINI AND CNF_DTAFIM"
					cQuery += "    AND CNF.D_E_L_E_T_=''"
					cnomSQL:="ecom010_CNF"+fWTIMESTAMP(1)"
					// MemoWrite("\"+cNomSql+".sql",cQuery)
					dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )

					If ( cAliasQry )->(EOF())
						( cAliasQry )->( dbCloseArea() )

						cQuery := " SELECT TOP 1 CNF_DTAINI,"
						cQuery += "        CNF_DTAFIM,"
						cQuery += "        CNF_PARCEL "
						cQuery += "   FROM " + RetSQLName("CNF") + " CNF"
						cQuery += "  WHERE CNF_FILIAL='" + xFilial("CNF") + "'"
						cQuery += "    AND CNF_CONTRA='" + cContrato + "'"
						cQuery += "    AND CNF_REVISA='" + cRevisao + "'"
						cQuery += "    AND CNF_NUMPLA='" +cPlanilha + "'"
						cQuery += "    AND CNF.D_E_L_E_T_=''"
						cQuery += "    ORDER BY CNF_PARCEL DESC "
						cnomSQL:="ecom010_CNF_semDatawork_"+fWTIMESTAMP(1)"
						//  MemoWrite("\"+cNomSql+".sql",cQuery)

						dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )


						cDtIni := ( cAliasQry )->CNF_DTAINI
						cDtFim := ( cAliasQry )->CNF_DTAFIM
						cParcel:= ( cAliasQry )->CNF_PARCEL    //POR ENQUANTO NAO USO PARA NADA
					else
						cDtIni := ( cAliasQry )->CNF_DTAINI
						cDtFim := ( cAliasQry )->CNF_DTAFIM
						cParcel:= ( cAliasQry )->CNF_PARCEL    //POR ENQUANTO NAO USO PARA NADA


					END

					( cAliasQry )->( dbCloseArea() )

					// Gravacao da tabela SZ2
					// Caso haja o worklog na tabela SZ2, faz a alteracao, se nao, faz a inclusao
					dbSelectArea("SZ2")
					dbSetOrder(1) // Z2_FILIAL + Z2_WORKLOG
					CONOUT('##APILEEFJIRA##Consultando SZ2 Fil+Worklog (698) Empresa: '+_cEmpresa+' Gerame -> ' +xFilial("SZ2") + PadR( cWorklogID,TamSX3("Z2_WORKLOG")[1] ) + ' ' + cEmpAnt)
					If dbSeek( xFilial("SZ2") + PadR( cWorklogID,TamSX3("Z2_WORKLOG")[1] ) )
						CONOUT('##APILEEFJIRA##Consultando SZ2 achou ! ' + cEmpAnt )

						// Verifica se o contrato ja foi medido
						If Empty( SZ2->Z2_MEDICAO )
							lMedido := .F.
							lGrava	:= .F.
						EndIf

					Else
						CONOUT('##APILEEFJIRA## Consultando SZ2 NAO achou !')
						lMedido := .F.
						lGrava	:= .T.
					EndIf

					If !lMedido

						If !lGrava //alteracao
							//totaliza na CNB todas as horas executadas
							CONOUT('ALTERANDO  SZ2 382 - ! HrsRealiz  ' + cEmpAnt )
							HrsRealiz(SZ2->Z2_CONTRAT,SZ2->Z2_REVISA,SZ2->Z2_PLANILH,SZ2->Z2_PROMED,SZ2->Z2_HORAS*(-1), SZ2->Z2_MASTER )
						End
						RecLock("SZ2",lGrava) // Inclui
						SZ2->Z2_FILIAL	:= xFilial("SZ2")
						SZ2->Z2_PRODUTO	:= cProduto
						SZ2->Z2_ROLE	:= upper(cRole)
						SZ2->Z2_ONCALL	:= cOnCall
						SZ2->Z2_HORAS	:= nNHoras
						SZ2->Z2_DATA	:= SToD(cDataWork)
						SZ2->Z2_CLIENTE	:= cCliente
						SZ2->Z2_LOJA	:= cLoja
						SZ2->Z2_CONTRAT	:= cContrato
						SZ2->Z2_REVISA	:= cRevisao
						SZ2->Z2_WORKLOG	:= cWorklogID
						SZ2->Z2_CATCODE	:= cCatCode
						SZ2->Z2_GERAME	:= cGeraMe
						SZ2->Z2_USERID	:= cUsuario
						SZ2->Z2_DTENV	:= SToD(cDataEnv)
						SZ2->Z2_DTREC	:= Date()
						SZ2->Z2_PROMED	:= cProMed
						SZ2->Z2_DTINI	:= SToD(cDtIni)
						SZ2->Z2_DTFIM	:= SToD(cDtFim)
						SZ2->Z2_MASTER	:= cAcnIDOri
						SZ2->Z2_PLANILH := cPlanilha

						SZ2->Z2_CC		:= aRet[CC]
						SZ2->Z2_CLASSE	:= aRet[CLASSE]
						SZ2->Z2_ITEM	:= aRet[ITEM]
						SZ2->Z2_EC05	:= aRet[EC05]
						SZ2->Z2_EC06	:= aRet[EC06]
						SZ2->Z2_EC07	:= aRet[EC07]
						SZ2->Z2_EC08	:= aRet[EC08]
						SZ2->Z2_EC09	:= aRet[EC09]
						SZ2->Z2_EC10	:= cAcnID
						SZ2->Z2_UNIDORC	:= aRet[UNIDORC]
						SZ2->Z2_CLORCD  := aRet[CLORCDB]
						SZ2->Z2_CLORCC  := aRet[CLORCCR]
						SZ2->Z2_OPERC   := aRet[OPERC]
						SZ2->Z2_OPERD   := aRet[OPERD]
						SZ2->Z2_OPERC   := aRet[OPERC]
						MsUnLock()
						If Empty( cContrato )
							cMessage:= "Inclusao/Alteracao concluida com sucesso. Contrato nao foi gravado pois nao foi encontrado." + cEmpAnt
							CONOUT('##APILEEFJIRA## APOS - ALTERANDO  SZ2 432- ! Contrato vazio - Empresa '+_cEmpresa + CRLF + cMessage + cEmpAnt)
						Else
							cMessage:="Inclusao/Alteracao concluida com sucesso. "+ cEmpAnt
							CONOUT('APOS - ALTERANDO  SZ2 432- ! Com Contrato -  Empresa '+_cEmpresa+ CRLF + cMessage)
							//grava nas worklogs a quantidade de horas que deve ser medido
							fGravaHrs(cContrato,cRevisao,cPlanilha,cProMed)
							//totaliza na CNB todas as horas executadas
							HrsRealiz(cContrato,cRevisao,cPlanilha,cProMed,nNHoras,cAcnIDOri)
						EndIf
					Else
						cMessErr+="Nao foi possivel alterar o Worklog " + AllTrim(cWorklogID) + ", pois o contrato referente ao mesmo ja foi medido."+ CRLF
					EndIf
				endif
			Else
				cMessErr+="## ERROR #### APILEEFJIRA - Worklog " + AllTrim(cWorklogID) + ": " + cErro+ CRLF
			EndIf
		EndIf
		if !empty(cMessErr)
			conout( "## ERROR #### APILEEFJIRA - Worklog " + AllTrim(cWorklogID) + ": " + cMessErr)
			cMsgFinal+="Worklog ID " + AllTrim(cWorklogID) + ": "+  cMessErr +  CRLF + ;
				' AccountID ' +  _aCmpZ2[nACCOUNT,2] +  CRLF + ;
				' Produto  ' + _aCmpZ2[nPRODUTO,2] +  CRLF + ;
				' User ' + _aCmpZ2[nUSERID,2]
		endif
	Next
	RpcClearEnv()
Return(cMsgFinal)


Static Function WS10Valida( cAcnID, cProduto, cCliente, cEmpMov, cFilMov,cUsuario)
	Local cMsg := ""
	local aAreaVL:= getarea()
// Valida Account
	dbSelectArea("SZ3")
	dbSetOrder(1)
	If !dbSeek( xFilial("SZ3") + cAcnID )
		cMsg += "Account("+ cAcnID + ")"
	EndIf

// Valida Produto
	dbSelectArea("SB1")
	dbSetOrder(1)
	If !dbSeek( xFilial("SB1") + cProduto )
		If Empty(cMsg)
			cMsg += "Produto("+ cProduto + ")"
		Else
			cMsg += "/Produto("+ cProduto + ")"
		EndIf
	EndIf

// Valida Cliente
	dbSelectArea("SA1")
	dbSetOrder(1)
	If !dbSeek( xFilial("SA1") + cCliente )
		If Empty(cMsg)
			cMsg += "Cliente("+ cCliente + ")"
		Else
			cMsg += "/Cliente("+ cCliente + ")"
		EndIf
	EndIf

	If !Empty(cMsg)
		cMsg += " nao encontrado.  ("+cEmpMov+"/"+cFilMov+")  UserId(AD)-> "+ cUsuario
	EndIf
	restarea(aAreaVL)
Return( cMsg )



//--------------------------------------------------------------
Static Function fGravaHrs(cContrato,cRevisa,cPlanilha,cProduto)
//---------------------------------------------------------------
	Local aArea:=GetArea()
	Local cTpCto:=Posicione("CN9",1,xFilial("CN9")+cContrato+cRevisa,"CN9_TPCTO")
	Local cTpMed:=Posicione("CN1",1,xFilial("CN1")+cTpCto,"CN1_MEDTP")
	Local dDtaINIC:=CN9->CN9_DTINIT
	Local dDtaFimC:=If(CN9->CN9_DTECOR>CN9->CN9_DTFIM,CN9->CN9_DTECOR,CN9->CN9_DTFIM)
	Local nLimCNB:=fCNBLIM(cContrato,cRevisa,cPlanilha,cProduto)
	Local nLimCN9:=CN9->CN9_LIMITE
	LOCAL dDtaINIP:=SZ2->Z2_DTINI
	LOCAL dDtaFimP:=SZ2->Z2_DTFIM
	Local nHrsAMedir:=SZ2->Z2_HORAS
	lOCAL lGrava:=.t.
	Local nLimite:=0
	If nLimCN9<>0
		nLimite:=nLimCN9
		cProduto:=""
	Endif
	if nLimCNB<>0
		nLimite:=nLimCNB
	End

	IF cTpMed=='1'  //HOURLY - DEDICATED RESOURCE

	ELSEIF cTpMed=='2'//     	MONTHLY - DEDICATED RESOURCE  -atlassian -
		nHrsAMedir:=0

	ELSEIF cTpMed=='3'//     	RECURRING + HOURLY -neogrid-

		fUpdSz2(cContrato,cRevisa,cPlanilha,cProduto,dDtaINIP,dDtaFimP,nLimite,"1",cTpMed)
		lGrava:=.F.

	ELSEIF cTpMed=='4'//     	RECURRING - FIXED

	ELSEIF cTpMed=='5'//     	BUCKET OF HOURS WITHOUT CAP - sempre medir tudo o que for feito

	ELSEIF cTpMed=='6'//     	BUCKET OF HOURS WITH CAP
		fUpdSz2(cContrato,cRevisa,cPlanilha,cProduto,dDtaINIC,dDtaFimC,nLimite,"2",cTpMed)  //1=cobra apos 2=cobra ate
		conout('limite ->>>'+str(nLimite,10,2))

		lGrava:=.F.

	ELSEIF cTpMed=='7'//     	PROJECT - FIXED
		nHrsAMedir:=0

	ELSEIF cTpMed=='8'//     	NON-REFUNDABLE RETAINER/HOURS  - vamos cobrar após o limite ter sido ultrapassado
		fUpdSz2(cContrato,cRevisa,cPlanilha,cProduto,dDtaINIC,dDtaFimC,nLimite,"1",cTpMed)
		lGrava:=.F.

	ELSEIF cTpMed=='9 '//    	NON-REFUNDABLE RETAINER/MONEY    - rever
		nHrsAMedir:=0

	END
	if lGrava
		RecLock("SZ2",.f.)
		SZ2->Z2_HRSMED:=nHrsAMedir
		msUnlock()
	End
	RestArea(aArea)
Return .t.
//-------------------------------------------------------------------------------------------------------
Static Function HrsRealiz(cContrato,cRevisa,cPlanilha,cProduto,nHoras,cMaster)
//-------------------------------------------------------------------------------------------------------

	cQuery:=" UPDATE "+RetSqlName("CNB")
	cQuery+=" SET CNB_HRREAL=CNB_HRREAL + "+Str(nHoras,11,7)
	cQuery+=" FROM "+RetSqlName("CN9")+" CN9 "
	cQuery+=" WHERE"
	cQuery+=" CNB_FILIAL  = '" + xFilial("CNB") + "'"
	cQuery+=" AND CNB_CONTRA  = '"+cContrato+"'"
	cQuery+=" AND CNB_REVISA  = '"+cRevisa+"'"
	cQuery+=" AND CNB_FILIAL  = CN9_FILIAL "
	cQuery+=" AND CNB_CONTRA  = CN9_NUMERO "
	cQuery+=" AND CNB_REVISA  = CN9_REVISA "
	cQuery+=" AND CNB_NUMERO  = '"+cPlanilha+"'"
	cQuery+=" AND CNB_PRODUT  = '" + cProduto + "'"
	IF !Empty(cMaster)
		cQuery+=" AND CN9_ACNID  = '" + cMaster + "'"
	End
	cQuery+=" AND "+RetSqlName("CNB")+".D_E_L_E_T_ <> '*'"
	cQuery+=" AND CN9.D_E_L_E_T_='' "

//MemoWrite("\ecom010_1.sql",cQuery)

	nRet:=TcSqlExec(cQuery)

	cQuery:=" UPDATE "+RetSqlName("CNB")
	cQuery+=" SET CNB_HRSALD = CASE WHEN CNB_HRREAL > CNB_QUANT THEN 0 ELSE CNB_QUANT-CNB_HRREAL END "
	cQuery+=" WHERE"
	cQuery+=" CNB_FILIAL  = '" + xFilial("CNB") + "'"
	cQuery+=" AND CNB_CONTRA  = '"+cContrato+"'"
	cQuery+=" AND CNB_REVISA  = '"+cRevisa+"'"
	cQuery+=" AND CNB_NUMERO  = '"+cPlanilha+"'"
	cQuery+=" AND CNB_PRODUT  = '" + cProduto + "'"
	cQuery+=" AND D_E_L_E_T_ <> '*'"

//MemoWrite("\ecom010_2.sql",cQuery)

	nRet:=TcSqlExec(cQuery)

REturn .t.

//-----------------------------------------------------------------------------------------------------
Static Function fUpdSZ2(cContrato,cRevisa,cPlanilha,cProduto,dDtaINI,dDtaFim,nLimite,cTipoLim,cTpMed)
//-----------------------------------------------------------------------------------------------------
	Local cAliasQry	:= GetNextAlias()
	lOCAL AREA:=GETAREA()
	// Local nApontadas:=0
	// LOCAL nQtdMedir:=0
	local nQtdAMedir:=0
	Local nJaMed    :=0
	Local lMedir
	//Local lFirst:=.F.
	Local nAuxLim:=0
	Local lZerar :=.F.

	If cTipoLim=='1' //medir apos limite
	Else
		lMedir:=.T. //medir ate chegar o limite
	End

	cQuery := " SELECT R_E_C_N_O_ RECSZ2 "
	cQuery += " FROM " + RetSQLName("SZ2") + " SZ2"
	cQuery += " WHERE Z2_FILIAL='" + xFilial("SZ2") + "'"
	cQuery += " AND Z2_CONTRAT='" + cContrato + "'"
	cQuery += " AND Z2_GERAME='1'" //MANOEL 4/2/17
	cQuery += " AND Z2_REVISA='" + cRevisa + "'"
	If !Empty(cProduto)
		cQuery += " AND Z2_PROMED='" + cProduto + "'"
	End
	cQuery += " AND (Z2_PLANILH='" + cPlanilha + "' OR Z2_PLANILH='')"
	cQuery += " AND Z2_DATA BETWEEN '"+DTOS(dDtaINI)+"' AND '"+dtos(dDtaFim)+"'"
	cQuery += " AND SZ2.D_E_L_E_T_=''"
	cQuery += " ORDER BY Z2_DATA,Z2_WORKLOG "

	//MemoWrite("\ecom010_3x.sql",cQuery)

	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )
	dbSelectArea(cAliasQry)
	While !eof()
		dbSelectArea("SZ2")
		dbGoTo(	( cAliasQry )-> RECSZ2 )

		nAuxLim+=SZ2->Z2_HORAS

		If cTipoLim =="1" //marcar as WL apos ultrapassado o limite

			If nAuxLim>nLimite
				nQtdAMedir:= nAuxLim- nLimite-nJaMed
				nJaMed    += nQtdAMedir
			Elseif nAuxLim<=nLimite
				nQtdAMedir:= 0
			End

		ElseIf cTipoLim =="2"//marcar as WL ate ultrapassado o limite

			If lZerar
				nQtdAMedir:=0
			else
				If nAuxLim > nLimite
					nQtdAMedir:=nAuxLim - nLimite
					lZerar    :=.T.
				else
					nQtdAMedir:=SZ2->Z2_HORAS
				end
			End

			/*nAuxLim2:=nAuxLim-SZ2->Z2_HORAS
			
			If nAuxLim2>nLimite
				nQtdAMedir:= 0
			Else
			
				If nAuxLim>nLimite
					nQtdAMedir:=SZ2->Z2_HORAS - (nAuxLim2-nLimite)	
				Else
					nQtdAMedir:=SZ2->Z2_HORAS
				End
			End*/
		end
		RecLock("SZ2",.f.)
		SZ2->Z2_HRSMED:=nQtdAMedir
		MSUNLOCK()

		//CONOUT('GRAVANDO CONTRA '+cContrato+" "+str(nAuxLim,15,6)+" LIMITE "+str(nLimite,15,6)+' gravando '+str(nQtdAMedir,16,6)+' horas na wl a medir'+str(SZ2->Z2_HRSMED,15,6))
		
		dbSelectArea(cAliasQry)		
		dbSkip()
	End
	
	/*
	While !eof()
		dbSelectArea("SZ2")
		dbGoTo(	( cAliasQry )-> RECSZ2 )
		
		If cTipoLim =="1" //marcar as WL apos ultrapassado o limite
		
			nApontadas+=SZ2->Z2_HORAS
		
			If nApontadas>nLimite
				If lFirst
					nQtdMedir:=SZ2->Z2_HORAS	
					lFirst:=.F.
				else
					nQtdMedir:=nApontadas - nLimite
					//lFirst:=.t.
				end
			else
				nQtdMedir:=0
			End
			
		ElseIf cTipoLim =="2"//marcar as WL ate ultrapassado o limite
			nApontadas+=SZ2->Z2_HORAS
			
			If nApontadas<=nLimite
				nQtdMedir:=SZ2->Z2_HORAS	           
			
			Else
				If lFirst
					nQtdMedir:=nApontadas - nLimite
					lFirst:=.F.
				else
					nQtdMedir:=0
				end
			End
		end
		

		RecLock("SZ2",.f.)
		SZ2->Z2_HRSMED:=nQtdMedir
		MSUNLOCK()

		CONOUT('GRAVANDO CONTRA '+cContrato+"  PROD "+cProduto+" WL "+SZ2->Z2_WORKLOG+" "+str(nApontadas,15,6)+" LIMITE "+str(nLimite,15,6)+' gravando '+str(nQtdMedir,16,6)+' horas a med (antes)'+str(SZ2->Z2_HRSMED,15,6))
		
		dbSelectArea(cAliasQry)		
		dbSkip()
	End
	*/

			( cAliasQry )->( dbCloseArea() )

			RESTAREA(AREA)
			Return



Static Function fCNBLIM(cContrato,cRevisa,cPlanilha,cProduto)
	Local aArea:=GETAREA()
	Local nLim:=0
	cQuery:=" SELECT CNB_LIMITE FROM "+RetSqlName("CNB")
	cQuery+=" WHERE"
	cQuery+=" CNB_FILIAL  = '" + xFilial("CNB") + "'"
	cQuery+=" AND CNB_CONTRA  = '"+cContrato+"'"
	cQuery+=" AND CNB_REVISA  = '"+cRevisa+"'"
	cQuery+=" AND CNB_NUMERO  = '"+cPlanilha+"'"
	cQuery+=" AND CNB_PRODUT  = '" + cProduto + "'"
	cQuery+=" AND D_E_L_E_T_ <> '*'"
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),"TRBCNB",.F.,.T. )
	dbSelectArea("TRBCNB")
	nLim:=TRBCNB->CNB_LIMITE
	dbCloseArea()
	RestArea(aArea)
Return nLim

Static Function WS10Regras( cContrato, cRevisao, cAcnID, cProduto, cRole,cCliente )

	Local nX			:= 0
	Local nY			:= 0
	// Local cProdCNB		:= ""
	Local cQuery		:= ""
	Local cAliasCNB		:= GetNextAlias()
	Local aRet			:= {}
	Local aCampos		:= {}
	Local aQuery		:= {}
	Local lAchou		:= .F.
	Local cProdMed		:=""

// Array com os campos que serao gravados nas tabelas CNB, SZ3 e SB1
	aAdd(aCampos,{"CNB_CC"     ,"CNB_CLVL"       ,"CNB_ITEMCT"     ,"CNB_EC05DB"     ,"CNB_EC06DB"     ,"CNB_EC07DB"     ,"CNB_EC08DB"    ,"CNB_EC09DB"		,"CNB_CLORCD" 	,"CNB_CLORCC"	 ,"CNB_OPERC"	 ,"CNB_OPERC"    } )
	aAdd(aCampos,{"SZ3->Z3_CC" ,"SZ3->Z3_CLVL"   ,"SZ3->Z3_ITEMCT" ,"SZ3->Z3_EC05DB" ,"SZ3->Z3_EC06DB" ,"SZ3->Z3_EC07DB" ,"SZ3->Z3_EC08DB","SZ3->Z3_EC09DB" ,"SZ3->Z3_CLORCD" ,"SZ3->Z3_CLORCC","SZ3->Z3_OPERC","SZ3->Z3_OPERD"} )
	aAdd(aCampos,{"SB1->B1_CC" ,"SB1->B1_CLORCAM","SB1->B1_ITEMCC" ,"SB1->B1_EC05DB" ,"SB1->B1_EC06DB" ,"SB1->B1_EC07DB" ,"SB1->B1_EC08DB","SB1->B1_EC09DB" ,"SB1->B1_CLORCD" ,"SB1->B1_CLORCC","SB1->B1_OPERC","SB1->B1_OPERD"} )

	For nX := 1 to Len( aCampos[1] )

		lAchou := .F.

		//1o nivel  - CONTRATO
		If !Empty( cContrato ) // Caso haja contrato

			aAdd( aQuery,cProduto )
			aAdd( aQuery,cRole )

			For nY := 1 to 2

				If !lAchou

					// Faz a busca pelo Role ou pelo Produto
					cQuery := " SELECT CNB_CC,"
					cQuery += "        CNB_CLVL,"
					cQuery += "        CNB_ITEMCT,"
					cQuery += "        CNB_EC05DB,"
					cQuery += "        CNB_EC06DB,"
					cQuery += "        CNB_EC07DB,"
					cQuery += "        CNB_EC08DB,"
					cQuery += "        CNB_EC09DB,"
					cQuery += "        CNB_CLORCD,"
					cQuery += "        CNB_CLORCC,"
					cQuery += "        CNB_OPERC,"
					cQuery += "        CNB_PRODUT,"
					cQuery += "        CNB_OPERD"
					cQuery += "  FROM " + RetSQLName("CNB")
					cQuery += " WHERE CNB_FILIAL  = '" + xFilial("CNB") + "'"
					cQuery += "   AND CNB_CONTRA  = '" + cContrato + "'"
					cQuery += "   AND CNB_REVISA  = '" + cRevisao + "'"
					cQuery += "   AND CNB_PRODUT  = '" + aQuery[nY] + "'"
					cQuery += "   AND D_E_L_E_T_ <> '*'"
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCNB,.F.,.T. )

					IF !EOF()
						cProdMed:= (cAliasCNB )-> CNB_PRODUT
					END

					If !Empty( ( cAliasCNB )->&( aCampos[CNB,nX] ) ) // CNB->CNB_CC
						aAdd( aRet,( cAliasCNB )->&( aCampos[CNB,nX] ) )
						lAchou	:= .T.
					EndIf

					( cAliasCNB )->( dbCloseArea() )

				EndIf

			Next nY

			//2o nivel - ACCOUNT ID
			If !lAchou // Se nao encontrou na CNB, procura na SZ3

				dbSelectArea("SZ3")
				dbSetOrder(1)
				If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )

					If !Empty( &(aCampos[SZ3,nX]) ) // SZ3->Z3_CC
						aAdd( aRet,&(aCampos[SZ3,nX]) )
						lAchou	:= .T.
					EndIf

				EndIf

			EndIf

			//3o nivel
			If !lAchou .and.!empty(cProdMed) // Se nao encontrou na SZ3, procura na SB1 DO PRODUTO DA MEDICAO

				dbSelectArea("SB1")
				dbSetOrder(1)

				If dbSeek( xFilial("SB1") + PadR( cProdMed,TamSX3("B1_COD")[1] ) )

					If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
						aAdd( aRet,&(aCampos[SB1,nX]) )
						lAchou	:= .T.
					EndIf

				EndIf

			EndIf
			//--------------------------------------------------------
			//4o nivel
			//--------------------------------------------------------
			If !lAchou // Se nao encontrou na SZ3, procura na SB1

				dbSelectArea("SB1")
				dbSetOrder(1)

				If dbSeek( xFilial("SB1") + PadR( cProduto,TamSX3("B1_COD")[1] ) )

					If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
						aAdd( aRet,&(aCampos[SB1,nX]) )
						lAchou	:= .T.
					EndIf

				EndIf

			EndIf

		Else // NAO TEM CONTRATO INFORMADO

			//--------------------------------------------------------
			//2o nivel --ACCOUNT ID
			//--------------------------------------------------------
			dbSelectArea("SZ3")
			dbSetOrder(1)
			If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )

				If !Empty( &(aCampos[SZ3,nX]) ) // SZ3->Z3_CC
					aAdd( aRet,&(aCampos[SZ3,nX]) )
					lAchou	:= .T.
				EndIf

			EndIf

		EndIf

		//--------------------------------------------------------
		//3o nivel -- PRODUTO (PESSOA - PROTHEUSITEMID)
		//--------------------------------------------------------
		If !lAchou // Se nao achou, procura na SB1

			dbSelectArea("SB1")
			dbSetOrder(1)

			If dbSeek( xFilial("SB1") + PadR( cProduto,TamSX3("B1_COD")[1] ) )

				If !Empty( &(aCampos[SB1,nX]) ) // SB1->B1_CC
					aAdd( aRet,&(aCampos[SB1,nX]) )
					lAchou	:= .T.
				EndIf

			EndIf

		EndIf

		If !lAchou // Se nao encontrou nehum valor, adiciona uma string vazia
			aAdd( aRet,"" )
		EndIf

	Next nX

	Aadd(aRet,"") //unid orcamentaria
	cUnidOrc:=Posicione("SA1",1,xFilial("SA1")+cCliente+"01","A1_UNIORC")
	If Empty(cUnidOrc)

		dbSelectArea("SZ3")
		dbSetOrder(1)
		If dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) )
			If !Empty(Z3_UNIDORC)
				cUnidOrc:=Z3_UNIDORC
			End
		EndIf
	End
	If Empty(cUnidOrc)
		cUnidOrc:=cCliente
	End
	aRet[UNIDORC]:=cUnidOrc   //pos 13

Return( aRet )




/*
{
    "billableSeconds": 3600,
    "timeSpent": "1h",
    "timeSpentSeconds": 3600,
    "issue": {
        "internalIssue": false,
        "components": [],
        "issueType": "Task",
        "projectId": 23780,
        "projectKey": "VAG",
        "iconUrl": "/secure/viewavatar?size=xsmall&avatarId=16550&avatarType=issuetype",
        "summary": "Vagas.com - Lançamento de horas billable - ciência de dados",
        "versions": [],
        "reporterKey": "JIRAUSER30587",
        "accountKey": "000015-0009",
        "issueStatus": "To Do",
        "key": "VAG-1",
        "id": 882761
    },
    "tempoWorklogId": 783549,
    "comment": "Reunião para definição de tasks e alocação para as próximas semanas.",
    "location": {
        "name": "Default Location",
        "id": 1
    },
    "attributes": {
        "_OnCall_": {
            "workAttributeId": 1,
            "value": "false",
            "type": "DYNAMIC_DROPDOWN",
            "key": "_OnCall_",
            "name": "On Call"
        },
        "_Role_": {
            "workAttributeId": 2,
            "value": "NONE",
            "type": "DYNAMIC_DROPDOWN",
            "key": "_Role_",
            "name": "Role"
        }
    },
    "started": "2021-10-15 09:00:00.000",
    "dateCreated": "2021-10-22 16:06:23.000",
    "dateUpdated": "2021-10-22 16:06:26.000",
    "originTaskId": 882761,
    "worker": "JIRAUSER30807",
    "updater": "JIRAUSER30807",
    "originId": 783549
}
*/


//### URL4   #### RETORNO ####
/*
{
    "self": "https://jira.e-core.com/rest/api/2/issue/882761/worklog/783549",
    "author": {
        "self": "https://jira.e-core.com/rest/api/2/user?username=marcio.campassi",
        "name": "marcio.campassi",
        "key": "JIRAUSER30807",
        "emailAddress": "marcio.campassi@e-core.com",
        "avatarUrls": {
            "48x48": "https://jira.e-core.com/secure/useravatar?ownerId=JIRAUSER30807&avatarId=31050",
            "24x24": "https://jira.e-core.com/secure/useravatar?size=small&ownerId=JIRAUSER30807&avatarId=31050",
            "16x16": "https://jira.e-core.com/secure/useravatar?size=xsmall&ownerId=JIRAUSER30807&avatarId=31050",
            "32x32": "https://jira.e-core.com/secure/useravatar?size=medium&ownerId=JIRAUSER30807&avatarId=31050"
        },
        "displayName": "Marcio Luis DAbronzo Campassi dos Santos",
        "active": true,
        "timeZone": "America/Sao_Paulo"
    },
    "updateAuthor": {
        "self": "https://jira.e-core.com/rest/api/2/user?username=marcio.campassi",
        "name": "marcio.campassi",
        "key": "JIRAUSER30807",
        "emailAddress": "marcio.campassi@e-core.com",
        "avatarUrls": {
            "48x48": "https://jira.e-core.com/secure/useravatar?ownerId=JIRAUSER30807&avatarId=31050",
            "24x24": "https://jira.e-core.com/secure/useravatar?size=small&ownerId=JIRAUSER30807&avatarId=31050",
            "16x16": "https://jira.e-core.com/secure/useravatar?size=xsmall&ownerId=JIRAUSER30807&avatarId=31050",
            "32x32": "https://jira.e-core.com/secure/useravatar?size=medium&ownerId=JIRAUSER30807&avatarId=31050"
        },
        "displayName": "Marcio Luis DAbronzo Campassi dos Santos",
        "active": true,
        "timeZone": "America/Sao_Paulo"
    },
    "comment": "Reunião para definição de tasks e alocação para as próximas semanas.",
    "created": "2021-10-22T16:06:23.000-0300",
    "updated": "2021-10-22T16:06:26.000-0300",
    "started": "2021-10-15T09:00:00.000-0300",
    "timeSpent": "1h",
    "timeSpentSeconds": 3600,
    "id": "783549",
    "issueId": "882761"
}*/


/*
Payload da consulta de WorkLog por data de criação
{
"accountId": [
12345
],
"accountKey": [
"ACC"
],
"categoryId": [
12345
],
"categoryTypeId": [
12345
],
"customerId": [
12345
],
"epicKey": [
"PROJ-1234"
],
"filterId": [
12345
],
"from": "yyyy-MM-dd",
"include": [
"ISSUE"
],
"includeSubtasks": true,
"locationId": [
0
],
"projectId": [
12345
],
"projectKey": [
"PROJ"
],
"roleId": [
12345
],
"taskId": [
12345
],
"taskKey": [
"PROJ-1234"
],
"teamId": [
12345
],
"to": "yyyy-MM-dd",
"worker": [
"johnDoe"
]
}
*/



User Function NTbJira(__cArqTrab)
	Local lRet		As Logical
	Local aStru		As Array
	lRet		:= .F.
	aStru		:= SZ2->(DBSTRUCT()) //Estrutura da tabela de Situações de cobrança.
	aAdd(aStru, {'Z2_EMPRE','C',2,0}) // Adiciono o campo EMPRESA
	aAdd(aStru, {'Z2_ACCOUNT','C',15,0}) // Adiciono o campo EMPRESA
	If __oWKLeco <> Nil
		__oWKLeco:Delete()
		__oWKLeco	:= Nil
	Endif
	__oWKLeco := FwTemporaryTable():New(__cArqTrab)
	__oWKLeco:SetFields(aStru)
	__oWKLeco:AddIndex("01", {"Z2_EMPRE","Z2_FILIAL"})
	//Criando a Tabela Temporaria
	__oWKLeco:Create()
	//   Processa({||SqlToTrb(cQuery, aStru, __cArqTrab)})	// Cria arquivo temporario
	lRet:=.T.
REturn(lRet)

User Function JiraMail(cRetErr,cTipoErr,cNmUser)
	Local cServer		As Character
	Local cUser			As Character
	Local cPass			As Character
	Local cFrom			As Character
	Local cSubject		As Character
	Local cUsrAut		As Character
	Local cPswAut		As Character
	Local lAutentica	As Logical
	Local cTo			As Character
	Local lConexao		As Logical
	Local lEnvio		As Logical
	Local lAuth			As Logical
	Local cHtml			As Character
	Local cCodCarta		As Character
	Local aMailFld		As Array
	Local cSaudacao		As Character
	Local cCorpoCrt		As Character
	Local cConcluCrt	As Character
	Local cError		As Character
	Local nX			As Numeric
	Local nY			As Numeric
	Local nZ			As Numeric
	Local nW			As Numeric
	Local aAux			As Array
	Local cLogMsg		As Character
	Local cMailTo		As Character
	Local aStatus		As Array
	Local cProcStatus	As Character
	Local cEndere1		As Character
	Local cEndere2		As Character
	local cXerr:=''
	default cTipoErr := "Problemas"
	default cNmUser  := ""

	cServer		:= AllTrim( GetMV('MV_RELSERV',.F.,'')	)
	cUser		:= AllTrim( GetMV('MV_RELACNT',.F.,'')	)
	cPass		:= AllTrim( GetMV('MV_RELPSW' ,.F.,'')	)
	cFrom		:= AllTrim( GetMV('MV_RELFROM',.F.,'')	)
	cSubject	:= AllTrim( GetMV('MV_RELBODY',.F.,'')	)
	cUsrAut		:= AllTrim( GetMV('MV_RELAUSR',.F.,'')	)
	cPswAut		:= AllTrim( GetMV('MV_RELAPSW',.F.,'')	)
	lAutentica	:= GetMV('MV_RELAUTH',.F.,.F.)
	cSubject := cTipoErr+' com Worklogs - '+cNmUser
	cTo			:= ''
	lConexao	:= .F.
	lEnvio		:= .F.
	lAuth		:= .F.
	cHtml		:= ''
	cCodCarta	:= ''
	aMailFld	:= {}
	cSaudacao	:= ''
	cCorpoCrt	:= ''
	cConcluCrt	:= ''
	cError		:= ''
	nX			:= 0
	nY			:= 0
	nZ			:= 0
	nW			:= 0
	aAux		:= {}
	cLogMsg		:= ''
	cMailTo		:= ';assis@leef.com.br'
	aStatus		:= {}
	cProcStatus	:= ''
	cEndere1	:= ""
	cEndere2	:= ""
	cTo := 'billing@e-core.com'+cMailTo
	//cTo := cMailTo

	cLogMsg := ''
	cHtml := ''
	cHtml += '<html>'
	cHtml += '<head>'
	cHtml += '<style>'
	cHtml += 'table#tabela_titulos {'
	cHtml += 'border: 1px solid black;'
	cHtml += 'border-collapse: collapse;}'
	cHtml += 'caption, td, th {'
	cHtml += 'border: 1px solid black;'
	cHtml += 'font-family:verdana;}'
	cHtml += 'td#bloco {'
	cHtml += 'border: 0px;}'
	cHtml += 'td#valor {'
	cHtml += 'text-align: right;}'
	cHtml += 'td#data {'
	cHtml += 'text-align: center;}'
	cHtml += '</style>'
	cHtml += '</head>'
	cHtml += '<body>'
	//Saudação
	cHtml += '<table style="width:80%">'
	cHtml += '<tr>'
	cHtml += '<td id="bloco">'
	cHtml += cSaudacao
	cHtml += '</td>'
	cHtml += '</tr>'
	cHtml += '</table><br>'
	cHtml += '<table style="width:80%">'
	cHtml += '<tr>'
	cHtml += '<td id="bloco">'
	cHtml += 'API JIRA - E-core'
	cHtml += '</td>'
	cHtml += '</tr>'
	cHtml += '<tr>'
	cHtml += '<td id="bloco">'
	cHtml += cEndere1
	cHtml += '</td>'
	cHtml += '</tr>'
	cHtml += '<tr>'
	cHtml += '<td id="bloco">'
	cHtml += cEndere2
	cHtml += '</td>'
	cHtml += '</tr>'
	cHtml += '</table><br><br>'

	cLogMsg += "Daniel Assis" + CRLF + CRLF

	//Corpo da carta
	cHtml += '<table style="width:80%">'
	cHtml += '<tr>'
	cHtml += '<td id="bloco">'
	cHtml += cCorpoCrt
	cHtml += '</td>'
	cHtml += '</tr>'
	cHtml += '</table><br>'
	//Títulos em atraso
	cHtml += '<table style="width:80%">'
	cHtml += '<caption>'
	cHtml += '<b>' + cTipoErr + '</b>'
	cHtml += '</caption>'
	cLogMsg += cTipoErr + CRLF + CRLF
	cLinhas:=Strtokarr2(cRetErr,CRLF,.T.)
	For nZ := 1 To Len(cLinhas)
		if len(alltrim(cLinhas[nZ]))>0
			cHtml += '<tr>'
			cHtml += '<td>
			cHtml += cLinhas[nZ]
			cHtml += '</td>'
			cHtml += '</tr>'
		endif
	Next nZ
	cHtml += '</table><br><br>'
	cHtml += '</body>'
	cHtml += '</html>'

//Efetua a conexão com o servidor de saída (SMTP)
	Connect Smtp Server cServer ACCOUNT cUser PASSWORD cPass RESULT lConexao

//Efetua autenticação do servidor de e-mail
	If lAutentica
		lAuth := MailAuth(cUsrAut,cPswAut)
	EndIf

//Processa o envio do e-mail conforme parâmetros definidos
	Send Mail From cFrom to cTo SubJect cSubject BODY cHtml RESULT lEnvio
	If lAuth
		If lConexao
			If lEnvio
				cXerr+= 'MENSAGEM  - ' + STR0050 +' '+ cLogMsg
			Else
				GET MAIL ERROR cError
				cXerr+='ERRO - ' + STR0051 + cServer +' '+ cError
			EndIf
		Else
			GET MAIL ERROR cError
			cXerr+='ERRO - ' + STR0052 + cServer +' '+ cError
		EndIf
	Else
		GET MAIL ERROR cError
		cXerr+='ERRO - ' + STR0075 + cServer +' '+ cError
	EndIf
	DisConnect Smtp Server
return(cXerr)


user Function LimpaID(cNewID,cErrID)
	Local cLinhas:=Strtokarr2(cNewID,CRLF,.T.)
	Local cErros :=Strtokarr2(cErrID,CRLF,.T.)
	Local cRetNewID:=''
	Local nZ :=0
	Local nX := 0
	local lTem:=.F.
	For nZ := 1 To Len(cLinhas)
		cnId:=SUBSTR(cLinhas[nZ],12,6)
		lTem:=.F.
		For nX := 1 To Len(cErros)
			ceId:=SUBSTR(cErros[nX],12,6)
			IF ceID=cnId
				lTem:=.t.
			endif
		Next nX
		if !lTem
			cRetNewID+= cLinhas[nZ] + CRLF
			conout("##APILEEFJIRA - LIMPAID Add x Err #### ID LOG New " + cnId + " SERA ADICONADO  #" +alltrim(UsrRetName( RetCodUsr() )))
		else
			conout("##APILEEFJIRA - LIMPAID Add x Err #### ID LOG New " + cnId + " ### ESTA COM ERRO RETIRADO ADA LISTA DE ENVIO  ###" +alltrim(UsrRetName( RetCodUsr() )))
		endif
	Next nZ
Return(cRetNewID)



User Function QryAcID(cAccKey,cDataIni)
	Local cCodEmp:=''
	Local cCodFil:=''
	Local cQuery :="     SELECT '01' AS EMPRESA,CN9.CN9_FILIAL AS FILIAL,CN9.CN9_NUMERO,"
	cQuery += "	       CN9.CN9_REVISA,"
	cQuery += "	       CNB.CNB_ITEM,"
	cQuery += "	       CNC_LOJACL,"
	cQuery += "	       CNB_NUMERO,"
	cQuery += "	       CNB_LIMITE,"
	cQuery += "	       CN9_DTINIT,"
	cQuery += "	       CN9_DTFIM"
	cQuery += "	  FROM CN9010 CN9,"
	cQuery += "		   CNC010 CNC,"
	cQuery += "		   CNB010 CNB"
	cQuery += "	 WHERE CN9.CN9_ACNID   =  '"+cAccKey+"'"
	cQuery += "	   AND CN9.CN9_SITUAC  IN ('05','07','08')"
	cQuery += "    AND '" + strtran(cDataIni,'-','') + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
	cQuery += "	   AND CNC.CNC_FILIAL  = CN9.CN9_FILIAL"
	cQuery += "	  AND CNC.CNC_CLIENT  = '" + left(cAccKey,6) + "'"
	cQuery += "	   AND CNC.CNC_NUMERO  = CN9.CN9_NUMERO"
	cQuery += "	   AND CNC.CNC_REVISA  = CN9.CN9_REVISA"
	cQuery += "	   AND CNB.CNB_FILIAL  = CN9.CN9_FILIAL"
	cQuery += "	   AND CNB.CNB_CONTRA  = CN9.CN9_NUMERO"
	cQuery += "	   AND CNB.CNB_REVISA  = CN9.CN9_REVISA"
	cQuery += "	   AND CNC.D_E_L_E_T_ <> '*'"
	cQuery += "	   AND CN9.D_E_L_E_T_ <> '*'"
	cQuery += "	   AND CNB.D_E_L_E_T_ <> '*'"
	cQuery += " UNION ALL "
	cQuery += "     SELECT '02' AS EMPRESA,CN9.CN9_FILIAL AS FILIAL,CN9.CN9_NUMERO,"
	cQuery += "	       CN9.CN9_REVISA,"
	cQuery += "	       CNB.CNB_ITEM,"
	cQuery += "	       CNC_LOJACL,"
	cQuery += "	       CNB_NUMERO,"
	cQuery += "	       CNB_LIMITE,"
	cQuery += "	       CN9_DTINIT,"
	cQuery += "	       CN9_DTFIM"
	cQuery += "	  FROM CN9020 CN9,"
	cQuery += "		   CNC020 CNC,"
	cQuery += "		   CNB020 CNB"
	cQuery += "	 WHERE CN9.CN9_ACNID   =  '"+cAccKey+"'"
	cQuery += "	   AND CN9.CN9_SITUAC  IN ('05','07','08')"
	cQuery += "    AND '" + strtran(cDataIni,'-','') + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
	cQuery += "	   AND CNC.CNC_FILIAL  = CN9.CN9_FILIAL"
	cQuery += "	  AND CNC.CNC_CLIENT  = '" + left(cAccKey,6) + "'"
	cQuery += "	   AND CNC.CNC_NUMERO  = CN9.CN9_NUMERO"
	cQuery += "	   AND CNC.CNC_REVISA  = CN9.CN9_REVISA"
	cQuery += "	   AND CNB.CNB_FILIAL  = CN9.CN9_FILIAL"
	cQuery += "	   AND CNB.CNB_CONTRA  = CN9.CN9_NUMERO"
	cQuery += "	   AND CNB.CNB_REVISA  = CN9.CN9_REVISA"
	cQuery += "	   AND CNC.D_E_L_E_T_ <> '*'"
	cQuery += "	   AND CN9.D_E_L_E_T_ <> '*'"
	cQuery += "	   AND CNB.D_E_L_E_T_ <> '*'"
	cQuery += " UNION ALL "
	cQuery += "     SELECT '03' AS EMPRESA,CN9.CN9_FILIAL AS FILIAL,CN9.CN9_NUMERO,"
	cQuery += "	       CN9.CN9_REVISA,"
	cQuery += "	       CNB.CNB_ITEM,"
	cQuery += "	       CNC_LOJACL,"
	cQuery += "	       CNB_NUMERO,"
	cQuery += "	       CNB_LIMITE,"
	cQuery += "	       CN9_DTINIT,"
	cQuery += "	       CN9_DTFIM"
	cQuery += "	  FROM CN9030 CN9,"
	cQuery += "		   CNC030 CNC,"
	cQuery += "		   CNB030 CNB"
	cQuery += "	 WHERE CN9.CN9_ACNID   =  '"+cAccKey+"'"
	cQuery += "	   AND CN9.CN9_SITUAC  IN ('05','07','08')"
	cQuery += "    AND '" + strtran(cDataIni,'-','') + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
	cQuery += "	   AND CNC.CNC_FILIAL  = CN9.CN9_FILIAL"
	cQuery += "	  AND CNC.CNC_CLIENT  = '" + left(cAccKey,6) + "'"
	cQuery += "	   AND CNC.CNC_NUMERO  = CN9.CN9_NUMERO"
	cQuery += "	   AND CNC.CNC_REVISA  = CN9.CN9_REVISA"
	cQuery += "	   AND CNB.CNB_FILIAL  = CN9.CN9_FILIAL"
	cQuery += "	   AND CNB.CNB_CONTRA  = CN9.CN9_NUMERO"
	cQuery += "	   AND CNB.CNB_REVISA  = CN9.CN9_REVISA"
	cQuery += "	   AND CNC.D_E_L_E_T_ <> '*'"
	cQuery += "	   AND CN9.D_E_L_E_T_ <> '*'"
	cQuery += "	   AND CNB.D_E_L_E_T_ <> '*'"
	cQuery += " UNION ALL "
	cQuery += "     SELECT '05' AS EMPRESA,CN9.CN9_FILIAL AS FILIAL,CN9.CN9_NUMERO,"
	cQuery += "	       CN9.CN9_REVISA,"
	cQuery += "	       CNB.CNB_ITEM,"
	cQuery += "	       CNC_LOJACL,"
	cQuery += "	       CNB_NUMERO,"
	cQuery += "	       CNB_LIMITE,"
	cQuery += "	       CN9_DTINIT,"
	cQuery += "	       CN9_DTFIM"
	cQuery += "	  FROM CN9050 CN9,"
	cQuery += "		   CNC050 CNC,"
	cQuery += "		   CNB050 CNB"
	cQuery += "	 WHERE CN9.CN9_ACNID   =  '"+cAccKey+"'"
	cQuery += "	   AND CN9.CN9_SITUAC  IN ('05','07','08')"
	cQuery += "    AND '" + strtran(cDataIni,'-','') + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
	cQuery += "	   AND CNC.CNC_FILIAL  = CN9.CN9_FILIAL"
	cQuery += "	  AND CNC.CNC_CLIENT  = '" + left(cAccKey,6) + "'"
	cQuery += "	   AND CNC.CNC_NUMERO  = CN9.CN9_NUMERO"
	cQuery += "	   AND CNC.CNC_REVISA  = CN9.CN9_REVISA"
	cQuery += "	   AND CNB.CNB_FILIAL  = CN9.CN9_FILIAL"
	cQuery += "	   AND CNB.CNB_CONTRA  = CN9.CN9_NUMERO"
	cQuery += "	   AND CNB.CNB_REVISA  = CN9.CN9_REVISA"
	cQuery += "	   AND CNC.D_E_L_E_T_ <> '*'"
	cQuery += "	   AND CN9.D_E_L_E_T_ <> '*'"
	cQuery += "	   AND CNB.D_E_L_E_T_ <> '*'"
	cCodEmp:=''
	cCodFil:=''
	If Select("TMP") <> 0
		DBSelectArea("TMP")
		TMP->( DBCloseArea() )
	EndIf
	TCQUERY cQuery NEW ALIAS "TMP"
	dbSelectArea("TMP")
	COUNT TO nRec
	TMP->(DbGoTop())
	if left(cAccKey,6) = '000000'  .OR. nRec<=0
		cCodEmp:='01'
		cCodFil:='0101'
	else
		cCodEmp:=TMP->EMPRESA
		cCodFil:=TMP->FILIAL
	endif
	TMP->( dbCloseArea() )
return({cQuery,cCodEmp,cCodFil})
