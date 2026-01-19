#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TOPCONN.CH"
#Include "Totvs.ch"

USER Function GRPSOCIT()

	Local cCodAGU  := ""
	Local cDescAGT := ""
	Local cCodDesc := ""


	dbselectarea("AGU")
	DBSETORDER(2)
	if DBSEEK("    " +avkey(SA1->A1_COD,"AGU_CODCLI")+ALLTRIM(SA1->A1_LOJA))
		cCodAGU := AGU->AGU_CODIGO
		IF !EMPTY(cCodAGU)
			dbselectarea("AGT")
			DBSETORDER(1)
			if DBSEEK(avkey(xFilial("AGT"),"AGT_FILIAL")+cCodAGU)
				cDescAGT := ALLTRIM(AGT->AGT_DESCRI)
			ENDIF
		ENDIF
	endif

	IF !EMPTY(cCodAGU) .and. !EMPTY(cDescAGT)
		cCodDesc := alltrim(cCodAGU) + " - " + cDescAGT
	endif


RETURN cCodDesc
