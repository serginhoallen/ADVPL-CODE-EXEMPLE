#INCLUDE "TOPCONN.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "TBICONN.CH"
#include "FWMVCDEF.CH"

/*---------------------------------------------------------------------------
-----------------------------------------------------------------------------
|| Programa  | PE_FATA600  | Autor | Samuel Schneider | Data 19/02/2018    ||
||-------------------------------------------------------------------------||
|| Descricao |  Ponto de Entrada Rotina CRMA110(Cad.Oportunidade MVC).     ||
||-------------------------------------------------------------------------||
|| Sintaxe   | PE_FATA600() - Proposta Comercial                           ||
||-------------------------------------------------------------------------||
|| Parametros|                                                             ||
||-------------------------------------------------------------------------||
|| Retorno   | Nenhum                                                      ||
||-------------------------------------------------------------------------||
||  Uso      | SulLab - Princing                                           ||
-----------------------------------------------------------------------------
---------------------------------------------------------------------------*/
User Function FATA600()

	Local aParam 	:= PARAMIXB
	Local xRet   	:= .T.
	Local nOper  	:= 0
	Local cProspota := ""
	Local cRevisao  := ""
	Local aArea     := {}

	If aParam <> NIL

		oObj     := aParam[1]
		cIdPonto := aParam[2]
		cIdModel := aParam[3]
		nOper    := oObj:GetOperation()
		lIsGrid := (Len(aParam) > 3)

		If cIdPonto == "BUTTONBAR"
			xRet := { ;
					  {"Calculo - Oportunidade", 'SALVAR',{ |oObj| u_xTelaNova(oObj) } },;
			          {"Visualizar Proposta | Pricing", 'VISUALIZAR',{ |oObj| u_xViewPropst(oObj) } };
					}

		ElseIf cIdPonto == "FORMPRE"
			If cIdModel == 'ADZPRODUTO' .AND. aParam[5] == 'ADDLINE'
				If !FWIsInCallStack('u_xTelaNova')
					//oObj:GetModel("ADZPRODUTO"):SetNoInsertLine( .T. )
					xRet := .F.
				else
					 xRet := .T.
				EndIf

			EndIf
			
		ElseIf cIdPonto == "FORMLINEPRE"

			If isInCallStack("U_XTELANOVA")
				xRet := .T.
			Else
				xRet := .F.
			EndIf

		ElseIf cIdPonto == "MODELCANCEL"

			cProspota := oObj:GetModel("ADYMASTER"):GetValue("ADY_PROPOS")
			cRevisao  := oObj:GetModel("ADYMASTER"):GetValue("ADY_PREVIS")
			xRet      := U_ExcluirCalc(cProspota,cRevisao,nOper)

		ElseIf cIdPonto == "MODELCOMMITTTS"

			cProspota := oObj:GetModel("ADYMASTER"):GetValue("ADY_PROPOS")
			cRevisao  := oObj:GetModel("ADYMASTER"):GetValue("ADY_PREVIS")
			//VALIDA SE EXISTE REVISAO, POIS PODE SER ALTERADO CABECALHO DA PROPOSTA
			If nOper == MODEL_OPERATION_UPDATE
				U_ExistCalc(cProspota,cRevisao,nOper)
			ElseIf nOper == MODEL_OPERATION_DELETE
				xRet := U_ExcluirCalc(cProspota,cRevisao,nOper)
			EndIf

		ElseIf cIdPonto == 'FORMCOMMITTTSPOS'
			/*
			aArea := ADY->(getArea())
			If ADY->ADY_BLOPRI == 'B'
				dbSelectArea('ADY')
				ADY->(dbSetOrder(1))
				If ADY->(dbSeek(xFilial('ADY')+ADY_PROPOS+ADY_PREVIS))
					If ADY->ADY_STATUS <> 'F'
						ADY->(RecLock('ADY',.F.))
						ADY->ADY_STATUS := 'F'
						ADY->(MsUnlock())
					EndIf
				EndIf
			EndIf
			RestArea(aArea)
			*/
		ElseIf cIdPonto == "MODELVLDACTIVE"
			oObj:GetModel("ADZPRODUTO"):SetNoInsertLine( .T. )
			oObj:GetModel("ADZACESSOR"):SetNoInsertLine( .T. )
			oObj:GetModel("CRONOFIN"):SetNoInsertLine( .T. )
			 
			/*
			If ADY->ADY_BLOPRI == 'B' .and. (nOper == MODEL_OPERATION_DELETE .or. nOper == MODEL_OPERATION_UPDATE )
				xRet := .F.
				cMsg := 'Proposta bloqueada.' + CRLF
				cMsg += 'Não pode ser alterada ou excluida até a sua revisão pelo aprovador responsavel' + CRLF
				Help(NIL ,NIL, 'B L O Q U E I O',NIL , cMsg, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Contate o setor Responsavel ou aguarde a liberação da Proposta"})

			EndIf
			*/
		EndIf
	EndIf

	Return xRet
