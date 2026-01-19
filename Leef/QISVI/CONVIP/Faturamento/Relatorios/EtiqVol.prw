#INCLUDE "RWMAKE.CH"
#include 'fivewin.ch'
#include 'topconn.ch'

/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ EtiqVol ³ Autor ³  Alexandre A. Lima  ³  Data ³ 07.03.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Etiquetas para os volumes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ EtiqVol(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/

User Function EtiqVol()


Local oPrint
Local n := 0
Local aDadosEmp
Local aDadosTit
Local aDatSacado
Local i         := 1
Local nRec      := 0

I := 0

//Parâmetros de TFont.New()
//1.Nome da Fonte (Windows)
//3.Tamanho em Pixels
//5.Bold (T/F)

Private  oBrush	:= TBrush():New(,CLR_LIGHTGRAY),;
oPen			:= TPen():New(0,5,CLR_BLACK),;
cNaoLavar		:= GetSrvProfString('Startpath','') + 'NAOLAVAR' + '.bmp',;
cNaoLimpar		:= GetSrvProfString('Startpath','') + 'NAOLIMPAR' + '.bmp',;
cNaoPassar		:= GetSrvProfString('Startpath','') + 'NAOPASSAR' + '.bmp',;
cNaoSecar		:= GetSrvProfString('Startpath','') + 'NAOSECAR' + '.bmp',;
cNaoUsarAlv		:= GetSrvProfString('Startpath','') + 'NAOUSARALV' + '.bmp',;
oFont5			:= TFont():New( "Arial",,5,,.F.,,,,,.F. ),;
oFont07			:= TFont():New('Courier New',07,07,,.F.,,,,.T.,.F.),;
oFont08			:= TFont():New('Courier New',08,08,,.F.,,,,.T.,.F.),;
oFont08n		:= TFont():New('Courier New',08,08,,.T.,,,,.T.,.F.),;
oFont09			:= TFont():New('Tahoma',09,09,,.T.,,,,.T.,.F.),;
oFont10			:= TFont():New('Tahoma',10,10,,.F.,,,,.T.,.F.),;
oFont10n		:= TFont():New('Courier New',10,10,,.T.,,,,.T.,.F.),;
oFont10a		:= TFont():New( "Arial",,10,,.t.,,,,,.f. ),;
oFont11			:= TFont():New('Tahoma',11,11,,.F.,,,,.T.,.F.),;
oFont11n		:= TFont():New('Tahoma',11,11,,.T.,,,,.T.,.F.),;
oFont12			:= TFont():New('Tahoma',12,12,,.T.,,,,.T.,.F.),;
oFont12n		:= TFont():New('Tahoma',12,12,,.F.,,,,.T.,.F.),;
oFont13			:= TFont():New('Tahoma',13,13,,.T.,,,,.T.,.F.),;
oFont14			:= TFont():New('Tahoma',14,14,,.T.,,,,.T.,.F.),;
oFont15			:= TFont():New('Courier New',15,15,,.T.,,,,.T.,.F.),;
oFont18			:= TFont():New('Arial',18,18,,.T.,,,,.T.,.T.),;
oFont16			:= TFont():New('Arial',16,16,,.T.,,,,.T.,.F.),;
oFont20			:= TFont():New('Arial',20,20,,.F.,,,,.T.,.F.),;
oFont22			:= TFont():New('Arial',22,22,,.T.,,,,.T.,.F.)
lPrintDesTab	:= .f. // Imprime a Descricao da tabela (a cada nova pagina)
nLinha			:= 100
_nContador		:= 1
_nIniColuna		:= 50
_nColuna		:= 1250

cPerg    := "QKETIQ"

//ValidPerg(cPerg)

If !(pergunte(cPerg,.T.))
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // Qual Serie De Nota Fiscal             ³
//³ mv_par02            // Nota Fiscal de                        ³
//³ mv_par03            // Nota Fiscal ate                       ³

Processa({|| C710Imp()},"Gerando Arquivo de Etiquetas ")

Return

/*
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ C710IMP  ³ Autor ³ Rosane Luciane Chene  ³ Data ³ 09.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR550                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
*/

Static Function C710Imp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CbTxt     := " "
titulo    := "Etiquetas para embalagens"
cDesc1    := "Este programa ira emitir as etiquetas"
cDesc2    := "para os tecidos a serem despachados."
cDesc3    := ""
nTipo     := 0
nOrdem    := 0
tamanho   := "P"
limite    := 80
lContinua := .T.
aEtiq     :=array(5,2) //Etiqueta de 5 linhas x 2 colunas
nEtiqueta := 1
//:= J := 1
aOrd      := { "Etiqueta - 50,8 X 101,6mm  2 colunas " }
aImp      := 0
nEstaOk   := 0
nContCol  := 1
cPedi     := ""
lRet      := .F.
cCadastro := "Etiquetas de Volume"
_n_Lin    :=0
_n_Col	  :=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao do cabecalho e tipo de impressao do relatorio      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := SPACE(10)
cbcont   := 0
li       := 3
COL      := 0
m_pag    := 1
titulo   := "ETIQUETAS PARA EMBALAGENS"
cabec1   := ""
cabec2   := ""
nTipo    := 18
lEnd     := .F.
_aCampos := {} //array para armazenar os dados da etiqueta

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa nota fiscal informada pelo usuario e armazena os itens³
//³ no array _aCampos											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_aEstru := {}
AADD(_aEstru,{ "DOCUMENT","C",09, 0 } )
AADD(_aEstru,{ "CODIGO"  ,"C",10, 0 } ) 
AADD(_aEstru,{ "PRODNAME","C",30, 0 } ) 
AADD(_aEstru,{ "QUANT"   ,"N",12, 2 } )		// Adicionado por Andre em 27/09/00
AADD(_aEstru,{ "LOTE"    ,"C",10, 0 } )		// Adicionado por Andre em 27/09/00
AADD(_aEstru,{ "NOME   " ,"C",40, 0 } )		// Adicionado por Andre em 27/09/00
AADD(_aEstru,{ "ENDE   " ,"C",40, 0 } )		// Adicionado por Andre em 27/09/00
AADD(_aEstru,{ "BAIRRO " ,"C",20, 0 } )		// Adicionado por Andre em 27/09/00
AADD(_aEstru,{ "CIDADE " ,"C",20, 0 } )		// Adicionado por Andre em 27/09/00
AADD(_aEstru,{ "CEP    " ,"C",08, 0 } )		// Adicionado por Andre em 27/09/00
AADD(_aEstru,{ "COMP01 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP02 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP03 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP04 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP05 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP06 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP07 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP08 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP09 " ,"C",20, 0 } )		
AADD(_aEstru,{ "COMP10" ,"C",20, 0 } )		
AADD(_aEstru,{ "PESOLOT" ,"N",06, 2 } )		

cArqTMP := CriaTrab(_aEstru,.T.)
DbUseArea(.T.,,cArqTMP,"TMP",.F.,.F.)


dbSelectArea("SD2")
dbSetOrder(3)
dbSeek(xFilial()+mv_par02+mv_par01,.T.)

While !Eof() .And. xFilial() == D2_FILIAL .And. D2_DOC <= mv_par03

    If SD2->D2_SERIE <> mv_par01
       dbskip()
       Loop
    Endif   
	
	dbSelectArea("SA1")
	dbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
	
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SD2->D2_COD)

