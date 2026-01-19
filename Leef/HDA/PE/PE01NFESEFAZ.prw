#include 'totvs.ch'

/*/{Protheus.doc} PE01NFESEFAZ
Ponto de entrada chamado no NFESEFAZ.
@type function
@author Bruno Silva
@since 21/12/2016
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

#DEFINE MAXMENLIN  080                                                // Máximo de caracteres por linha de dados adicionais

User Function PE01NFESEFAZ()

	Local aProd		:= PARAMIXB[1] //19= (cAliasSD1)->D1_LOTECTL,;//Controle de Lote //20=	(cAliasSD1)->D1_NUMLOTE,;//Numero do Lote 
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
	Local aEspVol	:= PARAMIXB[14] //20180604
	Local aNfVinc	:= PARAMIXB[15] //20180604
	Local AdetPag	:= PARAMIXB[16]	//20180604
	Local _aAux 	:= {}	
	Local _CENTREG  := ""
	Local aRetorno	:= {}	
	Local cEmpenho	:= ""
	Local _x
	Local _i
	
	Local _cMensCli 	:= Alltrim (cMensCli) + " "
	Local _cMensAdi 	:= ""
	Local _cMensPCli 	:= ""
	Local _aFormulas 	:= {}	
	Local _aSuframa		:= {}
	Local _cVend1		:= ""
	Local _cPortador	:= ""	
	Local _aRedesp :=  {}
	Local _aMsgRemessa := {}
	Local aDadRemessa := {}
	Local _nD2AlqPis := 0
	Local _nD2ValPis := 0
	Local _nD2AlqCof := 0
	Local _nD2ValCof := 0
	Local _nF2ValPis := 0
	Local _nF2ValCof := 0	
	Local _cMenPedCli:= ""
	
	private _cTipoNfe:= iif(aNota[4] == "0", "E","S")
	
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
	
	
	//20170825 - inclui e-mail de cópia nos xmls - parametro
	aDest[16] := aDest[16]+ ";" + alltrim(Getmv("HD_XMLCOPI"))		
	
	For _i := 1 to Len(aInfoItem)
		
		SF4->(DbSeek(xFilial("SF4") + aInfoItem[_i][3] ))
		SC5->(DbSeek(xFilial("SC5") + aInfoItem[_i][1] ))
		SC6->(DbSeek(xFilial("SC6") + aInfoItem[_i][1] + aInfoItem[_i][2] ))
		SB1->(DbSeek(xFilial("SB1") + SC6->C6_PRODUTO ))
		SA4->(DbSeek(xFilial("SA4") + SF2->F2_TRANSP ))
		SA3->(DbSeek(xFilial("SA3") + SC5->C5_VEND1))
		SA6->(DbSeek(xFilial("SA6") + SC5->C5_BANCO))
		SA1->(DbSeek(xFilial("SA1") + SC5->C5_CLIENTE +SC5->C5_LOJACLI))
		//SD2->(DbSeek(xFilial("SD2") + SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA) + aProd[_i,02] + aInfoItem[_i][04] ))		
		
		// Formulas
		If SF4->(FieldPos("F4_XFORM1")) > 0 .AND. !Empty(SF4->F4_XFORM1) .AND. aScan(_aFormulas, SF4->(Formula(SF4->F4_XFORM1))) == 0 .And. Formula(SF4->F4_XFORM1) <> NIL
			AADD(_aFormulas, SF4->(Formula(SF4->F4_XFORM1)))
		Endif
	
		If SF4->(FieldPos("F4_XFORM2")) > 0 .AND. !Empty(SF4->F4_XFORM2) .AND. aScan(_aFormulas, SF4->(Formula(SF4->F4_XFORM2))) == 0 .And. Formula(SF4->F4_XFORM2) <> NIL
			AADD(_aFormulas, SF4->(Formula(SF4->F4_XFORM2)))
		Endif
		
		If SF4->(FieldPos("F4_XFORM3")) > 0 .AND. !Empty(SF4->F4_XFORM3) .AND. aScan(_aFormulas, SF4->(Formula(SF4->F4_XFORM3))) == 0 .And. Formula(SF4->F4_XFORM3) <> NIL
			AADD(_aFormulas, SF4->(Formula(SF4->F4_XFORM3)))
		Endif
		
		
		IF ALLTRIM(SF4->F4_FORMULA) != "999"
			// Mensagens das Formulas da TES
			If SF4->(FieldPos("F4_FORMULA")) > 0 .AND. !Empty(SF4->F4_FORMULA) .AND. aScan(_aFormulas, SF4->(Formula(SF4->F4_FORMULA))) == 0
				AADD(_aFormulas, SF4->(Formula(SF4->F4_FORMULA)))
			Endif
		else
			// Mensagens das Formulas do produto
			If SB1->(FieldPos("B1_MENSAG")) > 0 .And. !Empty(SB1->B1_MENSAG) .AND. aScan(_aFormulas,(Formula(SB1->B1_MENSAG))) == 0
				AADD(_aFormulas, SB1->(Formula(B1_MENSAG)))
			Endif
		endIF
			

		// Numero do Pedido
		If !(aInfoItem[_i,01] $ _cMensAdi)
			If !("Pedido"  $ _cMensAdi)
				_cMensAdi 	:= "Pedido(s): "
			EndIf
			_cMensAdi += aInfoItem[_i,01] + "| "
		EndIf
			
		
		// Inclui a Referencia do Produto na Descricao, quando houver
		If ! Empty(SC6->C6_NUMPCOM)
			aProd[_i,25] := Alltrim(aProd[_i,25]) + " - O.C.: " + Alltrim(SC6->C6_NUMPCOM)
		EndIf					
				
		//Redespacho
		If ! Empty(SC5->C5_REDESP) .and. Empty(_aRedesp)
			If SA4->(DbSeek(xFilial("SA4") + SC5->C5_REDESP))
				AADD(_aRedesp, "Redespacho em "+ Alltrim(SC5->C5_XLOCRED) +" efetuado por: " + Alltrim(SA4->A4_NOME) + " - "+;
				" CNPJ: " + Transform(SA4->A4_CGC,"@R 99.999.999/9999-99")+ " - "+;
				" I.E.: " + Alltrim(SA4->A4_INSEST)+ " - "+;
				" End.: " + Alltrim(SA4->A4_END) + " - " + Alltrim (SA4->A4_BAIRRO) + " - "+;
				Alltrim (SA4->A4_MUN) + "/" + SA4->A4_EST + " - "+;
				IIF(SC5->C5_TPFRRED == "C","Frete: CIF.","Frete: FOB."))
			EndIf
		EndIf
	
	Next
		
	// -- validação de placa e uf de transportadora
	If ! Empty(SF2->F2_PLACA)
		If len(aVeiculo) > 01
			aVeiculo[1] := StrTran(SF2->F2_PLACA,"-","")
			aVeiculo[2] := SF2->F2_UFPLACA
			aVeiculo[3] := ""
		Else
			aAdd(aVeiculo,StrTran(SF2->F2_PLACA,"-",""))
			aAdd(aVeiculo,SF2->F2_UFPLACA)
			aAdd(aVeiculo,"")
		EndIf
	EndIf
	
	// Mensagens Adicionais para a nota fiscal de importação
	If aNota[4] == "0" // Entrada	
		If SA2->A2_EST == "EX"		
			If SF1->(fieldpos ("F1_HMENNF1")) > 0 .And. !Empty(SF1->F1_HMENNF1)
				_aAux2 	:= _Msg(SF1->F1_HMENNF1,MAXMENLIN)
				For _x := 1 to Len(_aAux2)
					aADD(_aAux,_aAux2[_x])
				next
			Endif
		
			If SF1->(fieldpos ("F1_HMENNF2")) > 0 .And. !Empty(SF1->F1_HMENNF2)
				_aAux2 	:= _Msg(SF1->F1_HMENNF2,MAXMENLIN)
				For _x := 1 to Len(_aAux2)
					aADD(_aAux,_aAux2[_x])
				next
			Endif
		
			If SF1->(fieldpos ("F1_HMENNF3")) > 0 .And. !Empty(SF1->F1_HMENNF3)
				_aAux2 	:= _Msg(SF1->F1_HMENNF3,MAXMENLIN)
				For _x := 1 to Len(_aAux2)
					aADD(_aAux,_aAux2[_x])
				next
			Endif
		
			If SF1->(fieldpos ("F1_HMENNF4")) > 0 .And. !Empty(SF1->F1_HMENNF4)
				_aAux2 	:= _Msg(SF1->F1_HMENNF4,MAXMENLIN)
				For _x := 1 to Len(_aAux2)
					aADD(_aAux,_aAux2[_x])
				next
			Endif
			If SF1->(fieldpos ("F1_HMENNF5")) > 0 .And. !Empty(SF1->F1_HMENNF5)
				_aAux2 	:= _Msg(SF1->F1_HMENNF5,MAXMENLIN)
				For _x := 1 to Len(_aAux2)
					aADD(_aAux,_aAux2[_x])
				next
			Endif
			If SF1->(fieldpos ("F1_HMENNF6")) > 0 .And. !Empty(SF1->F1_HMENNF6)
				_aAux2 	:= _Msg(SF1->F1_HMENNF6,MAXMENLIN)
				For _x := 1 to Len(_aAux2)
					aADD(_aAux,_aAux2[_x])
				next
			EndIf
		EndIf		
	EndIf
	
	/*
	// Vendedor	
	If aScan(_aAux,"Vendedor") == 0
		_aAux2 	:= _Msg("Vendedor: " +  Alltrim(SA3->A3_NOME),MAXMENLIN)		
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		next
	EndIf
	*/

	//Mensagem para Nota
	If !AllTrim(SC5->C5_MENNOTA) $ _cMensCli
		If Len(_cMensCli) > 0 .And. SubStr(_cMensCli, Len(_cMensCli), 1) <> " "
			_cMensCli += " "
		EndIf
		_cMensCli += AllTrim(SC5->C5_MENNOTA)
	EndIf
	 
	//Mensagem Padrão
	If !Empty(SC5->C5_MENPAD) .And. !AllTrim(FORMULA(SC5->C5_MENPAD)) $ _cMensAdi
		If Len(_cMensAdi) > 0 .And. SubStr(_cMensAdi, Len(_cMensAdi), 1) <> " "
			_cMensAdi += " "
		EndIf
		_cMensAdi += AllTrim(Formula(SC5->C5_MENPAD))
	EndIf
	
	// Adicionando Pedido Protheus C5_XPEDCOM
	If SC5->(Fieldpos ("C5_XPEDCOM")) > 0 .And. ! Empty(SC5->C5_XPEDCOM)
		 _cMenPedCli += "Nro OC: " + Alltrim(SC5->C5_XPEDCOM) + " "
