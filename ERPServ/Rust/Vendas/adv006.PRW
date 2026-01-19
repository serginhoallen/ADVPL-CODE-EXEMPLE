#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"


User Function ADV006()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL   oDlg := NIL
LOCAL   cString	:= "SD2"
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "ADV006"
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

PRIVATE cTitulo := "RELATÓRIO DE Faturamento - ADV"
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
oPrn:SetLandscape()//SetPortrait = Retrato //SetLandsCape = Paisagem
oPrn:SETPAPERSIZE(9)
oPrn:StartPage()
Print01()
oPrn:EndPage()
oPrn:End()

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY "o relatório de Faturamento ADV.      "	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 045,017 SAY "Resinar           "       				OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

@ 06,167 BUTTON "&Imprime" 		SIZE 036,012 ACTION oPrn:Print()	OF oDlg PIXEL
@ 28,167 BUTTON "Pre&view" 		SIZE 036,012 ACTION oPrn:Preview() 	OF oDlg PIXEL
@ 49,167 BUTTON "Sai&r"    		SIZE 036,012 ACTION oDlg:End()     	OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

oPrn:End()

Return

STATIC FUNCTION Print01()

If SM0->M0_CODIGO = "01" .OR. SM0->M0_CODIGO = "04"
	MsgBox("Este relatório não está preparado para esta Empresa !","A T E N C A O","ALERT")
	RETURN()
