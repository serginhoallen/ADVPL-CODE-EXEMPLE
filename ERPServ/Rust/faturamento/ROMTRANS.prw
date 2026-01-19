#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"
#INCLUDE "TMATR730.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ RTRANSP  บ Autor ณ George             บ Data ณ 15/01/2016  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPrograma de Impressao de ROMANEIO DE TRANSPORTE BA          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRUST - BA                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function RTRANSP()

LOCAL   oDlg     := NIL
LOCAL   cString	 := "SF2"
PRIVATE nLastKey := 0
PRIVATE cPerg	 := "RTRANS"
PRIVATE nomeProg := FunName()
Private nTotal	 := 0
PRIVATE cQUERY1  := ""
PRIVATE cQUERY2  := ""
PRIVATE cALIASTOP1:= ""
PRIVATE cALIASTOP2:= ""
PRIVATE Linha    := 0
PRIVATE MaxLinha := 3400
PRIVATE Espaco   := 0
PRIVATE Pag      := 1
PRIVATE aExcecao := {0,0,0," "," "," ","N",0,"N"}
//
If SM0->M0_CODIGO == "01" .AND. SM0->M0_CODFIL == "02"
	//
	AjustaSx1()
	//
	If !Pergunte(cPerg,.T.)
		Return
	Endif
	//
	wnrel := FunName()            //Nome Default do relatorio em Disco
	
	PRIVATE cTitulo := "ROMANEIO DE TRANSPORTE"
	PRIVATE oPrn    := NIL
	PRIVATE oFont1  := NIL
	PRIVATE oFont2  := NIL
	PRIVATE oFont3  := NIL
	PRIVATE oFont4  := NIL
	PRIVATE oFont5  := NIL
	PRIVATE oFont6  := NIL
	Private nLastKey := 0
	Private _aEmp   := {}
	Private _aCli   := {}
	Private _aTrans := {}
	PRIVATE _aInf   := {}
	
	DEFINE FONT oFont1 NAME "Arial" SIZE 0,20 BOLD  OF oPrn
	DEFINE FONT oFont2 NAME "Arial" SIZE 0,14 BOLD OF oPrn
	DEFINE FONT oFont3 NAME "Arial" SIZE 0,14 OF oPrn
	DEFINE FONT oFont4 NAME "Arial" SIZE 0,14 ITALIC OF oPrn
	DEFINE FONT oFont5 NAME "Arial" SIZE 0,14 OF oPrn
	DEFINE FONT oFont6 NAME "Arial" SIZE 0,16 BOLD
	//
	//Parametros TFonte ("Tipo Fonte", ,Tamanho Fonte , , ,Italico (.T./.F.))
	//
	oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
	oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
	oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
	oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
	oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
	oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
	oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
	oFont11N := TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
	oFont12  := TFont():New("Arial",12,12,,.F.,,,,.T.,.F.)
	oFont12N := TFont():New("Arial",12,12,,.T.,,,,.T.,.F.)
	oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
	oFont12F := TFont():New("Courier",08,08,,.T.,,,,.T.,.F.)
	oFont14F := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)
	oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
	oFont12I := TFont():New("Monotype Corsiva",12,12,,.T.,,,,.T.,.F.)
	oFont14I := TFont():New("Monotype Corsiva",14,14,,.T.,,,,.T.,.F.)
	oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
	oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
	oFont16S := TFont():New("Arial",16,-16,.T.,.T.,,,,,.T.)
	oFont18N := TFont():New("Arial",18,18,,.T.,,,,.T.,.F.)
	/*
	aAdd(_aEmp, SM0->M0_NOMECOM) 																									// Nome da Empresa
	aAdd(_aEmp, "Endere็o: " + rtrim(SM0->M0_ENDCOB) + " Bairro: " + rtrim(SM0->M0_BAIRCOB)) 										// Rua e Bairro
	aAdd(_aEmp, "CEP.: " + Transform(SM0->M0_CEPCOB, "@R 99999-999") + " - " + rtrim(SM0->M0_CIDCOB) + " - " + SM0->M0_ESTCOB + " - Brasil") // CEP, Cidade, Estado e Pais
	aAdd(_aEmp, "Fone: 55 " + SM0->M0_TEL + " / Fax: 55 " + SM0->M0_FAX) 															//Telefone e Fax
	aAdd(_aEmp, "CNPJ.: " + Transform(SM0->M0_CGC, "@R 99.999.999/9999-99")) 												   		//CGC
	aAdd(_aEmp, "I.E.: " + Transform(SM0->M0_INSC, "@R 999.999.999.999") + " - " + "(conforme RICMS/BA Artigo 484 - Decreto 16.434/2015)")									// IE
	*/
	//
	//  Empresa da Rust BA dados fixos.
	//
	aAdd(_aEmp, "RUST ENGENHARIA LTDA") 																// Nome da Empresa
	aAdd(_aEmp, "Endere็o: RUA H QUADRA VI LOTE 16 - Bairro: POLO DE APOIO") 							// Rua e Bairro
	aAdd(_aEmp, "CEP.: 42801170 - CAMACARI - BA - BRASIL") 												// CEP, Cidade, Estado e Pais
	aAdd(_aEmp, "Fone: 55-71-36449650 / FAX: 55-71-36449661") 											//Telefone e Fax
	aAdd(_aEmp, "CNPJ.: 62.087.242/0003-83")								 							//CGC
	aAdd(_aEmp, "I.E.:  Nใo Contribuinte - (conforme RICMS/BA Artigo 484 - Decreto 16.434/2015)")		// IE+ Transform(SM0->M0_INSC, "@R 999.999.999.999")+
	//
	nLastKey  := IIf(LastKey() == 27,27,nLastKey)
	//
	If nLastKey == 27
		Return
	Endif
	//
	oPrn := TMSPrinter():New(cTitulo)
	oPrn:Setup()
	oPrn:SetPortrait()    // SetPortrait = Retrato //SetLandscape = Paisagem
	oPrn:SETPAPERSIZE(9)
	oPrn:StartPage()
	//
	Print01()
	//
	oPrn:EndPage()
	oPrn:End()
	
	DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
	@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL
	
	@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
	@ 030,017 SAY oemtoansi("Romaneio de Tranposte BA ")	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
	@ 045,017 SAY "            " 							OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
	
	@ 06,167 BUTTON "&Imprime" 		SIZE 036,012 ACTION oPrn:Print()	OF oDlg PIXEL
	@ 28,167 BUTTON "Pre&view" 		SIZE 036,012 ACTION oPrn:Preview() 	OF oDlg PIXEL
	@ 49,167 BUTTON "Sai&r"    		SIZE 036,012 ACTION oDlg:End()     	OF oDlg PIXEL
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	oPrn:End()
ELSE
	MsgBox("ROMANEIO DISPONอVEL SOMENTE PARA A FILIAL BA !","A T E N C A O","ALERT")
ENDIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PRINT01  บ Autor ณ George             บ Data ณ 15/01/2016  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPrograma de Impressao de ROMANEIO DE TRANSPORTE BA          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRUST - BA                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION Print01()

nLinhas:= 0
npag  := 1
cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno

cAliasTop1 := "cqry" 		//GetNextAlias()

cQuery1 := "SELECT F2.F2_DOC, F2.F2_SERIE, F2.F2_CLIENT, F2.F2_LOJENT, F2.F2_EMISSAO, F2.F2_VOLUME1, F2.F2_ESPECI1, F2.F2_TRANSP, F2.F2_MENNOTA, F2.F2_TIPO,"
cQuery1 += " A4.A4_COD, A4.A4_NOME, A4.A4_END, A4.A4_BAIRRO, A4.A4_MUN, A4.A4_DDD, A4.A4_EST, A4.A4_CEP, A4.A4_CGC, A4.A4_INSEST, A4.A4_TEL,"
cQuery1 += " C5.C5_NUM, C5.C5_FILIAL, C5.C5_PESOL, C5.C5_PBRUTO, C5.C5_VOLUME1, C5.C5_ESPECI1, C5.C5_MENNOTA, C5.C5_MENPAD, C5.C5_NOTA, C5.C5_SERIE"
cQuery1 += " FROM SF2010 F2, SA4010 A4, SC5010 C5 "
cQuery1 += " WHERE F2.F2_DOC = '"+(MV_PAR01)+"' AND F2.F2_SERIE = '"+(MV_PAR02)+"' AND"
cQuery1 += " F2.F2_TRANSP = A4.A4_COD AND F2.F2_FILIAL = A4.A4_FILIAL AND"
cQuery1 += " F2.F2_DOC = C5.C5_NOTA AND F2.F2_SERIE = C5.C5_SERIE AND"
cQuery1 += " F2.D_E_L_E_T_ <> '*' AND C5.D_E_L_E_T_ <> '*'"

