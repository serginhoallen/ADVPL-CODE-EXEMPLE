#INCLUDE "MATR710.CH"
#Include "PROTHEUS.CH"
#INCLUDE "MSOLE.CH"

#define DESLOC_ETQ 1400
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MATR710  ³ Autor ³ Paulo Boschetti       ³ Data ³ 13.05.92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Etiquetas para os volumes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MATR710(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
user Function IPS006()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL titulo := "Etiquetas para embalagens"
LOCAL cDesc1 := "Este programa   ira emitir as etiquetas"
LOCAL cDesc2 := "para as embalagens a serem despachadas."
LOCAL cDesc3 := ""
LOCAL wnrel
LOCAL tamanho:= "M"
LOCAL cString:= "SF2"
LOCAL aOrd      := { " Etiqueta 2 colunas" }		//" Etiqueta - 36 X 81mm  4 colunas "
LOCAL aImp      := 0
PRIVATE aReturn := { OemToAnsi(STR0005), 1,OemToAnsi(STR0006), 2, 2, 2, "",1 }		//"Etiqueta"###"Producao"
PRIVATE nomeprog:="MATR710"
PRIVATE aLinha  := { },nLastKey := 0
PRIVATE cPerg   :="MTR710"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("MTR710",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01        	// Qual Serie De Nota Fiscal             ³
//³ mv_par02        	// Nota Fiscal de                        ³
//³ mv_par03        	// Nota Fiscal ate                       ³
//³ mv_par04        	// Emite por   Pedido   Nota Fiscal      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="MATR710"             //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

oFont1 :=     TFont():New("Arial Black"      	  ,09,08,,.F.,,,,,.F.)
oFont2 :=     TFont():New("Arial Black"      	  ,09,10,,.T.,,,,,.F.)
oFont3 :=     TFont():New("Arial Black"		      ,09,16,,.T.,,,,,.F.)
oFont4 := 	  TFont():New("Arial Black"      	  ,09,12,,.T.,,,,,.F.)
oFont5 := 	  TFont():New("Arial Black"      	  ,09,18,,.T.,,,,,.F.)
oFont6 := 	  TFont():New("Arial Black"      	  ,09,06,,.T.,,,,,.F.)
oFont7 := 	  TFont():New("Arial Black"           ,09,07,,.T.,,,,,.F.)
oFont8 := 	  TFont():New("Arial Balck"           ,09,10,,.T.,,,,,.F.)
oFont9 := 	  TFont():New("Times New Roman"       ,09,14,,.T.,,,,,.F.)
oFont10 := 	  TFont():New("Times New Roman"       ,09,10,,.T.,,,,,.F.)
oPrn:=TMSPrinter():New()

oprn:startpage()




RptStatus({|lEnd| C710Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C710IMP  ³ Autor ³ Rosane Luciane Chene  ³ Data ³ 09.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function C710Imp(lEnd,WnRel,cString)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL CbTxt
LOCAL titulo := OemToAnsi(STR0001)	//"Etiquetas para embalagens"
LOCAL cDesc1 := OemToAnsi(STR0002)	//"Este programa   ira emitir as etiquetas"
LOCAL cDesc2 := OemToAnsi(STR0003)	//"para as embalagens a serem despachadas."
LOCAL cDesc3 := ""
LOCAL nTipo, nOrdem
LOCAL CbCont,cabec1,cabec2
LOCAL tamanho:= "M"
LOCAL limite := 100
LOCAL lContinua := .T.
LOCAL nVolume := 0
LOCAL nVolumex:= 0
LOCAL nVol1   :=0
LOCAL aEtiq[3,2]
LOCAL nEtiqueta := 1
LOCAL nEtiqTot:=0
LOCAL G := 1
LOCAL I := 1
LOCAL J := 1
LOCAL aOrd      := {  "Etiqueta" }	//" Etiqueta - 36 X 81mm  4 colunas "
LOCAL aImp      := 0
LOCAL nEstaOk   := 0
LOCAL nContCol  := 1
LOCAL cPedi     := ""
Local cX
Local cIndex
Local lRet      := .F.
Local cCadastro := OemToAnsi(STR0007)	//"Etiquetas de Volume"
Local _n_Lin:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do cabecalho e tipo de impressao do relatorio      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 200
col      := 30
m_pag    := 1

titulo := STR0008	//"ETIQUETAS PARA EMBALAGENS"
cabec1 := ""
cabec2 := ""

nTipo  := 18

nOrdem := aReturn[8]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa o parametro mv_par04                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SD2")
If mv_par04 == 1
	cIndex := CriaTrab(nil,.f.)
	IndRegua("SD2",cIndex,"D2_FILIAL+D2_DOC+D2_SERIE+D2_ITEM",,,OemToAnsi(STR0019))		//"Selecionando Registros..."
Else
	dbSetOrder(3)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acesso nota fiscal informada pelo usuario                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF2")
dbSeek(xFilial()+mv_par02+mv_par01,.T.)

SetRegua(RecCount())		// Total de Elementos da regua

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz manualmente porque nao chama a funcao Cabec()                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 0,0 Psay AvalImp(Limite)

While !eof() .and. lContinua .And. xFilial()==F2_FILIAL .And. F2_DOC <= mv_par03
	IncRegua()
	
	If F2_SERIE != mv_par01
		dbskip()
		Loop
	EndIf
	
	If IsRemito(1,"SF2->F2_TIPODOC")
		dbSkip()
		Loop
	Endif
	
	IF lEnd
		@PROW()+5,001 Psay STR0009	//"CANCELADO PELO OPERADOR"
		lContinua := .F.
		EXIT
	Endif
	
    

If Empty(SF2->F2_VOLUME1) 
	dbSelectArea("SD2")
	If mv_par04 == 2
		dbSetOrder(3)
	EndIf
	dbSeek(xFilial()+SF2->F2_DOC+SF2->F2_SERIE)
  
	Do While ! eof() .and. SD2->D2_DOC+ SD2->D2_SERIE= SF2->F2_DOC+SF2->F2_SERIE
	    nVolume+= Sd2->d2_quant
        nVol1  += Sd2->d2_quant
	 DbSelectArea("SD2")
	 Dbskip()
	Enddo
Endif	
	dbSelectArea("SD2")
	If mv_par04 == 2
		dbSetOrder(3)
	EndIf
	dbSeek(xFilial()+SF2->F2_DOC+SF2->F2_SERIE)
	 
	If !Empty(SF2->F2_VOLUME1) 
		cX := "SF2->F2_VOLUME"+str(G,1)
		nVolume := nVolumex := &cx
	Endif	
	
	
	If SD2->D2_TIPO $"DB"
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek(xFilial()+SF2->F2_CLIENTE+SF2->F2_LOJA)
	Else
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial()+SF2->F2_CLIENTE+SF2->F2_LOJA)
	Endif
	
	dbSelectArea("SA4")
	dbSetOrder(1)
	dbSeek(xFilial()+SF2->F2_TRANSP)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mesmo mudando a Nota fiscal o pedido e' o mesmo  ³
	//³ imprime apenas uma vez a etiqueta de volume                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par04 == 1
		If cPedi == SD2->D2_PEDIDO
			dbSelectArea("SF2")
			dbSkip()
			Loop
		Endif
	EndIf
	
	cPedi := SD2->D2_PEDIDO
	 
	 For G:=1 to 2
	
		While nVolume != 0
			If nOrdem == 1
				If aImp == 0
					While !lRet
						lRet := (MsgYesNo(OemToAnsi(STR0010),OemToAnsi(STR0011)))			//"O Alinhamento da Impressora esta correto ?"###"Aten‡„o"
					End
				EndIf
				//If _n_Lin =0
				 //	_n_Lin := pRow()+100
				//Else
				// 	_n_Lin := pRow()
				//Endif
					
				//_n_Col := pCol()
				//@ _n_Lin,_n_Col Psay chr( getMV( "MV_COMP" ) )
				
				//setPrc(_n_Lin,_n_Col )
				
				cX := "SF2->F2_ESPECI"+str(G,1)
				
				Do Case
					Case nEtiqueta == 1
						If nVolume != 0
							aEtiq[1,nEtiqueta] := "NFISCAL: " + SF2->f2_DOC  +  " - " + TRANSFORM(nvol1,"999") + " "  + "VOL"
							
							If SD2->D2_TIPO $"DB"
								aEtiq[2,nEtiqueta] := SA2->A2_NOME
								aEtiq[3,nEtiqueta] := Alltrim(SA2->A2_Mun) + space(3) + alltrim(SA2->A2_est)
							Else
								aEtiq[2,nEtiqueta] := SA1->A1_NOME
								aEtiq[3,nEtiqueta] := Alltrim(SA2->A2_Mun) + space(3) + alltrim(SA2->A2_est)
							Endif
							
							nVolume--
							nEtiqueta++
						EndIf
					Case nEtiqueta == 2
						If nVolume != 0
							aEtiq[1,nEtiqueta] := "NFISCAL: " + SF2->f2_DOC  +  " - " + TRANSFORM(nvol1,"999")+ " " + "VOL"
							
							If SD2->D2_TIPO $"DB"
								aEtiq[2,nEtiqueta] := SA2->A2_NOME
								aEtiq[3,nEtiqueta] := Alltrim(SA2->A2_Mun) + space(3) + alltrim(SA2->A2_est)
							Else
								aEtiq[2,nEtiqueta] := SA1->A1_NOME
								aEtiq[3,nEtiqueta] := Alltrim(SA2->A2_Mun) + space(3) + alltrim(SA2->A2_est)
							Endif
							
							nVolume--
							nEtiqueta:=1
					    	nEtiqtot:=nEtiqTot + 1
							
							If nEtiqTot = 11
							    oprn:endpage()
								//oprn:PREVIEW()
								//oprn:end()
							    nEtiqTot:=0
								li:=200
							Endif
                            
							For I:= 1 TO 3
								For J:=1 TO 2
									If I = 1
										oprn:Say(li,col,aEtiq[i,j] ,oFont3,100)
									Else
										oprn:Say(li,col,aEtiq[i,j] ,oFont8,100)
                                    Endif
									//@Li , COL  Psay aEtiq[I,J]
									COL += DESLOC_ETQ
								Next j
								Li:=li +70
								COL := 30
							Next I
							For I:= 1 TO 3
								For J:=1 TO 2
									aEtiq[I,J] := ""
								NEXT J
							NEXT I
							
							Li:=li + 90
						EndIf
				EndCase
			EndIf
		End
		dbSelectArea("SD2")
		dbSkip()
	Next G
	
	dbSelectArea("SF2")
	dbSkip()
End




If nOrdem == 1
	For I:= 1 TO 3
		For J:=1 TO 2
			If !EMPTY(aEtiq[I,J])
				If I = 1
					oprn:Say(li,col,aEtiq[i,j] ,oFont3,100)
				Else
					oprn:Say(li,col,aEtiq[i,j] ,oFont8,100)
				endif	
				//@Li , COL  Psay aEtiq[I,J]
				COL += DESLOC_ETQ
			EndIf
		NEXT J
		Li:=li+70
		COL :=30
	Next I
EndIf
oprn:endpage()
oprn:PREVIEW()
//oprn:setup()  //IMPRIME
oprn:end()
//Ms_Flush()

Setprc(0,0)

dbSelectArea("SD2")
RetIndex("SD2")
dbSetOrder(1)

dbSelectArea("SF2")

If mv_par04==1
	RetIndex("SD2")
	#IFNDEF TOP
		cIndex+=OrdBagExt()
		Ferase(cIndex)
	#ENDIF
Endif

dbSelectArea("SF2")
dbClearFilter()
dbSetOrder(1)

//If aReturn[5] == 1
//	Set Printer TO
//	dbCommitAll()
//	ourspool(wnrel)
//Endif

//MS_FLUSH()

Return .T.
