//{IX} ================================================================================
//{IX} 000036 = User Function SPEED09(cSerie, cNotaIni, cNotaFim, dEmissaoI, dEmissaoF, cTranOK, cMsgFail)
//{IX} 000245 = Static Function aINFTOMADOR()
//{IX} 000289 = Static Function aRPS(nList, aSoma)
//{IX} 000417 = Static Function TIPNATTRIB(nISSST, cTiptrib, cNatTrib)
//{IX} 000433 = Static Function AJUSTAVAL(xValor, nTam, nDec)
//{IX} 000440 = Static Function IMPOSTONFS(nImpPis, nImpCof, nImpCsl)
//{IX} 000478 = Static Function AUXIMPOSTO(nVlIss, nVlDesI, nVlAlq)
//{IX} 000513 = Static Function aLote()
//{IX} 000535 = Static Function REGSPEED()
//{IX} 000573 = Static Function UPSPEED(cLote)
//{IX} 000591 = Static Function nAliqISS(AliqISS)
//{IX} ================================================================================
#include "protheus.ch"
#Define  CRLF Chr(13)+Chr(10)
// ##################################################################################
// LEEF TECNOLOGIA - SPEED LEEF                                              ##
// ------------------------------------------------------------------------------- ##
// Referencia: SPEED09.PRW                                                         ##
// Parâmetros: cSerie, cNotaIni, cNotaFim, dEmissaoI, dEmissaoF, cTranOK, cMsgFail ##
// ..........: > cSerie   : Filtro NFs (Serie)                                     ##
// ..........: > cNotaIni : Filtro NFs (NF Inicio)                                 ##
// ..........: > cNotaFim : Filtro NFs (NF Fim)                                    ##
// ..........: > dEmissaoI: Filtro NFs (Data Inicio)                               ##
// ..........: > dEmissaoF: Filtro NFs (Data Fim)                                  ##
// ..........: > cTranOK  : Retorno por referencia. Mensagem para usuario          ##
// ..........: > cMsgFail : Retorno por referencia. Erro ocorrido                  ##
// Retorno...: Nil                                                                 ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada                     ##
// ------------------------------------------------------------------------------- ##
// Autor.....: LEEF TECNOLOGIA | PATRIQUE SANTOS                                   ##
// Data......: 31/01/2020                                                          ##
// Objetivo..: Programa responsavel por transmitir (Nivel Protheus) Nota Fiscal    ##
//           : de Servico para a SPEEDLEEF                                         ##
// ##################################################################################
User Function SPEED09(cSerie, cNotaIni, cNotaFim, dEmissaoI, dEmissaoF, cTranOK, cMsgFail)
	Local aArea        := GetArea()
	Local cFunCham     := ProcName(1)
	Local cHoraInicio  := TIME()
	Local cWhere       := ""
	Local aListRPS     := {}
	Local aNFse        := {}
	Local cSerieIni    := "   "
	Local cSerieFim    := "ZZZ"
	Local aRet         := Nil
	Local cNumLote     := ""
	Local cFlag        := ""
	Local aNFSDESC     := {}
	Local cAuxText     := ""
	Local aAglutina    := {}
	Private cAF3       := GetNextAlias()
	Private cAD2
	Private cOSimpNac  := GetNewPar("MV_OPTSIMP", "2")
	Private cIncCult   := GetNewPar("MV_INCECUL", "2")
	Private cRegmEsp   := GetNewPar("MV_REGIESP", "2")
	Private lNfsePcc   := GetNewPar("MV_NFSEPCC", .F.)
	Private cInceFisca := GetNewPar("MV_INCEFIS", "2")
	Private lAglutina  := AllTrim(GetNewPar("MV_ITEMAGL","N")) == "S"
	Private nTServicos := 0
	Private nTBaseCalc := 0
	Private cRazaoSoc  := Iif(AllTrim(Upper(SM0->M0_NOME)) == "TESTE", "JPE INFORMATICA LTDA", SM0->M0_NOME)
	Private nIss       := 0
	Private nDescIn    := 0
	Private nAliqu     := 0
	cTranOK  := ""
	cMsgFail := ""
	ConOut( "[INFO][SPEEDLEEFNFS][SPEED09][" + cFunCham + "] [" + DtoC( Date() ) + "] [" + U_SPEEDMS() + "] EXECUTANDO")
	cWhere := "%(SubString(SF3.F3_CFO,1,1) >= '5') AND SF3.F3_CODISS <> '' AND (SF3.F3_CODRSEF = '' OR SF3.F3_CODRSEF = 'N' OR SF3.F3_CODRSEF = 'T')%"
	If !Empty(cSerie)
		cSerieIni := cSerie
		cSerieFim := cSerie
	EndIf
	BeginSql Alias cAF3
      COLUMN F3_ENTRADA AS DATE
      COLUMN F3_DTCANC AS DATE
      SELECT F3_FILIAL, F3_ENTRADA, F3_NFELETR, F3_CFO, F3_FORMUL, F3_NFISCAL, F3_SERIE, F3_CLIEFOR, F3_LOJA, F3_ESPECIE,
      F3_DTCANC,F3_CODNFE, F3_ISSSUB, F3_ISSMAT, F3_RECISS, F3_VALICM, F3_CODRSEF
      FROM %Table:SF3% SF3
      WHERE SF3.F3_FILIAL = %xFilial:SF3%
      AND SF3.F3_SERIE >= %Exp:cSerieIni%
      AND SF3.F3_SERIE <= %Exp:cSerieFim%
      AND SF3.F3_NFISCAL >= %Exp:cNotaIni%
      AND SF3.F3_NFISCAL <= %Exp:cNotaFim%
      AND SF3.F3_ENTRADA >= %Exp:dEmissaoI%
      AND SF3.F3_ENTRADA <= %Exp:dEmissaoF%
      AND SF3.F3_DTCANC = %Exp:Space(8)%
      AND %Exp:cWhere%
      AND SF3.%notdel%
	EndSql
	ProcRegua((cAF3)->(LASTREC()))
	(cAF3)->(Dbgotop())
	While (cAF3)->(!Eof())
		IncProc("Transmitindo Nota: " + (cAF3)->F3_NFISCAL)
		DbSelectArea("SF2")
		DbSetOrder(1)
		If DbSeek(xFilial("SF2")+(cAF3)->F3_NFISCAL+(cAF3)->F3_SERIE+(cAF3)->F3_CLIEFOR+(cAF3)->F3_LOJA)
			If !Empty((cAF3)->F3_CODRSEF)
				DbSelectArea("YA2")
				DbSetOrder(2)
				If DbSeek(xFilial("YA2")+(cAF3)->F3_NFISCAL+(cAF3)->F3_SERIE+(cAF3)->F3_CLIEFOR+(cAF3)->F3_LOJA)
					aNFSDESC := { SF2->F2_DOC, SF2->F2_SERIE, SF2->F2_CLIENTE, SF2->F2_LOJA }
					aRet     := U_SLNFSCON(aNFSDESC)
					cMsgFail := U_SLNFSRET(aRet )
					If !Empty(cMsgFail)
						If AllTrim((cAF3)->F3_CODRSEF) == "T"
							U_SLNFSDEL(YA2->YA2_LOTE)
							U_SLNFSUP(SF2->(RecNo()), "")
						EndIf
						Exit
					Else
						If Empty(cAuxText := AllTrim(Upper(aRet[1][2])))
							Exit
						EndIf
						If cAuxText != "REJEITADA" .And. cAuxText != "REGISTRADA"
							cMsgFail := "Retransmissão Nota: " + (cAF3)->F3_NFISCAL + CRLF
							cMsgFail += "Situação na SPEED LEEF:" + cAuxText + CRLF
							cMsgFail += "Apenas as notas com situação igual a REJEITADA ou REGISTRADA são possiveis de retransmissão."
							If AllTrim((cAF3)->F3_CODRSEF) == "T"
								If cAuxText == "AUTORIZADA"
									U_SLNFSUP(SF2->(RecNo()), "S", aRet[1][1])
								EndIf
							EndIf
							Exit
						elseif cAuxText = "REJEITADA"    // Assis 260821
							U_SLNFSUP(SF2->(RecNo()), "T", aRet[1][1])
						EndIf
					EndIf
					aNFSDESC := { AllTrim( STR(Val((cAF3)->F3_NFISCAL)) ), AllTrim( (cAF3)->F3_SERIE ), "1" }
					aRet     := U_ITSPost(aNFSDESC, 11)
					cMsgFail := U_SLNFSRET(aRet)
					If !Empty(cMsgFail)
						Exit
					Else
						If AllTrim(Upper(aRet[1][1])) == "OK"
							U_SLNFSDEL(YA2->YA2_LOTE)
							U_SLNFSUP(SF2->(RecNo()), "")
						Else
							cMsgFail := "Erro Inesperado!"; Exit
						EndIf
					EndIf
				EndIf
			EndIf
			cAD2        := GetNextAlias()
			aNFse       := {}
			aListRPS    := {}
			nTServicos  := 0
			nTBaseCalc  := 0
			BeginSql Alias cAD2
            SELECT D2_FILIAL,D2_SERIE,D2_DOC,D2_CLIENTE,D2_LOJA,D2_COD,D2_TES,D2_NFORI,D2_SERIORI,D2_ITEMORI,D2_TIPO,D2_ITEM,D2_CF,
            D2_QUANT,D2_TOTAL,D2_DESCON,D2_VALFRE,D2_SEGURO,D2_PEDIDO,D2_ITEMPV,D2_DESPESA,D2_VALBRUT,D2_VALISS,D2_PRUNIT,
            D2_CLASFIS,D2_PRCVEN,D2_CODISS,D2_DESCZFR,D2_PREEMB,D2_ORIGLAN,D2_ALIQISS,D2_BASEISS,D2_UM
            FROM %Table:SD2% SD2
            WHERE SD2.D2_FILIAL = %xFilial:SD2%
            AND SD2.D2_SERIE = %Exp:SF2->F2_SERIE%
            AND SD2.D2_DOC = %Exp:SF2->F2_DOC%
            AND SD2.D2_CLIENTE = %Exp:SF2->F2_CLIENTE%
            AND SD2.D2_LOJA = %Exp:SF2->F2_LOJA%
            AND SD2.%NotDel%
            ORDER BY %Order:SD2%
			EndSql
			aAglutina := { {0,0,0,0,0,"UM",""} }
			nIss      := 0
			nDescIn   := 0
			nAliqu    := 0
			While !(cAD2)->(Eof()) .And. xFilial("SD2") == (cAD2)->D2_FILIAL .And. SF2->F2_SERIE == (cAD2)->D2_SERIE .And. SF2->F2_DOC == (cAD2)->D2_DOC
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1")+(cAD2)->D2_COD)
				If !AUXIMPOSTO(@nIss, @nDescIn, @nAliqu)
					cMsgFail  := "Para a aglutinação dos itens o campo CD2_ALIQ deve ser igual"
					aAglutina := {}
					Exit
				EndIf
				If lAglutina
					If aAglutina[1][6] != "UM"
						If aScan(aAglutina, {|x| x[6] == (cAD2)->D2_CODISS .And. x[7] == RetFldProd(SB1->B1_COD, "B1_TRIBMUN")}) <= 0
							cMsgFail  := "Para a aglutinação dos itens os campos D2_CODISS e B1_TRIBMUN devem ser iguais"
							aAglutina := {}
							Exit
						EndIF
					Else
						aAglutina[1][6] := (cAD2)->D2_CODISS
						aAglutina[1][7] := RetFldProd(SB1->B1_COD, "B1_TRIBMUN")
					EndIF
					aAglutina[1][1] += (cAD2)->D2_PRCVEN
					aAglutina[1][2] += ((cAF3)->F3_ISSSUB+(cAF3)->F3_ISSMAT)
					aAglutina[1][3] += (cAD2)->D2_BASEISS
					aAglutina[1][4] += (cAD2)->D2_TOTAL
					aAglutina[1][5] += (cAD2)->D2_QUANT
				Else
					aAglutina[1][1] := (cAD2)->D2_PRCVEN
					aAglutina[1][2] := ((cAF3)->F3_ISSSUB+(cAF3)->F3_ISSMAT)
					aAglutina[1][3] := (cAD2)->D2_BASEISS
					aAglutina[1][4] := (cAD2)->D2_TOTAL
					aAglutina[1][5] := (cAD2)->D2_QUANT
					aAglutina[1][6] := (cAD2)->D2_CODISS
					aAglutina[1][7] := RetFldProd(SB1->B1_COD, "B1_TRIBMUN")
					Aadd(aListRPS, aRPS(Len(aListRPS), aAglutina))
				EndIf
				(cAD2)->(dbSkip())
			EndDo
			If lAglutina .And. Len(aAglutina) > 0
				(cAD2)->(Dbgotop())
				If !(cAD2)->(Eof())
					Aadd(aListRPS, aRPS(Len(aListRPS), aAglutina))
				EndIf
			EndIf
			(cAD2)->(dbCloseArea())
			If Len(aListRPS) > 0
				Aadd(aNFse, { aListRPS, aLote() })
				If Len(aNFse[1][2]) > 0
					cNumLote := aNFse[1][2][1][1]
					// Assis
					// memowrit('C:\temp\nfse_envio.txt',aNFse)
					aRet     := U_ITSPost(aNFse, 10)
					cMsgFail := U_SLNFSRET(aRet)
					If !Empty(cMsgFail)
						U_SLNFSDEL(cNumLote)
						Exit
					Else
						cFlag := "T"
						If !Empty(aRet[1][1])
							If !Empty(cTranOK)
								cTranOK += ", "
							EndIf
							cTranOK += (cAF3)->F3_NFISCAL+' / '+(cAF3)->F3_SERIE
							cFlag := Iif(AT("SUCESSO", Upper(aRet[1][4])) > 0, "S", "N")
						EndIf
						U_SLNFSUP(SF2->(RecNo()), cFlag, aRet[1][3])
						UPSPEED(cNumLote)
					EndIf
				EndIf
			EndIF
		EndIf
		(cAF3)->(dbSkip())
	EndDo
	(cAF3)->(dbCloseArea())
	If Empty(cTranOK) .And. Empty(cMsgFail)
		cMsgFail := "Não encontrado notas para a transmissão"
	ElseIf !Empty(cTranOK) .And. !Empty(cMsgFail)
		cTranOK := "Uma ou mais notas não foram transmitidas. " + CRLF
		cTranOK += "Verifique os status das Notas."
	ElseIf !Empty(cTranOK)
		cTranOK := Iif(Len(cTranOK) < 200, "Notas Transmitidas: " + CRLF + cTranOK, "Notas Transmitidas")
	EndIf
	ConOut( "[INFO][SPEEDLEEFNFS][SPEED09][" + cFunCham + "] [" + DtoC( Date() ) + "] [" + U_SPEEDMS() + "] - Tempo: " + ElapTime( cHoraInicio, TIME() ) )
	RestArea(aArea)
