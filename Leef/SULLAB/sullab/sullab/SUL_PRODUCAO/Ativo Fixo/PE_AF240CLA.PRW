#Include "Topconn.ch"
#include "protheus.ch"
User Function AF240CLA()
	Local cCod      := SN1->N1_CBASE
	Local cSer      := SN1->N1_NSERIE
	Local cDoc      := SN1->N1_NFISCAL
	Local cDat      := SN1->N1_AQUISIC
	Local cCodProd  := SN1->N1_PRODUTO
	Local cInf		:= SN1->N1_NFITEM
	Local cItem		:= SN1->N1_ITEM
	Local aArea		:= GetArea()
	Local cinic     := ""
	Local cInicN    := ""
	Local cN1Ciap   := ""
	Local lPciap    := .F.

	DbSelectArea('SF9')
	DbSetOrder(1)
	If DbSeek(xFilial('SF9')+cCod)
		IF !((DTOS(cDat)+cDoc+cSer)==(DTOS(SF9->F9_DTENTNE)+SF9->F9_DOCNFE+SF9->F9_SERNFE))
			RecLock("SF9",.F.)
			SF9->F9_CODIGO := "Z"+Right(SF9->F9_CODIGO,5)
			MsUnLock()
		Endif
	Endif

	DbSelectArea('SF9')
	DbSetOrder(2)
	If DbSeek(xFilial('SF9')+DTOS(cDat)+cDoc+cSer)
		If !(cItem == '0001')
			While !(EOF()) .AND. (DTOS(cDat)+cDoc+cSer)==(DTOS(SF9->F9_DTENTNE)+SF9->F9_DOCNFE+SF9->F9_SERNFE)
				If alltrim(SF9->F9_CODIGO) == alltrim(cCod)
					cInicN := Substr(cInic,(VAL(cItem)),1)
					lPciap := .T.
				Endif
				DbSkip()
			enddo
		Endif
	ENDIF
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
						SF9->F9_CODIGO := cInicN+Right(ALLTRIM(cCod),5)
						cN1Ciap := cInicN+Right(ALLTRIM(cCod),5)
						nValIcm := SF9->F9_VALICMS
						MsUnLock()
						SF9->(DbCommit())
					endif
				Endif
			Endif
			DbSkip()
		EndDo
	Endif
	RecLock("SN1",.F.)
	SN1->N1_CODCIAP := cN1Ciap
	MsUnLock()

	RestArea(aArea)

Return
