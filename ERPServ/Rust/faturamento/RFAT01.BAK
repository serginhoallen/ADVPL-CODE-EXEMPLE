#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออหออออออัออออออออออปฑฑ
ฑฑบPrograma  ณ RFAT01   บ Autor ณ					    บ Data ณ 04/05/11 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบAlerado   ณ                                          บ Data ณ          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออสออออออฯออออออออออนฑฑ
ฑฑบDescricao ณ RECIBO DE DESPACHO                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAltera็ใo ณ     														  บฑฑ
ฑฑบ          ณ 							                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROTHEUS10 - RESINAR                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function RFAT01()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
LOCAL oDlg       := NIL
LOCAL cString    := "SF2"
local c_Transp   := ""
PRIVATE titulo 	 := "Recibo Para Despacho"
PRIVATE cQUERY   := ""
PRIVATE cALIASTOP:= ""
PRIVATE nLastKey := 0
PRIVATE cPerg	:= "RFAT01"
PRIVATE nomeProg:= FunName()

AjustaSx1()
If ! Pergunte(cPerg,.T.)
	Return
Endif

wnrel := FunName()

PRIVATE cTitulo := "Recibo Para Despacho"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
Private nLastKey := 0
//Private _aEmp   := {}

DEFINE FONT oFont1 NAME "Times New Roman" SIZE 0,19 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Times New Roman" SIZE 0,11 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Times New Roman" SIZE 0,11 OF oPrn
DEFINE FONT oFont4 NAME "Times New Roman" SIZE 0,11 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Times New Roman" SIZE 0,11 OF oPrn
DEFINE FONT oFont6 NAME "Courier New" BOLD

