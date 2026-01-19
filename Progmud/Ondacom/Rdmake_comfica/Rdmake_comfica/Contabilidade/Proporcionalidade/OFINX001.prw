#include 'Protheus.ch'
#include 'topConn.ch'

/*/OFINX001
Função que prepara os Dados para o Recalculo de
Impostos PIS e COFINS, Cumulativo e Não Cumulativo
E cadastra na Tabela da Rotina

@Author : Cleiton Costa
@Since  : 10/03/2025
/*/
User Function OFINX001()
	Local aParamBox := {}
	Local aParamRet := {}
	Local lRet      := .T.
	Local dDataDe   := Date()
	Local dDataAte  := Date()

	aAdd(aParamBox,{1,"Periodo De"  ,FirstDay(dDatabase) ,"@D","","","",50,.F.}) //Tipo data  - MV_PAR01
	aAdd(aParamBox,{1,"Periodo Até" ,         dDatabase  ,"@D","","","",50,.F.}) //Tipo data  - MV_PAR02

	While .T.
		lRet := .T.

		if Parambox(aParambox,"Parametros",@aParamRet,,,,,,,,,.T.)

			///Verifica se Data De está vazia
			if AllTrim(DToC(MV_PAR01)) == "/  /"
				MsgAlert("A Data De está vazia! Favor informar Data De.","Atenção")
				lRet := .F.
			Else

				///Verifica se Data Até está vazia
				if AllTrim(DToC(MV_PAR02)) == "/  /"
					MsgAlert("A Data Até está vazia! Favor informar Data Até.","Atenção")
					lRet := .F.
				Else

					///Verifica se Data De é Maior que Data Até
					if MV_PAR01 > MV_PAR02
						MsgAlert("A Data De é maior que Data Até! Favor verifique o valor informado.","Atenção")
						lRet := .F.
					Endif
				Endif
			Endif

			///Se estiver Preenchido corretamente
			if lRet
				dDataDe  := MV_PAR01
				dDataAte := MV_PAR02
				Processa( { || lRet := PesqDados(dDataDe,dDataAte) }, 'Processando Itens...', 'Aguarde...')

				///Se Deu Certo, sai da rotina
				if lRet
					Exit
				Endif
			Endif
		Else
			MsgAlert("Parametros não informados.","Atenção")
			Exit
		Endif
	EndDo
Return



