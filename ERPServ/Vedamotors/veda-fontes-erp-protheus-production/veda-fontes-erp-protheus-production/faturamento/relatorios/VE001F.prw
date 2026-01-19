#include "rwmake.ch"

User Function VE001F

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no    grama atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CPERG,AREGISTROS,I,J,CSAVCUR1,CSAVROW1")
SetPrvt("CSAVCOL1,CSAVCOR1,CSAVSCR1,CBTXT,CBCONT,CABEC1")
SetPrvt("CABEC2,CABEC3,WNREL,NORDEM,TAMANHO,LIMITE")
SetPrvt("TITULO,CDESC1,CDESC2,CDESC3,CSTRING,ARETURN")
SetPrvt("AESTRU,NOMEPROG,NLASTKEY,M_PAG,ASTRU,CARQ")
SetPrvt("CPEDIDO,ANOTA,ATES,ACFS,NPRI,NCONTNF")
SetPrvt("NITENS,NTOTITENS,CIMP,CWIND,APARCELA,AVALOR")
SetPrvt("ASALDO,AVENCREA,ACFI,ACFF,ASERV,ACF")
SetPrvt("NNF,NCONT,NAC,X,NAT,Y")
SetPrvt("CTES1,CCF,CORIGEM,CORIG2,NTOTSERV,NTOTPROD")
SetPrvt("NIMP,NREG,CIMPSERV,CIMPISS,CIMPTOT,NOPC")
SetPrvt("CCOR,LCONTINUA,TOTAL,cEnd,cCidade,cEstado")
SetPrvt("CFONE,CCEP,CINSC,CCGC,CNOMFANT,CCFIMP,lImporta") 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Cliente      ³ VEDAMOTORS INDUSTRIA E COMERCIO DE JUNTAS LTDA          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programa     ³ VE001F.PRW       ³ Responsavel ³                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o    ³ Nota Fiscal Entrada/Saida                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Data        ³ 			       ³ Implantacao ³                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³Leonardo José Koerich Junior                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivos   ³ Impressao da nota fiscal Saida/Entrada                  ³±±
±±³             ³                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Arquivos    ³                                                         ³±±
±±³             ³                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Indices     ³                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros  ³ mv_par01      Da Nota Fiscal                            ³±±
±±³             ³ mv_par02      Ate a Nota Fiscal                         ³±±
±±³             ³ mv_par03      Da Serie                                  ³±±
±±³             ³ mv_par04		Tipo                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observacoes ³ É necessario que sejam customizados os campos "Placa do ³±±
±±³             ³ Veiculo" no item Transportador.        				  ³±±
±±³             ³                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CbTxt     :=""
CbCont    :="";cabec1:="";cabec2:="";cabec3:="";wnrel:=""
nOrdem    := 0
tamanho   :="P"  //M=132 colunas, P=80 colunas, G=220 colunas
limite    := 80
titulo    :="NOTA FISCAL ENTRADA/SAIDA"
cDesc1    :="Este programa ira emitir a Nota Fiscal de Saida/Entrada da"
cDesc2    :="Vedamotors Com. Ind. de Juntas Ltda"
cDesc3    :=""
cString   :="SF2" //Cabecalho da NF
aReturn   := { "Especial",1,"Administracao",1,2,1,"",1 }
aESTRU    := {}  // notas impressas
nomeprog  :="VE001F"
nLastKey  := 0
npesol    := 0.00
cPerg     :="VE001F"
lImporta  := .F.	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a Integridade dos dados de Saida                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel    := "VE001F"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

m_pag := 1

ValidPerg()

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.T.,"",tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

VerImp()

If lContinua == .F.
	return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio do Processamento da Nota Fiscal                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RptDetail()})
Return

Static Function RptDetail()

Local x,y
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Selecao de Chaves para os arquivos                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea ("SA1")
DbSetOrder(1)               // filial+cod para      CLIENTES
DbSelectArea ("SA2")
DbSetOrder(1)               // filial+cod para      FORNECEDORES
DbSelectArea ("SA4")
DbSetOrder(1)               // filial+cod para      TRANSPORTADORAS
DbSelectArea ("SB1")
DbSetOrder(1)               // filial+cod para      PRODUTOS
DbSelectArea ("SC5")
DbSetOrder(1)               // filial+ped           PED. VENDAS
DbSelectArea ("SC6")
DbSetOrder(1)               // filial+ped+item      ITENS DOS PED. DE VENDA
DbSelectArea ("SD2")
DbSetOrder(3)               // filias+doc+serie     ITENS NF
DbSelectArea ("SE1")
DbSetOrder(1)               // filias+titulo        CONTAS A RECEBER
DbSelectArea ("SF2")
dbSetOrder(1)               // filial+doc+serie     CAB. NFISCAL
DbSelectArea ("SF4")
DbSetOrder(1)               // filial+tes           TES

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva posicoes para movimento da regua de processamento      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea ("SF2")
SetRegua(SF2->(RECCOUNT()))

aNOTA     := {}
aTes      := {} //Tipo E.Saida
aCFs      := {} //Tipo CF
nPRI      := 0
nCONTNF   := 1
TOTAL     := 0
_CST      := Space(55)
_Chave    := Space(2)
_SUFRAMA  := Space(12)
_REDESP   := Space(6)
nSuframa  := 0.00
nSoma     := 0
TotPag    := Space(2)
_Pag      := 0

