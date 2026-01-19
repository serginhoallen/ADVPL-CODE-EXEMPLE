//{IX} ================================================================================
//{IX} 000019 = User function M460FIM()
//{IX} ================================================================================
#include "protheus.ch"
#INCLUDE 'RWMAKE.CH'
#Include "aarray.ch"
#Include "json.ch"
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: M460FIM.PRW                                                         ##
// Parâmetros: Nenhum                                                              ##
// Retorno...: Nenhum                                                              ##
// Tipo......: ( ) Programa  ( ) Gatilho  (X) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 09/12/2019                                                          ##
// Objetivo..: Incluir Boleto no SPEEDLEEF e/ou Imprimir boleto no momento da      ##
//           : Prep. Do documento de saída.                                        ##
// ##################################################################################

// INCLUIR CHAMADA DESTE FONTE NO M460FIM   -ASSIS 161220 1940

User function M460FIML
	Local aAlias    := GetArea()
	Local cMVPort   := PadR(AllTrim(SuperGetMV("SL_PORTAUT", .F., "", xFilial())), TamSX3("A6_COD")[01])
	Local cMVAget   := PadR(AllTrim(SuperGetMV("SL_AGETAUT", .F., "", xFilial())), TamSX3("A6_AGENCIA")[01])
	Local cMVCont   := PadR(AllTrim(SuperGetMV("SL_CONTAUT", .F., "", xFilial())), TamSX3("A6_NUMCON")[01])
	Local aSpeedRet
	Local aMsg      := {}
	Local cMsgErr   := ""
	Local cNotasOk  := ""
	Local cDoc      := ""
	Local cSerie    := ""
	Local cCodCli   := ''
	Local cLoja     := ''
	Local cDtEmissa := DtoS(dDataBase)
	// Local cFunCham  := AllTrim(Upper(ProcName(3)))
	Local cImprime  := ""
	Local lErrTran  := .F.
	Local lTpNFS1:= .F.
	Local lTpNFS2:= .F.
	Local nlk:=0
	Local kk:=0
	Local aRpsXml   := {}    // array que ira receber o PDFRPS e o XML
	If Select("SE1") <= 0
		Return
	Endif
	// PASS: Fazer filtro para o títulos que serão transmitidos
	If !Empty(SE1->E1_IDSPEED)
		Return
	Endif
	// ## Verifica Se Cliente gera Boleto Automatico
	If AllTrim(Posicione("SA1", 1, xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA, "A1_SLGERA")) != "S"
		Return
	Endif
	for nlk:=1 to len(ProcName())
		if "MA410PVNFS" $ ProcName(nlk)
			lTpNFS1:= .T.
		elseif "MAPVLNFS" $ ProcName(nlk)
			lTpNFS1:= .T.
		elseif "MA460PROC"  $ ProcName(nlk)
			lTpNFS2:= .T.
		endif
	NExt nlk
	ProcRegua(5)
	cCodCli  := SF2->F2_CLIENTE
	cLoja    := SF2->F2_LOJA
	cCond    := SF2->F2_COND
	cEmail   := SA1->A1_EMAIL
	cDoc     := SF2->F2_DOC
	cSerie   := SF2->F2_SERIE
	nREcSF2  := SF2->(RECNO())
	If lTpNFS1 //cFunCham == "MA410PVNFS" ## Prep. Doc na Tela do PV. Inclui boleto e imprime
		lGerBol:=.T.
		IncProc()
		U_SPEED09(cSerie, cDoc, cDoc, cDtEmissa, cDtEmissa, @cNotasOk, @cMsgErr, iSBlind()) // ## Transmissão NFse SpeedLeef
		If Empty(cNotasOk)
			MsgBox("Nota não foi transmitida SpeedLeef." + CRLF + cMsgErr,"SPEED Leef","ALERT")
			lErrTran := .T.
			lGerBol:=.F.
		Else
			MSgBox(cNotasOk,"SPEED Leef", 'INFO')
		EndIf
		SF2->(DbGoto(nREcSF2))
		if SF2->F2_SLFLAG<>"S"
			lGerBol:=.F.
		endif
		IncProc()
		if lGerBol
			aImprim:={}
			SE1->(DbSetorder(1))
			SE1->(Dbseek(xFilial("SE1")+cSerie+cDoc))
			while !(SE1->(eof())) .and. SE1->E1_NUM = cDoc .and. SE1->E1_PREFIXO = cSerie
				if SE1->E1_TIPO <> 'NF '
					SE1->(DbSkip())
					loop
				endif
				If (Empty(cMVPort) .Or. Empty(cMVAget) .Or. Empty(cMVCont))
					U_SPEED02() // ## Chama tela para o usuário informar dados do banco, transmitir e imprimir boleto
				Else
					aSpeedRet := U_SPEED01(4, cMVPort, cMVAget, cMVCont) // ## Transmite boleto
					cImprime:=''
					aMsg:={}
					If ValType(aSpeedRet) == "A" .And. !Empty(aSpeedRet[1][3])
						If AllTrim(aSpeedRet[1][3]) $ "S3" // S3 = EMITIDO
							cImprime  := aSpeedRet[1][8]
							aSpeedRet := U_SPEED03({{aSpeedRet[1][1], aSpeedRet[1][2]}}) // ## Envia Remessa (NumDoc, IDSpeed)
							aMsg      := U_SPEEDRET(aSpeedRet, 3)
						EndIf
						if len(aSpeedRet[1])>=7
							cImprime := aSpeedRet[1][7]
						endif
					EndIf
					If Len(aMsg) <= 0
						aMsg := U_SPEEDRET(aSpeedRet)  // Função que trata as MEnsagens de Retorno. OK ou com Erro.
					EndIf
					aadd(aImprim,{cImprime,aMsg})
