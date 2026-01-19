#Include "protheus.ch"
#include "rwmake.ch"
#include "topconn.ch"

#DEFINE MAXMENLIN  080                                                // Máximo de caracteres por linha de dados adicionais

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PE01NFESEFAZ  ºAutor ³Claudio H. Ferreira|Data ³  03/07/13  º±±
±±³Unidade   ³ TRS              ³ Contato ³ claudio.henrique@totvs.com.br ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³PE para customizacoes na NFe                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Totvs                                                       º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function PE01NFESEFAZ()

	Local aProd		:= PARAMIXB[1]
	Local cMensCli	:= PARAMIXB[2]
	Local cMensFis	:= PARAMIXB[3]
	Local aDest		:= PARAMIXB[4]
	Local aNota   	:= PARAMIXB[5]
	Local aInfoItem	:= PARAMIXB[6]
	Local aDupl		:= PARAMIXB[7]
	Local aTransp	:= PARAMIXB[8]
	Local aEntrega	:= PARAMIXB[9]
	Local aRetirada	:= PARAMIXB[10]
	Local aVeiculo	:= PARAMIXB[11]
	Local aReboque	:= PARAMIXB[12]
	Local aNfVincRur:= PARAMIXB[13]
	Local aEspVol	:= PARAMIXB[14]
	Local aNfVinc	:= PARAMIXB[15]
	Local aDetPag	:= PARAMIXB[16]
	Local aObsCont	:= PARAMIXB[17]

	Local aRetorno	:= {}
	Local _aMsgAdic := {}
	Local cDescPrd  := ""

	Local nI
	Local _i
	Local cMensSC5	
	Local cMensExp

	private _cTipoNfe:= iif(aNota[4] == "0", "E","S")	

	// u_showarray(PARAMIXB)

	// Inclui Mensagens adicionais
	dbSelectArea("SF4")
	SF4->(dbSetOrder(1))

	dbSelectArea("SB1")
	SB1->(dbSetOrder(1))

	dbSelectArea("SC5")
	SC5->(dbSetOrder(1))

	dbSelectArea("SC6")
	SC6->(dbSetOrder(1))

	dbSelectArea("SA3")
	SA3->(dbSetOrder(1))

	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))	

	dbSelectArea("SA4")
	SA4->(dbSetOrder(1))

	dbSelectArea("SA6")
	SA6->(dbSetOrder(1))

	dbSelectArea("SD2")
	SD2->(dbSetOrder(3))

	dbSelectArea("SD1")
	SD1->(dbSetOrder(1))

	_cMensCli 	:= Alltrim (cMensCli) + " "
	_cMensPed 	:= ""
	_cMensPCli 	:= ""
	_aFormulas 	:= {}
	_cRedesp	:= ""
	_cVend1		:= ""
	_cPortador	:= ""
	_cRedesp	:= ""
	_nD2AlqPis := 0
	_nD2ValPis := 0
	_nD2AlqCof := 0
	_nD2ValCof := 0
	_nF2ValPis := 0
	_nF2ValCof := 0
	cMenBkp := ""
	If _cTipoNfe = "S" //NF Saida
		For _i := 1 to Len(aInfoItem)	

			SF4->(DbSeek(xFilial("SF4") + aInfoItem[_i][3] ))
			SC5->(DbSeek(xFilial("SC5") + aInfoItem[_i][1] ))
			SC6->(DbSeek(xFilial("SC6") + aInfoItem[_i][1] + aInfoItem[_i][2] ))
			SB1->(DbSeek(xFilial("SB1") + SC6->C6_PRODUTO ))
			SA4->(DbSeek(xFilial("SA4") + SF2->F2_REDESP ))
			SA3->(DbSeek(xFilial("SA3") + SC5->C5_VEND1))
			SA6->(DbSeek(xFilial("SA6") + SC5->C5_BANCO))
			SA1->(DbSeek(xFilial("SA1") + SC5->C5_CLIENTE +SC5->C5_LOJACLI))
			SD2->(DbSeek(xFilial("SD2") + SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) + aProd[_i,02] + aInfoItem[_i][04] ))		

			// Descricao do produto 
			If ! Empty(SC6->C6_DESCRI)
				cDescPrd := UPPER(Alltrim(SC6->C6_DESCRI))
			Else
				cDescPrd := UPPER(Alltrim(SB1->B1_DESC))
			EndIf	
			aProd[_i][4] := cDescPrd
			//11/05/22 - Rastro para leonardo (leef) 

			// Formulas
			If ! Empty(SF4->F4_MENS1)
				If aScan(_aFormulas, Formula(SF4->F4_MENS1)) == 0
					aAdd(_aFormulas, Formula(SF4->F4_MENS1))
				EndIf
			EndIf

			If ! Empty(SF4->F4_MENS2)
				If aScan(_aFormulas, Formula(SF4->F4_MENS2)) == 0
					aAdd(_aFormulas, Formula(SF4->F4_MENS2))
				EndIf
			EndIf

			If ! Empty(SB1->B1_TMENS1)
				If aScan(_aFormulas, Formula(SB1->B1_TMENS1)) == 0
					aAdd(_aFormulas, Formula(SB1->B1_TMENS1))
				EndIf
			EndIf
			If ! Empty(SB1->B1_TMENS2)
				If aScan(_aFormulas, Formula(SB1->B1_TMENS2)) == 0
					aAdd(_aFormulas, Formula(SB1->B1_TMENS2))
				EndIf
			EndIf

			// Numero do Pedido
			If !(aInfoItem[_i,01] $ _cMensPed)
				If !("Pedido: "  $ _cMensPed)
					_cMensPed 	:= "Pedido: "
				EndIf
				_cMensPed += aInfoItem[_i,01] + " | "
			EndIf			
		Next

		// Mensagens Extra
		If ! Empty(SF2->F2_TMENEXP)
			AADD(_aMsgAdic,Alltrim(SF2->F2_TMENEXP))
		EndIf

		If ! Empty(SF2->F2_TMENEX2)
			AADD(_aMsgAdic,Alltrim(SF2->F2_TMENEX2))
		EndIf

		If ! Empty(SF2->F2_TMENEX3)
			AADD(_aMsgAdic,Alltrim(SF2->F2_TMENEX3))
		EndIf

		//Mensagens pra exportação
		cMensExp := ""
		IIF ( ! Empty(SF2->F2_TFATCOM), cMensExp += "FATURA: "            + Alltrim(SF2->F2_TFATCOM) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TNAVIO) , cMensExp += "NAVIO: "             + Alltrim(SF2->F2_TNAVIO) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TRE)    , cMensExp += "RE: "                + Alltrim(SF2->F2_TRE) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TPORORI), cMensExp += "PORTO ORIGEM: "      + Alltrim(SF2->F2_TPORORI) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TPORDES), cMensExp += "PORTO DESTINO: "     + Alltrim(SF2->F2_TPORDES) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TCONTAI), cMensExp += "CONTAINER: "         + Alltrim(SF2->F2_TCONTAI) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TLACRE) , cMensExp += "LACRE: "             + Alltrim(SF2->F2_TLACRE) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TTARA)  , cMensExp += "TARA: "              + Alltrim(SF2->F2_TTARA) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TPLACAR), cMensExp += "PLACA CARRETA: "     + Alltrim(SF2->F2_TPLACAR) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TPLACAV), cMensExp += "CAVALO: "            + Alltrim(SF2->F2_TPLACAV) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TMOTORI), cMensExp += "MOTORISTA: "         + Alltrim(SF2->F2_TMOTORI) + ", ", cMensExp += "")
		IIF ( ! Empty(SF2->F2_TLOCCAR) , cMensExp += "LOCAL CARREGAMENTO: "+ Alltrim(SF2->F2_TLOCCAR) + " | ", cMensExp += "")
		//IIF ( ! Empty(SF2->F2_TLOCCAR) , cMensExp += "LOCAL CARREGAMENTO: "+ Alltrim(SF2->F2_TLOCCAR) + " | " )
		IIF ( ! Empty(SF2->F2_TMSGMER), cMensExp +=                         Alltrim(SF2->F2_TMSGMER), cMensExp += "")

		//ALERT(cMensExp)
		AADD(_aMsgAdic,cMensExp)

		// Mensagm do TRANSPORTADOR – buscar do campo xxx (com origem no Virtuallis) sempre que este contiver
		// informação e levar para os dados adicionais da DANFE
		//If ! Empty(SC5->C5_MENNOTA)
		//	AADD(_aMsgAdic, Alltrim(SC5->C5_MENNOTA))
		//EndIf

		If ! Empty(SC5->C5_TMENOT2)
			If ! Empty(SC5->C5_TMENOT3)
				If ! Empty(SC5->C5_TMENOT4)
					If ! Empty(SC5->C5_TMENOT5)
						If ! Empty(SC5->C5_TMENOT6)
							AADD(_aMsgAdic, Alltrim(SC5->C5_TMENOT2)+Alltrim(SC5->C5_TMENOT3)+AllTrim(SC5->C5_TMENOT4)+AllTrim(SC5->C5_TMENOT5)+AllTrim(SC5->C5_TMENOT6))
						Else
							AADD(_aMsgAdic, Alltrim(SC5->C5_TMENOT2)+Alltrim(SC5->C5_TMENOT3)+AllTrim(SC5->C5_TMENOT4)+AllTrim(SC5->C5_TMENOT5))						
						EndIf
					Else
						AADD(_aMsgAdic, Alltrim(SC5->C5_TMENOT2)+Alltrim(SC5->C5_TMENOT3)+AllTrim(SC5->C5_TMENOT4))
					EndIf	
				Else	
					AADD(_aMsgAdic, Alltrim(SC5->C5_TMENOT2)+Alltrim(SC5->C5_TMENOT3))
				EndIf
			Else
				AADD(_aMsgAdic, Alltrim(SC5->C5_TMENOT2))
			EndIf	
		EndIf	

		// Adicionando pedido as informações adicionais
		AADD(_aMsgAdic,_cMensPed)			

		// Adicionando Formulas
		If Len(_aFormulas) > 0
			For nI := 1 to Len(_aFormulas)
				If !Empty(_aFormulas[nI])
					cMensCli += _aFormulas[nI] +" | "
				EndIf	
			Next	
		EndIf

		// Adicionando Mensagens		
		If Len(_aMsgAdic) > 0
			For nI := 1 to Len(_aMsgAdic)
				cMensCli += Alltrim(_aMsgAdic[nI]) +" | "
			Next	 
		EndIf

		// Validação de placa e uf de transportadora
		if !empty(SF2->F2_PLACA)
			if len(aVeiculo) >01
				aVeiculo[1] := StrTran(SF2->F2_PLACA,"-","")
				aVeiculo[2] := SF2->F2_UFPLACA
				aVeiculo[3] := ""
			else
				aAdd(aVeiculo,StrTran(SF2->F2_PLACA,"-",""))
				aAdd(aVeiculo,SF2->F2_UFPLACA)
				aAdd(aVeiculo,"")
			endIf
		endIf				

	Else // Entrada
		For _i := 1 to Len(aInfoItem)	

			SF4->(DbSeek(xFilial("SF4") + aInfoItem[_i][3] ))
			SB1->(DbSeek(xFilial("SB1") + aProd[_i][2]	   ))

			// Formulas
			If ! Empty(SF4->F4_MENS1)
				If aScan(_aFormulas, Formula(SF4->F4_MENS1)) == 0
					aAdd(_aFormulas, Formula(SF4->F4_MENS1))
				EndIf
			EndIf

			If ! Empty(SF4->F4_MENS2)
				If aScan(_aFormulas, Formula(SF4->F4_MENS2)) == 0
					aAdd(_aFormulas, Formula(SF4->F4_MENS2))
				EndIf
			EndIf

			If ! Empty(SB1->B1_TMENS1)
				If aScan(_aFormulas, Formula(SB1->B1_TMENS1)) == 0
					aAdd(_aFormulas, Formula(SB1->B1_TMENS1))
				EndIf
			EndIf
			If ! Empty(SB1->B1_TMENS2)			
				If aScan(_aFormulas, Formula(SB1->B1_TMENS2)) == 0
					aAdd(_aFormulas, Formula(SB1->B1_TMENS2))
				EndIf
			EndIf
		Next

		If ! Empty(SF1->F1_MENOTA2)
			AADD(_aMsgAdic, Alltrim(SF1->F1_MENOTA2))
		EndIf
		If ! Empty(SF1->F1_MENOTA3)
			AADD(_aMsgAdic, Alltrim(SF1->F1_MENOTA3))
		EndIf		
		If ! Empty(SF1->F1_MENOTA4)
			AADD(_aMsgAdic, Alltrim(SF1->F1_MENOTA4))
		EndIf		

		cMenBkp  := cMensCli
		cMensCli := ""

		If Len(_aFormulas) > 0
			For nI := 1 to Len(_aFormulas)
				cMensCli += AllTrim(cValToChar(_aFormulas[nI])) +" | "
			Next	
		EndIf		
		cMensCli += cMenBkp
		// Adicionando Mensagens	
		If Len(_aMsgAdic) > 0
			For nI := 1 to Len(_aMsgAdic)
				cMensCli += Alltrim(_aMsgAdic[nI]) +" | "
			Next	
		EndIf

	EndIf	

	//O retorno deve ser exatamente nesta ordem e passando o conteúdo completo dos arrays
	//pois no rdmake nfesefaz é atribuido o retorno completo para as respectivas variáveis
	//Ordem:
	//		aRetorno[1] -> aProd
	//		aRetorno[2] -> cMensCli
	//		aRetorno[3] -> cMensFis
	//		aRetorno[4] -> aDest
	//		aRetorno[5] -> aNota
	//		aRetorno[6] -> aInfoItem
	//		aRetorno[7] -> aDupl
	//		aRetorno[8] -> aTransp
	//		aRetorno[9] -> aEntrega
	//		aRetorno[10] -> aRetirada
	//		aRetorno[11] -> aVeiculo
	//		aRetorno[11] -> aReboque


	aadd(aRetorno,aProd)
	aadd(aRetorno,cMensCli)
	aadd(aRetorno,cMensFis)
	aadd(aRetorno,aDest)
	aadd(aRetorno,aNota)
	aadd(aRetorno,aInfoItem)
	aadd(aRetorno,aDupl)
	aadd(aRetorno,aTransp)
	aadd(aRetorno,aEntrega)
	aadd(aRetorno,aRetirada)
	aadd(aRetorno,aVeiculo)
	aadd(aRetorno,aReboque)
	aadd(aRetorno,aNfVincRur)		
	aadd(aRetorno,aEspVol)
		aadd(aRetorno,aNfVinc)
			aadd(aRetorno,aDetPag)
				aadd(aRetorno,aObsCont)
	// u_showArray(aRetorno)