If mv_par04 == 1 // NOTA FISCAL DE SAIDA
	
	dbSelectArea ("SF2")
	dbSetOrder(1)
	dbGoTop()
	dbSeek(xFilial("SF2")+mv_par01+mv_par03,.T.)
	//grava os parametros antes da repeticao para resolver problema de posicionamento de sx1 qdo nota de saida for
	//gravar entrada na filial      
	cMvpar01 := mv_par01
	cMvpar02 := mv_par02 		
	cMvpar03 := mv_par03
	cMvpar04 := mv_par04
	cMvpar05 := mv_par05
	cMvpar06 := mv_par06
	cMvpar07 := mv_par07
	cMvpar08 := mv_par08
	cMvpar09 := mv_par09								
	//*******
	Do While !Eof() .and. SF2->F2_FILIAL == xFilial("SF2");
		.and. SF2->F2_DOC <= mv_par02
		
		If SF2->F2_SERIE # mv_par03
			dbSelectArea("SF2")
			dbSkip()
			Loop
		Endif
		
		IncRegua()
		
		If LastKey() == 286
			Exit
		Endif
		
		If SF2->F2_TIPO == "D" .or. SF2->F2_TIPO == "B"
			DbSelectArea ("SA2") //Cad. Fornecedores
			DbSeek(xFilial("SA2")+SF2->F2_CLIENTE+SF2->F2_LOJA)
		Else
			DbSelectArea ("SA1") //Cad. Clientes
			DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
		Endif
		
		DbSelectArea ("SD2") //Itens de venda da NF
		DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
		DbSelectArea ("SC5") //Pedidos de Venda
		DbSeek(xFilial("SC5")+SD2->D2_PEDIDO)
		DbSelectArea ("SF4") //TES
		DbSeek(xFilial("SF4")+SD2->D2_TES)
		
		nCONTNF   := 1
		nItens    := 0
		nTotItens := 38
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desdobramento de duplicatas                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aParcela :={}
		aValor   :={}
		aSALDO   :={}
		aVencrea :={}
		dbSelectArea("SE1") //Contas a Receber
		dbGoTop()
		dbSeek(xfilial("SE1")+SF2->F2_SERIE+SF2->F2_DUPL)
		Do While !Eof() .and. SE1->E1_NUM==SF2->F2_DUPL
			AADD(aParcela,SE1->E1_PARCELA)
			If (SE1->E1_MOEDA = 2)             // Modificado por Alexandre em 13/11/01.
				AADD(aValor  ,SE1->E1_VLCRUZ ) // Modificado por Alexandre em 13/11/01.
			Else							   // Modificado por Alexandre em 13/11/01.
				AADD(aValor  ,SE1->E1_VALOR  ) // Modificado por Alexandre em 13/11/01.
			Endif                              // Modificado por Alexandre em 13/11/01.
			AADD(aSALDO  ,SE1->E1_SALDO  )
			AADD(aVencrea,SE1->E1_VENCTO )
			DbSelectArea ("SE1") //Contas a receber
			DbSkip()
			Loop
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verificacao da Classificacao Fiscal dos Produtos               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aCFI  := {}  //Classificacao Fiscal
		aCFF  := {}  //Classificacao Fiscal
		aServ := {}  //Matriz de Servicos
		aTes  := {}  //Tipo E.Saida
		aCF   := {}  //Tipo CF
		nNF   := 1   //Nr. de notas fiscais
		nItens:= 0   //Nr. de itens
		nCONT := 0
		nSoma := 0
		
		DbSelectArea ("SD2") //Itens de venda da NF
		While !Eof() .and. SD2->D2_DOC == SF2->F2_DOC
			
			If SD2->D2_SERIE # SF2->F2_SERIE
				dbSelectArea("SD2")
				dbSkip()
				Loop
			Endif
			
			DbSelectArea ("SB1") //Descricao generica do produto
			DbSeek(xFilial("SB1")+SD2->D2_COD)// PRODUTO
			DbSelectArea ("SF4") //TES
			DbSeek(xFilial("SF4")+SD2->D2_TES)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Classificacao Fiscal                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			nAC := 0
			For X := 1 to LEN(aCFF)  //Classificacao Fiscal
				If aCFF[X,2] == SB1->B1_POSIPI .AND. SB1->B1_POSIPI # SPACE(10)
					nAC := 1
				Endif
			Next
			
			If nAC == 0 .AND. SB1->B1_POSIPI # SPACE(10)
				nCONT := nCONT+1
				AADD( aCFF,{STRZERO(nCONT,1),SB1->B1_POSIPI} )
			Endif
			
			If SB1->B1_POSIPI # SPACE(10)
				AADD( aCFI,{SD2->D2_COD," ",SB1->B1_POSIPI} )
			Endif
			
			nAt := 0
			For X:=1 to LEN(aTes)
				If ates[X] == SD2->D2_TES
					nAt :=1
					X := LEN(aTes)
				Endif
			Next
			
			If nAt == 0
				AADD( ates,SD2->D2_TES)
				AADD( aCF,SD2->D2_CF)
			Endif
			
			nSoma++ //numeracao de pagina ex 1 de 5
			
			DbSelectArea ("SD2")
			DbSkip()
			Loop
		End
		
		For X:=1 to LEN(aCFF)
			For Y:= 1 to LEN(aCFI)
				If aCFF[X,2] == aCFI[Y,3]
					aCFI[Y,2] := aCFF[X,1]
				Endif
			Next
		Next
		
		If nSoma <= 38
			TotPag := "01"
		Elseif nSoma > 38 .and. nSoma <= 76
			TotPag := "02"
		Elseif nSoma > 76 .and. nSoma <= 114
			TotPag := "03"
		Elseif nSoma > 114 .and. nSoma <= 152
			TotPag := "04"
		Elseif nSoma > 152 .and. nSoma <= 190
			TotPag := "05"
		Elseif nSoma > 190 .and. nSoma <= 228
			TotPag := "06"
		Elseif nSoma > 228 .and. nSoma <= 266
			TotPag := "07"
		Elseif nSoma > 266 .and. nSoma <= 304
			TotPag := "08"
		Elseif nSoma > 304 .and. nSoma <= 342
			TotPag := "09"
		Elseif nSoma > 342 .and. nSoma <= 380
			TotPag := "10"
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do Cabecalho da Nota                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		@ pRow()+0,126 PSAY SF2->F2_DOC
		
		If Subs(SF4->F4_CF,1,3) > "500"  //Se Saida
			@ pRow()+1, 088 PSAY "X"
		Else
			@ pRow()+1, 097 PSAY "X"  //Se Entrada
		Endif
		
		DbSelectArea ("SF4") // TIPOS DE ENTRADA E SAIDA
		cTes1 := space(05)
		
		If LEN(ates)>=1
			DbSeek(xFilial("SF4") + ates[1])
			cTes1 := ACF[1]
			@ pRow()+6, 001 PSAY SF4->F4_TEXTO
		Endif
		
		If LEN(ates)>=1
			@ pRow()  , 043 PSAY cTes1
		Endif
		
		If SF2->F2_TIPO == "N" .OR. SF2->F2_TIPO == "C" .OR. ;
			SF2->F2_TIPO == "P" .OR. SF2->F2_TIPO == "I"
			@ pRow()+3, 001 PSAY AllTrim(SA1->A1_NOME) + " (" + AllTrim(SA1->A1_COD) + ")"
			If LEN(ALLTRIM(SA1->A1_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA1->A1_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF2->F2_EMISSAO
			//If !Empty(SA1->A1_ENDENT)
			//	@ pRow()+2, 001 PSAY SA1->A1_ENDENT
			//Else
				@ pRow()+2, 001 PSAY SA1->A1_END
			//Endif
			//If !Empty(SA1->A1_BAIRROE)
			//	@ pRow()  , 075 PSAY SA1->A1_BAIRROE
			//Else
				@ pRow()  , 075 PSAY SA1->A1_BAIRRO
			//Endif
			//If !Empty(SA1->A1_CEPE)
			//	@ pRow()  , 104 PSAY Transform(SA1->A1_CEPE, "@R 99999-999")
			//Else
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEP, "@R 99999-999")
			//Endif
			@ pRow()  , 124 PSAY mv_par09
			//If !Empty(SA1->A1_MUNE)
			//	@ pRow()+2, 001 PSAY SA1->A1_MUNE
			//Else
				@ pRow()+2, 001 PSAY SA1->A1_MUN
			//Endif
			//If !Empty(SA1->A1_TELENT)
			//	@ pRow()  , 053 PSAY SA1->A1_TELENT
			//Else
				@ pRow()  , 053 PSAY SA1->A1_TEL
			//Endif
			//If !Empty(SA1->A1_ESTE)
			//	@ pRow()  , 081 PSAY SA1->A1_ESTE
			//Else
				@ pRow()  , 081 PSAY SA1->A1_EST
			//Endif
			@ pRow()  , 093 PSAY SA1->A1_INSCR
			@ pRow()  , 124 PSAY TIME()
			_SUFRAMA := SA1->A1_SUFRAMA            // Codigo Suframa
		Else
			@ pRow()+3, 001 PSAY Alltrim(SA2->A2_NOME) + " (" + alltrim(SA2->A2_COD) + ")"
			If LEN(ALLTRIM(SA2->A2_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA2->A2_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA2->A2_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA2->A2_CGC , "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF2->F2_EMISSAO
			@ pRow()+2, 001 PSAY SA2->A2_END
			@ pRow()  , 075 PSAY SA2->A2_BAIRRO
			@ pRow()  , 104 PSAY Transform(SA2->A2_CEP, "@R 99999-999")
			@ pRow()  , 124 PSAY mv_par09
			@ pRow()+2, 001 PSAY SA2->A2_MUN
			@ pRow()  , 053 PSAY SA2->A2_TEL
			@ pRow()  , 081 PSAY SA2->A2_EST
			@ pRow()  , 093 PSAY SA2->A2_INSCR
			@ pRow()  , 124 PSAY TIME()
		Endif
		
		dbSelectArea ("SD2")
		dbSetOrder(3)
		dbGoTop()
		dbSeek(xfilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE,.T.)
		cCF := SD2->D2_CF
		
		@ pRow()+4, 000 PSAY ""
		
		nItens	:= 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desdobramento de Duplicatas                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If nCONTNF == nNF
			If len(aParcela) >= 1
				@ pRow(), 001 PSAY AllTrim(SF2->F2_DOC) + "-" + aParcela[1]
				If aSALDO[1] == 0.00
					@ pRow(), 015 PSAY "QUITADA"
				Else
					@ pRow(), 015 PSAY aVencrea[1]
				Endif
				@ pRow(), 030 PSAY transform(aValor[1] , "@E 99,999,999.99")
			Endif
			If len(aParcela) >= 2
				@ pRow(), 048 PSAY alltrim(SF2->F2_DOC) + "-" + aParcela[2]
				If aSALDO[2] == 0.00
					@ pRow(), 062 PSAY "QUITADA"
				Else
					@ pRow(), 062 PSAY aVencrea[2]
				Endif
				@ pRow(), 075 PSAY transform(aValor[2] , "@E 99,999,999.99")
			Endif
			If len(aParcela) >= 3
				@ pRow(), 095 PSAY alltrim(SF2->F2_DOC) + "-" + aParcela[3]
				If aSALDO[3] == 0.00
					@ pRow(), 108 PSAY "QUITADA"
				Else
					@ pRow(), 108 PSAY aVencrea[3]
				Endif
				@ pRow(), 120 PSAY transform(aValor[3] , "@E 99,999,999.99")
			Endif
			
			////// SEGUNDA LINHA //////
			
			If len(aParcela) < 4
				@ pRow()+4, 000 PSAY ""
			Endif
			
			If len(aParcela) >= 4
				@ pRow()+1, 001 PSAY alltrim(SF2->F2_DOC) + "-" + aParcela[4]
				If aSALDO[4] == 0.00
					@ pRow(), 015 PSAY "QUITADA"
				Else
					@ pRow(), 015 PSAY aVencrea[4]
				Endif
				@ pRow(), 030 PSAY transform(aValor[4] , "@E 99,999,999.99")
			Endif
			
			If len(aParcela) >= 5
				@ pRow(), 048 PSAY alltrim(SF2->F2_DOC) + "-" + aParcela[5]
				If aSALDO[5] == 0.00
					@ pRow(), 062 PSAY "QUITADA"
				Else
					@ pRow(), 062 PSAY aVencrea[5]
				Endif
				@ pRow(), 075 PSAY transform(aValor[5] , "@E 99,999,999.99")
			Endif
			
			If len(aParcela) >= 6
				@ pRow(), 095 PSAY alltrim(SF2->F2_DOC) + "-" + aParcela[6]
				If aSALDO[6] == 0.00
					@ pRow(), 108 PSAY "QUITADA"
				Else
					@ pRow(), 108 PSAY aVencrea[6]
				Endif
				@ pRow(), 120 PSAY transform(aValor[6] , "@E 99,999,999.99")
				@ pRow()+3, 000 PSAY ""
			Endif
			
			If len(aParcela) < 6 .and. len(aParcela) > 3
				@ pRow()+3, 000 PSAY ""
			Endif
			
		Else
			@ pRow()+5, 000 PSAY ""
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Itens da Nota Fiscal                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		cOrig2   := Space(01)
		nTotServ := 0.00
		nTotProd := 0.00
		npesol   := 0.00
		cCod     := Space(15)
		cDescric := Space(60)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao dos itens da nota                            ³
		//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbSelectArea("SD2")
		dbSetOrder(3) //D2_FILIAL+D2_DOC+D2_SERIE+D2_GRUPO+D2_COD
		dbGoTop()
		dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE,.T.)
		Do While !Eof() .and. SD2->D2_DOC == SF2->F2_DOC
			
			If SD2->D2_SERIE # SF2->F2_SERIE
				dbSelectArea("SD2")
				dbSkip()
				Loop
			Endif
			
			DbSelectArea ("SB1") //Descricao do produto
			DbSeek(xFilial("SB1")+SD2->D2_COD)   // PRODUTO
			If SB1->B1_TIPO == "MO"
				AADD(aServ,{SD2->D2_COD,SD2->D2_QUANT,SD2->D2_TOTAL,SD2->D2_PEDIDO,SD2->D2_ITEMPV})
				nTotServ := nTotServ + SD2->D2_TOTAL
				DbSelectArea ("SD2") //Itens de venda da N. Fiscal
				DbSkip()
				Loop
			Endif
			
			DbSelectArea ("SC6")  //Itens dos pedidos de venda
			DbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV)
			DbSelectArea ("SF4") //TES
			DbSeek(xFilial("SF4")+SD2->D2_TES)
			
			cPedido  := SD2->D2_PEDIDO
			nSuframa += SD2->D2_DESCZFR
			
			@ prow()+1,001 PSAY SUBSTR(SB1->B1_COD,1,15)
			@ prow()  ,018 PSAY SUBSTR(SB1->B1_DESC,1,50)
			
			_Chave := SB1->B1_ORIGEM+"0"
			
			For X:=1 to LEN(aCFI)
				If SD2->D2_COD==aCFI[X,1]
					@ pRow(),077 PSAY aCFI[X,2]          //0,84
				Endif
			Next
			
			nImp:=0
			If SF2->F2_BASEICM == SF2->F2_VALBRUT .and. nImp == 0
				@ pRow(),079 PSAY alltrim(SB1->B1_ORIGEM)+SF4->F4_SITTRIB        //0,86
				cOrig2:="0"
				nImp  :=1
			Endif
			If SF4->F4_BASEICM # SF2->F2_VALBRUT .and. nImp == 0
				@ pRow(),079 PSAY alltrim(SB1->B1_ORIGEM)+SF4->F4_SITTRIB        //0,86
				cOrig2:="2"
				nImp  :=1
			Endif
			If SF4->F4_LFICM == "I" .and. nImp == 0
				@ pRow()  ,079 PSAY alltrim(SB1->B1_ORIGEM)+SF4->F4_SITTRIB      //0,86
				cOrig2:="4"
				nImp  :=1
			Endif
			If NIMP == 0
				@ PROW()  ,079 PSAY ALLTRIM(SB1->B1_ORIGEM)+SF4->F4_SITTRIB      //0,86
				NIMP := 1
			Endif
			
			@ pRow()  ,083 PSAY SD2->D2_UM                                       //0,90
			@ pRow()  ,086 PSAY Transform(SD2->D2_QUANT , "@E 99,999.999")         //0,82
			
			If SF2->F2_TIPO # "I"
				If !Empty(_SUFRAMA)
					@ pRow(),100 PSAY transform(SC6->C6_PRCVEN , "@E 9,999.99")
					@ pRow(),113 PSAY transform(SD2->D2_QUANT * SC6->C6_PRCVEN , "@E 99,999.99")
				Else
					@ pRow(),100 PSAY transform(SD2->D2_PRCVEN , "@E 9,999.99")
					@ pRow(),113 PSAY transform(SD2->D2_TOTAL  , "@E 99,999.99")  //SD2->D2_QUANT * SD2->D2_PRCVEN //ALTERADO POR ADRIANO EM 24/04/02
				Endif
				
				If SD2->D2_PICM > 0
					@ pRow(),123 PSAY transform(SD2->D2_PICM , "@E 99")
				Else
					@ pRow(),123 PSAY "0"
				Endif
			Endif
			If SD2->D2_IPI > 0
				@ pRow()  ,127 PSAY transform(SD2->D2_IPI , "@E 99")
			Else
				@ pRow()  ,127 PSAY "0"
			Endif
			If SD2->D2_VALIPI > 0.00
				@ pRow()  ,130 PSAY transform(SD2->D2_VALIPI , "@E 9999.99")
			Else
				@ pRow()  ,130 PSAY "0,00"
			Endif
			
			If nItens > 38
				DbSelectArea ("SD2")
				nReg:=recno()
				nCONTNF:=nCONTNF+1
				Continua()
				DbSelectArea ("SD2")
				dbGoTo(nReg)
				nItens:=0
				@ pRow()  ,003 PSAY "CONTINUACAO..."
				@ pRow()+1,000 PSAY ""
				nItens := nItens+1
			EndIf
			
			nTotProd := nTotProd + SD2->D2_TOTAL
			nItens   := nItens + 1
			
			DbSelectArea("SD2")
			DbSkip()
		EndDo
		
		If !Empty(_SUFRAMA)
			@ pRow()+1,018 PSAY "DESCONTO ICMS 7%"
			@ pRow()  ,111 PSAY Transform(nSuframa , "@E 9,999.99")
		Else
			@ pRow()+1,000 PSAY	""
		Endif
		
		@ pRow()+(nTotItens - nItens) + 4,000 PSAY ""
		
		cImpServ := "N"
		cImpIss  := "N"
		cImpTot  := "N"
		nItSer   := 0
		nTItSer  := 5
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Base de Calculo do Imposto									  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If SF2->F2_BASEICM > 0.00
			@ pRow() + 1,001 PSAY transform(SF2->F2_BASEICM , "@E 999,999.99")
		Else
			@ pRow() + 1,003 PSAY "0,00"
		Endif
		If SF2->F2_VALICM > 0.00
			@ pRow()  ,032 PSAY transform(SF2->F2_VALICM , "@E 999,999.99")
		Else
			@ pRow()  ,035 PSAY "0,00"
		Endif
		If SF2->F2_BRICMS > 0.00
			@ pRow()  ,060 PSAY transform(SF2->F2_BRICMS , "@E 999,999.99")
		Else
			@ pRow()  ,063 PSAY "0,00"
		Endif
		If SF2->F2_ICMSRET > 0.00
			@ pRow()  ,088 PSAY transform(SF2->F2_ICMSRET , "@E 999,999.99")
		Else
			@ pRow()  ,091 PSAY "0,00"
		Endif
		If SF2->F2_TIPO # "I"
			If !Empty(_SUFRAMA)
				@ pRow()  ,115 PSAY transform(nTotProd+nSuframa ,  "@E 999,999.99")
			Else
				@ pRow()  ,115 PSAY transform(nTotProd ,  "@E 999,999.99")
			Endif
		Else
			@ pRow()  ,118 PSAY "0,00"
		Endif
		
		@ pRow()+2,000 PSAY ""
		
		If SF2->F2_FRETE > 0.00
			@ pRow()  ,001 PSAY transform(SF2->F2_FRETE , "@E 999,999.99")
		Else
			@ pRow()  ,003 PSAY "0,00"
		Endif
		If SF2->F2_SEGURO > 0.00
			@ pRow()  ,032 PSAY transform(SF2->F2_SEGURO , "@E 999,999.99")
		Else
			@ pRow()  ,035 PSAY "0,00"
		Endif
		
		@ pRow()  ,063 PSAY "0,00"
		
		If SF2->F2_VALIPI > 0.00
			@ pRow()  ,088 PSAY transform(SF2->F2_VALIPI, "@E 999,999.99")
		Else
			@ pRow()  ,091 PSAY "0,00"
		Endif
		If SF2->F2_TIPO # "I"
			@ pRow()  ,115 PSAY transform(SF2->F2_VALBRUT, "@E 999,999.99")
		Else
			@ pRow()  ,118 PSAY "0,00"
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transportadoras                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		DbSelectArea ("SA4") //Cad. de Transportadoras
		DbSeek(xFilial("SA4")+SF2->F2_TRANSP)
		@ pRow()+3, 001 PSAY ALLTRIM(SA4->A4_NOME)+" - "+SA4->A4_COD
		If SC5->C5_TPFRETE == "F"  // SE FRETE FOB (Free on Board)
			@ pRow(), 084 PSAY "2"
		Endif
		If SC5->C5_TPFRETE == "C" // SE FRETE CIF (Cost Insurance Freight)
			@ pRow(), 084 PSAY "1"
		Endif
		
		@ pRow(), 088 PSAY "" //SC5->C5_PLACA
		@ pRow(), 099 PSAY SA4->A4_EST
		
		If LEN(AllTrim(SA4->A4_CGC))==11
			@ pRow(), 106 PSAY transform(SA4->A4_CGC , "@R 999.999.999-99")
		Endif
		If LEN(AllTrim(SA4->A4_CGC))==14
			@ pRow(), 106 PSAY transform(SA4->A4_CGC , "@R 99.999.999/9999-99")
		Endif
		
		@ pRow()+2, 001 PSAY SA4->A4_END
		@ pRow()  , 070 PSAY SA4->A4_MUN
		@ pRow()  , 101 PSAY SA4->A4_EST
		@ pRow()  , 106 PSAY Transform(SA4->A4_INSEST, "@R 999.999.999")
		
		@ pRow()+2, 000 PSAY ""
		
		If !Empty(mv_par08)
			@ pRow()  , 001 PSAY mv_par08
		Else
			@ pRow()  , 005 PSAY "0,00"
		Endif
		
		/*
		If SC5->C5_VOLUME1 > 0
		@ pRow()  , 001 PSAY SC5->C5_VOLUME1
		Else
		@ pRow()  , 005 PSAY "0,00"
		Endif
		*/
		@ pRow()  , 017 PSAY mv_par07//SC5->C5_ESPECI1
		@ pRow()  , 039 PSAY "VEDAMOTORS"//SC5->C5_MARCA
		@ pRow()  , 076 PSAY SC5->C5_NUM
		
		If !Empty(mv_par06)
			@ pRow()  , 103 PSAY transform(mv_par06 , "@E 999,999.99")
		Else
			@ pRow()  , 106 PSAY "0,00"
		Endif
		If !Empty(mv_par05)
			@ pRow()  , 124 PSAY transform(mv_par05 , "@E 999,999.99")
		Else
			@ pRow()  , 126 PSAY "0,00"
		Endif
		
		dbSelectArea("SC5")
		RecLock("SC5",.F.)
		SC5->C5_PBRUTO  := mv_par06
		SC5->C5_PESOL   := mv_par05
		SC5->C5_VOLUME1 := mv_par08
		SC5->C5_ESPECI1 := mv_par07
		MsUnLock("SC5")
		
		dbSelectArea("SF2")
		RecLock("SF2",.F.)
		SF2->F2_PBRUTO  := mv_par06
		SF2->F2_PLIQUI  := mv_par05
		SF2->F2_VOLUME1 := mv_par08
		SF2->F2_ESPECI1 := mv_par07
		MsUnLock("SF2")
		
		/*
		If SC5->C5_PBRUTO > 0.00
		@ pRow()  , 103 PSAY transform(SC5->C5_PBRUTO , "@E 999,999.99")
		Else
		@ pRow()  , 106 PSAY "0,00"
		Endif
		If SC5->C5_PESOL > 0.00
		@ pRow()  , 124 PSAY transform(SC5->C5_PESOL , "@E 999,999.99")
		Else
		@ pRow()  , 126 PSAY "0,00"
		Endif
		*/
		//		_CST := Posicione("SX5",1,xFilial("SX5")+"S0"+_Chave,"X5_DESCRI")
		//		@ pRow()+3, 001 PSAY "C.S.T: " + _Chave + " - " + Substr(_CST,1,48)
		
		_REDESP := SC5->C5_REDESP
		
		//If !Empty(_SUFRAMA) .or.!Empty(_REDESP)
		If !Empty(_REDESP) //linha adicionada por Adriano em 09/01/04
			//@ pRow()+3, 001 PSAY "Suframa: " + _SUFRAMA
			If !Empty(_REDESP) //Redespacho
				@ pRow(), 030 PSAY "Redespacho: "
				cTransRed := Posicione("SA4",1,xFilial("SA4")+SC5->C5_REDESP,"A4_NOME")
				cFoneRed  := Posicione("SA4",1,xFilial("SA4")+SC5->C5_REDESP,"A4_TEL")
				@ pRow(), 043 PSAY ALLTRIM(cTransRed)
				@ pRow()+1, 043 PSAY cFoneRed
			Endif
		Else
			@ pRow()+3, 000 PSAY ""
		Endif
		
		cMens := Space(200)
		cMens := Posicione("SM4",1,xFilial("SM4")+SC5->C5_MENPAD,"M4_FORMULA")
		@ pRow()+1, 001 PSAY Subs(cMens,1,50)
		@ pRow()+1, 001 PSAY Subs(cMens,51,50)
		@ pRow()+1, 001 PSAY Subs(cMens,102,50)
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=1
			@ pRow()  , 001 PSAY aCFF[1][1]+" - "+aCFF[1][2]
		Endif
		If LEN(aCFF)>=2
			@ pRow()  , 021 PSAY aCFF[2][1]+" - "+aCFF[2][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=3
			@ pRow()  , 001 PSAY aCFF[3][1]+" - "+aCFF[3][2]
		Endif
		If LEN(aCFF)>=4
			@ pRow()  , 021 PSAY aCFF[4][1]+" - "+aCFF[4][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=5
			@ pRow()  , 001 PSAY aCFF[5][1]+" - "+aCFF[5][2]
		Endif
		If LEN(aCFF)>=6
			@ pRow()  , 021 PSAY aCFF[6][1]+" - "+aCFF[6][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=7
			@ pRow()  , 001 PSAY aCFF[7][1]+" - "+aCFF[7][2]
		Endif
		If LEN(aCFF)>=8
			@ pRow()  , 021 PSAY aCFF[8][1]+" - "+aCFF[8][2]
		Endif
		_Pag++
		@ pRow()+1 , 045 PSAY "Pag.: " + AllTrim(Strzero(_Pag,2)) + " de " + TotPag
		
		@ pRow()+5, 119 PSAY SF2->F2_DOC
		@ pRow()+5, 000 PSAY ""
		
		DbSelectArea ("SD2")
		DbGoTop()
		Dbseek(xfilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
		DbSelectArea ("SF2")
		If ALLTRIM(SF2->F2_CLIENTE) == '22111' .and. SF2->F2_LOJA == '02'
			cMens := OemToAnsi("Confirma gravação desta nota fiscal na base de dados da (FILIAL) ")
			If MsgYesNo(cMens,OemToAnsi("ATEN€AO"))   
			
					// Verificar antes de inserir nota fiscal de entrada se a mesma ja foi
					// inserida
					dbSelectArea ("SF1")
					dbSetOrder(1) 	
					dbgotop()
					dbSeek("02"+SF2->F2_DOC+SF2->F2_SERIE+"R00013"+"01",.T.)  
					if (("02"+SF2->F2_DOC+SF2->F2_SERIE+"R00013") == (SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE))
						MsgBox("Nota Fiscal ja esta gravada !!!") 
					else
						U_VED065(SF2->F2_DOC, SF2->F2_SERIE) 					
					endif     			
			EndIf
		EndIf                         
		//alimentando parâmetros
		mv_par01 := cMvpar01
		mv_par02 := cMvpar02
		mv_par03 := cMvpar03
		mv_par04 := cMvpar04
		mv_par05 := cMvpar05
		mv_par06 := cMvpar06
		mv_par07 := cMvpar07
		mv_par08 := cMvpar08
		mv_par09 := cMvpar09
		//*******		
		DbSelectArea ("SF2")
		DbSkip()     // salta para proxima nota                       
		
		// Caso o cliente for a filial 02 grava nf de entrada na filial
	EndDo
	
Else
 if MV_PAR04 == 2	
	nTotProd  := 0.00
	nItens    := 0
	nTotItens := 38
	cCod      := Space(15)
	cDescric  := Space(60)
	nD1_QUANT := 0
	nD1_VUNIT := 0
	nD1_TOTAL := 0
	
	dbSelectArea ("SF1")
	dbSetOrder(1)
	dbgotop()
	dbSeek(xFilial("SF1")+mv_par01+mv_par03,.T.)
	Do While !Eof() .and. SF1->F1_FILIAL == xFilial("SF1") .and. ;
		SF1->F1_DOC <= mv_par02
		
		If SF1->F1_SERIE # mv_par03
			dbSelectArea("SF1")
			dbSkip()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desdobramento de duplicatas                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aParcela :={}
		aValor   :={}
		aSALDO   :={}
		aVencrea :={}
		dbSelectArea("SE2") //Contas a Pagar
		dbGoTop()
		dbSeek(xfilial("SE2")+SF1->F1_SERIE+SF1->F1_DUPL)
		Do While !Eof() .and. SE2->E2_NUM==SF1->F1_DUPL
			AADD(aParcela,SE2->E2_PARCELA)
			If (SE2->E2_MOEDA = 2)               // Modificado por Alexandre em 13/11/01.
				AADD(aValor  ,SE2->E2_VLCRUZ )   // Modificado por Alexandre em 13/11/01.
			Else                                 // Modificado por Alexandre em 13/11/01.
				AADD(aValor  ,SE2->E2_VALOR  )   // Modificado por Alexandre em 13/11/01.
			Endif                                // Modificado por Alexandre em 13/11/01.
			AADD(aSALDO  ,SE2->E2_SALDO  )
			AADD(aVencrea,SE2->E2_VENCTO )
			DbSelectArea ("SE2") //Contas a Pagar
			DbSkip()
			Loop
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verificacao da Classificacao Fiscal dos Produtos               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aCFI  := {}  //Classificacao Fiscal
		aCFF  := {}  //Classificacao Fiscal
		aServ := {}  //Matriz de Servicos
		aTes  := {}  //Tipo E.Saida
		aCF   := {}  //Tipo CF
		nNF   := 1   //Nr. de notas fiscais
		nItens:= 0   //Nr. de itens
		nCONT := 0
		nSoma := 0
		
		DbSelectArea ("SD1") //Itens de venda da NF
		dbSetOrder(1)
		dbGoTop()
		dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE,.T.)
		While !Eof() .and. SD1->D1_DOC == SF1->F1_DOC
			
			If SD1->D1_SERIE # SF1->F1_SERIE
				dbSelectArea("SD1")
				dbSkip()
				Loop
			Endif
			
			DbSelectArea ("SB1") //Descricao generica do produto
			DbSeek(xFilial("SB1")+SD1->D1_COD)// PRODUTO
			DbSelectArea ("SF4") //TES
			DbSeek(xFilial("SF4")+SD1->D1_TES)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Classificacao Fiscal                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			                                               	
			nAC := 0
			For X := 1 to LEN(aCFF)  //Classificacao Fiscal
				If aCFF[X,2] == SB1->B1_POSIPI .AND. SB1->B1_POSIPI # SPACE(10)
					nAC := 1
				Endif
			Next
			
			If nAC == 0 .AND. SB1->B1_POSIPI # SPACE(10)
				nCONT := nCONT+1
				AADD( aCFF,{STRZERO(nCONT,1),SB1->B1_POSIPI} )
			Endif
			
			If SB1->B1_POSIPI # SPACE(10)
				AADD( aCFI,{SD1->D1_COD," ",SB1->B1_POSIPI} )
			Endif
			
			nAt := 0
			For X:=1 to LEN(aTes)
				If ates[X] == SD1->D1_TES
					nAt :=1
					X := LEN(aTes)
				Endif
			Next
			
			If nAt == 0
				AADD( ates,SD1->D1_TES)
				AADD( aCF,SD1->D1_CF)
			Endif
			
			nSoma++ //numeracao de pagina ex 1 de 5
			
			DbSelectArea ("SD1")
			DbSkip()
		End
		
		For X:=1 to LEN(aCFF)
			For Y:= 1 to LEN(aCFI)
				If aCFF[X,2] == aCFI[Y,3]
					aCFI[Y,2] := aCFF[X,1]
				Endif
			Next
		Next
		
		If nSoma <= 38
			TotPag := "01"
		Elseif nSoma > 38 .and. nSoma <= 76
			TotPag := "02"
		Elseif nSoma > 76 .and. nSoma <= 114
			TotPag := "03"
		Elseif nSoma > 114 .and. nSoma <= 152
			TotPag := "04"
		Elseif nSoma > 152 .and. nSoma <= 190
			TotPag := "05"
		Elseif nSoma > 190 .and. nSoma <= 228
			TotPag := "06"
		Elseif nSoma > 228 .and. nSoma <= 266
			TotPag := "07"
		Elseif nSoma > 266 .and. nSoma <= 304
			TotPag := "08"
		Elseif nSoma > 304 .and. nSoma <= 342
			TotPag := "09"
		Elseif nSoma > 342 .and. nSoma <= 380
			TotPag := "10"
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do Cabecalho da Nota                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		@ pRow()+1, 126 PSAY SF1->F1_DOC
		@ pRow()+1, 101 PSAY "X"  //Entrada
		
		DbSelectArea ("SF4") // TIPOS DE ENTRADA E SAIDA
		cTes1 := space(05)
		
		If LEN(ates)>=1
			DbSeek(xFilial("SF4") + ates[1])
			cTes1 := ACF[1]
			@ pRow()+6, 001 PSAY SF4->F4_TEXTO
		Endif
		
		If LEN(ates)>=1
			@ pRow()  , 043 PSAY cTes1
		Endif
		
		If SF1->F1_TIPO == "D" .OR. SF1->F1_TIPO == "B"
			DbSelectArea ("SA1")
			dbSetOrder(1) //Cod+Loja
			dbGoTop()
			DbSeek(xFilial("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA)
			
			@ pRow()+3, 001 PSAY AllTrim(SA1->A1_NOME) + " (" + AllTrim(SA1->A1_COD) + ")"
			If LEN(ALLTRIM(SA1->A1_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA1->A1_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF1->F1_EMISSAO
			If !Empty(SA1->A1_ENDENT)
				@ pRow()+2, 001 PSAY SA1->A1_ENDENT
			Else
				@ pRow()+2, 001 PSAY SA1->A1_END
			Endif
			If !Empty(SA1->A1_BAIRROE)
				@ pRow()  , 075 PSAY SA1->A1_BAIRROE
			Else
				@ pRow()  , 075 PSAY SA1->A1_BAIRRO
			Endif
			If !Empty(SA1->A1_CEPE)
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEPE, "@R 99999-999")
			Else
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEP, "@R 99999-999")
			Endif
			@ pRow()  , 124 PSAY mv_par09
			If !Empty(SA1->A1_MUNE)
				@ pRow()+2, 001 PSAY SA1->A1_MUNE
			Else
				@ pRow()+2, 001 PSAY SA1->A1_MUN
			Endif
			If !Empty(SA1->A1_TELENT)
				@ pRow()  , 053 PSAY SA1->A1_TELENT
			Else
				@ pRow()  , 053 PSAY SA1->A1_TEL
			Endif
			If !Empty(SA1->A1_ESTE)
				@ pRow()  , 081 PSAY SA1->A1_ESTE
			Else
				@ pRow()  , 081 PSAY SA1->A1_EST
			Endif
			@ pRow()  , 093 PSAY SA1->A1_INSCR
			@ pRow()  , 124 PSAY TIME()
		Else
		DbSelectArea ("SA2") //Cad. Fornecedores
		dbSetOrder(1) //Cod+Loja
		dbGoTop()
		DbSeek(xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA)

			@ pRow()+3, 003 PSAY Alltrim(SA2->A2_NOME) + " (" + alltrim(SA2->A2_COD) + ")"
			If LEN(ALLTRIM(SA2->A2_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA2->A2_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA2->A2_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA2->A2_CGC , "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF1->F1_EMISSAO
			@ pRow()+2, 001 PSAY SA2->A2_END
			@ pRow()  , 075 PSAY SA2->A2_BAIRRO
			@ pRow()  , 104 PSAY Transform(SA2->A2_CEP, "@R 99999-999")
			@ pRow()  , 124 PSAY mv_par09
			@ pRow()+2, 001 PSAY SA2->A2_MUN
			@ pRow()  , 053 PSAY SA2->A2_TEL
			@ pRow()  , 081 PSAY SA2->A2_EST
			@ pRow()  , 093 PSAY Transform(SA2->A2_INSCR, "@R 999.999.999")
			@ pRow()  , 124 PSAY TIME()
		Endif
		
		@ pRow()+4, 000 PSAY ""
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desdobramento de Duplicatas                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If nCONTNF == nNF
			If len(aParcela) >= 1
				@ pRow(), 001 PSAY AllTrim(SF1->F1_DOC) + "-" + aParcela[1]
				If aSALDO[1] == 0.00
					@ pRow(), 015 PSAY "QUITADA"
				Else
					@ pRow(), 015 PSAY aVencrea[1]
				Endif
				@ pRow(), 030 PSAY transform(aValor[1] , "@E 99,999,999.99")
			Endif
			If len(aParcela) >= 2
				@ pRow(), 048 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[2]
				If aSALDO[2] == 0.00
					@ pRow(), 062 PSAY "QUITADA"
				Else
					@ pRow(), 062 PSAY aVencrea[2]
				Endif
				@ pRow(), 075 PSAY transform(aValor[2] , "@E 99,999,999.99")
			Endif
			If len(aParcela) >= 3
				@ pRow(), 095 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[3]
				If aSALDO[3] == 0.00
					@ pRow(), 108 PSAY "QUITADA"
				Else
					@ pRow(), 108 PSAY aVencrea[3]
				Endif
				@ pRow(), 120 PSAY transform(aValor[3] , "@E 99,999,999.99")
			Endif
			
			////// SEGUNDA LINHA //////
			
			If len(aParcela) < 4
				@ pRow()+4, 000 PSAY ""
			Endif
			
			If len(aParcela) >= 4
				@ pRow()+1, 001 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[4]
				If aSALDO[4] == 0.00
					@ pRow(), 015 PSAY "QUITADA"
				Else
					@ pRow(), 015 PSAY aVencrea[4]
				Endif
				@ pRow(), 030 PSAY transform(aValor[4] , "@E 99,999,999.99")
			Endif
			
			If len(aParcela) >= 5
				@ pRow(), 048 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[5]
				If aSALDO[5] == 0.00
					@ pRow(), 062 PSAY "QUITADA"
				Else
					@ pRow(), 062 PSAY aVencrea[5]
				Endif
				@ pRow(), 075 PSAY transform(aValor[5] , "@E 99,999,999.99")
			Endif
			
			If len(aParcela) >= 6
				@ pRow(), 095 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[6]
				If aSALDO[6] == 0.00
					@ pRow(), 108 PSAY "QUITADA"
				Else
					@ pRow(), 108 PSAY aVencrea[6]
				Endif
				@ pRow(), 120 PSAY transform(aValor[6] , "@E 99,999,999.99")
				@ pRow()+3, 000 PSAY ""
			Endif
			
			If len(aParcela) < 6 .and. len(aParcela) > 3
				@ pRow()+3, 000 PSAY ""
			Endif
			
		Else
			@ pRow()+5, 000 PSAY ""
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	Impressao dos Itens
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbSelectArea("SD1")
		dbSetOrder(1)
		dbGoTop()
		dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.T.)
		Do While !Eof() .and. SD1->D1_DOC == SF1->F1_DOC
			
			If SD1->D1_SERIE # SF1->F1_SERIE
				dbSelectArea("SD1")
				dbSkip()
				Loop
			Endif
			
			DbSelectArea ("SB1") //Descricao generica do produto
			dbSetOrder(1)
			dbGoTop()
			DbSeek(xFilial("SB1")+SD1->D1_COD)// PRODUTO
			
			cCod      := SD1->D1_COD
			cDescric  := SB1->B1_DESC
			nD1_TOTAL := SD1->D1_TOTAL
			nD1_VUNIT := SD1->D1_VUNIT
			
			If SF1->F1_TIPO == "D"
				dbSelectArea("SD2")
				dbSetOrder(3)
				dbGoTop()
				IF	dbSeek(xFilial("SD2")+SD1->D1_NFORI+SD1->D1_SERIORI+SF1->F1_FORNECE+SF1->F1_LOJA+SD1->D1_COD+SD1->D1_ITEMORI,.F.)
					//nD1_TOTAL := SD1->D1_TOTAL
					//nD1_VUNIT := SD1->D1_VUNIT
					nD1_TOTAL := SD1->D1_TOTAL - SD1->D1_VALDESC
					nD1_VUNIT := (nD1_TOTAL/SD1->D1_QUANT)
					dbSelectArea("SC6")
					dbSetOrder(1)
					dbGoTop()
					IF	dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV,.F.)
						cDESCRIC := SC6->C6_DESCRI
					EndIf
				EndIf
				DbCloseArea("SD2")
				DbCloseArea("SC6")
			EndIf
			
			@ prow()+1, 001 PSAY AllTrim(cCod)
			@ prow()  , 018 PSAY Subs(cDescric,1,60)
			
			_CF := 0
			For X:=1 to LEN(aCFI)
				If SD1->D1_COD==aCFI[X,1] .and. _CF == 0
					_CF := 1
					cCFIMP := aCFI[X,2]
					@ pRow(),079 PSAY Substr(cCFIMP,1,1)              //ALTERADO DE 77 P/74
				Endif
			Next
			
			nImp:=0
			If SF1->F1_BASEICM == SF1->F1_VALBRUT .and. nImp == 0
				@ pRow(),081 PSAY alltrim(SB1->B1_ORIGEM)+SF4->F4_SITTRIB
				cOrig2:="0"
				nImp  :=1
			Endif
			If SF4->F4_BASEICM # SF1->F1_VALBRUT .and. nImp == 0
				@ pRow(),081 PSAY alltrim(SB1->B1_ORIGEM)+SF4->F4_SITTRIB
				cOrig2:="2"
				nImp  :=1
			Endif
			If SF4->F4_LFICM == "I" .and. nImp == 0
				@ pRow()  ,081 PSAY alltrim(SB1->B1_ORIGEM)+SF4->F4_SITTRIB
				cOrig2:="4"
				nImp  :=1
			Endif
			If NIMP == 0
				@ PROW()  ,081 PSAY ALLTRIM(SB1->B1_ORIGEM)+SF4->F4_SITTRIB
				NIMP := 1
			Endif
			
			@ pRow(),084 PSAY SD1->D1_UM
			@ pRow(),088 PSAY transform(SD1->D1_QUANT, "@E 999,999")
			
			IF SF1->F1_TIPO # "I"
				@ pRow(),100 PSAY transform(nD1_VUNIT, "@E 9,999.99")
				@ pRow(),113 PSAY transform(nD1_TOTAL, "@E 99,999.99")
				If SD1->D1_PICM > 0.00
					@ pRow(),123 PSAY transform(SD1->D1_PICM , "@E 99")
				Else
					@ pRow(),124 PSAY "0"
				Endif
			Endif
			
			If SD1->D1_IPI > 0
				@ pRow()  ,127 PSAY transform(SD1->D1_IPI , "@E 99")
			Else
				@ pRow()  ,128 PSAY "0"
			Endif
			If SD1->D1_VALIPI > 0.00
				@ pRow()  ,130 PSAY transform(SD1->D1_VALIPI , "@E 9999.99")
			Else
				@ pRow()  ,133 PSAY "0,00"
			Endif
			
			nTotProd := nTotProd + nD1_TOTAL
			nItens 	 := nItens + 1
			
			If nItens > 37
				DbSelectArea ("SD1")
				nReg := Recno()
				nCONTNF := nCONTNF + 1
				Continua()
				nItens:=0
				@ pRow()  ,003 PSAY "CONTINUACAO..."
				@ pRow()+1,000 PSAY ""
				nItens := nItens+1
			EndIf
			
			DbSelectArea("SD1")
			DbSkip()
		EndDo
		
		@ pRow() + (nTotItens - nItens) + 5, 000 PSAY ""
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	Base de Calculo do Imposto
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If SF1->F1_BASEICM > 0.00
			@ pRow()  , 001 PSAY transform(SF1->F1_BASEICM , "@E 999,999.99")
		Else
			@ pRow()  , 003 PSAY "0,00"
		Endif
		If SF1->F1_VALICM > 0.00
			@ pRow()  , 032 PSAY transform(SF1->F1_VALICM , "@E 999,999.99")
		Else
			@ pRow()  , 035 PSAY "0,00"
		Endif
		If SF1->F1_BRICMS > 0.00
			@ pRow()  , 067 PSAY transform(SF1->F1_BRICMS , "@E 999,999.99")
		Else
			@ pRow()  , 070 PSAY "0,00"
		Endif
		If SF1->F1_ICMSRET > 0.00
			@ pRow()  , 088 PSAY transform(SF1->F1_ICMSRET , "@E 999,999.99")
		Else
			@ pRow()  , 091 PSAY "0,00"
		Endif
		If SF1->F1_TIPO # "I"
			@ pRow()  , 115 PSAY transform(nTotProd ,  "@E 999,999.99")
		Else
			@ pRow()  , 118 PSAY "0,00"
		Endif
		
		@ pRow()+2 , 000 PSAY ""
		
		If SF1->F1_FRETE > 0.00
			@ pRow()  , 001 PSAY transform(SF1->F1_FRETE , "@E 999,999.99")
		Else
			@ pRow()  , 003 PSAY "0,00"
		Endif
		If SF1->F1_SEGURO > 0.00
			@ pRow()  , 032 PSAY transform(SF1->F1_SEGURO , "@E 999,999.99")
		Else
			@ pRow()  , 035 PSAY "0,00"
		Endif
		
		@ pRow()  , 063 PSAY "0,00"
		
		If SF1->F1_VALIPI > 0.00
			@ pRow()  , 088 PSAY transform(SF1->F1_VALIPI , "@E 999,999.99")
		Else
			@ pRow()  , 091 PSAY "0,00"
		Endif
		If SF1->F1_TIPO # "I"
			@ pRow()  , 115 PSAY transform(SF1->F1_VALBRUT , "@E 999,999.99")
		Else
			@ pRow()  , 118 PSAY "0,00"
		Endif
		
		@ pRow()+10 , 001 PSAY SF1->F1_OBS1
		@ pRow()+1  , 001 PSAY SF1->F1_OBS2
		@ pRow()+1  , 001 PSAY SF1->F1_OBS3
		@ pRow()+1  , 001 PSAY SF1->F1_OBS4
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=1
			@ pRow()  , 001 PSAY aCFF[1][1]+" - "+aCFF[1][2]
		Endif
		If LEN(aCFF)>=2
			@ pRow()  , 021 PSAY aCFF[2][1]+" - "+aCFF[2][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=3
			@ pRow()  , 001 PSAY aCFF[3][1]+" - "+aCFF[3][2]
		Endif
		If LEN(aCFF)>=4
			@ pRow()  , 021 PSAY aCFF[4][1]+" - "+aCFF[4][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=5
			@ pRow()  , 001 PSAY aCFF[5][1]+" - "+aCFF[5][2]
		Endif
		If LEN(aCFF)>=6
			@ pRow()  , 021 PSAY aCFF[6][1]+" - "+aCFF[6][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=7
			@ pRow()  , 001 PSAY aCFF[7][1]+" - "+aCFF[7][2]
		Endif
		If LEN(aCFF)>=8
			@ pRow()  , 021 PSAY aCFF[8][1]+" - "+aCFF[8][2]
		Endif
		_Pag++
		@ pRow()+6 , 119 PSAY SF1->F1_DOC
		@ pRow()+5 , 000 PSAY ""
		
		DbSelectArea("SF1")
		DbSkip()     // salta para proxima nota
	EndDo
  else                           

  //INICIO NOTA DE IMPORTACAO  - IIMP
	nTotProd  := 0.00
	nItens    := 0
	nTotItens := 38
	cCod      := Space(15)
	cDescric  := Space(60)
	nD1_TOTAL := 0.00
	nD1_VUNIT := 0.00
	nQuant	  := 0
	nBaseIcm  := 0
	nBaseIpi  := 0
	nTotIcm	  := 0
	nTotIpi   := 0
	nDespesa  := 0
	nFrete    := 0
	nSeguro   := 0
	nValPis	  := 0
	nValCof	  := 0
	nValBrut  := 0
	
	dbSelectArea ("SF1")
	dbSetOrder(1)
	dbgotop()
	dbSeek(xFilial("SF1")+mv_par01+mv_par03,.T.)
	Do While !Eof() .and. SF1->F1_FILIAL == xFilial("SF1") .and. SF1->F1_DOC <= mv_par02
		
		If SF1->F1_SERIE # mv_par03
			dbSelectArea("SF1")
			dbSkip()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desdobramento de duplicatas                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aParcela :={}
		aValor   :={}
		aSALDO   :={}
		aVencrea :={}
		dbSelectArea("SE2") //Contas a Pagar
		dbGoTop()
		dbSeek(xfilial("SE2")+SF1->F1_SERIE+SF1->F1_DUPL)
		Do While !Eof() .and. SE2->E2_NUM==SF1->F1_DUPL
			AADD(aParcela,SE2->E2_PARCELA)
			If (SE2->E2_MOEDA = 2)               // Modificado por Alexandre em 13/11/01.
				AADD(aValor  ,SE2->E2_VLCRUZ )   // Modificado por Alexandre em 13/11/01.
			Else                                 // Modificado por Alexandre em 13/11/01.
				AADD(aValor  ,SE2->E2_VALOR  )   // Modificado por Alexandre em 13/11/01.
			Endif                                // Modificado por Alexandre em 13/11/01.
			AADD(aSALDO  ,SE2->E2_SALDO  )
			AADD(aVencrea,SE2->E2_VENCTO )
			DbSelectArea ("SE2") //Contas a Pagar
			DbSkip()
			Loop
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verificacao da Classificacao Fiscal dos Produtos               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aCFI  := {}  //Classificacao Fiscal
		aCFF  := {}  //Classificacao Fiscal
		aServ := {}  //Matriz de Servicos
		aTes  := {}  //Tipo E.Saida
		aCF   := {}  //Tipo CF
		nNF   := 1   //Nr. de notas fiscais
		nItens:= 0   //Nr. de itens
		nCONT := 0
		nSoma := 0
		
		DbSelectArea ("SWN") //Itens de venda da NF
		dbSetOrder(1)
		dbGoTop()
		dbSeek(xFilial("SWN")+SF1->F1_DOC+SF1->F1_SERIE,.T.)
		While !Eof() .and. SWN->WN_DOC == SF1->F1_DOC
			
			If SWN->WN_SERIE # SF1->F1_SERIE
				dbSelectArea("SWN")
				dbSkip()
				Loop
			Endif
			
			DbSelectArea ("SB1") //Descricao generica do produto
			DbSeek(xFilial("SB1")+SWN->WN_PRODUTO)// PRODUTO
	
			//BUSCANDO A TES DO ITEM
//			DbSelectArea ("SD1") //Itens de venda da NF
//    		dbSetOrder(1)
//		    dbGoTop()
		    dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE,.T.)
//			DbSelectArea ("SF4") //TES
//			DbSeek(xFilial("SF4")+SD1->D1_TES)			
			//

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Classificacao Fiscal                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			                                               	
			nAC := 0
			For X := 1 to LEN(aCFF)  //Classificacao Fiscal
				If aCFF[X,2] == SB1->B1_POSIPI .AND. SB1->B1_POSIPI # SPACE(10)
					nAC := 1
				Endif
			Next
			
			If nAC == 0 .AND. SB1->B1_POSIPI # SPACE(10)
				nCONT := nCONT+1
				AADD( aCFF,{STRZERO(nCONT,1),SB1->B1_POSIPI} )
			Endif
			
			If SB1->B1_POSIPI # SPACE(10)
				AADD( aCFI,{SWN->WN_PRODUTO," ",SB1->B1_POSIPI} )
			Endif
			
			nAt := 0
			For X:=1 to LEN(aTes)
				If ates[X][2] == SWN->WN_OPERACA
					nAt :=1
					X := LEN(aTes)
				Endif
			Next
			
			If nAt == 0
				AADD( ates,{Subs(SWN->WN_CFO,1,4),SWN->WN_OPERACA})
				AADD( aCF,SWN->WN_CFO)
			Endif
			
			nSoma++ //numeracao de pagina ex 1 de 5
			nBaseIcm += Round(SWN->WN_BASEICM,2)      
			nValPis  += Round(SWN->WN_VLRPIS,2)      
			nValCof  += Round(SWN->WN_VLRCOF,2)      
			nBaseIpi += Round(SWN->WN_IPIBASE,2)
			nTotIcm  += Round(SWN->WN_VALICM,2)      
			nTotIpi  += Round(SWN->WN_VALIPI,2)      
			nDespesa += Round(SWN->WN_DESPESA,2)      
			nSeguro  += Round(SWN->WN_SEGURO,2)
			nFrete   += Round(SWN->WN_FRETE,2)      
			
			DbSelectArea ("SWN")
			DbSkip()
		End
		
		For X:=1 to LEN(aCFF)
			For Y:= 1 to LEN(aCFI)
				If aCFF[X,2] == aCFI[Y,3]
					aCFI[Y,2] := aCFF[X,1]
				Endif
			Next
		Next
		
		If nSoma <= 38
			TotPag := "01"
		Elseif nSoma > 38 .and. nSoma <= 76
			TotPag := "02"
		Elseif nSoma > 76 .and. nSoma <= 114
			TotPag := "03"
		Elseif nSoma > 114 .and. nSoma <= 152
			TotPag := "04"
		Elseif nSoma > 152 .and. nSoma <= 190
			TotPag := "05"
		Elseif nSoma > 190 .and. nSoma <= 228
			TotPag := "06"
		Elseif nSoma > 228 .and. nSoma <= 266
			TotPag := "07"
		Elseif nSoma > 266 .and. nSoma <= 304
			TotPag := "08"
		Elseif nSoma > 304 .and. nSoma <= 342
			TotPag := "09"
		Elseif nSoma > 342 .and. nSoma <= 380
			TotPag := "10"
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do Cabecalho da Nota                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		@ pRow()+1, 126 PSAY SF1->F1_DOC
		@ pRow()+1, 101 PSAY "X" //Entrada
		
//		DbSelectArea ("SF4") // TIPOS DE ENTRADA E SAIDA
		cTes1 := space(05)
		If LEN(ates)>=1         
			DbSelectArea ("SWZ") 
			dbSetOrder(1)
			DbSeek(xFilial("SWZ")+ ates[1][1]+ ates[1][2])
			cTes1 := ACF[1]
			@ pRow()+6, 001 PSAY AllTrim(SWZ->WZ_DESC)
		Endif
		
		If LEN(ates)>=1
			@ pRow()  , 043 PSAY cTes1
		Endif
		
		If SF1->F1_TIPO == "D" .OR. SF1->F1_TIPO == "B"
			DbSelectArea ("SA1")
			dbSetOrder(1) //Cod+Loja
			dbGoTop()
			DbSeek(xFilial("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA)
			
			@ pRow()+3, 001 PSAY AllTrim(SA1->A1_NOME) + " (" + AllTrim(SA1->A1_COD) + ")"
			If LEN(ALLTRIM(SA1->A1_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA1->A1_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF1->F1_EMISSAO
			If !Empty(SA1->A1_ENDENT)
				@ pRow()+2, 001 PSAY SA1->A1_ENDENT
			Else
				@ pRow()+2, 001 PSAY SA1->A1_END
			Endif
			If !Empty(SA1->A1_BAIRROE)
				@ pRow()  , 075 PSAY SA1->A1_BAIRROE
			Else
				@ pRow()  , 075 PSAY SA1->A1_BAIRRO
			Endif
			If !Empty(SA1->A1_CEPE)
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEPE, "@R 99999-999")
			Else
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEP, "@R 99999-999")
			Endif
			@ pRow()  , 124 PSAY mv_par09
			If !Empty(SA1->A1_MUNE)
				@ pRow()+2, 001 PSAY SA1->A1_MUNE
			Else
				@ pRow()+2, 001 PSAY SA1->A1_MUN
			Endif
			If !Empty(SA1->A1_TELENT)
				@ pRow()  , 053 PSAY SA1->A1_TELENT
			Else
				@ pRow()  , 053 PSAY SA1->A1_TEL
			Endif
			If !Empty(SA1->A1_ESTE)
				@ pRow()  , 081 PSAY SA1->A1_ESTE
			Else
				@ pRow()  , 081 PSAY SA1->A1_EST
			Endif
			@ pRow()  , 093 PSAY SA1->A1_INSCR
			@ pRow()  , 124 PSAY TIME()
		Else
		DbSelectArea ("SA2") //Cad. Fornecedores
		dbSetOrder(1) //Cod+Loja
		dbGoTop()
		DbSeek(xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA)

			@ pRow()+3, 003 PSAY Alltrim(SA2->A2_NOME) + " (" + alltrim(SA2->A2_COD) + ")"
			If LEN(ALLTRIM(SA2->A2_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA2->A2_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA2->A2_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA2->A2_CGC , "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF1->F1_EMISSAO
			@ pRow()+2, 001 PSAY SA2->A2_END
			@ pRow()  , 075 PSAY SA2->A2_BAIRRO
			@ pRow()  , 104 PSAY Transform(SA2->A2_CEP, "@R 99999-999")
			@ pRow()  , 124 PSAY mv_par09
			@ pRow()+2, 001 PSAY SA2->A2_MUN
			@ pRow()  , 053 PSAY SA2->A2_TEL
			@ pRow()  , 081 PSAY SA2->A2_EST
			@ pRow()  , 093 PSAY Transform(SA2->A2_INSCR, "@R 999.999.999")
			@ pRow()  , 124 PSAY TIME()
		Endif
		
		@ pRow()+4, 000 PSAY ""
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desdobramento de Duplicatas                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If nCONTNF == nNF
			If len(aParcela) >= 1
				@ pRow(), 001 PSAY AllTrim(SF1->F1_DOC) + "-" + aParcela[1]
				If aSALDO[1] == 0.00
					@ pRow(), 015 PSAY "QUITADA"
				Else
					@ pRow(), 015 PSAY aVencrea[1]
				Endif
				@ pRow(), 030 PSAY transform(aValor[1] , "@E 99,999,999.99")
			Endif
			If len(aParcela) >= 2
				@ pRow(), 048 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[2]
				If aSALDO[2] == 0.00
					@ pRow(), 062 PSAY "QUITADA"
				Else
					@ pRow(), 062 PSAY aVencrea[2]
				Endif
				@ pRow(), 075 PSAY transform(aValor[2] , "@E 99,999,999.99")
			Endif
			If len(aParcela) >= 3
				@ pRow(), 095 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[3]
				If aSALDO[3] == 0.00
					@ pRow(), 108 PSAY "QUITADA"
				Else
					@ pRow(), 108 PSAY aVencrea[3]
				Endif
				@ pRow(), 120 PSAY transform(aValor[3] , "@E 99,999,999.99")
			Endif
			
			////// SEGUNDA LINHA //////
			
			If len(aParcela) < 4
				@ pRow()+4, 000 PSAY ""
			Endif
			
			If len(aParcela) >= 4
				@ pRow()+1, 001 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[4]
				If aSALDO[4] == 0.00
					@ pRow(), 015 PSAY "QUITADA"
				Else
					@ pRow(), 015 PSAY aVencrea[4]
				Endif
				@ pRow(), 030 PSAY transform(aValor[4] , "@E 99,999,999.99")
			Endif
			
			If len(aParcela) >= 5
				@ pRow(), 048 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[5]
				If aSALDO[5] == 0.00
					@ pRow(), 062 PSAY "QUITADA"
				Else
					@ pRow(), 062 PSAY aVencrea[5]
				Endif
				@ pRow(), 075 PSAY transform(aValor[5] , "@E 99,999,999.99")
			Endif
			
			If len(aParcela) >= 6
				@ pRow(), 095 PSAY alltrim(SF1->F1_DOC) + "-" + aParcela[6]
				If aSALDO[6] == 0.00
					@ pRow(), 108 PSAY "QUITADA"
				Else
					@ pRow(), 108 PSAY aVencrea[6]
				Endif
				@ pRow(), 120 PSAY transform(aValor[6] , "@E 99,999,999.99")
				@ pRow()+3, 000 PSAY ""
			Endif
			
			If len(aParcela) < 6 .and. len(aParcela) > 3
				@ pRow()+3, 000 PSAY ""
			Endif
			
		Else
			@ pRow()+5, 000 PSAY ""
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	Impressao dos Itens
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		dbSelectArea("SWN")
		dbSetOrder(1)
		dbGoTop()
		dbSeek(xFilial("SWN")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.T.)
		Do While !Eof() .and. SWN->WN_DOC == SF1->F1_DOC
			
			If SWN->WN_SERIE # SF1->F1_SERIE
				dbSelectArea("SWN")
				dbSkip()
				Loop
			Endif
			
			DbSelectArea ("SB1") //Descricao generica do produto
			dbSetOrder(1)
			dbGoTop()
			DbSeek(xFilial("SB1")+SWN->WN_PRODUTO)// PRODUTO
			
			cCod      := SWN->WN_PRODUTO
			cDescric  := Subs(SB1->B1_DESC,1,57)
			nD1_QUANT := Round(SWN->WN_QUANT,3)
			nD1_VUNIT := Round(SWN->WN_PRUNI,4)
			nD1_TOTAL := Round((nD1_QUANT * nD1_VUNIT),2)

			@ prow()+1, 001 PSAY AllTrim(cCod)
			@ prow()  , 018 PSAY cDescric
			
			_CF := 0
			For X:=1 to LEN(aCFI)
				If SWN->WN_PRODUTO==aCFI[X,1] .and. _CF == 0
					_CF := 1
					cCFIMP := aCFI[X,2]
					@ pRow(),077 PSAY Substr(cCFIMP,1,1)
				Endif
			Next
			
			nImp:=0
			If SWN->WN_BASEICM > 0 .and. nImp == 0
				@ pRow(),079 PSAY '100'
				nImp := 1     
			Else	
				@ pRow(),079 PSAY '140'
				nImp := 1     
			Endif
			
			@ pRow(),083 PSAY SWN->WN_UNI
			@ pRow(),086 PSAY transform(nD1_QUANT, "@E 999,999")
			
			IF SF1->F1_TIPO # "I"
				@ pRow(),098 PSAY transform(nD1_VUNIT, "@E 9,999.9999") 
				@ pRow(),113 PSAY transform(nD1_TOTAL, "@E 99,999.99")
				If SWN->WN_ICMS_A > 0.00
					@ pRow(),123 PSAY transform(SWN->WN_ICMS_A , "@E 99")
				Else
					@ pRow(),124 PSAY "0"
				Endif
			Endif
			
			If SWN->WN_IPITX > 0
				@ pRow()  ,127 PSAY transform(SWN->WN_IPITX , "@E 99")
			Else
				@ pRow()  ,128 PSAY "0"
			Endif
			If SWN->WN_VALIPI > 0.00
				@ pRow()  ,130 PSAY transform(SWN->WN_VALIPI , "@E 9999.99")
			Else
				@ pRow()  ,133 PSAY "0,00"
			Endif
			
			nTotProd := nTotProd + nD1_TOTAL
			nItens 	 := nItens + 1
			
			If nItens > 37
				DbSelectArea ("SWN")
				nReg := Recno()
				nCONTNF := nCONTNF + 1
				Continua()
				nItens:=0
				@ pRow()  ,003 PSAY "CONTINUACAO..."
				@ pRow()+1,000 PSAY ""
				nItens := nItens+1
			EndIf
			
			DbSelectArea("SWN")
			DbSkip()
		EndDo
		
		@ pRow() + (nTotItens - nItens) + 5, 000 PSAY ""
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³	Base de Calculo do Imposto
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		          
		nValBrut := nTotProd + nTotIcm + nTotIpi + nFrete + nSeguro + nDespesa + nValPis + nValCof
		    
		If nBaseIcm - nValBrut < 0 .and. nBaseIcm - nValBrut <= nBaseIcm  * 0.01
			nValBrut := nBaseIcm
		EndIf
		
		If nBaseIcm > 0
			@ pRow()  , 001 PSAY transform(nBaseIcm , "@E 999,999.99")
		Else
			@ pRow()  , 003 PSAY "0,00"
		Endif
		If nTotIcm > 0.00
			@ pRow()  , 032 PSAY transform(nTotIcm , "@E 999,999.99")
		Else
			@ pRow()  , 035 PSAY "0,00"
		Endif
			@ pRow()  , 070 PSAY "0,00"
			@ pRow()  , 091 PSAY "0,00"
		If SF1->F1_TIPO # "I"
			@ pRow()  , 115 PSAY transform(nTotProd ,  "@E 999,999.99")
		Else
			@ pRow()  , 118 PSAY "0,00"
		Endif
		
		@ pRow()+2 , 000 PSAY ""
		
		If nFrete > 0.00
			@ pRow()  , 001 PSAY transform(nFrete , "@E 999,999.99")
		Else
			@ pRow()  , 003 PSAY "0,00"
		Endif
		If nSeguro > 0.00
			@ pRow()  , 032 PSAY transform(nSeguro , "@E 999,999.99")
		Else
			@ pRow()  , 035 PSAY "0,00"
		Endif
		
		@ pRow()  , 063 PSAY "0,00"
		
		If nTotIpi > 0.00
			@ pRow()  , 088 PSAY transform(nTotIpi , "@E 999,999.99")
		Else
			@ pRow()  , 091 PSAY "0,00"
		Endif
		If SF1->F1_TIPO # "I"
			@ pRow()  , 115 PSAY transform(nValBrut , "@E 999,999.99")
		Else
			@ pRow()  , 118 PSAY "0,00"
		Endif
		
		@ pRow()+10 , 001 PSAY SF1->F1_OBS1
		@ pRow()+1  , 001 PSAY SF1->F1_OBS2
		@ pRow()+1  , 001 PSAY SF1->F1_OBS3
		@ pRow()+1  , 001 PSAY SF1->F1_OBS4
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=1
			@ pRow()  , 001 PSAY aCFF[1][1]+" - "+aCFF[1][2]
		Endif
		If LEN(aCFF)>=2
			@ pRow()  , 021 PSAY aCFF[2][1]+" - "+aCFF[2][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=3
			@ pRow()  , 001 PSAY aCFF[3][1]+" - "+aCFF[3][2]
		Endif
		If LEN(aCFF)>=4
			@ pRow()  , 021 PSAY aCFF[4][1]+" - "+aCFF[4][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=5
			@ pRow()  , 001 PSAY aCFF[5][1]+" - "+aCFF[5][2]
		Endif
		If LEN(aCFF)>=6
			@ pRow()  , 021 PSAY aCFF[6][1]+" - "+aCFF[6][2]
		Endif
		
		@ pRow()+1, 000 PSAY ""
		If LEN(aCFF)>=7
			@ pRow()  , 001 PSAY aCFF[7][1]+" - "+aCFF[7][2]
		Endif
		If LEN(aCFF)>=8
			@ pRow()  , 021 PSAY aCFF[8][1]+" - "+aCFF[8][2]
		Endif

// Imprimindo PIS e COFINS no campo de Observacoes
		@ pRow()+1, 000 PSAY ""
		If nValPis + nValCof > 0
			@ pRow()  , 001 PSAY 'Valor Pis => '+transform(nValPis , "@E 99,999.99")+'    Valor Cofins => '+transform(nValCof , "@E 99,999.99")
		Endif
// Fim da impressao

		_Pag++
		@ pRow()+5 , 119 PSAY SF1->F1_DOC
		@ pRow()+4 , 000 PSAY ""
		
		DbSelectArea("SF1")
		DbSkip()     // salta para proxima nota
	EndDo  
  //FIM NOTA DE IMPORTACAO     - FIMP
 Endif	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Spool de Impressao                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5] == 1
	Set Printer To
	ourspool(wnrel)
Endif
MS_FLUSH()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CONTINUA ³ Autor ³ 						³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ possibilita mais de 25 itens na impressao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ IMPRESSAO DA NOTA FISCAL                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Continua()

@ pRow()+1,018 PSAY "CONTINUA..."

@ pRow()+1,000 PSAY	""
@ pRow()+1,000 PSAY ""
@ pRow()  ,003 PSAY "********"
@ pRow()  ,035 PSAY "********"
@ pRow()  ,063 PSAY "********"
@ pRow()  ,091 PSAY "*********"
@ pRow()  ,118 PSAY "*********"
@ pRow()+2,000 PSAY ""
@ pRow()  ,003 PSAY "*******"
@ pRow()  ,035 PSAY "*****"
@ pRow()  ,063 PSAY "******"
@ pRow()  ,091 PSAY "******"
@ pRow()  ,118 PSAY "******"
@ pRow()+3,001 PSAY "***************************"
@ pRow()  ,084 PSAY "**"
@ pRow()  ,088 PSAY "***********"
@ pRow()  ,099 PSAY "****"
@ pRow()  ,106 PSAY "***********"
@ pRow()+2,001 PSAY "*************"
@ pRow()  ,070 PSAY "************"
@ pRow()  ,101 PSAY "***"
@ pRow()  ,106 PSAY "*********"
@ pRow()+2,000 PSAY "**"
@ pRow()  ,005 PSAY "******"
@ pRow()  ,017 PSAY "******"
@ pRow()  ,039 PSAY "*******"
@ pRow()  ,076 PSAY "*******"
@ pRow()  ,106 PSAY "********"
@ pRow()  ,126 PSAY "*******"

@ pRow()+11, 000 PSAY ""
_Pag++
@ pRow() , 045 PSAY "Pag.: " + AllTrim(Strzero(_Pag,2)) + " de " + TotPag
@ pRow()+5, 000 PSAY ""

If mv_par04 == 1
	@ pRow() , 119 PSAY SF2->F2_DOC
	DbSelectArea("SD2")
	DbGoTo(nREG)
Else
	@ pRow() , 119 PSAY SF1->F1_DOC
	DbSelectArea("SWN")
	DbGoTo(nREG)
Endif

@ pRow()+5 , 000 PSAY ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do Cabecalho da Nota                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If mv_par04 == 1
	
	@ pRow()+1,126 PSAY SF2->F2_DOC
	
	If Subs(SF4->F4_CF,1,3) > "500"  //Se Saida
		@ pRow()+1, 089 PSAY "X"
	Else
		@ pRow()+1, 101 PSAY "X"  //Se Entrada
	Endif
	
	If LEN(ates)>=1
		DbSeek(xFilial("SF4")+ ates[1])
		cTes1 := ACF[1]
		@ pRow()+6, 001 PSAY SF4->F4_TEXTO
	Endif
	
	If LEN(ates)>=1
		@ pRow()  , 045 PSAY cTes1
	Endif
	
	If SF2->F2_TIPO == "N" .OR. SF2->F2_TIPO == "C" .OR. ;
		SF2->F2_TIPO == "P" .OR. SF2->F2_TIPO == "I"
			@ pRow()+3, 001 PSAY AllTrim(SA1->A1_NOME) + " (" + AllTrim(SA1->A1_COD) + ")"
			If LEN(ALLTRIM(SA1->A1_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA1->A1_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF2->F2_EMISSAO
			If !Empty(SA1->A1_ENDENT)
				@ pRow()+2, 001 PSAY SA1->A1_ENDENT
			Else
				@ pRow()+2, 001 PSAY SA1->A1_END
			Endif
			If !Empty(SA1->A1_BAIRROE)
				@ pRow()  , 075 PSAY SA1->A1_BAIRROE
			Else
				@ pRow()  , 075 PSAY SA1->A1_BAIRRO
			Endif
			If !Empty(SA1->A1_CEPE)
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEPE, "@R 99999-999")
			Else
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEP, "@R 99999-999")
			Endif
			@ pRow()  , 124 PSAY mv_par09
			If !Empty(SA1->A1_MUNE)
				@ pRow()+2, 001 PSAY SA1->A1_MUNE
			Else
				@ pRow()+2, 001 PSAY SA1->A1_MUN
			Endif
			If !Empty(SA1->A1_TELENT)
				@ pRow()  , 053 PSAY SA1->A1_TELENT
			Else
				@ pRow()  , 053 PSAY SA1->A1_TEL
			Endif
			If !Empty(SA1->A1_ESTE)
				@ pRow()  , 081 PSAY SA1->A1_ESTE
			Else
				@ pRow()  , 081 PSAY SA1->A1_EST
			Endif
			@ pRow()  , 093 PSAY SA1->A1_INSCR
			@ pRow()  , 124 PSAY TIME()
	Else
		@ pRow()+3, 001 PSAY Alltrim(SA2->A2_NOME) + " (" + alltrim(SA2->A2_COD) + ")"
		If LEN(ALLTRIM(SA2->A2_CGC)) == 11
			@ pRow(), 093 PSAY transform(SA2->A2_CGC, "@R 999.999.999-99")
		Endif
		If LEN(ALLTRIM(SA2->A2_CGC)) == 14
			@ pRow(), 093 PSAY transform(SA2->A2_CGC , "@R 99.999.999/9999-99")
		Endif
		@ pRow()  , 124 PSAY SF2->F2_EMISSAO
		@ pRow()+2, 001 PSAY SA2->A2_END
		@ pRow()  , 075 PSAY SA2->A2_BAIRRO
		@ pRow()  , 104 PSAY SA2->A2_CEP
		@ pRow()  , 124 PSAY mv_par09
		@ pRow()+2, 001 PSAY SA2->A2_MUN
		@ pRow()  , 053 PSAY SA2->A2_TEL
		@ pRow()  , 081 PSAY SA2->A2_EST
		@ pRow()  , 093 PSAY SA2->A2_INSCR
		@ pRow()  , 124 PSAY TIME()
	Endif
ElseIf mv_par04 == 2
	@ pRow()+1,126 PSAY SF1->F1_DOC
	
	If Subs(SF4->F4_CF,1,3) > "500"  //Se Saida
		@ pRow()+1, 089 PSAY "X"
	Else
		@ pRow()+1, 101 PSAY "X"  //Se Entrada
	Endif
	
	@ pRow()+6, 003 PSAY SF4->F4_TEXTO
	@ pRow()  , 049 PSAY transform(SD1->D1_CF , "@R !!!.!!")
	
	If SF1->F1_TIPO == "D" .OR. SF1->F1_TIPO == "B"
		DbSelectArea ("SA1")
		DbSeek(xFilial("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA)
			@ pRow()+3, 001 PSAY AllTrim(SA1->A1_NOME) + " (" + AllTrim(SA1->A1_COD) + ")"
			If LEN(ALLTRIM(SA1->A1_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA1->A1_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF2->F2_EMISSAO
			If !Empty(SA1->A1_ENDENT)
				@ pRow()+2, 001 PSAY SA1->A1_ENDENT
			Else
				@ pRow()+2, 001 PSAY SA1->A1_END
			Endif
			If !Empty(SA1->A1_BAIRROE)
				@ pRow()  , 075 PSAY SA1->A1_BAIRROE
			Else
				@ pRow()  , 075 PSAY SA1->A1_BAIRRO
			Endif
			If !Empty(SA1->A1_CEPE)
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEPE, "@R 99999-999")
			Else
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEP, "@R 99999-999")
			Endif
			@ pRow()  , 124 PSAY mv_par09
			If !Empty(SA1->A1_MUNE)
				@ pRow()+2, 001 PSAY SA1->A1_MUNE
			Else
				@ pRow()+2, 001 PSAY SA1->A1_MUN
			Endif
			If !Empty(SA1->A1_TELENT)
				@ pRow()  , 053 PSAY SA1->A1_TELENT
			Else
				@ pRow()  , 053 PSAY SA1->A1_TEL
			Endif
			If !Empty(SA1->A1_ESTE)
				@ pRow()  , 081 PSAY SA1->A1_ESTE
			Else
				@ pRow()  , 081 PSAY SA1->A1_EST
			Endif
			@ pRow()  , 093 PSAY SA1->A1_INSCR
			@ pRow()  , 124 PSAY TIME()
	Else
		@ pRow()+3, 001 PSAY Alltrim(SA2->A2_NOME) + " (" + alltrim(SA2->A2_COD) + ")"
		If LEN(ALLTRIM(SA2->A2_CGC)) == 11
			@ pRow(), 093 PSAY transform(SA2->A2_CGC, "@R 999.999.999-99")
		Endif
		If LEN(ALLTRIM(SA2->A2_CGC)) == 14
			@ pRow(), 093 PSAY transform(SA2->A2_CGC , "@R 99.999.999/9999-99")
		Endif
		@ pRow()  , 124 PSAY SF1->F1_EMISSAO
		@ pRow()+2, 001 PSAY SA2->A2_END
		@ pRow()  , 075 PSAY SA2->A2_BAIRRO
		@ pRow()  , 104 PSAY SA2->A2_CEP
		@ pRow()  , 124 PSAY mv_par09
		@ pRow()+2, 001 PSAY SA2->A2_MUN
		@ pRow()  , 053 PSAY SA2->A2_TEL
		@ pRow()  , 081 PSAY SA2->A2_EST
		@ pRow()  , 093 PSAY SA2->A2_INSCR
		@ pRow()  , 124 PSAY TIME()
	Endif
ElseIf mv_par04 == 3
	@ pRow()+1,126 PSAY SF1->F1_DOC
	         
	// PAULO
	@ pRow()+1, 101 PSAY "X"  //Se Entrada

	cTes1 := space(05)
	If LEN(ates)>=1         
		DbSelectArea ("SWZ") 
		dbSetOrder(1)
		DbSeek(xFilial("SWZ")+ ates[1][1]+ ates[1][2])
		cTes1 := ACF[1]
		@ pRow()+6, 001 PSAY AllTrim(SWZ->WZ_DESC)
	Endif
	
	If LEN(ates)>=1
		@ pRow()  , 043 PSAY cTes1
	Endif
	
	If SF1->F1_TIPO == "D" .OR. SF1->F1_TIPO == "B"
		DbSelectArea ("SA1")
		DbSeek(xFilial("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA)
			@ pRow()+3, 001 PSAY AllTrim(SA1->A1_NOME) + " (" + AllTrim(SA1->A1_COD) + ")"
			If LEN(ALLTRIM(SA1->A1_CGC)) == 11
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 999.999.999-99")
			Endif
			If LEN(ALLTRIM(SA1->A1_CGC)) == 14
				@ pRow(), 093 PSAY transform(SA1->A1_CGC, "@R 99.999.999/9999-99")
			Endif
			@ pRow()  , 124 PSAY SF2->F2_EMISSAO
			If !Empty(SA1->A1_ENDENT)
				@ pRow()+2, 001 PSAY SA1->A1_ENDENT
			Else
				@ pRow()+2, 001 PSAY SA1->A1_END
			Endif
			If !Empty(SA1->A1_BAIRROE)
				@ pRow()  , 075 PSAY SA1->A1_BAIRROE
			Else
				@ pRow()  , 075 PSAY SA1->A1_BAIRRO
			Endif
			If !Empty(SA1->A1_CEPE)
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEPE, "@R 99999-999")
			Else
				@ pRow()  , 104 PSAY Transform(SA1->A1_CEP, "@R 99999-999")
			Endif
			@ pRow()  , 124 PSAY mv_par09
			If !Empty(SA1->A1_MUNE)
				@ pRow()+2, 001 PSAY SA1->A1_MUNE
			Else
				@ pRow()+2, 001 PSAY SA1->A1_MUN
			Endif
			If !Empty(SA1->A1_TELENT)
				@ pRow()  , 053 PSAY SA1->A1_TELENT
			Else
				@ pRow()  , 053 PSAY SA1->A1_TEL
			Endif
			If !Empty(SA1->A1_ESTE)
				@ pRow()  , 081 PSAY SA1->A1_ESTE
			Else
				@ pRow()  , 081 PSAY SA1->A1_EST
			Endif
			@ pRow()  , 093 PSAY SA1->A1_INSCR
			@ pRow()  , 124 PSAY TIME()
	Else
		@ pRow()+3, 001 PSAY Alltrim(SA2->A2_NOME) + " (" + alltrim(SA2->A2_COD) + ")"
		If LEN(ALLTRIM(SA2->A2_CGC)) == 11
			@ pRow(), 093 PSAY transform(SA2->A2_CGC, "@R 999.999.999-99")
		Endif
		If LEN(ALLTRIM(SA2->A2_CGC)) == 14
			@ pRow(), 093 PSAY transform(SA2->A2_CGC , "@R 99.999.999/9999-99")
		Endif
		@ pRow()  , 124 PSAY SF1->F1_EMISSAO
		@ pRow()+2, 001 PSAY SA2->A2_END
		@ pRow()  , 075 PSAY SA2->A2_BAIRRO
		@ pRow()  , 104 PSAY SA2->A2_CEP
		@ pRow()  , 124 PSAY mv_par09
		@ pRow()+2, 001 PSAY SA2->A2_MUN
		@ pRow()  , 053 PSAY SA2->A2_TEL
		@ pRow()  , 081 PSAY SA2->A2_EST
		@ pRow()  , 093 PSAY SA2->A2_INSCR
		@ pRow()  , 124 PSAY TIME()
	Endif
Endif

@ pRow()+9, 000 PSAY ""

Return

Static Function VerImp()

SetPrc(0,0)
@ pRow(), 000 PSAY chr(27)+chr(64)+chr(27)+'0'+chr(15)

If aReturn[5]==2
	nOpc       := 1
	DbCommitAll()
	While .T.
		If MsgYesNo("Fomulario esta posicionado ? ")
			nOpc := 1
		Elseif MsgYesNo("Tenta Novamente ? ")
			nOpc := 2
		Else
			nOpc := 3
		Endif
		
		Do Case
			Case nOpc==1
				lContinua:=.T.
				Exit
			Case nOpc==2
				Loop
			Case nOpc==3
				lContinua:=.F.
				Return
		EndCase
	EndDo
Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³ AP5 IDE            º Data ³  13/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

AADD(aRegs,{cPerg,"01","Da Nota     ?","","","mv_ch1","C",6 ,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegs,{cPerg,"02","Ate a Nota  ?","","","mv_ch2","C",6 ,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegs,{cPerg,"03","Serie       ?","","","mv_ch3","C",3 ,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegs,{cPerg,"04","Tipo        ?","","","mv_ch4","N",1 ,0,0,"C","","mv_par04","Saida","","","","","Entrada","","","","","Importacao","","","","","","","","","","","","","","","",})
AADD(aRegs,{cPerg,"05","Peso Liquido?","","","mv_ch5","N",7 ,2,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegs,{cPerg,"06","Peso Bruto  ?","","","mv_ch6","N",7 ,2,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegs,{cPerg,"07","Especie     ?","","","mv_ch7","C",10,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegs,{cPerg,"08","Volume      ?","","","mv_ch8","N",5 ,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegs,{cPerg,"09","Database    ?","","","mv_ch9","D",08,0,0,"G","","mv_par09","","","","'"+DTOC(dDataBase)+"'","","","","","","","","","","","","","","","","","","","","","","",})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Elseif aRegs[i,2] == "09"
		RecLock("SX1",.F.)
		SX1->X1_CNT01 := "'"+DTOC(dDataBase)+"'"
		MsUnLock("SX1")
	Endif
Next

dbSelectArea(_sAlias)

Return
