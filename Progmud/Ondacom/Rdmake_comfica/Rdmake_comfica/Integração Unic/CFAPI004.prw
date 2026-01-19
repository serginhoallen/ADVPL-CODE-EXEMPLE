#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "Report.ch"
#Include "Rwmake.ch"
#Include "Topconn.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "Ap5Mail.ch"


/*
| Projeto | ONDACOM
|---------|--------------------------------------------------------------------
| Funcao  | CFAPI004  | Autor | Henrique Martins - HDTHINK  | Data | 12/02/2025
|---------|--------------------------------------------------------------------
| Descr.  | Integração Solicitações de compras e Pedido de compras 
|         | UNIC X PROTHEUS
|---------|--------------------------------------------------------------------
| Param.  | NIL
|---------|--------------------------------------------------------------------
| Retorna | NIL
-------------------------------------------------------------------------------
*/

User Function CFAPI004(cCodFor,cCodLoj,cNumSc,cCond,cCodComp)

	Local cCod := ""
    Local aCab	    := {}
	Local aItem		:= {}
	Local aItens	:= {}
    Local nX        := 0
    Local aLogAuto  := {}
	Local nLog      := 0
    Local lOkPc     := .F.
    Local lMsErroAuto := .F.

    private CXVENC1 := DDATABASE
    private cXEmail := cEmail
    private cXEndEnt := cEndEnt
    private cXVenc2
    private cXVenc3 

	cCod := U_CCOMG03()//VLDNUMSC7() // pega a numeração pelo Recno

	AAdd(aCab, {"C7_NUM", cCod, Nil})
	AAdd(aCab, {"C7_EMISSAO", DDATABASE, Nil})
	AAdd(aCab, {"C7_FORNECE", cCodFor, Nil})
	AAdd(aCab, {"C7_LOJA", cCodLoj, Nil})
	AAdd(aCab, {"C7_CONTATO", "", Nil})
	AAdd(aCab, {"C7_COND", cCond, Nil})
	AAdd(aCab, {"C7_XTEL", cTel, Nil})
	AAdd(aCab, {"C7_XEMAIL", cEmail, Nil})
	AAdd(aCab, {"C7_XENDENT", cEndEnt, Nil})
	AAdd(aCab, {"C7_FILENT", "01", Nil})
	AAdd(aCab, {"C7_XVENC01", DDATABASE, Nil})
    AAdd(aCab, {"C7_USER", cCodComp, Nil})

	DbSelectArea("SC1")
	SC1->(DbSetOrder(1))
	If(SC1->(DbSeek(xFilial("SC1")+PadR(cNumSc, tamsx3('C7_NUMSC') [1]))))

		While SC1->(!EOF()) .and. cNumSc == SC1->C1_NUM
			nX += 1
			aItem:={}
			AAdd(aItem, {"C7_ITEM", StrZero(nX,TamSx3("C7_ITEM")[1]), NIL})
			AAdd(aItem, {"C7_PRODUTO", SC1->C1_PRODUTO, NIL})
			AAdd(aItem, {"C7_QUANT", SC1->C1_QUANT, NIL})
			AAdd(aItem, {"C7_PRECO", SC1->C1_VUNIT, NIL})
			AAdd(aItem, {"C7_XCODCLA", "000001", NIL})
			AAdd(aItem, {"C7_DATPRF", DDATABASE, NIL})
			AAdd(aItem, {"C7_CC", SC1->C1_CC, NIL})
			AAdd(aItem, {"C7_XCCRATE", SC1->C1_CC, NIL})
			AAdd(aItem, {"C7_ITEMCTA", SC1->C1_ITEMCTA, NIL})
			AAdd(aItem, {"C7_LOCAL", SC1->C1_LOCAL, NIL})
			AAdd(aItem, {"C7_NUMSC", SC1->C1_NUM, NIL})
			AAdd(aItem, {"C7_ITEMSC", SC1->C1_ITEM, NIL})
			AAdd(aItem, {"C7_QTDSOL", SC1->C1_QUANT, NIL})
			AAdd(aItem, {"C7_IPI", 0, NIL})
			AAdd(aItem, {"C7_OBS", SC1->C1_OBS, NIL})
            AAdd(aItem, {"C7_USER", cCodComp, Nil})
            AAdd(aItem, {"C7_XNOMEUS", USRRETNAME(cCodComp), NIL})
            AAdd(aItem, {"C7_XUSERO", cCodComp, NIL})

			AAdd(aItens, aItem)

			SC1->(DbSkip())

		EndDo

	EndIf

	MSExecAuto({|a,b,c,d,e,f,g,h| MATA120(a,b,c,d,e,f,g,h)},1,aCab,aItens,3,.F.)

	If lMsErroAuto
		cRet := ""
		aLogAuto := GetAutoGRLog()
		For nLog := 1 To Len(aLogAuto)
			cRet += aLogAuto[nLog] + CRLF
		Next
		SetRestFault(400, ENCODEUTF8(cRet))
	Else
		//jData["numero"] := cCod
		ConfirmSX8()
        lOkPc := .T.

		SC7->(RecLock("SC7"))
			SC7->C7_USER := cCodComp
			SC7->C7_XNOMEUS := USRRETNAME(cCodComp)
		SC7->(MsUnlock())
		//Self:SetContentType("application/json")
		//Self:SetResponse(FwJsonSerialize(jData))
	EndIf

Return(lOkPc)