//	dbSelectArea("SD3")
//	dbSetOrder(14)
//	dbSeek(xFilial("SD3")+SD2->D2_COD+SD2->D2_LOTECTL) 
	
	_nPesoL := 0
//	while !eof() .and. SD2->D2_LOTECTL == SD3->D3_LOTECTL
//        If SD3->D3_PESOLOT <> 0
//        	_nPesoL := SD3->D3_PESOLOT
//        	Exit
//        Endif	
//		dbSelectArea("SD3")	
//		dbSkip()		
//	End

	dbSelectArea("TMP")
	RecLock("TMP", .t.)
	TMP->DOCUMENT := SD2->D2_DOC
	TMP->CODIGO   := SD2->D2_COD 
	TMP->PRODNAME := SB1->B1_DESC
	TMP->QUANT    := SD2->D2_QUANT
	TMP->LOTE     := SD2->D2_LOTECTL
	TMP->NOME     := SA1->A1_NOME
	TMP->ENDE     := SA1->A1_END
	TMP->BAIRRO   := SA1->A1_BAIRRO
	TMP->CIDADE   := SA1->A1_MUN
	TMP->CEP      := SA1->A1_CEP
//	TMP->COMP01   := SB1->B1_BCONT1
//	TMP->COMP02   := SB1->B1_BCONT2
//	TMP->COMP03   := SB1->B1_BCONT3
//	TMP->COMP04   := SB1->B1_BCONT4
//	TMP->COMP05   := SB1->B1_BCONT5
//	TMP->COMP06   := SB1->B1_BCONT6
//	TMP->COMP07   := SB1->B1_BCONT7
//	TMP->COMP08   := SB1->B1_BCONT8
//	TMP->COMP09   := SB1->B1_BCONT9
//	TMP->COMP10   := SB1->B1_BCONT10
	TMP->PESOLOT  := _nPesoL            // Peso do Lote conseguido no arquivo
	                                    // de movimentacoes internas atraves do
	                                    // numero do lote. 
	MsUnLock()
	
	DbSelectArea("SD2")
	DbSkip()
