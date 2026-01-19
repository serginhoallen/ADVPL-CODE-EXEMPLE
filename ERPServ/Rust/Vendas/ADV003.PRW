#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"

User Function ADV003()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL   oDlg := NIL
LOCAL   cString	:= "SC5"
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "ADV003"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0
PRIVATE cQUERY   := ""
PRIVATE cALIASTOP:= ""
PRIVATE Linha := 0
PRIVATE Pag := 1

//AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "ALERTA DE INATIVIDADE-EXCEL"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
Private nLastKey := 0
Private _aEmp   := {}

DEFINE FONT oFont1 NAME "Arial" SIZE 0,20 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Arial" SIZE 0,14 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Arial" SIZE 0,14 OF oPrn
DEFINE FONT oFont4 NAME "Arial" SIZE 0,14 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Arial" SIZE 0,14 OF oPrn
DEFINE FONT oFont6 NAME "Arial" BOLD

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

/*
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
*/
nLastKey  := IIf(LastKey() == 27,27,nLastKey)

If nLastKey == 27
	Return
Endif

oPrn := TMSPrinter():New(cTitulo)
oPrn:Setup()
oPrn:SetLandscape()//SetPortrait = Retrato //SetLandscape = Paisagem
oPrn:SETPAPERSIZE(9)
oPrn:StartPage()
Print01()
oPrn:EndPage()
oPrn:End()

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY "o alerta de inatividade de clientes. "	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 045,017 SAY "            " 				OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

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

cQuery1 := "SELECT DISTINCT A1_COD,A1_LOJA,A1_NOME,A1_MUN,A1_EST,A1_REGIAO,A1_VEND,A1_CONTATO,A1_DDD,A1_TEL,A1_FAX,A1_EMAIL, DATEDIFF(MONTH, MAX(C5_EMISSAO), GETDATE()) as MESES,"
cQuery1 += "MAX(C5_EMISSAO) AS ULTPED,COUNT(C5_CLIENTE)AS PEDIDOS,"
cQuery1 += "MEDIA = (SELECT SUM(C6_VALOR) FROM " + retsqlname("SC6") + " WHERE A1_COD = C6_CLI AND A1_LOJA = C6_LOJA AND "+retsqlname("SC6")+".D_E_L_E_T_ <> '*')/ COUNT(A1_NOME),"
cQuery1 += "TOTAL = (SELECT SUM(C6_VALOR) FROM " + retsqlname("SC6") + " WHERE A1_COD = C6_CLI AND A1_LOJA = C6_LOJA AND "+retsqlname("SC6")+".D_E_L_E_T_ <> '*') "
cQuery1 += " FROM "+retsqlname("SA1")+" INNER JOIN "+ retsqlname("SC5") +" ON A1_COD = C5_CLIENTE "
cQuery1 += " WHERE  C5_NUM = ANY (SELECT C6_NUM FROM "+ retsqlname("SC6") +" INNER JOIN "+retsqlname("SF4")+" ON C6_TES = F4_CODIGO WHERE F4_DUPLIC = 'S') AND "
cQuery1 += " A1_SATIV1 >= '"+(MV_PAR02)+"'  AND A1_SATIV1 <= '"+(MV_PAR03)+"' AND A1_ULTCOM <> ' ' AND "+ retsqlname("SA1") +".D_E_L_E_T_ <> '*' AND C5_EMISSAO >= '"+DTOS(MV_PAR01)+"' AND "
cQuery1 += " C5_VEND1 >= '"+(MV_PAR04)+"' AND C5_VEND1 <= '" +(MV_PAR05)+ "'"
cQuery1 += " GROUP BY A1_COD,A1_LOJA,A1_NOME,A1_MUN,A1_EST,A1_REGIAO,A1_VEND,A1_CONTATO,A1_DDD,A1_TEL,A1_FAX,A1_EMAIL "
cQuery1 += " ORDER BY MESES DESC "