oFont08	 := TFont():New("Arial",05,05,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",05,05,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",07,07,,.F.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",13,13,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",07,07,,.T.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",09,07,,.F.,,,,.T.,.F.)
oFont12N := TFont():New("Arial",09,07,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",13,13,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Arial",03,03,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",03,03,,.T.,,,,.T.,.F.)

/*
aAdd(_aEmp, "Razใo Social: " + SM0->M0_NOMECOM)//Nome da Empresa
aAdd(_aEmp, "Endere็o:" + SM0->M0_ENDCOB)//Rua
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
oPrn:SetPortrait()//SetPortrait = Retrato //SetLansCape = Paisagem
oPrn:StartPage()
Print01()
oPrn:EndPage()
oPrn:End()

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY "      Recibo Para Despacho           "	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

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

If SM0->M0_CODIGO = "01"      
	cBitMap := "Y:\LOGO_RUST.BMP"

	cQuery1 := " SELECT DISTINCT F2_DOC, F2_SERIE,F2_VALBRUT, F2_PBRUTO,F2_PLIQUI, F2_VOLUME1, F2_EMISSAO, F2_TRANSP, A4_COD, A1_COD, A1_NOME, A1_END, A1_BAIRRO, "
    cQuery1 += " A1_MUN,A1_EST, A4_NOME, A4_END, A4_BAIRRO, A4_MUN, A4_DDD, A4_TEL " 
	cQuery1 += " FROM " +retsqlname("SF2")+ " F2 " 
 	cQuery1 += " INNER JOIN "+retsqlname("SC5")+" C5 ON F2_DOC = C5_NOTA AND F2_SERIE = C5_SERIE " 			//C5_NUM = D2_PEDIDO "
	cQuery1 += " INNER JOIN "+retsqlname("SA1")+" A1 ON C5_CLIENT = A1_COD AND C5_LOJAENT = A1_LOJA "  
    cQuery1 += " INNER JOIN "+retsqlname("SA4")+" A4 ON A4_COD = F2_TRANSP AND A4_FILIAL = F2_FILIAL "
	cQuery1 += " WHERE F2.D_E_L_E_T_ <> '*' AND "
	cQuery1 += " F2_DOC = '"+(MV_PAR01)+ "' AND F2_SERIE = '"+(MV_PAR02)+"'"                      			// GEORGE 26/01/2015

ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "Y:\LOGRESINAR.BMP"
    c_Transp := Posicione("SF2",1,xFilial("SF2")+ MV_PAR01+ MV_PAR02,"F2_TRANSP") 
 //   MSGINFO(C_Transp)
	cQuery1 := " SELECT DISTINCT F2_DOC, F2_SERIE,F2_VALBRUT, F2_PBRUTO,F2_PLIQUI, F2_VOLUME1,F2_EMISSAO,F2_TRANSP, A1_COD, A1_NOME, A1_END, "
	cQuery1 += " A1_BAIRRO, A1_MUN,A1_EST " 
    // GEORGE 08/01/2016 -> VAI ATENDER TAMBษM A NF QUE ESTIVER SEM TRANSPORTADORA.
	IF !EMPTY(c_Transp)
//	    MSGINFO("ESTOU AQUI")
		cQuery1 += ",A4_COD, A4_NOME, A4_END, A4_BAIRRO, A4_MUN, A4_DDD, A4_TEL " 
    ENDIF 
	cQuery1 += " FROM " +retsqlname("SF2") + " F2 "
    cQuery1 += " INNER JOIN SC5020 C5 ON F2_DOC = C5_NOTA AND F2_SERIE = C5_SERIE "                   //C5_NUM = D2_PEDIDO OR C5_NOTA = F2_DOC " / C5_NUM = D2_PEDIDO // george - 29/01/2013
    cQuery1 += " INNER JOIN SA1020 A1 ON C5_CLIENT = A1_COD AND C5_LOJAENT = A1_LOJA "
    // GEORGE 08/01/2016 -> VAI ATENDER TAMBษM A NF QUE ESTIVER SEM TRANSPORTADORA.
    IF !EMPTY(c_Transp) 
//    	MSGINFO("ESTOU SAINDO")
    	cQuery1 += " INNER JOIN SA4020 A4 ON F2_TRANSP = A4_COD "
	ENDIF
	cQuery1 += " WHERE F2.D_E_L_E_T_ <> '*' AND "
	cQuery1 += " F2_DOC = '"+(MV_PAR01)+ "' AND F2_SERIE = '" +(MV_PAR02)+ "'"  
//    MSGINFO(CQUERY1)
ElseIf SM0->M0_CODIGO = "04"
	cBitMap := "Y:\LOGO_ANANSE.BMP"
	cQuery1 := " SELECT F2_DOC, F2_SERIE,F2_VALBRUT, F2_PBRUTO,F2_PLIQUI, F2_VOLUME1, F2_EMISSAO, F2_TRANSP, A1_COD, A1_NOME, A1_END,"
	cQuery1 += " A1_BAIRRO, A1_MUN,A1_EST, A4_COD, A4_NOME, A4_END, A4_BAIRRO, A4_MUN, A4_DDD, A4_TEL" 
	cQuery1 += " FROM " +retsqlname("SF2")+ " F2 " 
    cQuery1 += " INNER JOIN SC5040 C5 ON F2_DOC = C5_NOTA AND F2_SERIE = C5_SERIE"
	cQuery1 += " INNER JOIN SA1040 A1 ON C5_CLIENT = A1_COD AND C5_LOJAENT = A1_LOJA "
	cQuery1 += " INNER JOIN SA4040 A4 ON F2_TRANSP = A4_COD "
	cQuery1 += " WHERE F2.D_E_L_E_T_ <> '*' AND F2_DOC = '"+(MV_PAR01)+ "' AND F2_SERIE = '" +(MV_PAR02)+ "'" 	
ElseIf SM0->M0_CODIGO = "05"                                            // GEORGE -> 23/01/17
	cBitMap := "Y:\LOGO_YAN.BMP"
	cQuery1 := " SELECT F2_DOC, F2_SERIE,F2_VALBRUT, F2_PBRUTO,F2_PLIQUI, F2_VOLUME1, F2_EMISSAO, F2_TRANSP, A1_COD, A1_NOME, A1_END,"
	cQuery1 += " A1_BAIRRO, A1_MUN,A1_EST, A4_COD, A4_NOME, A4_END, A4_BAIRRO, A4_MUN, A4_DDD, A4_TEL" 
	cQuery1 += " FROM " +retsqlname("SF2")+ " F2 " 
    cQuery1 += " INNER JOIN SC5050 C5 ON F2_DOC = C5_NOTA AND F2_SERIE = C5_SERIE"
	cQuery1 += " INNER JOIN SA1050 A1 ON C5_CLIENT = A1_COD AND C5_LOJAENT = A1_LOJA "
	cQuery1 += " INNER JOIN SA4050 A4 ON F2_TRANSP = A4_COD "
	cQuery1 += " WHERE F2.D_E_L_E_T_ <> '*' AND F2_DOC = '"+(MV_PAR01)+ "' AND F2_SERIE = '" +(MV_PAR02)+ "'" 	
EndIf

memowrite("c:\RECIBO_DESPACHO.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)


oPrn:SayBitmap(0800,0300,cBitMap,1800,1500)	// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
//oPrn:SayBitmap(1900,800,cBitMap,1000,1000)


dbSelectArea(cAliasTop1)
DBGOTOP() 
// george 08/01/16
IF (cALIASTOP1)->F2_TRANSP = '  '
    //MsgBox("Nao ha relatorio para exibir, NF sem transportadora!","A T E N C A O","ALERT") 
   MsgBox("Voc๊ estแ emitindo sem a Transportadora!","A T E N C A O","ALERT")
//   RETURN
ENDIF   

//1 Box
//oPrn:Box(0030,0030,0120,2380)
oPrn:Say(0000,0030,replicate("_",105),oFont16N)
oPrn:Say(0150,0900,"RECIBO PARA DESPACHO",oFont1)
oPrn:Say(0250,0050,SM0->M0_NOMECOM,oFont16N)
oPrn:Say(0300,0030,replicate("_",105),oFont16N)

//3 Box
oPrn:Box(0400,0030,0500,0510)
oPrn:Say(0420,0090,"NOTA FISCAL",oFont16N)
oPrn:Say(0450,0030,replicate("_",105),oFont16N)
oPrn:Say(0600,0050,"Nota Fiscal:                 " + (cALIASTOP1)->F2_DOC + "                               Serie:   " + (cALIASTOP1)->F2_SERIE + "              Emissใo NF.:   " + SUBSTR((cALIASTOP1)->F2_EMISSAO,7,2) + "/" + SUBSTR((cALIASTOP1)->F2_EMISSAO,5,2) + "/" + SUBSTR((cALIASTOP1)->F2_EMISSAO,3,2) + "              Valor:   " + Transform((cALIASTOP1)->F2_VALBRUT,"@E 999,999.99"),oFont14N)
oPrn:Say(0700,0050,"Peso Bruto:              " + Transform ((cALIASTOP1)->F2_PBRUTO,"@E 999,999.99"),oFont14N)
oPrn:Say(0800,0050,"Peso Liquido:           " + Transform ((cALIASTOP1)->F2_PLIQUI,"@E 999,999.99"),oFont14N)
oPrn:Say(0900,0050,"Volume:                      " + Transform ((cALIASTOP1)->F2_VOLUME1,"@E 9999"),oFont14N)

oPrn:Box(1100,0030,1200,0510)
oPrn:Say(1120,0060,"CLIENTE ENTREGA",oFont16N)
oPrn:Say(1150,0030,replicate("_",105),oFont16N)

/*  cliente
oPrn:Say(1250,0050,"Codigo:                   " + (cALIASTOP1)->A1_COD,oFont14N)
oPrn:Say(1350,0050,"Cliente:                   " + (cALIASTOP1)->A1_NOME,oFont14N)
oPrn:Say(1450,0050,"Endere็o:               " + (cALIASTOP1)->A1_END,oFont14N)
oPrn:Say(1550,0050,"Bairro:                    " + (cALIASTOP1)->A1_BAIRRO + "                 Cidade:    " + (cALIASTOP1)->A1_MUN + "                        UF:      " + (cALIASTOP1)->A1_EST,oFont14N)
*/

// fornecedor
oPrn:Say(1250,0050,"Codigo:                   " + (cALIASTOP1)->A1_COD,oFont14N)
oPrn:Say(1350,0050,"Cliente:           " + (cALIASTOP1)->A1_NOME,oFont14N)      // Fornecedor -> Cliente
oPrn:Say(1450,0050,"Endere็o:               " + (cALIASTOP1)->A1_END,oFont14N)
oPrn:Say(1550,0050,"Bairro:                    " + (cALIASTOP1)->A1_BAIRRO + "                 Cidade:    " + (cALIASTOP1)->A1_MUN + "                        UF:      " + (cALIASTOP1)->A1_EST,oFont14N)

oPrn:Box(1750,0030,1850,0510)
oPrn:Say(1770,0040,"TRANSPORTADORA",oFont16N)
oPrn:Say(1800,0030,replicate("_",105),oFont16N)   
// george 08/01/16
IF (cALIASTOP1)->F2_TRANSP = '  '
	oPrn:Say(1900,0050,"Transportadora:   " )
	oPrn:Say(2000,0050,"Endere็o:            ") 
ELSE
	oPrn:Say(1900,0050,"Transportadora:   " + (cALIASTOP1)->A4_NOME,oFont14N)
	oPrn:Say(2000,0050,"Endere็o:            " + (cALIASTOP1)->A4_END,oFont14N)
ENDIF

If MV_PAR03 = " " .AND. MV_PAR04 = " " .AND. MV_PAR05 = " "
	oPrn:Say(2100,0050,"Motorista: ______________________________________________________________",oFont14N)
	oPrn:Say(2200,0050,"RG: ______________________  MOPP: _______________________________________  ",oFont14N)
	oPrn:Say(2300,0050,"Placa Veiculo: ___________________",oFont14N)
ElseIf MV_PAR03 <> " "
	oPrn:Say(2100,0050,"Motorista:             " + mv_par03 ,oFont14N)
	oPrn:Say(2200,0050,"RG: " +  mv_par04 + "      MOPP:  " + mv_par05,oFont14N)
	oPrn:Say(2300,0050,"Placa Veiculo:      " + mv_par06 ,oFont14N)
EndIf

oPrn:Box(2400,0400,3000,2000)
oPrn:Say(2450,0500,"Declaro que recebi os documentos relacionados abaixo:",oFont14N)
oPrn:Say(2500,0500,"  -Nota Fiscal acima relacionada",oFont14N)
oPrn:Say(2550,0500,"  -Envelope contendo Ficha(s) de Emerg๊ncia do(s) produtos.",oFont14N)
oPrn:Say(2650,0500,"Declaro ainda:",oFont14N)
oPrn:Say(2700,0500,"  -Estar ciente de que estes documentos devem acompanhar",oFont14N)
oPrn:Say(2750,0500,"  os produtos durante todo o trajeto, at้ o seu destino final.",oFont14N)
oPrn:Say(2800,0500,"  -Estar ciente das condi็๕es estabelecidas pela legisla็ใo vigente",oFont14N)
oPrn:Say(2850,0500,"  sobre o transporte de produtos quํmicos/perigosos, tais como: Kit",oFont14N)
oPrn:Say(2900,0500,"  de emerg๊ncia, curso MOPP do motorista e placas de sinaliza็ใo.",oFont14N)

oPrn:Say(3100,0050,"Emitido em:  " + cDataImpressao + "                                                                _______________________________________",oFont14N)       
oPrn:Say(3150,0050,"                                                                                                                                                  Assinatura",oFont14N)
oPrn:Say(3200,0050,"Retirado em:  ____/____/____",oFont14N)
Return

//Visualizacao e finalizacao do relatorio
oPrint:Setup()
oPrint:Preview()
oPrint:EndPage()
MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ฟฑฑ
ฑฑณFun…o    ณ AjustaSX1    ณAutor ณ  J.Marcelino Correa  ณ    03.06.2005 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-ดฑฑ
ฑฑณDescri…o ณ Ajusta perguntas do SX1                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1()

Local aArea := GetArea()
PutSx1(cPerg,"01","Nota Fiscal:  "," "," ","mv_ch1","C",09,0,0,"G","","","","","mv_par01",""      ,"","","",""         ,"","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"02","S้rie NF:     "," "," ","mv_ch2","C",03,0,0,"G","","","","","mv_par02",""      ,"","","",""         ,"","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"03","Motorista:    "," "," ","mv_ch3","C",30,0,0,"G","","","","","mv_par03",""      ,"","","",""         ,"","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"04","RG:           "," "," ","mv_ch4","C",09,0,0,"G","","","","","mv_par04",""      ,"","","",""         ,"","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"05","MOPP:         "," "," ","mv_ch5","C",15,0,0,"G","","","","","mv_par05",""      ,"","","",""         ,"","","","","","","","","","","",{""},{""},{""})
PutSx1(cPerg,"06","Placa Veiculo:"," "," ","mv_ch6","C",07,0,0,"G","","","","","mv_par06",""      ,"","","",""         ,"","","","","","","","","","","",{""},{""},{""})

RestArea(aArea)

Return