Enddo 


oPrint:= TMSPrinter():New( "Etiqueta de Volume" )
oPrint:SetPortrait() // ou SetLandscape()
oPrint:StartPage()   // Inicia uma nova página
oPrint:SetpaperSize(9) // <==== AJUSTE PARA PAPEL a4


dbSelectArea("TMP")
dbGoTop()

_nPage:= 0

While !Eof()

//	If _nPage == 0
//		If mv_par04 == 2
//				_nIniColAnt:=_nIniColuna
//				_nIniColuna += 1200
//		EndIf
//	EndIf			
	oPrint:Say(nLinha,_nIniColuna - 10,OemToAnsi('Importador: BC do Brasil Ltda.'),oFont11n) // 16
	
	nLinha += 130

	oPrint:Say(nLinha,_nIniColuna - 10,OemToAnsi('CNPJ: 08.938.896/0001-27'),oFont11n) // 16
	
	nLinha += 130
	
	oPrint:Say(nLinha,_nIniColuna,OemToAnsi('Exportador: B&C Fabrics, S.L.'),oFont13)
	
	nLinha += 50
	
	oPrint:Say(nLinha,_nIniColuna,"Peca Nr.         Modelo",oFont12)

	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->LOTE + "   " + 	TMP->PRODNAME,oFont22)
	
	nLinha += 150
	
	oPrint:Say(nLinha,_nIniColuna,"Metragem " + TRANSFORM(TMP->QUANT,"@E 999,999.99")+"m/1,37m   NF:" + TMP->DOCUMENT,oFont22)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"PESO LIQUIDO: " + TransForm(TMP->PESOLOT,"@E 999,999.99") + "kGS",oFont13)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"Composicao",oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP01 + "                    "+ TMP->COMP06,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP02 + "                    "+ TMP->COMP07,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP03 + "                    "+ TMP->COMP08,oFont13)
	
	nLinha += 50
	
	oPrint:Say(nLinha,_nIniColuna,TMP->COMP04 + "                    " +TMP->COMP09,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP05 + "                    " +TMP->COMP10,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"Pais de Origem: Espanha",oFont08)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"Cliente:	" + TMP->NOME,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"        	" + TMP->ENDE,oFont13)

	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"        	" + TMP->BAIRRO+"/"+TMP->CIDADE+"/"+TMP->CEP,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"TRATAMENTO / CONSERVACAO",oFont13)
	
	nLinha += 150

//	oPrint:SayBitmap(nLinha,_nIniColuna,cNaoLavar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+500,cNaoUsarAlv,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+1000,cNaoSecar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+1500,cNaoPassar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+2000,cNaoLimpar,400,50)
    
//	If _nPage > 0
	nLinha		:= 100	// Controla a linha por extenso
