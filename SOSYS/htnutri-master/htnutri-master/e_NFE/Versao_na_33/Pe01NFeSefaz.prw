#INCLUDE 'PROTHEUS.CH'
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#DEFINE  ENTER CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NFESEFAZ  ³ Autor ³ Fabiano Pereira       ³ Data ³21/05/2018³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PE localizado na função XmlNfeSef do rdmake NFESEFAZ.      ³±±
±±³          ³ Através deste ponto é possível realizar manipulações nos   ³±±
±±³          ³ dados do produto, mensagens adicionais, destinatário, dados³±±
±±³          ³ da nota, pedido de venda ou compra,antes da montagem do XML³±±
±±³          ³ no momento da transmissão da NFe.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,  ³±±
±±³          ³  aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque,	      ³±±
±±³          ³ aNfVincRur,aEspVol,aNfVinc,aDetPag,aObsCont}	  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PerfilLine            									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
*****************************************************************************
User Function Pe01NFeSefaz()
*****************************************************************************
Local aAreaAtu 	:= GetArea()
Local aAreaSF2 	:= SF2->(GetArea())
Local aAreaSD2 	:= SD2->(GetArea())
Local aAreaSF1 	:= SF1->(GetArea())
Local aAreaSD1 	:= SD1->(GetArea())
Local aAreaSF4 	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSA1	:= SA1->(GetArea())    
Local aAreaSA4	:= SA4->(GetArea())
	
Local aProd		:= 	ParamIxb[01]
Local cMensCli	:= 	ParamIxb[02]
Local cMensFis	:= 	ParamIxb[03]
Local aDest 	:= 	ParamIxb[04]
Local aNota 	:= 	ParamIxb[05]
Local aInfoItem	:= 	ParamIxb[06]
Local aDupl		:= 	ParamIxb[07]
Local aTransp	:= 	ParamIxb[08]
Local aEntrega	:= 	ParamIxb[09]
Local aRetirada	:= 	ParamIxb[10]
Local aVeiculo	:= 	ParamIxb[11]
Local aReboque	:= 	ParamIxb[12]
Local aNfVincRur:=	ParamIxb[13]
Local aEspVol	:=	ParamIxb[14]
Local aNfVinc	:=	ParamIxb[15]
Local aDetPag	:=	ParamIxb[16]
//RETIRADO POR PIETRO
//Local aObsCont	:=	ParamIxb[17]
//Local aReboqu2	:= 	ParamIxb[18]

Local cMVNFEMSF4:= AllTrim(GetNewPar("MV_NFEMSF4",""))

Local nX,nB,nC,nA  :=	0
Local lXmlCTe	:=	IIF(FunName() == "SPEDCTE" .Or. AModNot(SF2->F2_ESPECIE)=="57", .T., .F.)
Local lXmlNFe	:=	IIF(FunName() == "SPEDNFE",  .T., .F.)		//	NOTA FISCAL ELETRONICA
Local lXmlNFCe	:=	IIF(!lXmlCTe .And. !lXmlNFe, .T., .F.)		//	NOTA FICAL CONSUMIDOR ELETRONICA			
Local cSerie	:=	aNota[01]
Local cNFiscal	:=	aNota[02]
Local cEmisNF	:=	aNota[03]
Local cTipoNF	:=	aNota[05]
Local cHoraNF	:=	aNota[06]
Local cCgcDest 	:=	aDest[01]

Local cTpRural	:=	''
Local lMsgDif 	:=	.F.
Local cPedido	:=	''
Local cItemPV	:=	''
Local aFormula	:=	{}
Local cMotorista:= ''
Local aLoteCtl	:=	{}
Local cLacre	:= 	''
Local cInvoice	:= 	''
Local cIncoTer	:= 	''
Local lNFPTER   := GetNewPar("MV_NFPTER",.T.)
Local dDataInd  := dDataBase
Local dDataVal  := dDataBase+7300
   
Private lNFSaida 	:= 	IIF(aNota[04] == '1', .T., .F.)
Private lNFDevol 	:= 	IIF(aNota[05] $ 'D\B',.T., .F.)
Private nTamProd	:= 	IIF(lNFSaida, TamSx3('D2_COD')[01], TamSx3('D1_COD')[01])
			
