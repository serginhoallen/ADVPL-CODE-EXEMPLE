#Include 'TOTVS.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include 'topconn.ch'
#include 'parmtype.ch'
#INCLUDE "DBTREE.CH"

#DEFINE cJiraEP U_GETUENDP(.F.)  // Função U_GETUENDP econtra-se no fonte LEEFJTKN.PRW  (Leef Token Jira Software)
#DEFINE cUrl1 "tempo-timesheets/4/worklogs/%IDWORKLOG%"
#DEFINE cUrl6 "tempo-timesheets/4/worklogs/search"   // Lista WorkLog por data de Criação.
#DEFINE cUrl7 "api/2/worklog/deleted?since="
#DEFINE cUrl8 "api/2/user?"
#DEFINE cUrl3 "intenso/ad/1.0/public/connection/AWS_LDAP/user/%VARIAVELNOME%/field/employeeNumber"

// Definições de Tipos de mensagem
#Define MT_TDEFAULT 0 // Adiciona somente o botão default "Fechar"
#Define MT_TYESNO   1 // Adiciona os botões "Sim" e "Não", focando no "Sim"
#Define MT_TNOYES   2 // Adiciona os botões "Não" e "Sim", focando no "Não"

// Definições de Ícones da mensagem
#Define MT_ISUCCES  "FWSKIN_SUCCES_ICO.PNG" // Ícone Default Sucesso
#Define MT_IALERT   "FWSKIN_ALERT_ICO.PNG"  // Ícone Default Alerta
#Define MT_IERROR   "FWSKIN_ERROR_ICO.PNG"  // Ícone Default Erro
#Define MT_IINFO    "FWSKIN_INFO_ICO.PNG"   // Ícone Default Informação


#Define nCNB	01
#Define nSZ3	02
#Define nSB1	03

#Define nCC		01
#Define nCLASSE	02
#Define nITEM	03
#Define nEC05	04
#Define nEC06	05
#Define nEC07	06
#Define nEC08	07
#Define nEC09	08
#Define nCLORCDB	09
#Define nCLORCCR 10
#Define nOPERD	12
#Define nOPERC   11
#Define nUNIDORC 13
#Define nProMed  14
#Define nPlani   15

#DEFINE cSSHEAD "QHeaderView::section {     font: bold 12px Tahoma; color: #FFFFFF;  background-color: #004280;     border: 1px solid #000000;     height: 30px;  }"
#DEFINE cSSGRID "QTableView {     font: bold 12px Arial;      color: #000000 ;"+;
	"     alternate-background-color: #e6f0ff;      background-color: #99c2ff ;"+;
	"     selection-background-color: #FFFFFF ;      selection-color: #FFFFFF ;"+;
	"     border: 1px solid #000000 ;  grid-line-color: white; } "+;
	" QTableView::item:focus {  color: white ;     background:#3385ff ; } "+;
	" QTableView::item:selected {   background:#3385ff ; }"

//"     border: 3px solid #FFFFFF ;     grid-line-color: white; } "+;


//" QTableView::item:selected {     border: 3px solid #FFFFFF ; background:#0066ff ; }"



Static  lUsarRPC  := Nil


User Function JrIsRPC(_cEmpresa)
	if lUsarRPC  ==Nil
		lUsarRPC:=.F.
	endif
	if isblind()
		lUsarRPC:=.T.
	else
		if !(_cEmpresa == cEmpAnt)
			lUsarRPC:=.T.
		endif
	endif
return(lUsarRPC)

user function TEMCNF(cContrato,cRevisao)
	local aCNFAREA:=CNF->(getarea())
	local lTem := .T.
	CNF->(dbSetOrder(2))
	CNF->(DbGotop())
	lTem:= CNF->(dbSeek(xFilial("CNF")+ cContrato+cRevisao))
	restarea(aCNFAREA)
return(lTem)


static function CNSA1(cEmpMov,cFilMov,cCliente)
	Local aACNSA1 	:= GETAREA()
	Local lRet		:=.T.
	Local cQry := ''
	default cEmpMov :='01'
	default cFilMov :='0101'
	if alltrim(cEmpMov) == ''
		cEmpMov := '01'
		cFilMov := '0101'
	endif
	cQry := "SELECT TSB1.R_E_C_N_O_ RECSB1,* FROM SA1"+cEmpMov+"0 TSB1 (NOLOCK) "
	cQry += "WHERE TSB1.A1_COD = '"+cCliente+"' AND TSB1.D_E_L_E_T_<>'*'"
	lRet		:=.F.
	If Select("TMPSB1") <> 0
		DBSelectArea("TMPSB1")
		TMPSB1->( DBCloseArea() )
	EndIf
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQry),'TMPSB1',.F.,.T. )
	dbSelectArea("TMPSB1")
	TMPSB1->(DbGotop())
	nRecSB1		:= TMPSB1->RECSB1
	if nRecSB1 > 0
		lRet:=.T.
	endif
	restarea(aACNSA1)
return(lRet)

User function xGetUsu(cJirUsr,cUsrNam)
	Local cUrlKey   := ''
	Local cName := ''
	local aUserJson := ''
	Local cJuser :=''
	Local cMailJ := ''
	Default cJirUsr := Nil
	Default cUsrNam := ''
	if !(cJirUsr == Nil)
		cUrlKey:=cUrl8+"key="+cJirUsr
	else
		cUrlKey:=cUrl8+"username="+cUsrNam
	endif
	aUserJson :=U_JiraRest(cUrlKey)
	cUserJson:=aUserJson[1,1]
	oUsrJson := JsonObject():New()
	oUsrJson:FromJson(cUserJson)
	cName := oUsrJson['name']
	cJuser:= oUsrJson['key']
	cMailJ:= oUsrJson['emailAddress']
	FreeObj(oUsrJson)
	if cName == Nil
		if !(Empty(cUsrNam))
			cName:=cUsrNam
		endif
	endif
return({cName,cJuser,cMailJ})

User Function JrRgInt(cAcckey)
	Local lInterno	:= .F.
	Local lNonBill	:= .T.
	local cAccKeyR	:= cAcckey
	Local lTemAcc	:= .F.
	local aArInt:=getarea()
	Local cEC08 := ''
	if !(empty(cAcckey))
		SZ3->(DbsetOrder(1))
		SZ3->(DbGotop())
		if (SZ3->(DbSeek(xfilial("SZ3")+cAccKey)))
			lTemAcc:=.T.
			cEC08:=alltrim(SZ3->(Z3_EC08DB))
			if (right(alltrim(SZ3->(Z3_EC09DB)),1) == '0')
				lNonBill :=.F.
			endif
			if right(alltrim(SZ3->(Z3_EC09DB)),4) == '0000'
				lInterno := .T.
				lNonBill :=.T.
			endif
			if !Empty(SZ3->(Z3_MASTER))
				cAccKeyR := SZ3->(Z3_MASTER)
			endif
		endif
	endif
	restarea(aArInt)
return({lInterno,lNonBill,cAccKeyR,lTemAcc,cEC08})


User Function IdJSObj(cWorklogId)
	Local bObject 		:= {|| JsonObject():New()}
	Local cUrlWLID 	:= cUrl1
	Local cURLWL	:= strtran(cUrlWLID ,'%IDWORKLOG%',cWorklogId)
	Local aWkLgList	:= {}
	Local cJsonGet	:= ''
	Local oJSonRet	:= eVAL(bObject)
	aWkLgList	:= U_JiraRest(cURLWL)
	cJsonGet 	:= aWkLgList[1,1]
	if Valtype(cJsonGet) == "J"
		FreeObj(oJSonRet)
		oJSonRet:=cJsonGet
	elseif 	Valtype(cJsonGet) == "C"
		oJSonRet:fromJson(cJsonGet)
	endif
return(oJSonRet)


static function CNSB1(cEmpMov,cProdMov)
	Local aACNSB1 	:= GETAREA()
	Local nRecSB1 	:= 0
	Local lRet		:=.T.
	Local aRetSB1   := {}
	local nx := 0
	Local aCampos:={"TMPSB1->B1_CC" ,"TMPSB1->B1_CLORCAM","TMPSB1->B1_ITEMCC" ,"TMPSB1->B1_EC05DB" ,"TMPSB1->B1_EC06DB" ,"TMPSB1->B1_EC07DB" ,"TMPSB1->B1_EC08DB","TMPSB1->B1_EC09DB" ,"TMPSB1->B1_CLORCD" ,"TMPSB1->B1_CLORCC","TMPSB1->B1_OPERC","TMPSB1->B1_OPERD"}
	Local cQry := ''
	default cEmpMov :='01'
	if alltrim(cEmpMov) == ''
		cEmpMov := '01'
	endif
	cQry := "SELECT TSB1.R_E_C_N_O_ RECSB1,* FROM SB1"+cEmpMov+"0 TSB1 (NOLOCK) "
	cQry += "WHERE TSB1.B1_COD = '"+cProdMov+"' AND TSB1.D_E_L_E_T_<>'*'"
	If Select("TMPSB1") <> 0
		DBSelectArea("TMPSB1")
		TMPSB1->( DBCloseArea() )
	EndIf
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQry),'TMPSB1',.F.,.T. )
	dbSelectArea("TMPSB1")
	TMPSB1->(DbGotop())
	lRet:=.F.
	nRecSB1		:= TMPSB1->RECSB1
	if nRecSB1 > 0
		lRet:=.T.
	endif
//	aadd(aRetSB1,lRet)
	For nX := 1 to Len( aCampos)
		if (lRet)
			aadd(aRetSB1,&(aCampos[nX]))
		else
			aadd(aRetSB1,'')
		EndIf
	Next nX
	TMPSB1->( dbCloseArea() )
	restarea(aACNSB1)
return(aRetSB1)

static function REGSZ2(lGrava,aRet)
	Local nKK := 0
	Local cCmpZ2 := ''
	if RecLock("SZ2",lGrava) // Inclui
		SZ2->Z2_FILIAL	:= xFilial("SZ2")
		For nKK:=1 to len(aRet)
			cCmpZ2:=alltrim(aRet[nKK,1])
			SZ2->(&cCmpZ2) := aRet[nKK,2]
		NExt nKK
		SZ2->(MsUnLock())
	endif
return

/*/{Protheus.doc} DELSZ2
Função estática que executa a exclusdão de um Registro na Tabela SZ2. 
@type function
@version 1.0
@author Daniel Assis
@since 4/30/2024
@param cWorklogID, character, Id do Worklog para ser Excluido
@return variant, Retorna Verdadeiro(.T.) se conseguiu excluir ou Falso(.F.) quando não conseguiu excluir.  
/*/
Static Function DELSZ2(cWorklogID)
	local aRegAre:=SZ2->(getarea())
	Local lRet := .F.
	Local nREcSZ2 := 0
	SZ2->(dbSetOrder(1))
	if SZ2->(dbSeek( xFilial("SZ2") + PadR( cWorklogID,TamSX3("Z2_WORKLOG")[1] ) ))
		nREcSZ2:=SZ2->(Recno())
		if SZ2->(RecLock("SZ2",.F.))
			SZ2->(DbDelete())
			SZ2->(MsUnLock())
		endif
	endif
	if nRecSZ2 > 0
		if (lRet:= ChkDelZ2(nREcSZ2))
			M2Z->(DbSetOrder(1))
			if M2Z->(DbSeek(cWorklogId))
				if M2Z->(RecLock("M2Z",.F.))
					M2Z->M2Z_INTEGR := "NAO"
					M2Z->(MsUnlock())
				endif
			endif
		endif
	endif
	restarea(aRegAre)
return(lRet)

/*/{Protheus.doc} ChkDelZ2
Função estática que executa a  checagem/conferência/Confirmação que o resgistro da SZ2 foi Excluido.
@type function
@version 1.0
@author Daniel Assis
@since 4/30/2024
@param nReg, numeric, Recno da SZ2.
@return variant, Retorna Verdadeiro(.T.) se está excluido ou Falso(.F.) em caso contrário.
/*/
Static Function ChkDelZ2(nReg)
	local aRegAre:=SZ2->(getarea())
	Local 	lRet:=.F.
	SZ2->(Dbgoto(nReg))
	if SZ2->(Deleted())
		lRet:=.T.
	endif
	restarea(aRegAre)
return(lRet)



user Function LFCNtoZ3(cAccKey,dDataWork,crole,cCliente)
	Local aEmps		:=U_LFBase()
	Local aRetEtc 	:= {}
	Local cGranQry	:=''
	Local kk 		:= 0
	Local nFilTam:=FWSizeFilial()
	Local lDtCntr := .T.
	Local aReturn := {}
	Local aBinds := {}
	Local aSetFields := {}
	Default oSay := Nil
	if !(Empty(cAccKey))
		aRetEtc:= U_JrECCtr(cAccKey)
		cGranQry:=''
		For kk := 1 to len(aEmps)
			cEmpCN9:=aEmps[kk]
			cCN9   := 'CN9' + alltrim(cEmpCN9)+'0'
			cCNC   := 'CNC' + alltrim(cEmpCN9)+'0'
			cCNB   := 'CNB' + alltrim(cEmpCN9)+'0'
			cCNA   := 'CNA' + alltrim(cEmpCN9)+'0'

			cQuery := " SELECT '"+cEmpCN9+"' AS EMPRESA,"
			cQuery += "	       CN9_FILIAL AS FILIAL,"
			cQuery := " 	   CN9.CN9_NUMERO,"
			cQuery += "	       CN9.CN9_REVISA,"
			if lDtCntr
				cQuery += "	       CN9_DTINIT,"
				cQuery += "	       CN9_DTFIM,"
			else
				cQuery += "	       CNA_DTINI AS CN9_DTINIT,"
				cQuery += "	       CNA_DTFIM AS CN9_DTFIM,"
			endif
			cQuery += "	       CNB.CNB_ITEM,"
			cQuery += "	       '' AS AREACC,"
			cQuery += "	       CNB_NUMERO,"
			cQuery += "	       CNB_LIMITE,"
			cQuery += "	       CNC_LOJACL,"
			cQuery += "	       CASE (('"+ DTOS(dDataWork) + "' > CN9_DTFIM  ) OR ('"+ DTOS(dDataWork) + "' < CN9_DTINIT )) THEN TRUE  ELSE FALSE END AS OUTDTCNTR"
			cQuery += "	  FROM " + cCN9 + " CN9 (NOLOCK),"
			cQuery += "		   " + cCNC + " CNC (NOLOCK), "
			cQuery += "		   " + cCNB + " CNB (NOLOCK),  "
			cQuery += "		   " + cCNA + " CNA (NOLOCK) "
			cQuery += "	 WHERE CN9.CN9_ACNID   = '" + cAccKey + "'"
			cQuery += "	   AND CN9.CN9_SITUAC  = '05' " //			cQuery += "    AND '" + cDataWork + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
			cQuery += "	   AND CNC.CNC_FILIAL  = CN9.CN9_FILIAL"
			cQuery += "	   AND CNC.CNC_CLIENT  = '" + cCliente + "'"
			cQuery += "	   AND CNC.CNC_NUMERO  = CN9.CN9_NUMERO"
			cQuery += "	   AND CNC.CNC_REVISA  = CN9.CN9_REVISA"
			cQuery += "	   AND CNB.CNB_FILIAL  = CN9.CN9_FILIAL"
			cQuery += "	   AND CNB.CNB_CONTRA  = CN9.CN9_NUMERO"
			cQuery += "	   AND CNB.CNB_REVISA  = CN9.CN9_REVISA"
			cQuery += "	   AND CNA.CNA_CONTRA  = CN9.CN9_NUMERO"
			cQuery += "	   AND CNA.CNA_REVISA  = CN9.CN9_REVISA"
			cQuery += "	   AND CNB.CNB_PRODUT  = '" + cRole + "'"
			cQuery += "	   AND CNC.D_E_L_E_T_ <> '*'"
			cQuery += "	   AND CN9.D_E_L_E_T_ <> '*'"
			cQuery += "	   AND CNB.D_E_L_E_T_ <> '*'"
			cQuery += "	   ORDER BY CN9.CN9_NUMERO DESC, CN9.CN9_REVISA DESC"
			if kk < len(aEmps)
				cQuery += "	   Union "
			endif
			cGranQry+=cQuery
		next
// Ajustes de tratamento de retorno
		aadd(aSetFields,{"EMPRESA","C",2,0})
		aadd(aSetFields,{"FILIAL","C",nFilTam,0})
		aadd(aSetFields,{"CN9_NUMERO",GetSx3Cache("CN9_NUMERO",'X3_TIPO'),GetSx3Cache("CN9_NUMERO",'X3_TAMANHO'),GetSx3Cache("CN9_NUMERO",'X3_DECIMAL')})
		aadd(aSetFields,{"CN9_REVISA",GetSx3Cache("CN9_REVISA",'X3_TIPO'),GetSx3Cache("CN9_REVISA",'X3_TAMANHO'),GetSx3Cache("CN9_REVISA",'X3_DECIMAL')})
		aadd(aSetFields,{"CN9_DTINIT",GetSx3Cache("CN9_DTINIT",'X3_TIPO'),GetSx3Cache("CN9_DTINIT",'X3_TAMANHO'),GetSx3Cache("CN9_DTINIT",'X3_DECIMAL')})
		aadd(aSetFields,{"CN9_DTFIM",GetSx3Cache("CN9_DTFIM",'X3_TIPO'),GetSx3Cache("CN9_DTFIM",'X3_TAMANHO'),GetSx3Cache("CN9_DTFIM",'X3_DECIMAL')})
		aadd(aSetFields,{"CNB_ITEM",GetSx3Cache("CNB_ITEM",'X3_TIPO'),GetSx3Cache("CNB_ITEM",'X3_TAMANHO'),GetSx3Cache("CNB_ITEM",'X3_DECIMAL')})
		aadd(aSetFields,{"AREACC","C",1,0})
		aadd(aSetFields,{"CNB_NUMERO",GetSx3Cache("CNB_NUMERO",'X3_TIPO'),GetSx3Cache("CNB_NUMERO",'X3_TAMANHO'),GetSx3Cache("CNB_NUMERO",'X3_DECIMAL')})
		aadd(aSetFields,{"CNB_LIMITE",GetSx3Cache("CNB_LIMITE",'X3_TIPO'),GetSx3Cache("CNB_LIMITE",'X3_TAMANHO'),GetSx3Cache("CNB_LIMITE",'X3_DECIMAL')})
		aadd(aSetFields,{"CNC_LOJACL",GetSx3Cache("CNC_LOJACL",'X3_TIPO'),GetSx3Cache("CNC_LOJACL",'X3_TAMANHO'),GetSx3Cache("CNC_LOJACL",'X3_DECIMAL')})
		aadd(aSetFields,{"OUTDTCNTR","L",1,0})

//	aadd(aReAcc,{cEmpCN9,cCN9Fil,cContrato,cRevisao,dStartWork,dEndWork,aRetEtc,cPlanilha,nLimite,cLojaCli,lOutDtCntr})

		nRet := TCSqlToArr(cGranQry,@aReturn,aBinds,aSetFields)
		If nRet < 0
			MSgStop(tcsqlerror(),"Falha ao executar a Query")
		Else
			//VarInfo("aReturn",aReturn)
		Endif
	endif