//	EndIf
	dbSkip()

	If !Eof() //.And. mv_par04 <> 2
	_nIniColAnt:=_nIniColuna
	_nIniColuna += 1200
	oPrint:Say(nLinha,_nIniColuna - 10,OemToAnsi('Importador: BC do Brasil Ltda.'),oFont11n) // 16
	
	nLinha += 130

	oPrint:Say(nLinha,_nIniColuna - 10,OemToAnsi('CNPJ: 08.938.896/0001-27'),oFont11n) // 16
	
	nLinha += 130
	
	oPrint:Say(nLinha,_nIniColuna,OemToAnsi('Exportador: B&C Fabrics, S.L.'),oFont13)
	
	nLinha += 50
	
	oPrint:Say(nLinha,_nIniColuna,"Peca Nr.         Modelo",oFont12)

	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->LOTE + "   " + 	TMP->PRODNAME,oFont22)
	
	nLinha += 150
	
	oPrint:Say(nLinha,_nIniColuna,"Metragem " + TRANSFORM(TMP->QUANT,"@E 999,999.99")+"m/1,37m   NF:" + TMP->DOCUMENT,oFont22)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"PESO LIQUIDO: " + TransForm(TMP->PESOLOT,"@E 999,999.99") + "kGS",oFont13)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"Composicao",oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP01 + "                    "+ TMP->COMP06,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP02 + "                    "+ TMP->COMP07,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP03 + "                    "+ TMP->COMP08,oFont13)
	
	nLinha += 50
	
	oPrint:Say(nLinha,_nIniColuna,TMP->COMP04 + "                    " +TMP->COMP09,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP05 + "                    " +TMP->COMP10,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"Pais de Origem: Espanha",oFont08)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"Cliente:	" + TMP->NOME,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"        	" + TMP->ENDE,oFont13)

	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"        	" + TMP->BAIRRO+"/"+TMP->CIDADE+"/"+TMP->CEP,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"TRATAMENTO / CONSERVACAO",oFont13)
	
	nLinha += 150

//	oPrint:SayBitmap(nLinha,_nIniColuna,cNaoLavar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+500,cNaoUsarAlv,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+1000,cNaoSecar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+1500,cNaoPassar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+2000,cNaoLimpar,400,50)

	EndIf
	dbSkip()
	If !Eof()
	_nIniColuna:=_nIniColAnt
	_nLinha := nLinha
	
	nLinha += 150
	
	oPrint:Say(nLinha,_nIniColuna - 10,OemToAnsi('Importador: BC do Brasil Ltda.'),oFont11n) // 16
	
	nLinha += 130

	oPrint:Say(nLinha,_nIniColuna - 10,OemToAnsi('CNPJ: 08.938.896/0001-27'),oFont11n) // 16
	
	nLinha += 130
	
	oPrint:Say(nLinha,_nIniColuna,OemToAnsi('Exportador: B&C Fabrics, S.L.'),oFont13)
	
	nLinha += 50
	
	oPrint:Say(nLinha,_nIniColuna,"Peca Nr.         Modelo",oFont12)

	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->LOTE + "   " + 	TMP->PRODNAME,oFont22)
	
	nLinha += 150
	
	oPrint:Say(nLinha,_nIniColuna,"Metragem " + TRANSFORM(TMP->QUANT,"@E 999,999.99")+"m/1,37m   NF:" + TMP->DOCUMENT,oFont22)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"PESO LIQUIDO: " + TransForm(TMP->PESOLOT,"@E 999,999.99") + "kGS",oFont13)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"Composicao",oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP01 + "                    "+ TMP->COMP06,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP02 + "                    "+ TMP->COMP07,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP03 + "                    "+ TMP->COMP08,oFont13)
	
	nLinha += 50
	
	oPrint:Say(nLinha,_nIniColuna,TMP->COMP04 + "                    " +TMP->COMP09,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP05 + "                    " +TMP->COMP10,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"Pais de Origem: Espanha",oFont08)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"Cliente:	" + TMP->NOME,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"        	" + TMP->ENDE,oFont13)

	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"        	" + TMP->BAIRRO+"/"+TMP->CIDADE+"/"+TMP->CEP,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"TRATAMENTO / CONSERVACAO",oFont13)
	
	nLinha += 150

