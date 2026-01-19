## 1 
cUrl1 "api/latest/worklog/updated?since="          // Lista WorklogID´1   Retorna Array com lista 
https://jira.e-core.com/rest/api/latest/worklog/updated?since=1638337600000
Retorno :
{
    "values": [
        {
            "worklogId": 796159,
            "updatedTime": 1638355293000
        },
        {
            "worklogId": 796160,
            "updatedTime": 1638355681000
        },

## 2 
de Posse do WorkLogId 
Busca na URL :
https://jira.e-core.com/rest/tempo-timesheets/4/worklogs/787452
					cURLWL:=strtran(cUrl2 ,'%IDWORKLOG%',cWorklogId)   // consulta do worklogid
					cWorklog:=u_e_rest(cURLWL)
					if !('error'$cWorklog)
						if (FWJsonDeserialize(cWorklog,@oWorklog))
							cIssueId  :=cValtochar(oWorklog['issue']['id'])
							cAccKey   :=cValtochar(oWorklog['issue']['accountKey'])
							cOnCall   :=lower(cValtochar(oWorklog['attributes']['_OnCall_']['value']))
							cOnRole   :=lower(cValtochar(oWorklog['attributes']['_Role_']['value']))
							cDataIni  :=left(cValtochar(oWorklog['started']),10)
							cTempoBil :=strzero(((oWorklog['billableSeconds']/60)/60),4,2)
							cTempoSpt :=strzero(((oWorklog['timeSpentSeconds']/60)/60),4,2)
							cCliente  :=left(cAccKey,6)

## 3 
							// DICA DO INACIO EM UMA VIEW DO BANCO  15/12/21
							cCodEmp:=''
							cCodFil:=''
							cQry := " SELECT ECE.EMPRESA,ECE.FILIAL,ECE.CLIENTE "
							cQry += " FROM  VW_PROTHEUSEMPFIL ECE "
							cQry += " WHERE ECE.ACCOUNTID = '"+cAccKey+"' "
							If Select("TMP") <> 0
								DBSelectArea("TMP")
								TMP->( DBCloseArea() )
							EndIf
							TCQUERY cQry NEW ALIAS "TMP"
							dbSelectArea("TMP")
							cCodEmp:=TMP->EMPRESA
							cCodFil:=TMP->FILIAL
							cCodCli:=TMP->CLIENTE
							TMP->( dbCloseArea() )
							if Empty(cCodEmp)
								cCodEmp:='01'
								cCodFil:='0101'
							endif

## 4                              
                            /* CONSULTA  cUrl5 "https://jira.e-core.com/rest/tempo-accounts/1/account/key/%AccountKey%"    //  Lista das Contas (Clientes)*/
								cURLWL:=strtran(cUrl5 ,'%AccountKey%',cAccKey)
								cGeratxt:= U_e_Rest(cURLWL)
								oGerame := JsonObject():New()
								cError:= oGerame:FromJson(cGeratxt)
								if Empty(cError) //  (FWJsonDeserialize(cIssue,@oIssue))
									cGerame:=iif(upper(oGerame['category']['categorytype']['name'])='BILLABLE','true','false')
									cCatCod:=iif(oGerame['category']['key']$('0110#0310'),'true','false')
								else
									cGerame:='false'
									cCatCod:='false'
								endif
								FreeObj(oGerame)


## 5 
                        		/* CONSULTA  cUrl4 'api/2/issue/%IDISSUE%/worklog/%IDWORKLOG%` */
								cURLWL:=strtran(cUrl4 ,'%IDWORKLOG%',cWorklogId)
								cURLWL:=strtran(cURLWL ,'%IDISSUE%',cIssueId)
								cIssue:=U_e_Rest(cURLWL)
								if !("errorMessages"$cIssue)
									oIssue := JsonObject():New()
									cError:= oIssue:FromJson(cIssue)
									if Empty(cError)
										cUserId:=oIssue['updateAuthor']['name']
									else
										cUserId:=''
									endif
									FreeObj(oIssue)
## 6 	
    			            		/* CONSULTA  cUrl3 "intenso/ad/1.0/public/connection/AWS_LDAP/user/%VARIAVELNOME%/field/employeeNumber" */
									cURLWL:=strtran(cUrl3 ,'%VARIAVELNOME%',cUserId)   // consulta do worklogid
									cProduto :=u_e_rest(cURLWL)
									oProdu := JsonObject():New()
									cError:= oProdu:FromJson(cProduto)
									if Empty(cError)
										cProdu:=oProdu['employeeNumber']
									else
										cProdu:=''
									endif
									FreeObj(oProdu)
	
#### DADOS ACUMULADOS PARA FAZER O LANCAMENTO     
    								/*
									cTxtJson := "{'Z2_EMPRESA':'"+cCodEmp+"',"
									cTxtJson += "'Z2_FILIAL':'"+cCodFil+"',"
									cTxtJson += "'Z2_ACCOUNT':'"+cAccKey+"',"
									cTxtJson += "'Z2_CLIENTE':'"+cCliente+"',"
									cTxtJson += "'Z2_DATA':'"+cDataIni+"',"
									cTxtJson += "'Z2_ONCALL':"+cOnCall+","
									cTxtJson += "'Z2_ROLE':'"+cOnRole+"',"
									cTxtJson += "'Z2_USERID':'"+ cUserId +"',"
									cTxtJson += "'Z2_WORKLOG':'"+cWorklogId+"',"
									cTxtJson += "'Z2_HORAS':"+cTempoBil+","
									cTxtJson += "'Z2_GERAME':"+cGerame+","
									cTxtJson += "'Z2_CATCODE':"+cCatCod+","
									cTxtJson += "'Z2_PRODUTO':'"+cProdu+"',"
									cTxtJson += "'Z2_DTENV':'"+left(dtos(date()),4)+"-"+SUBSTR(dtos(date()),5,2)+"-"+right(dtos(date()),2)+"'},"




API do plugin Active Directory Attributes Sync.
Dados sobre esta API podem ser encontrados em: https://deviniti.com/support/addon/server/active-directory/latest/rest-api/

A variável $LDAPSERVER na URL da API é o nome da conexão definido em: https://jira.e-core.com/secure/admin/ADIntegrationConfiguration.jspa

Este plugin mapeia o atributo employeeNumber do AD para que seja exibido no perfil de usuário do Jira, por exemplo: https://jira.e-core.com/secure/ViewProfile.jspa