RETURN({aReturn,aSetFields})


User Function COMPJXM
	Local Titulo := 'Comparador Jira x Monjira'
	Local aRet := {}
	Private oSay1  	:= Nil
	Private oSay2  	:= Nil
	Private oSay3 	:= Nil
	Private oSay4	:= Nil
	Private oSay5	:= Nil
	Private oSay6	:= Nil
	Private oSay7	:= Nil
	Private oListBox1 := Nil
	Private  dDataDe  := FirstDate(Date())
	Private  dDataAt  := LastDate(Date())
	Private oMim		:= LoadBitmap(GetResources(), "BR_VERMELHO")//botao para legenda
	Private oAlt		:= LoadBitmap(GetResources(), "BR_VERDE")   //botao para legenda

	Private  aJiArr :={}
	Private  aPrmBox := {}
	Private  aListBox1 := {}
	Private  nMM
	Private oBtnEnd
	Private  aItems      :={}
	Private  nKK
	Private  aCmpBrw := {}
	Private  aCmpTmp := {}
	Private  nTotHor := 0
	Private cFontUti    := "Tahoma"
	Private oFontMod    := TFont():New(cFontUti, , -38)
	Private oFontSub    := TFont():New(cFontUti, , -20)
	Private oFontSubN   := TFont():New(cFontUti, , -20, , .T.)
	Private oFontBtn    := TFont():New(cFontUti, , -14)
	Private oFontSay    := TFont():New(cFontUti, , -12)

	// TOTAIS DA M2Z
	Private  nTHORM2Z :=0   // TOTAL DE HIORAS DA M2Z
	Private  nTQTDM2Z :=0   // TOTAL QUANTIDADE ID DA M2Z
	Private  nTQTDJIR :=0   // TOTAL QUANTIDADE ID JIRA
	Private	aAllId 	:= {}
	Private aAccID  := {}  // ITENS POR ACCOUNT
	Private aPrjID	:= {}  // ITENS POR PROJETOS
	Private aUsrID	:= {}  // ITENS POR USERRIS (WORKER)
	Private aDatID	:= {}  // DAta
	Private cHeadLstB:="Account"
	Private aCmbIts := {'Account','Project','User(Worker)','Data'}
	Private aCmbArr :={{'Account','aAccID',1,'aMnjAcc'},{'Project','aPrjID',9,'aMnjPrj'},{'User(Worker)','aUsrID',12,'aMnjUsr'},{'Data','aDatID',5,'aMnjDat'}}
	Private cCombo1:= aCmbIts[1]


	Private nTOTACC := 0	// TOTAL DE HORAS POR ACCOUNT
	Private cQTDACC := ''

	Private aArTMNJ := {}
	Private aMnjAcc :={}
	Private aMnjPrj:={}
	Private aMnjUsr:={}
	Private aMnjDat :={}
	private acompar := {}
	PRivate aDifAcc :={}
	Private lOpcSQL := .T.
	Private cProdu		:=''
	Private cUserId   	:=''
	Private cWorker := ''
	Private lInterno      := .F.
	Private cCliente 	:=''
	Private oDlgCmpr := Nil
	Private oFWLayer := Nil
	Define Font oFontCabec Name "Arial" Bold Size 10,21

	aAdd(aPrmBox, {1, "Data De",  dDataDe,  "", ".T.", "", ".T.", 80,  .F.})
	aAdd(aPrmBox, {1, "Data Até", dDataAt,  "", ".T.", "", ".T.", 80,  .T.})
	if ParamBox(aPrmBox, Titulo , @aRet, /*bOk*/, /*aButtons*/, /*lCentered*/, /*nPosx*/, /*nPosy*/, /*oDlgWizard*/, /*cLoad*/, .F., .F.)
		lRet:=.T.
		dDataDe  := MV_PAR01
		dDataAt  := MV_PAR02
		dDtIni:=date()
		cHrIni:=time()
		Processa( { || aJiArr := lfGtJir(dDataDe,dDataAt) },'Aguarde','Buscando IDs no Jira ...',.F.)
		nIdPos:=U_VerUpt(dDtIni,cHrIni)
		cDigEsse:=iif(nIdPos>1,"s","")
		cTxtAdd:=iif(nIdPos>0,"Após o Inicio do processo("+dtoc(dDtIni)+"/"+cHrIni+") 'Update"+cDigEsse+"' no Jira de "+alltrim(cvaltochar(nIdPos))+" WorkLog"+cDigEsse+".",'')
		if nIdPos >0
			FWAlertSuccess("Finalizada a Leitura de Worklogs." + CRLF + cTxtAdd , "Leitura Worklogs Jira")
		endif
		Processa( { || montagem(aJiArr,dDataDe,dDataAt) },'Calculando...','Comparando os dados e montando a tela... ',.F.)
	EndIf
Return NIL

static Function CargaLst(_cMaiArr,_cCapt,nPosSeek,_cMenArr)
	Local nMM
	Local aMaior := _cMaiArr
	Local aMenor := _cMenArr
	Local nEle:=len(aMaior)
	cHeadLstB:= _cCapt
	aHeadLst:={'Sts',_cCapt,"M2Z(h)","jira(h)","M2Z(Qtd)","jira(Qtd)"}
	aListBox1:={}
	For nMM:=1 to nEle
		cAccSeek:=alltrim(cvaltochar(aMaior[nMM,1]))
		nScan := 0
		If (nScan := aScan(	aMenor, { |x| 	alltrim(cvaltochar(x[1])) == cAccSeek }))  >  0
			aadd(aListBox1,{cAccSeek,Transform(aMenor[nScan,2],'@E 9,999.99'),Transform(aMaior[nMM,2],'@E 9,999.99'),Transform(aMenor[nScan,3],'@E 99,999'),Transform(aMaior[nMM,4],'@E 99,999')})
		else
			aadd(aListBox1,{cAccSeek,'NOT EXIST',Transform(aMaior[nMM,2],'@E 9,999.99'),'NOT EXIST',Transform(aMaior[nMM,4],'@E 99,999')})
		endif
	NExt
	if Valtype(oListBox1) == "O"
		oListBox1:aHeaders:=aHeadLst
		oListBox1:SetArray( aListBox1 )
		oListBox1:bLine := { || { iif( val(aListBox1[ oListBox1:nAT, 02 ]) <> val(aListBox1[ oListBox1:nAT, 03 ]) ,oMim,oAlt), aListBox1[ oListBox1:nAT, 01 ], aListBox1[ oListBox1:nAT, 02 ], aListBox1[ oListBox1:nAT, 03 ], aListBox1[ oListBox1:nAT, 04 ], aListBox1[ oListBox1:nAT, 05 ] } }
		//bColor := {|| RGB(80,200,0) }
		//oTpPgDisp:SetBlkBackColor(bColor)
		//oTpPgDisp:Refresh()
	endif
Return

static Function lfGtJir(dDataIni,dDataFim,cAccID)
	Local cWkLgList:=''
	Local lenJson
	Local ixi
	local oWLJson := Nil
	Local cVarBusca  := ''
	Local aWkLgList := {}
	Local nTotHor:=0
	aAllId := {}
	aAccID := {}
	aPrjID := {}
	aUsrID := {}
	aDatID := {}
	cProdu		:=''
	cUserId   	:=''
	nKK 			:=1
	cWorker := ''
	lInterno      := .F.
	cCliente 	:=''
	default cAccID := ''
	// Converte a data em formato ISO 8601 para o Tipo Date
	// dDataHj := Fw8601ToDate(cDt8601) // Resultado: 04/04/22

	// Converte tipo Date em formato ISO 8601
	// cDt8601 := FWDateTo8601(dDataHj) //Resultado: "2022-04-04"

	cDtaIni:=FWDateTo8601(dDataIni)
	cDtaFin:=FWDateTo8601(dDataFim)
	cVarBusca:='{"from":"'+cDtaIni+'","to":"'+cDtaFin+'"'
	if !(Empty(cAccID))
		cVarBusca += ',"accountKey":["'+cAccID+'"]'
	endif
	cVarBusca+='}'
	aWkLgList:=U_JiraRest(cUrl6,cVarBusca,"POST")
	cWkLgList:=aWkLgList[1,1]
	oWLJson := JsonObject():New()
	cError:= oWLJson:FromJson(cWkLgList)
	IF !Empty(cError)
		conout("##APILEEFJIRA - REST - GET - cWkLgList  ## Erro  =  "+cError)
		ConErr(cError)
		FreeObj(oWLJson)
	else
		lenJson := len(oWLJson)
		if lenJson > 0
//			aJsonID:={}
			procregua(lenJson)
			cTotId:=alltrim(cvaltochar(lenJson))
			for ixi := 1 to lenJson
				oWLIDJS:=oWLJson[ixi]
				if oWLIDJS:HasProperty("tempoWorklogId")
					cWorklogId:=alltrim(cvaltochar(oWLIDJS['tempoWorklogId']))
				elseif 	oWLIDJS:HasProperty("worklogId")
					cWorklogId:=alltrim(cvaltochar(oWLIDJS['worklogId']))
				endif
				if ixi ==1
					incproc("Leitura de  "+dtoc(dDataIni)+ " até "+dtoc(dDataFim)+iif(!(Empty(cAccID))," Account "+ cAccID ,"")+ " WorkLog: "+cWorkLogId)
				Endif
				cPosatu:=alltrim(cvaltochar(ixi))
				cEmploy:=''
				dWorklogId:=cValtoChar(iif(Valtype(oWLIDJS['dateUpdated'])<>'U',oWLIDJS['dateUpdated'],0))
				dWorklogId:=Fw8601ToDate(left(dWorklogId,10))
				jattri:= oWLIDJS['attributes']
				jissue:= oWLIDJS['issue']
				if !(jissue:HasProperty('accountKey'))
					cAccKey   :=''
				else
					cAccKey   :=cValtochar(oWLIDJS['issue']['accountKey'])
					cCliente  :=left(cAccKey,6)
				endif
				cPrjKey:=''
				if (jissue:HasProperty('projectKey'))
					cPrjKey:=oWLIDJS['issue']['key']
				endif
				if !(jattri:HasProperty('_OnCall_'))
					cOnCall   :=''
				else
					cOnCall   :=lower(cValtochar(oWLIDJS['attributes']['_OnCall_']['value']))
				endif
				if !(jattri:HasProperty('_Role_'))
					cOnRole   :=''
				else
					cOnRole   :=lower(cValtochar(oWLIDJS['attributes']['_Role_']['value']))
				endif
				if !(oWLIDJS:HasProperty('started'))
					cDataIni  :=''
				else
					cDataIni  :=left(cValtochar(oWLIDJS['started']),10)
				endif
				if !(oWLIDJS:HasProperty('billableSeconds'))
					cTempoBil :=''
				else
					cTempoBil :=strzero(((oWLIDJS['billableSeconds']/60)/60),11,7)
				endif
				if !(oWLIDJS:HasProperty('timeSpentSeconds'))
					cTempoSpt :=''
				else
					cTempoSpt :=strzero(((oWLIDJS['timeSpentSeconds']/60)/60),11,7)
				endif
				if !(oWLIDJS:HasProperty('dateUpdated'))
					cUpdate  :=''
				else
					cUpdate  :=left(cValtochar(oWLIDJS['dateUpdated']),10)
				endif

				cUserId:=''
				cJiraId:=''
				if (oWLIDJS:HasProperty("worker"))
					cWorker:=alltrim((oWLIDJS['worker']))
					cJirUsr:=Nil
					cUsrNam:=Nil
					if "JIRAUSER"$cWorker
						cJirUsr:=cWorker
					else
						cUsrNam:=cWorker
					endif
					aRetUser:=U_xGetUsu(cJirUsr,cUsrNam)
					cUserId:=aRetUser[1]
					cJiraId:=aRetUser[2]
				endif
				cAccKey   	:=PadR(cAccKey,TamSX3("Z3_CODIGO")[1] )
				cAcntMstr 	:= cAccKey
				lInterno	:= .F.
				lNonBill	:= .T.
				lAccSZ3		:= .F.
				aIntBilA	:= {lInterno,lNonBill,cAccKey}
				aIntBilA	:= U_JrRgInt(cAcckey) // Retorno:{lInterno, lNonBill,cAccKey} (Account master(sz3) caso houver, senão retorna a mesma.)
				lInterno	:= aIntBilA[1]
				lNonBill	:= aIntBilA[2]
				cAccKey		:= aIntBilA[3]
				lAccSZ3		:= aIntBilA[4]
				cEmploy		:= aIntBilA[5]
				cProdu		:= U_JrEcUsr(cUserId)
				cEmploy		:= iif(empty(cEmploy),cProdu,cEmploy)
				if !(lAccSZ3)
					cAccKey := cAcntMstr
				endif
				nTempoBil := 0
				cOnRole				:=upper(cOnRole)
				nTempoBil			:=Round(val(cTempoBil),6)
				dDataStr			:=Fw8601ToDate(cDataIni)
				dUpdate			:=Fw8601ToDate(cUpdate)
				nTotHor += nTempoBil
				if nTempoBil <=0
					alert("TEmpo negativo "+ cWorkLogId)
				endif
				incproc("Lendo("+cPosatu+"/"+cTotId+") Id.. Dia("+dtoc(dDataStr)+") "+iif(!(Empty(cAccID))," Account "+ cAccID ,"")+ " WorkLog: "+cWorkLogId)
				if mod(ixi,10) == 0
					ProcessMessages()
				endif
				aIDIT:={cAcntMstr,cAccKey,cWorkLogId,nTempoBil,dDataStr,cOnRole,cProdu,cEmploy,cPrjKey,dUpdate,cJiraId,cUserId}
				//          1         2      3           4        5       6        7      8        9      10     11      12
				// Acumulador por Account
				nScan := 0
				If (nScan := aScan(	aAccID, { |x| 	alltrim(x[1]) ==  alltrim(cAcntMstr)}))  == 0
					aadd(aAccID,{cAcntMstr,nTempoBil,{aIDIT},1})
				else
					aAccID[nScan,2]:= aAccID[nScan,2] +nTempoBil
					aAccID[nScan,4]++
					aadd(aAccID[nScan,3],aIDIT)
				endif
				// Acumulador por Projeto
				nScan := 0
				If (nScan := aScan(	aPrjID, { |x| 	x[1] ==  cPrjKey}))  == 0
					aadd(aPrjID,{cPrjKey,nTempoBil,{aIDIT},1})
				else
					aPrjID[nScan,2]:=aPrjID[nScan,2] +nTempoBil
					aPrjID[nScan,4]++
					aadd(aPrjID[nScan,3],aIDIT)
				endif
				// Acumulador por UserID
				nScan := 0
				If (nScan := aScan(	aUsrID, { |x| 	x[1] ==  cUserId}))  == 0
					aadd(aUsrID,{cUserId,nTempoBil,{aIDIT},1})
				else
					aUsrID[nScan,2]:= aUsrID[nScan,2] + nTempoBil
					aUsrID[nScan,4]++
					aadd(aUsrID[nScan,3],aIDIT)
				endif
				// Acumulador por data
				nScan := 0
				If (nScan := aScan(	aDatID, { |x| 	x[1] ==  dDataStr}))  == 0
					aadd(aDatID,{dDataStr,nTempoBil,{aIDIT},1})
				else
					aDatID[nScan,2]:= aDatID[nScan,2] + nTempoBil
					aDatID[nScan,4]++
					aadd(aDatID[nScan,3],aIDIT)
				endif

				aadd(aAllId,aIDIT)
				FreeObj(oWLIDJS)
			Next IXI
			FreeObj(oWLJson)
		endif
	endif
Return({aAllId,aAccID,aPrjID,aUsrID,aDatID,nTotHor})

/// 	FWAlertError("Mensagem de erro", "Título FWAlertError")
/// 	FWAlertExitPage("Mensagem de navegação de página", "Título FWAlertExitPage")
/// 	FWAlertHelp("Mensagem do problema", "Mensagem da solução - FWAlertHelp")
/// 	FWAlertInfo("Mensagem informativa", "Título FWAlertInfo")
/// 	FWAlertNoYes("Mensagem de pergunta Não / Sim", "Título FWAlertNoYes")
/// 	FWAlertSuccess("Mensagem de sucesso", "Título FWAlertSuccess")
/// 	FWAlertWarning("Mensagem de aviso", "Título FWAlertWarning")
/// 	FWAlertYesNo("Mensagem de pergunta Sim / Não", "Título FWAlertYesNo")



User Function M2ZCku(cTMPWKL,cListPrbl)
	Local nUniUptd	:= 0
	Local lContinua:=.T.
	Local bObject 	:= {|| JsonObject():New()}
	Local cWorkLog	:= ''
	Local cWkLID	:= ''
	Local oWLGet := Nil
	Local oWLIDJS	:= eVAL(bObject)
	oWLIDJS:=JsonObject():new()
	if Valtype(cTMPWKL) == "J"
		cWorkLog := cTMPWKL:toJson()
	else
		cWorkLog := cTMPWKL
	endif
	oWLIDJS:fromJson(cWorkLog)
	cWorklogId		:= '0'
	if oWLIDJS:HasProperty("tempoWorklogId")
		cWorklogId	:= alltrim(cvaltochar(oWLIDJS['tempoWorklogId']))
	endif
	if (oWLIDJS:HasProperty('worklogId'))
		cWorklogId	:= alltrim(cvaltochar(oWLIDJS['worklogId']))
	endif
	if (oWLIDJS:HasProperty('dateUpdated'))
		nUniUptd	:= U_calcJ2U(oWLIDJS['dateUpdated'])
	endif
	cWorklogId:=PadR( cWorklogId,TamSX3("M2Z_IDWORK")[1] )
	FreeObj(oWLIDJS)
	M2Z->(DbSetOrder(1))
	if M2Z->(DbSeek(cWorklogId))
		//if (nUniUptd>0)
		cJson1:=U_cleanJsn(M2Z->M2Z_JSON)
		oWLGet:=U_IdJSObj(cWorklogId)
		cWkLID  := oWLGet:toJson()
		aRetCmp:=U_M2Zchkdif(cJson1,cWkLID,cWorklogId)
		if (!(aRetCmp[1])) .and. empty(cListPrbl)
			lContinua:=.F.
		endif
	endif
return(lContinua)