/*
[01] Aadd(aNota,SF2->F2_SERIE)
[02] Aadd(aNota,IIf(Len(SF2->F2_DOC)==6,"000","")+SF2->F2_DOC)
[03] Aadd(aNota,SF2->F2_EMISSAO)
[04] Aadd(aNota,cTipo)
[05] Aadd(aNota,SF2->F2_TIPO)	N=Normal;C=Compl.Preco/Quantidade;I=Compl.ICMS;P=Compl.IPI;D=Dev.Compras;B=Utiliza Fornecedor
[06] Aadd(aNota,Iif(lNfCup,cHoraNota,SF2->F2_HORA))

[01] Aadd(aDest,AllTrim(SA1->A1_CGC))
[02] Aadd(aDest,SA1->A1_NOME)
[03] Aadd(aDest,FisGetEnd(SA1->A1_END,SA1->A1_EST)[1])
[04] Aadd(aDest,IIF(FisGetEnd(SA1->A1_END,SA1->A1_EST)[3]<>"",FisGetEnd(SA1->A1_END,SA1->A1_EST)[3],"SN"))
[05] Aadd(aDest,FisGetEnd(SA1->A1_END,SA1->A1_EST)[4])
[06] Aadd(aDest,SA1->A1_BAIRRO)
[07] Aadd(aDest,SA1->A1_COD_MUN)
[08] Aadd(aDest,Upper(SA1->A1_EST))
[09] Aadd(aDest,SA1->A1_CEP)
[10] Aadd(aDest,SA1->A1_DDD+SA1->A1_TEL)
[11] Aadd(aDest,SA1->A1_INSCRM)
[12] Aadd(aDest,SA1->A1_EMAIL)
[13] Aadd(aDest,SA2->A2_COD_MUN)
[14] Aadd(aDest,Upper(SA2->A2_EST))

//							[01]				[02]				[03]				[04]
aAdd(aInfoItem,{(cAliasSD2)->D2_PEDIDO,(cAliasSD2)->D2_ITEMPV,(cAliasSD2)->D2_TES,(cAliasSD2)->D2_ITEM})

*/



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³						NOTA FISCAL DE SAIDA				 		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lNFSaida

	If !lNFDevol 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	 ADICIONA E-MAIL DO VENDEDOR PARA O MESMO RECEBER UMA COPIA DO XML ENVIADO AO CLIENTE	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSA1Dados 	:= 	ChkClieFor()
		cClieFor	:=	aSA1Dados[01]
		cLoja		:=	aSA1Dados[02]

	Else
		aSA2Dados 	:= 	ChkClieFor()
		cClieFor	:=	aSA2Dados[01]
		cLoja		:=	aSA2Dados[02]
		cTpRural	:=	aSA2Dados[03]
		cCgc		:=	aSA2Dados[04]
		cEstFor		:=	aSA2Dados[05]
		cIncrFor	:=	aSA2Dados[06]
	EndIf
	
	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	  	"FOR"  NOS ITENS DA NOTA DE SAIDA			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aProd) 
		
		cProduto := PadR(AllTrim(aProd[nX][02]), nTamProd)
		nQuant	 :=	aProd[nX][09]
		cLoteCtl :=	AllTrim(aProd[nX][19])
		/*
		If !Empty(cLoteCtl) 
			Aadd(aLoteCtl, {cProduto, cLoteCtl})
		EndIf
		*/
		cPedido	 :=	aInfoItem[nX][01]
		cItemPV	 :=	aInfoItem[nX][02]
		cTes	 :=	aInfoItem[nX][03]
		cItemNF	 :=	aInfoItem[nX][04]
 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  POSICIONA CADASTRO DE PRODUTO    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If AllTrim(SB1->B1_COD) != AllTrim(cProduto)
			DbSelectArea('SB1');DbSetOrder(1)
			DbSeek(xFilial('SB1')+cProduto,.F.)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  POSICIONA TIPOS DE ENTRADA E SAIDA  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If AllTrim(SF4->F4_CODIGO) != AllTrim(cTes)
			DbSelectArea('SF4');DbSetOrder(1)
			DbSeek(xFilial('SF4')+cTes, .F.)
		EndIf

	     dDataInd := dDataBase
	     dDataVal := dDataBase+7300
	     pmDTI    := dDataBase - SB1->B1_DIASINI
	     dDataInd := Min(dDataInd,pmDTI)
	     pmDTV    := dDataInd + SB1->B1_DIASFIM
	     dDataVal := MIN(dDataVal,pmDTV)
                     
                     
		cFormula  := SF4->F4_FORMULA
		cFormula1 := SF4->F4_FORM1
		cFormula2 := SF4->F4_FORM2
		cFormula3 := SF4->F4_FORM3
		cFormula4 := SF4->F4_FORM4
		
		If!Empty(cFormula) .And. Ascan(aFormula, cFormula) == 0
			Aadd(aFormula, cFormula)
		EndIf
		If!Empty(cFormula1) .And. Ascan(aFormula, cFormula1) == 0
			Aadd(aFormula, cFormula1)
		EndIf
		If!Empty(cFormula2) .And. Ascan(aFormula, cFormula2) == 0
			Aadd(aFormula, cFormula2)
		EndIf
		If!Empty(cFormula3) .And. Ascan(aFormula, cFormula3) == 0
			Aadd(aFormula, cFormula3)
		EndIf
		If!Empty(cFormula4) .And. Ascan(aFormula, cFormula4) == 0
			Aadd(aFormula, cFormula4)
		EndIf		
		
	   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  VERIFICA SE TEM P3		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lIdentPD3 :=IIF(!lNFPTER, .F., IIF(!Empty(Posicione('SD2', 3, xFilial('SD2')+cNFiscal+cSerie+cClieFor+cLoja+cProduto+cItemNF, 'D2_IDENTB6')), .T., .F.) )
	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  	AJUSTE DESCRICAO DO PRODUTO		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aProd[nX][04] :=  IIF(!lIdentPD3, AllTrim(SB1->B1_DESC), AllTrim(aProd[nX][04]) )		
		aProd[nX][04] :=  AllTrim(aProd[nX][04])+IIF(!Empty(cLoteCtl), ' Lote: '+cLoteCtl,'')
		
		If !lMsgDif
			// CD2_FILIAL+CD2_TPMOV+CD2_SERIE+CD2_DOC+CD2_CODCLI+CD2_LOJCLI+CD2_ITEM+CD2_CODPRO+CD2_IMP
			DbSelectArea('CD2');DbSetOrder(1)
			If DbSeek(xFilial('CD2')+'S'+cSerie+cNFiscal+cClieFor+cLoja+cItemNF+cProduto+'ICM' ,.F.)
				DbSelectArea('SFT');DbSetOrder(1)
				If DbSeek(xFilial('SFT')+'S'+cSerie+cNFiscal+cClieFor+cLoja+cItemNF+cProduto, .F.)
					If SFT->FT_ICMSDIF > 0
					    cMensCli += 'Diferimento parcial do imposto no vlr.de R$ '+AllTrim(TransForm(SFT->FT_ICMSDIF,'@E 999,999.99'))+;
					    			'('+AllTrim(TransForm(SF4->F4_PICMDIF,'@E 99.99'))+' '+;
					    			    AllTrim(TransForm(SFT->FT_ICMSDIF+CD2->CD2_VLTRIB,'@E 999,999.99'))+') '
					    
					    lMsgDif := .T.
					EndIf
				EndIf
			EndIf
		EndIf



	Next
	




	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³		VERIFICA PEDIDO DE VENDA		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC5->C5_NUM != cPedido 
		DbSelectArea('SC5');DbSetOrder(1)	//	C5_FILIAL+C5_NUM
		If DbSeek(xFilial('SC5')+cPedido, .F.)
			cLacre	 :=	SC5->C5_LACRE
			cInvoice :=	SC5->C5_INVOICE
			cIncoTer :=	SC5->C5_INCOTER
			cContain :=	SC5->C5_CONTAIN
			cTpFrete := IIF(SC5->C5_TPFRETE=='F','FOB','CIF')
			cMens1PV :=	SC5->C5_MENS1
			cMens2PV :=	SC5->C5_MENS2
			cMens3PV :=	SC5->C5_MENS3
			cMens4PV :=	SC5->C5_MENS4
		EndIf
	Else
		cLacre	 :=	SC5->C5_LACRE
		cInvoice :=	SC5->C5_INVOICE
		cIncoTer :=	SC5->C5_INCOTER
		cContain :=	SC5->C5_CONTAIN
		cTpFrete := IIF(SC5->C5_TPFRETE=='F','FOB','CIF')
		cMens1PV :=	SC5->C5_MENS1
		cMens2PV :=	SC5->C5_MENS2
		cMens3PV :=	SC5->C5_MENS3
		cMens4PV :=	SC5->C5_MENS4
	EndIf


	// VERIFICAR cFormula := &(SM4->M4_Formula)
	If!Empty(cMens1PV) .And. Ascan(aFormula, cMens1PV) == 0
		Aadd(aFormula, cMens1PV)
	EndIf
	If!Empty(cMens2PV) .And. Ascan(aFormula, cMens2PV) == 0
		Aadd(aFormula, cMens2PV)
	EndIf
	If!Empty(cMens3PV) .And. Ascan(aFormula, cMens3PV) == 0
		Aadd(aFormula, cMens3PV)
	EndIf
	If!Empty(cMens4PV) .And. Ascan(aFormula, cMens4PV) == 0
		Aadd(aFormula, cMens4PV)
	EndIf




	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 	AJUSTA PLACA VEICULO\REBOQUE	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If AllTrim(SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_TIPO) != AllTrim(cNFiscal+cSerie+cClieFor+cLoja+cTipoNF) 
		DbSelectArea('SF2');DbSetOrder(2)	//	F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE+F2_TIPO+F2_ESPECIE
		If DbSeek(xFilial('SF2')+cClieFor+cLoja+cNFiscal+cSerie+cTipoNF,.F.)
			cMotorista:= SF2->F2_MOTORIS 
			cPlaca1   := Substr(SF2->F2_VEICUL1,1,7)
			cUFPlaca1 := SF2->F2_ESTPLA
			cPlaca2   := Substr(SF2->F2_VEICUL2,1,7)
			cUFPlaca2 := SF2->F2_ESTPLA2
			cPlaca3   := Substr(SF2->F2_VEICUL3,1,7)
			cUFPlaca3 := SF2->F2_ESTPLA3
		EndIf
	Else
		cMotorista	:= SF2->F2_MOTORIS
		cPlaca1 	:= Substr(SF2->F2_VEICUL1,1,7)
		cUFPlaca1 	:= SF2->F2_ESTPLA
		cPlaca2 	:= Substr(SF2->F2_VEICUL2,1,7)
		cUFPlaca2   := SF2->F2_ESTPLA2
		cPlaca3		:= Substr(SF2->F2_VEICUL3,1,7)
		cUFPlaca3  	:= SF2->F2_ESTPLA3
	EndIf

	If !Empty(cPlaca1)
		If Len(aVeiculo) > 0
			aVeiculo[01] := cPlaca1
			aVeiculo[02] := cUFPlaca1
		Else
			Aadd(aVeiculo, cPlaca1)
			Aadd(aVeiculo, cUFPlaca1)
			Aadd(aVeiculo,'')	//RNTC
		EndIf
	EndIf
	If !Empty(cPlaca2)
		If Len(aReboque) > 0
			aReboque[01] := cPlaca2
			aReboque[02] := cUFPlaca2
		Else
			Aadd(aReboque, cPlaca2)
			Aadd(aReboque, cUFPlaca2)
			Aadd(aReboque,'')	//RNTC
		EndIf
	EndIf
	//RETIRADO POR PIETRO
	/*If !Empty(cPlaca3)
		If Len(aReboqu2) > 0
			aReboqu2[01] := cPlaca3
			aReboqu2[02] := cUFPlaca3
		Else
			Aadd(aReboqu2, cPlaca3)
			Aadd(aReboqu2, cUFPlaca3)
			Aadd(aReboqu2,'')	//RNTC
		EndIf
	EndIf*/

	// Valida se as descrições estão preenchidas para não repetir - Gui Sosys - 10/01/22
	cMensCli += IIF(!Empty(cPlaca1) .AND. !(AllTrim(cPlaca1) $ cMensCli),   ' PLACA(s): '+cPlaca1+'-'+cUFPlaca1+' ', '')
	cMensCli += IIF(!Empty(cPlaca2) .AND. !(AllTrim(cPlaca2) $ cMensCli),   '\'+cPlaca2+'-'+cUFPlaca2+' ', '')
	cMensCli += IIF(!Empty(cPlaca3) .AND. !(AllTrim(cPlaca3) $ cMensCli),   '\'+cPlaca3+'-'+cUFPlaca3+' ', '')                                     
	cMensCli += IIF(!Empty(cLacre)     .AND. !(AllTrim(cLacre)     $ cMensCli),   ' CONTAINER: '+AllTrim(cContain)+' , LACRE: '+AllTrim(SC5->C5_LACRE)+'. ', '')
	cMensCli += IIF(!Empty(cInvoice)   .AND. !(AllTrim(cInvoice)   $ cMensCli), ' INVOICE: '+AllTrim(cInvoice)+'. ', '')
	
	If !Empty(cIncoTer)
		If !(AllTrim(cIncoTer) $ cMensCli)
			cMensCli += ' MERCADORIA: '+AllTrim(cIncoTer)+'. '
		ElseIf !(AllTrim(cTpFrete) $ cMensCli)
			cMensCli += ' MERCADORIA: '+cTpFrete+'. '
		EndIf 
	EndIf 

	cMensCli += IIF(!Empty(cPedido)    .AND. !(AllTrim(cPedido)    $ cMensCli),  ' PEDIDO: '+AllTrim(cPedido)+'. ','')
	cMensCli += IIF(!Empty(cMotorista) .AND. !(AllTrim(cMotorista) $ cMensCli), ' MOTORISTA: '+AllTrim(cMotorista)+'. ','')

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	 ATUALIZA MENSAGEM DE LOTE	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	/*
	cMensCli += IIF(Len(aLoteCtl)>0, 'LOTE(s): ','')
	For nX:= 1 To Len(aLoteCtl)
		cMensCli += AllTrim(aLoteCtl[nX][02])+IIF(nX>Len(aLoteCtl),', ','')
	Next
	*/




Else





	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³						NOTA FISCAL DE ENTRADA						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lNFDevol 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	 ADICIONA E-MAIL DO VENDEDOR PARA O MESMO RECEBER UMA COPIA DO XML ENVIADO AO CLIENTE	³
		//|	 ** NOTA DE DEVOLUCAO  **																|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSA1Dados 	:= 	ChkClieFor()
		cClieFor	:=	aSA1Dados[01]
		cLoja		:=	aSA1Dados[02]
		cCgc	:=	aSA1Dados[03]
	Else
		
		aSA2Dados 	:= 	ChkClieFor()
		cClieFor	:=	aSA2Dados[01]
		cLoja		:=	aSA2Dados[02]
		cTpRural	:=	aSA2Dados[03]
		cCgc		:=	aSA2Dados[04]
		cEstFor		:=	aSA2Dados[05]
		cIncrFor	:=	aSA2Dados[06]
	EndIf



	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³	  	"FOR"  NOS ITENS DA NOTA DE ENTRADA			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aProd)
		
		cProduto := PadR(AllTrim(aProd[nX][02]), nTamProd)
		nDescZF	 :=	aProd[nX][26]

		cPedido	 :=	aInfoItem[nX][01]
		cItemPV	 :=	aInfoItem[nX][02]
		cTes	 :=	aInfoItem[nX][03]
		cItemNF	 :=	aInfoItem[nX][04]

		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  POSICIONA CADASTRO DE PRODUTO    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If AllTrim(SB1->B1_COD) != AllTrim(cProduto)
			DbSelectArea('SB1');DbSetOrder(1)
			DbSeek(xFilial('SB1')+cProduto,.F.)
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  POSICIONA TIPOS DE ENTRADA E SAIDA  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		If AllTrim(SF4->F4_CODIGO) != AllTrim(cTes)
			DbSelectArea('SF4');DbSetOrder(1)
			DbSeek(xFilial('SF4')+cTes, .F.)
		EndIf

		cFormula  := SF4->F4_FORMULA
		cFormula1 := SF4->F4_FORM1
		cFormula2 := SF4->F4_FORM2
		cFormula3 := SF4->F4_FORM3
		cFormula4 := SF4->F4_FORM4
		
		If!Empty(cFormula) .And. Ascan(aFormula, cFormula) == 0
			Aadd(aFormula, cFormula)
		EndIf
		If!Empty(cFormula1) .And. Ascan(aFormula, cFormula1) == 0
			Aadd(aFormula, cFormula1)
		EndIf
		If!Empty(cFormula2) .And. Ascan(aFormula, cFormula2) == 0
			Aadd(aFormula, cFormula2)
		EndIf
		If!Empty(cFormula3) .And. Ascan(aFormula, cFormula3) == 0
			Aadd(aFormula, cFormula3)
		EndIf
		If!Empty(cFormula4) .And. Ascan(aFormula, cFormula4) == 0
			Aadd(aFormula, cFormula4)
		EndIf
		
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	  												³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lNfVinc 	:= .F.
		lNfVincRur 	:= .F.
		If AllTrim(SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD+SD1->D1_ITEM) != AllTrim(cNFiscal+cSerie+cClieFor+cLoja+cProduto+cItemNF) 
			DbSelectArea('SD1');DbSetOrder(1)	//	D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
			If DbSeek(xFilial('SF1')+cNFiscal+cSerie+cClieFor+cLoja+cProduto+cItemNF, .F.)
				lNfVinc 	:= IIF(!Empty(SD1->D1_NFORI) .And. !('CIAP'$SD1->D1_NFORI), .T., .F.)
				lNfVincRur 	:= IIF(!Empty(SD1->D1_NFPRODT), .T., .F.)
			EndIf
		Else
			lNfVinc 	:= IIF(!Empty(SD1->D1_NFORI) .And. !('CIAP'$SD1->D1_NFORI), .T., .F.)
			lNfVincRur 	:= IIF(!Empty(SD1->D1_NFPRODT), .T., .F.)		 
		EndIf

		If lNfVinc
										// F3_FILIAL+F3_SERIE+F3_NFISCAL+F3_CLIEFOR+F3_LOJA+F3_IDENTFT
			aSF3Dados 	:= 	GetAdvFVal('SF3', {'F3_EMISSAO', 'F3_SERIE', 'F3_NFISCAL', 'F3_ESPECIE', 'F3_CHVNFE'}, xFilial('SF3')+cSerie+cNFiscal+cClieFor+cLoja, 5, {'', '', '', '', ''})
			cDtOrig		:=	aSF3Dados[01]
			cSerOrig	:=	aSF3Dados[02]
			cNFOrig		:=	aSF3Dados[03]
			cEspOrig	:=	aSF3Dados[04]
			cChvOrig	:=	aSF3Dados[05]
			
			Aadd(aNfVinc,{cDtOrig, cSerOrig, cNFOrig, cCgc, SM0->M0_ESTCOB, cEspOrig, cChvOrig })
		EndIf

		If lNfVincRur
			Aadd(aNfVincRur, {SD1->D1_DTNFPRO, SD1->D1_SERINFV, SD1->D1_NFPRODT, 'NFP', cCgc, cEstFor, cIncrFor})
		EndIf
		
		
	Next

	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 	  AJUSTE MENSAGEM 			³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If AllTrim(SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_TIPO) != AllTrim(cNFiscal+cSerie+cClieFor+cLoja+cTipoNF) 
		DbSelectArea('SF1');DbSetOrder(1)	//	F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO
		If DbSeek(xFilial('SF1')+cClieFor+cLoja+cNFiscal+cSerie+cTipoNF,.F.)
			nVlrSegSoc  := 	SF1->F1_CONTSOC
			nVlrNota 	:= 	SF1->F1_VALMERC - SF1->F1_CONTSOC
			cMotorista	:= 	SF1->F1_MOTORIS
			cTransp		:=	SF1->F1_TRANSP
			cPlaca1   	:= 	SF1->F1_PLACA
			cUFPlaca1 	:= 	SF1->F1_ESTPLA
			cPlaca2   	:= 	SF1->F1_PLACA2
			cUFPlaca2 	:= 	SF1->F1_ESTPLA2
			cPlaca3   	:= 	SF1->F1_PLACA3
			cUFPlaca3 	:= 	SF1->F1_ESTPLA3			
		EndIf
	Else
		nVlrSegSoc 	:=	SF1->F1_CONTSOC
		nVlrNota 	:= 	SF1->F1_VALMERC - SF1->F1_CONTSOC
		cMotorista	:= 	SF1->F1_MOTORIS
		cTransp		:=	SF1->F1_TRANSP
		cPlaca1   	:= 	SF1->F1_PLACA
		cUFPlaca1 	:= 	SF1->F1_ESTPLA
		cPlaca2   	:= 	SF1->F1_PLACA2
		cUFPlaca2 	:= 	SF1->F1_ESTPLA2
		cPlaca3   	:= 	SF1->F1_PLACA3
		cUFPlaca3 	:= 	SF1->F1_ESTPLA3
	EndIf
		
		
  //	If nVlrSegSoc > 0
 //     cPercent := IIF(cTpRural == 'J', '2.50', '1.50') // VER MV_CONTSOC
  //    cMensCli  += 'VALOR LIQ. D/NF = R$ '+ AllTrim(TransForm(nVlrNota, '@R 999,999,999.99'))+' '
  //    cMensCli  += 'RET/SENAR '+cPercent+' % = R$ '+AllTrim(TransForm(nVlrSegSoc,'@R 999,999.99'))
  // EndIf
   

    cMensCli += IIF(!Empty(cMotorista) .AND. !(' MOTORISTA: '+AllTrim(cMotorista)+'. ' $ cMensCli) , ' MOTORISTA: '+AllTrim(cMotorista)+'. ','')		


   	If !Empty(cTransp) .And. Len(aTransp) == 0
   		DbSelectArea('SA4'); DbSetOrder(1)
   		If MsSeek(xFilial('SA4')+cTransp, .F.)
   			Aadd(aTransp, AllTrim(SA4->A4_CGC))
   			Aadd(aTransp, SA4->A4_NOME)
   			Aadd(aTransp, SA4->A4_INSEST)
   			Aadd(aTransp, SA4->A4_END)
   			Aadd(aTransp, SA4->A4_MUN)
   			Aadd(aTransp, Upper(SA4->A4_EST) )
   		EndIf
	EndIf

	If !Empty(cPlaca1)
		If Len(aVeiculo) > 0
			aVeiculo[01] := cPlaca1
			aVeiculo[02] := cUFPlaca1
		Else
			Aadd(aVeiculo, cPlaca1)
			Aadd(aVeiculo, cUFPlaca1)
			Aadd(aVeiculo,'')	//RNTC
		EndIf
	EndIf
	If !Empty(cPlaca2)
		If Len(aReboque) > 0
			aReboque[01] := cPlaca2
			aReboque[02] := cUFPlaca2
		Else
			Aadd(aReboque, cPlaca2)
			Aadd(aReboque, cUFPlaca2)
			Aadd(aReboque,'')	//RNTC
		EndIf
	EndIf
	//RETIRADO POR PIETRO
	/*
	If !Empty(cPlaca3)
		If Len(aReboqu2) > 0
			aReboqu2[01] := cPlaca3
			aReboqu2[02] := cUFPlaca3
		Else
			Aadd(aReboqu2, cPlaca3)
			Aadd(aReboqu2, cUFPlaca3)
			Aadd(aReboqu2,'')	//RNTC
		EndIf
	EndIf		   
	*/


EndIf




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	 ATUALIZA MENSAGEM CLIENTE	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX:= 1 To Len(aFormula)
	//cMensCli += AllTrim(Formula(aFormula[nX]))+' '
	cMensCli += IIF(!Empty(AllTrim(Formula(aFormula[nX]))) .AND. !(AllTrim(Formula(aFormula[nX])) $ cMensCli) , AllTrim(Formula(aFormula[nX])) + ' ','')
Next


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	 AJUSTE INDUSTRIALIZACAO\VALIDADE	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensCli := StrTran(cMensCli, '[II/II/II]', DtoC(dDataInd))
cMensCli := StrTran(cMensCli, '[FF/FF/FF]', DtoC(dDataVal))
    
    
    			
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³		 ATUALIZA DADOS PARA O NFESEFAZ	 			 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ParamIxb[01]   	:= 	aProd
ParamIxb[02]   	:= 	cMensCli
ParamIxb[03]   	:= 	cMensFis
ParamIxb[04]   	:= 	aDest
ParamIxb[05]   	:= 	aNota
ParamIxb[06]   	:= 	aInfoItem
ParamIxb[07]   	:= 	aDupl
ParamIxb[08]   	:= 	aTransp
ParamIxb[09]   	:= 	aEntrega
ParamIxb[10]  	:= 	aRetirada
ParamIxb[11]  	:= 	aVeiculo
ParamIxb[12]  	:= 	aReboque
ParamIxb[13]  	:= 	aNfVincRur
ParamIxb[14]	:=	aEspVol
ParamIxb[15]	:=	aNfVinc
ParamIxb[16]	:=	aDetPag	
//RETIRADO POR PIETRO
//ParamIxb[17]	:=	aObsCont
//ParamIxb[18]	:=	aReboqu2



If ExistBlock('ClearAcentos')

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 	ROTINA PARA RETIRAR CARACTERES ESPECIAIS		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nA := 1 To Len(ParamIxb)
	
		If ValType(ParamIxb[nA]) == 'A'
			For nB := 1 To Len(ParamIxb[nA])
				If ValType(ParamIxb[nA][nB]) == 'A'
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ 	ARRAY 3 NIVEIS [nA][nB][nC]			³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		            For nC := 1 To Len(ParamIxb[nA][nB])
						If ValType(ParamIxb[nA][nB][nC]) == 'C'
							If !Empty(ParamIxb[nA][nB][nC])
								ParamIxb[nA][nB][nC] := ExecBlock('ClearAcentos', .F., .F., ParamIxb[nA][nB][nC])							
							EndIf
						EndIf
					Next
				Else
		            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ 	ARRAY 2 NIVEIS [nA][nB]				³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			        For nB := 1 To Len(ParamIxb[nA])
						If ValType(ParamIxb[nA][nB]) == 'C'
							If !Empty(ParamIxb[nA][nB])							
								ParamIxb[nA][nB] := ExecBlock('ClearAcentos', .F., .F., ParamIxb[nA][nB])
							EndIf
						EndIf
					Next
				EndIf
			Next
		Else               
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ 	ARRAY 1 NIVEIS [nA]					³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ValType(ParamIxb[nA]) == 'C'
    			If !Empty(ParamIxb[nA])
					ParamIxb[nA] := ExecBlock('ClearAcentos', .F., .F., ParamIxb[nA])
				EndIf
			EndIf
	    EndIf
	Next

EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  RETORNA AS AREAS PARA A FUNCAO PRINCIPAL	|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaSA4)
RestArea(aAreaSA1)
RestArea(aAreaSB1)
RestArea(aAreaSF2)
RestArea(aAreaSD2)
RestArea(aAreaSF1)
RestArea(aAreaSD1)
RestArea(aAreaSF4)
RestArea(aAreaAtu)
Return(ParamIxb)
*****************************************************************************
Static Function ChkClieFor()
*****************************************************************************
aRetDados :={}
lCliente  := IIF(lNFSaida.And.!lNFDevol .Or. !lNFSaida.And.lNFDevol, .T., .F.)
cClieFor  := IIF(lNFSaida, SF2->F2_CLIENTE+SF2->F2_LOJA, SF1->F1_FORNECE+SF1->F1_LOJA)


