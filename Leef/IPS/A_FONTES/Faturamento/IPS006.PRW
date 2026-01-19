//#INCLUDE "MATR710.CH"
//#Include "PROTHEUS.CH"
//#INCLUDE "MSOLE.CH"
#Include "RwMake.ch"  
#INCLUDE "MSOLE.CH"
#define DESLOC_ETQ 1300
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
// Adaptada para a petroquimikca do sul


user Function IPS006()

PRIVATE nLinha        	:= 0 // Contador
PRIVATE oDlg		    := NIL
//PRIVATE oWord			:= NIL
PRIVATE nX				:= 0
PRIVATE cAcessaSE1    	:= &( " { || " + ChkRH( "IPS006" , "SD2" , "1" ) + " } " )
Private	 cPerg			:= PADR("MTR710",10)
Private nSaldo       	:=0
Pergunte(cPerg,.F.)

@ 096,042 TO 323,505 DIALOG oDlg TITLE "Etiqueta(s) de Volume(s)"
@ 008,010 TO 084,222
@ 018,020 SAY ""
@ 030,020 SAY ""
@ 095,042 BMPBUTTON TYPE 5 					   ACTION Pergunte(cPerg,.T.)
@ 095,072 BUTTON "Imprime"          SIZE 55,13 ACTION fimp(1)
@ 095,187 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE MSDIALOG oDlg Centered

Return( NIL )

Static Function fImp()


oFont1 :=     TFont():New("Arial Black"      	  ,09,08,,.F.,,,,,.F.)
oFont2 :=     TFont():New("Arial Black"      	  ,09,10,,.T.,,,,,.F.)
oFont3 :=     TFont():New("Arial Black"		      ,09,16,,.T.,,,,,.F.)
oFont4 := 	  TFont():New("Arial Black"      	  ,09,12,,.T.,,,,,.F.)
oFont5 := 	  TFont():New("Arial Black"      	  ,09,18,,.T.,,,,,.F.)
oFont6 := 	  TFont():New("Arial Black"      	  ,09,06,,.T.,,,,,.F.)
oFont7 := 	  TFont():New("Arial Black"           ,09,07,,.T.,,,,,.F.)
oFont8 := 	  TFont():New("Arial Balck"           ,09,08,,.T.,,,,,.F.)
oFont9 := 	  TFont():New("Times New Roman"       ,09,14,,.T.,,,,,.F.)
oFont10 := 	  TFont():New("Times New Roman"       ,09,10,,.T.,,,,,.F.)
oPrn:=TMSPrinter():New()

oprn:startpage()

PRIVATE CbTxt
PRIVATE titulo 					:= "Etiquetas para embalagens"
PRIVATE cDesc1 					:= "Este programa   ira emitir as etiquetas"
PRIVATE cDesc2 					:= "para as embalagens a serem despachadas."
PRIVATE cDesc3 					:= ""
PRIVATE nTipo, nOrdem
PRIVATE CbCont,cabec1,cabec2
PRIVATE tamanho					:= "M"
PRIVATE limite 					:= 80
PRIVATE lContinua 				:= .T.
PRIVATE nVolume 				:= 0
PRIVATE nVolumex				:= 0
PRIVATE nVol1   				:= 0
PRIVATE aEtiq[3,2]
PRIVATE nEtiqueta 				:= 1
PRIVATE nEtiqTot				:= 0
PRIVATE G 						:= 1
PRIVATE I 						:= 1
PRIVATE J		 				:= 1
PRIVATE aOrd      				:= {  "Etiqueta" }	//" Etiqueta - 36 X 81mm  4 colunas "
PRIVATE aImp      				:= 0
PRIVATE nEstaOk   				:= 0
PRIVATE nContCol  				:= 1
PRIVATE cPedi     				:= ""
PRIVATE cX
PRIVATE cIndex
PRIVATE lRet      				:= .F.
PRIVATE cCadastro 				:= "Etiquetas de Volume"
PRIVATE _n_Lin					:= 0
PRIVATE _liaux					:= 100

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do cabecalho e tipo de impressao do relatorio      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    	:= SPACE(10)
cbcont   	:= 0
li       	:= 080
col      	:= 30
m_pag    	:= 1
titulo 		:= "ETIQUETAS PARA EMBALAGENS"
cabec1 		:= ""
cabec2 		:= ""
nTipo  		:= 18
nOrdem 		:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa o parametro mv_par04                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SD2")
If mv_par04 == 1
	cIndex := CriaTrab(nil,.f.)
	IndRegua("SD2",cIndex,"D2_FILIAL+D2_DOC+D2_SERIE+D2_ITEM",,,"Selecionando Registros..." )
Else
	dbSetOrder(3)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acesso nota fiscal informada pelo usuario                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF2")
dbSeek(xFilial()+mv_par02+mv_par01,.T.)

///SetRegua(RecCount())		// Total de Elementos da regua

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz manualmente porque nao chama a funcao Cabec()                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//@ 0,0 Psay AvalImp(Limite)

While !eof() .and. lContinua .And. xFilial()==F2_FILIAL .And. F2_DOC <= mv_par03
	//IncRegua()
	
	If F2_SERIE != mv_par01
		dbskip()
		Loop
	EndIf
	
	If IsRemito(1,"SF2->F2_TIPODOC")
		dbSkip()
		Loop
	Endif
	
	IF lEnd
		@PROW()+5,001 Psay "CANCELADO PELO OPERADOR"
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
						lRet := (MsgYesNo("O Alinhamento da Impressora esta correto ?","Aten‡„o"))
					End
				EndIf
			
						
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
								aEtiq[3,nEtiqueta] := Alltrim(SA1->A1_Mun) + space(3) + alltrim(SA1->A1_est)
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
								aEtiq[3,nEtiqueta] := Alltrim(SA1->A1_Mun) + space(3) + alltrim(SA1->A1_est)
							Endif
							
							nVolume--
							nEtiqueta:=1
							nEtiqtot:=nEtiqTot + 1
							
							If nEtiqTot = 11
								oprn:endpage()
								//oprn:PREVIEW()
								//oprn:end()
								nEtiqTot:=1
								li:=080
							Endif
							
							For I:= 1 TO 3
								For J:=1 TO 2
									If I = 1
										oprn:Say(li+_liaux,col,aEtiq[i,j] ,oFont3,100)
									Else
										oprn:Say(li+_liaux,col,aEtiq[i,j] ,oFont8,100)
									Endif
									//@Li , COL  Psay aEtiq[I,J]
									COL += DESLOC_ETQ
								Next j
								Li:=li +75
								COL := 30
							Next I
							For I:= 1 TO 3
								For J:=1 TO 2
									aEtiq[I,J] := ""
								NEXT J
							NEXT I       
							Li:=li + 75
						EndIf
				EndCase
			EndIf
		End
		dbSelectArea("SD2")
		dbSkip()
	Next G
	nvol1:=0
	dbSelectArea("SF2")
	dbSkip()
End




If nOrdem == 1
	For I:= 1 TO 3
		For J:=1 TO 2
			If !EMPTY(aEtiq[I,J])
				If I = 1
					oprn:Say(li+_liaux,col,aEtiq[i,j] ,oFont3,100)
				Else
					oprn:Say(li+_liaux,col,aEtiq[i,j] ,oFont8,100)
				endif
				//@Li , COL  Psay aEtiq[I,J]
				COL += DESLOC_ETQ
			EndIf
		NEXT J
		Li:=li+75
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

Return 