//	oPrint:SayBitmap(nLinha,_nIniColuna,cNaoLavar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+500,cNaoUsarAlv,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+1000,cNaoSecar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+1500,cNaoPassar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+2000,cNaoLimpar,400,50)

	EndIf

	dbSkip()
	If !Eof()
		_nIniColAnt:= _nIniColuna
		_nIniColuna += 1200
	nLinha:= _nLinha
	nLinha += 150
	
	oPrint:Say(nLinha,_nIniColuna - 10,OemToAnsi('Importador: BC do Brasil Ltda.'),oFont11n) // 16
	
	nLinha += 130

	oPrint:Say(nLinha,_nIniColuna - 10,OemToAnsi('CNPJ: 08.938.896/0001-27'),oFont11n) // 16
	
	nLinha += 130
	
	oPrint:Say(nLinha,_nIniColuna,OemToAnsi('Exportador: B&C Fabrics, S.L.'),oFont13)
	
	nLinha += 50
	
	oPrint:Say(nLinha,_nIniColuna,"Peca Nr.         Modelo",oFont12)

	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->LOTE + "   " + 	TMP->PRODNAME,oFont22)
	
	nLinha += 150
	
	oPrint:Say(nLinha,_nIniColuna,"Metragem " + TRANSFORM(TMP->QUANT,"@E 999,999.99")+"m/1,37m   NF:" + TMP->DOCUMENT,oFont22)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"PESO LIQUIDO: " + TransForm(TMP->PESOLOT,"@E 999,999.99") + "kGS",oFont13)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"Composicao",oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP01 + "                    "+ TMP->COMP06,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP02 + "                    "+ TMP->COMP07,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP03 + "                    "+ TMP->COMP08,oFont13)
	
	nLinha += 50
	
	oPrint:Say(nLinha,_nIniColuna,TMP->COMP04 + "                    " +TMP->COMP09,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,TMP->COMP05 + "                    " +TMP->COMP10,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"Pais de Origem: Espanha",oFont08)
	
	nLinha += 100
	
	oPrint:Say(nLinha,_nIniColuna,"Cliente:	" + TMP->NOME,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"        	" + TMP->ENDE,oFont13)

	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"        	" + TMP->BAIRRO+"/"+TMP->CIDADE+"/"+TMP->CEP,oFont13)
	
	nLinha += 50

	oPrint:Say(nLinha,_nIniColuna,"TRATAMENTO / CONSERVACAO",oFont13)
	
	nLinha += 150

//	oPrint:SayBitmap(nLinha,_nIniColuna,cNaoLavar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+500,cNaoUsarAlv,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+1000,cNaoSecar,400,50)
 //	oPrint:SayBitmap(nLinha,_nIniColuna+1500,cNaoPassar,400,50)
//	oPrint:SayBitmap(nLinha,_nIniColuna+2000,cNaoLimpar,400,50)

	_nIniColuna:= _nIniColAnt

	EndIf
	oPrint:EndPage() // Finaliza a página
    nLinha:= 100
    _nPage += 1
dbSkip()
End

oPrint:EndPage() // Finaliza a página

//_cLocaliz:="\System\Ap_data\Sigaadv\Etiqnew.dbf"
//copy to "Etiqnew.DBF"   
//copy to &_cLocaliz
                                                                                       
dbCloseArea()


//If MV_PAR03 == 1
	oPrint:Preview()     // Visualiza antes de imprimir
//Else
//	oPrint:setup()     // Escolher a impressora
//	oPrint:Print()   // Imprime direto na impressora default do APx
//EndIf

oPrint:End()     // Finaliza Objeto
ms_flush() // desativar impressora


Return

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValidPerg ºAutor  ³ Alexandre A. Lima º Data ³ 11/02/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
*/
		
Static Function ValidPerg(cPerg)
		
Private i,j
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}
// Grupo/Ordem/              Pergunta/Perg.Espanhol/Perg.Ingles/ Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/     Var01/Def01/DefSPA1/DefIng1/Cnt01/Var02/Def02/DefSPA2/DefIng2/Cnt02/Var03/Def03/DefSPA3/DefIng3/Cnt03/Var04/Def04/DefSPA4/DefIng4/Cnt04/Var05/Def05/DefSPA5/DefIng5/Cnt05/Alias/Grupo
AADD(aRegs,{cPerg,"01","Serie          ?","",         "","mv_ch1", "C",     03,      0,     0,"G",   "","mv_par01",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "",   "",   "",     "",     "",   "","",   "",""})
AADD(aRegs,{cPerg,"02","De Nota Fiscal ?","","",      "mv_ch2","C",09,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",                                                                                                                               "",   "",""})
AADD(aRegs,{cPerg,"03","Ate Nota Fsical?","","",      "mv_ch3","C",09,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",                                                                                                                               "",   "",""})
AADD(aRegs,{cPerg,"04","A partir de qual posicao?","","",      "mv_ch4","N",01,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",                                                                                                                               "",   "",""})
		
For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.t.)
		For j:=1 to len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
		dbCommit()
	Endif
Next
		
Return