User function MnJRec(cOWorklog)
	Local cTMPWKL		:=''
	Local cWorklogId 	:= ''
	Local oWLIDJS
	Local dDtCrt		:= ctod('')
	Local dDtIni  		:= ctod('')
	Local nUniUptd		:= 0
	Local lGrava 		:= .F.
	Local aSavAre 		:= FwGetArea()
	if Valtype(cOWorklog) == "J"
		cTMPWKL:= cOWorklog:toJson()
	elseif 	Valtype(cOWorklog) == "C"
		cTMPWKL:=cOWorklog
	endif
	cJson2:=cTMPWKL
	oWLIDJS:= Nil
	oWLIDJS:=JsonObject():new()
	oWLIDJS:fromJson(cTMPWKL)
	cWorklogId	:= '0'
	if oWLIDJS:HasProperty("tempoWorklogId")
		cWorklogId	:= alltrim(cvaltochar(oWLIDJS['tempoWorklogId']))
	endif
	if (oWLIDJS:HasProperty('worklogId'))
		cWorklogId	:= alltrim(cvaltochar(oWLIDJS['worklogId']))
	endif
	if (oWLIDJS:HasProperty('started'))
		dDtIni		:= Fw8601ToDate(left(oWLIDJS['started'],10))
	endif
	if (oWLIDJS:HasProperty('dateUpdated'))
		nUniUptd	:= U_calcJ2U(oWLIDJS['dateUpdated'])
	endif
	if (oWLIDJS:HasProperty('dateCreated'))
		dDtCrt		:= Fw8601ToDate(left(oWLIDJS['dateCreated'],10))
	endif
	cWorkLogId:=PadR( cWorkLogId,TamSX3("M2Z_IDWORK")[1] )
	if !Empty(cWorkLogId)
		DbSelectArea("M2Z")
		DbSetOrder(1)
		lGrava :=.F.
		if !(M2Z->(DbSeek(cWorkLogId)))
			If RecLock("M2Z",.T.)
				M2Z->M2Z_IDWORK :=cWorklogId
				M2Z->M2Z_INTEGR := "NAO"
				M2Z->M2Z_JSON 	:= cTMPWKL+iif(!(isblind()),"#_#"+alltrim(UsrRetName( RetCodUsr() ))+"#_#"+"||"+"_DATA:"+dtoc(date())+"_HORA:"+time()+"||O.S.User:"+U_OSUser(),"#_#"+'Schedule'+"#_#")
				M2Z->(MsUnlock())
			endif
		else
//			If RecLock("M2Z",.F.)
//				M2Z->M2Z_INTEGR :="NAO"
//				M2Z->M2Z_DATA := dDtIni
//				M2Z->M2Z_PROBLE := ""
//				M2Z->(MsUnlock())
//			endif
		endif
	endif
	FreeObj(oWLIDJS)
	FwRestArea(aSavAre)
return(cWorkLogId)


User function calcJ2U(cTimeJson)
	Local nTamJson 	:= len(cTimeJson)
	Local dDtUpt 	:= ctod('01/01/1970')
	Local cHrUpt	:= '00:00:00'
	Local nUniUptd	:= 0
	dDtUpt:=iif((nTamJson >=10),Fw8601ToDate(left(cTimeJson,10)),dDtUpt)
	cHrUpt:=iif(nTamJson>=20,substr(cTimeJson,12,8),cHrUpt)
	nUniUptd:=val(cvaltochar(Fwtimestamp(4,dDtUpt,cHrUpt)))
return(nUniUptd)

User Function M2Zchkdif(cJson1,cJson2,cWorklogId)
	Local bObject 		:= {|| JsonObject():New()}
	Local oJSon1 		:= Nil
	Local oJSon2 		:= Nil
	Local aRetCmp		:= {.F.,''}
	Local cTxtDif		:= ''
	oJSon1	:= eVAL(bObject)
	oJSon2	:= eVAL(bObject)
	oJSon1:FromJson(cJson1)
	oJSon2:FromJson(cJson2)
	aRetCmp:=JsnCompare(oJSon1,oJSon2,@cTxtDif,cWorklogId)
	FreeObj(oJSon1)
	FreeObj(oJSon2)
Return(aRetCmp)

User Function M2ZUptd(cWLId,cJsonWkl)
	Local aArGete:= FwGetArea()
	Local aRetCmp	:= {.F.,''}
	//Local aRetM2X	:= {.F.,''}
	Local cJson1 := ''
	M2Z->(DbSetOrder(1))
	if (M2Z->(DbSeek(cWLId)))
		cJson1:=U_cleanJsn(M2Z->M2Z_JSON)
		aRetCmp:=U_M2Zchkdif(cJson1,cJsonWkl,cWLId)
		if aRetCmp[1]
			aRetCmpN:=SeeAllM2X(cWLId,cJsonWkl)
			if len(aRetCmpN)>=len(aRetCmp)
				aRetCmp := aRetCmpN
			endif
		endif
	endif
	FwRestArea(aArGete)
return(aRetCmp)

Static Function SeeAllM2X(cWLID,cJsonWkl)
	local aRetTmp := {}
	Local cWRKLID		:= PadR( cWLID,TamSX3("M2Z_IDWORK")[1] )
	Local lRetOK	:= .F.
	Local cRetTxt	:= ''
	M2X->(DbSetOrder(1))
	M2X->(DbSeek(cWRKLID))
	Do while !(M2X->(eof())) .and.  M2X->M2X_IDWORK == cWRKLID
		cJsonIni	:= U_cleanJsn(M2X->M2X_JSON)
		aRetCmp		:= U_M2Zchkdif(cJsonIni,cJsonWkl,cWRKLID)
		cRetTxt		:= ''
		lRetOK		:= .F.
		if aRetCmp[1]
			lRetOK	:= aRetCmp[1]
			cRetTxt	:= aRetCmp[2]
		endif
		M2X->(DbSkip())
	Enddo
	aRetTmp:={lRetOk,cRetTxt}
Return(aRetTmp)

