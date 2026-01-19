#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"


User Function ADV005()

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Declaracao de Variaveis                                             ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
LOCAL   oDlg := NIL
LOCAL   cString	:= "SC6"
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "ADV004"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0
PRIVATE cQUERY   := ""
PRIVATE cALIASTOP:= ""
PRIVATE Linha := 0
PRIVATE Pag := 1
PRIVATE ValSub := 0
PRIVATE mPreco := 0
PRIVATE Quant  := 0
PRIVATE TGeral := 0

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "RELAT”RIO DE VENDAS - SEG / EST"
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
aAdd(_aEmp, "Raz„o Social: " + SM0->M0_NOMECOM)//Nome da Empresa
aAdd(_aEmp, "EndereÁo:" + SM0->M0_ENDCOB)//Rua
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
oPrn:SetLandscape()//SetPortrait = Retrato //SetLandsCape = Paisagem
oPrn:SETPAPERSIZE(9)
oPrn:StartPage()
Print01()
oPrn:EndPage()
oPrn:End()

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY "o relatÛrio de vendas por segmento.  "	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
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

//cQuery1 := " SELECT DISTINCT B1_GRUPO, B1_XSUBFAM,C5_EMISSAO, C5_NUM, C6_PRODUTO, C6_DESCRI, C5_CLIENTE,A1_NREDUZ,"
//cQuery1 += " A1_EST, A1_MUN,A1_REGIAO,C5_XSEGDES,C5_XTPVEND,C5_VEND1,A3_NREDUZ,C6_QTDVEN,C6_PRCVEN, C6_VALOR "

cQuery1 := " SELECT DISTINCT C5_XSEGDES,B1_GRUPO, B1_XSUBFAM,C5_EMISSAO, C5_NUM, C6_ITEM,C6_PRODUTO, C6_DESCRI, C5_CLIENTE,A1_NREDUZ,"
cQuery1 += " A1_EST, A1_MUN,A1_REGIAO,C5_XTPVEND,C5_VEND1,A3_NREDUZ,C6_QTDVEN,C6_PRCVEN, C6_VALOR "

cQuery1 += " FROM   SB1020 INNER JOIN SA3020 "
cQuery1 += " INNER JOIN SA1020 "
cQuery1 += " INNER JOIN SC5020 ON A1_COD = C5_CLIENTE AND A1_LOJA = C5_LOJAENT ON A3_COD = C5_VEND1 "
cQuery1 += " INNER JOIN SC6020 ON C5_NUM = C6_NUM ON B1_COD = C6_PRODUTO "
cQuery1 += " INNER JOIN SF4010 ON C6_TES = F4_CODIGO "
cQuery1 += " WHERE  SB1020.D_E_L_E_T_ <> '*' AND SC5020.D_E_L_E_T_ <> '*' AND SC6020.D_E_L_E_T_ <> '*' AND SF4010.D_E_L_E_T_ <> '*' AND C5_XTPVEND <> 'RP' AND"
cQuery1 += " B1_GRUPO >= '"+(MV_PAR01)+"' AND B1_GRUPO <= '"+(MV_PAR02)+"' AND  C5_EMISSAO >= '"+DTOS(MV_PAR05)+"' AND C5_EMISSAO <= '"+DTOS(MV_PAR06)+"' AND F4_DUPLIC = 'S' AND "
cQuery1 += " B1_XSUBFAM >= '"+cValToChar(MV_PAR03)+"' AND B1_XSUBFAM <= '"+cValToChar(MV_PAR04)+"' AND C5_VEND1 >= '"+(MV_PAR07)+"' AND C5_VEND1 <= '"+(MV_PAR08)+"' AND "

IF MV_PAR17 = 1 // Vendas Sem Intercompany
	cQuery1 += " C5_CLIENTE <> '000001' AND C5_CLIENTE <> '000002' AND C5_CLIENTE <> '000021' AND C5_CLIENTE <> 'RU0100' AND C5_CLIENTE <> '000129' AND "
	cQuery1 += " C5_CLIENTE >= '"+(MV_PAR09)+"' AND C5_CLIENTE <= '"+(MV_PAR10)+"' AND "
