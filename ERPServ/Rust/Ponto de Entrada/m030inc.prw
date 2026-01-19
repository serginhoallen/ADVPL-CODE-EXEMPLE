#Include 'TOTVS.CH'

/*/{Protheus.doc} M030INC
P.E. ao final da inclusao de Clientes (MATA030).
@type Function
@author Marcos Cavalaro
@since 06/10/2020
@version 1.0
/*/
User Function M030INC()

Local cCtaCont:= '1120101001' // Conta Contabil Sintetica Clientes
Local cNewCta
Local lGrava

// Verifica se esta escolheu a opção Cancelar.
If PARAMIXB == 3
   Return
EndIf

IF SELECT("QRY") > 0
   QRY->(dbCloseArea())
ENDIF

BeginSql alias "QRY"
   SELECT MAX(CT1_CONTA) CT1_CONTA 
   FROM %table:CT1% CT1 
   WHERE SUBSTRING(CT1_CONTA,1,10) = %exp:cCtaCont% AND CT1.%NotDel% 
EndSql

DbSelectArea("QRY")
dbGoTop()

cNewCta:= StrZero( VAL(SUBSTR(QRY->CT1_CONTA,12,5))+1 ,5)

QRY->(dbCloseArea())

lGrava:= fIncCta(cCtaCont+cNewCta,cCtaCont,M->A1_NOME)

If lGrava
	Reclock("SA1",.F.)
	SA1->A1_CONTA:= cCtaCont+cNewCta
	MsUnLock()
EndIf	

// Funcao para Replicar Cliente.
fNewCli()

Return


/*/{Protheus.doc} fIncCta
Funcao para Incluir Conta Contabil (ExecAuto)
@type Function
@author Marcos Cavalaro
@since 05/10/2020
@version 1.0
/*/
Static Function fIncCta(cCtaC,cCtaSup,cNomeFor)

Local nOpcAuto:= 3
Local nX
Local oCT1
Local aLog
Local cLog :=""
Local lRet := .T.
Local oModelAut
Local cGrpCont:= '1000'	// Grupo Contabil Utilizado em Algumas Empresas
Local lExistGrp

CTR->(DbSetOrder(1))

lExistGrp:= CTR->(DbSeek(xFilial("CTR")+cGrpCont))

If oModelAut == Nil
   oModelAut := FWLoadModel('CTBA020')
EndIf

oModelAut:SetOperation(nOpcAuto) // 3 - Inclusão | 4 - Alteração | 5 - Exclusão
oModelAut:Activate()

// Preencho os valores da CT1
oCT1 := oModelAut:GetModel('CT1MASTER')
oCT1:SETVALUE('CT1_CONTA' 	, cCtaC )
oCT1:SETVALUE('CT1_DESC01'	, cNomeFor )
oCT1:SETVALUE('CT1_CLASSE'	, '2')
oCT1:SETVALUE('CT1_NORMAL'	, '1')
oCT1:SETVALUE('CT1_CTASUP'	, cCtaSup )
oCT1:SETVALUE('CT1_BOOK'	, '001' )
If lExistGrp
	oCT1:SETVALUE('CT1_GRUPO'	, cGrpCont )
EndIf
oCT1:SETVALUE('CT1_NTSPED'	, '01' )
oCT1:SETVALUE('CT1_SPEDST'	, '2' )
oCT1:SETVALUE('CT1_NATCTA'	, '01' )

If oModelAut:VldData()
	oModelAut:CommitData() 
Else

	aLog := oModelAut:GetErrorMessage() 
	
	For nX := 1 to Len(aLog)
		If !Empty(aLog[nX])
			cLog += Alltrim(aLog[nX]) + CRLF
		EndIf
	Next nX
	
	lMsErroAuto := .T.
	AutoGRLog(cLog)
	MostraErro()
	lRet := .F. 

EndIf

oModelAut:DeActivate()

Return lRet


/*/{Protheus.doc} fNewCli
Funcao para replicar Cliente.
@type Function
@author Marcos Cavalaro
@since 01/12/2020
@version 1.0
/*/
Static Function fNewCli()

Local cInd

