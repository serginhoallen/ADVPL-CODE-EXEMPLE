#include "rwmake.ch"

User Function ExportF2()
************************
Public cCodCtb:=Space(2)
SetPrvt("CPERG,AREGS,I,J")
CbTxt    := ""
CbCont   := ""
Z        := 0
M        := 0
tamanho  := "G"
limite   := 220
titulo   := PADC("Gera Arquivo TXT - Faturamento - ",74)
cDesc1   := PADC("Este programa ira gerar arquivo texto das inf. necessárias",74)
cDesc2   := PADC("para exportaçao do Faturamento.",74)
cDesc3   := ""
nomeprog := ""
nLastKey := 0
lContinua:= .T.
@ 96,42 TO 323,505 DIALOG oDlg TITLE "Gera Arq.TXT"
cPerg    := "NFARQ1"
/*dbSelectArea("SX1")
dbSetOrder(1)
cPerg    := PADR(cPerg,6)
aRegs    := {}
AADD(aRegs,{"NFARQ1","01","Ano (aaaa)         ?"," "," ","mv_ch1","C", 4,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   ","","",""})
AADD(aRegs,{"NFARQ1","02","Mes (mm)           ?"," "," ","mv_ch2","C", 2,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","   ","","",""})
AADD(aRegs,{"NFARQ1","03","NF Inicial         ?"," "," ","mv_ch3","C", 6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","   ","","",""})
AADD(aRegs,{"NFARQ1","04","NF Final           ?"," "," ","mv_ch4","C", 6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","   ","","",""})
For i:=1 to Len(aRegs)
    If !dbSeek(cPerg+aRegs[i,2])
         RecLock("SX1",.T.)
         For j:=1 to FCount()
             FieldPut(j,aRegs[i,j])
         Next
         MsUnlock()
         dbCommit()
    Endif
Next*/
@ 30,20 Psay "Esta Rotina efetuara a Exportacao de dados das "
@ 50,20 Psay "Notas Fiscais para arquivos textos."
@ 91,139 BMPBUTTON TYPE 5 ACTION Pergunte("NFARQ1")
@ 91,168 BMPBUTTON TYPE 1 ACTION GeraArq()
@ 91,196 BMPBUTTON TYPE 2 ACTION Close(oDlg)
ACTIVATE DIALOG oDlg CENTERED
Return

Static function GeraArq()
************************
V_NOMPRV := "c:\NF"+mv_par03+".TXT"
V_ALIAS := fCreate(V_NOMPRV)
If V_ALIAS == -1
   MsgBox("Nao foi possivel criar arquivo TXT!","Atencao!","STOP")
   return