Return Nil
Static Function aINFTOMADOR()
	Local aRetorno  := {}
	If !SF2->F2_TIPO $ "DB"
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
		Aadd(aRetorno, SA1->A1_NATUREZ)         // 01
		Aadd(aRetorno, AllTrim(SA1->A1_COD_MUN))// 02
		Aadd(aRetorno, SA1->A1_MUN)             // 03
		Aadd(aRetorno, SA1->A1_CGC)             // 04
		Aadd(aRetorno, SA1->A1_NOME)            // 05
		Aadd(aRetorno, AllTrim(SA1->A1_INSCRM)) // 06
		Aadd(aRetorno, FisGetEnd(SA1->A1_END))  // 07
		Aadd(aRetorno, SA1->A1_COMPLEM)         // 08
		Aadd(aRetorno, SA1->A1_BAIRRO)          // 09
		Aadd(aRetorno, AllTrim(SA1->A1_EST))    // 10
		Aadd(aRetorno, SA1->A1_CEP)             // 11
		Aadd(aRetorno, SA1->A1_DDD)             // 12
		Aadd(aRetorno, SA1->A1_TEL)             // 13
		Aadd(aRetorno, SA1->A1_EMAIL)           // 14
		Aadd(aRetorno, SA1->A1_PAIS)            // 15
		Aadd(aRetorno, AllTrim(SA1->A1_PESSOA)) // 16
	Else
		DbSelectArea("SA2")
		DbSetOrder(1)
		DbSeek(xFilial("SA2")+SF2->F2_CLIENTE+SF2->F2_LOJA)
		Aadd(aRetorno, SA2->A2_NATUREZ)         // 01
		Aadd(aRetorno, AllTrim(SA2->A2_COD_MUN))// 02
		Aadd(aRetorno, SA2->A2_MUN)             // 03
		Aadd(aRetorno, SA2->A2_CGC)             // 04
		Aadd(aRetorno, SA2->A2_NOME)            // 05
		Aadd(aRetorno, AllTrim(SA2->A2_INSCRM)) // 06
		Aadd(aRetorno, FisGetEnd(SA2->A2_END))  // 07
		Aadd(aRetorno, SA2->A2_COMPLEM)         // 08
		Aadd(aRetorno, SA2->A2_BAIRRO)          // 09
		Aadd(aRetorno, AllTrim(SA2->A2_EST))    // 10
		Aadd(aRetorno, SA2->A2_CEP)             // 11
		Aadd(aRetorno, SA2->A2_DDD)             // 12
		Aadd(aRetorno, SA2->A2_TEL)             // 13
		Aadd(aRetorno, SA2->A2_EMAIL)           // 14
		Aadd(aRetorno, SA2->A2_PAIS)            // 15
		Aadd(aRetorno, AllTrim(SA2->A2_TIPO))   // 16
	EndIf
