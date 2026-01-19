#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"

User Function RGPE03()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg       := NIL
LOCAL cString    := "SRA"
PRIVATE titulo 	 := "Recibo Entrega Cesta Básica"
PRIVATE cQUERY   := ""
PRIVATE cALIASTOP:= ""
PRIVATE nLastKey := 0
PRIVATE cPerg	:= "RGPE03"
PRIVATE nomeProg:= FunName()

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

wnrel := FunName()

PRIVATE cTitulo := "Recibo Entrega Cesta Básica"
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
@ 030,017 SAY "    Recibo Entrega Cesta Básica      "	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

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

cQuery1 := "SELECT RA_MAT, RA_NOME, RA_CESTAB,RA_RG," + retsqlname("SRA")+".D_E_L_E_T_"
cQuery1 += " FROM " + retsqlname("SRA")
cQuery1 += " WHERE " + retsqlname("SRA")+".D_E_L_E_T_ <> '*' AND RA_SITFOLH <> 'D' AND RA_CESTAB = 'S' AND  RA_MAT >= '"+(MV_PAR01)+"' AND RA_MAT <= '"+(MV_PAR02)+"' "
cQuery1 += " ORDER BY RA_NOME "
memowrite("c:\RECIBO_CESTA_BASICA.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

If SM0->M0_CODIGO = "01"
	cBitMap := "Y:\LOGO_RUST_M.BMP"
ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "Y:\LOGO_RESINAR_M.BMP"
EndIf




dbSelectArea(cAliasTop1)
DBGOTOP()

While !Eof()
	oPrn:SayBitmap(0450,0700,cBitMap,1000,850)	// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
	//1 Box
	oPrn:Box(0030,0030,0120,2380)
	oPrn:Say(050,0700,"RECIBO DE ENTREGA DE CESTA BÁSICA",oFont16N)
	
	oPrn:Box(0140,0030,0380,2380)
	oPrn:Say(0170,0050,"Razão Social:    " + SM0->M0_NOMECOM + "                                                    CNPJ :    " + Transform(SM0->M0_CGC, "@R 99.999.999/9999-99"),oFont14N)
	oPrn:Say(0220,0050,"Endereço:          " + SM0->M0_ENDCOB + "                                Bairro:     " + AllTrim(SM0->M0_BAIRCOB),oFont14N)
	oPrn:Say(0280,0050,"Cidade:              " + AllTrim(SM0->M0_CIDCOB) + "                                                   Estado: " + SM0->M0_ESTCOB + "                            Cep:      " + Transform(SM0->M0_CEPCOB, "@R 99999-999"),oFont14N)
	
	oPrn:Box(0400,0030,1400,2380)
	oPrn:Say(0500,0050,"Recebi de " + AllTrim(SM0->M0_NOMECOM) + " a cesta básica referente a competência de " + cMesExt + " de " + cAno,oFont14N)
	oPrn:Say(1030,1200,"_______________________________________________________________",oFont12N)
	oPrn:Say(1070,1400,(cALIASTOP1)->RA_NOME,oFont14N)
	oPrn:Say(1110,1400,"RG: " + (cALIASTOP1)->RA_RG,oFont14N)
	oPrn:Say(1030,0050,"Data Retirada: ______/______/______",oFont14N)
	
	///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	dbSelectArea(cAliasTop1)
	dbSkip()
	oPrn:SayBitmap(1900,0700,cBitMap,1000,850)	// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
	oPrn:Box(1500,0030,1590,2380)
	oPrn:Say(1520,0700,"RECIBO DE ENTREGA DE CESTA BÁSICA",oFont16N)
	
	oPrn:Box(1610,0030,1850,2380)
	oPrn:Say(1640,0050,"Razão Social:    " + SM0->M0_NOMECOM + "                                                   CNPJ :   " + Transform(SM0->M0_CGC, "@R 99.999.999/9999-99"),oFont14N)
	oPrn:Say(1690,0050,"Endereço:          " + SM0->M0_ENDCOB + "                               Bairro:    " + AllTrim(SM0->M0_BAIRCOB),oFont14N)
	oPrn:Say(1740,0050,"Cidade:              " + AllTrim(SM0->M0_CIDCOB) + "                                                   Estado: " + SM0->M0_ESTCOB + "                          Cep:     " + Transform(SM0->M0_CEPCOB, "@R 99999-999"),oFont14N)
	
	oPrn:Box(1860,0030,2860,2380)
	oPrn:Say(1960,0050,"Recebi de " + AllTrim(SM0->M0_NOMECOM) + " a cesta básica referente a competência de " + cMesExt + " de " + cAno,oFont14N)
	oPrn:Say(2490,1200,"_______________________________________________________________",oFont12N)
	oPrn:Say(2530,1400,(cALIASTOP1)->RA_NOME,oFont14N)
	oPrn:Say(2570,1400,"RG: " + (cALIASTOP1)->RA_RG,oFont14N)
	oPrn:Say(2490,0050,"Data Retirada: ______/______/______",oFont14N)
	
	dbSelectArea(cAliasTop1)
	DBSKIP()
	oPrn:EndPage()
End Do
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
PutSx1(cPerg,"01","Funcionario de:  "," "," ","mv_ch1","C",06,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","SRA","","","","")
PutSx1(cPerg,"02","Funcionario até:  "," "," ","mv_ch2","C",06,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","SRA","","","","")

RestArea(aArea)

Return