static Function CalcCmp
	Local cNumero	:= CN9->CN9_NUMERO
	Local cRevisa	:= CN9->CN9_REVISA
	Local cSitu		:= CN9->CN9_SITUAC
	Local cMedTp	:= Posicione("CN1",1,xFilial("CN1")+CN9->CN9_TPCTO,"CN1_MEDTP")
	Local ACNFDAT	:= {}
	Local dDataI	:= CN9->CN9_DTINIT
	Local dDataF	:= CN9->CN9_DTINIT
	Local lPrim		:=.t.
	CNA->(dbSetOrder(1)) //-- CNA_FILIAL+CNA_CONTRA+CNA_REVISA+CNA_NUMERO
	If CNA->(MsSeek(xFilial("CNA")+cNumero+cRevisa))
		While !CNA->(EOF()) .And. CNA->(CNA_CONTRA+CNA_REVISA) == cNumero+cRevisa
			CNF->(dbSetOrder(1)) //CNF_FILIAL+CNF_NUMERO+CNF_CONTRA+CNF_REVISA
			CNF->(MsSeek(xFilial("CNF")+CNA->CNA_CRONOG+cNumero+cRevisa))
			lPrim:=.t.
			While !CNF->(EOF()) .And. CNA->CNA_CRONOG+cNumero+cRevisa == CNF->(CNF_NUMERO+CNF_CONTRA+CNF_REVISA)
				aTotDistr:={}
				nTotDias:=0
				lEntrou:=.T.
				dDataMed:=CNF->CNF_PRUMED
				//------------------------
				//calculo das dates do periodo de trabalho e gravo na CNF
				//-------------------------------------------------------
				IF cMedTp=="1"
					If lPrim
						dDataI := CN9->CN9_DTINIT
						dDataF:= IF((CNF->CNF_PRUMED - 1) > CN9->CN9_DTFIM , CN9->CN9_DTFIM, (CNF->CNF_PRUMED - 1) )
						dLogInicio:=dDataI
						dLogFim   :=dDataF
						lPrim  :=.F.
					Else
						dDataI:= dDataF + 1
						dDataF:= IF((CNF->CNF_PRUMED - 1) > CN9->CN9_DTFIM , CN9->CN9_DTFIM, (CNF->CNF_PRUMED - 1) )
						dLogFim  :=dDataF
					End
				ELSEIF cMedTp$"2/3/4/5/6/7/8/9"
					If lPrim
						dDataI := CN9->CN9_DTINIT
						dDataF := CNF->CNF_PRUMED - 1
						dLogInicio:=dDataI
						dLogFim   :=dDataF
						lPrim  :=.F.
					Else
						dDataI:= dDataF + 1
						dDataF:=  IF (CNF->CNF_PRUMED - 1 > CN9->CN9_DTFIM , CN9->CN9_DTFIM, CNF->CNF_PRUMED - 1 )
						dLogFim  :=dDataF
					End

				ELSEIF cMedTp == "A"
					If lPrim
						dDataMed:=CNF->CNF_PRUMED
						lPrim  :=.F.
					else
						dDataMed:= dPrxMed
					End
					nDay:=Day(dDataMed)
					nMes:=Month(dDataMed)
					nAno:=Year(dDataMed)

					If nDay==16
						dDataI  :=CTOD("01/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))
						dDataF  :=CTOD("15/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))

						nMes++
						If nMes==13
							nAno++
							nMes:=1
						End
						dPrxMed :=CTOD("01/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))

					Elseif nDay==1
						dPrxMed :=CTOD("16/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))

						nMes--
						If nMes=0
							nAno--
							nMes:=12
						End
						dDataI:=CTOD("16/"+Strzero(nMes,2)+"/"+Strzero(nAno,4))
						dDataF:=lastday(dDataI,0)


					else
						If lPrim
							Alert(LEEF006)
						End
					End
					dLogFim  :=dDataF

					dLogInicio:=If(dDataI < dLogInicio.or.dLogInicio==ctod("31/12/50"), dDataI, dLogInicio)
					dLogFim   :=If(dDataF > dLogFim   , dDataF, dLogFim)

				Else
					dDataI := Ctod("")
					dDataF := Ctod("")
					dLogInicio:=dLogFim:= Ctod("")
				END
				//-------------------------------------------------
				//PROCURO PARA VER SE EXISTE CRONOGRAMA FISICO
				//AJUSTO A QTD DE HORAS E VALOR DA PARCELA conforme o tipo de medição
				//CNB - produtos da planilha
				//-------------------------------------------------
//					DBSELECTAREA("CNB")
//					dbSetOrder(1)
//					dbSeek(xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO) //CONTRATO+REVISA+NUMERO PLANILHA
//					While !eof() .and. xFilial("CNB")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_NUMERO == CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO
//						nQtdParc:=Round(CNB->CNB_QUANT / CNF->CNF_MAXPAR,4)
//						nVLrParc:=Round(CNB->CNB_VLTOT / CNF->CNF_MAXPAR,2)
//						nVlrTotP:=0
//						If nTotDias==0
//							nTotDias:=CNB->CNB_QUANT
//						End
//						dbSelectArea("CNS")
//						dbSetOrder(1)
//						dbSeek(xFilial("CNS")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+CNF->CNF_PARCEL+CNB->CNB_ITEM)
//						While !EOF().AND. CNS_FILIAL+CNS_CONTRA+CNS_REVISA+CNS_CRONOG+CNS_PARCEL+CNS_ITEM == xFilial("CNS")+CN9->CN9_NUMERO+CN9->CN9_REVISA+CNA->CNA_CRONOG+CNF->CNF_PARCEL+CNB->CNB_ITEM
//
//							//---------------------------------------------------------
//							//somo as quantidades para depois poder fazer o ajuste na ultima parcela
//							//-------------------------------------------------------------------------------------------
//							nPos := aScan(aTotDistr,{|x| x[1] == CNB->CNB_ITEM })
//							If nPos==0
//								Aadd(aTotDistr,{CNB->CNB_ITEM,0})
//								nPos:=Len(aTotDistr)
//							End
//							aTotDistr[nPos,2]:=aTotDistr[nPos,2]+nQtdParc
//
//							IF cMedTp<>'1' .and. VAL(CNS->CNS_PARCEL) == CNF->CNF_MAXPAR
//								nPos := aScan(aTotDistr,{|x| x[1] == CNB->CNB_ITEM })
//								nTotDistr:=0
//								If nPos<>0
//									nTotDistr:=aTotDistr[nPos,2]
//								End
//								If nTotDistr<>CNB->CNB_QUANT
//									nQtdParc:=nQtdParc + ( CNB->CNB_QUANT - nTotDistr )
//								end
//							End
//
//							Reclock("CNS",.F.)
//
//							IF cMedTp=='1'
//								nDiasTrab:= U_DiasUteis(dDataI,dDataF,CN9->CN9_CALEND)
//
//								IF VAL(CNS->CNS_PARCEL) <> CNF->CNF_MAXPAR
//									CNS->CNS_PRVQTD:=nDiasTrab*8
//									nTotDias:=nTotDias-(nDiasTrab*8)
//								else
//									//CNS->CNS_PRVQTD:=nTotDias
//									CNS->CNS_PRVQTD:=nDiasTrab*8
//								end
//
//							ELSEIF cMedTp=="2"
//								CNS->CNS_PRVQTD:=nQtdParc
//							ELSEIF cMedTp=="3"
//								CNS->CNS_PRVQTD:=nQtdParc
//							ELSEIF cMedTp=="4"
//								CNS->CNS_PRVQTD:=nQtdParc
//							ELSEIF cMedTp=="5"
//								CNS->CNS_PRVQTD:=nQtdParc
//							ELSEIF cMedTp=="6"
//								CNS->CNS_PRVQTD:=nQtdParc
//							ELSEIF cMedTp=="7"
//								CNS->CNS_PRVQTD:=nQtdParc
//							ELSEIF cMedTp=="8"
//								CNS->CNS_PRVQTD:=nQtdParc
//							ELSEIF cMedTp=="9"
//								CNS->CNS_PRVQTD:=nQtdParc
//							END
//
//							CNS->CNS_DTINIT:=dDataI
//							CNS->CNS_DTFIMT:=dDataF
//							CNS->CNS_SLDQTD:=CNS->CNS_PRVQTD - CNS->CNS_RLZQTD
//							msUnlock()
//
//							nVlrTotP+=(CNS->CNS_PRVQTD * CNB->CNB_VLUNIT)
//
//							dbSelectArea("CNS")
//							dbSkip()
//
//						END
//
//						dbSelectArea('CNB')
//						dbskip()
//					End

// ##################################
				If cSitu == "05" .Or. cSitu =="DR"//Vigente
				ElseIf cSitu == "06" //Paralisação
				ElseIf cSitu $ "01|08" //Cancelamento ou Finalização
				ElseIf cSitu == "02"	// Inclusao/Alteracao do contrato
				EndIf
				aadd(aCNFdat,{CNF->(Recno()),CNF->CNF_COMPET,dDataI,dDataF,dDataMed,CNF->CNF_PARCEL})
				CNF->(dbSkip())
			EndDo
			CNA->(dbSkip())
		EndDo
	endif
return(aCNFdat)






/*/{Protheus.doc} OSUser
Função que retorna o user name logado no windows
@type function
@version 1.0
@author Daniel Assis
@since 5/3/2024
@return variant, user da pasta c:\users\
/*/
User Function OSUser
	Local cTemp := GetTempPath() //capturo a pasta temporária do usuario
	Local cUserOS:=Substr(cTemp,(AT("\Users\",cTemp)+7),(AT("\AppData",cTemp)-(AT("\Users\",cTemp)+7)))
Return(cUSerOS)





// SELECT DCB, Count(*) FROM nome_tabela
// GROUP BY DCB
// HAVING Count(*) > 1

User Function CKZ2MNJ(dDtaIni,dDtaFim,oSay,cTabMNJ)
	local aAreUPD 	:= getarea()
	Local aZ2M2		:= {}
	Local cQryLst := ''
	//Local lM2Z := ((FWIsInCallStack("U_LFJIRM2Z")) .or. (FWIsInCallStack("U_GTJRDACC")))
	default cTabMNJ := 'MON_JIRA'
	oSay:SetText("Create a Query (All SZ2)")
	ProcessMessages() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
	cQryLst := " SELECT MNJ.WORKID,MNJ.EMPRESA,MNJ.CONTRAT,MNJ.DATAWL,MNJ.FILIAL,MNJ.PEDIDO,MNJ.MEDICAO FROM ( "
	cQryLst += " SELECT R_E_C_N_O_ RECSZ2,SZ21.Z2_WORKLOG WORKID, SZ21.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'01' EMPRESA, SZ21.Z2_PEDIDO PEDIDO, SZ21.Z2_MEDICAO MEDICAO,SZ21.Z2_CONTRAT CONTRAT   "
	cQryLst += " FROM  SZ2010 SZ21 (NOLOCK)  "
	cQryLst += " WHERE SZ21.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ21.D_E_L_E_T_<>'*' "
	cQryLst += " Union  "
	cQryLst += " SELECT R_E_C_N_O_ RECSZ2,SZ22.Z2_WORKLOG WORKID, SZ22.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'02' EMPRESA, SZ22.Z2_PEDIDO PEDIDO, SZ22.Z2_MEDICAO MEDICAO,SZ22.Z2_CONTRAT CONTRAT   "
	cQryLst += " FROM  SZ2020 SZ22 (NOLOCK)  "
	cQryLst += " WHERE SZ22.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ22.D_E_L_E_T_<>'*' "
	cQryLst += " Union  "
	cQryLst += " SELECT R_E_C_N_O_ RECSZ2,SZ23.Z2_WORKLOG WORKID, SZ23.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'03' EMPRESA, SZ23.Z2_PEDIDO PEDIDO, SZ23.Z2_MEDICAO MEDICAO,SZ23.Z2_CONTRAT CONTRAT   "
	cQryLst += " FROM  SZ2030 SZ23 (NOLOCK)  "
	cQryLst += " WHERE SZ23.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ23.D_E_L_E_T_<>'*' "
	cQryLst += " Union  "
	cQryLst += " SELECT R_E_C_N_O_ RECSZ2,SZ25.Z2_WORKLOG WORKID, SZ25.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'05' EMPRESA, SZ25.Z2_PEDIDO PEDIDO, SZ25.Z2_MEDICAO MEDICAO,SZ25.Z2_CONTRAT CONTRAT   "
	cQryLst += " FROM  SZ2050 SZ25 (NOLOCK)  "
	cQryLst += " WHERE SZ25.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ25.D_E_L_E_T_<>'*' ) AS MNJ "
	cQryLst += " WHERE NOT EXISTS (SELECT MONJ.M2Z_IDWORK FROM M2Z010 MONJ "
	cQryLst += " WHERE MONJ.D_E_L_E_T_='' AND MONJ.M2Z_IDWORK =  MNJ.WORKID )"
	If Select("TJRZ2") <> 0
		DBSelectArea("TJRZ2")
		TJRZ2->( DBCloseArea() )
	EndIf
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQryLst),'TJRZ2',.F.,.T. )
	dbSelectArea("TJRZ2")
	TJRZ2->(Dbgotop())
	aZ2M2:={}
	Do while !(TJRZ2->(eof()))
		aadd(aZ2M2,{TJRZ2->(WORKID),TJRZ2->(EMPRESA),TJRZ2->(CONTRAT),dtoc(stod(TJRZ2->(DATAWL)))})
		oSay:SetText("Add ID in Array(ID "+TJRZ2->(WORKID)+' Base: '+TJRZ2->(EMPRESA)+")")
		ProcessMessages() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
		TJRZ2->(DbSkip())
	Enddo
	TJRZ2->(dbCloseArea())
	restarea(aAreUPD)
return(aZ2M2)

User Function CM2Z2SZ2(dDtaIni,dDtaFim,oSay)
	local aAreUPD 	:= getarea()
	Local aZ2M2		:= {}
	Local cQryLst := ''
	oSay:SetText("Create a Query (All SZ2)")
	ProcessMessages() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
	cQryLst := " SELECT MNJ.WORKID,MNJ.EMPRESA,MNJ.CONTRAT,MNJ.DATAWL,MNJ.FILIAL,MNJ.PEDIDO,MNJ.MEDICAO FROM ( "
	cQryLst += " SELECT R_E_C_N_O_ RECSZ2,SZ21.Z2_WORKLOG WORKID, SZ21.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'01' EMPRESA, SZ21.Z2_PEDIDO PEDIDO, SZ21.Z2_MEDICAO MEDICAO,SZ21.Z2_CONTRAT CONTRAT   "
	cQryLst += " FROM  SZ2010 SZ21 (NOLOCK)  "
	cQryLst += " WHERE SZ21.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ21.D_E_L_E_T_<>'*' "
	cQryLst += " Union  "
	cQryLst += " SELECT R_E_C_N_O_ RECSZ2,SZ22.Z2_WORKLOG WORKID, SZ22.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'02' EMPRESA, SZ22.Z2_PEDIDO PEDIDO, SZ22.Z2_MEDICAO MEDICAO,SZ22.Z2_CONTRAT CONTRAT   "
	cQryLst += " FROM  SZ2020 SZ22 (NOLOCK)  "
	cQryLst += " WHERE SZ22.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ22.D_E_L_E_T_<>'*' "
	cQryLst += " Union  "
	cQryLst += " SELECT R_E_C_N_O_ RECSZ2,SZ23.Z2_WORKLOG WORKID, SZ23.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'03' EMPRESA, SZ23.Z2_PEDIDO PEDIDO, SZ23.Z2_MEDICAO MEDICAO,SZ23.Z2_CONTRAT CONTRAT   "
	cQryLst += " FROM  SZ2030 SZ23 (NOLOCK)  "
	cQryLst += " WHERE SZ23.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ23.D_E_L_E_T_<>'*' "
	cQryLst += " Union  "
	cQryLst += " SELECT R_E_C_N_O_ RECSZ2,SZ25.Z2_WORKLOG WORKID, SZ25.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'05' EMPRESA, SZ25.Z2_PEDIDO PEDIDO, SZ25.Z2_MEDICAO MEDICAO,SZ25.Z2_CONTRAT CONTRAT   "
	cQryLst += " FROM  SZ2050 SZ25 (NOLOCK)  "
	cQryLst += " WHERE SZ25.Z2_DATA BETWEEN '"+dtos(dDtaIni)+"' AND '"+dtos(dDtaFim)+"' AND SZ25.D_E_L_E_T_<>'*' ) AS MNJ "
	cQryLst += " WHERE EXISTS (SELECT MONJ.M2Z_IDWORK FROM M2Z010 MONJ "
	cQryLst += " WHERE MONJ.D_E_L_E_T_='' AND MONJ.M2Z_IDWORK =  MNJ.WORKID AND MONJ.M2Z_PROBLE <> '' )"
	If Select("TJRZ2") <> 0
		DBSelectArea("TJRZ2")
		TJRZ2->( DBCloseArea() )
	EndIf
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQryLst),'TJRZ2',.F.,.T. )
	dbSelectArea("TJRZ2")
	TJRZ2->(Dbgotop())
	aZ2M2:={}
	Do while !(TJRZ2->(eof()))
		aadd(aZ2M2,{TJRZ2->(WORKID),TJRZ2->(EMPRESA),TJRZ2->(CONTRAT),dtoc(stod(TJRZ2->(DATAWL)))})
		oSay:SetText("Analisando ID "+TJRZ2->(WORKID)+' Base: '+TJRZ2->(EMPRESA))
		ProcessMessages() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
		aRetUpWl := U_JrZ2ID(cWorkLogid)  // aRetUpWl:={cRegAtu,cEmpresa,cPedido,cMedicao,dDataZ2,c_Brach,nRecSZ2}
		cStatus	:=aRetUpWl[1]
		nRecSZ2	:=aRetUpWl[7]
		cEmpresa:=aRetUpWl[2]
		c_Brach	:=aRetUpWl[6]
		if len(aRetUpWl) > 1
			lTemPV   	:=!(Empty(aRetUpWl[3]))
			lTemMD   	:=!(Empty(aRetUpWl[4]))
		endif
		if  (!(lTemMD)  .and. !(lTemPV))
			U_UptDel(cWorklogId,.T.,.F.)
		endif
		TJRZ2->(DbSkip())
	Enddo
	TJRZ2->(dbCloseArea())
	restarea(aAreUPD)
return(aZ2M2)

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
				ProcessMessages() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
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




//   SELECT MNJ.WORKID,EMPRESA ,CONTRAT FROM (
//   SELECT R_E_C_N_O_ RECSZ2,SZ21.Z2_WORKLOG WORKID, SZ21.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'01' EMPRESA, SZ21.Z2_PEDIDO PEDIDO, SZ21.Z2_MEDICAO MEDICAO,SZ21.Z2_CONTRAT CONTRAT   
//   FROM  SZ2010 SZ21 (NOLOCK)  
//   WHERE SZ21.Z2_WORKLOG = '1110257' AND SZ21.D_E_L_E_T_<>'*' 
//   Union  
//   SELECT R_E_C_N_O_ RECSZ2,SZ22.Z2_WORKLOG WORKID, SZ22.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'02' EMPRESA, SZ22.Z2_PEDIDO PEDIDO, SZ22.Z2_MEDICAO MEDICAO,SZ22.Z2_CONTRAT CONTRAT   
//   FROM  SZ2020 SZ22 (NOLOCK)  
//   WHERE SZ22.Z2_WORKLOG = '1110257' AND SZ22.D_E_L_E_T_<>'*' 
//   Union  
//   SELECT R_E_C_N_O_ RECSZ2,SZ23.Z2_WORKLOG WORKID, SZ23.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'03' EMPRESA, SZ23.Z2_PEDIDO PEDIDO, SZ23.Z2_MEDICAO MEDICAO,SZ23.Z2_CONTRAT CONTRAT   
//   FROM  SZ2030 SZ23 (NOLOCK)  
//   WHERE SZ23.Z2_WORKLOG = '1110257' AND SZ23.D_E_L_E_T_<>'*' 
//   Union  
//   SELECT R_E_C_N_O_ RECSZ2,SZ25.Z2_WORKLOG WORKID, SZ25.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'05' EMPRESA, SZ25.Z2_PEDIDO PEDIDO, SZ25.Z2_MEDICAO MEDICAO,SZ25.Z2_CONTRAT CONTRAT   
//   FROM  SZ2050 SZ25 (NOLOCK)  
//   WHERE SZ25.Z2_WORKLOG = '1110257' AND SZ25.D_E_L_E_T_<>'*' ) AS MNJ  
//  
//  
//  
//  000043-0031
//  
//  
//   SELECT CN9.CN9_NUMERO,
//  	       CN9.CN9_REVISA,
//  	       CN9_DTINIT,
//  	       CN9_DTFIM,
//  	       CN9_FILIAL
//  	  FROM CN9010 CN9 (NOLOCK) 
//  	 WHERE CN9.CN9_ACNID   = '000043-0031'
//  	   AND CN9.CN9_SITUAC = '05' 
//  	   AND CN9.D_E_L_E_T_ <> '*'
//  	   ORDER BY CN9.CN9_NUMERO DESC, CN9.CN9_REVISA DESC




// SELECT MNJ.WORKID, Count(*) FROM ( 
// SELECT R_E_C_N_O_ RECSZ2,SZ21.Z2_WORKLOG WORKID, SZ21.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'01' EMPRESA, SZ21.Z2_PEDIDO PEDIDO, SZ21.Z2_MEDICAO MEDICAO,SZ21.Z2_CONTRAT CONTRAT  
// FROM  SZ2010 SZ21 (NOLOCK)  
// WHERE  SZ21.D_E_L_E_T_<>'*' 
// Union  
// SELECT R_E_C_N_O_ RECSZ2,SZ22.Z2_WORKLOG WORKID, SZ22.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'02' EMPRESA, SZ22.Z2_PEDIDO PEDIDO, SZ22.Z2_MEDICAO MEDICAO,SZ22.Z2_CONTRAT CONTRAT   
// FROM  SZ2020 SZ22 (NOLOCK)  
// WHERE  SZ22.D_E_L_E_T_<>'*' 
// Union  
// SELECT R_E_C_N_O_ RECSZ2,SZ23.Z2_WORKLOG WORKID, SZ23.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'03' EMPRESA, SZ23.Z2_PEDIDO PEDIDO, SZ23.Z2_MEDICAO MEDICAO,SZ23.Z2_CONTRAT CONTRAT   
// FROM  SZ2030 SZ23 (NOLOCK)  
// WHERE  AND SZ23.D_E_L_E_T_<>'*' 
// Union  
// SELECT R_E_C_N_O_ RECSZ2,SZ25.Z2_WORKLOG WORKID, SZ25.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'05' EMPRESA, SZ25.Z2_PEDIDO PEDIDO, SZ25.Z2_MEDICAO MEDICAO,SZ25.Z2_CONTRAT CONTRAT   
// FROM  SZ2050 SZ25 (NOLOCK)  
// WHERE  SZ25.D_E_L_E_T_<>'*' ) AS MNJ  WHERE MNJ.DATAWL > '20240401'
// GROUP BY MNJ.WORKID  
// HAVING Count(*) > 1  



//  
	//  SELECT MNJ.WORKID, MNJ.EMPRESA,MNJ.DATAWL,MNJ.ACCOUNT,MNJ.MASTER,MNJ.CATCODE  FROM (
	//  SELECT R_E_C_N_O_ RECSZ2,SZ21.Z2_WORKLOG WORKID, SZ21.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'01' EMPRESA, SZ21.Z2_PEDIDO PEDIDO, SZ21.Z2_MEDICAO MEDICAO,SZ21.Z2_CONTRAT CONTRAT,SZ21.Z2_MASTER MASTER,SZ21.Z2_EC10 ACCOUNT, SZ21.Z2_CATCODE CATCODE
	//  FROM  SZ2010 SZ21 (NOLOCK)
	//  WHERE  SZ21.D_E_L_E_T_<>'*'
	//  Union
	//  SELECT R_E_C_N_O_ RECSZ2,SZ22.Z2_WORKLOG WORKID, SZ22.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'02' EMPRESA, SZ22.Z2_PEDIDO PEDIDO, SZ22.Z2_MEDICAO MEDICAO,SZ22.Z2_CONTRAT CONTRAT,SZ22.Z2_MASTER MASTER,SZ22.Z2_EC10 ACCOUNT   , SZ22.Z2_CATCODE CATCODE
	//  FROM  SZ2020 SZ22 (NOLOCK)
	//  WHERE  SZ22.D_E_L_E_T_<>'*'
	//  Union
	//  SELECT R_E_C_N_O_ RECSZ2,SZ23.Z2_WORKLOG WORKID, SZ23.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'03' EMPRESA, SZ23.Z2_PEDIDO PEDIDO, SZ23.Z2_MEDICAO MEDICAO,SZ23.Z2_CONTRAT CONTRAT  ,SZ23.Z2_MASTER MASTER,SZ23.Z2_EC10 ACCOUNT , SZ23.Z2_CATCODE CATCODE
	//  FROM  SZ2030 SZ23 (NOLOCK)
	//  WHERE  SZ23.D_E_L_E_T_<>'*'
	//  Union
	//  SELECT R_E_C_N_O_ RECSZ2,SZ25.Z2_WORKLOG WORKID, SZ25.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'05' EMPRESA, SZ25.Z2_PEDIDO PEDIDO, SZ25.Z2_MEDICAO MEDICAO,SZ25.Z2_CONTRAT CONTRAT  ,SZ25.Z2_MASTER MASTER,SZ25.Z2_EC10 ACCOUNT, SZ25.Z2_CATCODE CATCODE
	//  FROM  SZ2050 SZ25 (NOLOCK)
	//  WHERE  SZ25.D_E_L_E_T_<>'*' ) AS MNJ  WHERE MNJ.DATAWL > '20240430' AND MNJ.CONTRAT = ''




User function LFVwJsn(_cAlias,_cCmpJson)
	local oViewJsn := LfViewJsn():New()
	Local xJson := ''
	Local cCAmpo := ''
	Default _cCmpJson := 'M2Z_JSON'
	Default _cAlias := "M2Z"
	cCAmpo := alltrim(&(_cAlias+"->"+_cCmpJson))
	xJson:=U_cleanJsn(cCAmpo)
	oViewJsn:ShowDlg(xJson)
return

User Function cleanJsn(cJsonM2Z)
	Local xJson := ''
	default cJsonM2Z := ''
	xJson:=cJsonM2Z
	if (AT("#_#",cJsonM2Z)-1) > 0
		xJson:= left(cJsonM2Z,(AT("#_#",cJsonM2Z)-1))
	endif
return(xJson)
/// 	FWAlertError("Mensagem de erro", "Título FWAlertError")
/// 	FWAlertExitPage("Mensagem de navegação de página", "Título FWAlertExitPage")
/// 	FWAlertHelp("Mensagem do problema", "Mensagem da solução - FWAlertHelp")
/// 	FWAlertInfo("Mensagem informativa", "Título FWAlertInfo")
/// 	FWAlertNoYes("Mensagem de pergunta Não / Sim", "Título FWAlertNoYes")
/// 	FWAlertSuccess("Mensagem de sucesso", "Título FWAlertSuccess")
/// 	FWAlertWarning("Mensagem de aviso", "Título FWAlertWarning")
/// 	FWAlertYesNo("Mensagem de pergunta Sim / Não", "Título FWAlertYesNo")


user function JRTMUSR
	Local cTMPWKL := ''
	Local cJsonTXT := ''
	Local cUrlTEAM :="tempo-teams/2/team"
	local oViewJsn := Nil
	Private xTimes:=U_JiraRest(cUrlTEAM)
	Private oSay := Nil
	if 	Valtype(xTimes) == "A"
		if valType(xTimes[1]) == "A"
			cTMPWKL:=xTimes[1,1]
		else
			cTMPWKL:=xTimes[1]
		endif
	elseif 	Valtype(xTimes) == "C"
		cTMPWKL:= xTimes
	endif
	oJiraJson:=JsonObject():new()
	oJiraJson:fromJson(DeCodeUTF8(cTMPWKL))
	nTamJson := len(oJiraJson)
	if nTamJson > 0
		FwMsgRun(NIL, {|oSay| cJsonTXT:=lfGtTm(oJiraJson,oSay) }, "Processing", "Geting Team and Members.")
	endif
	FreeObj(oJiraJson)
	oViewJsn := LfViewJsn():New()
	oViewJsn:ShowDlg(cJsonTXT)
	FreeObj(oViewJsn)
Return

Static Function lfGtTm(oJiraJson,oSay)
	Local cUrlUsrTEAM :="tempo-teams/2/team/%VARTIME%/member"
	local ixi	:= 0
	local nLL	:= 0
	Local nTamJson := len(oJiraJson)
	Local cJsonTXT
	oDatJson := JsonObject():New()
	for ixi := 1 to nTamJson
		oTime:=oJiraJson[ixi]
		cIdTeam := ''
		cNmTeam := ''
		cSyTeam := ''
		cTAGTree:=''
		oJsTeam := JsonObject():New()
		if (oTime:HasProperty("id"))
			cIdTeam:=alltrim(cvaltoChar(oTime['id']))
			oJsTeam['id'] := cIdTeam
			cTAGTree :='('+cIdTeam+')'
		endif
		if (oTime:HasProperty("name"))
			oJsTeam['Nome'] := alltrim((oTime['name']))
			cTAGTree := alltrim((oTime['name']))+' '+cTAGTree
		endif
		if (oTime:HasProperty("summary"))
			oJsTeam['summary'] :=alltrim((oTime['summary']))
		endif
		if (oTime:HasProperty("lead"))
			cIDLead:=alltrim((oTime['lead']))
			cJirUsr:=Nil
			cUsrNam:=Nil
			if "JIRAUSER"$cIDLead
				cJirUsr:=cIDLead
			else
				cUsrNam:=cIDLead
			endif
			cLider:=U_xGetUsu(cJirUsr,cUsrNam)[1]
			oJsTeam['Lead'] :=cLider
		endif
		if !(Empty(cIdTeam))
			cURLWL:=strtran(cUrlUsrTEAM ,'%VARTIME%',cIdTeam)
			aWkLgList:=U_JiraRest(cURLWL)
			oJsTUsrs := JsonObject():New()
			cJsonUser:=aWkLgList[1,1]
			oJsUsrz:=JsonObject():new()
			oJsUsrz:fromJson(cJsonUser)
			For nLL:=1 to len(oJsUsrz)
				oJsTUser := JsonObject():New()
				oJsonUser:=oJsUsrz[nLL]
				cIDUser:=''
				if (oJsonUser:HasProperty('id'))
					oJsTUser['id'] := oJsonUser['id']
					cIDUser:=alltrim(cvaltoChar(oJsonUser['id']))
				endif
				ojDatUSer:=oJsonUser["member"]
				if (ojDatUSer:HasProperty('name'))
					oJsTUser['name'] := ojDatUSer['name']
				endif
				if (ojDatUSer:HasProperty('key'))
					oJsTUser['key'] := ojDatUSer['key']
				endif
				if (ojDatUSer:HasProperty('activeInJira'))
					oJsTUser['activeInJira'] := ojDatUSer['activeInJira']
				endif
				if (ojDatUSer:HasProperty('displayname'))
					oJsTUser['displayname'] := ojDatUSer['displayname']
				endif
				oJsTUsrs[alltrim(ojDatUSer['displayname'])+"("+cIDUser+")"]:= oJsTUser
				FreeObj(oJsTUser)
			Next nLL
			oJsTeam['Members'] :=oJsTUsrs
			FreeObj(oJsTUsrs)
		Endif
		oDatJson[cTAGTree]:= oJsTeam
		FreeObj(oJsTeam)
	Next
	cJsonTXT:= oDatJson:toJson()
	FreeObj(oDatJson)
return(cJsonTXT)



Static Function LFMNJACC(dDtaINI,dDtaFIM)
	Local aArrRet:= {}
	Local 	cQry:=''
	cQry := " SELECT MJIRA.ACCOUNT, SUM(MJIRA.HORAS) AS HORAS, COUNT(MJIRA.IDWORK) AS QTD "
	cQry += " FROM ( SELECT Z2_MASTER AS ACCOUNT, ROUND(Z2_HORAS, 6) AS HORAS,Z2_WORKLOG AS IDWORK  FROM MON_JIRA (NOLOCK) "
	cQry += " WHERE Z2_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND Z2_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += " AND D_E_L_E_T_<>'*' ) AS MJIRA "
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
return(aArrRet)


Static Function LfDoView(aJiArr,dJirDE,dJirATE)
	Processa( { || Montagem(aJiArr,dJirDE,dJirATE) },'Aguarde','Comparando os dados e montando a tela... ',.F.)
Return

Static Function Montagem(aArrDat,dJirDE,dJirATE)
	oDlgCmpr	:= Nil
	oSay1	:= Nil
	oSay2	:= Nil
	oSay3	:= Nil
	oSay4     	:= Nil
	oFWLayer := Nil
	//Local aListBox1 := {}
	// Local oListBox1
	// aListBox1:={{'','','','',''}}
	aItems  := aArrDat[1]      //Carregar os itens que irão compor o conteudo do grid
	aAccID  := aArrDat[2]  // ITENS POR ACCOUNT
	aPrjID  := aArrDat[3]
	aUsrID  := aArrDat[4]
	aDatID  := aArrDat[5]
	nTotHor := aArrDat[6]  // TOTAL DE HORAS NO JIRA
	aArTMNJ:=THRQTM2Z(dJirDE,dJirATE)
	nTQTDJIR:=len(aItems)
	nTHORM2Z:=aArTMNJ[1]
	nTQTDM2Z:=aArTMNJ[2]

	nTOTPRJ := 0	// TOTAL DE HORAS POR PROJETOS
	nTOPUSR := 0	// TOTAL DE HORAS POR USER
	nTOTACC := 0	// TOTAL DE HORAS POR ACCOUNT
	nTOTMNJ := 0	// TOTAL DE HORAS POR
	nTOTDAT := 0 	// TOTAL DE HORAS POR DATA
	cQTDACC := ''
	AEVAL(aPrjID, {|X| nTOTPRJ+=X[2]})
	AEVAL(aAccID, {|X| nTOTACC+=X[2], cQTDACC+=iif(len(alltrim(X[1]))>0,alltrim(X[1])+",",'')})
	AEVAL(aUsrID, {|X| nTOPUSR+=X[2]})
	AEVAL(aDatID, {|X| nTOTDAT+=X[2]})
	cQTDACC:=left(cQTDACC,(len(cQTDACC)-1))


	aMnjAcc:=LFCNFAC(cQTDACC,dJirDE,dJirATE)
	aMnjPrj:=LFCNFPJ(dJirDE,dJirATE)
	aMnjUsr:=LFCNFUS(dJirDE,dJirATE)
	aMnjDat:=LFCNFDT(dJirDE,dJirATE)
	AEVAL(aMnjAcc, {|X| nTOTMNJ+=X[2]})
	aDifAcc	:={}
	lAc_QtMNJ	:= (len(aAccID)<len(aMnjAcc))
	lAc_QTJIR	:= (len(aAccID)>len(aMnjAcc))
	lAc_QtIGU	:= (len(aAccID)==len(aMnjAcc))
	lAc_DifQtd 	:= (!(len(aAccID)==len(aMnjAcc)))
	lAc_DifHor 	:= nTOTACC <> nTOTMNJ
	lAc_TemDif	:= (lAc_DifQtd .or. lAc_DifHor)
	DEFINE MSDIALOG oDlgCmpr TITLE "Comparativo de Horas Jira x M2Z ("+dtoc(dJirDE)+ " a "+dtoc(dJirATE)+")" FROM C(22),C(44) TO C(450),C(440) PIXEL
	oFWLayer:= FWLayer():New()
	oFWLayer:Init( oDlgCmpr,.T. )
	oFWLayer:addLine( "LINUP", 100, .T. )
	oFWLayer:addCollumn("COLESQ", 100, .T., "LINUP")
	oCOLESQ	:= oFWLayer:getColPanel( "COLESQ" ,"LINUP" )
	oSay1  := TSay():New( 010,005,{||"Jira(h) : "+Transform(nTotHor ,"@E 999,999.99") },oCOLESQ,,oFontCabec,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,100,008)
	oSay2  := TSay():New( 010,120,{||"Qtd.(ID): "+Transform(nTQTDJIR,"@E 999,999")  },oCOLESQ,,oFontCabec,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,100,008)
	oSay3  := TSay():New( 020,005,{||"M2Z (h) : "+Transform(nTHORM2Z,"@E 999,999.99") },oCOLESQ,,oFontCabec,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,100,008)
	oSay4  := TSay():New( 020,120,{||"Qtd.(ID): "+Transform(nTQTDM2Z,"@E 999,999")  },oCOLESQ,,oFontCabec,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,100,008)
	oSay5  := TSay():New( 040,005,{||"J->M (h): "+Transform((nTotHor-nTHORM2Z),"@E 999,999.99") },oCOLESQ,,oFontCabec,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,100,008)
	oSay6  := TSay():New( 040,120,{||"Qtd.(ID): "+Transform((nTQTDJIR-nTQTDM2Z),"@E 999,999")  },oCOLESQ,,oFontCabec,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,100,008)
	aListBox1:={{'','','','',''}}
	if valtype(oListBox1) == "U"
		oCombo1 := TComboBox():New(60,60,{|u|if(PCount()>0,cCombo1:=u,cCombo1)},aCmbIts,100,20,oCOLESQ,,{|| TrocaDif(cCombo1)},,,,.T.,,,,,,,,,'cCombo1')
		oSay7  := TSay():New( 60,05,{||"Diferenças" },oCOLESQ,,oFontCabec,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,100,008)
		oSay7:SetText("Diferenças")
		@ C(070),C(005) ListBox oListBox1 Fields HEADER 'Sts',cHeadLstB,"M2Z(h)","Jira(h)","Qt(M2Z)","Qt(J)"  Size C(190),C(130 ) Of oCOLESQ Pixel ColSizes 20,20,20,20,20
		oListBox1:SetCss(cSSHEAD+cSSGRID)
	elseif valtype(oListBox1) == "O"
		TrocaDif(cCombo1)
	endif
	oSay7:SetText("Diferenças")
	nScan := aScan( aCmbArr , { |x| 	x[1] ==  cCombo1 })
	CargaLst(&(aCmbArr[nScan,2]),cCombo1,aCmbArr[nScan,3],&(aCmbArr[nScan,4]))
	ACTIVATE MSDIALOG oDlgCmpr CENTERED
Return

Static Function TrocaDif(_cCombo1)
	local nScan := aScan( aCmbArr , { |x| 	x[1] ==  _cCombo1 })
	Local cMaiArr:= &(aCmbArr[nScan,2])
	Local nPosSeek:= aCmbArr[nScan,3]
	Local cMenArr:= &(aCmbArr[nScan,4])
	CargaLst(cMaiArr,_cCombo1,nPosSeek,cMenArr)
	if valtype(oListBox1) == "O"
		oListBox1:RepaintHeader()
		oListBox1:Refresh()
	endif
Return


Static Function LFCNFAC(cReadAcc,dDtaINI,dDtaFIM)
	Local aArrRet:= {}
	Local 	cQry:=''
	cQry := " SELECT MJIRA.ACCOUNT, SUM(MJIRA.HORAS) AS HORAS, COUNT(MJIRA.IDWORK) AS QTD "
	cQry += " FROM ( SELECT M2Z_MASTER AS ACCOUNT, ROUND(M2Z_HORAS, 6) AS HORAS,M2Z_IDWORK AS IDWORK  FROM M2Z010 (NOLOCK) "
	cQry += " WHERE M2Z_MASTER IN "+ FormatIn(cReadAcc,',')+" "
	cQry += " AND M2Z_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND M2Z_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += " AND D_E_L_E_T_<>'*' ) AS MJIRA "
	cQry += " GROUP BY MJIRA.ACCOUNT "
	if !(lOpcSQL)
		aArrRet:=U_LfSql2aR({"M2Z_MASTER","M2Z_HORAS",{"QTD_ID","N",7,0}},cQry)[1]
	else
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
	endif
	cQry := " SELECT MJIRA.ACCOUNT, SUM(MJIRA.HORAS) AS HORAS, COUNT(MJIRA.IDWORK) AS QTD "
	cQry += " FROM ( SELECT M2Z_MASTER AS ACCOUNT, ROUND(M2Z_HORAS, 6) AS HORAS,M2Z_IDWORK AS IDWORK  FROM M2Z010 (NOLOCK) "
	cQry += " WHERE M2Z_MASTER = '' "
	cQry += " AND M2Z_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND M2Z_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += " AND D_E_L_E_T_<>'*' ) AS MJIRA "
	cQry += " GROUP BY MJIRA.ACCOUNT "
	if !(lOpcSQL)
		aBkp:=U_LfSql2aR({"M2Z_MASTER","M2Z_HORAS",{"QTD_ID","N",7,0}},cQry)[1]
		nPosUlt:=len(aArrRet)
		ACopy(aBkp, aArrRet,,,nPosUlt)
	else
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
	endif
