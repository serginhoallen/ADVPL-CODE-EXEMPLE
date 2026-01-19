#Include 'Totvs.ch'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

// 
// 
// ?
// Programa   ECOA024   Autor  Joao Mattos            Data 12/07/2016 
// ?
// Descricao  Medicoes de Contratos                                      
//            Execucao da Rotina Automatica CNTA120                      
// ?
// Sintaxe    U_ECOA024( _aCabec, _aItens, _nOpcao )                     
// ?
// Parametros ExpA01 - Array com o cabecalho da medicao de contrato      
//            ExpA02 - Array com os itens da medicao de contrato         
//            ExpL03 - .T. CNTA121  e .F. CNTA120                        
// ?
// Retorno    ExpA01 - Array com dados de retorno                        
//                   - Elemento 1 = Verdadeiro ou Falso                  
//                   - Elemento 2 = Log da operacao                      
//                   - Elemento 3 = Numero da Medica Gerada              
//                   - Elemento 4 = Logico                               
// ?
// Uso        Especifico cliente E-CORE                                  
// ?
//                           ULTIMAS ALTERACOES                           
// ?
// Programador  Data    Motivo da Alteracao                             
// ?
//  AssIs      09/01/24 Ajuste dop 3] parametro para logico, informando 
//  se utiliza a rotina cnta120 ou 121, dependendo do tipo de planilha    
// ?
// 
// *
User Function ECOA024( _aCabec, _aItens, _lCnta121 )

	Local aArea      := GetArea()
	Local nModuloAnt := nModulo
	// Local nJ         := 0
	Local aReturn    := { .f., "", "" }
	Local cLog       := ""
	Local aLog       := {}
	// Local cMedicao   := ""
	Local lErro:=.F.
	Private lAutoErrNoFile := .T.
	Private lMsErroAuto := .f.

	Default _lCnta121 := .T.
	If Len(_aItens) > 0
		Begin Transaction
			nModulo := 69 // Gestao de Contratos
			//?
			// Executa rotina automatica para gerar as medicoes 
			//
			if _lCnta121
				lAutoErrNoFile := .F.
				lMsErroAuto := .T.
				aReturn :=  U_CNT121_EC(_aCabec, _aItens)
				lErro:=!(aReturn[1])
				// MSExecAuto({|x,y,z| CNTA121(x,y,z)}, _aCabec, _aItens, 3, .F.)
			else
				// MSExecAuto({|x,y|CNTA120(x,y,3,.F.)},_aCabec, _aItens)//Executa rotina automatica para gerar as medicoes
				MSExecAuto({|x,y,z| CNTA120(x,y,z)}, _aCabec, _aItens, 3, .F.)
				If lMsErroAuto
					lErro := .T.
					aLog := GetAutoGRLog()
					aEval(aLog,{|x| cLog += x + CRLF})
					aReturn[1] := .f.
					aReturn[2] := cLog
					RollBackSX8()
				else
					ConfirmSX8()
				EndIf
			endif
			if !(lErro) .and. !(_lCnta121)
				lAutoErrNoFile := .T.
				lMsErroAuto := .f.
				//?
				// Executa rotina automatica para encerrar as medicoes 
				//  OMG !!!!!!!
//				MSExecAuto({|x,y|CNTA120(x,y,6,.F.)},_aCabec) // , _aItens)//Executa rotina automatica para encerrar a medio(nOpc=6)
				MSExecAuto({|x,y,z| CNTA120(x,y,z)}, _aCabec, _aItens, 6, .F.)
				If !lMsErroAuto
					cLog := "Geracao da Medicao concluida sob numero: " + CND->CND_NUMMED + CRLF
					If !Empty(SC5->C5_NUM)
						cLog += "Pedido de Venda sob numero: " + SC5->C5_NUM + CRLF
					EndIf
					aReturn[1] := .t.
					aReturn[2] := cLog
					aReturn[3] := CND->CND_NUMMED
					ConfirmSX8()
				Else
					lErro := .T.
					aLog := GetAutoGRLog()
					aEval(aLog,{|x| cLog += x + CRLF})
					aReturn[1] := .f.
					aReturn[2] := cLog
					RollBackSX8()
				EndIf
			endif
			if lErro
				DisarmTransaction()
			endif
		End Transaction
	EndIf
	nModulo := nModuloAnt
	RestArea(aArea)
Return ( aReturn )


