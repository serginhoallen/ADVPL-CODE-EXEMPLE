#include "protheus.ch"
#INCLUDE 'RWMAKE.CH'
// INCLUIR CHAMADA DESTE FONTE NO M460FIM   -ASSIS 161220 1940
User function M460FIML
	Local aAlias    := GetArea()
	Local cMVPort   := PadR(AllTrim(SuperGetMV("SL_PORTAUT", .F., "", xFilial())), TamSX3("A6_COD")[01])
	Local cMVAget   := PadR(AllTrim(SuperGetMV("SL_AGETAUT", .F., "", xFilial())), TamSX3("A6_AGENCIA")[01])
	Local cMVCont   := PadR(AllTrim(SuperGetMV("SL_CONTAUT", .F., "", xFilial())), TamSX3("A6_NUMCON")[01])
	Local aSpeedRet
	Local aMsg      := {}
	Local cDoc      := ""
	Local cSerie    := ""
	Local cCodCli   := ''
	Local cLoja     := ''
	Local cFunCham  := AllTrim(Upper(ProcName(3)))
	Local cImprime  := ""
	Local lErrTran  := .F.
	//Local aRpsXml   := {}    // array que ira receber o PDFRPS e o XML
	If Select("SE1") <= 0
		Return
	Endif
	// PASS: Fazer filtro para o títulos que serão transmitidos
	if SE1->(FieldPos("E1_CBBANCO")) > 0  //testa se foi aplicado o Upstr e Criada as tabelas e campos
		If !Empty(SE1->E1_CBBANCO)
			Return
		Endif
		cCodCli  := SF2->F2_CLIENTE
		cLoja    := SF2->F2_LOJA
		cCond    := SF2->F2_COND
		cEmail   := SA1->A1_EMAIL
		cDoc     := SF2->F2_DOC
		cSerie   := SF2->F2_SERIE
		nREcSF2  := SF2->(RECNO())
		If cFunCham == "MA410PVNFS"   .or.  cFunCham == "MAPVLNFS" //cFunCham == "MA410PVNFS" ## Prep. Doc na Tela do PV. Inclui boleto e imprime
			lGerBol:=.T.
/*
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
		*/
			if lGerBol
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
						MsgBox(aMsg[1],aMsg[3], aMsg[2])
						If !Empty(cImprime)
							U_SPEEDPDF(cImprime)
						EndIf
					EndIf
					SE1->(DbSetorder(1))
					SE1->(DbSkip())
				Enddo
				SE1->(DbSetorder(1))
				SE1->(Dbseek(xFilial("SE1")+cSerie+cDoc))
			endif
		ElseIF cFunCham == "MA460PROC" // ## Prep. Doc na Tela do Faturamento. Inclui Boleto
			If (Empty(cMVPort) .Or. Empty(cMVAget) .Or. Empty(cMVCont))
				Return
			Endif
			lGerBol:=.T.
			if lGerBol
				SE1->(DbSetorder(1))
				SE1->(Dbseek(xFilial("SE1")+cSerie+cDoc))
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
					MsgBox(aMsg[1],aMsg[3], aMsg[2])
					If !Empty(cImprime)
						U_SPEEDPDF(cImprime)
					EndIf
					SE1->(DbSetorder(1))
					SE1->(DbSkip())
				Enddo
				SE1->(DbSetorder(1))
				SE1->(Dbseek(xFilial("SE1")+cSerie+cDoc))
			endif
		Else
			Return
		Endif
	endif
	RestArea(aAlias)
Return