return(aArrRet)

//	cQry += " WHERE M2Z_MASTER IN "+ FormatIn(cReadAcc,",")+" "
Static Function LFCNFPJ(dDtaINI,dDtaFIM)
	Local aArrRet:= {}
	Local 	cQry:=''
	cQry := " SELECT MJIRA.ACCOUNT, SUM(MJIRA.HORAS) AS HORAS, COUNT(MJIRA.IDWORK) AS QTD "
	cQry += " FROM ( SELECT M2Z_PROJET AS ACCOUNT, ROUND(M2Z_HORAS, 6) AS HORAS,M2Z_IDWORK AS IDWORK  FROM M2Z010 (NOLOCK) "
	cQry += " WHERE M2Z_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND M2Z_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += " AND D_E_L_E_T_<>'*' ) AS MJIRA "
	cQry += " GROUP BY MJIRA.ACCOUNT "
	if !(lOpcSQL)
		aArrRet:=U_LfSql2aR({"M2Z_PROJET","M2Z_HORAS",{"QTD_ID","N",7,0}},cQry)[1]
	else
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
	endif
return(aArrRet)

//	cQry += " WHERE M2Z_MASTER IN "+ FormatIn(cReadAcc,",")+" "
Static Function LFCNFUS(dDtaINI,dDtaFIM)
	Local aArrRet:= {}
	Local 	cQry:=''
	cQry := " SELECT MJIRA.ACCOUNT, SUM(MJIRA.HORAS) AS HORAS, COUNT(MJIRA.IDWORK) AS QTD "
	cQry += " FROM ( SELECT M2Z_USERID ACCOUNT, ROUND(M2Z_HORAS, 6) AS HORAS,M2Z_IDWORK AS IDWORK  FROM M2Z010 (NOLOCK) "
	cQry += " WHERE M2Z_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND M2Z_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += " AND D_E_L_E_T_<>'*' ) AS MJIRA "
	cQry += " GROUP BY MJIRA.ACCOUNT "
	If Select("TMPJR") <> 0
		DBSelectArea("TMPJR")
		TMPJR->( DBCloseArea() )
	EndIf
	if !(lOpcSQL)
		aArrRet:=U_LfSql2aR({"M2Z_USERID","M2Z_HORAS",{"QTD_ID","N",7,0}},cQry)[1]
	else
		TCQUERY cQry NEW ALIAS "TMPJR"
		TMPJR->(DbGotop())
		if !(TMPJR->(eof()))
			Do while !(TMPJR->(eof()))
				aadd(aArrRet,{TMPJR->(ACCOUNT),TMPJR->(HORAS),TMPJR->(QTD)})
				TMPJR->(DbSkip())
			Enddo
		endif
		TMPJR->(DBCloseArea())
	endif
return(aArrRet)
Static Function LFCNFDT(dDtaINI,dDtaFIM)
	Local aArrRet:= {}
	Local 	cQry:=''
	cQry := " SELECT MJIRA.ACCOUNT, SUM(MJIRA.HORAS) AS HORAS, COUNT(MJIRA.IDWORK) AS QTD "
	cQry += " FROM ( SELECT M2Z_DATA AS ACCOUNT, ROUND(M2Z_HORAS, 6) AS HORAS,M2Z_IDWORK AS IDWORK  FROM M2Z010 (NOLOCK) "
	cQry += " WHERE M2Z_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND M2Z_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += " AND D_E_L_E_T_<>'*' ) AS MJIRA "
	cQry += " GROUP BY MJIRA.ACCOUNT "
	If Select("TMPJR") <> 0
		DBSelectArea("TMPJR")
		TMPJR->( DBCloseArea() )
	EndIf
	if !(lOpcSQL)
		aArrRet:=U_LfSql2aR({"M2Z_DATA","M2Z_HORAS",{"QTD_ID","N",7,0}},cQry)[1]
	else
		// TCQUERY cQry NEW ALIAS "TMPJR"
		dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQry),"TMPJR",.F.,.T. )
		TcSetField("TMPJR","ACCOUNT","D",8,0)
		TMPJR->(DbGotop())
		if !(TMPJR->(eof()))
			Do while !(TMPJR->(eof()))
				aadd(aArrRet,{TMPJR->(ACCOUNT),TMPJR->(HORAS),TMPJR->(QTD)})
				TMPJR->(DbSkip())
			Enddo
		endif
		TMPJR->(DBCloseArea())
	endif
return(aArrRet)


static function THRQTM2Z(dDtaINI,dDtaFIM)
	Local nTOTHOR := 0
	local nQTDID   := 0
	Local cQry := " SELECT MJIRA.TOTAL,SUM( MJIRA.HORAS ) AS HORAS, COUNT( MJIRA.IDWORK ) AS QTD "
	cQry += " FROM ( SELECT 'TOTAL' AS TOTAL, ROUND(M2Z_HORAS, 6) AS HORAS,M2Z_IDWORK AS IDWORK FROM M2Z010 (NOLOCK) "
	cQry += " WHERE M2Z_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND M2Z_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += " AND D_E_L_E_T_<>'*' ) AS MJIRA "
	cQry += " GROUP BY MJIRA.TOTAL "
	If Select("TMPJR") <> 0
		DBSelectArea("TMPJR")
		TMPJR->( DBCloseArea() )
	EndIf
	MemoWrite("\SQL_FUNC_THRQTM2Z.SQL",cQry)
	TCQUERY cQry NEW ALIAS "TMPJR"
	TMPJR->(DbGotop())
	if !(TMPJR->(eof()))
		nTOTHOR:=TMPJR->(HORAS)
		nQTDID:=TMPJR->(QTD)
	endif
	TMPJR->(DBCloseArea())
return({nTOTHOR,nQTDID})








USer Function JRGtDPL
	Local Titulo := 'Leitura Id MON_JIRA'
	Local aRet := {}
	Private  dDataDe  := FirstDate(Date())
	Private  dDataAt  := LastDate(Date())
	Private  aJiArr :={}
	Private  aPrmBox := {}
	Private  aListBox1 := {}
	aAdd(aPrmBox, {1, "Data De",  dDataDe,  "", ".T.", "", ".T.", 80,  .F.})
	aAdd(aPrmBox, {1, "Data Até", dDataAt,  "", ".T.", "", ".T.", 80,  .T.})
	if ParamBox(aPrmBox, Titulo , @aRet, /*bOk*/, /*aButtons*/, /*lCentered*/, /*nPosx*/, /*nPosy*/, /*oDlgWizard*/, /*cLoad*/, .F., .F.)
		lRet:=.T.
		dDataDe  := MV_PAR01
		dDataAt  := MV_PAR02
		Processa( { || aJiArr := CNFMNJ(dDataDe,dDataAt) },'Aguarde','Buscando IDs Duplicados no MON_JIRA ...',.F.)
	EndIf
Return(aJiArr)


static function CNFMNJ(dDtaINI,dDtaFIM)
	Local nTOTHOR := 0
	local nQTDID   := 0
	local  aDupID := {}
	Local cQry := " SELECT Z2_WORKLOG , count(z2_WORKLOG) AS QTDID ,SUM(Z2_HORAS) AS HORAS
	cQry += " FROM  MON_JIRA AS MNJ
	cQry += " Where MNJ.D_E_L_E_T_<>'*'
	cQry += " AND Z2_DATA >= '"+dtos(dDtaINI)+"' "
	cQry += " AND Z2_DATA <= '"+dtos(dDtaFIM)+"' "
	cQry += "GROUP BY Z2_WORKLOG "
	cQry += "HAVING Count(*) > 1 "
	cQry += "ORDER BY Z2_WORKLOG "
	If Select("TMPJR") <> 0
		DBSelectArea("TMPJR")
		TMPJR->( DBCloseArea() )
	EndIf
	MemoWrite("\SQL_FUNC_THRQTM2Z.SQL",cQry)
	TCQUERY cQry NEW ALIAS "TMPJR"
	TMPJR->(DbGotop())
	if !(TMPJR->(eof()))
		do while !(TMPJR->(eof()))
			aadd(aDupID,{TMPJR->(Z2_WORKLOG),TMPJR->(HORAS),TMPJR->(QTDID)})
			nTOTHOR+=TMPJR->(HORAS)
			nQTDID+=TMPJR->(QTDID)
			TMPJR->(DbSkip())
		enddo
	endif
	TMPJR->(DBCloseArea())
return({aDupID,nTOTHOR,nQTDID})

static function MNTREC(cTxtCNF)
	Local cQry := " SELECT Z2_WORKLOG , R_E_C_N_O_ RECSZ2 , Z2_EMPRE, Z2_HORAS
	aDupID:={}
	cQry += " FROM  MON_JIRA AS MNJ
	cQry += " WHERE MNJ.D_E_L_E_T_<>'*'
	cQry += " AND Z2_WORKLOG IN ("+cTxtCNF+") "
	cQry += " ORDER BY Z2_WORKLOG "

	If Select("TMPJR") <> 0
		DBSelectArea("TMPJR")
		TMPJR->( DBCloseArea() )
	EndIf
	TCQUERY cQry NEW ALIAS "TMPJR"
	TMPJR->(DbGotop())
	if !(TMPJR->(eof()))
		cWRK:=''
		nWrk:=0
		nTot:=0
		do while !(TMPJR->(eof()))
			if cWRK <>TMPJR->(Z2_WORKLOG)
				cWRK:=TMPJR->(Z2_WORKLOG)
				nWrk:=1
			else
				nWrk ++
			endif
			aadd(aDupID,{TMPJR->(Z2_WORKLOG),alltrim(cvaltochar(TMPJR->(Z2_HORAS))),TMPJR->(Z2_EMPRE),alltrim(cvaltochar(TMPJR->(RECSZ2))),alltrim(cvaltochar(nWRK))})
			TMPJR->(DbSkip())
		enddo
	endif
	TMPJR->(DBCloseArea())
return(aDupID)




