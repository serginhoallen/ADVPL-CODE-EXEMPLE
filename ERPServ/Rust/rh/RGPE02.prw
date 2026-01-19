#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"


User Function RGPE02()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL   oDlg := NIL
LOCAL   cString	:= "SRA"
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "RGPE02"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0
PRIVATE cQUERY   := ""
PRIVATE cALIASTOP:= ""

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "Impressão Recibo Bolsa Auxílio"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
Private nLastKey := 0
Private _aEmp   := {}

DEFINE FONT oFont1 NAME "Times New Roman" SIZE 0,20 BOLD  OF oPrn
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


aAdd(_aEmp, "Razão Social: " + SM0->M0_NOMECOM)//Nome da Empresa
aAdd(_aEmp, "Endereço:" + SM0->M0_ENDCOB)//Rua
aAdd(_aEmp, "Bairro: " + AllTrim(SM0->M0_BAIRCOB))//Bairro
aAdd(_aEmp, "Cidade: " + AllTrim(SM0->M0_CIDCOB))//Cidade
aAdd(_aEmp, "Estado: " + SM0->M0_ESTCOB)//Estado
aAdd(_aEmp, "Cep: " + Transform(SM0->M0_CEPCOB, "@R 99999-999")) //CEP
//aAdd(_aEmp, "PABX/FAX: 55 " + SUBSTR(SM0->M0_TEL,3,2)+" "+SUBSTR(SM0->M0_TEL,5,4)+" "+SUBSTR(SM0->M0_TEL,9,4)+" / 55 "+ SUBSTR(SM0->M0_FAX,3,2)+" "+SUBSTR(SM0->M0_FAX,5,4)+" "+SUBSTR(SM0->M0_FAX,9,4)) //Telefones
aAdd(_aEmp, "CNPJ : " + Transform(SM0->M0_CGC, "@R 99.999.999/9999-99")) //CGC
//aAdd(_aEmp, "I.E.: " + Transform(SM0->M0_INSC, "@R 999.999.999.999")) // IE
aAdd(_aEmp,AllTrim(SRA->RA_NOME),oFont14N)//Nome Negrito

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
@ 030,017 SAY "o relatório customizado de"				OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 045,017 SAY "Recibo de Bolsa Auxílio" 				OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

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