Return aRetorno


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _MSG     ³ Autor ³ TOTVS Serra Gaúcha           ³ Data ³ 19/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Função auxiliar para tratamento de quebra dos dados adicionais p/ ³±±
±±³          ³ não ultrapassar o limite definido no layout.                      ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ NFESEFAZ                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _MSG(_cObs, _nTam)

	Local _aMsg := {}
	Local _i    := 0

	_cObs := StrTran(_cObs, " ", ";")
	Do While At(";;", _cObs) != 0
		_cObs := StrTran(_cObs, ";;", ";")
	EndDo

	_aObs := {}
	Do While Len(_cObs) > 0
		If At(";", _cObs) != 0
			AADD(_aObs, SubStr(_cObs, 1, At(";", _cObs) -1))
			_cObs := Stuff(_cObs, 1, At(";", _cObs), "")
		Else
			AADD(_aObs, AllTrim(_cObs))
			_cObs := ""
		EndIf
	EndDo

	_cObs := ""
	For _i := 1 To Len(_aObs)
		If Len(_cObs + cValToChar(_aObs[_i])) > _nTam
			AADD(_aMsg, Padr(_cObs,_nTam))
			_cObs := _aObs[_i] + " "
		Else
			_cObs := _cObs + _aObs[_i] + " "
		EndIf
	Next _i

	If AllTrim(_cObs) != ""
		AADD(_aMsg, Padr(_cObs,_nTam))
	EndIf

Return _aMsg