If lCliente

	If AllTrim(cClieFor) != AllTrim(SA1->A1_COD+SA1->A1_LOJA)
		aDados 		:=	GetAdvFVal('SA1', {'A1_COD', 'A1_LOJA', 'A1_CGC'}, xFilial('SA1')+cClieFor, 1, {'', '', ''})
		cCliente	:=	aDados[01]
		cLoja		:=	aDados[02]
		cCGC		:=	aDados[03]
	Else
		cCliente	:=	SA1->A1_COD
		cLoja		:=	SA1->A1_LOJA
		cCGC		:=	SA1->A1_CGC
    EndIf

	Aadd(aRetDados, cCliente)
	Aadd(aRetDados, cLoja)
   Aadd(aRetDados, cCGC)
Else

	If AllTrim(cClieFor) != AllTrim(SA2->A2_COD+SA2->A2_LOJA)
		aSA2Dados 	:= 	GetAdvFVal('SA2', {'A2_COD', 'A2_LOJA', 'A2_TIPORUR' ,'A2_CGC', 'A2_EST', 'A2_INSCR'}, xFilial('SA2')+cClieFor, 1, {'', '', '', '', '', ''})
		cFornece	:=	aSA2Dados[01]
		cLoja		:=	aSA2Dados[02]
		cTpRural	:=	aSA2Dados[03]
		cCGC		:=	aSA2Dados[04]
		cEstFor		:=	aSA2Dados[05]
		cIncrFor	:=	aSA2Dados[06]
	Else
		cFornece	:=	SA2->A2_COD
		cLoja		:=	SA2->A2_LOJA
		cTpRural	:=	SA2->A2_TIPORUR
		cCGC		:=	SA2->A2_CGC
		cEstFor		:=	SA2->A2_EST
		cIncrFor	:=	SA2->A2_INSCR
	EndIf
	
	Aadd(aRetDados, cFornece)
	Aadd(aRetDados, cLoja) 
	Aadd(aRetDados, cTpRural) 
	Aadd(aRetDados, cCGC)
	Aadd(aRetDados, cEstFor) 
	Aadd(aRetDados, cIncrFor) 

EndIf
		

Return(aRetDados)
