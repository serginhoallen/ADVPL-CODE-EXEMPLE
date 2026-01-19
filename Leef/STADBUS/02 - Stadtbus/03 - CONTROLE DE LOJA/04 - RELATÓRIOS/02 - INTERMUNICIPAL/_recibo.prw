#include "rwmake.ch"

/*/{Protheus.doc} _Recibo
Emissao do recibo de vale transporte      
@author Stadtbus
@since 01/06/2006
@version 1.0
@table SF2,SL1,SA1,SED,SL2,SF4
/*/
User function _Recibo()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ _Recibo  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Jun/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emissao do recibo de vale transporte                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Clientes Microsiga                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString := "SL1"
cDesc1  := "Este programa tem como objetivo, Imprimir o Relatorio"
cDesc2  := "de Recibo de Pagamento."
cDesc3  := ""
tamanho := "M"
aReturn := {"Zebrado", 1,"Administracao", 1, 2, 1, "",1}
aLinha  := {}
nLastKey:= 0
cPerg   := Padr("_RECIB",Len(SX1->X1_GRUPO))
titulo  := "Recibo de Pagamento"
wnrel   := "_RECIBO"
nTipo   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntas no arquivo SX1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ValidPerg()
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.)

If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
li    := 0
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o cabecalho.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cabec1:=""
cabec2:=""
*****              1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
*****    01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

DbSelectArea("SF2")                // Cabecalho da Nota Fiscal Saida
DbSetOrder(1)
DbSeek(xFilial("SF2")+mv_par01+mv_par03,.T.)
Do While !Eof() .And. xFilial("SF2")==SF2->F2_FILIAL .And. SF2->F2_DOC <= mv_par02
	
	If SF2->F2_SERIE <> mv_par03
		DbSelectArea("SF2")
		DbSkip()
		Loop
	Endif
	xNUM_NF     := SF2->F2_DOC             // Numero
	xSERIE      := SF2->F2_SERIE           // Serie
	
	DbSelectArea("SL1")
	DbSetOrder(2)
	If DbSeek(xFilial("SL1")+SF2->F2_SERIE+SF2->F2_DOC,.F.)
		
		@ li, 001 psay chr (255) + chr (27) + "0" // 8 lpp - chr(255) eh para o Siga aceitar outros comandos
		li := 7
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,.F.)
		xNAT_CLI   :=SA1->A1_NATUREZ         // Natureza do Cliente
		xCONDPAG   :=SF2->F2_COND            // Condicao de Pagamento
		xTOT_FAT   :=SF2->F2_VALFAT          // Valor Total da Fatura
		If xTOT_FAT== 0
			xTOT_FAT:= SF2->F2_VALMERC+SF2->F2_VALIPI+SF2->F2_SEGURO+SF2->F2_FRETE
		Endif
		xDESCONT   := SF2->F2_DESCONT         // Valor Total do Desconto
//		xDESCONT   := SF2->(F2_VALCSLL+F2_VALCOFI+F2_VALPIS+F2_VALIRRF)       // Valor Total do Desconto
		_xTOTPERC  := 0
		@ li, 015 PSAY SF2->F2_CLIENTE+"  "+SA1->A1_NOME
		If Len(Alltrim(SA1->A1_CGC))>11
			@ li, 090 PSAY SA1->A1_CGC Picture"@R 99.999.999/9999-99"
		Else
			@ li, 090 PSAY SA1->A1_CGC Picture"@R 999.999.999-99"
		Endif
		li:=li+2
		@ li, 015 PSAY SA1->A1_END
		li:=li+2
		@ li, 015 PSAY SA1->A1_MUN
		li:=li+2
		@ li, 020 PSAY SF2->F2_EMISSAO
		@ li, 105 PSAY SF2->F2_EMISSAO + GetNewPar("ML_DIASVLD",60)
		
		DbSelectArea("SED")
		DbSetOrder(1)
		If DbSeek(xFilial("SED")+xNAT_CLI)
			_xTOTPERC := SED->ED_PERCPIS+SED->ED_PERCCOF+SED->ED_PERCCSL+SED->ED_PERCIRF