Return aRetorno
Static Function aRPS(nList, aSoma)
	Local aRetorno   := {}
	Local cTiptrib   := "4"
	Local cNatTrib   := AllTrim(cOSimpNac)
	Local nPis       := 0
	Local nCof       := 0
	Local nInss      := Iif(SF2->F2_BASEINS > 0, SF2->F2_VALINSS, 0)
	Local nCsl       := 0
	Local cDescServ  := ""
	Local cInMPrest  := StrTran(StrTran(SM0->M0_INSCM, "-", ""), "/", "")
	Local aTomador   := aINFTOMADOR()
	local lNFEDESC  := SuperGetMV("MV_NFEDESC", .F.,.F.)
	local cDESCC5   := '' // "SC5->"+alltrim(SuperGetMV("MV_CMPUSR", .F.,""))
	Local aCMPUSR	:= StrTokArr( GetNewPar("MV_CMPUSR",""), "|" )	
	DbSelectArea("SC5")
	DbSetOrder(1)
	DbSeek(xFilial("SC5")+ (cAD2)->D2_PEDIDO)
	DbSelectArea("SX5")
	DbSetOrder(1)
	If DbSeek(xFilial("SX5")+"60"+RetFldProd(SB1->B1_COD, "B1_CODISS"))
		if !(lNFEDESC)
			cDescServ := alltrim(SX5->X5_DESCRI)
           	IF len(aCMPUSR) > 0  
				cDESCC5 := aCMPUSR[1]  
			EndIf 
			If !Empty(cDESCC5) .and. SC5->(FieldPos(cDESCC5)) > 0 .and. !Empty(&("SC5->"+cDESCC5))
				cDescServ += &("SC5->"+cDESCC5) 
			endif	
		else
			cDescServ := alltrim(SX5->X5_DESCRI)
		endif
	EndIf
	cDescServ := FwNoAccent(cDescServ)
	cDescServ := FwCutOff(cDescServ,.T.)
	nTServicos += aSoma[1][4]
	nTBaseCalc += aSoma[1][3]
	If nList > 0
		aadd(aRetorno, {AllTrim( AJUSTAVAL(Iif((cAD2)->D2_TIPO$"IP", 0, aSoma[1][1]), 14, 2))      , "ValorUnitarioServico"})
		aadd(aRetorno, {AllTrim( cDescServ )                                                 , "DiscriminacaoServico"})
		aadd(aRetorno, {AllTrim( aSoma[1][5] )                                               , "QuantidadeServicos"})
		aadd(aRetorno, {AllTrim( (cAD2)->D2_UM )                                             , "UnidadeServico"})
		aadd(aRetorno, {AllTrim( AJUSTAVAL(aSoma[1][4], 14, 2) )                             , "ValorServicos"})
		aadd(aRetorno, {AllTrim( AJUSTAVAL(aSoma[1][1], 14, 2) )                             , "ValorLiquidoServico"})
		aadd(aRetorno, {AllTrim( aSoma[1][6] )                                               , "CodigoItemListaServico"})
		aadd(aRetorno, {AllTrim( RetFldProd(SB1->B1_COD, "B1_CNAE") )                         , "CodigoCnae"})
		aadd(aRetorno, {AllTrim( AJUSTAVAL(nIss, 15, 2) )                                     , "ValorIss"})
		aadd(aRetorno, {AllTrim( U_SLNFSUFI(aTomador[10]) + aTomador[2] )                     , "CodigoCidadePrestacao"})
		aadd(aRetorno, {AllTrim( AJUSTAVAL(nAliqu, 5, 2) )                                         , "AliquotaServico"})
		aadd(aRetorno, {AllTrim( AJUSTAVAL((cAD2)->D2_BASEISS, 14, 2) )                            , "BaseCalculo"})
		aadd(aRetorno, {AllTrim( AJUSTAVAL(Iif((cAF3)->F3_RECISS$"1S",(cAF3)->F3_VALICM,0),14,2) ) , "ValorISSRetido"})
		Return aRetorno
	EndIf
	DbSelectArea("SED")
	DbSetOrder(1)
	DbSeek(xFilial("SED")+aTomador[1])
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek(xFilial("SF4")+(cAD2)->D2_TES)
	If !Empty(SF4->F4_ISSST) .And. VALTYPE(SF4->F4_ISSST) == "N"
		TIPNATTRIB(SF4->F4_ISSST, @cTiptrib, @cNatTrib)
	EndIf
	If !Empty(SF2->F2_DUPL)
		IMPOSTONFS(@nPis, @nCof, @nCsl)
	EndIf
	aadd(aRetorno, {AllTrim( STR(Val(SF2->F2_DOC)) )                                     , "NumeroRps"})
	aadd(aRetorno, {AllTrim( SF2->F2_SERIE )                                                   , "SerieRps"})
	aadd(aRetorno, {"1"                                                                  , "TipoRps"})
	aadd(aRetorno, {AllTrim( DTOC(SF2->F2_EMISSAO) + " " + Time() )                            , "DataEmissao"})
	aadd(aRetorno, {AllTrim( cOSimpNac )                                                    , "OptanteSimplesNacional"})
	aadd(aRetorno, {AllTrim( cIncCult )                                                     , "IncentivadorCultural"})
	aadd(aRetorno, {"1"                                                                     , "SituacaoNota"})
	aadd(aRetorno, {AllTrim( cTiptrib )                                                     , "TipoTributacao"})
	aadd(aRetorno, {AllTrim( cNatTrib )                                                     , "NaturezaTributacao"})
	aadd(aRetorno, {AllTrim( cRegmEsp )                                                     , "RegimeEspecialTributacao"})
	aadd(aRetorno, {AllTrim( SF2->F2_NFSUBST )                                            , "NumeroRpsSubstituido"})
	aadd(aRetorno, {AllTrim( SF2->F2_SERSUBS )                                             , "SerieRpsSubstituido"})
	aadd(aRetorno, {""                                                                     , "TipoRpsSubstituido"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(aSoma[1][4], 14, 2) )                                   , "ValorServicos"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(aSoma[1][2], 14, 2) )                    , "ValorDeducoes"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(nPis, 14, 2) )                                        , "ValorPIS"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(nCof, 14, 2) )                                        , "ValorCOFINS"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(nInss, 14, 2) )                                        , "ValorINSS"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(SF2->F2_VALIRRF, 14, 2) )                               , "ValorIR"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(nCsl, 14, 2) )                                     , "ValorCSLL"})
	aadd(aRetorno, {AllTrim( Iif(Empty((cAF3)->F3_RECISS), "2", (cAF3)->F3_RECISS) )           , "IssRetido"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(nIss, 15, 2) )                                     , "ValorIss"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(Iif((cAF3)->F3_RECISS$"1S",(cAF3)->F3_VALICM,0),14,2) ) , "ValorISSRetido"})
	aadd(aRetorno, {"0"                                                                     , "OutrasRetencoes"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(aSoma[1][3], 14, 2) )                                   , "BaseCalculo"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(aSoma[1][4]-nPis-nCof-nInss-nInss-nCsl-nIss,14,2) )     , "ValorLiquidoNfse"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(nDescIn, 12, 2) )                                 , "DescontoIncondicionado"})
	aadd(aRetorno, {"0"                                                                     , "DescontoCondicionado"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(nAliqu, 5, 2) )                                         , "AliquotaISS"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(SED->ED_PERCPIS * 100, 5, 2) )                     , "AliquotaPIS"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(SED->ED_PERCCOF * 100, 5, 2) )                     , "AliquotaCOFINS"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(SED->ED_PERCINS * 100, 5, 2) )                     , "AliquotaINSS"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(SED->ED_PERCIRF * 100, 5, 2) )                     , "AliquotaIR"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(SED->ED_PERCCSL * 100, 5, 2) )                       , "AliquotaCSLL"})
	aadd(aRetorno, {AllTrim( aSoma[1][6] )                                                 , "CodigoItemListaServico"})
	aadd(aRetorno, {AllTrim( RetFldProd(SB1->B1_COD, "B1_CNAE") )                         , "CodigoCnae"})
	aadd(aRetorno, {AllTrim( aSoma[1][7] )                                               , "CodigoTributacaoMunicipio"})
	aadd(aRetorno, {AllTrim( cDescServ )                                                 , "DiscriminacaoServico"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(Iif(SF2->F2_TIPOCLI $ "F", SF2->F2_TOTIMP, 0), 14, 2) ) , "ValorCargaTributaria"})
	aadd(aRetorno, {AllTrim( U_SLNFSUFI(aTomador[10]) + aTomador[2] )                     , "CodigoCidadePrestacao"})
	aadd(aRetorno, {AllTrim( aTomador[3] )                                                 , "DescricaoCidadePrestacao"})
	aadd(aRetorno, {AllTrim( SM0->M0_CGC )                                                 , "CpfCnpjPrestador"})
	aadd(aRetorno, {AllTrim( cInMPrest )                                                 , "InscricaoMunicipalPrestador"})
	aadd(aRetorno, {AllTrim( cRazaoSoc )                                                 , "RazaoSocialPrestador"})
	aadd(aRetorno, {AllTrim( SM0->M0_CEPENT )                                             , "CepPrestador"})
	aadd(aRetorno, {AllTrim( SM0->M0_ENDCOB )                                             , "EnderecoPrestador"})
	aadd(aRetorno, {AllTrim( aTomador[4] )                                                 , "CpfCnpjTomador"})
	aadd(aRetorno, {AllTrim( aTomador[5] )                                                 , "RazaoSocialTomador"})
	aadd(aRetorno, {Iif(Upper(aTomador[6]) == 'ISENTO', "", aTomador[6])                  , "InscricaoMunicipalTomador"})
	aadd(aRetorno, {""                                                                     , "InscricaoEstadualTomador"})
	aadd(aRetorno, {""                                                                     , "TipoLogradouroTomador"})
	aadd(aRetorno, {AllTrim( aTomador[7][1] )                                             , "EnderecoTomador"})
	aadd(aRetorno, {AllTrim( aTomador[7][3] )                                             , "NumeroTomador"})
	aadd(aRetorno, {AllTrim( aTomador[8] )                                                 , "ComplementoTomador"})
	aadd(aRetorno, {AllTrim( aTomador[9] )                                                 , "BairroTomador"})
	aadd(aRetorno, {U_SLNFSUFI(aTomador[10]) + aTomador[2]                                     , "CodigoCidadeTomador"})
	aadd(aRetorno, {AllTrim( aTomador[3] )                                                 , "DescricaoCidadeTomador"})
	aadd(aRetorno, {AllTrim( aTomador[10] )                                                 , "UfTomador"})
	aadd(aRetorno, {AllTrim( aTomador[11] )                                                 , "CepTomador"})
	aadd(aRetorno, {AllTrim( aTomador[12] )                                                 , "DDDTomador"})
	aadd(aRetorno, {AllTrim( aTomador[13] )                                                 , "TelefoneTomador"})
	aadd(aRetorno, {AllTrim( aTomador[14] )                                                 , "EmailTomador"})
	aadd(aRetorno, {AllTrim( SF2->F2_NFSUBST )                                             , "NumeroNfseSubstituida"})
	aadd(aRetorno, {AllTrim( Iif(nAliqu <= 0, "C", "A") )                                 , "Operacao"})
	aadd(aRetorno, {AllTrim( aSoma[1][5] )                                               , "QuantidadeServicos"})
	aadd(aRetorno, {AllTrim( AJUSTAVAL(Iif((cAD2)->D2_TIPO$"IP", 0, aSoma[1][1]), 14, 2) )     , "ValorUnitarioServico"})
	aadd(aRetorno, {"SPEEDLEEF"                                                             , "IdentificadorSistemaLegado"})
	aadd(aRetorno, {Iif(aTomador[16] == "F", "1", "2")                                      , "TipoDocumentoTomador"})
	aadd(aRetorno, {AllTrim( Posicione("SYA", 1, xFilial("SYA")+aTomador[15], "YA_SISEXP") )   , "PaisTomador"})
	aadd(aRetorno, {AllTrim( cInceFisca )                                                 , "IncentivoFiscal"})
	aadd(aRetorno, {AllTrim( DTOC(SF2->F2_EMISSAO) )                                     , "Competencia"})
	aadd(aRetorno, {"1"                                                                     , "ExigibilidadeISS"})
	aadd(aRetorno, {AllTrim( SF2->F2_DOC )                                                 , "NumeroNfse"})
	aadd(aRetorno, {AllTrim( SF2->F2_SERIE )                                             , "SerieNfse"})
	aadd(aRetorno, {AllTrim( DTOC(SF2->F2_EMISSAO) )                                     , "DataEmissaoNfse"})
	aadd(aRetorno, {AllTrim( SM0->M0_COMPENT )                                             , "ComplementoPrestador"})
	aadd(aRetorno, {AllTrim( SM0->M0_BAIRENT )                                             , "BairroPrestador"})
	aadd(aRetorno, {AllTrim( SM0->M0_CODMUN )                                             , "CodigoCidadePrestador"})
	aadd(aRetorno, {"Bairro"                                                             , "TipoBairroPrestador"})
	aadd(aRetorno, {AllTrim( SM0->M0_CIDENT )                                             , "DescricaoCidadePrestador"})
	aadd(aRetorno, {AllTrim( SM0->M0_NOMECOM )                                             , "NomeFantasiaPrestador"})
