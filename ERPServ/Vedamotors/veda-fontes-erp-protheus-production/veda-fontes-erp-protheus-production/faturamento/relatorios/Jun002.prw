#include "rwmake.ch"        // incluido pelo assistente de conversao do AP5 IDE em 26/09/00

User Function JUN002()        // incluido pelo assistente de conversao do AP5 IDE em 26/09/00

Local i,j
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CSAVCUR1,CSAVROW1,CSAVCOL1,CSAVCOR1,CSAVSCR1,CBTXT")
SetPrvt("CBCONT,CABEC1,CABEC2,CABEC3,WNREL,NORDEM")
SetPrvt("TAMANHO,LIMITE,TITULO,CDESC1,CDESC2,CDESC3")
SetPrvt("CSTRING,ARETURN,NOMEPROG,NLASTKEY,CPERG,M_PAG")
SetPrvt("TREGS,M_MULT,P_ANT,P_ATU,P_CNT,NPRI")
SetPrvt("NTOTAL,NPESO,NITENS,NTOTITENS,NCREDITO,NESTOQUE")
SetPrvt("NVALDESC,NQTDLIB,NPRECO,NREG,I,CI,AORD")
SetPrvt("NVALGER, NVALIPI, NVALTOT,dDATENT,NVARIAVEL,NIPI")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ JUN003  ³ Autor  DIETER FELIX WOLFF    ³ Data ³ 25/05/99 ³  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ EMISSAO DE PEDIDOS DE VENDAS - FORNOS JUNG                 ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//CbCont:="";cabec1:="";cabec2:="";cabec3:="";wnrel:=""

Private oFont, cCode
nHeight:=15
lBold:= .F.
lUnderLine:= .F.
lPixel:= .T.
lPrint:=.F.

oFont:= TFont():New( "Arial",,nHeight,,lBold,,,,,lUnderLine )
oFont3:= TFont():New( "Arial",,12,,.t.,,,,,.f. )
oFont5:= TFont():New( "Arial",,10,,.f.,,,,,.f. )
oFont9:= TFont():New( "Arial",,8,,.f.,,,,,.f. )

oFont1:= TFont():New( "Times New Roman",,11,,.t.,,,,,.F. )
oFont2:= TFont():New( "Times New Roman",,14,,.t.,,,,,.f. )
oFont4:= TFont():New( "Times New Roman",,20,,.t.,,,,,.f. )
oFont7:= TFont():New( "Times New Roman",,18,,.t.,,,,,.f. )
oFont11:=TFont():New( "Times New Roman",,18,,.t.,,,,,.t. )

oFont6:= TFont():New( "HAETTENSCHWEILLER",,10,,.t.,,,,,.f. )

oFont8:=  TFont():New( "Free 3 of 9",,44,,.t.,,,,,.f. )
oFont10:= TFont():New( "Free 3 of 9",,38,,.t.,,,,,.f. )

//oPrn := TMSPrinter():New()
oPrn := tAvPrinter():New( "Protheus" )
nOrdem:=0
limite :=80
cString:="SC5"

titulo :=OemToAnsi("EMISSAO DE PEDIDOS DE VENDAS - FORNOS JUNG")
cDesc1 :=OemToAnsi("Este relatorio ira imprimir pedidos")
cDesc2 :=OemToAnsi("referentes aos parametros solicitados")
cDesc3 :=""
tamanho:="P"

aOrd    :=  {OemToAnsi("Cliente      "),OemToAnsi("Data de Digitacao "),;
OemToAnsi("Tipo+Grupo+Codigo ") ,OemToAnsi("Grupo+Codigo ")}       //

//aReturn := { "Especial", 1,"Administracao", 1, 2, 1, "",1 }

cPerg   :="KRO005"
aReturn := { OemToAnsi("Zebrado "), 1,OemToAnsi("Administracao "), 1, 2, 1, "",1 }      //"Zebrado"###"Administracao"
nomeprog:="JUN005"
nLastKey:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a Integridade dos dados de Saida                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel    := "JUN005"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

m_pag    := 1