User Function CNT121_EC(_aCabec, _aItens)
	Local oModel	:= Nil
	Local cNumMed	:= ""
	Local aMsgDeErro:= {}
	Local lRet		:= .F.
	local cLog 		:= ''
	local nKK		:= 1
	local nXX		:= 1
	Local aSaveLines
	Local oStruct
	Local aAux
	Local nI
	Local lValidar := .T.

	oModel := FWLoadModel("CNTA121")
	oCNDMaster	:= oModel:GetModel("CNDMASTER")
	oCXNDetail	:= oModel:GetModel("CXNDETAIL")
	oCNEDetail	:= oModel:GetModel("CNEDETAIL")

	lMsErroAuto := .F.
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	If(oModel:CanActivate())
		oModel:Activate()
		aSaveLines	:=	FwSaveRows()
		oStruct 	:= oCNEDetail:GetStruct()
		aAux 		:= oStruct:GetFields()
		cCodCli		:= ''
		cLjCli		:= ''
		For nKK:=1 to len(_aCabec)
			lVai:=.F.
			if _aCabec[nKK,1] ==  "CND_CONTRA"
				lVai:=.T.
			elseif _aCabec[nKK,1] == "CND_REVISA"
				lVai:=.T.
			elseif _aCabec[nKK,1] == "CND_RCCOMP"
				lVai:=.T.
			endif
			if _aCabec[nKK,1] == "CND_CLIENT"
				lVai:=.T.
				cCodCli:=_aCabec[nKK,2]
			endif
			if _aCabec[nKK,1] == "CND_LOJACL"
				lVai:=.T.
				cLjCli:=_aCabec[nKK,2]
			endif
			if lVai
				oModel:SetValue("CNDMASTER",_aCabec[nKK,1]	,_aCabec[nKK,2])
				//oCNDMaster:LoadValue(_aCabec[nKK,1]	,_aCabec[nKK,2])
			endif
		Next
		oCXNDetail:GoLine(1)
		oCXNDetail:SetValue("CXN_CHECK"	, .T.)
		Sleep(1000)
		//lItemZero := oModelGrid:GetValue("CNE_VLTOT") == 0
		For nI := oCNEDetail:Length() To 1 STEP - 1
			cCodProd :=''
			cItemCNE :=''
			cExecente:=''
			oCNEDetail:Goline(nI)
			If !Empty(oCNEDetail:GetValue("CNE_PRODUT"))
				cCodProd := oCNEDetail:GetValue("CNE_PRODUT")
				cItemCNE := oCNEDetail:GetValue("CNE_ITEM")
				cExecente:= oCNEDetail:GetValue("CNE_EXCEDE")
			EndIf
			lExiste:=.F.
			nTotItns:=len(_aItens)
			nExiste:=0
			For nKK:=1 to nTotItns
				azzItem:=_aItens[nKK]
				nPOSITEM:=  aScan(azzItem,{|x| x[1] =="CNE_ITEM"})
				nPOSPRD	:=  aScan(azzItem,{|x| x[1] =="CNE_PRODUT"})
				if cCodProd == azzItem[nPOSPRD,2] .and. cItemCNE == azzItem[nPOSITEM,2]
					lExiste:=.T.
					nExiste:=nKK
					nKK:=nTotItns
				endif
			NExt nKK
			if !(lExiste)
				lPodeDel:=oCNEDetail:SetNoDeleteLine(.F.)
				If !(oCNEDetail:IsDeleted())
					oCNEDetail:DeleteLine()
				EndIf
				//if !(lItemZero := oCNEDetail:GetValue("CNE_VLTOT") == 0)
				//	oCNEDetail:LoadValue('CNE_VLTOT', 0)
				//	oCNEDetail:LoadValue('CNE_QUANT', 0)
				//endif
			else
//				For nKK:=1 to len(_aItens)
				lCanUpdCNE:= !(oCNEDetail:CanUpdateLine())
				oCNEDetail:SetNoUpdateLine(.F.)
				azzItem:=_aItens[nExiste]
				For nXX:=1 to len(azzItem)
					lGrava:=!(alltrim(azzItem[nXX,1])$"|CNE_PRODUT|CNE_NUMERO|CNE_ITEM")
					lGrava:=(alltrim(azzItem[nXX,1])$"|CNE_QUANT")
					if lGrava
						lOkSet:=oCNEDetail:SetValue(azzItem[nXX,1]	, azzItem[nXX,2])
					endif
				next
				oCNEDetail:SetNoUpdateLine(lCanUpdCNE)
				//Next nKK
			endif
		Next nI
		if lValidar
			If (oModel:VldData()) /*Valida o modelo como um todo*/
				oModel:CommitData()
			EndIf
		endif
	EndIf
	If(oModel:HasErrorMessage())
		//cMsgDeErro := alltrim(oModel:GetErrorMessage()[5])
		aMsgDeErro := oModel:GetErrorMessage()
		aEval(aMsgDeErro,{|x| iif(x == Nil ,cLog+='',cLog += cvaltochar(x) + CRLF)})
		Alert(cLog)
		cNumMed := ''
		lRet:= .F.
	Else
		lRet:=.T.
		cNumMed := CND->CND_NUMMED
		oModel:DeActivate()
	EndIf
Return({lRet,cLog,cNumMed})