//	Else
	//	 _cMenPedCli += "Nro OC: 000001 "
	EndIf
	
	//Redespacho
	If ! Empty(SC5->C5_HORDEST) .and. Empty(_aMsgRemessa)
		aDadRemessa := fBuscaRemes(SC5->C5_HORDEST)
		If Len(aDadRemessa) > 0		
			AADD(_aMsgRemessa, "Remessa referente NF "+ Alltrim(aDadRemessa[1,1]) +" de " + DTOC(aDadRemessa[1,2]) +;
								" no valor de R$ " + Alltrim(Transform(aDadRemessa[1,3],"@E 999,999,999.99"))+;
								" - Chave NFe: " + Alltrim(aDadRemessa[1,4]) + " ")
		EndIf						
		// Remessa referente NF nº.... de __/__/____ no valor de R$ F2_VALBRUT, Chave NFe.............
	EndIf
	
	//Suframa 
	If ! Empty(SA1->A1_SUFRAMA) .and. Empty(_aSuframa)
		AADD(_aSuframa,"Inscrição Suframa: "+ Alltrim(SA1->A1_SUFRAMA))
	EndIf
	
	If ! Empty(_cMensCli)
		_aAux2 := _Msg(_cMensCli,MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	EndIf

	// Número do Pedido
	_cMensAdi := Left(Alltrim(_cMensAdi),Len(Alltrim(_cMensAdi))-1)

	_aAux2 := _Msg(_cMensAdi,MAXMENLIN)
	For _x := 1 to Len(_aAux2)
		aAdd(_aAux,_aAux2[_x])
	Next

	// Pedido do Cliente
	_cMensPCli := Left(Alltrim(_cMensPCli),Len(Alltrim(_cMensPCli))-1)

	_aAux2 := _Msg(_cMensPCli,MAXMENLIN)
	For _x := 1 to Len(_aAux2)
		aAdd(_aAux,_aAux2[_x])
	Next

	For _i := 1 to Len(_aFormulas)
		_aAux2 := _Msg(_aFormulas[_i],MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	Next
	
	For _i := 1 to Len(_aRedesp)
		_aAux2 := _Msg(_aRedesp[_i],MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	Next
	
	For _i := 1 to Len(_aMsgRemessa)
		_aAux2 := _Msg(_aMsgRemessa[_i],MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	Next	
			
	For _i := 1 to Len(_aSuframa)
		_aAux2 := _Msg(_aSuframa[_i],MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	Next				

	//Mensagem para Nota	
	If ! Empty(SF2->F2_OBSNFE)
		_aAux2 := _Msg(Alltrim(SF2->F2_OBSNFE),MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	EndIf
	
	If ! Empty(_cMenPedCli)
		_aAux2 := _Msg(_cMenPedCli,MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	Endif
	
	If !Empty(_cEntreg)
		_aAux2 := _Msg(_cEntreg,MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	Endif

	If !Empty(_cVend1)
		_aAux2 := _Msg(_cVend1,MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	Endif

	If !Empty(_cPortador)
		_aAux2 	:= _Msg(_cPortador,MAXMENLIN)
		For _x := 1 to Len(_aAux2)
			aADD(_aAux,_aAux2[_x])
		Next
	Endif

	cMensCli := ""
	For _i := 1 to Len(_aAux)
		cMensCli += _aAux[_i]
	Next
	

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
//		aRetorno[12] -> aReboque
//      aRetorno[13] -> aNfVincRur
//		aRetorno[14] -> aEspVol //20180604
//		aRetorno[15] -> aNfVinc //20180604
//		aRetorno[16] -> AdetPag //20180604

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
	aadd(aRetorno,aEspVol) //20180604
	aadd(aRetorno,aNfVinc) //20180604
	aadd(aRetorno,AdetPag) //20180604
	
	//u_showArray(aRetorno)
Return aRetorno


Static Function fBuscaRemes(cNumPed)
	Local cQry
	Local aRet := {}
	cQry := " SELECT TOP 1 F2_DOC +' '+ F2_SERIE AS DOC, F2_EMISSAO, F2_VALBRUT, F2_CHVNFE "
	cQry += " FROM "+ RetSQLName("SF2") +" SF2 "
	cQry += " 	INNER JOIN "+ RetSQLName("SD2") +" SD2 "
	cQry += " 	ON SD2.D_E_L_E_T_ = '' "
	cQry += " 	AND D2_FILIAL = F2_FILIAL "
	cQry += " 	AND D2_SERIE = F2_SERIE "
	cQry += " 	AND D2_DOC = F2_DOC "
	cQry += " 	AND D2_PEDIDO = '"+ cNumPed +"' "
	cQry += " WHERE SF2.D_E_L_E_T_ = '' "
	cQry += " AND F2_FILIAL = '"+ xFilial("SD2") +"' " 
	cQry += " AND F2_CHVNFE <> '' "
	
	aRet := U_Qry2Array(cQry)

Return aRet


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