Return aRetorno

Static Function TIPNATTRIB(nISSST, cTiptrib, cNatTrib)
	If nISSST < 5 .Or. nISSST == 7
		Do Case
		Case AllTrim(nISSST) == 1; cTiptrib := "6"
		Case AllTrim(nISSST) == 2; cTiptrib := "7"
		Case AllTrim(nISSST) == 3; cTiptrib := "1"
		Case AllTrim(nISSST) == 4; cTiptrib := "2"
		Case AllTrim(nISSST) == 7; cTiptrib := "4"
		EndCase
	Else
		Do Case
		Case AllTrim(nISSST) == 5; cNatTrib := "4"
		Case AllTrim(nISSST) == 6; cNatTrib := "5"
		EndCase
	EndIf
Return Nil

Static Function AJUSTAVAL(xValor, nTam, nDec)
	Local cNovo := ""
	If ValType(xValor) == "N"
		cNovo := AllTrim(Str(xValor, nTam, nDec))
		cNovo := StrTran(cNovo, ",", ".")
	EndIf
Return cNovo
Static Function IMPOSTONFS(nImpPis, nImpCof, nImpCsl)
	Local aArea    := GetArea()
	Local cTipoPcc := "PIS','COF','CSL','CF-','PI-','CS-"
	Local cAE1     := GetNextAlias()
	BeginSql Alias cAE1
      COLUMN E1_VENCORI AS DATE
      SELECT E1_FILIAL,E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_VENCORI,E1_VALOR,E1_ORIGEM,E1_CSLL,E1_COFINS,E1_PIS
      FROM %Table:SE1% SE1
      WHERE SE1.E1_FILIAL = %xFilial:SE1%
      AND SE1.E1_PREFIXO = %Exp:SF2->F2_PREFIXO%
      AND SE1.E1_NUM = %Exp:SF2->F2_DUPL%
      AND ( (SE1.E1_TIPO = %Exp:MVNOTAFIS%) OR SE1.E1_TIPO IN (%Exp:cTipoPcc%) )
      AND SE1.%NotDel%
      ORDER BY %Order:SE1%
	EndSql
	While !Eof() .And. xFilial("SE1") == (cAE1)->E1_FILIAL .And. SF2->F2_PREFIXO == (cAE1)->E1_PREFIXO .And. SF2->F2_DOC == (cAE1)->E1_NUM
		If lNfsePcc
			If Alltrim((cAE1)->E1_TIPO) $ "NF"
				nImpPis += (cAE1)->E1_PIS
				nImpCof += (cAE1)->E1_COFINS
				nImpCsl += (cAE1)->E1_CSLL
			EndIf
		Else
			If  (cAE1)->E1_TIPO $ cTipoPcc
				If (cAE1)->E1_TIPO $ "PIS,PI-"
					nImpPis += (cAE1)->E1_VALOR
				ElseIf (cAE1)->E1_TIPO $ "COF,CF-"
					nImpCof += (cAE1)->E1_VALOR
				ElseIf (cAE1)->E1_TIPO $ "CSL,CS-"
					nImpCsl += (cAE1)->E1_VALOR
				EndIf
			EndIf
		EndIf
		dbSkip()
	EndDo
	dbCloseArea()
	RestArea(aArea)
