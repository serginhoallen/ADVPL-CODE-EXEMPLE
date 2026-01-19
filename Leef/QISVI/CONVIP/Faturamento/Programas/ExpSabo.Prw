#include "rwmake.ch"

User Function ExpSabo()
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
cPerg    := "CVSABO"
dbSelectArea("SX1")
dbSetOrder(1)
cPerg    := PADR(cPerg,6)
aRegs    := {}
AADD(aRegs,{"CVSABO","01","NF Inicial         ?"," "," ","mv_ch1","C", 6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","   ","","",""})
AADD(aRegs,{"CVSABO","02","NF Final           ?"," "," ","mv_ch2","C", 6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","   ","","",""})
For i:=1 to Len(aRegs)
    If !dbSeek(cPerg+aRegs[i,2])
         RecLock("SX1",.T.)
         For j:=1 to FCount()
             FieldPut(j,aRegs[i,j])
         Next
         MsUnlock()
         dbCommit()
    Endif
Next
@ 30,20 Psay "Esta Rotina efetuara a Exportacao de dados das "
@ 50,20 Psay "Notas Fiscais para arquivos textos."
@ 91,139 BMPBUTTON TYPE 5 ACTION Pergunte("CVSABO")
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
	aadd(aLayC, "ITP")								// Identificacao Tipo de Segmento
	aadd(aLayC, "001")								// Numero Mensagem Comunicação
	aadd(aLayC, "08")								// Numero da Versao da Mensagem
	aadd(aLayC, "00000")							// Numero de Controle Movimento
	aadd(aLayC, "031230210059")						// Ident. Geracao Movimento
	aadd(aLayC, "60860681000432")					// Identificação do Transmissor
	aadd(aLayC, SA1->A1_CGC)						// Identificação do Receptor
	aadd(aLayC, "        ")							// Codigo Interno Transmissor
	aadd(aLayC, "        ")							// Codigo Interno Receptor
	aadd(aLayC, "CONVIP COM E REPRES  LTDA")		// Nome do Transmissor
	aadd(aLayC, "SABO IND. E COM. LTDA.        ")	// Nome do Receptor
	aadd(aLayC, "         ")						// Espaço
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
		aadd(aLayC, "PE1")								// Identificação Tipo de Segmento
		aadd(aLayC, "000")								// Codigo da Fabrica Entrega
		aadd(aLayC, "000000000")						// Identificação Programa Atual
		aadd(aLayC, Subs(Ctod(SC6->C6_ENTREG),1,2)+Subs(Ctod(SC6->C6_ENTREG),4,2)+Subs(Ctod(SC6->C6_ENTREG),7,2))				// Data do Programa Atual
		aadd(aLayC, "000000000000000000000000000000")	// Codigo do Item
		aadd(aLayC, SD2->D2_COD + "000000000000000")	// Codigo do Item do Fornecedor
		aadd(aLayC, SC6->C6_PEDCLI + "00")				// Numero do Pedido de Compra
		aadd(aLayC, "00000")							// Codigo do Local de Entrega
		aadd(aLayC, "00000000000")						// Contato no Cliente
		aadd(aLayC, SD2->D2_UM)							// Codigo da Unidade de Medida
		aadd(aLayC, "3")								// Quantidade de Casas Decimais
		aadd(aLayC, "0")								// Codigo do Tipo de Fornecimento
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
	dbSelectArea("SD2")
	dbSetOrder(3)
	dbSeek(xFilial() + SF2->F2_DOC + SF2->F2_SERIE)
	While SD2->D2_DOC+SD2->D2_SERIE == SF2->F2_DOC+SF2->F2_SERIE
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+SD2->D2_COD)
		dbSelectArea("SC6")
		dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV)
		aLayC:= {}
		aadd(aLayC, "PE2")								// Identificação Tipo de Segmento
		aadd(aLayC, "000000")							// Data da Ultima Entrega
		aadd(aLayC, "000000")							// Numero da Ultima Nota Fiscal
		aadd(aLayC, "0000")								// Serie Ultima Nota Fiscal
		aadd(aLayC, "000000")							// Data da Ultima Nota Fiscal
		aadd(aLayC, "000000000000")						// Quantidade da Ultima Entrega
		aadd(aLayC, "00000000000000")					// Quantidade Entrega Acumulada
		aadd(aLayC, "00000000000000")					// Qtd Necessaria Acumulada
		aadd(aLayC, "000000000000")						// Qtd Lote Minimo
		aadd(aLayC, "000")								// Codigo Frequencia Fornecimento
		aadd(aLayC, "0000")								// Data da Liberação da Produção
		aadd(aLayC, "0000")								// Data Liberação Materia Prima
		aadd(aLayC, "0000000")							// Codigo do Local de Descarga
		aadd(aLayC, "0000")								// Indet. do Periodo de Entrega
		aadd(aLayC, "00")								// Codigo de Situação do Item
		aadd(aLayC, "0")								// Ident. do Tipo de Programação
		aadd(aLayC, "0000000000000")					// Pedido da Revenda
		aadd(aLayC, "0")								// Qualificação da Programação
		aadd(aLayC, "00")								// Tipo de Pedido da Revenda
		aadd(aLayC, "000")								// Codigo Via Transporte
		aadd(aLayC, "       ")							// Espaço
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

	dbSelectArea("SD2")
	dbSetOrder(3)
	dbSeek(xFilial() + SF2->F2_DOC + SF2->F2_SERIE)
	While SD2->D2_DOC+SD2->D2_SERIE == SF2->F2_DOC+SF2->F2_SERIE
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+SD2->D2_COD)
		dbSelectArea("SC6")
		dbSeek(xFilial("SC6")+SD2->D2_PEDIDO+SD2->D2_ITEMPV)
		aLayC:= {}
		aadd(aLayC, "PE3")								// Identificação Tipo de Segmento
		aadd(aLayC, Subs(Ctod(SD2->D2_EMISSAO),1,2)+Subs(Ctod(SD2->D2_EMISSAO),4,2)+Subs(Ctod(SD2->D2_EMISSAO),7,2))	// Data de Entrega do Item
		aadd(aLayC, "00")								// Hora para Entrega do Item
		aadd(aLayC, StrZero((SD2->D2_QUANT*100),9))		// Quantidade de Entrega do Item
		aadd(aLayC, Subs(Ctod(SD2->D2_EMISSAO),1,2)+Subs(Ctod(SD2->D2_EMISSAO),4,2)+Subs(Ctod(SD2->D2_EMISSAO),7,2))	// Data de Entrega do Item
		aadd(aLayC, "00")								// Hora para Entrega do Item
		aadd(aLayC, StrZero((SD2->D2_QUANT*100),9))		// Quantidade de Entrega do Item
		aadd(aLayC, Subs(Ctod(SD2->D2_EMISSAO),1,2)+Subs(Ctod(SD2->D2_EMISSAO),4,2)+Subs(Ctod(SD2->D2_EMISSAO),7,2))	// Data de Entrega do Item
		aadd(aLayC, "00")								// Hora para Entrega do Item
		aadd(aLayC, StrZero((SD2->D2_QUANT*100),9))		// Quantidade de Entrega do Item
		aadd(aLayC, Subs(Ctod(SD2->D2_EMISSAO),1,2)+Subs(Ctod(SD2->D2_EMISSAO),4,2)+Subs(Ctod(SD2->D2_EMISSAO),7,2))	// Data de Entrega do Item
		aadd(aLayC, "00")								// Hora para Entrega do Item
		aadd(aLayC, StrZero((SD2->D2_QUANT*100),9))		// Quantidade de Entrega do Item
		aadd(aLayC, Subs(Ctod(SD2->D2_EMISSAO),1,2)+Subs(Ctod(SD2->D2_EMISSAO),4,2)+Subs(Ctod(SD2->D2_EMISSAO),7,2))	// Data de Entrega do Item
		aadd(aLayC, "00")								// Hora para Entrega do Item
		aadd(aLayC, StrZero((SD2->D2_QUANT*100),9))		// Quantidade de Entrega do Item
		aadd(aLayC, Subs(Ctod(SD2->D2_EMISSAO),1,2)+Subs(Ctod(SD2->D2_EMISSAO),4,2)+Subs(Ctod(SD2->D2_EMISSAO),7,2))	// Data de Entrega do Item
		aadd(aLayC, "00")								// Hora para Entrega do Item
		aadd(aLayC, StrZero((SD2->D2_QUANT*100),9))		// Quantidade de Entrega do Item
		aadd(aLayC, Subs(Ctod(SD2->D2_EMISSAO),1,2)+Subs(Ctod(SD2->D2_EMISSAO),4,2)+Subs(Ctod(SD2->D2_EMISSAO),7,2))	// Data de Entrega do Item
		aadd(aLayC, "00")								// Hora para Entrega do Item
		aadd(aLayC, StrZero((SD2->D2_QUANT*100),9))		// Quantidade de Entrega do Item
		aadd(aLayC, "      ")							// Espaço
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

	dbSelectArea("SF2")
	aLayC:= {}
	aadd(aLayC, "FTP")								// Identificacao Tipo de Segmento
	aadd(aLayC, "00000")							// Numero de Controle Movimento
	aadd(aLayC, "000000000")						// Quantidade de Segmentos
	aadd(aLayC, StrZero((SF2->F2_VALBRUT*100),17))	// Numero Total de Valores
	aadd(aLayC, "0")								// Categoria da Operação
	aadd(aLayC, Space(93))							// Espaço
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

    dbSelectArea("SF2")
	dbSkip()
End
     
fClose(V_ALIAS)
Close(oDlg)

Return