Endif
dbSelectArea("SF2")
dbSetOrder(1)
Set softseek on
dbSeek(xFilial("SF2")+mv_par03)
set softseek off
While !Eof().And. SF2->F2_DOC <= MV_PAR04
	If Year(SF2->F2_EMISSAO)<>Val(mv_par01) .Or. Month(SF2->F2_EMISSAO)<>Val(mv_par02)
		DbSkip()
		Loop
	EndIf
	dbSelectArea("SD2")
	dbSetOrder(3)
	dbSeek(xFilial() + SF2->F2_DOC + SF2->F2_SERIE)
	dbSelectArea("SC5")
	dbSeek(xFilial("SC5")+SD2->D2_PEDIDO)
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1") + SF2->F2_CLIENTE + SF2->F2_LOJA)
	dbSelectArea("SF2")
	aLayC:= {}
	aadd(aLayC, "CAB")
	aadd(aLayC, "1")
	aadd(aLayC, "1")
	aadd(aLayC, subs(F2_DOC,1,6))
	aadd(aLayC, F2_SERIE)
	aadd(aLayC, SM0->M0_CGC)
	aadd(aLayC, SA1->A1_CGC)
	aadd(aLayC, "00000000000000")
	aadd(aLayC, DTOS(SD2->D2_EMISSAO))
	aadd(aLayC, Subs(SD2->D2_CF,1,4))
	aadd(aLayC, "CIF")
	aadd(aLayC, STRZERO(SC5->C5_VOLUME1,5))
	aadd(aLayC, StrZero((SC5->C5_PBRUTO*100) ,9))
	aadd(aLayC, StrZero((SC5->C5_PESOL*100),9))
	aadd(aLayC, "KGM")
	aadd(aLayC, StrZero((F2_VALICM*100),12))
	aadd(aLayC, StrZero((F2_BASEICM*100),12))
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, SA1->A1_CGC)
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "000000000000")
	aadd(aLayC, "00000")
	aadd(aLayC, StrZero(((F2_VALMERC)*100),12))
	aadd(aLayC, StrZero(((F2_VALMERC+F2_VALIPI)*100),12))
	aadd(aLayC,Chr(13)+Chr(10))
	V_LINHA := ""
	For ii := 1 to Len(aLayC)
		V_LINHA := V_LINHA + aLayC[ii]
	Next
	If fWrite(V_ALIAS, V_LINHA, Len(V_LINHA)) <> Len(V_LINHA)
		If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
			fClose(V_ALIAS)
			Exit
		Endif
	Endif
	dbSelectArea("SD2")
	dbSetOrder(3)
	dbSeek(xFilial() + SF2->F2_DOC + SF2->F2_SERIE)
	While SD2->D2_DOC+SD2->D2_SERIE == SF2->F2_DOC+SF2->F2_SERIE
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+SD2->D2_COD)
		dbSelectArea("SC6")
		dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV)
		aLayC:= {}
		aadd(aLayC, "ITE")
		aadd(aLayC, subs(SD2->D2_DOC,1,6))
		aadd(aLayC, SD2->D2_SERIE)
		aadd(aLayC, SD2->D2_ITEM)
		aadd(aLayC, SB1->B1_CVPROCL)
		aadd(aLayC, "00000000000000")
		aadd(aLayC, SC6->C6_PEDCLI)
		aadd(aLayC, StrZero((SD2->D2_QUANT*100),8)+"00")
		aadd(aLayC, "0000000000")
		aadd(aLayC, "KGM")
		aadd(aLayC, SC6->C6_CVFABRI)
		aadd(aLayC, SC6->C6_CVPLANO)
		aadd(aLayC, StrZero((SD2->D2_PRCVEN*100) ,12))
		aadd(aLayC, StrZero((SD2->D2_VALIPI*100),12))
		aadd(aLayC, StrZero((SD2->D2_IPI*100),7))
		aadd(aLayC, "T")
		aadd(aLayC, StrZero((SD2->D2_BASEIPI*100),12))
		aadd(aLayC, StrZero((SD2->D2_PICM*100),5)+"00")
		aadd(aLayC, "0000000")
		aadd(aLayC, "0000000")
		aadd(aLayC, "0000000")
		aadd(aLayC, SD2->D2_CLASFIS)
		aadd(aLayC, "N")
		aadd(aLayC, "000000")
		aadd(aLayC, "000")
		aadd(aLayC, "000000000000000")
		aadd(aLayC, "000000000000")
		aadd(aLayC, Subs(SD2->D2_CF,1,4))
		aadd(aLayC, "V")
		aadd(aLayC, "000000000000")
		aadd(aLayC, "000000000000")
		aadd(aLayC, "00000000000000000000")
		aadd(aLayC, StrZero((SD2->D2_PESO*100),12))
		aadd(aLayC, "000000000000")
		aadd(aLayC, "00000000000000")
		aadd(aLayC, "0000000000000000")
		aadd(aLayC, "00000")
		aadd(aLayC, "0000000000")
		aadd(aLayC, "0000000000")
		aadd(aLayC, "00000000")
		aadd(aLayC, "00000000")
		aadd(aLayC, "0000000000")
		aadd(aLayC, "000000000000000")
		aadd(aLayC,Chr(13)+Chr(10))
		V_LINHA := ""
		For ii := 1 to Len(aLayC)
			V_LINHA := V_LINHA + aLayC[ii]
		Next
		If fWrite(V_ALIAS, V_LINHA, Len(V_LINHA)) <> Len(V_LINHA)
			If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
				fClose(V_ALIAS)
				Exit
			Endif
		Endif
		dbSelectArea("SD2")
		DbSkip()
	End
	dbSelectArea("SE1")
	dbSeek(xFilial() + SF2->F2_SERIE + SF2->F2_DOC)
	While SE1->E1_NUM+SE1->E1_PREFIXO == SF2->F2_DOC+SF2->F2_SERIE
		aLayC:= {}
		aadd(aLayC, "VEN")
		aadd(aLayC, subs(SE1->E1_NUM,1,6))
		aadd(aLayC, SE1->E1_PREFIXO)
		aadd(aLayC, SM0->M0_CGC)
		If SE1->E1_PARCELA==" "
			aadd(aLayC, "01")
		ElseIf SE1->E1_PARCELA=="A" 
			aadd(aLayC, "01")
		ElseIf SE1->E1_PARCELA=="B" 
			aadd(aLayC, "02")
		ElseIf SE1->E1_PARCELA=="C" 
			aadd(aLayC, "03")
		ElseIf SE1->E1_PARCELA=="D" 
			aadd(aLayC, "04")
		ElseIf SE1->E1_PARCELA=="E" 
			aadd(aLayC, "05")
        EndIf
		aadd(aLayC, "0000"+subs(SE1->E1_NUM,1,6))
		aadd(aLayC, StrZero((SE1->E1_VALOR*100),12))
		aadd(aLayC, Dtos(SE1->E1_VENCTO))
		aadd(aLayC, "000000000000")
		aadd(aLayC, "00000000")
		aadd(aLayC,Chr(13)+Chr(10))
		V_LINHA := ""
		For ii := 1 to Len(aLayC)
			V_LINHA := V_LINHA + aLayC[ii]
		Next
		If fWrite(V_ALIAS, V_LINHA, Len(V_LINHA)) <> Len(V_LINHA)
			If !MsgAlert("Ocorreu um erro na gravacao do arquivo. Continua?","Atencao!")
				fClose(V_ALIAS)
				Exit
			Endif
		Endif
		dbSelectArea("SE1")
		DbSkip()
	End
    dbSelectArea("SF2")
	DbSkip()
End
     
fClose(V_ALIAS)
Close(oDlg)

Return