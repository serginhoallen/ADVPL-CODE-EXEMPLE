#Include 'Protheus.ch'

/*/{Protheus.doc} MT097GRV
Substitui a gravação nos processos de compras.
@author Thabata Castilho
@since 02/08/2023
@version 1.0
/*/

User Function MT097GRV()

	Local lRet :=.t.
	Local nOper:=PARAMIXB[3]

//Aprovação
	If nOper==4
		//verifica se é pedido de compra ou autorização de entrega e flag a data do log
		If SCR->CR_TIPO = 'PC' .OR. SCR->CR_TIPO = 'AE' .OR. SCR->CR_TIPO = 'IP'
			MT97LOG(4,SCR->CR_NUM)
			lRet:=.T.
		EndIf
	EndIf

//Inclusão da fila de aprovação
	If nOper==1
		//verifica se é pedido de compra ou autorização de entrega
		If FwIsInCallStack('MATA120')
			//verifica se tem fila anterior para esse pedido não deletada
			lRet:= ExistSCROn(SC7->C7_FILIAL,"IP", SC7->C7_NUM)

			// verifica se não tem o log de alteração, sem aprova??o
			dbSelectArea("COH")
			COH->(dbSetOrder(1))
			If COH->(dbSeek(xFilial("COH")+SC7->C7_NUMSC+SC7->C7_ITEMSC+SC7->C7_NUM))
				lRet:= MT97LOG(1,SC7->C7_NUM)
			EndIf
		EndIf
	EndIf

//Exclusão da fila de aprovação
	If nOper==3
		//verifica se é pedido de compra ou autorização de entrega
		If FwIsInCallStack('MATA120')
			lRet:=.f.
			//verifica se tem log de alteração de condição de pagamento ou adiantamento para nova aprovacao
			//se tem o log, exclui a fila de aprovação e gera nova fila
			dbSelectArea("COH")
			COH->(dbSetOrder(1))
			If COH->(dbSeek(xFilial("COH")+SC7->C7_NUMSC+SC7->C7_ITEMSC+SC7->C7_NUM))
				lRet:= MT97LOG(3,SC7->C7_NUM)
			EndIf
		EndIf
	EndIf

	If nOper==1
		If FwIsInCallStack('MATA120')
			If ALTERA
				If !_lAltQtd .or. !_lAltPgt .or. !_lAltPrc
					lRet      := .F.
				EndIf
			EndIf
		EndIF
	EndIf

Return(lRet)

/*Atualiza Data Flag OK no log de aprovação e consulta log sem aprovação para nova fila de aprovação*/
STATIC FUNCTION MT97LOG(nOper,cDocped)
	LOCAL nProx       := 0
	LOCAL cAliascoh   := GetNextAlias()
	Local _lRet:= .F.

	IF Select( cAliascoh ) > 0
		dbSelectArea(cAliascoh)
		dbCloseArea()
	EndIf


	BEGINSQL ALIAS cAliascoh
	
	SELECT R_E_C_N_O_ RECCDO
	FROM  %Table:COH% COH
	WHERE COH.COH_FILIAL  = %xFilial:COH% AND
	COH.COH_DOCPED = (%exp:cDocped%) AND
	COH.%notDel% AND
    COH.COH_XDTFLA = ''
		
	ENDSQL

	DbSelectArea(cAliascoh)
	(cAliascoh)->(DBGOTOP())
	DO WHILE (cAliascoh)->(!Eof())
		iF (cAliascoh)->RECCDO <> 0
			nProx := nProx + 1
		EndIf

		If nOper == 4
			DBSELECTAREA("COH")
			COH->(DBGOTO((cAliascoh)->RECCDO))
			If Alltrim(SCR->CR_NUM) = Alltrim(COH->COH_DOCPED)
				RecLock("COH",.F.)
				COH->COH_XDTFLA  := ddatabase
				COH->(MsUnLOCK())
			EndIf
		EndIf

		(cAliascoh)->(DBSKIP())
	ENDDO

//Se aprovação ou tiver alteração de campos na COH sem aprova??o retorna true
	If nOper == 4 .or. (nProx > 0 .and. (nOper == 1 .or. nOper == 3))
		_lRet:= .T.
	EndIf


RETURN _lRet

/*VERIFICA SE EXISTE APROVAÇÃO ANTERIOR NA SCR ATIVA*/
STATIC FUNCTION ExistSCROn(XFIL,CTipo,cDocped)
	LOCAL nProx       := 0
	LOCAL cAliasXSCR   := GetNextAlias()
	Local _lRet:= .F.

	IF Select( cAliasXSCR ) > 0
		dbSelectArea(cAliasXSCR)
		dbCloseArea()
	EndIf

	BEGINSQL ALIAS cAliasXSCR
	
	SELECT MAX(R_E_C_N_O_) ULTNUM
	FROM  %Table:SCR% SCR
	WHERE SCR.CR_FILIAL  = %exp:XFIL% AND
	SCR.CR_NUM = (%exp:cDocped%) AND
	SCR.D_E_L_E_T_='' AND
    SCR.CR_TIPO = (%exp:CTipo%) 

   		
	ENDSQL

	DbSelectArea(cAliasXSCR)
	DBGOTOP()
	DO WHILE (cAliasXSCR)->(!Eof())
		iF (cAliasXSCR)->ULTNUM <> 0
			nProx := nProx + 1
		EndIf
		DbSelectArea(cAliasXSCR)
		(cAliasXSCR)->(DBSKIP())
	ENDDO

	If nProx > 0
		_lRet:= .F.
	Else
		_lRet:= .T.
	EndIf


RETURN _lRet
