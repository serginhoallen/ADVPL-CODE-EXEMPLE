#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT410LIOK
Faz as validações da linha do PV 
- Validações Mercedes

@type function
@author Rafael Scheibler
@since 03/12/2020
@version P12.1.25

@return lRet
/*/

user function M410LIOK()

	Local lRet     := .t.
	Local lCliMB   := IIF(ALLTRIM(M->C5_CLIENTE) $ GETMV("ES_CLIMB"),.T.,.F.)
	Local nPosPC   := aScan(aHeader,{|x| AllTrim(x[2])=="C6_PEDCLI"})
	Local nPosServ := aScan(aHeader,{|x| AllTrim(x[2])=="C6_SERVIC"})
	Local nOper    := aScan(aHeader,{|x| AllTrim(x[2])=="C6_OPER"})
//------------Leef - Douglas - CH62802 --------------
	Local nPosProd := AScan(aHeader,{|x| AllTrim(x[2]) == "C6_LOCAL" })
	Local cArmPV := SuperGetMV("MV_LFPVARM")
//---------------------------------------------------
	if lCliMB .and. (INCLUI .OR. ALTERA)
		//Valida de na linha o pedido cliente está preenchido em linha não deletada

		IF empty(aCols[n,nPosPC]) .and. !aCols[n,len(aCols[n])]
			lRet := .f.
			MsgAlert("Informar no Nro. Pedido Cliente","A T E N Ç Ã O")
		endif
	endif

	IF INCLUI .OR. ALTERA
		IF !empty(aCols[n,nPosServ])
			M->C5_GERAWMS := '1'
		ENDIF
		//------------Leef - Douglas - CH62802 --------------
		IF Alltrim(aCols[n,nOper]) != "H"
			if valtype(cArmPV)=="U"
				Alert("Problemas com o parametro MV_LFPVARM")
				lRet:=.F.
			endif
			If !(AllTrim(aCols[N][nPosProd])$cArmPV)
				Alert("Armazem diferente de " + alltrim(cArmPV))
				lRet := .F.
			EndIf
		Endif
		//----------------------------------------------------
	ENDIF

//Dispara Gatilhos Pedido e Item Cliente
	If ExistTrigger('C6_PEDCLI') // verifica se existe trigger para este campo
		RunTrigger(2,n,nil,,'C6_PEDCLI')
	Endif

//Dispara Gatilhos Pedido e Item Cliente
	If ExistTrigger('C6_ITEMCLI') // verifica se existe trigger para este campo
		RunTrigger(2,n,nil,,'C6_ITEMCLI')
	Endif

Return lRet
