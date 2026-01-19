#Include "Topconn.ch"
#include "protheus.ch"
Static __lVlnxpe

User Function AF010TOK()

	Local lRet      := .T.
	Local cCod      := ""
	Local cSer      := ""
	Local cDoc      := ""
	Local cDat      := ""
	Local aArea		:= GetArea()
	Local nValIcm
	Local oModel    := FwModelActive()
	Local cinic     := ""
	Local cInicN    := ""
	Local lPciap    := .F.
	Local cN1Ciap   := ""
	Local cInf		:= ""
	Local cItem		:= ""

	If !(__lVlnxpe = NIL) // Verifica se já passou no PE ( executa duas vezes por registro )
		__lVlnxpe := NIL
		Return lRet
	Endif

	If !(FWIsInCallStack("MATA103"))
		If 	INCLUI

			cCod     := alltrim(oModel:GetValue('SN1MASTER','N1_CBASE'))
			cItem	 := oModel:GetValue('SN1MASTER','N1_ITEM')
			cSer     := oModel:GetValue('SN1MASTER','N1_NSERIE')
			cDoc     := oModel:GetValue('SN1MASTER','N1_NFISCAL')
			cInf	 := oModel:GetValue('SN1MASTER','N1_NFITEM')
			cDat     := oModel:GetValue('SN1MASTER','N1_AQUISIC')
			cCodProd := oModel:GetValue('SN1MASTER','N1_PRODUTO')

			cInic := "0ABCDEFGHIJKLMNOPQRSTUVWXY"

			DbSelectArea('SF9')
			DbSetOrder(1)
			If DbSeek(xFilial('SF9')+cCod)
				IF !((DTOS(cDat)+cDoc+cSer)==(DTOS(SF9->F9_DTENTNE)+SF9->F9_DOCNFE+SF9->F9_SERNFE))
					RecLock("SF9",.F.)
					SF9->F9_CODIGO := "Z"+Right(SF9->F9_CODIGO,5)
					MsUnLock()
				Endif
			Endif
			If !(cItem == '0001')
				DbSelectArea('SF9')
				DbSetOrder(2)
				If DbSeek(xFilial('SF9')+DTOS(cDat)+cDoc+cSer)
					While !(EOF()) .AND. (DTOS(cDat)+cDoc+cSer)==(DTOS(SF9->F9_DTENTNE)+SF9->F9_DOCNFE+SF9->F9_SERNFE)
						If alltrim(SF9->F9_CODIGO) == alltrim(cCod)
							cInicN := Substr(cInic,(VAL(cItem)),1)
							lPciap := .T.
						Endif
						DbSkip()
					enddo
				Endif
			Endif
			DbSelectArea('SF9')
			DbSetOrder(2)
			If DbSeek(xFilial('SF9')+DTOS(cDat)+cDoc+cSer)
				while !(EOF()) .AND. (DTOS(cDat)+cDoc+cSer)==(DTOS(SF9->F9_DTENTNE)+SF9->F9_DOCNFE+SF9->F9_SERNFE)
					If EMPTY(cInicN).AND. lPciap = .F.
						If alltrim(cCodProd) == alltrim(SF9->F9_PROD)
							If alltrim(cInf) == alltrim(SF9->F9_ITEMNFE)
								RecLock("SF9",.F.)
								SF9->F9_CODIGO := cCod
								cN1Ciap := Alltrim(cCod)
								nValIcm := SF9->F9_VALICMS
								MsUnLock()
								SF9->(DbCommit())
							endif
						Endif
					elseIf !(EMPTY(cInicN)) .OR. lPciap
						If alltrim(cCodProd) == alltrim(SF9->F9_PROD)
							If alltrim(cInf) == alltrim(SF9->F9_ITEMNFE)
								RecLock("SF9",.F.)
								SF9->F9_CODIGO := cInicN+Right(cCod,5)
								cN1Ciap := cInicN+Right(cCod,5)
								nValIcm := SF9->F9_VALICMS
								MsUnLock()
								SF9->(DbCommit())
							endif
						endif
					Endif
					DbSkip()
				EndDo
			Endif

			oModel:SetValue('SN1MASTER','N1_CODCIAP', cN1ciap)

		Endif
	Endif
	RestArea(aArea)
	__lVlnxpe := .T.

Return lRet