IF SM0->M0_CODIGO == "01"

	_cCOD      := SA1->A1_COD
	_cLOJA     := SA1->A1_LOJA
	_cNOME     := SA1->A1_NOME
	_cPESSOA   := SA1->A1_PESSOA
	_cNREDUZ   := SA1->A1_NREDUZ
	_cTIPO     := SA1->A1_TIPO
	_cEND      := SA1->A1_END
	_cMUN      := SA1->A1_MUN
	_cEST      := SA1->A1_EST
	_cBAIRRO   := SA1->A1_BAIRRO
	_cCEP      := SA1->A1_CEP
	_cDDI      := SA1->A1_DDI
	_cDDD      := SA1->A1_DDD
	_cTEL      := SA1->A1_TEL
	_cTELEX    := SA1->A1_TELEX
	_cFAX      := SA1->A1_FAX
	_cCGC      := SA1->A1_CGC
	_cCONTATO  := SA1->A1_CONTATO
	_cDEPTO1   := SA1->A1_DEPTO1
	_cDDD1     := SA1->A1_DDD1
	_cTEL1     := SA1->A1_TEL1
	_cCONTAT2  := SA1->A1_CONTAT2
	_cDEPTO2   := SA1->A1_DEPTO2
	_cDDD2     := SA1->A1_DDD2
	_cTEL2     := SA1->A1_TEL2
	_cCONTAT3  := SA1->A1_CONTAT3
	_cDEPTO3   := SA1->A1_DEPTO3
	_cDDD3     := SA1->A1_DDD3
	_cTEL3     := SA1->A1_TEL3
	_cCONTAT4  := SA1->A1_CONTAT4
	_cDEPTO4   := SA1->A1_DEPTO4
	_cDDD4     := SA1->A1_DDD4
	_cTEL4     := SA1->A1_TEL4
	_cCONTAT5  := SA1->A1_CONTAT5
	_cDEPTO5   := SA1->A1_DEPTO5
	_cDDD5     := SA1->A1_DDD5
	_cTEL5     := SA1->A1_TEL5
	_cINSCR    := SA1->A1_INSCR
	_cINSCRM   := SA1->A1_INSCRM
	_cEMAIL    := SA1->A1_EMAIL
	_cHPAGE    := SA1->A1_HPAGE
	_cENDCOB   := SA1->A1_ENDCOB
	_cMUNCOB   := SA1->A1_MUNCOB
	_cESTCOB   := SA1->A1_ESTCOB
	_cBAIRCOB  := SA1->A1_BAIRCOB
	_cCEPCOB   := SA1->A1_CEPCOB
	_cENDREC   := SA1->A1_ENDREC
	_cENDENT   := SA1->A1_ENDENT
	_cTPFRET   := SA1->A1_TPFRET
	_cNATUREZA := SA1->A1_NATUREZ
	_cVENDEDOR := SA1->A1_VEND
	_cCONTA    := SA1->A1_CONTA
	_cBCO1     := SA1->A1_BCO1
	_cBCO2     := SA1->A1_BCO2
	_cBCO3     := SA1->A1_BCO3
	_cBCO4     := SA1->A1_BCO4
	_cBCO5     := SA1->A1_BCO5
	_cREGIAO   := SA1->A1_REGIAO
	_cCONDICAO := SA1->A1_COND
	_cSEGMENTO1:= SA1->A1_SATIV1
	_cSEGMENTO2:= SA1->A1_SATIV2
	_cSEGMENTO3:= SA1->A1_SATIV3
	_cSEGMENTO4:= SA1->A1_SATIV4
	_cSEGMENTO5:= SA1->A1_SATIV5
	_cSEGMENTO6:= SA1->A1_SATIV6
	_cSEGMENTO7:= SA1->A1_SATIV7
	_cSEGMENTO8:= SA1->A1_SATIV8

	DBUSEAREA( .T. ,"TOPCONN","SA1020","RE0", .T. , .F. )

   cInd := "1"
   While TcCanOpen("SA1020","SA1020" + cInd)
         ORDLISTADD("SA1020" + cInd)
         cInd:= soma1(cInd)
   EndDo

	DBSETORDER(3)
	DBSEEK(XFILIAL()+_cCGC, .t. )
	
	IF !FOUND() .AND.  _cCGC <>""

		APPEND BLANK
		
		REPLACE RE0->A1_COD      WITH _cCOD
		REPLACE RE0->A1_LOJA     WITH _cLOJA
		REPLACE RE0->A1_NOME     WITH _cNOME
		REPLACE RE0->A1_PESSOA   WITH _cPESSOA
		REPLACE RE0->A1_NREDUZ   WITH _cNREDUZ
		REPLACE RE0->A1_TIPO     WITH _cTIPO
		REPLACE RE0->A1_END      WITH _cEND
		REPLACE RE0->A1_MUN      WITH _cMUN
		REPLACE RE0->A1_EST      WITH _cEST
		REPLACE RE0->A1_BAIRRO   WITH _cBAIRRO
		REPLACE RE0->A1_CEP      WITH _cCEP
		REPLACE RE0->A1_DDD      WITH _cDDD
		REPLACE RE0->A1_DDI      WITH _cDDI
		REPLACE RE0->A1_TEL      WITH _cTEL
		REPLACE RE0->A1_TELEX    WITH _cTELEX
		REPLACE RE0->A1_FAX      WITH _cFAX
		REPLACE RE0->A1_CGC      WITH _cCGC
		REPLACE RE0->A1_CONTATO  WITH _cCONTATO
		REPLACE RE0->A1_DEPTO1   WITH _cDEPTO1
		REPLACE RE0->A1_DDD1     WITH _cDDD1
		REPLACE RE0->A1_TEL1     WITH _cTEL1
		REPLACE RE0->A1_CONTAT2  WITH _cCONTAT2
		REPLACE RE0->A1_DEPTO2   WITH _cDEPTO2
		REPLACE RE0->A1_DDD2     WITH _cDDD2
		REPLACE RE0->A1_TEL2     WITH _cTEL2
		REPLACE RE0->A1_CONTAT3  WITH _cCONTAT3
		REPLACE RE0->A1_DEPTO3   WITH _cDEPTO3
		REPLACE RE0->A1_DDD3     WITH _cDDD3
		REPLACE RE0->A1_TEl3     WITH _cTEL3
		REPLACE RE0->A1_CONTAT4  WITH _cCONTAT4
		REPLACE RE0->A1_DEPTO4   WITH _cDEPTO4
		REPLACE RE0->A1_DDD4     WITH _cDDD4
		REPLACE RE0->A1_TEL4     WITH _cTEL4
		REPLACE RE0->A1_CONTAT5  WITH _cCONTAT5
		REPLACE RE0->A1_DEPTO5   WITH _cDEPTO5
		REPLACE RE0->A1_DDD5     WITH _cDDD5
		REPLACE RE0->A1_TEL5     WITH _cTEL5	
		REPLACE RE0->A1_INSCR    WITH _cINSCR
		REPLACE RE0->A1_INSCRM   WITH _cINSCRM
		REPLACE RE0->A1_EMAIL    WITH _cEMAIL
		REPLACE RE0->A1_HPAGE    WITH _cHPAGE
		REPLACE RE0->A1_ENDCOB   WITH _cENDCOB
		REPLACE RE0->A1_MUNCOB   WITH _cMUNCOB
		REPLACE RE0->A1_ESTCOB   WITH _cESTCOB
		REPLACE RE0->A1_BAIRCOB  WITH _cBAIRCOB
		REPLACE RE0->A1_CEPCOB   WITH _cCEPCOB
		REPLACE RE0->A1_ENDREC   WITH _cENDREC
		REPLACE RE0->A1_ENDENT   WITH _cENDENT
		REPLACE RE0->A1_TPFRET   WITH _cTPFRET
		REPLACE RE0->A1_NATUREZ  WITH _cNATUREZA
		REPLACE RE0->A1_VEND     WITH _cVENDEDOR 
		REPLACE RE0->A1_CONTA    WITH _cCONTA
		REPLACE RE0->A1_BCO1     WITH _cBCO1
		REPLACE RE0->A1_BCO2     WITH _cBCO2
		REPLACE RE0->A1_BCO3     WITH _cBCO3	
		REPLACE RE0->A1_BCO4     WITH _cBCO4
		REPLACE RE0->A1_BCO5     WITH _cBCO5
		REPLACE RE0->A1_REGIAO   WITH _cREGIAO
		REPLACE RE0->A1_COND     WITH _cCONDICAO
		REPLACE RE0->A1_SATIV1   WITH _cSEGMENTO1
		REPLACE RE0->A1_SATIV2   WITH _cSEGMENTO2
		REPLACE RE0->A1_SATIV3   WITH _cSEGMENTO3
		REPLACE RE0->A1_SATIV4   WITH _cSEGMENTO4
		REPLACE RE0->A1_SATIV5   WITH _cSEGMENTO5
		REPLACE RE0->A1_SATIV6   WITH _cSEGMENTO6
		REPLACE RE0->A1_SATIV7   WITH _cSEGMENTO7
		REPLACE RE0->A1_SATIV8   WITH _cSEGMENTO8
	ENDIF

	DBCLOSEAREA("RE0")

ENDIF

Return