Return Nil
Static Function AUXIMPOSTO(nVlIss, nVlDesI, nVlAlq)
	Local aArea := GetArea()
	Local lRet  := .T.
	If !lAglutina
		nVlIss  := 0
		nVlDesI := 0
		nVlAlq  := 0
	EndIf
	DbSelectArea("CD2")
	DbSetOrder(Iif(!(cAD2)->D2_TIPO $ "DB", 1, 2))
	DbSeek(xFilial("CD2")+"S"+SF2->F2_SERIE+SF2->F2_DOC+SF2->F2_CLIENTE+SF2->F2_LOJA+PadR((cAD2)->D2_ITEM,4)+(cAD2)->D2_COD)
	While !Eof() .And. xFilial("CD2") == CD2->CD2_FILIAL .And. "S" == CD2->CD2_TPMOV .And. SF2->F2_SERIE == CD2->CD2_SERIE .And. SF2->F2_DOC == CD2->CD2_DOC;
			.And. SF2->F2_CLIENTE == IIF(!(cAD2)->D2_TIPO $ "DB", CD2->CD2_CODCLI, CD2->CD2_CODFOR) .And. SF2->F2_LOJA == IIF(!(cAD2)->D2_TIPO $ "DB", CD2->CD2_LOJCLI, CD2->CD2_LOJFOR);
			.And. (cAD2)->D2_ITEM == SubStr(CD2->CD2_ITEM, 1, Len((cAD2)->D2_ITEM)) .And. (cAD2)->D2_COD == CD2->CD2_CODPRO
		Do Case
		Case AllTrim(CD2->CD2_IMP) == "ISS"
			If nVlAlq > 0
				If nVlAlq == nAliqISS(CD2->CD2_ALIQ)
					nVlIss += CD2->CD2_VLTRIB
					nVlDesI += (cAD2)->D2_DESCON
				Else
					lRet := .F.
				EndIf
			Else
				nVlAlq  := nAliqISS(CD2->CD2_ALIQ)
				nVlIss  := CD2->CD2_VLTRIB
				nVlDesI := (cAD2)->D2_DESCON
			EndIf
			Exit
		EndCase
		dbSkip()
	EndDo
	dbCloseArea()
	RestArea(aArea)