// User Function LFCNtoZ3(cAccKey,dDataWork,crole,cCliente)
// 	Local aEmps		:=U_LFBase()
// 	Local aRetEtc 	:= {}
// 	Local cGranQry	:=''
// 	Local kk 		:= 0
// 	Local nFilTam:=FWSizeFilial()
// 	Local lDtCntr := .T.
// 	Local aReturn := {}
// 	Local aBinds := {}
// 	Local aSetFields := {}
// 	Default oSay := Nil
// 	if !(Empty(cAccKey))
// 		aRetEtc:= U_JrECCtr(cAccKey)
// 		cGranQry:=''
// 		For kk := 1 to len(aEmps)
// 			cEmpCN9:=aEmps[kk]
// 			cCN9   := 'CN9' + alltrim(cEmpCN9)+'0'
// 			cCNC   := 'CNC' + alltrim(cEmpCN9)+'0'
// 			cCNB   := 'CNB' + alltrim(cEmpCN9)+'0'
// 			cCNA   := 'CNA' + alltrim(cEmpCN9)+'0'
// 			c9alias := 'CN9' + alltrim(str(val(cEmpCN9)))
// 			cCalias := 'CNC' + alltrim(str(val(cEmpCN9)))
// 			cBalias := 'CNB' + alltrim(str(val(cEmpCN9)))
// 			cAalias := 'CNA' + alltrim(str(val(cEmpCN9)))
// 			cQuery := " SELECT '"+cEmpCN9+"' AS EMPRESA,"
// 			cQuery += "	       "+c9alias+".CN9_FILIAL AS FILIAL,"
// 			cQuery += " 	   "+c9alias+".CN9_NUMERO CN9_NUMERO,"
// 			cQuery += "	       "+c9alias+".CN9_REVISA CN9_REVISA,"
// 			if lDtCntr
// 				cQuery += "	       "+c9alias+".CN9_DTINIT CN9_DTINIT,"
// 				cQuery += "	       "+c9alias+".CN9_DTFIM CN9_DTFIM,"
// 			else
// 				cQuery += "	       "+cAalias+".CNA_DTINI CN9_DTINIT,"
// 				cQuery += "	       "+cAalias+".CNA_DTFIM CN9_DTFIM,"
// 			endif
// 			cQuery += "	       "+cBalias+".CNB_ITEM CNB_ITEM,"
// 			cQuery += "	       '' AS AREACC,"
// 			cQuery += "	       "+cBalias+".CNB_NUMERO CNB_NUMERO,"
// 			cQuery += "	       "+cBalias+".CNB_LIMITE CNB_LIMITE,"
// 			cQuery += "	       "+cCalias+".CNC_LOJACL CNC_LOJACL,"
// 			cQuery += "	       CASE WHEN '"+ DTOS(dDataWork) +"' BETWEEN "+c9alias+".CN9_DTINIT AND "+c9alias+".CN9_DTFIM THEN 1 ELSE 0 END AS OUTDTCNTR"
// 			cQuery += "	  FROM " + cCN9 + " "+c9alias+" (NOLOCK),"
// 			cQuery += "		   " + cCNC + " "+cCalias+" (NOLOCK), "
// 			cQuery += "		   " + cCNB + " "+cBalias+" (NOLOCK),  "
// 			cQuery += "		   " + cCNA + " "+cAalias+" (NOLOCK) "
// 			cQuery += "	 WHERE "+c9alias+".CN9_ACNID   = '" + cAccKey + "'"
// 			cQuery += "	   AND "+c9alias+".CN9_SITUAC  = '05' " //			cQuery += "    AND '" + cDataWork + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
// 			cQuery += "	   AND "+cCalias+".CNC_FILIAL  = "+c9alias+".CN9_FILIAL"
// 			cQuery += "	   AND "+cCalias+".CNC_CLIENT  = '" + cCliente + "'"
// 			cQuery += "	   AND "+cCalias+".CNC_NUMERO  = "+c9alias+".CN9_NUMERO"
// 			cQuery += "	   AND "+cCalias+".CNC_REVISA  = "+c9alias+".CN9_REVISA"
// 			cQuery += "	   AND "+cBalias+".CNB_FILIAL  = "+c9alias+".CN9_FILIAL"
// 			cQuery += "	   AND "+cBalias+".CNB_CONTRA  = "+c9alias+".CN9_NUMERO"
// 			cQuery += "	   AND "+cBalias+".CNB_REVISA  = "+c9alias+".CN9_REVISA"
// 			cQuery += "	   AND "+cAalias+".CNA_CONTRA  = "+c9alias+".CN9_NUMERO"
// 			cQuery += "	   AND "+cAalias+".CNA_REVISA  = "+c9alias+".CN9_REVISA"
// 			cQuery += "	   AND "+cBalias+".CNB_PRODUT  = '" + cRole + "'"
// 			cQuery += "	   AND "+cCalias+".D_E_L_E_T_ <> '*'"
// 			cQuery += "	   AND "+c9alias+".D_E_L_E_T_ <> '*'"
// 			cQuery += "	   AND "+cBalias+".D_E_L_E_T_ <> '*'"
// 			if kk < len(aEmps)
// 				cQuery += "	   Union all "
// 			endif
// 			cGranQry+=cQuery
// 		next
// 		cGranQry += "	   ORDER BY CN9_NUMERO DESC, CN9_REVISA DESC"
// // Ajustes de tratamento de retorno
// 		aadd(aSetFields,{"EMPRESA","C",2,0})
// 		aadd(aSetFields,{"FILIAL","C",nFilTam,0})
// 		aadd(aSetFields,{"CN9_NUMERO",GetSx3Cache("CN9_NUMERO",'X3_TIPO'),GetSx3Cache("CN9_NUMERO",'X3_TAMANHO'),GetSx3Cache("CN9_NUMERO",'X3_DECIMAL')})
// 		aadd(aSetFields,{"CN9_REVISA",GetSx3Cache("CN9_REVISA",'X3_TIPO'),GetSx3Cache("CN9_REVISA",'X3_TAMANHO'),GetSx3Cache("CN9_REVISA",'X3_DECIMAL')})
// 		aadd(aSetFields,{"CN9_DTINIT",GetSx3Cache("CN9_DTINIT",'X3_TIPO'),GetSx3Cache("CN9_DTINIT",'X3_TAMANHO'),GetSx3Cache("CN9_DTINIT",'X3_DECIMAL')})
// 		aadd(aSetFields,{"CN9_DTFIM",GetSx3Cache("CN9_DTFIM",'X3_TIPO'),GetSx3Cache("CN9_DTFIM",'X3_TAMANHO'),GetSx3Cache("CN9_DTFIM",'X3_DECIMAL')})
// 		aadd(aSetFields,{"CNB_ITEM",GetSx3Cache("CNB_ITEM",'X3_TIPO'),GetSx3Cache("CNB_ITEM",'X3_TAMANHO'),GetSx3Cache("CNB_ITEM",'X3_DECIMAL')})
// 		aadd(aSetFields,{"AREACC","C",1,0})
// 		aadd(aSetFields,{"CNB_NUMERO",GetSx3Cache("CNB_NUMERO",'X3_TIPO'),GetSx3Cache("CNB_NUMERO",'X3_TAMANHO'),GetSx3Cache("CNB_NUMERO",'X3_DECIMAL')})
// 		aadd(aSetFields,{"CNB_LIMITE",GetSx3Cache("CNB_LIMITE",'X3_TIPO'),GetSx3Cache("CNB_LIMITE",'X3_TAMANHO'),GetSx3Cache("CNB_LIMITE",'X3_DECIMAL')})
// 		aadd(aSetFields,{"CNC_LOJACL",GetSx3Cache("CNC_LOJACL",'X3_TIPO'),GetSx3Cache("CNC_LOJACL",'X3_TAMANHO'),GetSx3Cache("CNC_LOJACL",'X3_DECIMAL')})
// 		aadd(aSetFields,{"OUTDTCNTR","L",1,0})
// 
// //	aadd(aReAcc,{cEmpCN9,cCN9Fil,cContrato,cRevisao,dStartWork,dEndWork,aRetEtc,cPlanilha,nLimite,cLojaCli,lOutDtCntr})
// 
// 		nRet := TCSqlToArr(cGranQry,@aReturn,aBinds,aSetFields)
// 		If nRet < 0
// 			MSgStop(tcsqlerror(),"Falha ao executar a Query")
// 		Else
// 			aeval(aReturn,{|X| X[8]:=aRetEtc})
// 			//VarInfo("aReturn",aReturn)
// 		Endif
// 	endif
// RETURN({aReturn,aSetFields})


// aArrRet:=U_LfSql2aR({"M2Z_MASTER","M2Z_HORAS",{"QTD_ID","N",7,0}},cQry)[1]
User Function LfSql2aR(aCampos,cQuery)
	Local aReturn 		:= {}
	Local aBinds 		:= {}
	Local aSetFields 	:= {}
	Local aRetStruc		:= {}
	Local nXX:= 0
	For nXx:= 1 to len(aCampos)
		cNomCmpTb:=''
		cNomCmpTb:=aCampos[nXx]
		if (Valtype(cNomCmpTb) $ "CD")
			if !empty(GetSx3Cache(cNomCmpTb,"X3_TITULO"))
				aadd(aSetFields,{cNomCmpTb,GetSx3Cache(cNomCmpTb,'X3_TIPO'),GetSx3Cache(cNomCmpTb,'X3_TAMANHO'),GetSx3Cache(cNomCmpTb,'X3_DECIMAL')})
			else
				aadd(aSetFields,{cNomCmpTb,'C',10,0})
			endif
		elseIF Valtype(cNomCmpTb) == 'A'
			aadd(aSetFields,{cNomCmpTb[1],cNomCmpTb[2],cNomCmpTb[3],cNomCmpTb[4]})
		endif
	NExtø
	nRet := TCSqlToArr(cQuery,@aReturn,aBinds,aSetFields,@aRetStruc)
	If nRet < 0
		MSgStop(tcsqlerror(),"Falha ao executar a Query")
	Else
		//VarInfo("aReturn",aReturn)
	Endif
Return({aReturn,aSetFields,aRetStruc})


User Function JrEcUsr(cUserId)
	Local cURLWL:=''
	Local aWkLgList:={}
	Local cProduto := ''
	local cProdu := ''
	cURLWL:=strtran(cUrl3 ,'%VARIAVELNOME%',cUserId)   // consulta do worklogid
	aWkLgList:=U_JiraRest(cURLWL)
	cProduto :=aWkLgList[1,1]
	cProdu:=cProduto
return(cProdu)


User Function LFGetAcc(cAccKey, cProduto, cRole,cCliente, cGerame,dDataWork)
	Local cQuery  := ''
	Local aReAcc  := {}
	Local aRetEtc := {}
	Local aReaGer:=getarea()
	Local cSituac		:= ''
	local kk := 0
	Local nNumCtr := 1
	Local cAliasQry	:= GetNextAlias()
	Local cContrato		:= ''
	Local cLojaCli		:= ''
	Local cRevisao		:= ''
	Local cCN9Fil 		:= '0101'
	Local cEmpCN9		:= '01'
	Local dStartWork  	:= ctod('')
	Local dEndWork    	:= ctod('')
	Local lOutDtCntr 	:= .F.
	Local cPlanilha   	:= ''
	//Local cDataWork  := dtos(dDataWork)
	Local nLimite     :=0
	Local aEmps:=U_LFBase()
	if !(Empty(cAccKey)) .and. cGerame == '1'
		aRetEtc:= U_JrECCtr(cAccKey)
		For kk := 1 to len(aEmps)
			cContrato		:= ''
			cLojaCli		:= ''
			cRevisao		:= ''
			nLimite			:= 0
			cCN9Fil 		:= ''
			cEmpCN9			:= ''
			dStartWork  	:= ctod('')
			dEndWork    	:= ctod('')
			lOutDtCntr := .F.
			cPlanilha   :=''
			cCN9   := 'CN9' + alltrim(aEmps[kk])+'0'
			cCNC   := 'CNC' + alltrim(aEmps[kk])+'0'
			cCNB   := 'CNB' + alltrim(aEmps[kk])+'0'
			cQuery := " SELECT CN9.CN9_NUMERO,"
			cQuery += "	       CN9.CN9_REVISA,"
			cQuery += "	       CN9_FILIAL,"
			cQuery += "	       CNB_ITEM,"
			cQuery += "	       CNC_LOJACL,"
			cQuery += "	       CNB_NUMERO,"
			cQuery += "	       CNB_LIMITE,"
			cQuery += "	       CN9_DTINIT,"
			cQuery += "	       CN9_DTFIM,"
			cQuery += "	       CN9_SITUAC"
			cQuery += "	  FROM " + cCN9 + " CN9 (NOLOCK) ,"
			cQuery += "		   " + cCNC + " CNC (NOLOCK), "
			cQuery += "		   " + cCNB + " CNB (NOLOCK)  "
			cQuery += "	 WHERE CN9.CN9_ACNID   = '" + alltrim(cAccKey) + "'"
			//cQuery += "	   AND CN9.CN9_SITUAC  = '05' " //			cQuery += "    AND '" + cDataWork + "' BETWEEN CN9_DTINIC AND CASE CN9_DTECOR WHEN '' THEN CN9_DTFIM ELSE CN9_DTECOR END "
			cQuery += "	   AND CN9.CN9_SITUAC  IN ('05','07','08') "
			cQuery += "	   AND CNC.CNC_FILIAL  = CN9.CN9_FILIAL"
			cQuery += "	   AND CNC.CNC_CLIENT  = '" + cCliente + "'"
			cQuery += "	   AND CNC.CNC_NUMERO  = CN9.CN9_NUMERO"
			cQuery += "	   AND CNC.CNC_REVISA  = CN9.CN9_REVISA"
			cQuery += "	   AND CNB.CNB_FILIAL  = CN9.CN9_FILIAL"
			cQuery += "	   AND CNB.CNB_CONTRA  = CN9.CN9_NUMERO"
			cQuery += "	   AND CNB.CNB_REVISA  = CN9.CN9_REVISA"
			cQuery += "	   AND CNB.CNB_PRODUT  = '" + cRole + "'"
			cQuery += "	   AND CNC.D_E_L_E_T_ <> '*'"
			cQuery += "	   AND CN9.D_E_L_E_T_ <> '*'"
			cQuery += "	   AND CNB.D_E_L_E_T_ <> '*'"
			cQuery += "	   ORDER BY CN9.CN9_NUMERO DESC, CN9.CN9_REVISA DESC"
			dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T. )
			( cAliasQry )->(DbGoTop())
			if !( cAliasQry )->(eof())
				nNumCtr:=1
				while !(( cAliasQry )->(eof()))
					if nNumCtr == 1
						cPlanilha   := ( cAliasQry )->CNB_NUMERO
						nLimite     := ( cAliasQry )->CNB_LIMITE
						cContrato	:= ( cAliasQry )->CN9_NUMERO
						cRevisao	:= ( cAliasQry )->CN9_REVISA
						cCN9Fil 	:= (cAliasQry )->CN9_Filial
						cSituac		:= (cAliasQry )->CN9_SITUAC
						cEmpCN9		:= aEmps[kk]
						dStartWork  := STOD(( cAliasQry )->CN9_DTINIT )
						dEndWork    := STOD(( cAliasQry )->CN9_DTFIM)
						cLojaCli	:= (cAliasQry )->CNC_LOJACL
						// lOutDtCntr	:= (dDataWork>dEndWork) .or. (dDataWork<dStartWork) // Assis em 261124 1826
						if empty(dEndWork)
							aRetCNA		:=U_EJ_CNA(cContrato,cRevisao)
							dStartWork	:=aRetCNA[1]
							dEndWork	:=aRetCNA[2]
						endif
						lOutDtCntr	:= (dDataWork>dEndWork) .or. (dDataWork<dStartWork)  // assis 261124 - faltava um atualiza;'ao de datas caso cn9_DTFIM estaeja vazio
					endif
					nNumCtr++
					( cAliasQry )->(dbSkip())
				EndDo
				aadd(aReAcc,{cEmpCN9,cCN9Fil,cContrato,cRevisao,dStartWork,dEndWork,aRetEtc,cPlanilha,nLimite,cLojaCli,lOutDtCntr,cSituac})
			endif
			( cAliasQry )->( dbCloseArea() )
			restarea(aReaGer)
		NExt kk
	elseif !(Empty(cAccKey)) .and. cGerame == '2'
		aRetEtc:= U_JrECCtr(cAccKey)
		aadd(aReAcc,{cEmpCN9,cCN9Fil,cContrato,cRevisao,dStartWork,dEndWork,aRetEtc,cPlanilha,nLimite,cLojaCli,lOutDtCntr,'XX'})
	endif
	restarea(aReaGer)
return(aReAcc)


user function LFBase()
	local aBase := {}
	local aAreaslv:=getarea()
	dbSelectArea( "SM0" )
	SM0->(dbGoTop())
	While !SM0->( EOF() )
		// Só adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aBase, { |x| x == SM0->M0_CODIGO } ) == 0 //		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			aAdd( aBase, SM0->M0_CODIGO )
		EndIf
		SM0->( dbSkip() )
	End
	restarea(aAreaslv)
return(aBase)

User Function JrECCtr( cAcnID)
	local aJrECC:=getarea()
	Local nX			:= 0
	Local aRet			:= {}
	Local aCampos		:= {}
	local cUnidOrc		:= ''
	aAdd(aCampos,{;
		"SZ3->Z3_CC" ,;
		"SZ3->Z3_CLVL"   ,;
		"SZ3->Z3_ITEMCT" ,;
		"SZ3->Z3_EC05DB" ,;
		"SZ3->Z3_EC06DB" ,;
		"SZ3->Z3_EC07DB" ,;
		"SZ3->Z3_EC08DB",;
		"SZ3->Z3_EC09DB" ,;
		"SZ3->Z3_CLORCD" ,;
		"SZ3->Z3_CLORCC",;
		"SZ3->Z3_OPERC",;
		"SZ3->Z3_OPERD"} )
	SZ3->(dbSetOrder(1))
	If SZ3->(dbSeek( xFilial("SZ3") + PadR( cAcnID,TamSX3("Z3_CODIGO")[1] ) ))
		cUnidOrc:=SZ3->Z3_UNIDORC
		For nX := 1 to Len( aCampos[1] )
			aAdd( aRet,&(aCampos[1,nX]) )
		Next nX
		Aadd(aRet,cUnidOrc) //unid orcamentaria
	endif
	restarea(aJrECC)
Return( aRet )