//			xTOT_FAT += xDESCONT   // Rolo para atender tributacao (sigaloja nao trata Retencoes)
		Endif
		
		li:=li+7
		_nSalLin := li
		_xSEGURO := 0
		DbSelectArea("SL2")
		DbSetOrder(3)
		DbSeek(xFilial("SL2")+xSERIE+xNUM_NF,.f.)
		Do While !Eof() .And. SL2->L2_FILIAL==xFilial("SL2") .And. SL2->L2_DOC==xNUM_NF
			// Tarifa
			//			If SL2->L2_PRODUTO == Left("000101"+Space(15),15)
			//				DbSelectArea("SL2")
			//				DbSetOrder(3)
			//				DbSeek(xFilial("SL2")+xSERIE+xNUM_NF+SD2->D2_COD)
			
			@ li, 005 PSAY SL2->L2_quant   picture "99999"
			@ li, 012 PSAY Left(SL2->L2_DESCRI,50)
			@ li, 075 PSAY SL2->L2_VRUNIT  picture "@E 9,999.99"
			@ li, 105 PSAY SL2->L2_VLRITEM picture "@E 9,999.99"
			//@ li, 105 PSAY Round(sd2->d2_quant*SD2->d2_prunit,2)   picture "@E 9,999.99"
			li:=li+1
			//			Endif
			//			    MSGALERT(SL2->L2_DESCRI)
			// Seguro
			If SL2->L2_PRODUTO == Left("000102"+Space(15),15)
				_xSEGURO += SL2->L2_VLRITEM
			Endif
			
			// NOVAS NATUREZAS --> INICIO
			If SL2->L2_PRODUTO == Left("000001"+Space(15),15)
				xNAT_CLI := "010101"
			Endif
			If SL2->L2_PRODUTO == Left("000002"+Space(15),15)
				xNAT_CLI := "010102"
			Endif
			If SL2->L2_PRODUTO == Left("000101"+Space(15),15)
				xNAT_CLI := "010201"
			Endif
			// NOVAS NATUREZAS --> FIM
			
			DbSelectArea("SL2")
			DbSkip()
		Enddo
		
		// NOVAS NATUREZAS --> INICIO
		DbSelectArea("SED")
		DbSetOrder(1)
		If DbSeek(xFilial("SED")+xNAT_CLI)
			_xTOTPERC := SED->ED_PERCPIS+SED->ED_PERCCOF+SED->ED_PERCCSL+SED->ED_PERCIRF
			xTOT_FAT += xDESCONT   // Rolo para atender tributacao (sigaloja nao trata Retencoes)
		Endif
		// NOVAS NATUREZAS --> FIM
		
		_aAreaSL1 := SL1->(GetArea())
		DbSelectArea("SL1")
		DbSetOrder(2)
		If DbSeek(xFilial("SL1")+xSERIE+xNUM_NF)
			If !Empty(SL1->L1_TROVL)
				li:=li+1
				@ li, 005 PSAY GETMV("ML_MSGTROC")
				If !Empty(SUBSTR(SL1->L1_TROVL,001,120))
					li:=li+1
					@ li, 005 PSAY SUBSTR(SL1->L1_TROVL,001,120)
				Endif
				If !Empty(SUBSTR(SL1->L1_TROVL,121,120))
					li:=li+1
					@ li, 005 PSAY SUBSTR(SL1->L1_TROVL,121,120)
				Endif
				If !Empty(SUBSTR(SL1->L1_TROVL,241,120))
					li:=li+1
					@ li, 005 PSAY SUBSTR(SL1->L1_TROVL,241,120)
				Endif
				If !Empty(SUBSTR(SL1->L1_TROVL,361,120))
					li:=li+1
					@ li, 005 PSAY SUBSTR(SL1->L1_TROVL,361,120)
				Endif
				If !Empty(SUBSTR(SL1->L1_TROVL,481,120))
					li:=li+1
					@ li, 005 PSAY SUBSTR(SL1->L1_TROVL,481,120)
				Endif
				If !Empty(SUBSTR(SL1->L1_TROVL,601,120))
					li:=li+1
					@ li, 005 PSAY SUBSTR(SL1->L1_TROVL,601,120)
				Endif
			Endif
			
		Endif
		RestArea(_aAreaSL1)
		
		li := _nSalLin + 9
		@ li, 105 PSAY xTOT_FAT-_xSEGURO   picture "@E 9,999.99"
		li:=li+2
		// valor por extenso
		@ li, 005 PSAY Subs(RTRIM(SUBS(EXTENSO(xTOT_FAT),001,65)) + Replicate("*",65),1,65)
		@ li, 105 PSAY _xSEGURO         picture "@E 9,999.99"
		li:=li+2
		@ li, 105 PSAY xTOT_FAT   picture "@E 9,999.99"
		li:=li+1
		@ li, 005 PSAY Subs(RTRIM(SUBS(EXTENSO(xTOT_FAT),066,65)) + Replicate("*",65),1,65)
		li:=li+5
		@ li, 030 PSAY SF2->F2_EMISSAO
		li:=li+2
		// Mensagem do rodape
		
		_xMEN:=SPACE(130)
		@ 150, 030 TO 260, 500 DIALOG oDlgx1 TITLE "Mensagem"
		@ 005, 005 Say "Mensagem: "
		@ 005, 045 GET _xMEN  Picture "@!" size 165,08
		@ 025, 130 BMPBUTTON TYPE 1 ACTION Close(oDlgx1)
		ACTIVATE DIALOG oDlgx1 CENTERED
		@ li, 005 PSAY _xMEN
		
		DbSelectArea("SED")
		DbSetOrder(1)
		If DbSeek(xFilial("SED")+xNAT_CLI)
			// Retencao Impostos Federais
			If _xTOTPERC > 0
				li:=li+1
				@ li, 005 PSAY "RETENCAO IMPOSTOS FEDERAIS DE "+Transf(_xTOTPERC,"@E 99.99")+" %  R$ "+Transf(xDESCONT,"@E 999,999.99")
			Endif
			IF SED->ED_PERCINS > 0
				li:=li+1
				@ li, 005 PSAY ALLTRIM(SED->ED_DESCRIC)+" "+Transf(xTOT_FAT-(xTOT_FAT*(SED->ED_BASEINS/100)),"@E 999,999.99")
				li:=li+1
				@ li, 005 PSAY "INSS "+Transf(SED->ED_PERCINS,"@E 999.99")+" % "+Transf((xTOT_FAT-(xTOT_FAT*(SED->ED_BASEINS/100)))*(SED->ED_PERCINS/100),"@E 999,999.99")
			EndIf
		Endif
		// Desconto Mesmo
		If _xTOTPERC <= 0 .And. xDESCONT > 0
			li:=li+1
			@ li, 005 PSAY "DESCONTO DE R$ "+Transf(xDESCONT,"@E 999,999.99")
		Endif
		
		_aAreaSL1 := SL1->(GetArea())
		DbSelectArea("SL1")
		DbSetOrder(2)
		If DbSeek(xFilial("SL1")+xSERIE+xNUM_NF)
			If SL1->L1_QTFUNC > 0  // Quantidade de Funcionarios
				li:=li+1
				@ li, 005 PSAY "REFERENTE USO DE "+Alltrim(Transf(SL1->L1_QTFUNC,"@E 999,999,999"))+" FUNCIONARIOS."
			Endif
			If AllTrim(xCONDPAG)=="102"  // EMPENHO
				DbSelectArea("SL4")
				DbSetOrder(1)
				If DbSeek(xFilial("SL4")+SL1->L1_NUM)
					li:=li+1
					@ li, 005 PSAY "EMPENHO "+SL4->L4_NUMCART
				EndIf
			EndIf
		Endif
		RestArea(_aAreaSL1)
		
		li:=li+3
		@ li, 00 psay chr(27) + "2"          // Completa 1 folha e volta para 6 lpp
		@ li, 01 PSAY "."
	Endif
	
	DbSelectArea("SF2")
	DbSkip()
Enddo

SetPrc(0,0)

Set Device To Screen

SetPgEject(.F.)

If aReturn[5]==1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH() // Libera fila de relatorios em spool (Tipo Rede Netware)

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ValidPerg()
cAlias := Alias()
aRegs  := {}

//          Grupo/Ordem/Pergunta             /PE/PI/Variavel/Tip/T/D/P/GSC/Vl/Var01     /D1/DS/DE/Cn/V2/E1/DS/DE/Cn/V3/D3/DS/DE/Cn/V4/D4/DS/DE/Cn/V5/D5/DS/DE/Cn/F3/GRPSXG
AADD(aRegs,{cPerg,"01","Recibo De (Doc)       ?","","","mv_ch1","C",09,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Recibo Ate(Doc)       ?","","","mv_ch2","C",09,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Serie                 ?","","","mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})

DbSelectArea("SX1")
DbSetOrder(1)
For i:=1 to Len(aRegs)
	If !DbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j<=Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

DbSelectArea(cAlias)
Return
