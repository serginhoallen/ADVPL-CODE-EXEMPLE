#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE 'RWMAKE.CH'
#include "topconn.ch"
#INCLUDE "TBICONN.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'AP5MAIL.CH'
#include 'FINA811.CH'



#DEFINE cUrl2 "tempo-timesheets/4/worklogs/%IDWORKLOG%"    //  ex: worklogs/659040  + o numero do WORKLOGID
// Propria API do Plugin do TEMPO - Consulta ID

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

User Function J_IDDEL(aParam)
	Local cPerg := PadR( "JAPI02", 10 )
	Local nOpcA		:= 0
	Local cInTime:=TIME()
	private lAuto		:= ( ValType(aParam) = "A" )
	Private cCadastro	:= 'Exclusao WorkLogID - JIRA'
	Private  dDataIni,dDataFim,lEnd
	if !lAuto
		u_MyPutSx1( cPerg ,{"01","Data Inica WorkLog   ? " ,"Data inicio            ? ","Start Date            ? "  ,"mv_ch1","D", 8,0,"G","   " ,"mv_par01"})
		u_MyPutSx1( cPerg ,{"02","Data Final  WorkLog   ? " ,"Data finale            ? ","End  Date            ? "  ,"mv_ch2","D", 8,0,"G","   " ,"mv_par02"})
		Pergunte(cPerg,.F.)
		FormBatch( cCadastro, {'Esta rotina tem por objetivo consumir API do JIRA/TEMPO.',;
			'Deve ser informada a Data inicial de leitura da Tabela SZ2:',;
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
			Processa( {|lEnd| ApiJira(dDataIni,dDataFim,@lEnd) }, cCadastro, 'Processando Consumo de de API-Worklog...' )
			If __oWKLeco <> Nil
				__oWKLeco:Delete()
				__oWKLeco:= Nil
			Endif
		endif
		conout("##APILEEFJIRA - WORKLOGID_DEL - #### START IN " + cInTime + " ##### "+" # "+alltrim(UsrRetName( RetCodUsr() )))
		conout("##APILEEFJIRA - WORKLOGID_DEL - #### END IN " + TIME() + " ##### ")
		conout("##APILEEFJIRA - WORKLOGID_DEL - #### TEMPO EXECUÇÃO "+ELAPTIME(cInTime, TIME())  + " ##### "+" # "+alltrim(UsrRetName( RetCodUsr() )))
	else
		RpcClearEnv()
		RPCSETTYPE(3) // para não consumir licenças
		Conout('aParam__ 1-' + aParam[1] + '  2-'+ aParam[2])
		If RpcSetEnv( aParam[1],aParam[2],,,"FIN","J_IDDEL",{"SZ2"},,,,)
			dDataIni:=date()-15
			dDataFim:=date()
			lEnd:=.F.
			ApiJira(dDataIni,dDataFim,@lEnd)
		endif
		RpcClearEnv()
		conout("##APILEEFJIRA - WORKLOGID_DEL - #### START IN " + cInTime + " #####  # SCHEDULE #")
		conout("##APILEEFJIRA - WORKLOGID_DEL - #### END IN " + TIME() + " #####  # SCHEDULE #")
		conout("##APILEEFJIRA - WORKLOGID_DEL - #### TEMPO EXECUÇÃO "+ELAPTIME(cInTime, TIME())  + " #####  # SCHEDULE #")
	endif
Return


static Function ApiJira(dDataIni,dDataFim,lEnd)
	Local lRet := .T.
	Local cWorklogId:=''
	local cRetErr:=''
	Local nRec :=1

	cQry := "SELECT R_E_C_N_O_ RECSZ2, SZ21.Z2_DATA Z2DATA,'01' EMPRESA, SZ21.Z2_WORKLOG Z2WORKLOG, SZ21.Z2_FILIAL Z2FILIAL "
	cQry += "FROM  SZ2010  SZ21 "
	cQry += " WHERE SZ21.Z2_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+dtos(dDataFim)+"' AND SZ21.D_E_L_E_T_<>'*'"
	cQry += "Union "

	cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ22.Z2_DATA Z2DATA,'02' EMPRESA, SZ22.Z2_WORKLOG Z2WORKLOG, SZ22.Z2_FILIAL Z2FILIAL "
	cQry += "FROM  SZ2020 SZ22 "
	cQry += " WHERE SZ22.Z2_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+dtos(dDataFim)+"' AND SZ22.D_E_L_E_T_<>'*'"
	cQry += "Union "
	cQry += "SELECT R_E_C_N_O_ RECSZ2, SZ25.Z2_DATA Z2DATA,'05' EMPRESA, SZ25.Z2_WORKLOG Z2WORKLOG, SZ25.Z2_FILIAL Z2FILIAL  "
	cQry += "FROM  SZ2050 SZ25 "
	cQry += " WHERE SZ25.Z2_DATA BETWEEN '"+DTOS(dDataIni)+"' AND '"+dtos(dDataFim)+"' AND SZ25.D_E_L_E_T_<>'*'"
	cQry += " ORDER BY EMPRESA,Z2WORKLOG"

	If Select("TMP") <> 0
		DBSelectArea("TMP")
		TMP->( DBCloseArea() )
	EndIf
	TCQUERY cQry NEW ALIAS "TMP"
	DBSelectArea("TMP")
	COUNT TO nRec
	TMP->(Dbgotop())
	if !lAuto
		procregua(nRec)
	endif
	cCodEmp:=(TMP->EMPRESA)
	cCodFil:=(TMP->Z2FILIAL)
	aRecno:={}
	conout("##APILEEFJIRA - WORKLOGID_DEL - #### INICIANDO LEITURA DE  " + cvaltochar(nRec)+ " REGISTROS #####  # SCHEDULE #")
	While !(TMP->(eof()))
		if !lAuto
			incproc('')
		endif
		if cCodEmp <> (TMP->EMPRESA) .and. len(aRecno)>0
			_aParametros := {cCodEmp,aRecno,cCodFil}
			conout("Recno da")
			/*#################################################*/
			conout("### APILEEFJIRA - "+iif(lAuto,"WORKLOGID_DEL","")+" STARTJOB -  INICIANDO GRAVACAO DA EMPRESA "+cCodEmp+ " Filial:"+cCodFil )
			cRetErr+=StartJob("U_ELIMZ2",GetEnvServer(),.T.,_aParametros)
			conout("### APILEEFJIRA - "+iif(lAuto,"WORKLOGID_DEL","")+" STARTJOB -  FINALIZANDO GRAVACAO DA EMPRESA "+cCodEmp+ " Filial:"+cCodFil )
			/*###########################################################################*/
			cCodEmp:=(TMP->EMPRESA)
			cCodFil:=(TMP->Z2FILIAL)
			aRecno:={}
		endif
		cWorklogId:=cValtoChar(alltrim(TMP->Z2WORKLOG))
		if val(cWorklogId) > 0
			cURLWL:=strtran(cUrl2 ,'%IDWORKLOG%',cWorklogId)   // consulta do worklogid
			aWkLgList:=U_e_Rest(cURLWL)
			cOWorklog:=aWkLgList[1,1]
			if ('errorMessages'$cOWorklog)
				conout("##APILEEFJIRA - WORKLOGID_DEL - #### ID SEPARADO PARA EXCLUSAO ->  " + cvaltochar(cWorklogId)+ " #####  # SCHEDULE #")
				aadd(aRecno,TMP->RECSZ2)
			endif
		endif
		TMP->(DbSkip())
	Enddo
	if  len(aRecno)>0
		_aParametros := {cCodEmp,aRecno,cCodFil}
		/*#################################################*/
		conout("###APILEEFJIRA - WORKLOGID_DEL - STARTJOB -  INICIANDO GRAVACAO DA EMPRESA "+cCodEmp+ " Filial:"+cCodFil )
		conout("###APILEEFJIRA - WORKLOGID_DEL - #### QTD IDS SEPARADOS PARA EXCLUSAO ->  " + cvaltochar(STR(LEN(aRecno)))+ " #####  # SCHEDULE #")
		cRetErr+=StartJob("U_ELIMZ2",GetEnvServer(),.T.,_aParametros)
		conout("### APILEEFJIRA - "+iif(lAuto,"WORKLOGID_DEL","")+" STARTJOB -  FINALIZANDO GRAVACAO DA EMPRESA "+cCodEmp+ " Filial:"+cCodFil )
		/*###########################################################################*/
	endif
	if len(Alltrim(cRetErr))>0
		cRetWMail:=U_JiraMail(cRetErr,"* ROTINA EXCLUSAO * ("+dtoc(dDataIni)+"-"+dtoc(dDataFim)+")",iif(lAuto,"# VIA SCHEDULE - J_IDDEL ","# Usuario - "+alltrim(UsrRetName( RetCodUsr() ))) )
		if len(alltrim(cRetWMail))>0
			//	Alert("Erro ao enviar e-mail" + CRLF + cvaltochar(cRetWMail))
		endif
	endif
Return lRet



Function U_ELIMZ2(paramixb)
	Local _cEmpresa := paramixb[1]
	Local aRECSZ2   := paramixb[2]
	Local _cFilial  := paramixb[3]
	local cRetmsg:=''
	local ll
	RpcClearEnv()
	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial
	for ll:=1 to len(aRECSZ2)
		dbSelectArea("SZ2")
		dbGoTo(	aRECSZ2[ll] )
		cIDWL:=alltrim(SZ2->Z2_WORKLOG)
		If Empty( SZ2->Z2_MEDICAO )
			cDelContra:=SZ2->Z2_CONTRAT
			cDelRevisa:=SZ2->Z2_REVISA
			cDelPla:=SZ2->Z2_PLANILH
			cDelProMed:=SZ2->Z2_PROMED
			nDelHoras:=SZ2->Z2_HORAS*(-1)
			cDelMaster:=SZ2->Z2_MASTER
			if RecLock( "SZ2",.F. )
				dbDelete()
				Msunlock()
				cRetmsg+="Worklog excluido com sucesso: " + AllTrim(cIDWL) + CRLF

				conout("### APILEEFJIRA - WORKLOGID_DEL - Worklog excluido com sucesso: " + AllTrim(cIDWL))
				// totaliza na CNB todas as horas executadas
				// HrsRealiz(SZ2->Z2_CONTRAT,SZ2->Z2_REVISA,SZ2->Z2_PLANILH,SZ2->Z2_PROMED,SZ2->Z2_HORAS*(-1) )
				// grava nas worklogs a quantidade de horas que deve ser medido
				fGravaHrs(cDelContra,cDelRevisa,cDelPla,cDelProMed)
				// totaliza na CNB todas as horas executadas
				HrsRealiz(cDelContra,cDelRevisa,cDelPla,cDelProMed,nDelHoras,cDelMaster)
			else

				cRetmsg+="Nao foi possivel excluir o Worklog " + AllTrim(cIDWL) + ", Registro Bloqueado para alteracao/;exclusão na SZ2."+CRLF
				conout("### APILEEFJIRA - WORKLOGID_DEL - Nao foi possivel excluir o Worklog " + AllTrim(cIDWL) + ", Registro bloqueado.")
			endif
		Else
			cRetmsg+="Nao foi possivel excluir o Worklog " + AllTrim(cIDWL) + ", pois o contrato referente ao mesmo ja foi medido."+CRLF
			conout("### APILEEFJIRA - WORKLOGID_DEL - Nao foi possivel excluir o Worklog " + AllTrim(cIDWL) + ", pois o contrato referente ao mesmo ja foi medido.")
		EndIf
	Next
	RpcClearEnv()
Return(cRetmsg)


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