Return lRet
Static Function aLote()
	Local aRetorno   := {}
	Local nNumLote   := 0
	Local nTotalDevs := 0
	If (nNumLote := REGSPEED()) > 0
		nTotalDevs := (cAF3)->F3_ISSSUB+(cAF3)->F3_ISSMAT
		aadd(aRetorno, { AllTrim( STR(nNumLote) )               , "NumeroLote"})
		aadd(aRetorno, { AllTrim( SM0->M0_CGC )                 , "CPFCNPJRemetente"})
		aadd(aRetorno, { AllTrim( SM0->M0_INSCM )               , "InscricaoMunicipalRemetente"})
		aadd(aRetorno, { AllTrim( cRazaoSoc )                   , "RazaoSocialRemetente"})
		aadd(aRetorno, { ''                                  , "QuantidadeRps"})
		aadd(aRetorno, { AllTrim( SM0->M0_CODMUN )             , "CodigoCidadeRemetente"})
		aadd(aRetorno, { ''                                  , "Transacao"})
		aadd(aRetorno, { AllTrim( DTOC(SF2->F2_EMISSAO) )       , "DataInicio"})
		aadd(aRetorno, { AllTrim( DTOC(SF2->F2_EMISSAO) )       , "DataFim"})
		aadd(aRetorno, { ''                                   , "Versao"})
		aadd(aRetorno, { ''                                  , "MetodoEnvio"})
		aadd(aRetorno, { AllTrim( AJUSTAVAL(nTServicos, 14, 2) ), "ValorTotalServicos"})
		aadd(aRetorno, { AllTrim( AJUSTAVAL(nTotalDevs, 14, 2) ), "ValorTotalDeducoes"})
		aadd(aRetorno, { AllTrim( AJUSTAVAL(nTBaseCalc, 14, 2) ), "ValorTotalBaseCalculo"})
	EndIf