ELSE
	cDia := SubStr(DtoS(dDataBase),7,2)
	cMes := SubStr(DtoS(dDataBase),5,2)
	cAno := SubStr(DtoS(dDataBase),1,4)
	cMesExt := MesExtenso(Month(dDataBase))
	cDataImpressao := cDia+" de "+cMesExt+" de "+cAno
	
	cAliasTop1 := GetNextAlias()
	
	cQuery1 := " SELECT DISTINCT B1_GRUPO, B1_XSUBFAM, D2_EMISSAO, D2_DOC, D2_PEDIDO, D2_COD, B1_DESC, C5_CLIENTE, A1_NREDUZ,A1_EST, "
	cQuery1 += " A1_MUN, C5_XSEGDES, C5_XTPVEND, A3_NREDUZ, D2_QUANT, D2_PRCVEN, D2_TOTAL, SD2020.D_E_L_E_T_, SC5020.D_E_L_E_T_, "
	cQuery1 += " SF4010.F4_DUPLIC "
	cQuery1 += " FROM  SA3020 INNER JOIN SC5020 ON A3_COD=C5_VEND1 "
	cQuery1 += "              INNER JOIN SB1020 "
	cQuery1 += "              INNER JOIN SA1020 "
	cQuery1 += "              INNER JOIN SF4010 "
	cQuery1 += "              INNER JOIN SD2020 ON F4_CODIGO=D2_TES ON A1_COD=D2_CLIENTE AND A1_LOJA=D2_LOJA ON B1_COD=D2_COD "
	cQuery1 += "                                ON C5_NUM=D2_PEDIDO AND C5_CLIENTE=D2_CLIENTE AND C5_LOJACLI=D2_LOJA "
	
	cQuery1 += " WHERE  SC5020.D_E_L_E_T_<>'*' AND SD2020.D_E_L_E_T_<>'*' AND SF4010.F4_DUPLIC='S'AND "
	cQuery1 += " D2_DOC <> ALL (SELECT DISTINCT D1_NFORI FROM SD1020 WHERE SD1020.D_E_L_E_T_ <> '*' AND D1_TIPO = 'D') AND"
	cQuery1 += " D2_EMISSAO >= '"+DTOS(MV_PAR05)+"' AND D2_EMISSAO <= '"+DTOS(MV_PAR06)+"' AND "
	cQuery1 += " C5_VEND1 >= '"+(MV_PAR07)+"' AND C5_VEND1 <= '"+(MV_PAR08)+"' AND "
	cQuery1 += " B1_GRUPO >= '"+(MV_PAR01)+"' AND B1_GRUPO <= '"+(MV_PAR02)+"' AND "
	cQuery1 += " B1_XSUBFAM >= '"+cValToChar(MV_PAR03)+"' AND B1_XSUBFAM <= '"+cValToChar(MV_PAR04)+"' AND "
	
	IF MV_PAR17 = 1 // Vendas Sem Intercompany
		cQuery1 += " D2_CLIENTE <> '000001' AND D2_CLIENTE <> '000002' AND D2_CLIENTE <> '000021' AND D2_CLIENTE <> 'RU0100' AND D2_CLIENTE <> '000129' AND "
		cQuery1 += " D2_CLIENTE >= '"+(MV_PAR09)+"' AND D2_CLIENTE <= '"+(MV_PAR10)+"' AND "
	ElseIf MV_PAR17 = 2 // Vendas Somente Intercompany
		cQuery1 += " D2_CLIENTE IN ('000001','000002','000021','RU0100','000129') AND "
	ElseIf MV_PAR17 = 3 // Vendas Total
		cQuery1 += " D2_CLIENTE >= '"+(MV_PAR09)+"' AND D2_CLIENTE <= '"+(MV_PAR10)+"' AND "
	End If
	
	cQuery1 += " A1_EST >= '"+(MV_PAR11)+"' AND A1_EST <= '"+(MV_PAR12)+"' AND "
	cQuery1 += " D2_COD >= '"+(MV_PAR13)+"' AND D2_COD <= '"+(MV_PAR14)+"' AND "
	cQuery1 += " C5_XSEGDES >= '"+(MV_PAR15)+"' AND C5_XSEGDES <= '"+(MV_PAR16)+"' "
	
	cQuery1 += " ORDER BY B1_GRUPO, B1_XSUBFAM, D2_EMISSAO, D2_DOC, D2_PEDIDO, D2_COD "
	/*
	
	cQuery1 := " SELECT DISTINCT B1_GRUPO, B1_XSUBFAM, D2_EMISSAO, D2_DOC, D2_PEDIDO, D2_ITEM,D2_COD, B1_DESC, D2_CLIENTE, A1_NREDUZ, D2_EST, A1_MUN, C5_XSEGDES, "
	cQuery1 += " C5_XTPVEND, A3_NREDUZ, D2_QUANT, D2_PRCVEN, D2_TOTAL "
	cQuery1 += " FROM   SA1020 INNER JOIN "
	cQuery1 += "        SA3020 INNER JOIN SC5020 ON A3_COD = C5_VEND1 "
	cQuery1 += "               INNER JOIN "
	cQuery1 += "        SF4010 INNER JOIN "
	cQuery1 += "        SB1020 INNER JOIN SD2020 ON B1_COD = D2_COD ON F4_CODIGO = D2_TES ON C5_NUM = D2_PEDIDO AND "
	cQuery1 += "                          C5_CLIENTE = D2_CLIENTE ON A1_COD = D2_CLIENTE "
	cQuery1 += " WHERE  SA1020.D_E_L_E_T_<>'*' AND SB1020.D_E_L_E_T_ <>'*' AND SC5020.D_E_L_E_T_<>'*' AND "
	cQuery1 += "        SD2020.D_E_L_E_T_<>'*' AND SF4010.D_E_L_E_T_ <>'*' AND F4_DUPLIC = 'S' AND "
	cQuery1 += "        D2_EMISSAO >= '"+DTOS(MV_PAR05)+"' AND D2_EMISSAO <= '"+DTOS(MV_PAR06)+"' AND "
	cQuery1 += "        C5_VEND1 >= '"+(MV_PAR07)+"' AND C5_VEND1 <= '"+(MV_PAR08)+"' AND "
	cQuery1 += "        B1_GRUPO >= '"+(MV_PAR01)+"' AND B1_GRUPO <= '"+(MV_PAR02)+"' AND "
	cQuery1 += "        B1_XSUBFAM >= '"+cValToChar(MV_PAR03)+"' AND B1_XSUBFAM <= '"+cValToChar(MV_PAR04)+"' AND "
	
	IF MV_PAR17 = 1 // Vendas Sem Intercompany
	cQuery1 += " D2_CLIENTE <> '000001' AND D2_CLIENTE <> '000002' AND D2_CLIENTE <> '000021' AND D2_CLIENTE <> 'RU0100' AND D2_CLIENTE <> '000129' AND "
	cQuery1 += " D2_CLIENTE >= '"+(MV_PAR09)+"' AND D2_CLIENTE <= '"+(MV_PAR10)+"' AND "
	ElseIf MV_PAR17 = 2 // Vendas Somente Intercompany
	cQuery1 += " D2_CLIENTE IN ('000001','000002','000021','RU0100','000129') AND "
	ElseIf MV_PAR17 = 3 // Vendas Total
	cQuery1 += " D2_CLIENTE >= '"+(MV_PAR09)+"' AND D2_CLIENTE <= '"+(MV_PAR10)+"' AND "
	End If
	
	cQuery1 += " A1_EST >= '"+(MV_PAR11)+"' AND A1_EST <= '"+(MV_PAR12)+"' AND "
	cQuery1 += " D2_COD >= '"+(MV_PAR13)+"' AND D2_COD <= '"+(MV_PAR14)+"' AND "
	cQuery1 += " C5_XSEGDES >= '"+(MV_PAR15)+"' AND C5_XSEGDES <= '"+(MV_PAR16)+"' "
	
	cQuery1 += " ORDER BY B1_GRUPO, B1_XSUBFAM, D2_EMISSAO, D2_DOC, D2_PEDIDO, D2_COD "
	*/
	memowrite("c:\FAT_ADV.sql",cQuery1)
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
		
		Grupo1 := (cALIASTOP1)->B1_GRUPO
		
		nTotGru := 0
		
		While (cAliasTop1)->(!Eof()) .And. Grupo1 == (cALIASTOP1)->B1_GRUPO
			cB1_XSUBFAM  := (cAliasTop1)->B1_XSUBFAM
			ValSub := 0
			
			While (cAliasTop1)->(!Eof()) .And. Grupo1 == (cALIASTOP1)->B1_GRUPO .And.  cB1_XSUBFAM  == (cAliasTop1)->B1_XSUBFAM
				//caso vc necessite de uma nova quebra coloca-se aqui
				
				mPreco := 0
				
				oPrn:StartPage()
				IF  Linha <= 300
					oPrn:SayBitmap(0550,0800,cBitMap,1700,1475)// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
					oPrn:Box(0100,0020,0220,3320)
					oPrn:Say(0120,1300,cTitulo,oFont1)
					Linha := 300
					
					oPrn:Say(0250,0025,"Grupo /",oFont12N)
					oPrn:Say(0250,0140,"Sub",oFont12N)
					oPrn:Say(0250,0275,"Data",oFont12N)
					oPrn:Say(0250,0430,"NF",oFont12N)
					oPrn:Say(0250,0575,"Pedido",oFont12N)
					oPrn:Say(0250,0710,"Produto",oFont12N)
					oPrn:Say(0250,0880,"Descrição",oFont12N)
					oPrn:Say(0250,1450,"Cliente",oFont12N)
					oPrn:Say(0250,1600,"Nome",oFont12N)
					oPrn:Say(0250,1965,"Est",oFont12N)
					oPrn:Say(0250,2045,"Município",oFont12N)
					oPrn:Say(0250,2370,"Seg",oFont12N)
					oPrn:Say(0250,2460,"TPV",oFont12N)
					oPrn:Say(0250,2550,"Vendedor",oFont12N)
					oPrn:Say(0250,2740,"Quantidade",oFont12N)
					oPrn:Say(0250,2950,"Preço",oFont12N)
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
				oPrn:Box(Linha - 10,0540,Linha + 40,0680)
				oPrn:Box(Linha - 10,0680,Linha + 40,0850)
				oPrn:Box(Linha - 10,0850,Linha + 40,1420)
				oPrn:Box(Linha - 10,1420,Linha + 40,1570)
				oPrn:Box(Linha - 10,1570,Linha + 40,1950)
				oPrn:Box(Linha - 10,1950,Linha + 40,2020)
				oPrn:Box(Linha - 10,2020,Linha + 40,2350)
				oPrn:Box(Linha - 10,2350,Linha + 40,2440)
				oPrn:Box(Linha - 10,2440,Linha + 40,2530)
				oPrn:Box(Linha - 10,2530,Linha + 40,2720)
				oPrn:Box(Linha - 10,2720,Linha + 40,2900)
				oPrn:Box(Linha - 10,2900,Linha + 40,3080)
				oPrn:Box(Linha - 10,3080,Linha + 40,3280)
				
				oPrn:Say(Linha,0035,LTrim((cALIASTOP1)->B1_GRUPO),oFont10)
				oPrn:Say(Linha,0150,cValtoChar((cALIASTOP1)->B1_XSUBFAM),oFont10)
				oPrn:Say(Linha,0225,SubStr((cALIASTOP1)->D2_EMISSAO,7,2) + "/" + SubStr((cALIASTOP1)->D2_EMISSAO,5,2) + "/" + SubStr((cALIASTOP1)->D2_EMISSAO,1,4),oFont10)
				oPrn:Say(Linha,0415,AllTrim((cALIASTOP1)->D2_DOC),oFont10)
				oPrn:Say(Linha,0565,AllTrim((cALIASTOP1)->D2_PEDIDO),oFont10)
				oPrn:Say(Linha,0700,AllTrim((cALIASTOP1)->D2_COD),oFont10)
				oPrn:Say(Linha,0870,AllTrim((cALIASTOP1)->B1_DESC),oFont10)
				oPrn:Say(Linha,1440,AllTrim((cALIASTOP1)->C5_CLIENTE),oFont10)
				oPrn:Say(Linha,1590,SUBSTR((cALIASTOP1)->A1_NREDUZ,1,18),oFont10)
				oPrn:Say(Linha,1965,AllTrim((cALIASTOP1)->A1_EST),oFont10)
				oPrn:Say(Linha,2045,AllTrim((cALIASTOP1)->A1_MUN),oFont10)
				oPrn:Say(Linha,2370,AllTrim((cALIASTOP1)->C5_XSEGDES),oFont10)
				oPrn:Say(Linha,2460,AllTrim((cALIASTOP1)->C5_XTPVEND),oFont10)
				oPrn:Say(Linha,2550,AllTrim((cALIASTOP1)->A3_NREDUZ),oFont10)
				
				Do Case
					Case (cALIASTOP1)->D2_QUANT < 10
						oPrn:Say(Linha,2720,Transform((cALIASTOP1)->D2_QUANT, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_QUANT < 100
						oPrn:Say(Linha,2710,Transform((cALIASTOP1)->D2_QUANT, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_QUANT < 1000
						oPrn:Say(Linha,2700,Transform((cALIASTOP1)->D2_QUANT, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_QUANT < 10000
						oPrn:Say(Linha,2689,Transform((cALIASTOP1)->D2_QUANT, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_QUANT < 100000
						oPrn:Say(Linha,2660,Transform((cALIASTOP1)->D2_QUANT, "@E 99,999,999,999.99"),oFont12)
					OTHERWISE
						oPrn:Say(Linha,2640,Transform((cALIASTOP1)->D2_QUANT, "@E 99,999,999,999.99"),oFont12)
				EndCase
				
				Do Case
					Case (cALIASTOP1)->D2_PRCVEN < 10
						oPrn:Say(Linha,2890,Transform((cALIASTOP1)->D2_PRCVEN, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_PRCVEN < 100
						oPrn:Say(Linha,2880,Transform((cALIASTOP1)->D2_PRCVEN, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_PRCVEN < 1000
						oPrn:Say(Linha,2870,Transform((cALIASTOP1)->D2_PRCVEN, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_PRCVEN < 10000
						oPrn:Say(Linha,2860,Transform((cALIASTOP1)->D2_PRCVEN, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_PRCVEN < 100000
						oPrn:Say(Linha,2850,Transform((cALIASTOP1)->D2_PRCVEN, "@E 99,999,999,999.99"),oFont12)
					OTHERWISE
						oPrn:Say(Linha,2840,Transform((cALIASTOP1)->D2_PRCVEN, "@E 99,999,999,999.99"),oFont12)
				EndCase
				
				Do Case
					Case (cALIASTOP1)->D2_TOTAL < 10
						oPrn:Say(Linha,3100,Transform((cALIASTOP1)->D2_TOTAL, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_TOTAL < 100
						oPrn:Say(Linha,3090,Transform((cALIASTOP1)->D2_TOTAL, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_TOTAL < 1000
						oPrn:Say(Linha,3080,Transform((cALIASTOP1)->D2_TOTAL, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_TOTAL < 10000
						oPrn:Say(Linha,3070,Transform((cALIASTOP1)->D2_TOTAL, "@E 99,999,999,999.99"),oFont12)
					Case (cALIASTOP1)->D2_TOTAL < 100000
						oPrn:Say(Linha,3060,Transform((cALIASTOP1)->D2_TOTAL, "@E 99,999,999,999.99"),oFont12)
					OTHERWISE
						oPrn:Say(Linha,3050,Transform((cALIASTOP1)->D2_TOTAL, "@E 99,999,999,999.99"),oFont12)
				EndCase
				
				ValSub += (cALIASTOP1)->D2_TOTAL
				Quant  := Quant + (cALIASTOP1)->D2_QUANT
				mPreco += Valsub / Quant
				nTotGru+= (cALIASTOP1)->D2_TOTAL
				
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
			oPrn:Say(Linha,2250,"Média Preço...   " +Transform(mPreco, "@E 99,999,999,999.99"),oFont12N)
			oPrn:Say(Linha,2850,"Total Sub...   " +Transform(ValSub, "@E 99,999,999,999.99"),oFont12N)
			linha +=  50
			Quant  := 0
			
		End
		
		TGeral := nTotGru + TGeral
		
		linha  += 10
		oPrn:Say(Linha,2850,"Total Grupo..."+Transform(nTotGru, "@E 99,999,999,999.99"),oFont12N)
		linha +=  50
		
		
	End Do
	
	linha  += 10
	oPrn:Say(Linha,2850,"Total Geral..."+Transform(TGeral, "@E 99,999,999,999.99"),oFont12N)
	linha +=  50
	
Endif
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

PutSx1(cPerg,"01","Grupo de:     " ," "," ","mv_ch1","C",06,0,0,"G",""          ,""   ,"","","mv_par01",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"02","Grupo até:    " ," "," ","mv_ch2","C",06,0,0,"G","naovazio()",""   ,"","","mv_par02",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"03","Sub Grupo de: " ," "," ","mv_ch3","N",03,0,0,"G",""          ,""   ,"","","mv_par03",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"04","Sub Grupo ate:" ," "," ","mv_ch4","N",03,0,0,"G","naovazio()",""   ,"","","mv_par04",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"05","Data de:      " ," "," ","mv_ch5","D",08,0,0,"G","naovazio()",""   ,"","","mv_par05",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"06","Data até:     " ," "," ","mv_ch6","D",08,0,0,"G","naovazio()",""   ,"","","mv_par06",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"07","Vendedor de:  " ," "," ","mv_ch7","C",06,0,0,"G",""          ,"SA3","","","mv_par07",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"08","Vendedor Até: " ," "," ","mv_ch8","C",06,0,0,"G","naovazio()","SA3","","","mv_par08",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"09","Cliente de:   " ," "," ","mv_ch9","C",06,0,0,"G",""          ,"SA1","","","mv_par09",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"10","Cliente até:  " ," "," ","mv_chA","C",06,0,0,"G","naovazio()","SA1","","","mv_par10",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"11","Est de:       " ," "," ","mv_chB","C",02,0,0,"G",""          ,""   ,"","","mv_par11",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"12","Est até:      " ," "," ","mv_chC","C",02,0,0,"G","naovazio()",""   ,"","","mv_par12",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"13","Produto de:   " ," "," ","mv_chD","C",06,0,0,"G",""          ,"SB1","","","mv_par13",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"14","Produto até:  " ," "," ","mv_chE","C",06,0,0,"G","naovazio()","SB1","","","mv_par14",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"15","Segmento de:  " ," "," ","mv_chF","C",02,0,0,"G",""          ,"SZG","","","mv_par15",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"16","Segmento até: " ," "," ","mv_chG","C",02,0,0,"G","naovazio()","SZG","","","mv_par16",""                      ,"","","",""                   ,"","","",""     ,"","","","","","","","","","","")
PutSx1(cPerg,"17","Tipo Venda ?  " ," "," ","mv_chH","N",01,0,0,"C",""          ,""   ,"","","mv_par17","Vendas S/ Intercompany","","","","Vendas Intercompany","","","Total"   ,"","","","","","","","","","","")

RestArea(aArea)


Return

//Processo para salvar relatório como imagem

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