/*/{Protheus.doc} ChkJrZ2
Rotna  criada para Checar a duplicidade de ID de Worklogh na tabelas SZ2.
@type function
@version 1.0
@author Daniel Assis
@since 4/26/2024
@param cWorkLogid, character, Codigo do ID para ser Chacado.
@return array,  Retornado uma array com 3 posições.<br>Primeira é logica .T. com 0 ou 1 regtistro, pode gravar e integra, .F. tem duplicade, não pode integrar.<br>Segunda uma Array com 6 posições contendo Empresa,Filial,Contrato,Pedido e Medição.<br>Terc3eiro e Lógico se o ID é novo.
/*/
User Function ChkJrZ2(cWorkLogid)
	local aAreUPD 	:= getarea()
	Local nRecSZ2   := 0
	Local lRet 		:= .T.
	Local aEmps 	:= {}
	Local lWrkNew 	:= .F.
	Default cWorkLogid  := Nil
	nRecSZ2:= 0
	cQry := "SELECT MNJ.RECSZ2,MNJ.WORKID, MNJ.DATAWL,MNJ.FILIAL,MNJ.EMPRESA, MNJ.PEDIDO, MNJ.MEDICAO,MNJ.CONTRAT FROM ("
	cQry += "SELECT R_E_C_N_O_ RECSZ2,SZ21.Z2_WORKLOG WORKID, SZ21.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'01' EMPRESA, SZ21.Z2_PEDIDO PEDIDO, SZ21.Z2_MEDICAO MEDICAO,SZ21.Z2_CONTRAT CONTRAT "
	cQry += "FROM  SZ2010 SZ21 (NOLOCK) "
	cQry += " WHERE SZ21.Z2_WORKLOG = '"+cWorklogId+"' AND SZ21.D_E_L_E_T_<>'*'"
	cQry += "Union "
	cQry += "SELECT R_E_C_N_O_ RECSZ2,SZ22.Z2_WORKLOG WORKID, SZ22.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'02' EMPRESA, SZ22.Z2_PEDIDO PEDIDO, SZ22.Z2_MEDICAO MEDICAO,SZ22.Z2_CONTRAT CONTRAT  "
	cQry += "FROM  SZ2020 SZ22 (NOLOCK) "
	cQry += " WHERE SZ22.Z2_WORKLOG = '"+cWorklogId+"' AND SZ22.D_E_L_E_T_<>'*'"
	cQry += "Union "
	cQry += "SELECT R_E_C_N_O_ RECSZ2,SZ23.Z2_WORKLOG WORKID, SZ23.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'03' EMPRESA, SZ23.Z2_PEDIDO PEDIDO, SZ23.Z2_MEDICAO MEDICAO,SZ23.Z2_CONTRAT CONTRAT  "
	cQry += "FROM  SZ2030 SZ23 (NOLOCK) "
	cQry += " WHERE SZ23.Z2_WORKLOG = '"+cWorklogId+"' AND SZ23.D_E_L_E_T_<>'*'"
	cQry += "Union "
	cQry += "SELECT R_E_C_N_O_ RECSZ2,SZ25.Z2_WORKLOG WORKID, SZ25.Z2_DATA DATAWL,Z2_FILIAL FILIAL,'05' EMPRESA, SZ25.Z2_PEDIDO PEDIDO, SZ25.Z2_MEDICAO MEDICAO,SZ25.Z2_CONTRAT CONTRAT  "
	cQry += "FROM  SZ2050 SZ25 (NOLOCK) "
	cQry += " WHERE SZ25.Z2_WORKLOG = '"+cWorklogId+"' AND SZ25.D_E_L_E_T_<>'*'"
	cQry += ") AS MNJ ORDER BY MNJ.DATAWL "
	If Select("TMPJZ2") <> 0
		DBSelectArea("TMPJZ2")
		TMPJZ2->( DBCloseArea() )
	EndIf
	dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQry),'TMPJZ2',.F.,.T. )
	dbSelectArea("TMPJZ2")
	//  Colocar Rotina para verificar se o ID existe em mais de uma BASE (Duplicidade)
	TMPJZ2->(Dbgotop())
	nRecSZ2		:= TMPJZ2->RECSZ2
	lWrkNew:= (nRecSZ2 == 0)
	Do While !(TMPJZ2->(eof()))
		nRecSZ2		:= TMPJZ2->RECSZ2
		cPedido 	:= TMPJZ2->PEDIDO
		cMedicao	:= TMPJZ2->MEDICAO
		cEmpresa 	:= TMPJZ2->EMPRESA
		c_Brach 	:= TMPJZ2->FILIAL
		cContrato	:= TMPJZ2->CONTRAT
		aadd(aEmps,{cEmpresa,c_Brach,cContrato,cPedido,cMedicao,nRecSZ2})
		TMPJZ2->(DbSkip())
	enddo
	lRet := (len(aEmps) <= 1)
	TMPJZ2->( dbCloseArea() )
	restarea(aAreUPD)
return({lRet,aEmps,lWrkNew})

User Function Chk2MNJ(cWorkLogid)
	local aAreUPD 	:= getarea()
	Local lRet 		:= .T.
	Local aEmps 	:= {}
	Local cQryLst := ''
	lM2Z := ((FWIsInCallStack("U_LFJIRM2Z")) .or. (FWIsInCallStack("U_GTJRDACC")))
	cQryLst := "SELECT  MONJ.R_E_C_N_O_ RECSZ2,MONJ.M2Z_IDWORK WORKID, MONJ.M2Z_DATA DATAWL,MONJ.M2Z_FILIAL FILIAL,MONJ.M2Z_EMPRE EMPRESA, MONJ.M2Z_PEDIDO PEDIDO, MONJ.M2Z_MEDICA MEDICAO,MONJ.M2Z_CONTRA CONTRAT,MONJ.M2Z_INTEGR INTEGRA FROM M2Z010 MONJ "
	cQryLst += " WHERE MONJ.D_E_L_E_T_<>'*' AND MONJ.M2Z_IDWORK =  '"+cWorklogId+"' "
	aArRtSql:={	{"RECSZ2","N",10,0},	"M2Z_IDWORK",	"M2Z_DATA",	"M2Z_FILIAL","M2Z_EMPRE","M2Z_PEDIDO","M2Z_MEDICA","M2Z_CONTRA","M2Z_INTEGR"}
	if len(aEmps :=U_LfSql2aR(aArRtSql,cQryLst)[1]) == 0
		If Select("TMPMNJ") <> 0
			DBSelectArea("TMPMNJ")
			TMPMNJ->( DBCloseArea() )
		EndIf
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQryLst),'TMPMNJ',.F.,.T. )
		dbSelectArea("TMPMNJ")
		//  Colocar Rotina para verificar se o ID existe em mais de uma BASE (Duplicidade)
		TMPMNJ->(Dbgotop())
		Do While !(TMPMNJ->(eof()))
			nRecSZ2		:= TMPMNJ->RECSZ2
			cPedido 	:= TMPMNJ->PEDIDO
			cMedicao	:= TMPMNJ->MEDICAO
			cEmpresa 	:= TMPMNJ->EMPRESA
			c_Brach 	:= TMPMNJ->FILIAL
			cContrato	:= TMPMNJ->CONTRAT
			cIntegra	:= TMPMNJ->INTEGRA
			aadd(aEmps,{cEmpresa,c_Brach,cContrato,cPedido,cMedicao,nRecSZ2,cIntegra})
			TMPMNJ->(DbSkip())
		enddo
		TMPMNJ->( dbCloseArea() )
	endif
	lRet := (len(aEmps) <= 1)
	restarea(aAreUPD)
return({lRet,aEmps})


/*/{Protheus.doc} UptDel
Func;'ao para executar a Exclus'ao do ID Jira nas tabelas envolvidas de acordo com as permissoes
@type function
@version 1.0
@author Daniel Assis
@since 6/20/2024
@param cWorklogId, character, Worklog ID 
@param lSz2, logical, Se deve excluir na tabela SZ2 tambem
@param lM2z, logical, Se deve excluir na tabela M2Z tambem
@param nREcno, numeric, Recno da M2Z para excluir, USAR SOMENTE QUANDO EXCLUIDO NO JIRA.
@param cListaSem, character, Descricao do Problema, inibidor de integração com o Protheus(SZ2)
@return variant, Nada
/*/
User Function UptDel(cWorklogId,lSz2,lM2z,nREcno,cListaSem)
	Local lTemPV	:= .F.
	Local lTemMD	:= .F.
	Local aRetUpWl:={}
	Local cStatus := ''
	Local nRecSZ2 := 0
	local cEmpresa	:=''
	local c_Brach	:=''
	Local lTemMsg   := .F.
	Default lSz2	:= .T.
	Default lM2z	:= ((FWIsInCallStack("U_VERIDDEL")) .or. (FWIsInCallStack("U_SCHDM2Z")))
	//((FWIsInCallStack("U_LFJIRM2Z")) .or. (FWIsInCallStack("U_GTJRDACC")) .or. (FWIsInCallStack("U_VERIDDEL")) .or. (FWIsInCallStack("U_SCHDM2Z")) )
	deFault nREcno  := 0
	default cListaSem := Nil
	//lM2Z := ((FWIsInCallStack("U_LFJIRM2Z")) .or. (FWIsInCallStack("U_GTJRDACC")) .or. (FWIsInCallStack("U_VERIDDEL")) .or. (FWIsInCallStack("U_SCHDM2Z")))
	lM2Z := ((FWIsInCallStack("U_VERIDDEL")) .or. (FWIsInCallStack("U_SCHDM2Z")))
	lTemMsg:= !(cListaSem == Nil)
	aRetUpWl := U_JrZ2ID(cWorkLogid)  // aRetUpWl:={cRegAtu,cEmpresa,cPedido,cMedicao,dDataZ2,c_Brach,nRecSZ2}
	cStatus	:=aRetUpWl[1]
	nRecSZ2	:=aRetUpWl[7]
	cEmpresa:=aRetUpWl[2]
	c_Brach	:=aRetUpWl[6]
	if len(aRetUpWl) > 1
		lTemPV   	:=!(Empty(aRetUpWl[3]))
		lTemMD   	:=!(Empty(aRetUpWl[4]))
	endif
	lPodeDel:=(!(lTemMD)  .and. !(lTemPV))
	if lTemMsg .and. !(Empty(cListaSem))
		cMesTXT:=cListaSem
	else
		cMesTXT:='<ID.DEL>'+iif(lTemMD,"<Medição("+aRetUpWl[4]+")> ",' ')+iif(lTemPV,"<P.V.("+aRetUpWl[3]+")> "," ")
	endif
	if lM2z
		M2Z->(DbSetorder(1))
		if (M2Z->(DbSeek(cWorklogId)))
			if RecLock("M2Z",.F.)
				// M2Z->M2Z_INTEGR := cStatus
				M2Z->M2Z_PROBLE := cMesTXT
				if lPodeDel
					M2Z->(DbDelete())
				endif
				M2Z->(MSUNLOCK())
			endif
		endif
	endif
	if nRecSZ2>0
		if lPodeDel
			if lSz2
				if (lExcluiu:=U_JrZ2Del(cWorklogId,cEmpresa,c_Brach))
					M2Z->(DbSetorder(1))
					if (M2Z->(DbSeek(cWorklogId)))
						if RecLock("M2Z",.F.)
							M2Z->M2Z_INTEGR	:= 'NAO'
						endif
						M2Z->(MSUNLOCK())
					endif
				endif
			endif
		endif
	endif
return

User Function JrZ2Del(cWorklogID,_cEmpresa,_c_Brach)
	Local aGetAR    := {}
	Local cBKEMP := ''
	Local cBKFIL := ''
	lUsarRPC:=iif(lUsarRpc == Nil, U_JrIsRPC(_cEmpresa),lUsarRPC)
	if lUsarRPC   // Funcção está no fomte JiraxFunc.prw
		if !(valtype(cEmpAnt) == Nil)
			cBKEMP := cEmpAnt
			cBKFIL := cFilAnt
		endif
		RpcClearEnv()
		RPCSetType(3)
		RpcSetEnv( _cEmpresa,_c_Brach)
	else
		aGetAR:=getarea()
	endif
	SZ2->(DbSetOrder(1))
	SZ2->(DbGotop())
	If  SZ2->(dbSeek( xFilial("SZ2") + PadR( cWorklogID,TamSX3("Z2_WORKLOG")[1] ) ))
		nRecSZ2:= SZ2->(Recno())
		SZ2->(RecLock("SZ2",.F.))
		SZ2->(DbDelete())
		SZ2->(MSUNLOCK())
	endif
	if lUsarRPC
		RpcClearEnv()
		if !(cBKEMP == '')
			RpcSetEnv(cBKEMP,cBKFIL)
		endif
	else
		Restarea(aGetAR)
	endif
Return

User Function JrZ2ID(cWorkLogid)
	local aAreUPD 		:= getarea()
	local cEmpresa		:= '01'
	local c_Brach   	:= '0101'
	Local cPedido 		:= ''
	Local cMedicao		:= ''
	Local nRecSZ2       := 0
	local aRetUpWl 		:= {'NAO','','','',ctod(''),'',0}
	Local lTemPV   		:= .F.
	Local lTemMD   		:= .F.
	local dDataZ2  		:= ctod('')
	Private nTamM2X		:= TamSX3("M2Z_IDWORK")[1]
	Default cWorkLogid  := ''
	nRecSZ2:= 0

	cQry := "SELECT 'SIM' REGATU, '01' EMPRESA, SZ21.Z2_PEDIDO PEDIDO, SZ21.Z2_MEDICAO MEDICAO, SZ21.Z2_DATA DATAWL, Z2_FILIAL FILIAL,R_E_C_N_O_ RECSZ2 "
	cQry += "FROM  SZ2010 SZ21 (NOLOCK) "
	cQry += " WHERE SZ21.Z2_WORKLOG = '"+cWorklogId+"' AND SZ21.D_E_L_E_T_<>'*'"
	cQry += "Union "
	cQry += "SELECT 'SIM' REGATU, '02' EMPRESA, SZ22.Z2_PEDIDO PEDIDO, SZ22.Z2_MEDICAO MEDICAO, SZ22.Z2_DATA DATAWL, Z2_FILIAL FILIAL,R_E_C_N_O_ RECSZ2 "
	cQry += "FROM  SZ2020 SZ22 (NOLOCK) "
	cQry += " WHERE SZ22.Z2_WORKLOG = '"+cWorklogId+"' AND SZ22.D_E_L_E_T_<>'*'"
	cQry += "Union "
	cQry += "SELECT 'SIM' REGATU,'03' EMPRESA, SZ23.Z2_PEDIDO PEDIDO, SZ23.Z2_MEDICAO MEDICAO, SZ23.Z2_DATA DATAWL, Z2_FILIAL FILIAL, R_E_C_N_O_ RECSZ2  "
	cQry += "FROM  SZ2030 SZ23 (NOLOCK) "
	cQry += " WHERE SZ23.Z2_WORKLOG = '"+cWorklogId+"' AND SZ23.D_E_L_E_T_<>'*'"
	cQry += "Union "
	cQry += "SELECT 'SIM' REGATU,'05' EMPRESA, SZ25.Z2_PEDIDO PEDIDO, SZ25.Z2_MEDICAO MEDICAO, SZ25.Z2_DATA DATAWL, Z2_FILIAL FILIAL, R_E_C_N_O_ RECSZ2  "
	cQry += "FROM  SZ2050 SZ25 (NOLOCK) "
	cQry += " WHERE SZ25.Z2_WORKLOG = '"+cWorklogId+"' AND SZ25.D_E_L_E_T_<>'*'"

	cWorkLogid  := PADR(cWorkLogid,nTamM2X)

	aArRtSql:={	{"REGATU","C",3,0},	{"EMPRESA","C",2,0},	"Z2_PEDIDO",	"Z2_MEDICAO","Z2_DATA","Z2_FILIAL",{"RECSZ2","N",10,0}}
	if len(aArrRet:=U_LfSql2aR(aArRtSql,cQry)[1]) > 0
		aRetUpWl:=aArrRet[1]
	else
		If Select("TMP") <> 0
			DBSelectArea("TMP")
			TMP->( DBCloseArea() )
		EndIf
		dbUseArea( .T.,"TOPCONN",TcGenQry(,,cQry),'TMP',.F.,.T. )
		dbSelectArea("TMP")
		TMP->(DBGotop())
		//  Colocar Rotina para verificar se o ID existe em mais de uma BASE (Duplicidade)
		nRecSZ2		:= TMP->RECSZ2
		if nRecSZ2 <= 0
			cRegAtu 	:="NAO"
			cEmpresa	:= '01'
			c_Brach 	:= '0101'
			cPedido 	:= ''
			cMedicao	:= ''
			lTemPV   	:= .F.
			lTemMD   	:= .F.
		else
			cRegAtu 	:= "SIM"
			cEmpresa 	:= TMP->EMPRESA
			c_Brach 	:= TMP->FILIAL
			cPedido 	:= TMP->PEDIDO
			cMedicao	:= TMP->MEDICAO
			dDataZ2     := STOD(TMP->DATAWL)
			lTemPV   	:=!(Empty(cPedido))
			lTemMD   	:=!(Empty(cMedicao))
		endif
		aRetUpWl:={cRegAtu,cEmpresa,cPedido,cMedicao,dDataZ2,c_Brach,nRecSZ2}
		TMP->( dbCloseArea() )
	endif
	dbSelectArea("M2Z")
	M2Z->(DbSetOrder(1))
	if (M2Z->(DbSeek(cWorklogId)))
		if M2Z->(RecLock("M2Z",.F.))
			M2Z->M2Z_INTEGR	:= aRetUpWl[1]
			M2Z->(MsunLock())
		endif
	endif
	restarea(aAreUPD)
return(aRetUpWl)