cPerg := "JUN002"
aRegistros := {}
AADD(aRegistros,{cPerg,"01","Pedido De   ?","","","mv_ch1","C",6 ,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","SC5",})
AADD(aRegistros,{cPerg,"02","Pedido Ate  ?","","","mv_ch2","C",6 ,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","SC5",})
AADD(aRegistros,{cPerg,"03","Data De     ?","","","mv_ch3","D",8 ,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegistros,{cPerg,"04","Data Ate    ?","","","mv_ch4","D",8 ,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","",})
AADD(aRegistros,{cPerg,"05","So os Novos ?","","","mv_ch5","N",1 ,0,0,"C","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","",})

dbSelectArea("SX1")
dbSeek(cPerg)
If !Found()
	dbSeek(cPerg)
	While SX1->X1_GRUPO==cPerg.and.!Eof()
		Reclock("SX1",.f.)
		dbDelete()
		MsUnlock("SX1")
		dbSkip()
	End
	For i:=1 to Len(aRegistros)
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegistros[i,j])
		Next
		MsUnlock("SX1")
	Next
Endif





Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Do PEDIDO                            ³
//³ mv_par02             // Ate o PEDIDO                         ³
//³ mv_par03             // Da Data Emissao                      ³
//³ mv_par04             // Ate Data Emissao                     ³
//³ mv_par05             // Nro de Vias                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,"")
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

If LastKey() == 27 .or. nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If LastKey() == 27 .OR. nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Selecao de Chaves para os arquivos                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

sele SA1
DbSetOrder(1)               // filial+cod para              CLIENTES
sele SA3
DbSetOrder(1)               // filial+cod para              VENDEDORES
sele SA4
DbSetOrder(1)               // filial+cod                   TRANSPORTADORA
sele SB1
DbSetOrder(1)               // filial+cod para              PRODUTOS
sele SC5
DbSetOrder(2)               // filial+emissao+pedido        PED. VENDAS
sele SC6
DbSetOrder(1)               // filial+NUMERO+ITEM+PRODUTO   IT. DE PV
//sele SC9
//DbSetOrder(1)               // filial+ped+item+sequencia    PED. VENDAS
sele SB2
DbSetOrder(1)               // filial+codigo                Saldos Fisico/Financ
sele SE4
DbSetOrder(1)               // filial+codigo                Condicoes de pgto.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva posicoes para movimento da regua de processamento      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//tregs := RecCount()
//m_mult:=1
//IF tregs>0
//   m_mult:=70/tregs
//ENDIF

dDATENT := CTOD("  /  /  ")
p_ant  :=4
p_atu  :=4
p_cnt  :=0

cBitMap:= "LOGO.Bmp"

oPrn:StartPage()
nvariavel = 1
//FOR cI := 1 TO MV_PAR05
sele SC5
DbGotop()
DbSeek(xFilial("SC5")+dtos(mv_par03)+mv_par01,.T.)
While !eof() .and. SC5->C5_FILIAL== xFilial("SC5");
	.and. sc5->c5_emissao <= mv_par04
	
	IF LastKey()==286
		Exit
	Endif
	
	if sc5->c5_num < mv_par01 .or. sc5->c5_num > mv_par02
		sele sc5
		dbskip()
		loop
	endif
	If sc5->c5_emissao < mv_par03 .or. sc5->c5_emissao > mv_par04
		Sele SC5
		Skip
		Loop
	EndIf
	
	nPri      := 0         // controle de cabecalho
	nTotal    :=0.00
	nPeso     := 0.00  // peso do pedido
	nItens    := 0
	nTotItens := 4
	nCredito  := 0
	nESTOQUE  := 0
	nValDesc  := 0.00
	nQTD      := 0.00
	nValTOT   := 0.00
	nValIPI   := 0.00
	nValGER   := 0.00
	nqtdlib   := 0.00
	nIPI      := 0.00
	cCondPag  := Space(3) 
	
	sele SC6
	DbSetOrder(1)  // NUM + ITEM + PRODUTO
	DbSeek(xFilial("SC6")+SC5->C5_NUM,.T.)
	While !eof() .and. SC6->C6_FILIAL== xFilial("SC6");
		.and. SC6->C6_NUM == SC5->C5_NUM
		
		sele SB1
		DbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
		
		IF SC6->C6_ITEM == "01"
			dDATENT := SC6->C6_ENTREG
		ENDIF
		
		sele SB2
		DbSeek(xFilial("SB2")+sc6->c6_produto+SC6->C6_LOCAL,.T.)
		
		sele SA1
		DbSeek(xFilial("SA1")+SC5->C5_CLIENTE+SC5->C5_LOJACLI)
		
		sele SA3
		DbSeek(xFilial("SA3")+SC5->C5_VEND1)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do Cabecalho da Pre-Nota                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		if nvariavel == 1
			
			oPrn:SayBitmap( 10,10,cBitMap,480,300 )
			oPrn:Say( 20, 20, " ",oFont,100 ) // startando a impressora
			
			oPrn:Say( 050, 500, "Fornos Jung Ltda. - Rua Bahia, 3.465 - Bairro Salto Weissbach",oFont1,120  )
			oPrn:Say( 100, 500, "89031-002 - Blumenau-SC - CGC 75.277.525/0001-78 - IE 250.745.615",oFont1,120  )
			oPrn:Say( 150, 500, "Fone (0--47)327-0000 - Fax (0--47)3270369" ,oFont1,120  )
			oPrn:Say( 200, 500, "Web http://www.jung.com.br - E mail jung@jung.com.br",oFont1,120  )
			oPrn:Say( 200, 1900, "PEDIDO No.      :" +sc5->c5_num,oFont1,120  )
//			oPrn:Say( 250, 1880, "NÚMERO SERIE :"+sc5->c5_serped,oFont1,120  )
			oPrn:line( 320, 010, 320,2400 )
			oPrn:Say( 370, 1000, "DADOS CADASTRAIS ",oFont1,100  )
			oPrn:Say( 440, 010, "Nome : " +sa1->a1_Nome +"                         Código : " +sc5->c5_cliente,oFont1,100  )
			oPrn:Say( 490, 010, "Endereco : "+sa1->a1_end,oFont1,100  )
			oPrn:Say( 490, 1400, "  Bairro : "+sa1->a1_bairro,oFont1,100  )
			oPrn:Say( 540, 010, "Fone : "+sa1->a1_tel+"                           Fax : "+sa1->a1_fax+"           E-Mail : "+SA1->A1_EMAIL,oFont1,100  )
			IF LEN(SA1->A1_CGC)==11
				oPrn:Say( 590, 010, "CPF : "+transform(SA1->A1_CGC,"@R 999.999.999-99"),oFont1,100  )
			ENDIF
			IF LEN(SA1->A1_CGC)==14
				oPrn:Say( 590, 010, "CGC : "+transform(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont1,100  )
			ENDIF
			oPrn:Say( 590, 1300, "IE : "+SA1->A1_inscr,oFont1,100  )
			oPrn:Say( 640, 010, "CEP : " +sa1->a1_cep+ "                  Cidade : "+SA1->A1_MUN+ "                 UF : "+sa1->a1_EST,oFont1,100  )
			oPrn:line( 710, 010, 710,2400 )
			oPrn:Say( 760, 1000," EQUIPAMENTO ",oFont1,100  )
			oPrn:line( 830, 010, 830,2400 )
			oPrn:Say( 880, 010, " Unid.   |  Quant.  |  Descricao do Material                                  |    Preço Unitario     |     Preço Total      |      IPI      ",oFont2,100  )
			oPrn:line( 950, 010, 950,2400 )
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao dos itens da nota                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			nPreco := sc6->c6_PRCVEN
			nQTD   := nQTD + SC6->C6_QTDVEN
			nVALTOT:= nVALTOT + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
//			nVALIPI:= nVALIPI + (((SC6->C6_QTDVEN*sC6->C6_PRCVEN)* SC6->C6_IPI)/100)
			nVALGER:= nVALTOT + nVALIPI + SC5->C5_DESPESA + SC5->C5_SEGURO + SC5->C5_FRETE
//			nIPI := (1.00+(SC6->C6_IPI/100))
			oPrn:Say( 1000, 045, SB1->B1_UM,oFont1,100  )
			oPrn:Say( 1000, 220, transf(SC6->C6_QTDVEN,"@E 999999"),oFont1,100  )
			
			IF substr(SC6->C6_DESCRI,01,40) # SPACE(40)
				oPrn:Say( 1000, 420, substr(SC6->C6_DESCRI,01,40),oFont1,100  )
			ENDIF
			
			IF SC5->C5_MOEDA == 1
				oPrn:Say( 1000, 1500, "R$ "+ALLTRIM(transf(nPreco,"@E 9,999,999.99")),oFont1,100  )
			ELSE
				oPrn:Say( 1000, 1500, "US$ "+ALLTRIM(transf(nPreco,"@E 9,999,999.99")),oFont1,100  )
			ENDIF
			IF SC5->C5_MOEDA == 1
				oPrn:Say( 1000, 1850, "R$ "+ALLTRIM(transf((SC6->C6_QTDVEN*sC6->C6_PRCVEN),"@E 9,999,999.99")),oFont1,100  )
			ELSE
				oPrn:Say( 1000, 1850, "US$ "+ALLTRIM(transf((SC6->C6_QTDVEN*sC6->C6_PRCVEN),"@E 9,999,999.99")),oFont1,100  )
			ENDIF
//			oPrn:Say( 1000, 2250, transf(SC6->C6_IPI,"@E 99.99"),oFont1,100  )
		endif
		if nvariavel = 2
			nTotal := nTotal + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
			nItens := nItens + 1
			nPreco := sc6->c6_PRCVEN
			nQTD   := nQTD + SC6->C6_QTDVEN
			nVALTOT:= nVALTOT + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
//			nVALIPI:= nVALIPI + (((SC6->C6_QTDVEN*sC6->C6_PRCVEN)* SC6->C6_IPI)/100)
			nVALGER:= nVALTOT + nVALIPI + SC5->C5_DESPESA + SC5->C5_SEGURO + SC5->C5_FRETE
//			nIPI := (1.00+(SC6->C6_IPI/100))
			oPrn:Say( 1050, 045, SB1->B1_UM,oFont1,100  )
			oPrn:Say( 1050, 220, transf(SC6->C6_QTDVEN,"@E 999999"),oFont1,100  )
			
			IF substr(SC6->C6_DESCRI,01,40) # SPACE(40)
				oPrn:Say( 1050, 420, substr(SC6->C6_DESCRI,01,40),oFont1,100  )
			ENDIF
			
			IF SC5->C5_MOEDA == 1
				oPrn:Say( 1050, 1500, "R$ "+ALLTRIM(transf(nPreco,"@E 9,999,999.99")),oFont1,100  )
			ELSE
				oPrn:Say( 1050, 1500, "US$ "+ALLTRIM(transf(nPreco,"@E 9,999,999.99")),oFont1,100  )
			ENDIF
			IF SC5->C5_MOEDA == 1
				oPrn:Say( 1050, 1850, "R$ "+ALLTRIM(transf((SC6->C6_QTDVEN*sC6->C6_PRCVEN),"@E 9,999,999.99")),oFont1,100  )
			ELSE
				oPrn:Say( 1050, 1850, "US$ "+ALLTRIM(transf((SC6->C6_QTDVEN*sC6->C6_PRCVEN),"@E 9,999,999.99")),oFont1,100  )
			ENDIF
//			oPrn:Say( 1050, 2250, transf(SC6->C6_IPI,"@E 99.99"),oFont1,100  )
			//nvariavel = nariavel + 1
		endif
		if nvariavel = 3
			nTotal := nTotal + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
			nItens := nItens + 1
			nPreco := sc6->c6_PRCVEN
			nQTD   := nQTD + SC6->C6_QTDVEN
			nVALTOT:= nVALTOT + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
//			nVALIPI:= nVALIPI + (((SC6->C6_QTDVEN*sC6->C6_PRCVEN)* SC6->C6_IPI)/100)
			nVALGER:= nVALTOT + nVALIPI + SC5->C5_DESPESA + SC5->C5_SEGURO + SC5->C5_FRETE
//			nIPI := (1.00+(SC6->C6_IPI/100))
			oPrn:Say( 1100, 045, SB1->B1_UM,oFont1,100  )
			oPrn:Say( 1100, 220, transf(SC6->C6_QTDVEN,"@E 999999"),oFont1,100  )
			
			IF substr(SC6->C6_DESCRI,01,40) # SPACE(40)
				oPrn:Say( 1100, 420, substr(SC6->C6_DESCRI,01,40),oFont1,100  )
			ENDIF
			
			IF SC5->C5_MOEDA == 1
				oPrn:Say( 1100, 1500, "R$ "+ALLTRIM(transf(nPreco,"@E 9,999,999.99")),oFont1,100  )
			ELSE
				oPrn:Say( 1100, 1500, "US$ "+ALLTRIM(transf(nPreco,"@E 9,999,999.99")),oFont1,100  )
			ENDIF
			IF SC5->C5_MOEDA == 1
				oPrn:Say( 1100, 1850, "R$ "+ALLTRIM(transf((SC6->C6_QTDVEN*sC6->C6_PRCVEN),"@E 9,999,999.99")),oFont1,100  )
			ELSE
				oPrn:Say( 1100, 1850, "US$ "+ALLTRIM(transf((SC6->C6_QTDVEN*sC6->C6_PRCVEN),"@E 9,999,999.99")),oFont1,100  )
			ENDIF
//			oPrn:Say( 1100, 2250, transf(SC6->C6_IPI,"@E 99.99"),oFont1,100  )
			//nvariavel = nvariavel + 1
		endif
		if nvariavel = 4
			nTotal := nTotal + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
			nItens := nItens + 1
			nPreco := sc6->c6_PRCVEN
			nQTD   := nQTD + SC6->C6_QTDVEN
			nVALTOT:= nVALTOT + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
//			nVALIPI:= nVALIPI + (((SC6->C6_QTDVEN*sC6->C6_PRCVEN)* SC6->C6_IPI)/100)
			nVALGER:= nVALTOT + nVALIPI + SC5->C5_DESPESA + SC5->C5_SEGURO + SC5->C5_FRETE
//			nIPI := (1.00+(SC6->C6_IPI/100))
			oPrn:Say( 1000, 045, SB1->B1_UM,oFont1,100  )
			oPrn:Say( 1000, 220, transf(SC6->C6_QTDVEN,"@E 999999"),oFont1,100  )
			
			IF substr(SC6->C6_DESCRI,01,40) # SPACE(40)
				oPrn:Say( 1150, 420, substr(SC6->C6_DESCRI,01,40),oFont1,100  )
			ENDIF
			
			IF SC5->C5_MOEDA == 1
				oPrn:Say( 1150, 1500, "R$ "+ALLTRIM(transf(nPreco,"@E 9,999,999.99")),oFont1,100  )
			ELSE
				oPrn:Say( 1150, 1500, "US$ "+ALLTRIM(transf(nPreco,"@E 9,999,999.99")),oFont1,100  )
			ENDIF
			IF SC5->C5_MOEDA == 1
				oPrn:Say( 1150, 1850, "R$ "+ALLTRIM(transf((SC6->C6_QTDVEN*sC6->C6_PRCVEN),"@E 9,999,999.99")),oFont1,100  )
			ELSE
				oPrn:Say( 1150, 1850, "US$ "+ALLTRIM(transf((SC6->C6_QTDVEN*sC6->C6_PRCVEN),"@E 9,999,999.99")),oFont1,100  )
			ENDIF
//			oPrn:Say( 1150, 2250, transf(SC6->C6_IPI,"@E 99.99"),oFont1,100  )
			//nvariavel = nvariavel + 1
			
			//nTotal := nTotal + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
			//nItens := nItens + 1
		endif
		nTotal := nTotal + (SC6->C6_QTDVEN*sC6->C6_PRCVEN)
		nItens := nItens + 1
		if nItens>=nTOTITENS
			sele sc3
			nReg:=recno()
			RptStatus({|| IMPPED() })
			nItens:=0
			oPrn:Say( 1050, 010, REPLI( '-',109),oFont1,100  )
			iF SC5->C5_MOEDA == 1
				oPrn:Say( 1100, 010, " Unid.   |  Quant.  |  Descricao do Material                  |  Preço Unitario  |   Preço Total     |   IPI   |",oFont2,100  )
			ELSE
				oPrn:Say( 1100, 010, " Unid.   |  Quant.  |  Descricao do Material                  |  Preço Unitario  |   Preço Total     |   IPI   |",oFont2,100  )
			ENDIF
			//oPrn:Say( 1150, 2150, REPLI( '-',109)
			//oPrn:Say( 1000, 2150, '| CONTINUACAO...'
			//oPrn:Say( 1000, 2150, '  CONTINUACAO...'
			//oPrn:Say( 1050, 2150, '|'
			nItens := nItens+1
		endif
		nvariavel = nvariavel + 1
		SELE SC6
		DbSkip()       // salta para proxima nota
	end
	//**********************************************************************
	//oPrn:Say( 1150, 1850, "R$ "+ALLTRIM(transf((ntotal),"@E 9,999,999.99")),oFont1,100  )
/*
	oPrn:line( 1191, 010, 1191,2400 )
	oPrn:Say( 1200, 750, " DADOS DO EQUIPAMENTO ",oFont1,100  )
	dbselectarea("SC6")
	DbSeek(xFilial("SC6")+SC5->C5_NUM)
	
	IF SC6->C6_PRODUTO >= "0900400001"  .and. SC6->C6_PRODUTO < "0900500000"
		dbSelectArea("SB1")
		oPrn:Say( 1250, 010, "Modelo : " +SB1->B1_MODELO,oFont1,100  )
		dbSelectArea("SC5")
		oPrn:Say( 1250, 800, "Sentido : " +SC5->C5_sentido,oFont1,100  )
		oPrn:Say( 1250, 1600, "Voltagem : "+SC5->C5_redeele,oFont1,100  )
		//@ pRow()+1, 015 PSAY SC5->C5_OBSERVA
		oPrn:Say( 1300, 010, SC5->C5_OBSERV1,oFont1,100  )
		oPrn:Say( 1350, 010, SC5->C5_OBSERV2,oFont1,100  )
		dbselectarea("SC5")
	ENDIF
	IF SC6->C6_PRODUTO >= "0900100001" .and. SC6->C6_PRODUTO < "0900400000"
		
		dbSelectArea("SB1")
		oPrn:Say( 1250, 010, "Modelo : " +SB1->B1_MODELO+"                   Aplicação : " +SB1->B1_aplic,oFont1,100  )
		dbSelectArea("SC5")
		oPrn:Say( 1250, 1400, "Temperatura : " +AllTrim(SC5->C5_tempera)+"ºC",oFont1,100  )
		oPrn:Say( 1300, 010, "Chaminé : " +SC5->C5_chamin,oFont1,100  )
		oPrn:Say( 1300, 600, "Alarme : " +SC5->C5_alarme,oFont1,100  )
		oPrn:Say( 1300, 1200, "Mesa c/ rodízio : " +SC5->C5_mesa,oFont1,100  )
		oPrn:Say( 1300, 1900, "Porta : " +SC5->C5_PORT,oFont1,100  )
		oPrn:Say( 1350, 010, "Área útil : altura: ",oFont1,100  )
		oPrn:Say( 1350, 400, transform(SB1->B1_altura,"@E 99999.99")+" cm ",oFont1,100  )
		oPrn:Say( 1350, 700, "Largura : " +transf(SB1->B1_largura,"@E 99999.99")+" cm ",oFont1,100  )
		oPrn:Say( 1350, 1200, "Profundidade : " +transf(SB1->B1_profund,"@E 99999.99")+" cm ",oFont1,100  )
		oPrn:Say( 1350, 1700, "Volume = " +(SB1->B1_volume),oFont1,100  )
		oPrn:Say( 1400, 010, "Potência : " +SB1->B1_poten + " kW/h -            - " +SB1->B1_amperes + "            Âmperes ",oFont1,100  )
		oPrn:Say( 1450, 010, "Rede : " +SC5->C5_redeele,oFont1,100  )
		oPrn:Say( 1450, 700, "Ligação : " +SC5->C5_ligacao,oFont1,100  )
		oPrn:Say( 1450, 1600, "Programador : " +SC5->C5_program,oFont1,100  )
		oPrn:Say( 1500, 010, "Visor : " + SC5->C5_visor,oFont1,100  )
		//@ pRow()+1, 000 PSAY "Outros : " +SB1->B1_tippaco
		oPrn:Say( 1550, 010, "OBSERVACAO : ",oFont1,100  )
		//@ pRow()+1, 015 PSAY SC6->C6_OBSERVA
		oPrn:Say( 1600, 010, SC5->C5_OBSERV1,oFont1,100  )
		oPrn:Say( 1650, 010, SC5->C5_OBSERV2,oFont1,100  )
		dbselectarea("SC5")
	ENDIF
	IF SC6->C6_PRODUTO >= "0900500001" .and. SC6->C6_PRODUTO < "0900600000"
		oPrn:Say( 1250, 010, "Modelo : " +SB1->B1_modelo,oFont1,100  )
		oPrn:Say( 1250, 750, "Alça : " +SB1->B1_alca,oFont1,100  )
		oPrn:Say( 1250, 1600, "Pés : " +SB1->B1_pes,oFont1,100  )
		oPrn:Say( 1300, 010, "Espátula : " +SB1->B1_espatul,oFont1,100  )
		oPrn:Say( 1300, 750, "Alarme : " +SC5->C5_alarme,oFont1,100  )
		oPrn:Say( 1350, 010, "Observação : ",oFont1,100  )
		oPrn:Say( 1400, 010, SC5->C5_OBSERV1,oFont1,100  )
		oPrn:Say( 1450, 010, SC5->C5_OBSERV2,oFont1,100  )
	ENDIF
*/	
	oPrn:line( 1700, 010, 1700,2400 )
	cCondPag := Posicione("SE4",1,xFilial("SE4")+SC5->C5_CONDPAG,"E4_DESCRI")
	oPrn:Say( 1770, 0500, " CONDIÇÕES COMERCIAIS  - FORMA DE PAGAMENTO   -  "+cCondpag,oFont1,100  )
	oPrn:Say( 1835, 010, "  PARCELA    -    VENCTO.     FORMA          PARCELA    -    VENCTO.    FORMA          PARCELA    -    VENCTO.     FORMA ",oFont1,100  )
	
	dbSelectArea("SC5")
	
	If !Empty(SC5->C5_PARC1)
		oPrn:Say( 1900, 010, transf(ROUND((SC5->C5_PARC1 * nIPI),2), "@E 9,999,999.99"),oFont1,100  )
		oPrn:Say( 1900, 320, dtoc(SC5->C5_DATA1),oFont1,100  )
		oPrn:Say( 1900, 550, SC5->C5_TPTIT01,oFont1,100  )
	Endif
	
	If !Empty(SC5->C5_PARC2)
		oPrn:Say( 1900, 830, transf(ROUND((SC5->C5_PARC2 * nIPI),2), "@E 9,999,999.99"),oFont1,100  )
		oPrn:Say( 1900, 1140, dtoc(SC5->C5_DATA2),oFont1,100  )
		oPrn:Say( 1900, 1335, SC5->C5_TPTIT02,oFont1,100  )
	Endif
	
	If !Empty(SC5->C5_PARC3)
		oPrn:Say( 1900, 1590, transf(ROUND((SC5->C5_PARC3 * nIPI),2), "@E 9,999,999.99"),oFont1,100  )
		oPrn:Say( 1900, 1970, dtoc(SC5->C5_DATA3),oFont1,100  )
		oPrn:Say( 1900, 2150, SC5->C5_TPTIT03,oFont1,100  )
	Endif
	
	If !Empty(SC5->C5_PARC4)
		oPrn:Say( 1950, 010, transf(ROUND((SC5->C5_PARC4 * nIPI),2), "@E 9,999,999.99"),oFont1,100  )
		oPrn:Say( 1950, 320, dtoc(SC5->C5_DATA4),oFont1,100  )
		oPrn:Say( 1950, 550, SC5->C5_TPTIT04,oFont1,100  )
	Endif
	
	oPrn:line( 2100, 010, 2100,2400 )
	oPrn:Say( 2150, 010, "Repres. " + SC5->C5_vend1,oFont1,100  )
	oPrn:Say( 2150, 600, "-" + SA3->A3_nome,oFont1,100  )
	oPrn:Say( 2150, 1200, "Data de despacho : ",oFont1,100  )
	oPrn:Say( 2150, 1600, dtoc(SC6->C6_ENTREG),oFont1,100  )
	dbSelectArea("SA1")
	oPrn:Say( 2150, 1840, "Contato : " + SA1->A1_contato,oFont1,100  )
	dbSelectArea("SC5")
//	oPrn:Say( 2200, 010, "Veículo : " +sc5->c5_veiculo,oFont1,100  )
	dbselectarea("SA4")
	IF DbSeek(xFilial("SA4")+SC5->C5_TRANSP,.T.)
		oPrn:Say( 2250, 010, "Transportadora : " +SC5->C5_TRANSP+" - "+SA4->A4_NREDUZ,oFont1,100  )
	ELSE
		oPrn:Say( 2250, 010, "Transportadora : ",oFont1,100  )
	ENDIF           
	dbSelectArea("SC5")
	oPrn:Say( 2300, 010, "Tipo de Frete C-CIF/F-FOB : [" +SC5->C5_TPFRETE + "]",oFont1,100  )
//	oPrn:Say( 2300, 800, "No. Ordem de Compra : " +sc5->c5_ordcomp,oFont1,100  )
	oPrn:line( 2420, 010, 2420,2400 )
	oPrn:Say( 2500, 010, "Data: " + DTOC(SC5->C5_emissao),oFont1,100  )
	oPrn:Say( 2500, 600, "Ass. do Cliente :____________________________ Fornos Jung: _____________________",oFont1,100  )
	
	//***********************************************************************************************************
	nPri== 1
	sele SC5
	DbSkip()       // salta para proxima nota
End
//next
oPrn:EndPage()

//oPrn:Setup() // para configurar impressora
oPrn:Preview()
//oPrn:Print() // descomentar esta linha para imprimir

If aReturn[5] == 1
	Set Printer To
	ourspool(wnrel)
Endif


RETURN

Static FUNCTION IMPPED()
************************

@ pRow()+1,005 PSAY '|CONTINUA...'
@ pRow()  ,005 PSAY '|CONTINUA...'
@ pRow()  ,113 PSAY '|'

@ prow()+1, 005 PSAY repli('-',109)

@ prow()+1, 005 PSAY '|'
@ pRow()  , 062 PSAY '|'
@ pRow()  , 113 PSAY '|'

@ prow()+1, 005 PSAY replicate('-',109)

@000,000 PSAY ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do Cabecalho da Pre-Nota                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oPrn:SayBitmap( 10,10,cBitMap,480,300 )
oPrn:Say( 20, 20, " ",oFont,100 ) // startando a impressora

oPrn:Say( 050, 500, "Fornos Jung Ltda. - Rua Bahia, 3.465 - Bairro Salto Weissbach",oFont1,120  )
oPrn:Say( 100, 500, "89031-002 - Blumenau-SC - CGC 75.277.525/0001-78 - IE 250.745.615",oFont1,120  )
oPrn:Say( 150, 500, "Fone (0--47)327-0000 - Fax (0--47)3270369" ,oFont1,120  )
oPrn:Say( 200, 500, "Web http://www.jung.com.br - E mail jung@jung.com.br",oFont1,120  )
oPrn:Say( 200, 1900, "PEDIDO No.      :" +sc5->c5_num,oFont1,120  )
oPrn:Say( 250, 1900, "NUMERO SERIE :"+sc5->c5_serie,oFont1,120  )
oPrn:line( 320, 010, 320,2400 )
oPrn:Say( 370, 1000, "DADOS CADASTRAIS ",oFont1,100  )
oPrn:Say( 440, 010, "Nome:" +sa1->a1_Nreduz +"      -      Codigo : " +sc5->c5_cliente,oFont1,100  )
oPrn:Say( 490, 010, "Endereco: "+sa1->a1_end,oFont1,100  )
oPrn:Say( 490, 1400, "- Bairro: "+sa1->a1_bairro,oFont1,100  )
oPrn:Say( 540, 010, "Fone: "+sa1->a1_tel+"                         - Fax: "+sa1->a1_fax,oFont1,100  )
//+"    -     Celular : +sa1->sa1_celula+   -   Email :+sa1->sa1_email"
IF LEN(SA1->A1_CGC)==11
	oPrn:Say( 590, 010, "CGC: "+transf(SA1->A1_CGC,"@R 999.999.999-99"),oFont1,100  )
ENDIF
IF LEN(SA1->A1_CGC)==14
	oPrn:Say( 590, 010, "CGC: "+transf(SA1->A1_CGC,"@R 99.999.999/9999-99"),oFont1,100  )
ENDIF
oPrn:Say( 590, 1300, "IE: "+SA1->A1_inscr,oFont1,100  )
oPrn:Say( 640, 010, "CEP:" +sa1->a1_cep+ "                - Cidade: "+SA1->A1_MUN+ "               - UF: "+sa1->a1_EST,oFont1,100  )
oPrn:line( 710, 010, 710,2400 )
oPrn:Say( 760, 1000," EQUIPAMENTO ",oFont1,100  )
oPrn:line( 830, 010, 830,2400 )
oPrn:Say( 880, 010, " Unid.   |  Quant.  |  Descricao do Material                                  |    Preço Unitario     |     Preço Total      |      IPI      ",oFont2,100  )
oPrn:line( 950, 010, 950,2400 )

Return(nil)        // incluido pelo assistente de conversao do AP5 IDE em 26/09/00