//					MsgBox(aMsg[1],aMsg[3], aMsg[2])
				EndIf
				SE1->(DbSetorder(1))
				SE1->(DbSkip())
			Enddo
			if len(aImprim)>0
				for kk:=1 to  len(aImprim)
					cImprime:=aImprim[kk][1]
					aMsg:=aImprim[kk][2]
					If !Empty(cImprime)
						U_SPEEDPDF(cImprime)
					else	
						MsgBox(aMsg[1],aMsg[3], aMsg[2])
					EndIf
				next
			endif
			SE1->(DbSetorder(1))
			SE1->(Dbseek(xFilial("SE1")+cSerie+cDoc))
		endif
		IncProc()
	ElseIF lTpNFS2 // ## Prep. Doc na Tela do Faturamento. Inclui Boleto
		If (Empty(cMVPort) .Or. Empty(cMVAget) .Or. Empty(cMVCont))
			Return
		Endif
		IncProc()
		lGerBol:=.T.
		U_SPEED09(cSerie, cDoc, cDoc, cDtEmissa, cDtEmissa, @cNotasOk, @cMsgErr, iSBlind()) // ## Transmissão NFse SpeedLeef
		If Empty(cNotasOk)
			MsgBox("Nota não foi transmitida SpeedLeef." + CRLF + cMsgErr,"SPEED Leef","ALERT")
			lGerBol:=.F.
			lErrTran := .T.
		Else
			MSgBox(cNotasOk,"SPEED Leef", 'INFO')
		EndIf
		SF2->(DbGoto(nREcSF2))
		if SF2->F2_SLFLAG<>"S"
			lGerBol:=.F.
		endif
		IncProc()
		if lGerBol
			SE1->(DbSetorder(1))
			SE1->(Dbseek(xFilial("SE1")+cSerie+cDoc))
			aImprim:={}
			while !(SE1->(eof())) .and. SE1->E1_NUM = cDoc .and. SE1->E1_PREFIXO = cSerie
				if SE1->E1_TIPO <> 'NF '
					SE1->(DbSkip())
					loop
				endif
				aSpeedRet := U_SPEED01(4, cMVPort, cMVAget, cMVCont)
				cImprime:=''
				aMsg:={}
				If ValType(aSpeedRet) == "A" .And. !Empty(aSpeedRet[1][3])
					If AllTrim(aSpeedRet[1][3]) $ "S3" // S3 = EMITIDO
						cImprime  := aSpeedRet[1][7]
						aSpeedRet := U_SPEED03({{aSpeedRet[1][1], aSpeedRet[1][2]}}) // ## Envia Remessa (NumDoc, IDSpeed)
						aMsg      := U_SPEEDRET(aSpeedRet, 3)
					EndIf
					if len(aSpeedRet[1])>=7
						cImprime := aSpeedRet[1][7]
					endif
				EndIf
				If Len(aMsg) <= 0
					aMsg := U_SPEEDRET(aSpeedRet)  // Função que trata as MEnsagens de Retorno. OK ou com Erro.
				EndIf
				aadd(aImprim,{cImprime,aMsg})
				SE1->(DbSetorder(1))
				SE1->(DbSkip())
			Enddo
			if len(aImprim)>0
				for kk:=1 to  len(aImprim)
					cImprime:=aImprim[kk][1]
					aMsg:=aImprim[kk][2]
					If !Empty(cImprime)
						U_SPEEDPDF(cImprime)
					else	
						MsgBox(aMsg[1],aMsg[3], aMsg[2])
					EndIf
				next
			endif
			SE1->(DbSetorder(1))
			SE1->(Dbseek(xFilial("SE1")+cSerie+cDoc))
		endif
		IncProc()