memowrite("RTRANS.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

cBitMap := "\\192.168.0.130\SMARTCLIENT\LOGO_RUST.BMP"
cBitMapISO := "\\192.168.0.130\SMARTCLIENT\ISO_RESINAR.JPG"

dbSelectArea(cAliasTop1)
DBGOTOP()

cNumNf  := (cALIASTOP1)->F2_DOC
nTotalST := 0

IF (cALIASTOP1)->F2_SERIE <> 'ROM'
	MsgBox("NF SELECIONA ESTม SEM TRANSPORTADORA OU NรO TEM A SษRIE 'ROM'. !","A T E N C A O","ALERT")
ELSE
	while !eof()
		IF  Linha < 300
			//
			// Cabe็alho
			//
			oPrn:StartPage()
			oPrn:SayBitmap(0035,0035,cBitMap,0320,0280)				// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
			oPrn:Say(0135,1900,"Nบ.: " + Transform(MV_PAR01,"@R 999999999"),oFont16N)
			//
			Linha  := 300
			Espaco := 60
			Coluna := 790
			//
			// ROMANEIO DE TRANSPORTE
			//
			oPrn:Say(Linha,Coluna,"ROMANEIO DE TRANSPORTE",oFont16S)
			Linha := Linha + Espaco
			Coluna := 775
			oPrn:Say(Linha,Coluna,oemtoansi("Emissใo: ")+;
			SubStr((cALIASTOP1)->F2_EMISSAO,7,2) +;
			"/" + SubStr((cALIASTOP1)->F2_EMISSAO,5,2) +;
			"/" + SubStr((cALIASTOP1)->F2_EMISSAO,1,4) +;
			oemtoansi("   Pedido Interno: ") + (cALIASTOP1)->C5_NUM,oFont12)
			//Linha := Linha + Espaco
			//
			Linha  := 450
			Espaco := 45
			Coluna := 80
			//
			//oPrn:Box(0030,0220,01420,1000)
			// DADOS DO EMITENTE
			//
			oPrn:Box(Linha-5,070,Linha+325,2300)
			oPrn:Say(Linha,Coluna,"Emitente:",oFont12N)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aEmp[1],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aEmp[2],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aEmp[3],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aEmp[4],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aEmp[5],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aEmp[6],oFont10)
			//
			// Dados da Transportadora
			//
			aAdd(_aTrans, (cALIASTOP1)->A4_NOME)	   	   																	//Nome da Transportadora
			aAdd(_aTrans, "Endere็o: " + rtrim((cALIASTOP1)->A4_END) + " Bairro: " + rtrim((cALIASTOP1)->A4_BAIRRO) )		//Rua
			aAdd(_aTrans, "Cep.: " + Transform((cALIASTOP1)->A4_CEP, "@R 99999-999") + " - " + AllTrim(SA4->A4_MUN) + " - " + (cALIASTOP1)->A4_EST + " - Brasil") //CEP
			aAdd(_aTrans, "Fone: 55 "+(cALIASTOP1)->A4_DDD+" "+(cALIASTOP1)->A4_TEL) 										//DDD+TEL
			aAdd(_aTrans, "CNPJ.: " + Transform((cALIASTOP1)->A4_CGC, "@R 99.999.999/9999-99")) 							//CGC
			aAdd(_aTrans, "I.E.: " + Transform((cALIASTOP1)->A4_INSEST, "@R 999.999.999.999")) 			   					// IE
			aAdd(_aTrans, (cALIASTOP1)->C5_PBRUTO)
			aAdd(_aTrans, (cALIASTOP1)->C5_PESOL)
			aAdd(_aTrans, (cALIASTOP1)->C5_VOLUME1)
			//   
			IF (cALIASTOP1)->F2_TIPO = 'N'  
				//
				DbSelectArea("SA1")      // cliente
				DbSetOrder(1)
				If DBSEEK(XFILIAL("SA1")+(cALIASTOP1)->F2_CLIENT+(cALIASTOP1)->F2_LOJENT)
					//
					aAdd(_aCli, SA1->A1_NOME)	   	   																			//Nome da Empresa
					aAdd(_aCli, "Endere็o: " + rtrim(SA1->A1_END) + " Bairro: " + rtrim(SA1->A1_BAIRRO) )	   					//Rua
					aAdd(_aCli, "Cep.: " + Transform(SA1->A1_CEP, "@R 99999-999") + " - " + AllTrim(SA1->A1_MUN) + " - " + SA1->A1_EST + " - Brasil") //CEP
					aAdd(_aCli, "Fone: 55 "+SA1->A1_DDD1+" "+SA1->A1_TEL1 + " / Fax: " +SA1->A1_FAX1)							//DDD1+TEL1
					aAdd(_aCli, "CNPJ.: " + Transform(SA1->A1_CGC, "@R 99.999.999/9999-99")) 									//CGC
					aAdd(_aCli, "I.E.: " + Transform(SA1->A1_INSCR, "@R 999.999.999.999")) 			   		   					// IE
					//
				Endif
				//
			ELSE
				//
				DbSelectArea("SA2")        // fornecedor
				DbSetOrder(1)
				If DBSEEK(XFILIAL("SA2")+(cALIASTOP1)->F2_CLIENT+(cALIASTOP1)->F2_LOJENT)
					//
					aAdd(_aCli, SA2->A2_NOME)	   	   																			//Nome da Empresa
					aAdd(_aCli, "Endere็o: " + rtrim(SA2->A2_END) + " Bairro: " + rtrim(SA2->A2_BAIRRO) )	   					//Rua
					aAdd(_aCli, "Cep.: " + Transform(SA2->A2_CEP, "@R 99999-999") + " - " + AllTrim(SA2->A2_MUN) + " - " + SA2->A2_EST + " - Brasil") //CEP
					aAdd(_aCli, "Fone: 55 "+SA2->A2_DDD1+" "+SA2->A2_TEL1 + " / Fax: " +SA2->A2_FAX1)							//DDD1+TEL1
					aAdd(_aCli, "CNPJ.: " + Transform(SA2->A2_CGC, "@R 99.999.999/9999-99")) 									//CGC
					aAdd(_aCli, "I.E.: " + Transform(SA2->A2_INSCR, "@R 999.999.999.999")) 			   		   					// IE
					//
				Endif
				//
			ENDIF
			//
			dbSelectArea(cAliasTop1)
			//
			// Dados do Destino
			//
			Linha  := 780
			Coluna := 080
			oPrn:Box(Linha-5,070,Linha+325,2300)
			oPrn:Say(Linha,Coluna,"Destino:",oFont12N)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aCli[1],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aCli[2],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aCli[3],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aCli[4],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aCli[5],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aCli[6],oFont10)
			//
			// Dados da Transportadora
			//
			Linha  := 1110
			Coluna := 080
			oPrn:Box(Linha-5,070,Linha+325,2300)
			oPrn:Say(Linha,Coluna,"Transportador:",oFont12N)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aTrans[1],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aTrans[2],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aTrans[3],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aTrans[4],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aTrans[5],oFont10)
			Linha := Linha + Espaco
			oPrn:Say(Linha,Coluna,_aTrans[6],oFont10)
			//
			// INFORMAวีES COMPLEMENTARES
			//
			DbSelectArea("SM4")   								// MENSAGEM PADRAO
			DbSetOrder(1)  
			If DBSEEK(XFILIAL("SM4")+(cALIASTOP1)->C5_MENPAD)
				//
				aAdd(_aInf, ALLTRIM(SM4->M4_FORMULA))
				//
			ELSE                                                                               
				//
				MsgBox("PEDIDO SEM MENSAGUEM PADRรO, POR FAVOR, CORRIJA !","A T E N C A O","ALERT")
				aAdd(_aInf,".")
				//	
			Endif
			//
			Linha  := 1440
			Coluna := 80
			oPrn:Box(Linha-5,070,Linha+300,2300)
			oPrn:Say(Linha,Coluna,"Informa็๕es Complementares:",oFont12N)
			Linha := Linha + Espaco
			If Linha >= (MaxLinha - 430)
				oPrn:EndPage()
				Linha := 100
			EndIf
			//
			// Imprime campo memo => Mensagem Padrใo mais descri็ใo da formula
			//
			_cObserv  := _aInf[1]                  					// Mensagem Formula
			For _ni := 1 to MlCount(_cObserv,100)
				_cLine := Memoline(_cObserv,100,_ni,,.T.)
				oPrn:Say(Linha,0080,_cLine,oFont10)
				Linha := Linha + 40
			Next _ni
			//
			Linha := Linha + 10
			_cObserv  := ALLTRIM((cALIASTOP1)->C5_MENNOTA)
			For _ni := 1 to MlCount(_cObserv,100) 					 // Mensagem Padrใo
				_cLine := Memoline(_cObserv,100,_ni,,.T.)
				oPrn:Say(Linha,0080,_cLine,oFont10)
				Linha := Linha + 40
			Next _ni
			//
			/*
			oBrush1 := TBrush():New( , CLR_WHITE)
			oPrn:fillRect( { Linha, 070, Linha+125, 2300 }, oBrush1 )
			oBrush1:End()
			*/
			//
			// Itens do romaneio retirado da nf faturada, tabela SD2
			//
			cAliasTop2 := "SD2B" 		//GetNextAlias()
			//
			cQuery2 := "SELECT D2_ITEM, D2_COD, B1_DESC, D2_UM, D2_QUANT, D2_PRCVEN, D2_TOTAL "
			cQuery2 += "FROM SD2010 D2, SB1010 B1 "
			cQuery2 += "WHERE D2_DOC = '"+(MV_PAR01)+"' AND D2_SERIE = '"+(MV_PAR02)+"' AND "
			cQuery2 += " D2_COD = B1_COD AND D2_FILIAL = B1_FILIAL AND "
			cQuery2 += " D2.D_E_L_E_T_ <> '*' AND B1.D_E_L_E_T_ <> '*' "
			
			memowrite("RTRANS1.sql",cQuery2)
			dbUseArea(.T.,"TOPCON2",TcGenQry(,,cQuery2),cAliasTop2,.T.,.T.)
			
			dbSelectArea(cAliasTop2)
			DBGOTOP()
			do while !eof()
				nLinhas := nLinhas + 1
				dbskip()
			enddo
			DBGOTOP()
			//
			linha := 1745
			//
			IF nLinhas <= 23
				oPrn:Box(Linha-5,070,Linha+1230,2300) // limha-> 2975
				lpg:= .T.
			ELSE
				oPrn:Box(Linha-5,070,Linha+1580,2300)  // linha -> 3325
				lpg:= .F.
			ENDIF
			//
			oPrn:Say(Linha,0080,oemtoansi("Item   C๓digo          Produto                                                                   Unid.     Quant.         P.Unit.          Total"),oFont12N)
			Linha := Linha + 40
			oPrn:Say(Linha,1860,oemtoansi("     (R$)         (R$)"),oFont12N)
			//
			Linha := Linha + 55
			nTotalNF := 0
			//
			while !eof()
				//
				IF Linha >= (MaxLinha - 430) .and. lpg = .T.  //maxlinha -> 3400 - 430 = 2970
					oPrn:EndPage()
					Linha := 100
				ELSEIF Linha >= (MaxLinha - 130) .and. lpg = .F.   //maxlinha -> 3400 - 140 = 3260
					Linha := 100
					npag  := npag + 1
					oPrn:EndPage()
				EndIf
				/*
				Preto: CLR_BLACK
				Azul: CLR_BLUE
				Verde: CLR_GREEN
				Ciano: CLR_CYAN
				Vermelho: CLR_RED
				Magenta: CLR_MAGENTA
				Marrom: CLR_BROWN
				Cinza: CLR_GRAY
				Azul Claro: CLR_HBLUE
				Verde Claro: CLR_HGREEN
				Ciano: CLR_HCYAN
				Vermelho Claro: CLR_HRED
				Magenta Claro: CLR_HMAGENTA
				Amarelo: CLR_YELLOW
				Cinza Claro: CLR_HGRAY
				Branco: CLR_WHITE
				//
				oBrush1 := TBrush():New( ,  CLR_WHITE )
				oPrn:fillRect( { Linha, 070, Linha+125, 2300 }, oBrush1 )
				oBrush1:End()
				//
				*/
				//
				IF nPag >= 2 .AND. linha = 100
					//
					//
					// Cabe็alho
					//
					//			oPrn:StartPage()
					oPrn:SayBitmap(0035,0035,cBitMap,0320,0280)				// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
					oPrn:Say(0045,2150,"Pag.-> " + Transform(nPag,"@E 999"),oFont10)              // pagina n.
					oPrn:Say(0135,1900,"Nบ.: " + Transform(MV_PAR01,"@R 999999999"),oFont16N)
					//
					Linha  := 300
					Espaco := 60
					Coluna := 790
					//
					// ROMANEIO DE TRANSPORTE
					//
					oPrn:Say(Linha,Coluna,"ROMANEIO DE TRANSPORTE",oFont16S)
					Linha := Linha + Espaco
					Coluna := 775
					oPrn:Say(Linha,Coluna,oemtoansi("Emissใo: ")+;
					SubStr((cALIASTOP1)->F2_EMISSAO,7,2) +;
					"/" + SubStr((cALIASTOP1)->F2_EMISSAO,5,2) +;
					"/" + SubStr((cALIASTOP1)->F2_EMISSAO,1,4) +;
					oemtoansi("   Pedido Interno: ") + (cALIASTOP1)->C5_NUM,oFont12)
					Linha := 450
			     	oPrn:Box(Linha-5,070,Linha+2525,2300)
					//
					oPrn:Say(Linha,0080,oemtoansi("Item   C๓digo          Produto                                                                   Unid.     Quant.         P.Unit.          Total"),oFont12N)
					Linha := Linha + 40
					oPrn:Say(Linha,1860,oemtoansi("     (R$)         (R$)"),oFont12N)
					//
					Linha := Linha + 55
					//
				ENDIF
				//
				oPrn:Say(Linha,0080,(cALIASTOP2)->D2_ITEM,oFont10)                  	   			// item
				oPrn:Say(Linha,0200,(cALIASTOP2)->D2_COD,oFont10)               		   			// codigo produto
				oPrn:Say(Linha,0465,SUBSTR((cALIASTOP2)->B1_DESC,1,50),oFont10)  					// descr.produto
				oPrn:Say(Linha,1465,(cALIASTOP2)->D2_UM,oFont10)                    				// unid.medida
				oPrn:Say(Linha,1555,Transform((cALIASTOP2)->D2_QUANT,"@E 9,999.99"),oFont10)  		// qtde
				oPrn:Say(Linha,1805,Transform((cALIASTOP2)->D2_PRCVEN,"@E 99,999,999.99"),oFont10)	// preco unitario
				oPrn:Say(Linha,2045,Transform((cALIASTOP2)->D2_TOTAL,"@E 99,999,999.99"),oFont10)	// total item
				//
				nTotalNF := (cALIASTOP2)->D2_TOTAL + nTotalNF
				Linha := Linha + 50
				//
				DBSkip()
			ENDDO
			DbCloseArea(cALIASTOP2)
			Pag ++
		ENDIF
		//
		// Valor total da mercadoria
		//
		linha := 2975
		//
		oPrn:Box(Linha-5,070,Linha+60,2300)
		oPrn:Say(Linha+10,1505,"Total R$ ..............: ",oFont12N)
		oPrn:Say(Linha+10,2045,Transform(nTotalNF,"@E 99,999,999.99"),oFont10)
		//
		Linha := Linha + 85
		//
		oPrn:Say(Linha,350,"Peso Bruto.: ",oFont12N)
		oPrn:Say(Linha,700,Transform(_aTrans[7],"@E 9,999.99"),oFont10)
		oPrn:Say(Linha,900,"Peso Lํquido.: ",oFont12N)
		oPrn:Say(Linha,1250,Transform(_aTrans[8],"@E 9,999.99"),oFont10)
		oPrn:Say(Linha,1400,"Qtd/Volumes.: ",oFont12N)
		oPrn:Say(Linha,1750,Transform(_aTrans[9],"@E 9,999.99"),oFont10)
		//
		Linha := 3200
		oPrn:Say(Linha,500,"Recebido por: ________________________________________  Data: ____/____/____",oFont12N)
		//
		Linha := 0
		//
		dbSelectArea(cAliasTop1)
		dbSkip()
		//
	End
ENDIF
//
DbCloseArea(cALIASTOP1)

DbCloseArea("SA1")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ฟฑฑ
ฑฑณFun็ใo    ณ AjustaSX1    ณAutor ณ  George S Rodrigues  ณ   15/01/2016  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ดฑฑ
ฑฑณDescri็ใo ณ Ajusta perguntas do SX1                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1()

Local aArea := GetArea()

PutSx1(cPerg,"01","N๚mero NF.:"," "," ","mv_ch1","C",09,0,0,"G","naovazio()","","","","mv_par01","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","S้rie.....:"," "," ","mv_ch2","C",03,0,0,"G","naovazio()","","","","mv_par02","","","","","","","","","","","","","","","","","","","","")

RestArea(aArea)

Return