ElseIf MV_PAR17 = 2 // Vendas Somente Intercompany
	cQuery1 += " C5_CLIENTE IN ('000001','000002','000021','RU0100','000129') AND "
ElseIf MV_PAR17 = 3 // Vendas Total
	cQuery1 += " C5_CLIENTE >= '"+(MV_PAR09)+"' AND C5_CLIENTE <= '"+(MV_PAR10)+"' AND "
End If

cQuery1 += " A1_EST >= '"+(MV_PAR11)+"' AND A1_EST <= '"+(MV_PAR12)+"' AND "
cQuery1 += " C6_PRODUTO >= '"+(MV_PAR13)+"' AND C6_PRODUTO <= '"+(MV_PAR14)+"' AND C5_XSEGDES >= '"+(MV_PAR15)+"' AND C5_XSEGDES <= '"+(MV_PAR16)+"' "

cQuery1 += " ORDER BY C5_XSEGDES,A1_EST,B1_GRUPO, B1_XSUBFAM,C6_PRODUTO, C5_EMISSAO DESC, A1_NREDUZ, A1_MUN, A3_NREDUZ "


memowrite("c:\Vendas_ADV_seg.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

PRIVATE Grupo1 := (cALIASTOP1)->B1_GRUPO
PRIVATE Sub1 := (cALIASTOP1)->B1_XSUBFAM

If SM0->M0_CODIGO = "01"
	cBitMap := "Y:\LOGO_RUST.BMP"
ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "Y:\LOGO_RESINAR.BMP"
EndIf

dbSelectArea(cAliasTop1)
DBGOTOP()

while !eof()
	
	Seg1 := (cALIASTOP1)->C5_XSEGDES
	
	nTotGru := 0
	
	While (cAliasTop1)->(!Eof()) .And. Seg1 == (cALIASTOP1)->C5_XSEGDES
		//cB1_XSUBFAM  := (cAliasTop1)->B1_XSUBFAM
		cA1_EST  := (cAliasTop1)->A1_EST
		ValSub := 0
		/*
		Grupo1 := (cALIASTOP1)->B1_GRUPO
		
		nTotGru := 0
		
		While (cAliasTop1)->(!Eof()) .And. Grupo1 == (cALIASTOP1)->B1_GRUPO
		cB1_XSUBFAM  := (cAliasTop1)->B1_XSUBFAM
		ValSub := 0
		*/
		While (cAliasTop1)->(!Eof()) .And. Seg1 == (cALIASTOP1)->C5_XSEGDES .And.  cA1_EST  == (cAliasTop1)->A1_EST
			//	While (cAliasTop1)->(!Eof()) .And. Seg1 == (cALIASTOP1)->C5_XSEGDES .And.  cB1_XSUBFAM  == (cAliasTop1)->B1_XSUBFAM
			//	While (cAliasTop1)->(!Eof()) .And. Grupo1 == (cALIASTOP1)->B1_GRUPO .And.  cB1_XSUBFAM  == (cAliasTop1)->B1_XSUBFAM
			//caso vc necessite de uma nova quebra coloca-se aqui
			
			//mPreco := 0
			
			oPrn:StartPage()
			IF  Linha < 300
				oPrn:SayBitmap(0550,0800,cBitMap,1700,1475)// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
				oPrn:Box(0100,0020,0220,3320)
				oPrn:Say(0120,1200,cTitulo,oFont1)
				Linha := 300
				
				oPrn:Say(0250,0025,"Grupo /",oFont12N)
				oPrn:Say(0250,0140,"Sub",oFont12N)
				oPrn:Say(0250,0275,"Data",oFont12N)
				oPrn:Say(0250,0410,"Pedido",oFont12N)
				oPrn:Say(0250,0585,"Produto",oFont12N)
				oPrn:Say(0250,0740,"DescriÁ„o",oFont12N)
				oPrn:Say(0250,1350,"Cliente",oFont12N)
				oPrn:Say(0250,1490,"Nome",oFont12N)
				oPrn:Say(0250,1860,"Est",oFont12N)
				oPrn:Say(0250,1940,"MunicÌpio",oFont12N)
				oPrn:Say(0250,2260,"Regi„o",oFont12N)
				oPrn:Say(0250,2365,"Seg",oFont12N)
				oPrn:Say(0250,2460,"TPV",oFont12N)
				oPrn:Say(0250,2550,"Vendedor",oFont12N)
				oPrn:Say(0250,2740,"Quantidade",oFont12N)
				oPrn:Say(0250,2950,"PreÁo",oFont12N)
				oPrn:Say(0250,3150,"Total",oFont12N)
				
				oPrn:Say(2340,0050,"Emitido em: " + cDataImpressao,oFont12N)
				oPrn:Say(2340,1500,"Pag " + cValToChar(Pag),oFont12N)
				oPrn:Say(2340,2900,"Gerado por: " + SUBSTR(CUSUARIO,7,15),oFont12N)
				Pag ++
			ENDIF
			
			oPrn:Box(Linha - 10,0020,Linha + 40,0120)
			oPrn:Box(Linha - 10,0120,Linha + 40,0200)
			oPrn:Box(Linha - 10,0200,Linha + 40,0390)
			oPrn:Box(Linha - 10,0390,Linha + 40,0540)
			oPrn:Box(Linha - 10,0540,Linha + 40,0720)
			oPrn:Box(Linha - 10,0720,Linha + 40,1320)
			oPrn:Box(Linha - 10,1320,Linha + 40,1470)
			oPrn:Box(Linha - 10,1470,Linha + 40,1850)
			oPrn:Box(Linha - 10,1850,Linha + 40,1920)
			oPrn:Box(Linha - 10,1920,Linha + 40,2250)
			oPrn:Box(Linha - 10,2250,Linha + 40,2350)
			oPrn:Box(Linha - 10,2350,Linha + 40,2440)
			oPrn:Box(Linha - 10,2440,Linha + 40,2530)
			oPrn:Box(Linha - 10,2530,Linha + 40,2720)
			oPrn:Box(Linha - 10,2720,Linha + 40,2900)
			oPrn:Box(Linha - 10,2900,Linha + 40,3080)
			oPrn:Box(Linha - 10,3080,Linha + 40,3280)
			
			oPrn:Say(Linha,0035,LTrim((cALIASTOP1)->B1_GRUPO),oFont10)
			oPrn:Say(Linha,0150,cValtoChar((cALIASTOP1)->B1_XSUBFAM),oFont10)
			oPrn:Say(Linha,0225,SubStr((cALIASTOP1)->C5_EMISSAO,7,2) + "/" + SubStr((cALIASTOP1)->C5_EMISSAO,5,2) + "/" + SubStr((cALIASTOP1)->C5_EMISSAO,1,4),oFont10)
			oPrn:Say(Linha,0415,AllTrim((cALIASTOP1)->C5_NUM),oFont10)
			oPrn:Say(Linha,0565,AllTrim((cALIASTOP1)->C6_PRODUTO),oFont10)
			oPrn:Say(Linha,0745,AllTrim((cALIASTOP1)->C6_DESCRI),oFont10)
			oPrn:Say(Linha,1340,AllTrim((cALIASTOP1)->C5_CLIENTE),oFont10)
			oPrn:Say(Linha,1490,AllTrim((cALIASTOP1)->A1_NREDUZ),oFont10)
			oPrn:Say(Linha,1865,AllTrim((cALIASTOP1)->A1_EST),oFont10)
			oPrn:Say(Linha,1940,AllTrim((cALIASTOP1)->A1_MUN),oFont10)
			oPrn:Say(Linha,2270,AllTrim((cALIASTOP1)->A1_REGIAO),oFont10)
			oPrn:Say(Linha,2370,AllTrim((cALIASTOP1)->C5_XSEGDES),oFont10)
			oPrn:Say(Linha,2460,AllTrim((cALIASTOP1)->C5_XTPVEND),oFont10)
			oPrn:Say(Linha,2550,AllTrim((cALIASTOP1)->A3_NREDUZ),oFont10)
			
			Do Case
				Case (cALIASTOP1)->C6_QTDVEN < 10
					oPrn:Say(Linha,2720,Transform((cALIASTOP1)->C6_QTDVEN, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_QTDVEN < 100
					oPrn:Say(Linha,2710,Transform((cALIASTOP1)->C6_QTDVEN, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_QTDVEN < 1000
					oPrn:Say(Linha,2700,Transform((cALIASTOP1)->C6_QTDVEN, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_QTDVEN < 10000
					oPrn:Say(Linha,2689,Transform((cALIASTOP1)->C6_QTDVEN, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_QTDVEN < 100000
					oPrn:Say(Linha,2660,Transform((cALIASTOP1)->C6_QTDVEN, "@E 99,999,999,999.99"),oFont12)
				OTHERWISE
					oPrn:Say(Linha,2640,Transform((cALIASTOP1)->C6_QTDVEN, "@E 99,999,999,999.99"),oFont12)
			EndCase
			
			Do Case
				Case (cALIASTOP1)->C6_PRCVEN < 10
					oPrn:Say(Linha,2890,Transform((cALIASTOP1)->C6_PRCVEN, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_PRCVEN < 100
					oPrn:Say(Linha,2880,Transform((cALIASTOP1)->C6_PRCVEN, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_PRCVEN < 1000
					oPrn:Say(Linha,2870,Transform((cALIASTOP1)->C6_PRCVEN, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_PRCVEN < 10000
					oPrn:Say(Linha,2860,Transform((cALIASTOP1)->C6_PRCVEN, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_PRCVEN < 100000
					oPrn:Say(Linha,2850,Transform((cALIASTOP1)->C6_PRCVEN, "@E 99,999,999,999.99"),oFont12)
				OTHERWISE
					oPrn:Say(Linha,2840,Transform((cALIASTOP1)->C6_PRCVEN, "@E 99,999,999,999.99"),oFont12)
			EndCase
			
			Do Case
				Case (cALIASTOP1)->C6_VALOR < 10
					oPrn:Say(Linha,3100,Transform((cALIASTOP1)->C6_VALOR, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_VALOR < 100
					oPrn:Say(Linha,3090,Transform((cALIASTOP1)->C6_VALOR, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_VALOR < 1000
					oPrn:Say(Linha,3080,Transform((cALIASTOP1)->C6_VALOR, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_VALOR < 10000
					oPrn:Say(Linha,3070,Transform((cALIASTOP1)->C6_VALOR, "@E 99,999,999,999.99"),oFont12)
				Case (cALIASTOP1)->C6_VALOR < 100000
					oPrn:Say(Linha,3060,Transform((cALIASTOP1)->C6_VALOR, "@E 99,999,999,999.99"),oFont12)
				OTHERWISE
					oPrn:Say(Linha,3050,Transform((cALIASTOP1)->C6_VALOR, "@E 99,999,999,999.99"),oFont12)
			EndCase
			
			ValSub += (cALIASTOP1)->C6_VALOR
			Quant  := Quant + (cALIASTOP1)->C6_QTDVEN
			//mPreco += Valsub / Quant
			nTotGru+= (cALIASTOP1)->C6_VALOR
			
			dbSelectArea(cAliasTop1)
			dbSkip()
			
			Linha:= Linha + 50
			IF Linha >= 2200
				oPrn:EndPage()
				Linha := 0
			End If
			
		End Do
		
		linha  += 10
		oPrn:Say(Linha,1700,"Quantidade Total...   " +Transform(Quant, "@E 99,999,999,999.99"),oFont12N)
		//oPrn:Say(Linha,2250,"MÈdia PreÁo...   " +Transform(mPreco, "@E 99,999,999,999.99"),oFont12N)
		oPrn:Say(Linha,2850,"Total Sub...   " +Transform(ValSub, "@E 99,999,999,999.99"),oFont12N)
		linha +=  60
		Quant  := 0
	End
	
	linha  += 10
	oPrn:Say(Linha,2850,"Total Grupo..."+Transform(nTotGru, "@E 99,999,999,999.99"),oFont12N)
	linha +=  60
	
	TGeral := nTotGru + TGeral
	
End Do

linha  += 10
oPrn:Say(Linha,2850,"Total Geral..."+Transform(TGeral, "@E 99,999,999,999.99"),oFont12N)
linha +=  50

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ-ø±±
±±≥FunáÖo    ≥ AjustaSX1    ≥Autor ≥  J.Marcelino Correa  ≥    03.06.2005 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒ-¥±±
±±≥DescriáÖo ≥ Ajusta perguntas do SX1                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function AjustaSX1()

Local aArea := GetArea()

PutSx1(cPerg,"01","Grupo de:     " ," "," ","mv_ch1","C",06,0,0,"G",""          ,""   ,"","","mv_par01",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"02","Grupo atÈ:    " ," "," ","mv_ch2","C",06,0,0,"G","naovazio()",""   ,"","","mv_par02",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"03","Sub Grupo de: " ," "," ","mv_ch3","N",03,0,0,"G",""          ,""   ,"","","mv_par03",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"04","Sub Grupo ate:" ," "," ","mv_ch4","N",03,0,0,"G","naovazio()",""   ,"","","mv_par04",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"05","Data de:      " ," "," ","mv_ch5","D",08,0,0,"G","naovazio()",""   ,"","","mv_par05",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"06","Data atÈ:     " ," "," ","mv_ch6","D",08,0,0,"G","naovazio()",""   ,"","","mv_par06",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"07","Vendedor de:  " ," "," ","mv_ch7","C",06,0,0,"G",""          ,"SA3","","","mv_par07",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"08","Vendedor AtÈ: " ," "," ","mv_ch8","C",06,0,0,"G","naovazio()","SA3","","","mv_par08",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"09","Cliente de:   " ," "," ","mv_ch9","C",06,0,0,"G",""          ,"SA1","","","mv_par09",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"10","Cliente atÈ:  " ," "," ","mv_chA","C",06,0,0,"G","naovazio()","SA1","","","mv_par10",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"11","Est de:       " ," "," ","mv_chB","C",02,0,0,"G",""          ,""   ,"","","mv_par11",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"12","Est atÈ:      " ," "," ","mv_chC","C",02,0,0,"G","naovazio()",""   ,"","","mv_par12",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"13","Produto de:   " ," "," ","mv_chD","C",06,0,0,"G",""          ,"SB1","","","mv_par13",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"14","Produto atÈ:  " ," "," ","mv_chE","C",06,0,0,"G","naovazio()","SB1","","","mv_par14",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"15","Segmento de:  " ," "," ","mv_chF","C",06,0,0,"G",""          ,"SZG","","","mv_par15",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"16","Segmento atÈ: " ," "," ","mv_chG","C",06,0,0,"G","naovazio()","SZG","","","mv_par16",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"17","Tipo Venda ?  " ," "," ","mv_chH","N",01,0,0,"C",""          ,""   ,"","","mv_par17","Vendas S/ Intercompany","","","","Vendas Intercompany","","","","Total","","","","","","","","","","")

RestArea(aArea)


Return

//Processo para salvar relatÛrio como imagem

aCaminho        := {"\\192.168.0.130\relato\imagens\adv003.jpg"}
filepath        := "\192.168.0.130\"
nwidthpage      := 630
nheightpage     := 870

aFiles := Directory(aCaminho[1])
For i:=1 to Len(aFiles)
	fErase("\\192.168.0.130\relato\imagens\"+aFiles[1])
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