/*/OFINX001
	Função que Pesquisa os dados de acordo com a competencia informada
	E cadastra na tabela da rotina de Recalculo de Impostos
	@Author : Cleiton Costa
	@Since  : 10/03/2025
/*/
Static Function PesqDados(dDataDe,dDataAte)

	///Variaveis Gerais
	Local cQrySFT  := ""
	Local cQryCT2  := ""
	Local cQryEst  := ""
	Local cZZJNum  := ""
	Local lRet     := .T.
	Local lNfCanc  := .F.
	Local nI       :=  0

	///Variaveis do Calculo Percentual
	Local cCodISS  := SuperGetMV("OC_CODISS",.F.,"0702")
	Local nCumu    := 0
	Local nNaoCumu := 0
	Local nTotal   := 0
	Local nPercC   := 0
	Local nPercN   := 0

	///Variaveis da Reversão
	Local cCPIS     := SuperGetMV("OC_CPIS"   ,.F.,"113010070004"         ) //<== Conta PIS
	Local cCCofins  := SuperGetMV("OC_CCOFINS",.F.,"113010070005"         ) //<== Conta COFINS
	Local cLPNorm   := SuperGetMV("OC_LPNORM" ,.F.,"650"                  ) //<== LP Normal
	Local cLPRateio := SuperGetMV("OC_LPRATEI",.F.,"651"                  ) //<== LP Rateio
	Local cLPENorm  := SuperGetMV("OC_LPENORM",.F.,"655"                  ) //<== LP Estorno Normal
	Local cLPERatei := SuperGetMV("OC_LPERAT" ,.F.,"656"                  ) //<== LP Estorno Rateio
	Local cNotSer   := ""                                                   //<== Nota + Serie vinda do CT2_KEY
	Local cHist     := ""                                                   //<== Histórico de Reversão
	Local cLote     := SuperGetMV("OC_LOTEREC",.F.,"LOTE")
	Local cSBLote   := SuperGetMV("OC_SLOTREC",.F.,"SUB-LOTE")
	Local aCFOP     := Separa(SuperGetMV("OC_CFOP"   ,.F.,"5933;6933"),";") //<== CFOP SFT
	Local cCFOP     := ""


	////////////////////////////////
	/// Prepara Texto das Contas ///
	////////////////////////////////

	For nI := 1 To Len(aCFOP)

		///Se For a primeira Conta e o Vetor for maior que 1
		If Empty(AllTrim(cCFOP)) .And. Len(aCFOP) > 1
			cCFOP += "( '" + aCFOP[nI] + "', "

			///Se Vetor só tiver 1 Conta
		ElseIf Empty(AllTrim(cCFOP)) .And. Len(aCFOP) == 1
			cCFOP += "( '" + aCFOP[nI] + "') "

			///Se for a ultima Conta do Vetor
		Elseif nI == Len(aCFOP)
			cCFOP += "'" + aCFOP[nI] + "') "

			///Se não for a primeira, nem a ultima Conta do Vetor
		Else
			cCFOP += "'" + aCFOP[nI] + "', "

		Endif
	Next nI

	// Considera notas canceladas ou não //


	If MsgYesNo("Considerar Notas Canceladas no cálculo do cumulativo?", "Confirma?")
		lNfCanc := .T.
	Else
		lNfCanc := .F.
	EndIf


	//////////////////////////
	/// Busca Dados da SFT ///
	//////////////////////////

	///Se tabela aberta, Fecha tabela
	if Select("QRYSFT") > 0
		QRYSFT->(DbCloseArea())
	Endif

	///Query buscando os dados
	cQrySFT := " SELECT FT_EMISSAO, FT_VALCONT, FT_CODISS, FT_DTCANC "
	cQrySFT += " FROM "+RetSQLName("SFT")+" AS SFT "
	cQrySFT += " WHERE FT_FILIAL = '"+xFilial("SFT")+"' "
	cQrySFT += " AND FT_EMISSAO BETWEEN '"+DToS(dDataDe)+"' AND '"+DToS(dDataAte)+"' "
	cQrySFT += " AND FT_TIPOMOV = 'S' "
	cQrySFT += " AND FT_NFELETR <> '' "
	cQrySFT += " AND FT_CFOP IN "+cCFOP+" "
	cQrySFT += " AND SFT.D_E_L_E_T_ <> '*' "
	cQrySFT := ChangeQuery(cQrySFT)

	TcQuery cQrySFT New Alias "QRYSFT"

	While QRYSFT->(!EOF())

		///Cumulativo
		If AllTrim(QRYSFT->FT_CODISS) $ cCodISS

			///Se Data de Cancelamento estiver preenchida
			if !(Empty(AllTrim(QRYSFT->FT_DTCANC)))

				///Se Data de Cancelamento Não for Maior que Data De  e menor que Data Até
				IF !(STOD(QRYSFT->FT_DTCANC) > dDataDe .And. STOD(QRYSFT->FT_DTCANC) < dDataAte )
					If lNfCanc
						nCumu += QRYSFT->FT_VALCONT
					EndIf
				Endif
			Else
				nCumu += QRYSFT->FT_VALCONT
			Endif

			///Não Cumulativo
		Else

			///Se Data de Cancelamento estiver preenchida
			if !(Empty(AllTrim(QRYSFT->FT_DTCANC)))

				///Se Data de Cancelamento Não for durante o Periodo, Considera Nota
				IF !(STOD(QRYSFT->FT_DTCANC) > dDataDe .And. STOD(QRYSFT->FT_DTCANC) < dDataAte )
					If lNfCanc
						nNaoCumu += QRYSFT->FT_VALCONT
					EndIf
				Endif
			Else
				nNaoCumu += QRYSFT->FT_VALCONT
			Endif
		Endif
		QRYSFT->(DbSkip())
	EndDo
	QRYSFT->(DbCloseArea())

	nTotal := nCumu + nNaoCumu                   //<== Calcula Total
	nPercC := (Round((nCumu   /nTotal),4)) * 100 //<== Percentual Cumulativo
	nPercN := (Round((nNaoCumu/nTotal),4)) * 100 //<== Percentual Não Cumulativo

	///Se não encontrar Notas de Saida nesse Periodo
	if nTotal == 0
		MsgAlert("Não foram encontradas Notas Fiscais de Saida, para o periodo informado."+Chr(13)+Chr(10)+;
			"Favor selecionar outro periodo.","Atenção")
		lRet := .F.
		Return lRet
	Endif

	////////////////////////////////////////////
	/// Salva Dados do Periodo e Percentuais ///
	////////////////////////////////////////////

	ZZK->(DBSetOrder(1))
	if !(ZZK->(DbSeek( cFilAnt + DToS(dDataDe) + DToS(dDataAte) ))) //<== Se Não Existir o Periodo, cadastra

		Reclock("ZZK",.T.)
		ZZK->ZZK_FILIAL := cFilAnt
		ZZK->ZZK_DATDE  := dDataDe
		ZZK->ZZK_DATATE := dDataAte
		ZZK->ZZK_PCUMU  := nPercC
		ZZK->ZZK_PNCUMU := nPercN
		ZZK->(MsUnlock())
	Endif



	///////////////////////////////////////////////////
	/// Busca Dados das Notas de Entrada no Periodo ///
	///////////////////////////////////////////////////

	///Se tabela aberta, fecha tabela
	if Select("QRYCT2") > 0
		QRYCT2->(DBCloseArea())
	Endif

	cQryCT2 := " SELECT R_E_C_N_O_ AS RecCT2 FROM "+RetSQLName("CT2")+" AS CT2 "
	cQryCT2 += " WHERE CT2_DATA BETWEEN '"+DToS(dDataDe)+"' AND '"+DToS(dDataAte)+"' "
	cQryCT2 += " AND CT2_DC = '3' "
	cQryCT2 += " AND CT2_DEBITO IN ( '"+cCPIS+"','"+cCCofins+"' ) "
	cQryCT2 += " AND CT2_LP IN ( '"+cLPNorm+"','"+cLPRateio+"' ) "
	cQryCT2 += " AND CT2_ESTCAN <> 'S' "
	cQryCT2 += " AND CT2.D_E_L_E_T_ <> '*' "
	cQryCT2 := ChangeQuery(cQryCT2)

	TcQuery cQryCT2 New Alias "QRYCT2"

	While QRYCT2->(!EOF())

		//////////////////////////////////////
		/// Verifica se Nota foi Estornada ///
		//////////////////////////////////////

		CT2->(DbGoTo(QRYCT2->RecCT2)) //<== Posiciona no Registro

		cNotSer := SubStr(CT2->CT2_KEY,3,(TamSx3("F1_DOC")[1] + TamSx3("F1_SERIE")[1])) //<== Recebe Doc e Serie da KEY

		///Se tabela Aberta, Fecha tabela
		//if Select("QRYEST") > 0
		//	QRYEST->(DBCloseArea())
		//Endif
		/*
		cQryEst := " SELECT CT2_DOC, CT2_DC, CT2_DEBITO, CT2_CREDIT, CT2_VALOR, CT2_KEY, CT2_LP "
		cQryEst += " FROM "+RetSQLName("CT2")+" AS CT2 "
		cQryEst += " WHERE CT2_FILIAL = '"+CT2->CT2_FILIAL+"' "
		cQryEst += " AND CT2_DATA BETWEEN '"+DToS(dDataDe)+"' AND '"+DToS(dDataAte)+"' "
		cQryEst += " AND CT2_DC = '3' "
		cQryEst += " AND CT2_CREDIT IN ( '"+cCPIS+"','"+cCCofins+"' ) "
		cQryEst += " AND CT2_LP IN ( '"+cLPENorm+"','"+cLPERatei+"' ) "
		cQryEst += " AND CT2_KEY LIKE '%"+cNotSer+"%' "
		cQryEst += " AND CT2.D_E_L_E_T_ <> '*' "
		cQryEst := ChangeQuery(cQryEst)

		TcQuery cQryEst New Alias "QRYEST"

		if QRYEST->(EOF()) //<== Se Não tiver Estorno da Nota
		*/
		///Verifica se é PIS
		if AllTrim(CT2->CT2_DEBITO) == cCPIS

			///Se não importado, Inclui
			ZZJ->(DBSetOrder(2))
			if !(ZZJ->(DbSeek( CT2->CT2_FILIAL + DToS(CT2->CT2_DATA) + CT2->CT2_DOC + CT2->CT2_LINHA )))

				/////////////////////////
				/// Prepara Histórico ///
				/////////////////////////

				SF1->(DBSetOrder(1))
				IF SF1->(DbSeek( CT2->CT2_FILIAL + PadR(SubStr(cNotSer,1,TamSx3("F1_DOC")[1]),TamSx3("F1_DOC")[1]) + ;
						PadR(SubStr(cNotSer,TamSx3("F1_DOC")[1]+1,TamSx3("F1_SERIE")[1]),TamSx3("F1_SERIE")[1]) ))
					SA2->(DBSetOrder(1))
					if SA2->(DbSeek( xFilial("SA1") + SF1->F1_FORNECE + SF1->F1_LOJA ))
						cHist := PadR(("REV.VLR.PIS RECUP.NF."+AllTrim(SF1->F1_DOC)+"_"+AllTrim(SA2->A2_NOME)+"."),TamSx3("CT2_HIST")[1])
					Endif
				Else
					cHist := PadR("REV.VLR.PIS RECUP.NF.",TamSx3("CT2_HIST")[1])
				Endif

				cZZJNum := U_ZZJNUM() //<== Puxa proxima numeração

				///Inclui Registro
				Reclock("ZZJ",.T.)
				ZZJ->ZZJ_FILIAL := CT2->CT2_FILIAL
				ZZJ->ZZJ_COD    := cZZJNum
				ZZJ->ZZJ_DATA   := CT2->CT2_DATA
				ZZJ->ZZJ_LOTE   := cLote
				ZZJ->ZZJ_SBLOTE := cSBLote
				ZZJ->ZZJ_DOC    := CT2->CT2_DOC
				ZZJ->ZZJ_LINHA  := CT2->CT2_LINHA
				ZZJ->ZZJ_MOEDLC := CT2->CT2_MOEDLC
				ZZJ->ZZJ_DC     := CT2->CT2_DC
				ZZJ->ZZJ_DEBITO := CT2->CT2_CREDIT                        //<== Debito recebe o Credito
				ZZJ->ZZJ_CREDIT := CT2->CT2_DEBITO                        //<== Credito recebe o Debito
				ZZJ->ZZJ_VAL100 := CT2->CT2_VALOR                         //<== Valor 100%
				ZZJ->ZZJ_PERCEN := nPercC                                 //<== Percentual Cumulativo
				ZZJ->ZZJ_VALOR  := Round(((CT2->CT2_VALOR/100)*nPercC),2) //<== Valor com Percentual
				ZZJ->ZZJ_ORIGEM := CT2->CT2_ORIGEM
				ZZJ->ZZJ_HP     := CT2->CT2_HP
				ZZJ->ZZJ_CONVER := "11"//CT2->CT2_CONVER
				ZZJ->ZZJ_HIST   := cHist                                   //<== Histórico de Reversão
				ZZJ->ZZJ_CCD    := CT2->CT2_CCC                            //<== Debito recebe o Credito
				ZZJ->ZZJ_ITEMD  := CT2->CT2_ITEMC                          //<== Debito recebe o Credito
				ZZJ->ZZJ_EMPORI := CT2->CT2_EMPORI
				ZZJ->ZZJ_FILORI := CT2->CT2_FILORI
				ZZJ->ZZJ_TPSALD := CT2->CT2_TPSALD
				ZZJ->ZZJ_SEQUEN := CT2->CT2_SEQUEN
				ZZJ->ZZJ_MANUAL := CT2->CT2_MANUAL
				ZZJ->ZZJ_ROTINA := 'OFINP001'
				ZZJ->ZZJ_AGLUT  := CT2->CT2_AGLUT
				ZZJ->ZZJ_LP     := CT2->CT2_LP
				ZZJ->ZZJ_SEQHIS := CT2->CT2_SEQHIS
				ZZJ->ZZJ_SEQLAN := CT2->CT2_SEQLAN
				ZZJ->ZZJ_VLR01  := Round(((CT2->CT2_VALOR/100)*nPercC),2) //<== Valor com Percentual
				ZZJ->ZZJ_CRCONV := CT2->CT2_CRCONV
				ZZJ->ZZJ_KEY    := CT2->CT2_KEY
				ZZJ->ZZJ_DTCV3  := CT2->CT2_DTCV3
				ZZJ->ZZJ_INCONS := ""//CT2->CT2_INCONS
				ZZJ->ZZJ_STATUS := "0"                                      //<== Disponivel
				ZZJ->(MsUnlock())
			Endif

			///Verifica se é COFINS
		Elseif AllTrim(CT2->CT2_DEBITO) == cCCofins

			///Se não importado, Inclui
			ZZJ->(DBSetOrder(2))
			if !(ZZJ->(DbSeek( CT2->CT2_FILIAL + DToS(CT2->CT2_DATA) + CT2->CT2_DOC + CT2->CT2_LINHA )))

				/////////////////////////
				/// Prepara Histórico ///
				/////////////////////////

				SF1->(DBSetOrder(1))
				IF SF1->(DbSeek( CT2->CT2_FILIAL + PadR(SubStr(cNotSer,1,TamSx3("F1_DOC")[1]),TamSx3("F1_DOC")[1]) + ;
						PadR(SubStr(cNotSer,TamSx3("F1_DOC")[1]+1,TamSx3("F1_SERIE")[1]),TamSx3("F1_SERIE")[1]) ))
					SA2->(DBSetOrder(1))
					if SA2->(DbSeek( xFilial("SA1") + SF1->F1_FORNECE + SF1->F1_LOJA ))
						cHist := PadR(("REV.VLR.COFINS RECUP.NF."+AllTrim(SF1->F1_DOC)+"_"+AllTrim(SA2->A2_NOME)+"."),TamSx3("CT2_HIST")[1])
					Endif
				Else
					cHist := PadR("REV.VLR.COFINS RECUP.NF.",TamSx3("CT2_HIST")[1])
				Endif

				cZZJNum := U_ZZJNUM() //<== Puxa proxima numeração

				///Inclui Registro
				Reclock("ZZJ",.T.)
				ZZJ->ZZJ_FILIAL := CT2->CT2_FILIAL
				ZZJ->ZZJ_COD    := cZZJNum
				ZZJ->ZZJ_DATA   := CT2->CT2_DATA
				ZZJ->ZZJ_LOTE   := cLote
				ZZJ->ZZJ_SBLOTE := cSBLote
				ZZJ->ZZJ_DOC    := CT2->CT2_DOC
				ZZJ->ZZJ_LINHA  := CT2->CT2_LINHA
				ZZJ->ZZJ_MOEDLC := CT2->CT2_MOEDLC
				ZZJ->ZZJ_DC     := CT2->CT2_DC
				ZZJ->ZZJ_DEBITO := CT2->CT2_CREDIT                         //<== Debito recebe o Credito
				ZZJ->ZZJ_CREDIT := CT2->CT2_DEBITO                         //<== Credito recebe o Debito
				ZZJ->ZZJ_VAL100 := CT2->CT2_VALOR                          //<== Valor 100%
				ZZJ->ZZJ_PERCEN := nPercC                                  //<== Percentual Cumulativo
				ZZJ->ZZJ_VALOR  := Round(((CT2->CT2_VALOR/100)*nPercC),2)  //<== Valor com Percentual
				ZZJ->ZZJ_ORIGEM := CT2->CT2_ORIGEM
				ZZJ->ZZJ_HP     := CT2->CT2_HP
				ZZJ->ZZJ_CONVER := "11"//CT2->CT2_CONVER
				ZZJ->ZZJ_HIST   := cHist                                   //<== Histórico de Reversão
				ZZJ->ZZJ_CCD    := CT2->CT2_CCC                            //<== Debito recebe o Credito
				ZZJ->ZZJ_ITEMD  := CT2->CT2_ITEMC                          //<== Debito recebe o Credito
				ZZJ->ZZJ_EMPORI := CT2->CT2_EMPORI
				ZZJ->ZZJ_FILORI := CT2->CT2_FILORI
				ZZJ->ZZJ_TPSALD := CT2->CT2_TPSALD
				ZZJ->ZZJ_SEQUEN := CT2->CT2_SEQUEN
				ZZJ->ZZJ_MANUAL := CT2->CT2_MANUAL
				ZZJ->ZZJ_ROTINA := 'OFINP001'
				ZZJ->ZZJ_AGLUT  := CT2->CT2_AGLUT
				ZZJ->ZZJ_LP     := CT2->CT2_LP
				ZZJ->ZZJ_SEQHIS := CT2->CT2_SEQHIS
				ZZJ->ZZJ_SEQLAN := CT2->CT2_SEQLAN
				ZZJ->ZZJ_VLR01  := Round(((CT2->CT2_VALOR/100)*nPercC),2) //<== Valor com Percentual
				ZZJ->ZZJ_CRCONV := CT2->CT2_CRCONV
				ZZJ->ZZJ_KEY    := CT2->CT2_KEY
				ZZJ->ZZJ_DTCV3  := CT2->CT2_DTCV3
				ZZJ->ZZJ_INCONS := ""//CT2->CT2_INCONS
				ZZJ->ZZJ_STATUS := "0"                                    //<== Disponivel
				ZZJ->(MsUnlock())
			Endif
		Endif

		///Possui Estorno
		//Else
		//	_cEstorn := "Possui Estorno" //cQryEst
		//Endif
		//QRYEST->(DBCloseArea())
		QRYCT2->(DbSkip())
	EndDo
	QRYCT2->(DBCloseArea())

	FWAlertSuccess("Dados do periodo de "+DToC(dDataDe)+" à "+DToC(dDataAte)+" importados com sucesso!","Sucesso")
Return lRet