User Function ECO11(paramixb)
	Local 	LL			:= 0
	Local 	aGetAR		:= {}
	Local 	cBKEMP		:= ''
	Local 	cBKFIL		:= ''
	//Local   lM2Z := ((FindFunction("U_LFJIRM2Z")) .or. (FindFunction("U_GTJRDACC")))
	Private _cEmpresa	:= paramixb[1] // Usar o paramixb
	Private _aEMPZ2		:= paramixb[2]
	Private _c_Brach	:= paramixb[3]
	Private _lDelete	:= .F.
	Private cMsgFinal	:=''
	Private aRet		:= {}
	Private aErro		:= {}
	Private aQuery		:= {}
	Private lOK			:= .T.
	Private cMsg		:= ""
	Private cZ2Fil		:= ""
	Private cQuery		:= ""
	Private cAliasQry	:= ''
	Private cQuery2		:= ""
	Private cAliasCNB	:= ''
	Private cProduto	:= ""
	Private cRole		:= ""
	Private cData		:= ""
	Private cCliente	:= ""
	Private cLoja		:= "01"
	Private cUsuario	:= ""
	Private cDataEnv	:= ""
	Private cContrato	:= ""
	Private cRevisao	:= ""
	Private cPlanilha	:= ""
	Private cAcnID		:= ""
	Private cCC			:= ""
	Private dStartWork	:=CTOD("")
	Private dEndWork	:= CTOD("")
	Private cClasse		:= ""
	Private cItem		:= ""
	Private cEC05		:= ""
	Private cEC06		:= ""
	Private cEC07		:= ""
	Private cEC08		:= ""
	Private cEC09		:= ""
	Private cWorklogID	:= ""
	Private cOnCall		:= ""
	Private cGeraMe		:= ""
	Private cCatCode	:= ""
	Private cDataWork	:= ""
	Private cErro		:= ""
	Private cItemPl		:= ""
	Private cDtIni		:= ""
	Private cDtFim		:= ""
	Private cProMed		:= ""
	Private lMedido		:= .T.
	Private lGrava		:= .T.
	Private cError		:= ''
	Private nACCOUNT	:= 0
	Private nCLIENTE	:= 0
	Private nDATA		:= 0
	Private nONCALL		:= 0
	Private nROLE		:= 0
	Private nUSERID		:= 0
	Private nWORKLOG	:= 0
	Private nHORAS		:= 0
	Private nGERAME		:= 0
	Private nCATCODE	:= 0
	Private nPRODUTO	:= 0
	Private nDTENV		:= 0
	Private nACCMASTER	:= 0
	Private nPRODMED	:= 0
	Private nPLANIZ2	:= 0
	Private lInterno	:=.F.
	Private nLimite		:=0
	Private lOkDel		:= .F.
	if len(paramixb)>3
		_lDelete	:= .T.
	endif
	lUsarRPC:=iif(lUsarRpc == Nil, U_JrIsRPC(_cEmpresa),lUsarRPC)
	if lUsarRPC   // Funcção está no fomte JiraxFunc.prw
		RpcClearEnv()
		RPCSetType(3)
		RpcSetEnv( _cEmpresa,_c_Brach)
	else
		aGetAR:=getarea()
	endif
	if !(_lDelete)
		For LL:=1  to len( _aEmpZ2 )
			_aCmpZ2   := _aEmpZ2[LL]
			if nACCOUNT = 0
				nACCOUNT := aScan(_aCmpZ2,{|x| x[1] == "Z2_EC10"})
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
				nACCMASTER := aScan(_aCmpZ2,{|x| x[1] == "Z2_MASTER"})
				nPRODMED	:= aScan(_aCmpZ2,{|x| x[1] == "Z2_PROMED"})
				nPLANIZ2     :=  aScan(_aCmpZ2,{|x| x[1] == "Z2_PLANILH"})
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
			cUsuario	:= AllTrim(  _aCmpZ2[nUSERID,2] )
			cDataEnv	:= dtos(_aCmpZ2[nDTENV,2])
			cProduto	:= AllTrim(  _aCmpZ2[nPRODUTO,2] )
			cRole		:= Iif( !Empty( _aCmpZ2[nROLE,2]),AllTrim(  _aCmpZ2[nROLE,2] ),"NONE" )
			cAcnID		:= AllTrim(  _aCmpZ2[nACCOUNT,2] )
			cCliente	:= AllTrim(  _aCmpZ2[nCLIENTE,2] )
			cWorklogID	:= AllTrim(  _aCmpZ2[nWORKLOG,2] )
			nNHoras		:= _aCmpZ2[nHORAS,2]
			cDataWork	:= dtos(_aCmpZ2[nDATA,2])
			// cAcnIDOri	:= AllTrim(  _aCmpZ2[nACCOUNT,2] )
			cAcntMstr	:= AllTrim(  _aCmpZ2[nACCMASTER,2] )
			cProMEd:= _aCmpZ2[nPRODMED,2]
			cPlanilha   := _aCmpZ2[nPLANIZ2,2]
			cOnCall:=_aCmpZ2[nONCALL,2]
			cGeraMe:=_aCmpZ2[nGERAME,2]
			cCatCode:=alltrim(_aCmpZ2[nCATCODE,2])
			dbSelectArea("SZ2")
			dbSetOrder(1) // Z2_FILIAL + Z2_WORKLOG
			lGrava:=!(dbSeek( xFilial("SZ2") + PadR( cWorklogID,TamSX3("Z2_WORKLOG")[1] ) ))
			lMedido := .F.
			if !(lGrava)
				lMedido:= !(Empty( SZ2->Z2_MEDICAO ))
			EndIf
			If !lMedido
				REGSZ2(lGrava,_aCmpZ2)
				cMessage:= IIF(lGrava,"Inclusao","Alteracao")+" ID: "+cWorklogID+" com sucesso. Empresa(" + cEmpAnt + ")."
			Else
				cMessage:= "Update Negado, ID: "+cWorklogID+" já medido em Contrato."
				cMsgFinal := cMessage
			EndIf
			CONOUT('## LFJIRM2Z ## INTEGRACAO M2Z->SZ2 : '+ cMessage)
		Next
	else
		For LL:=1  to len( _aEmpZ2 )
			_aCmpZ2   := _aEmpZ2[LL]
			if nWORKLOG = 0
				nWORKLOG := aScan(_aCmpZ2,{|x| x[1] == "Z2_WORKLOG"})
			endif
			cWorklogID	:= AllTrim(  _aCmpZ2[nWORKLOG,2] )
			dbSelectArea("SZ2")
			dbSetOrder(1)
			if SZ2->(dbSeek( xFilial("SZ2") + PadR( cWorklogID,TamSX3("Z2_WORKLOG")[1] ) ))
				lMedido:= !(Empty( SZ2->Z2_MEDICAO ))
				If !lMedido
					cMessage:="Tentativa de Exclusão Id " + cWorklogID
					if (lOkDel:=DELSZ2(cWorklogID))
						cMessage+= ", Finalizado com sucesso. Empresa(" + cEmpAnt + ")."
					else
						cMessage+= ", Não Foi possivel Excluir. Empresa(" + cEmpAnt + ")."
					endif
				Else
					cMessage:= "Exclusão Negado, ID: "+cWorklogID+" já medido em Contrato.Empresa(" + cEmpAnt + ")."
				EndIf
			else
				cMessage:= "Exclusão Negado, ID: "+cWorklogID+", Inexistente na SZ2. Empresa(" + cEmpAnt + ")."
			endif
			cMsgFinal := cMessage
			CONOUT('## LFJIRM2Z ## EXCLUSAO M2Z->SZ2 : '+ cMessage)
		Next
	endif
	if lUsarRPC
		RpcClearEnv()
		if !(cBKEMP == '')
			RpcSetEnv(cBKEMP,cBKFIL)
		endif
	else
		Restarea(aGetAR)
	endif
Return(cMsgFinal)




User Function LfIdDel(dDataIni,cHoraIni,oSay,cWLogId)
	Local cWkLgList:=''
	Local nTamJson := 0
	Local ixi			:=1
	Local cWorklogId	:=''
	Default oSay		:= Nil
	Default cWLogId		:= ''
	default dDataIni := date()-1
	default cHoraIni := "00:00:01"
	private cListaSem := ''
	Private loSay := !(oSay == Nil)
	if dDataIni == ctod('')
		dDataIni := date()-1
	endif
	cWLogId:=alltrim(cWLogId)
	lPage:=  .F.
	lPrima:= .T.
	nPagWL := 0
	cWkLgList:=GtIddel(dDataIni,cHoraIni,cUrl7,Nil)
	oWLJson := JsonObject():New()
	oWLJson:FromJson(cWkLgList)
	do while !(lPage)
		nPagWL++
		if !(lPrima) .and. !(lPage)
			cWkLgList:=GtIddel(dDataIni,cHoraIni,cUrl7,cUrlUpt)
			oWLJson := JsonObject():New()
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
			for ixi := 1 to nTamJson
				oArrWL:=aWLPart[ixi]
				cWorklogId:=alltrim(cvaltochar(iif(oArrWL:HasProperty("worklogId"),oArrWL['worklogId'],'0')))
				if 	len(cWLogId) > 0
					if alltrim(cWorklogId) <> cWLogId
						loop
					endif
				endif
				// cWorklogId:=cValtoChar(iif(Valtype(oArrWL['worklogId'])<>'U',oArrWL['worklogId'],'0'))
				nSec := val(left(alltrim(cValtoChar(iif(Valtype(oArrWL['updatedTime'])<>'U',oArrWL['updatedTime'],0))),10))
				dWorklogId:= CToD("01/01/1970") +  Int(nSec/86400) // Retorna a data
				if mod(ixi,5) == 0
					if loSay
						if !(isblind())
							oSay:SetText("("+dtoc(dWorklogId)+")  ID  " + cValToChar(cWorklogId) + " ("+cValToChar(IXI) +" de " + cValToChar(nTamJson) + ")  Pagina Json -> " + alltrim(cvaltochar(nPagWL))) // ALTERA O TEXTO CORRETO
							ProcessMessages() // FORÇA O DESCONGELAMENTO DO SMARTCLIENT
						endif
					endif
				endif
				if cWorklogId ==  '0'
					loop
				endif
				U_UptDel(cWorklogId,.T.,.T.)
			Next
		ENDIF
		FreeObj(oWLJson)
	enddo
Return

static function GtIddel(dData,cHora,cCUrl7,cUrlNxt)
	Local cWkLgList 	:= Nil
	local aArrRet 	:= Nil
	Local cUrlKey   := ''
	local cMilSeg	:= ''
	Default dData 	:= (date()-1)
	default cHora 	:= '01:00:00'
	default cUrlNxt := ''
	default cCUrl7   := cUrl7
	if len(cUrlNxt) >0
		cUrlKey   		:= cUrlNxt
	else
		cMilSeg			:= U_JUnixT(dData,cHora)
		cUrlKey   		:= cCUrl7+cMilSeg
	endif
	aArrRet		:= U_JiraRest(cUrlKey)
	cWkLgList	:= aArrRet[1,1]
Return(cWkLgList)

/*/{Protheus.doc} JUnixT
Função retorna a hora em Timestamp Unix , caso esteja sem parametros retorno data atual e uma (1) hora a menos 
@type function
@version 1.0
@author Daniel Assis
@since 2/27/2024
@param dData, date, data que será convertida em Timestamp Unix
@param cHorIni, character, Hora que será convertida em Timestamp Unix
@return variant, Data+Hora em Timestamp Unix
/*/
User function JUnixT(dData,cHorIni)
	Local xdec := 0
	Local xHora := ''
	Local cMlSeg := ''
	Default dData 	:= date()
	Default cHorIni := ''
	cHorIni:= iif(cHorIni == '',SubHoras(time(),'01:00:00'),SubHoras(cHorIni,'00:00:01'))
	xHora:=cHorIni
	xdec:=((xhora-int(xHora))*100)
	xHora:=strzero(int(xHora),2)+":"+strzero(xdec,2)+":00"
	cMlSeg:=FWTimeStamp(4,dData,xHora)+'000'
return(cMlSeg)


User Function M2ZLOG(cWorkLogId,cUsuario)
	Private oDlgPgt
	Private oListBox1
	Private aListBox1 := {}
	Private o
	Private x
	Private y
	aListBox1 := M2ZGetLog(cWorkLogId)
	if len(aListBox1) > 0
		DEFINE MSDIALOG oDlgPgt TITLE "Log WorkLogID("+cWorkLogId+") User: "+cUsuario FROM C(327),C(448) TO C(556),C(945) PIXEL
		@ C(005),C(005) ListBox oListBox1 Fields HEADER "ID","Update","Hora","User.Upd","Alteração" Size C(290),C(115) Of oDlgPgt Pixel ColSizes 20,10,10,40
		oListBox1:SetArray( aListBox1 )
		oListBox1:bLine := { || { aListBox1[ oListBox1:nAT, 01 ], aListBox1[ oListBox1:nAT, 02 ], aListBox1[ oListBox1:nAT, 03 ], aListBox1[ oListBox1:nAT, 04 ], aListBox1[ oListBox1:nAT, 05 ] } }
		oListBox1:bLDbLClick := { || MostraDif(aListBox1[oListBox1:nAT,06],aListBox1[oListBox1:nAT,07]) }
		ACTIVATE MSDIALOG oDlgPgt CENTERED
	endif
Return

Static Function MnuPog(o,x,y)
	Local oMenuItem := {}
	Local oJIDWRK 	:= 	aListBox1[oListBox1:nAT][6]
	Local oJIDUPT 	:= 	aListBox1[oListBox1:nAT][7]
	Local oMenu 	:= Nil
	MENU oMenu POPUP
	aAdd( oMenuItem, MenuAddItem('Mostrar Registros' ,,, .T.,,,, oMenu,{ || MostraDif(oJIDWRK, oJIDUPT) },,,,,{|| .T.} ) )
	ENDMENU
	oMenu:Activate(x, y - 180, o)
Return( Nil )

Static Function MostraDif(oJIDWRK, oJIDUPT)
	local oViewJsn := LfViewJsn():New()
	Local cRet As Character
	Local lRet As Logical
	lRet := !(framework.types.json.Compare(oJIDWRK, oJIDUPT, @cRet))
	oViewJsn:Show2Dlg(oJIDWRK, oJIDUPT,cRet)
return

Return


static function M2ZGetLog(cWorkLogId)
	Local aArGete:= FwGetArea()
	Local aArrRet := {}
	Local cWrkID 	:= PadR( cWorklogID,TamSX3("M2Z_IDWORK")[1] )
	// Local aArrWRK 	:= {}
	// Local aArrUpd 	:= {}
	Local aRetCmp	:= {}
	Local bObject 	:= {|| JsonObject():New()}
	Local oJIDWRK 	:= Nil
	Local oJIDUPT 	:= Nil
	Local cTxtDif	:= ''
	M2Z->(DbSetorder(1))
	if (M2Z->(DbSeek(cWrkID)))
		cJsonIni:=U_cleanJsn(M2Z->M2Z_JSON)
		oJIDWRK	:= eVAL(bObject)
		oJIDWRK:FromJson(cJsonIni)
		// aArrWRK:=MntLstJ(oJIDWRK,@aArrWRK)
		M2X->(DbSetOrder(1))
		M2X->(DbSeek(cWrkID))
		Do while !(M2X->(eof())) .and.  M2X->M2X_IDWORK == cWrkID
			cJsonTmp:=U_cleanJsn(M2X->M2X_JSON)
			cUsrUpt := alltrim(M2X->M2X_USRUPD)
			aRetHr:= U_LFDHUnx(M2X->M2X_UPDATE)
			oJIDUPT	:= Nil
			oJIDUPT	:= eVAL(bObject)
			oJIDUPT:FromJson(cJsonTmp)
			cTxtDif:=''
			aRetCmp:=JsnCompare(oJIDWRK,oJIDUPT,@cTxtDif,cWrkID)
			if aRetCmp[1]
				aadd(aArrRet,{cWrkID,dtoc(aRetHr[1]),aRetHr[2],cUsrUpt,cTxtDif,oJIDWRK,oJIDUPT})
			endif
			FreeObj(oJIDUPT)
			M2X->(DbSkip())
		Enddo
		FreeObj(oJiDWRK)
	endif
	FwRestarea(aArGete)
return(aArrRet)



Static Function MntLstJ(oJsonLF,aArrCmp)
	Local xValue := ''
	Local nI := 0
	Local nZ := 0
	Local aNames := {}
	IF valtype(oJsonLF) == 'A'
		For nZ := 1 to len(oJsonLF)
			xValue := oJsonLF[nZ]
			lIsJson := ( valtype(xValue) = 'J' )
			lIsArray := ( valtype(xValue) = 'A' )
			If  valtype(xValue) == 'A'
				mntjsn(xValue,@aArrCmp)
			ElseIf  valtype(xValue) == 'J'
				mntjsn(xValue,@aArrCmp)
			ElseIf valtype(xValue) != 'U'
				cItem := alltrim(cvaltochar(xValue))
			Endif
		Next
	ElseIf valtype(oJsonLF) == 'J'
		aNames := oJsonLF:GetNames()
		For nI := 1 to len(aNames)
			xValue := oJsonLF[aNames[nI]]
			cNome := alltrim(aNames[nI])
			lIsJson := ( valtype(xValue) = 'J' )
			if valtype(xValue) == 'A'
				mntjsn(xValue,@aArrCmp)
			elseif valtype(xValue) == 'J'
				mntjsn(xValue,@aArrCmp)
			ElseIf valtype(xValue) != 'U'
				aadd(aArrCmp,{cNome,xValue})
			Endif
		Next
	else
		// aadd(aArrCmp,{'','')
	Endif
return(aArrCmp)


static Function JsnCompare(oJson1,oJson2,cTxtDif,cWrkID)
	Local lRet As Logical
	Local cRet As Character

	Default cTxtDif := ''
	Default cWrkID := ''
	lRet := !(framework.types.json.Compare(oJson1, oJson2, @cRet))
	If lRet
		cTxtDif:=iif(!Empty(cWrkID),"Id: "+ cWrkID,'')+cRet
		ConOut(cTxtDif) // Resultado: array[2]=> Item at position 2 of aArray1 not found in aArray2.
	EndIf
Return({lRet,cTxtDif})


// Caso alguns parâmetros para a função não seja passada será considerado DEFAULT as seguintes abaixo:
// DEFAULT bOk   := {|| (.T.)}
// DEFAULT aButtons := {}
// DEFAULT lCentered := .T.
// DEFAULT nPosX  := 0
// DEFAULT nPosY  := 0
// DEFAULT cLoad     := ProcName(1)
// DEFAULT lCanSave := .T.
// DEFAULT lUserSave := .F.
// Tipo 2 -> Combo
//           [2]-Descricao
//           [3]-Numerico contendo a opcao inicial do combo
//           [6]-Validacao
//           [7]-Flag .T./.F. Parametro Obrigatorio ?
// Cuidado, há um problema nesta opção quando selecionado a 1ª opção.
// Parametros da função Parambox()
// -------------------------------
// 1 - < aParametros > - Vetor com as configurações
// 2 - < cTitle >      - Título da janela
// 3 - < aRet >        - Vetor passador por referencia que contém o retorno dos parâmetros
// 4 - < bOk >         - Code block para validar o botão Ok
// 5 - < aButtons >    - Vetor com mais botões além dos botões de Ok e Cancel
// 6 - < lCentered >   - Centralizar a janela
// 7 - < nPosX >       - Se não centralizar janela coordenada X para início
// 8 - < nPosY >       - Se não centralizar janela coordenada Y para início
// 9 - < oDlgWizard >  - Utiliza o objeto da janela ativa
//10 - < cLoad >       - Nome do perfil se caso for carregar
//11 - < lCanSave >    - Salvar os dados informados nos parâmetros por perfil
//12 - < lUserSave >   - Configuração por usuário


User Function JiraUSer(cUser)
	Local cJirUsr:=Nil
	Local cUsrNam:=Nil
	Local cVarUSer := alltrim(cUser)
	Local lRet := .T.
	if !(Empty(cVarUSer))
		lRet := .F.
		if "JIRAUSER"$cVarUSer
			cJirUsr:=cVarUSer
		else
			cUsrNam:=cVarUSer
		endif
		if !(lRet:= !((cUIdAudit :=lfGetUser(cJirUsr,cUsrNam)) == 'NULO' ))

		endif
	endif
return(lRet)


Static Function lfGetUser(cJirUsr,cUsrNam)
	Local cUrlKey   := ''
	Local cName 	:= ''
	local aUserJson := ''
	Local cJuser 	:=''
	Local cMailJ 	:= ''
	Local cJiraId 	:= 'NULO'
	Default cJirUsr := Nil
	Default cUsrNam := ''
	if !(cJirUsr == Nil)
		cUrlKey:=cUrl8+"key="+cJirUsr
	else
		cUrlKey:=cUrl8+"username="+cUsrNam
	endif
	aUserJson :=U_JiraRest(cUrlKey)
	cUserJson:=aUserJson[1,1]
	oUsrJson :=JsonObject():New()
	oUsrJson:FromJson(cUserJson)
	if (oUsrJson:HasProperty('key'))
		cName := oUsrJson['name']
		cJuser:= oUsrJson['key']
		cMailJ:= oUsrJson['emailAddress']
		FreeObj(oUsrJson)
		if cName == Nil
			if !(Empty(cUsrNam))
				cName:=cUsrNam
			endif
		endif
		cJiraId:= StrTran(Upper(cJuser),'JIRAUSER','')
	endif
return(cJiraId)