memowrite("ALERTA_INATIVIDADE.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

/*
If SM0->M0_CODIGO = "01"
	cBitMap := "Y:\LOGO_RUST.BMP"
ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "Y:\LOGO_RESINAR.BMP"
EndIf
*/

dbSelectArea(cAliasTop1)
DBGOTOP()

while !eof()
	
	oPrn:StartPage()
	IF  Linha < 300
		//oPrn:SayBitmap(0750,0400,cBitMap,1500,1275)// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
		//oPrn:Box(0100,0020,0220,2320)
		oPrn:Say(0120,0800,cTitulo,oFont1)
		Linha := 300
		
		oPrn:Say(0250,0045,"Cliente",oFont12N)
		oPrn:Say(0250,0230,"Loja",oFont12N)
		oPrn:Say(0250,0390,"Nome",oFont12N)
		oPrn:Say(0250,1260,"Meses",oFont12N)
		oPrn:Say(0250,1440,"Ult Ped",oFont12N)
		oPrn:Say(0250,1680,"Pedidos",oFont12N)
		oPrn:Say(0250,1890,"Média",oFont12N)
		oPrn:Say(0250,2150,"Total",oFont12N)
		
		//oPrn:Say(3300,1100,"Pag " + cValToChar(Pag),oFont12N)
		//oPrn:Say(3300,0050,"Emitido em: " + cDataImpressao,oFont12N)
		//oPrn:Say(3300,1900,"Gerado por: " + SUBSTR(CUSUARIO,7,15),oFont12N)
		Pag ++
	ENDIF
	
    /*
	oPrn:Box(Linha - 10,0020,Linha + 40,2320)
	oPrn:Box(Linha - 10,0020,Linha + 40,0200)
	oPrn:Box(Linha - 10,0200,Linha + 40,0320)
	oPrn:Box(Linha - 10,0320,Linha + 40,1220)
	oPrn:Box(Linha - 10,1220,Linha + 40,1360)
	oPrn:Box(Linha - 10,1360,Linha + 40,1660)
	oPrn:Box(Linha - 10,1660,Linha + 40,1810)
	oPrn:Box(Linha - 10,1810,Linha + 40,2060)
	*/
	
	oPrn:Say(Linha,0055,LTrim((cALIASTOP1)->A1_COD),oFont12)
	oPrn:Say(Linha,0180,LTrim((cALIASTOP1)->A1_LOJA),oFont12)
	oPrn:Say(Linha,0250,LTrim((cALIASTOP1)->A1_NOME),oFont12)
	oPrn:Say(Linha,1050,Transform((cALIASTOP1)->MESES,"99"),oFont12)
	oPrn:Say(Linha,1100,SubStr((cALIASTOP1)->ULTPED,7,2)+"/"+SubStr((cALIASTOP1)->ULTPED,5,2)+"/"+SubStr((cALIASTOP1)->ULTPED,1,4),oFont12)
	oPrn:Say(Linha,1300,Transform((cALIASTOP1)->PEDIDOS,"999"),oFont12)
	
	Do Case
		Case (cALIASTOP1)->MEDIA <= 100
			oPrn:Say(Linha,1390,Transform((cALIASTOP1)->MEDIA, "@E 99,999,999,999.99"),oFont12)
		Case (cALIASTOP1)->MEDIA <= 1000
			oPrn:Say(Linha,1380,Transform((cALIASTOP1)->MEDIA, "@E 99,999,999,999.99"),oFont12)
		Case (cALIASTOP1)->MEDIA <= 10000
			oPrn:Say(Linha,1370,Transform((cALIASTOP1)->MEDIA, "@E 99,999,999,999.99"),oFont12)
		Case (cALIASTOP1)->MEDIA <= 100000
			oPrn:Say(Linha,1360,Transform((cALIASTOP1)->MEDIA, "@E 99,999,999,999.99"),oFont12)
		OTHERWISE
			oPrn:Say(Linha,1350,Transform((cALIASTOP1)->MEDIA, "@E 99,999,999,999.99"),oFont12)
	End Do
		
	Do Case
		Case (cALIASTOP1)->TOTAL <= 100
			oPrn:Say(Linha,1490,Transform((cALIASTOP1)->TOTAL, "@E 99,999,999,999.99"),oFont12)
		Case (cALIASTOP1)->TOTAL <= 1000
			oPrn:Say(Linha,1480,Transform((cALIASTOP1)->TOTAL, "@E 99,999,999,999.99"),oFont12)
		Case (cALIASTOP1)->TOTAL <= 10000
			oPrn:Say(Linha,1470,Transform((cALIASTOP1)->TOTAL, "@E 99,999,999,999.99"),oFont12)
		Case (cALIASTOP1)->TOTAL <= 100000
			oPrn:Say(Linha,1460,Transform((cALIASTOP1)->TOTAL, "@E 99,999,999,999.99"),oFont12)
		OTHERWISE
			oPrn:Say(Linha,1450,Transform((cALIASTOP1)->TOTAL, "@E 99,999,999,999.99"),oFont12)
	End Do
			
	oPrn:Say(Linha,1800,LTrim((cALIASTOP1)->A1_MUN),oFont12)
	oPrn:Say(Linha,2100,LTrim((cALIASTOP1)->A1_EST),oFont12)
	oPrn:Say(Linha,2100,LTrim((cALIASTOP1)->A1_REGIAO),oFont12)
	oPrn:Say(Linha,2200,LTrim((cALIASTOP1)->A1_VEND),oFont12)
	oPrn:Say(Linha,2300,LTrim((cALIASTOP1)->A1_CONTATO),oFont12)
	oPrn:Say(Linha,2600,LTrim((cALIASTOP1)->A1_DDD),oFont12)
	oPrn:Say(Linha,2700,LTrim((cALIASTOP1)->A1_TEL),oFont12)
	oPrn:Say(Linha,2900,LTrim((cALIASTOP1)->A1_FAX),oFont12)
	oPrn:Say(Linha,3100,LTrim((cALIASTOP1)->A1_EMAIL),oFont12)

	Linha:= Linha + 50
	IF Linha >= 3200
		oPrn:EndPage()
		Linha := 0
	End If
			
	dbSelectArea(cAliasTop1)
	dbSkip()
End Do
		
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
		
PutSx1(cPerg,"01","Data Ref:     " ," "," ","mv_ch1","D",15,0,0,"G","naovazio()",""   ,"","","mv_par01","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","Seg de:       " ," "," ","mv_ch2","C",02,0,0,"G",""          ,"SZG","","","mv_par02","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"03","Seg Atá:      " ," "," ","mv_ch3","C",02,0,0,"G","naovazio()","SZG","","","mv_par03","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"04","Vendedor de:  " ," "," ","mv_ch4","C",06,0,0,"G",""          ,"SA3","","","mv_par04","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"05","Vendedor Até: " ," "," ","mv_ch5","C",06,0,0,"G","naovazio()","SA3","","","mv_par05","","","","","","","","","","","","","","","","","","","","")
				
RestArea(aArea)
	
Return
		
