#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"

User Function RGPE01()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg       := NIL
LOCAL cString    := "SRA"
PRIVATE titulo 	 := "Recibo Entrega CTPS"
PRIVATE cQUERY   := ""
PRIVATE cALIASTOP:= ""
PRIVATE nLastKey := 0
PRIVATE cPerg	:= "RGPE01"
PRIVATE nomeProg:= FunName()

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

wnrel := FunName()

PRIVATE cTitulo := "Recibo Entrega CTPS"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
Private nLastKey := 0

DEFINE FONT oFont1 NAME "Times New Roman" SIZE 0,22 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Times New Roman" SIZE 0,14 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Times New Roman" SIZE 0,14 OF oPrn
DEFINE FONT oFont4 NAME "Times New Roman" SIZE 0,14 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Times New Roman" SIZE 0,14 OF oPrn
DEFINE FONT oFont6 NAME "Courier New" BOLD

oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",12,10,,.F.,,,,.T.,.F.)
oFont12N := TFont():New("Arial",12,10,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)

nLastKey  := IIf(LastKey() == 27,27,nLastKey)

If nLastKey == 27
	Return
Endif

oPrn := TMSPrinter():New(cTitulo)
oPrn:Setup()
oPrn:SetPortrait()//SetPortrait = Retrato //SetLansCape = Paisagem
oPrn:StartPage()
Print01()
oPrn:EndPage()
oPrn:End()

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY "      Recibo Entrega CTPS            "	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

@ 06,167 BUTTON "&Imprime" 		SIZE 036,012 ACTION oPrn:Print()	OF oDlg PIXEL
@ 28,167 BUTTON "Pre&view" 		SIZE 036,012 ACTION oPrn:Preview() 	OF oDlg PIXEL
@ 49,167 BUTTON "Sai&r"    		SIZE 036,012 ACTION oDlg:End()     	OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

oPrn:End()

Return

STATIC FUNCTION Print01()

cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno

cAliasTop1 := GetNextAlias()

cQuery1 := "SELECT RA_MAT, RA_NOME, RA_NUMCP, RA_SERCP,RA_UFCP,RA_DTCTPS," + retsqlname("SRA")+".D_E_L_E_T_"
cQuery1 += " FROM " + retsqlname("SRA")
cQuery1 += " WHERE " + retsqlname("SRA")+".D_E_L_E_T_ <> '*' AND  RA_MAT = '"+(MV_PAR01)+ "' AND  RA_FILIAL = '" + xFilial("SRA")+ "'"

memowrite("c:\RECIBO_CTPS.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

If SM0->M0_CODIGO = "01"
	cBitMap := "Y:\LOGO_RUST_M.BMP"
ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "Y:\LOGO_RESINAR_M.BMP"  
ElseIf SM0->M0_CODIGO = "04"
	cBitMap := "Y:\LOGO_ANANSE.BMP"	        // George 14/08/2012	
EndIf

oPrn:SayBitmap(0600,0700,cBitMap,1000,850)	// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
oPrn:SayBitmap(2100,0700,cBitMap,1000,850)	// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura

dbSelectArea(cAliasTop1)
DBGOTOP()

//1 Box
oPrn:Box(0030,0030,0250,2380)
oPrn:Say(050,0450,"RECIBO DE ENTREGA DA CARTEIRA DE TRABALHO",oFont1)
oPrn:Say(120,0550," E PREVIDÊNCIA SOCIAL PARA ANOTAÇÕES",oFont1)
oPrn:Say(200,0650," (Artigo 29 da Lei 5.452 - CLT Alterado pelo Decreto nº.229, de 28/02/1967)",oFont10N)

oPrn:Box(0280,0030,0380,1700)
oPrn:Box(0280,1750,0380,2380)
oPrn:Say(0310,0050,"         CTPS:   " + (cALIASTOP1)->RA_NUMCP + "             Série:   " + (cALIASTOP1)->RA_SERCP + "              UF:   " + (cALIASTOP1)->RA_UFCP,oFont14N)
oPrn:Say(0310,1780,"Data de Emissão:  " + SUBSTR((cALIASTOP1)->RA_DTCTPS,7,2) +"/"+ SUBSTR((cALIASTOP1)->RA_DTCTPS,5,2) +"/"+ SUBSTR((cALIASTOP1)->RA_DTCTPS,1,4),oFont14N)

oPrn:Box(0400,0030,0500,2380)
oPrn:Say(0430,0050,"Nome do Empregado:  " + (cALIASTOP1)->RA_NOME,oFont14N)

oPrn:Box(0600,0030,1500,2380)
oPrn:Say(0630,0050,"Recebi(emos) a Carteira de Trabalho e Previdência Social acima, para as anotações necessárias e será devolvida",oFont14N)
oPrn:Say(0680,0050,"dentro de 48 horas, de acordo com a lei em vigor.",oFont14N)
oPrn:Say(0980,0050,AllTrim(SM0->M0_CIDCOB) + ", " + cDataImpressao ,oFont14N)
oPrn:Say(1280,1280,"_______________________________________________",oFont14N)
oPrn:Say(1330,1480,AllTrim(SM0->M0_NOMECOM),oFont12N)

oPrn:Say(1502,0030,replicate("-",280),oFont12N)

//1 Box
oPrn:Box(1540,0030,1760,2380)
oPrn:Say(1560,0450,"RECIBO DE ENTREGA DA CARTEIRA DE TRABALHO",oFont1)
oPrn:Say(1630,0550," E PREVIDÊNCIA SOCIAL PARA ANOTAÇÕES",oFont1)
oPrn:Say(1710,0650," (Artigo 29 da Lei 5.452 - CLT Alterado pelo Decreto nº.229, de 28/02/1967)",oFont10N)

oPrn:Box(1790,0030,1890,1700)
oPrn:Box(1790,1750,1890,2380)
oPrn:Say(1820,0050,"         CTPS:   " + (cALIASTOP1)->RA_NUMCP + "             Série:   " + (cALIASTOP1)->RA_SERCP + "              UF:   " + (cALIASTOP1)->RA_UFCP,oFont14N)
oPrn:Say(1820,1780,"Data de Emissão:  " + SUBSTR((cALIASTOP1)->RA_DTCTPS,7,2) +"/"+ SUBSTR((cALIASTOP1)->RA_DTCTPS,5,2) +"/"+ SUBSTR((cALIASTOP1)->RA_DTCTPS,1,4),oFont14N)

oPrn:Box(1910,0030,2010,2380)
oPrn:Say(1940,0050,"Nome do Empregado:  " + (cALIASTOP1)->RA_NOME,oFont14N)

oPrn:Box(2110,0030,3010,2380)
oPrn:Say(2140,0050,"Recebi(emos) a Carteira de Trabalho e Previdência Social acima, para as anotações necessárias e será devolvida",oFont14N)
oPrn:Say(2190,0050,"dentro de 48 horas, de acordo com a lei em vigor.",oFont14N)
oPrn:Say(2490,0050,AllTrim(SM0->M0_CIDCOB) + ", " + cDataImpressao ,oFont14N)
oPrn:Say(2790,1280,"_______________________________________________",oFont14N)
oPrn:Say(2840,1480,AllTrim(SM0->M0_NOMECOM),oFont12N)

Return

//Visualizacao e finalizacao do relatorio
oPrint:Setup()
oPrint:Preview()
oPrint:EndPage()
MS_FLUSH()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  J.Marcelino Correa  ³    03.06.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea := GetArea()
PutSx1(cPerg,"01","Funcionario:  "," "," ","mv_ch1","C",06,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","SRA","","","","")

RestArea(aArea)

Return