/*
		If VALTYPE(aSpeedRet) != "U"
         U_SPEEDGTMP(aSpeedRet) // Pode haver mais de um titulo. Armazena titulos transmitidos em tabela temporaria
			If ValType(aSpeedRet) == "A" .And. !Empty(aSpeedRet[1][3])
				If AllTrim(aSpeedRet[1][3]) $ "S1|S3" // ## S1 = SALVO / S3 = EMITIDO
               U_SPEEDGRE(aSpeedRet) // ## GRAVA TITULO PARA O ENVIO DA REMESSA
				EndIf
			EndIf
		EndIf
*/
	Else
		IncProc()
		IncProc()
		IncProc()
		IncProc()
		IncProc()
		Return
	Endif
// ############### 170221 - 1555 - ASSIS ######################################
// Aqui fazer o teste de transmissao ok na Tecnospeed.
// caso de problema no transmitir irá fazer o Cancelamento da Nota no protheus.
// usar execauto do MATA520
	IncProc()
	if lErrTran
		if cDoc<>"" .and. cSerie <> ""
			if !(SLCANNF(cDoc,cSerie))
				Alert(" M460FIML (SpeedLeef) não Excluiu a Nota do Protheus " + cDoc +' / '+ cSerie )
			endif
		else
			Alert(" M460FIML (SpeedLeef) Erro na Transmissão porém Doc e Serie não Definidos para Excluir no Protheus ")
		endif
	else
		if len(aRpsXml:=U_SPEED09()) >0    // esta no SPEED08.PRW (Busca PDf e XML da Tecnospeed)
			// USAR O SLMAIL() que esta no SPEEDMAIL.PRW
			U_SLMAIL('assis@leef.com.br;denise@leef.com.br;dario_borges@yahoo.com.br' ,aRpsXml,cDoc,cSerie)
		endif
	endif
	IncProc()
// ############### Fim do teste de Cancelamento. #############################
	RestArea(aAlias)
Return


user Function LfNMail(a_aAnexos)
	Local cArqAnexo:=''
	Local nLn := 1
	Local aRetAnexo := {}
	Local aArqTmp := {}
	Default a_aAnexos := ""
	if Valtype(a_aAnexos) == "C"
		a_aAnexos:= {a_aAnexos}
	endif
	if Valtype(a_aAnexos) == "A"
		For nLn:= 1 to Len(a_aAnexos)
			cArqAnexo := a_aAnexos[nLn]
			if len(alltrim(cArqAnexo))>0
				aArqTmp:=DIRECTORY(cArqAnexo)
				if len(aArqTmp)>0
					If !ExistDir( "C:\TOTVS\PDF\" )
						MakeDir( "C:\TOTVS\PDF\")
					endif
					bOk := CpyS2T( cArqAnexo, "C:\TOTVS\PDF" )
					if bOk
						cArqAnexo :="C:\TOTVS\PDF\"+aArqTmp[1][1]
						AADD(aRetAnexo,cArqAnexo)
					endif
				endif
			endif
		Next
	endif
return(aRetAnexo)

// #################### Função de cancelamento da NOTA em caso de problema na transmissão 
Static Function SLCANNF(cDoc,cSerie)
	Local aArea         := GetArea()
	Local lOk           := .T.
	Local aHeader       := {}
	Private lMsErroAuto := .F.
	AAdd(aHeader, {"F2_DOC",   cDoc, NIL})
	AAdd(aHeader, {"F2_SERIE", cSerie,   NIL})
	Begin Transaction
		MsExecAuto( {|x| MATA520(x)}, aHeader)
		If lMsErroAuto
			lOk := .F.
			If Empty(cCancOK)
				MostraErro()
			EndIF
			DisarmTran()
			Break
		endif
	End Transaction
	RestArea(aArea)
Return lOk