Return aRetorno
Static Function REGSPEED()
	Local aArea    := GetArea()
	Local cAYa2    := "YA2"
	Local nProxND  := 0
	Local lOk      := .T.
	Local cSQL     := ""
	Local cArea    := ""
	If !ChkFile(cAYa2, .T.)
		Sleep(10000)
		If !ChkFile(cAYa2, .T.)
			lOk := .F.; ConOut("[INFO][SPEEDLEEFNFS][SPEED09][NAO CONSEGUIU ABRIR TABELA " + cAYa2 + "]")
		EndIf
	EndIf
	If lOk
		dbSelectArea(cAYa2)
		dbSetOrder(1)
		cSQL := "Select Max(CAST(YA2_LOTE AS NUMERIC)) AS MLOTE From " + RetSqlName("YA2")
		cSQL += " Where D_E_L_E_T_ <> '*' And YA2_FILIAL = '" + xFilial(cAYa2) + "'"
		cSQL := ChangeQuery(cSQL)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cSQL), (cArea := GetNextAlias()), .F., .T. )
		If (cArea)->(!EOF())
			nProxND := (cArea)->(MLOTE)
		EndIf
		nProxND := nProxND + 1
		If RecLock(cAYa2, .T.)
			(cAYa2)->YA2_FILIAL := xFilial("SF3")
			(cAYa2)->YA2_LOTE   := AllTrim(STR(nProxND))
			(cAYa2)->YA2_DATA   := Date()
			MsUnlock()
		Else
			nProxND := 0; ConOut("[INFO][SPEEDLEEFNFS][SPEED09][NAO CONSEGUIU INSERIR REGISTRO NA TABELA " + cAYa2 + "] ")
		EndIf
	EndIf
	If Select(cAYa2) <> 0
		dbCloseArea()
	EndIf
	RestArea(aArea)
Return nProxND
Static Function UPSPEED(cLote)
	Local aAlias   := GetArea()
	Local cAYa2    := "YA2"
	Local lRet     := .F.
	dbSelectArea(cAYa2)
	dbSetOrder(1)
	If dbSeek(xFilial(cAYa2)+cLote)
		If Reclock(cAYa2, .F.)
			(cAYa2)->YA2_DOC    := SF2->F2_DOC
			(cAYa2)->YA2_SERIE  := SF2->F2_SERIE
			(cAYa2)->YA2_CLIENT := SF2->F2_CLIENTE
			(cAYa2)->YA2_LOJA   := SF2->F2_LOJA
			Msunlock()
			lRet := .T.
		EndIf
	EndIf
	RestArea(aAlias)
Return lRet
Static Function nAliqISS(AliqISS)
Return Iif(AliqISS <= 0, (cAD2)->D2_ALIQISS, AliqISS)