cQuery1 := "SELECT RA_NOME, RA_NUMCP, RA_SERCP, RA_UFCP, RA_VALAUX"
cQuery1 += " FROM " + retsqlname("SRA")
cQuery1 += " WHERE " + retsqlname("SRA")+".D_E_L_E_T_ <> '*' AND RA_SITFOLH <> 'D' AND RA_VALAUX > 0 AND  RA_MAT >= '"+(MV_PAR01)+"' AND RA_MAT <= '"+(MV_PAR02)+"' "
cQuery1 += " ORDER BY RA_NOME "
memowrite("c:\RECIBO_BOLSAAUX.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

If SM0->M0_CODIGO = "01"
	cBitMap := "Y:\LOGO_RUST_M.BMP"
ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "Y:\LOGO_RESINAR_M.BMP"
EndIf

dbSelectArea(cAliasTop1)
DBGOTOP()

While !Eof()
	
	oPrn:StartPage()
	oPrn:SayBitmap(0300,0700,cBitMap,1000,850)// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
	//1 Box
	oPrn:Box(0030,0030,0120,2380)
	oPrn:Say(0045,0950,"Recibo Bolsa Auxílio",oFont16N)
	//2 Box
	oPrn:Box(0130,0030,0330,2380)
	oPrn:Say(0140,0050,_aEmp[1],oFont12N)//Razao
	oPrn:Say(0180,0050,_aEmp[2],oFont12N)//Endereco
	oPrn:Say(0220,0050,_aEmp[3],oFont12N)//Bairro
	oPrn:Say(0220,1900,_aEmp[4],oFont12N)//Cidade
	oPrn:Say(0260,0050,_aEmp[5],oFont12N)//UF
	oPrn:Say(0260,1900,_aEmp[6],oFont12N)//CEP
	oPrn:Say(0140,1900,_aEmp[7],oFont12N)//CNPJ
	//3 Box
	oPrn:Box(0350,0030,0450,2380)
	oPrn:Say(0380,0050,"     Check List:                                    (     )Recibo                            (     )Índice Presença                           (     )Índice Aproveitamento",oFont12N)
	//4 Box
	oPrn:Box(0480,0030,1200,2380)
	oPrn:Say(0500,0050,"Eu,  "+ AllTrim((cALIASTOP1)->RA_NOME) + ", portador(a) da carteira de trabalho e previdência social,",oFont14N)
	oPrn:Say(0570,0050,"sob o numero: " +  (cALIASTOP1)->RA_NUMCP + "  Série:  " + (cALIASTOP1)->RA_SERCP + " UF:  " + (cALIASTOP1)->RA_UFCP,oFont14N)
	oPrn:Say(0640,0050,"Declaro que recebi da empresa o valor de: ",oFont14N)
	oPrn:Say(0710,0050,"R$ " + Transform((cALIASTOP1)->RA_VALAUX,"@E 999.99") +" "+ "(" + Extenso((cALIASTOP1)->RA_VALAUX) + ")" ,oFont14N)
	oPrn:Say(0780,0050,"correspondente ao mês de " + cMesExt + " de " + cAno + ".",oFont14N)
	oPrn:Say(0900,0050,AllTrim(SM0->M0_CIDCOB) + ", " + cDataImpressao, oFont14N)
	oPrn:Say(1000,1000,"__________________________________________________________" , oFont14)
	oPrn:Say(1070,1280, AllTrim((cALIASTOP1)->RA_NOME), oFont14N)
	
	dbSelectArea(cAliasTop1)
	DBSKIP()
	If !Eof()
		oPrn:SayBitmap(1570,0700,cBitMap,1000,850)// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
		//1 Box
		oPrn:Box(1300,0030,1390,2380)
		oPrn:Say(1315,0950,"Recibo Bolsa Auxílio",oFont16N)
		//2 Box
		oPrn:Box(1400,0030,1600,2380)
		oPrn:Say(1410,0050,_aEmp[1],oFont12N)//Razao
		oPrn:Say(1450,0050,_aEmp[2],oFont12N)//Endereco
		oPrn:Say(1490,0050,_aEmp[3],oFont12N)//Bairro
		oPrn:Say(1490,1900,_aEmp[4],oFont12N)//Cidade
		oPrn:Say(1530,0050,_aEmp[5],oFont12N)//UF
		oPrn:Say(1530,1900,_aEmp[6],oFont12N)//CEP
		oPrn:Say(1410,1900,_aEmp[7],oFont12N)//CNPJ
		//3 Box
		oPrn:Box(1620,0030,1720,2380)
		oPrn:Say(1650,0050,"     Check List:                                    (     )Recibo                            (     )Índice Presença                           (     )Índice Aproveitamento",oFont12N)
		//4 Box
		oPrn:Box(1750,0030,2470,2380)
		oPrn:Say(1770,0050,"Eu,  "+ AllTrim((cALIASTOP1)->RA_NOME) + ", portador(a) da carteira de trabalho e previdência social,",oFont14N)
		oPrn:Say(1840,0050,"sob o numero:  " +  (cALIASTOP1)->RA_NUMCP + "  Série:  " + (cALIASTOP1)->RA_SERCP + " UF:  " + (cALIASTOP1)->RA_UFCP,oFont14N)
		oPrn:Say(1910,0050,"Declaro que recebi da empresa o valor de: ",oFont14N)
		oPrn:Say(1980,0050,"R$ " + Transform((cALIASTOP1)->RA_VALAUX,"@E 999.99") +" "+ "(" + Extenso((cALIASTOP1)->RA_VALAUX) + ")" ,oFont14N)
		oPrn:Say(2050,0050,"correspondente ao mês de " + cMesExt + " de " + cAno + ".",oFont14N)
		oPrn:Say(2170,0050,AllTrim(SM0->M0_CIDCOB) + ", " + cDataImpressao, oFont14N)
		oPrn:Say(2270,1000,"__________________________________________________________" , oFont14)
		oPrn:Say(2340,1280, AllTrim((cALIASTOP1)->RA_NOME), oFont14N)
		dbSelectArea(cAliasTop1)
		DBSKIP()
	EndIf
	oPrn:EndPage()
ENDDO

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
PutSx1(cPerg,"01","Funcionario de:"," "," ","mv_ch1","C",6,0,0,	"G","","   ","","","mv_par01"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{"Funcionario"},{"Funcionario"},{"Funcionario"})
PutSx1(cPerg,"02","Funcionario até:"," "," ","mv_ch2","C",6,0,0,	"G","","   ","","","mv_par02"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{"Funcionario"},{"Funcionario"},{"Funcionario"})

RestArea(aArea)

Return

//Processo para salvar relatório como imagem

aCaminho           := {"\\192.168.1.8\teste.jpg"}
filepath          := "\192.168.1.8"
nwidthpage      := 630
nheightpage     := 870

aFiles := Directory(aCaminho[1])
For i:=1 to Len(aFiles)
	fErase("\\192.168.1.8\"+aFiles[1])
Next i

oPrint:SaveAllAsJpeg(filepath,nwidthpage,nheightpage,100)   //Gera arquivos JPEG na Pasta \Protheus_data\Images\

aFiles := {}
aFiles := Directory(aCaminho[1])

//Visualizacao e finalizacao do relatorio

oPrint:Setup()
oPrint:Preview()
oPrint:EndPage()
MS_FLUSH()

If MV_PAR03 = 1               //Envia E-mail
	EMAIL()
EndIF

Return


