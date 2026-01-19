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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³  ORCRES  º Autor ³ Cesar Chena        º Data ³ 02/12/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Programa de Impressao de Propostas Comerciais               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Resinar                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ORCRES()

LOCAL   oDlg     := NIL
LOCAL   cString	 := "SCK"
PRIVATE nLastKey := 0
PRIVATE cPerg	 := "ORCRES"
PRIVATE nomeProg := FunName()
Private nTotal	 := 0
Private nSubTot	 := 0
PRIVATE cQUERY   := ""
PRIVATE cALIASTOP:= ""
PRIVATE Linha    := 0
PRIVATE MaxLinha := 3400
PRIVATE Espaco   := 0
PRIVATE Pag      := 1
PRIVATE aExcecao := {0,0,0," "," "," ","N",0,"N"}
//AjustaSx1()
//If !Pergunte(cPerg,.T.)
//	Return
//Endif
MV_PAR01 := SCJ->CJ_NUM
MV_PAR02 := SCJ->CJ_NUM

wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "PROPOSTA COMERCIAL"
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
Private _aTexto := {}

DEFINE FONT oFont1 NAME "Arial" SIZE 0,20 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Arial" SIZE 0,14 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Arial" SIZE 0,14 OF oPrn
DEFINE FONT oFont4 NAME "Arial" SIZE 0,14 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Arial" SIZE 0,14 OF oPrn
DEFINE FONT oFont6 NAME "Arial" SIZE 0,16 BOLD

oFont06	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
oFont08	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",10,10,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",11,11,,.F.,,,,.T.,.F.)
oFont11N := TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",12,12,,.F.,,,,.T.,.F.)
oFont12M := TFont():New("Arial",14,12,,.F.,,,,.T.,.F.)
oFont12N := TFont():New("Arial",12,12,,.T.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont12F := TFont():New("Courier",12,12,,.T.,,,,.T.,.F.)
oFont14F := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
oFont12I := TFont():New("Monotype Corsiva",12,12,,.T.,,,,.T.,.F.)
oFont14I := TFont():New("Monotype Corsiva",14,14,,.T.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",16,16,,.F.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
oFont18N := TFont():New("Arial",18,18,,.T.,,,,.T.,.F.)

aAdd(_aEmp, SM0->M0_NOMECOM) // Nome da Empresa
aAdd(_aEmp, rtrim(SM0->M0_ENDCOB)+" - "+ rtrim(SM0->M0_BAIRCOB)) // Rua e Bairro
aAdd(_aEmp, "CEP " + Transform(SM0->M0_CEPCOB, "@R 99999-999") + " - " + rtrim(SM0->M0_CIDCOB) + " - " + SM0->M0_ESTCOB + " - Brasil") // CEP, Cidade, Estado e Pais
aAdd(_aEmp, "E-mail: vendas@resinar.com.br") // E-mail
aAdd(_aEmp, "Fone: 55-11-2758-7004 / 55-11-2758-7005 / Fax: 55-11-3140-1525") //Telefone e Fax
//aAdd(_aEmp, "Fone: 55 " + SUBSTR(SM0->M0_TEL,3,2)+" "+SUBSTR(SM0->M0_TEL,5,4)+"-"+SUBSTR(SM0->M0_TEL,9,4)+" / Fax: 55 "+ SUBSTR(SM0->M0_FAX,3,2)+" "+SUBSTR(SM0->M0_FAX,5,4)+"-"+SUBSTR(SM0->M0_FAX,9,4)) //Telefone e Fax
//aAdd(_aEmp, "CNPJ : " + Transform(SM0->M0_CGC, "@R 99.999.999/9999-99")) //CGC
//aAdd(_aEmp, "I.E.: " + Transform(SM0->M0_INSC, "@R 999.999.999.999")) // IE

nLastKey  := IIf(LastKey() == 27,27,nLastKey)

If nLastKey == 27
	Return
Endif

oPrn := TMSPrinter():New(cTitulo)
oPrn:Setup()
oPrn:SetPortrait()    // SetPortrait = Retrato //SetLandscape = Paisagem
oPrn:SETPAPERSIZE(9)
oPrn:StartPage()

Print01()

oPrn:EndPage()
oPrn:End()

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY oemtoansi("Proposta Comercial Resinar ")	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 045,017 SAY "            " 				OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

@ 06,167 BUTTON "&Imprime" 		SIZE 036,012 ACTION oPrn:Print()	OF oDlg PIXEL
@ 28,167 BUTTON "Pre&view" 		SIZE 036,012 ACTION oPrn:Preview() 	OF oDlg PIXEL
@ 49,167 BUTTON "Sai&r"    		SIZE 036,012 ACTION oDlg:End()     	OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

oPrn:End()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³  ORCRES  º Autor ³ Cesar Chena        º Data ³ 02/12/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Programa de Impressao de Propostas Comerciais               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FUNCAO DE IMPRESSAO - Resinar                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION Print01()  

Local nPrcLista := 0
Local nValMerc  := 0
Local nPrcLista := 0
Local nDesconto := 0       
Local nTotalST  := 0
Local aImposto  := {}    
Local nI            
Local lDifal 	:= .F.      
Local nDifal	:= 0    

lMVSOLBRUT := GetMV("MV_SOLBRUT")
cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno

cAliasTop1 := "cqry" //GetNextAlias()

cQuery1 := "SELECT CJ.CJ_NUM, CJ.CJ_EMISSAO, CJ.CJ_CLIENTE, CJ.CJ_LOJA, CJ.CJ_PROSPE, CJ.CJ_LOJPRO, CJ.CJ_TPFRETE, CJ.CJ_CONDPAG, CJ.CJ_FRETE, CJ.CJ_VALIDA, CJ.CJ_MOEDA, CK.CK_PRODUTO, CK.CK_ITEM, CK.CK_DESCRI,"
cQuery1 += "CK.CK_UM, CK.CK_QTDVEN, CK.CK_PRCVEN, CK.CK_TIPEMB, CK.CK_VALDESC, "
cQuery1 += "CK.CK_VALOR, CK.CK_TES, CK.CK_PEDCLI, CK.CK_ENTREG, CJ.CJ_VEND, CJ.CJ_ADVCOML, CJ.CJ_TRANSP, CJ.CJ_TABPRC, CJ.CJ_PRAZENT, CJ.CJ_TIPVEND, CK.CK_CLASFIS, CK.CK_PRUNIT "
cQuery1 += "FROM "+retsqlname("SCJ")+" CJ, "+retsqlname("SCK")+" CK "
cQuery1 += " WHERE CJ.D_E_L_E_T_ <> '*' AND CK.D_E_L_E_T_ <> '*' "
cQuery1 += " AND CJ.CJ_FILIAL=CK.CK_FILIAL AND CJ.CJ_NUM=CK.CK_NUM "
cQuery1 += " AND CJ.CJ_NUM >= '"+(MV_PAR01)+"' AND CJ.CJ_NUM <= '" +(MV_PAR02)+ "' "
cQuery1 += " ORDER BY CJ.CJ_FILIAL, CJ.CJ_NUM,CK.CK_ITEM "

memowrite("ORCRES.sql",cQuery1)  

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

If SM0->M0_CODIGO = "01"
	cBitMap := "\\SRV-SP03\SMARTCLIENT\LOGO_RUST.BMP"
ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "\\SRV-SP03\SMARTCLIENT\LOGO_RESINAR.BMP"
EndIf
cBitMapISO := "\\SRV-SP03\SMARTCLIENT\ISO_RESINAR.JPG"

dbSelectArea(cAliasTop1)
DBGOTOP()

cNumOrc  := (cALIASTOP1)->CJ_NUM

while !eof()
	
	IF  Linha < 300

		oPrn:StartPage()
		oPrn:SayBitmap(0035,0035,cBitMap,0320,0280)// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura

		Linha  := 050
		Espaco := 55
		Coluna := 450		
		//oPrn:Box(0030,0220,01420,1000)
		oPrn:Say(Linha,Coluna,_aEmp[1],oFont14N)
		Linha := Linha + Espaco 
		oPrn:Say(Linha,Coluna,_aEmp[2],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,_aEmp[3],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,_aEmp[4],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,_aEmp[5],oFont12N)

		Linha  := 050
		Espaco := 55         
		Coluna := 1650		
		//oPrn:Box(0030,1450,2420,1000)
		oPrn:Say(Linha,Coluna,oemtoansi("Proposta: ")+(cALIASTOP1)->CJ_NUM,oFont16N)
		Linha := Linha + Espaco + 20
		oPrn:Say(Linha,Coluna,oemtoansi("Data: ")+SubStr((cALIASTOP1)->CJ_EMISSAO,7,2) + "/" + SubStr((cALIASTOP1)->CJ_EMISSAO,5,2) + "/" + SubStr((cALIASTOP1)->CJ_EMISSAO,1,4),oFont12)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,oemtoansi("Gerente: ")+POSICIONE("SA3",1,XFILIAL("SA3")+(cALIASTOP1)->CJ_VEND,"A3_NREDUZ"),oFont12)
		Linha := Linha + Espaco
//		oPrn:Say(Linha,Coluna,"Controle Sistema:",oFont12N)

		_aCli := {}

		If EMPTY((cALIASTOP1)->CJ_PROSPE)

			DbSelectArea("SA1")
			DbSetOrder(1)
			If DBSEEK(XFILIAL("SA1")+(cALIASTOP1)->CJ_CLIENTE+(cALIASTOP1)->CJ_LOJA)
				aAdd(_aCli, "Cliente: "+SA1->A1_COD+"/"+SA1->A1_LOJA+" - "+SA1->A1_NOME)//Nome da Empresa
				aAdd(_aCli, "Cidade: "+AllTrim(SA1->A1_MUN))//Cidade
				aAdd(_aCli, "Estado: "+SA1->A1_EST)//Estado
				aAdd(_aCli, "Contato: "+SA1->A1_CONTATO)// Contato
				aAdd(_aCli, "Depto.: "+SA1->A1_DEPTO1) // Depto
				aAdd(_aCli, "Telefone: "+SA1->A1_DDD1+" "+SA1->A1_TEL1)//DDD1+TEL1 
				aAdd(_aCli, "Fax: "+SA1->A1_FAX1)//FAX1 
				aAdd(_aCli, "Celular: "+SA1->A1_DDD1+" "+SA1->A1_CEL1)//DDD1+CEL1
				aAdd(_aCli, "E-mail: "+SA1->A1_EMAIL1)//EMAIL1 
				aAdd(_aCli, "Segmento: "+Tabela("T3",SA1->A1_SATIV1,.F.))//SEGMENTO 
				//	aAdd(_aCli, "Endereço:" + SA1->A1_END)//Rua
				//	aAdd(_aCli, "Bairro: " + AllTrim(SA1->A1_BAIRRO))//Bairro
				//	aAdd(_aCli, "Cep: " + Transform(SA1->A1_CEP, "@R 99999-999")) //CEP
				//	aAdd(_aCli, "CNPJ : " + Transform(SA1->A1_CGC, "@R 99.999.999/9999-99")) //CGC
				//	aAdd(_aCli, "I.E.: " + Transform(SA1->A1_INSCR, "@R 999.999.999.999")) // IE
				cTipocli := SA1->A1_TIPO // tipo do cliente - usado na funcao de calculo dos impostos
				cContrib := SA1->A1_CONTRIB // se cliente contribuinte do icms ou nao
				cGrptrib := SA1->A1_GRPTRIB // grupo de tributacao
    	    Endif
		
		Else
		
			DbSelectArea("SUS")
			DbSetOrder(1)
			If DBSEEK(XFILIAL("SUS")+(cALIASTOP1)->CJ_PROSPE+(cALIASTOP1)->CJ_LOJPRO)
				aAdd(_aCli, "Cliente: "+SUS->US_COD+"/"+SUS->US_LOJA+" - "+SUS->US_NOME)       // Nome da Empresa
				aAdd(_aCli, "Cidade: "+AllTrim(SUS->US_MUN))           // Cidade
				aAdd(_aCli, "Estado: "+SUS->US_EST)                    // Estado
				aAdd(_aCli, "Contato: "+SUS->US_CONTATO)               // Contato
				aAdd(_aCli, "Depto.: "+SUS->US_DEPTO)                // Depto
				aAdd(_aCli, "Telefone: "+SUS->US_DDD+" "+SUS->US_TEL) // DDD+TEL 
				aAdd(_aCli, "Fax: "+SUS->US_FAX)                        // FAX 
				aAdd(_aCli, "Celular: "+SUS->US_DDDCEL+" "+SUS->US_CEL) // CELULAR
				aAdd(_aCli, "E-mail: "+SUS->US_EMAIL)                  // EMAIL 
				aAdd(_aCli, "Segmento: "+Tabela("T3",SUS->US_SATIV,.F.)) // SEGMENTO 
				//	aAdd(_aCli, "Endereço:" + SUS->US_END)//Rua
				//	aAdd(_aCli, "Bairro: " + AllTrim(SUS->US_BAIRRO))//Bairro
				//	aAdd(_aCli, "Cep: " + Transform(SUS->US_CEP, "@R 99999-999")) //CEP
				//	aAdd(_aCli, "CNPJ : " + Transform(SUS->US_CGC, "@R 99.999.999/9999-99")) //CGC
				//	aAdd(_aCli, "I.E.: " + Transform(SUS->US_INSCR, "@R 999.999.999.999")) // IE
				cTipocli := SUS->US_TIPO // tipo do prospect - usado na funcao de calculo dos impostos
				cContrib := SUS->US_CONTRIB // se prospect contribuinte do icms ou nao
				cGrptrib := SUS->US_GRPTRIB // grupo de tributacao 
    	    Endif
		    	    
		Endif	
		
		dbSelectArea(cAliasTop1)

		Linha  := 400
		Coluna := 045		
		//oPrn:Box(0500,0030,1700,1300)
		oPrn:Say(Linha,Coluna,_aCli[1],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,_aCli[2],oFont12N)
		oPrn:Say(Linha,Coluna+1200,_aCli[3],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,_aCli[4],oFont12N)
		oPrn:Say(Linha,Coluna+1200,_aCli[5],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,_aCli[6],oFont12N)
		oPrn:Say(Linha,Coluna+1200,_aCli[7],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,_aCli[8],oFont12N)
		oPrn:Say(Linha,Coluna+1200,_aCli[9],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,Coluna,_aCli[10],oFont12N)

		Pag ++
	
	   	Linha := 800   // <<===== LINHA INICIAL PARA TUDO APOS OS DADOS DO CLIENTE	

	ENDIF    
	
	dbSelectArea("SE4")
	dbSetOrder(1)
	dbSeek(xFilial("SE4")+(cALIASTOP1)->CJ_CONDPAG)

	oPrn:Box(Linha-5,010,Linha+65,2300)
	oPrn:Say(Linha,0045,oemtoansi("Referência: "),oFont12N)
	oPrn:Say(Linha,0300,SCJ->CJ_REFER,oFont12N)

	/*
	_cRefer := MSMM(SCJ->CJ_NUM)    
	For _ni := 1 to MlCount(_cRefer)
		_cLine := Memoline(_cRefer,130,_ni)
		oPrn:Say(Linha,0100,_cLine,oFont12N)
		Linha := Linha + 35 
	Next _ni
    */

	Linha := Linha + 100
	oPrn:Say(Linha,0045,"Seguem abaixo as quantidades e os preços de materiais, conforme vossa solicitação:",oFont12N)

	Linha := Linha + 100

	//oPrn:Box(1800,0050,1950,2000)
	
    oBrush1 := TBrush():New( , CLR_GRAY )
    oPrn:fillRect( { Linha, 010, Linha+130, 2300 }, oBrush1 )
    oBrush1:End()
   
   	oPrn:Say(Linha,0020,oemtoansi("Item  Código          Produto                           Unid.  Quant.    Embalagem                        P.Unit.          Total        IPI           IPI           Total"),oFont10N)
	Linha := Linha + 50
	oPrn:Say(Linha,0055,space(130)+oemtoansi("(R$/un.c/ICMS)      (R$)        (%)          (R$)           (R$)"),oFont10N)
   
    
	DbSelectArea("SCK")

	nIPI   := 0
	nTotal := 0
	nValIPI:= 0
	nTotGer:= 0

	Linha := Linha + 100          
	
	// ------------------------------------ Calculo de ST 28.11.2019 MAC
	MaFisSave()
	MaFisEnd()	

	MaFisIni(Iif(Empty((cALIASTOP1)->CJ_PROSPE),(cALIASTOP1)->CJ_CLIENTE,""),;		// 1-Codigo Cliente/Fornecedor
			 Iif(Empty((cALIASTOP1)->CJ_PROSPE),(cALIASTOP1)->CJ_LOJA,""),;		// 2-Loja do Cliente/Fornecedor
			"C",;							// 3-C:Cliente , F:Fornecedor
			"N",;							// 4-Tipo da NF
			cTipocli,;						// 5-Tipo do Cliente/Fornecedor
			Nil,;
			Nil,;
			Nil,;
			Nil,;
			"MATA461",;
			Nil,;
			Nil,;
			IIF(EMPTY((cALIASTOP1)->CJ_PROSPE),"", (cALIASTOP1)->CJ_PROSPE+(cALIASTOP1)->CJ_LOJPRO)) 	
	
		/*
		MaFisIni(Iif(Empty((cALIASTOP1)->CJ_PROSPE),(cALIASTOP1)->CJ_CLIENTE,(cALIASTOP1)->CJ_PROSPE),;		// 1-Codigo Cliente/Fornecedor
			 Iif(Empty((cALIASTOP1)->CJ_PROSPE),(cALIASTOP1)->CJ_LOJA,(cALIASTOP1)->CJ_LOJPRO),;		// 2-Loja do Cliente/Fornecedor
			"C",;							// 3-C:Cliente , F:Fornecedor
			"N",;							// 4-Tipo da NF
			cTipocli,;						// 5-Tipo do Cliente/Fornecedor
			Nil,;
			Nil,;
			Nil,;
			Nil,;
			"MATA461"),;
			Nil,;
			Nil,;
			IIF(EMPTY((cALIASTOP1)->CJ_PROSPE),"", (cALIASTOP1)->CJ_PROSPE+(cALIASTOP1)->CJ_LOJPRO )) 	
			*/





	// ------------------------------------		
			
	// salva variaveis antes que os registros terminem na impressao dos itens abaixo...
	
	_frete   := iif((cALIASTOP1)->CJ_TPFRETE="F","FOB - Diadema - SP",iif((cALIASTOP1)->CJ_TPFRETE="C","CIF",""))
	_transp  := iif(!empty((cALIASTOP1)->CJ_TRANSP),POSICIONE("SA4",1,XFILIAL("SA4")+(cALIASTOP1)->CJ_TRANSP,"A4_NOME"),iif(_frete="FOB","Informar transportadora",""))
	_tabprc  := (cALIASTOP1)->CJ_TABPRC	
	_prazent := (cALIASTOP1)->CJ_PRAZENT    
	_condpag := (cALIASTOP1)->CJ_CONDPAG
	_valprop := (cALIASTOP1)->CJ_VALIDA
	_codvend := (cALIASTOP1)->CJ_VEND
	_cVisto1 := "\\SRV-SP04\SMARTCLIENT\"+alltrim(_codvend)+".JPG"
	_codadv  := (cALIASTOP1)->CJ_ADVCOML
	_cVisto2 := "\\SRV-SP04\SMARTCLIENT\"+alltrim(_codadv)+".JPG"
	Do case
	case (cALIASTOP1)->CJ_TIPVEND == "U"
		_tipvend := "F"
	case (cALIASTOP1)->CJ_TIPVEND == "R"
		_tipvend := "R"
	case (cALIASTOP1)->CJ_TIPVEND == "I"
		_tipvend := "I"
	Endcase
	
	While cNumOrc = (cALIASTOP1)->CJ_NUM
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Posiciona o arquivo de Produto 		  -- SB1   	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial()+(cALIASTOP1)->CK_PRODUTO)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Posiciona o arquivo de TES  		      -- SF4   	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial()+(cALIASTOP1)->CK_TES)

	    oBrush1 := TBrush():New( , CLR_HGRAY )
	    oPrn:fillRect( { Linha-20, 010, Linha+60, 2300 }, oBrush1 )
	    oBrush1:End()

		oPrn:Say(Linha,0030,(cALIASTOP1)->CK_ITEM,oFont12F)                  // item
		oPrn:Say(Linha,0100,(cALIASTOP1)->CK_PRODUTO,oFont12F)               // codigo produto
		oPrn:Say(Linha,0330,SUBSTR((cALIASTOP1)->CK_DESCRI,1,25),oFont12F)  // descr.produto	    
		
		oPrn:Say(Linha,0780,(cALIASTOP1)->CK_UM,oFont12F)                    //  unid.medida
		
		oPrn:Say(Linha,0790,Transform((cALIASTOP1)->CK_QTDVEN,"@E 99999999.99"),oFont12F)     // qtde
		
//		oPrn:Say(Linha,1000,substr(tabela("ZU",(cALIASTOP1)->CK_UM),18,25),oFont12F)
		If !empty(((cALIASTOP1)->CK_TIPEMB))
			oPrn:Say(Linha,1000,substr(tabela("ZN",(cALIASTOP1)->CK_TIPEMB),1,25),oFont12F)   // embalagem
		Endif	
		oPrn:Say(Linha,1325,Transform((cALIASTOP1)->CK_PRCVEN,"@E 99,999,999.99"),oFont12F)    // preco unitario
		oPrn:Say(Linha,1565,Transform((cALIASTOP1)->CK_VALOR,"@E 99,999,999.99"),oFont12F)     // total item
		If SF4->F4_IPI="S"
			nIPI := POSICIONE("SB1",1,XFILIAL("SB1")+(cALIASTOP1)->CK_PRODUTO,"B1_IPI")
		Else
			nIPI := 0
		Endif
		oPrn:Say(Linha,1805,Transform(nIPI,"@E 99")+"%",oFont12F)           // % ipi
		nValIPI := (cALIASTOP1)->CK_VALOR * ( nIPI / 100 )                                              
		oPrn:Say(Linha,1875,Transform(nValIPI,"@E 999,999.99"),oFont12F)    // valor ipi
		nTotal := (cALIASTOP1)->CK_VALOR + nValIPI
		oPrn:Say(Linha,2065,Transform(nTotal,"@E 99,999,999.99"),oFont12F)  // total geral
		nTotGer := nTotGer + nTotal
		//oPrn:Line(Linha+10,0050,Linha+10,2000)
		Linha := Linha + 50  
		
		// ------------------------------------ Calculo de ST 28.11.2019 MAC     
		nPrcLista := (cALIASTOP1)->CK_PRUNIT
		nValMerc  := (cALIASTOP1)->CK_VALOR   
		If ( nPrcLista == 0 )
			nPrcLista := A410Arred(nValMerc/(cALIASTOP1)->CK_QTDVEN,"CK_PRCVEN")
		EndIf
		nDesconto := A410Arred(nPrcLista*(cALIASTOP1)->CK_QTDVEN,"D2_DESCON")-nValMerc
		nDesconto := IIf(nDesconto==0,(cALIASTOP1)->CK_VALDESC,nDesconto)
		
		MaFisAdd((cALIASTOP1)->CK_PRODUTO,;   	// 1-Codigo do Produto ( Obrigatorio )
			     (cALIASTOP1)->CK_TES,;	   		// 2-Codigo do TES ( Opcional )
				 (cALIASTOP1)->CK_QTDVEN,;  	// 3-Quantidade ( Obrigatorio )
				 nPrcLista,;		  			// 4-Preco Unitario ( Obrigatorio )
				 nDesconto,; 					// 5-Valor do Desconto ( Opcional )
				 "",;	   		   		// 6-Numero da NF Original ( Devolucao/Benef )
				 "",;			   		// 7-Serie da NF Original ( Devolucao/Benef )
				 0,;					// 8-RecNo da NF Original no arq SD1/SD2
				 0,;					// 9-Valor do Frete do Item ( Opcional )
				 0,;					// 10-Valor da Despesa do item ( Opcional )
				 0,;					// 11-Valor do Seguro do item ( Opcional )
				 0,;					// 12-Valor do Frete Autonomo ( Opcional )
				 nValMerc,;				// 13-Valor da Mercadoria ( Obrigatorio )
				 0,;					// 14-Valor da Embalagem ( Opiconal )
				 , , , , , , , , , , , , ,;
				 (cALIASTOP1)->CK_CLASFIS) 		// 28-Classificacao fiscal)
	   
		
		/*
		// Calculo alternativo da ST Substituicao Tributaria ===========================================================================================
		If SB1->B1_PICMRET > 0 .and. (ALLTRIM(SB1->B1_GRTRIB) == "001" .OR. ALLTRIM(SB1->B1_GRTRIB) == "002" .OR. ALLTRIM(SB1->B1_GRTRIB) == "003") .and. cContrib = "1" .and. SF4->F4_SITTRIB = "10"
		    If _tipvend == "F"                                      
   
		            
		    		aExcecao     := U_xExcecFis(SB1->B1_GRTRIB,cGrpTrib)
					nMargemLucro := IF(aExcecao[3]>0,aExcecao[3],SB1->B1_PICMRET)
					nMargemLucro := Round(1 + (nMargemLucro/100),2)             
					nPerIcmDest  := U_xAliqIcms("N","S",_tipvend)
					nPerIcmInt   := Val(Substr(cGrpTrib,2,2))  //0.17  
					nPerInt := nPerIcmInt
		            nPerIcmInt := if (SA1->A1_EST = 'RJ',nPerIcmDest,nPerIcmInt)   
		            nPerIcmDest := if (SA1->A1_EST = 'RJ',nPerInt,nPerIcmDest)
					// MSGSTOP(nMargemLucro)   
					_nValTot := (cALIASTOP1)->CK_VALOR + nValIPI
					_nBase1  := _nValTot  
					_nValor1 := Round((_nBase1*nPerIcmInt)/100,2) // icm interno
					_nBase2  := _nValTot                 
					if SA1->A1_EST = 'RJ'    
					    _nBaseT := _nBase1-_nValor1                                     
						_nValor2 := Round(((_nBaseT*0.80)*nPerIcmDest)/100,2) // icm destino
					Else
						_nValor2 := Round((_nBase2*nPerIcmDest)/100,2) // icm destino
					EndIf 
					_nValts  := _nValTot - Round((_nValTot*nPerIcmDest)/100,2)
					_nSValx := Round(_nValts/(1-nPerIcmInt/100),2)
                    
					//calculo por dentro ST. VENDAS FORA DE SÃO PAULO PARA CONTRIBUINTES DO ICMS E CONSUMIDOR FINAL
					//chamado 0037 Felipe Mendes
					If SA1->A1_EST $ "BA/GO/MG/PA/PE/PR/RS"          
						_nValor3	:= Round (_nSValx*nPerIcmInt/100 - _nValor2,2)	
					Else
						_nValor3	:= Round(ABS(_nValor1-_nValor2),2)
					 EndIf
	  //			IF cGrptrib = 'G20'           //  GEORGE 30/05/12
	  //				nTotalST += _nValor1
	  //			ELSE
 				nTotalST += _nValor3
	  //			ENDIF
				//msgstop(nTotalST)
			Elseif _tipvend == "R"
				aExcecao     := U_xExcecFis(SB1->B1_GRTRIB,cGrpTrib)
				nMargemLucro := IF(aExcecao[3]>0,aExcecao[3],SB1->B1_PICMRET)
				nMargemLucro := (nMargemLucro/100)             
				nPerIcmDest  := U_xAliqIcms("N","S",_tipvend)
				IF aExcecao[4] = '003' .AND. aExcecao[5] = 'R' .AND.  aExcecao[6] = 'SP'         //
					nPerIcmInt   := aExcecao[2]     											// george 07/04/16
				ELSE  
					nPerIcmInt   := Val(Substr(cGrpTrib,2,2))  									//0.17
				ENDIF	
				// MSGSTOP(nMargemLucro)
				_nValTot := (cALIASTOP1)->CK_VALOR + nValIPI
				_nBase1  := (_nValTot - nValIPI)  
				_nValor1 := Round((_nBase1*nPerIcmDest)/100,2) 
				_nBase2  := (_nValTot * nMargemLucro) + _nValTot
				_nValor2 := Round((_nBase2*nPerIcmInt)/100,2) 
				_nValor3 := Round(ABS(_nValor1-_nValor2),2)
				
				nTotalST += _nValor3
				//msgstop(nMargemLucro)
	            
	        Endif
		Endif
		// Fim do calculo alternativo da ST ====================================================================================================================
		*/
		
		IF Linha >= MaxLinha
			oPrn:EndPage()
			Linha := 100
		EndIf
		dbSelectArea(cAliasTop1)		
		DbSkip()
		
	EndDo  
	    
	// ------------------------------------- Calculo ST/Difal  29.11.2019 MAC                                    
	aImposto:= MaFisRet(,"NF_IMPOSTOS2")     
	
	If LEN(aImposto) > 0
	   
	   For nI:= 1 To LEN(aImposto)
	   
	   	  If aImposto[nI,1] == 'ICR' //.OR. aImposto[nI,1] == 'DIF' AJUSTADO POR NELSON BRETAS JUNIOR 09/01/2020  
	   	    nTotalST += aImposto[nI,4] 
		  EndIf     
		  
		  IF(aImposto[nI,1] == 'DIF')  // CRIADO POR NELSON BRETAS JUNIOR 09/01/2020
		  	lDIfal := .T.
		  	nDifal += aImposto[nI,4]
		  ENDIF
		  
	   Next
	     	
	EndIf
	// -----------------------------------	
	// ---------------------------------------  Substituicao Tributaria ou DIFAL
	//If ((nTotalST > 0 ) .AND. !lDifal )  // ajustado por Nelson Bretas Junior 09/01/2020   	
	If ((nTotalST > 0 ) .AND. (nDifal == 0 ) )  // ajustado por Nelson Bretas Junior 09/01/2020
		Linha := Linha + 050
		oPrn:Say(Linha,950,oemtoansi("Total dos Produtos .............:   "),oFont14F)
		oPrn:Say(Linha,1870,"R$ "+Transform(nTotGer,"@E 99,999,999.99"),oFont14F)
		Linha := Linha + 050
		oPrn:Say(Linha,950,oemtoansi("Substituição Tributária:   "),oFont14F)
		oPrn:Say(Linha,1870,"R$ "+Transform(nTotalST,"@E 99,999,999.99"),oFont14F)
		nTotGer := nTotGer + nTotalST
	ElseIF((nTotalST > 0 ) .AND. nDifal > 0 )
		Linha := Linha + 050
		oPrn:Say(Linha,950,oemtoansi("Total dos Produtos .............:   "),oFont14F)
		oPrn:Say(Linha,1870,"R$ "+Transform(nTotGer,"@E 99,999,999.99"),oFont14F)
		Linha := Linha + 050
		oPrn:Say(Linha,950,oemtoansi("Substituição Tributária:   "),oFont14F)
		oPrn:Say(Linha,1870,"R$ "+Transform(nTotalST,"@E 99,999,999.99"),oFont14F)
		nTotGer := nTotGer + nTotalST
	
	// Retirado o valor do Difal conf. Solicitado por email (Danielle) 03.02.2021
	/*	
	ElseIF((nTotalST == 0 ) .AND. nDifal > 0 )
		Linha := Linha + 050
		oPrn:Say(Linha,950,oemtoansi("Total dos Produtos .............:   "),oFont14F)
		oPrn:Say(Linha,1870,"R$ "+Transform(nTotGer,"@E 99,999,999.99"),oFont14F)
		Linha := Linha + 050
		oPrn:Say(Linha,950,oemtoansi("Substituição Tributária:   "),oFont14F)
		oPrn:Say(Linha,1870,"R$ "+Transform(nDifal,"@E 99,999,999.99"),oFont14F)
		nTotGer := nTotGer + nDifal	 
	*/	  		  					   		
	Endif  
	
	Linha := Linha + 050
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	// Total da Proposta
	oPrn:Say(Linha,950,"Total da Proposta ..............:   ",oFont14F)
	oPrn:Say(Linha,1870,"R$ "+Transform(nTotGer,"@E 99,999,999.99"),oFont14F)

	Linha := Linha + 100 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	//oPrn:Box(Linha,0050,Linha+500,2000)
	oPrn:Say(Linha,0055,oemtoansi("Observações: "),oFont12N)
	Linha := Linha + 50 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	//	oPrn:Say(Linha,0045,SCJ->CJ_OBSERV,oFont14)
  	// Imprime campo memo
	_cObserv  := SCJ->CJ_OBSERV     //MSMM(SCJ->CJ_OBSERV,,,,3)    // Observacao
	For _ni := 1 to MlCount(_cObserv,130)
		_cLine := Memoline(_cObserv,130,_ni,,.T.)
		oPrn:Say(Linha,0055,_cLine,oFont10)
		Linha := Linha + 40 
	Next _ni
	Linha := Linha + 40 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Box(Linha-2,008,Linha+72,2302)
    oBrush1 := TBrush():New( , CLR_HGRAY )
    oPrn:fillRect( { Linha, 010, Linha+70, 2300 }, oBrush1 )
    oBrush1:End()

	oPrn:Say(Linha+5,0955,oemtoansi("Condições Comerciais"),oFont14N)

	Linha := Linha + 90 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0055,"Frete: "+_frete,oFont12)
	oPrn:Say(Linha,1150,oemtoansi("Transportadora: ")+_transp,oFont12)

	Linha := Linha + 60
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf

	Do Case
	Case _tabprc="1"
		cImposto := "ICMS 18% incluso nos preços"
	Case _tabprc="2"
		cImposto := "ICMS 12% incluso nos preços"
	Case _tabprc="3"
		cImposto := "ICMS 7% incluso nos preços"
	Case _tabprc="4"
		cImposto := "Exportação"
	Otherwise
		cImposto := ""
	Endcase 
	
	oPrn:Say(Linha,0055,oemtoansi("Impostos: ")+oemtoansi(cImposto),oFont12)
	oPrn:Say(Linha,1150,"Prazo de entrega: "+ALLTRIM(_prazent)+oemtoansi(" dias úteis"),oFont12)
	Linha := Linha + 60 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0055,oemtoansi("Condição de Pagamento: ")+POSICIONE("SE4",1,XFILIAL("SE4")+_condpag,"E4_DESCRI"),oFont12)
	oPrn:Say(Linha,1150,"Validade da Proposta: "+SubStr(_valprop,7,2) + "/" + SubStr(_valprop,5,2) + "/" + SubStr(_valprop,1,4),oFont12)

	IF(nDifal > 0 )
		Linha := Linha + 80
		oPrn:Say(Linha,0050,"* DIFAL incluso no preço, no valor de R$ "+Transform(nDifal,"@E 99,999,999.99"),oFont12)	
	ENDIF
	
	Linha := Linha + 80
	
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	Do case
	Case _tipvend == "F"
		_ctipvend := "Uso e Consumo"
	Case _tipvend == "R"
		_ctipvend := "Revenda"
	Case _tipvend == "I"
		_ctipvend := "Industrialização"
	Endcase
	oPrn:Say(Linha,0055,oemtoansi("Importante: Tipo de aplicação dos produtos: ")+oemtoansi(_ctipvend),oFont12N)

	Linha := Linha + 100 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,oemtoansi("Na confirmação do pedido, indicar o endereço de Faturamento, Entrega e Cobrança."),oFont12N)
  	Linha := Linha + 60 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,oemtoansi("Favor informar o e-mail para remessa do arquivo da NF-e (Nota Fiscal Eletrônica)."),oFont12N)
	Linha := Linha + 60 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,oemtoansi("A transportadora indicada deverá ter licença para transporte de cargas perigosas (tintas e outros)."),oFont12N)
	Linha := Linha + 100 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,oemtoansi("Atenciosamente,"),oFont12)

	Linha := Linha + 55
	If Linha+400 >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	
	// imprime visto do Gerente de Contas
	oPrn:SayBitmap(Linha,0100,_cVisto1,0350,0350) // 1 - Posicao  2 - Comprimento X Altura
	
	// imprime visto da ADV Comercial
	If !empty(_codadv)
		oPrn:SayBitmap(Linha,1100,_cVisto2,0350,0350) // 1 - Posicao  2 - Comprimento X Altura
	Endif

	Linha := Linha + 350
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,POSICIONE("SA3",1,XFILIAL("SA3")+_codvend,"A3_NOME"),oFont12I)
	If !empty(_codadv)
		oPrn:Say(Linha,1100,POSICIONE("SA3",1,XFILIAL("SA3")+_codadv,"A3_NOME"),oFont12I)
	Endif
	
	Linha := Linha + 55 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,"Depto. Comercial",oFont12)
	If !empty(_codadv)
		oPrn:Say(Linha,1100,"Depto. Comercial",oFont12)
	Endif    

	Linha := Linha + 55 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,"E-mail: " + POSICIONE("SA3",1,XFILIAL("SA3")+_codvend,"A3_EMAIL"),oFont12)
	If !empty(_codadv)
		oPrn:Say(Linha,1100,"E-mail: " + POSICIONE("SA3",1,XFILIAL("SA3")+_codadv,"A3_EMAIL"),oFont12)
	Endif
	
	Linha := Linha + 55 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,"Skype: " + POSICIONE("SA3",1,XFILIAL("SA3")+_codvend,"A3_HPAGE"),oFont12)
	If !empty(_codadv)
		oPrn:Say(Linha,1100,"Skype: " + POSICIONE("SA3",1,XFILIAL("SA3")+_codadv,"A3_HPAGE"),oFont12)
	Endif

	Linha := Linha + 55 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	oPrn:Say(Linha,0045,"Fone: " + POSICIONE("SA3",1,XFILIAL("SA3")+_codvend,"A3_TEL"),oFont12)
	If !empty(_codadv)
		oPrn:Say(Linha,1100,"Fone: " + POSICIONE("SA3",1,XFILIAL("SA3")+_codadv,"A3_TEL"),oFont12)
	Endif

	Linha := Linha + 35 
	If Linha >= MaxLinha
		oPrn:EndPage()
		Linha := 100
	EndIf
	
	// Imprime logo ISO
	oPrn:SayBitmap(3150,1750,cBitMapISO,0500,0200)       // 1- Posicao  2 - Comprimento X Altura
	
	dbSelectArea(cAliasTop1)
	dbSkip()

End
		
DbCloseArea(cALIASTOP1)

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

PutSx1(cPerg,"01","De Orcamento  " ," "," ","mv_ch1","C",06,0,0,"G","naovazio()","","","","mv_par01","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","Ate Orcamento " ," "," ","mv_ch2","C",06,0,0,"G","naovazio()","","","","mv_par02","","","","","","","","","","","","","","","","","","","","")
			
RestArea(aArea)
	
Return		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ C730Imp  ³ Autor ³ Eduardo J. Zanardo    ³ Data ³26.12.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C730Imp(lEnd,wnrel,cString,nomeprog,Titulo)

Local aPedCli    := {}
Local aStruSC5   := {}
Local aStruSC6   := {}
Local aC5Rodape  := {}
Local aRelImp    := MaFisRelImp("MT100",{"SCJ","SCK"})
Local aFisGet    := Nil
Local aFisGetSCJ := Nil

Local li         := 100 // Contador de Linhas
Local lImp       := .F. // Indica se algo foi impresso
Local lRodape    := .F.

Local cbCont     := 0   // Numero de Registros Processados
Local cbText     := ""  // Mensagem do Rodape
Local cKey 	     := ""
Local cFilter    := ""
Local cAliasSCJ  := "SCJ"
Local cAliasSCK  := "SCK"
Local cIndex     := CriaTrab(nil,.f.)
Local cQuery     := ""
Local cQryAd     := ""
Local cName      := ""
Local cPedido    := ""
Local cCliEnt	 := ""
Local cNfOri     := Nil
Local cSeriOri   := Nil

Local nItem      := 0
Local nTotQtd    := 0
Local nTotVal    := 0
Local nDesconto  := 0
Local nPesLiq    := 0
Local nSCJ       := 0
Local nSCK       := 0
Local nX         := 0
Local nRecnoSD1  := Nil
Local nG		 := 0
Local nFrete	 := 0
Local nSeguro	 := 0
Local nFretAut	 := 0
Local nDespesa	 := 0
Local nDescCab	 := 0
Local nPDesCab	 := 0
Local nY         := 0
Local nValMerc   := 0
Local nPrcLista  := 0
Local nAcresFin  := 0

Private aItemPed := {}
Private aCabPed	 := {}

FisGetInit(@aFisGet,@aFisGetSCJ)

#IFDEF TOP
	If TcSrvType() <> "AS/400"
		cAliasSCJ:= "C730Imp"
		cAliasSCK:= "C730Imp"
		lQuery    := .T.
		aStruSCJ  := SCJ->(dbStruct())		
		aStruSCK  := SCK->(dbStruct())		
		cQuery := "SELECT SCJ.R_E_C_N_O_ SCJREC,SCK.R_E_C_N_O_ SCKREC,"
		cQuery += "SCJ.CJ_FILIAL,SCJ.CJ_NUM,SCJ.CJ_CLIENTE,SCJ.CJ_LOJA,"
		cQuery += "SCJ.CJ_TRANSP,SCJ.CJ_PBRUTO,SCJ.CJ_PESOL,SCJ.CJ_DESC1,"
		cQuery += "SCJ.CJ_DESC2,SCJ.CJ_DESC3,SCJ.CJ_DESC4,SCJ.CJ_MENNOTA,SCJ.CJ_EMISSAO,"
		cQuery += "SCJ.CJ_CONDPAG,SCJ.CJ_FRETE,SCJ.CJ_DESPESA,SCJ.CJ_FRETAUT,SCJ.CJ_TPFRETE,SCJ.CJ_SEGURO,SCJ.CJ_TABELA,"
		cQuery += "SCJ.CJ_VOLUME1,SCJ.CJ_ESPECI1,SCJ.CJ_MOEDA,SCJ.CJ_REAJUST,SCJ.CJ_BANCO,"
		cQuery += "SCJ.CJ_ACRSFIN,SCJ.CJ_VEND1,SCJ.CJ_VEND2,SCJ.CJ_VEND3,SCJ.CJ_VEND4,SCJ.CJ_VEND5,"
		cQuery += "SCJ.CJ_COMIS1,SCJ.CJ_COMIS2,SCJ.CJ_COMIS3,SCJ.CJ_COMIS4,SCJ.CJ_COMIS5,SCJ.CJ_PDESCAB,SCJ.CJ_DESCONT,CJ_INCISS,"
		If SCJ->(FieldPos("CJ_CLIENT"))>0
			cQuery += "SCJ.CJ_CLIENT,"			
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Esta rotina foi escrita para adicionar no select os campos         ³
		//³usados no filtro do usuario quando houver, a rotina acrecenta      ³
		//³somente os campos que forem adicionados ao filtro testando         ³
		//³se os mesmo já existem no select ou se forem definidos novamente   ³
		//³pelo o usuario no filtro                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If !Empty(aReturn[7])
			For nX := 1 To SCJ->(FCount())
				cName := SCJ->(FieldName(nX))
				If AllTrim( cName ) $ aReturn[7]
					If aStruSCJ[nX,2] <> "M"
						If !cName $ cQuery .And. !cName $ cQryAd
							cQryAd += cName +","
						Endif 	
					EndIf
				EndIf 			       	
			Next nX
		Endif
		For nY := 1 To Len(aFisGet)
			cQryAd += aFisGet[nY][2]+","
		Next nY
		For nY := 1 To Len(aFisGetSCJ)
			cQryAd += aFisGetSCJ[nY][2]+","
		Next nY		
		cQuery += cQryAd
		cQuery += "SCK.CK_FILIAL,SCK.CK_NUM,SCK.CK_PEDCLI,SCK.CK_PRODUTO,SCJ.CJ_PROSPE,SCJ.CJ_LOJPRO,"
		cQuery += "SCK.CK_TES,SCK.CK_CF,SCK.CK_QTDVEN,SCK.CK_PRUNIT,SCK.CK_VALDESC,"
		cQuery += "SCK.CK_VALOR,SCK.CK_ITEM,SCK.CK_DESCRI,SCK.CK_UM, "
		cQuery += "SCK.CK_PRCVEN,SCK.CK_NOTA,SCK.CK_SERIE,SCK.CK_CLI,"
		cQuery += "SCK.CK_LOJA,SCK.CK_ENTREG,SCK.CK_DESCONT,SCK.CK_LOCAL,"
		cQuery += "SCK.CK_QTDEMP,SCK.CK_QTDLIB,SCK.CK_QTDENT,SCK.CK_NFORI,SCK.CK_SERIORI,SCK.CK_ITEMORI, SCK.CK_QTDCLI, SCK.CK_EMBL, SCK.CK_EMBL2, CK_CERTIF " //ROGERIO, INCLUIDO PARA APARECER A EMBALAGEM NO PEDIDO
		cQuery += "FROM "
		cQuery += RetSqlName("SCJ") + " SCJ ,"
		cQuery += RetSqlName("SCK") + " SCK "		
		cQuery += "WHERE "
		cQuery += "SCJ.CJ_FILIAL = '"+xFilial("SCJ")+"' AND "		
		cQuery += "SCJ.CJ_NUM >= '"+mv_par01+"' AND "
		cQuery += "SCJ.CJ_NUM <= '"+mv_par02+"' AND "
		cQuery += "SCJ.D_E_L_E_T_ = ' ' AND "
		cQuery += "SCK.CK_FILIAL = '"+xFilial("SCK")+"' AND "		
		cQuery += "SCK.CK_NUM   = SCJ.CJ_NUM AND "
		cQuery += "SCK.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY SCJ.CJ_NUM"

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSCJ,.T.,.T.)

		For nSCJ := 1 To Len(aStruSCJ)
			If aStruSCJ[nSCJ][2] <> "C" .and.  FieldPos(aStruSCJ[nSCJ][1]) > 0
				TcSetField(cAliasSCJ,aStruSCJ[nSCJ][1],aStruSCJ[nSCJ][2],aStruSCJ[nSCJ][3],aStruSCJ[nSCJ][4])
			EndIf
		Next nSCJ
		For nSCK := 1 To Len(aStruSCK)
			If aStruSCK[nSCK][2] <> "C" .and. FieldPos(aStruSCK[nSCK][1]) > 0
				TcSetField(cAliasSCK,aStruSCK[nSCK][1],aStruSCK[nSCK][2],aStruSCK[nSCK][3],aStruSCK[nSCK][4])
			EndIf
		Next nSCK		    	
	Else
#ENDIF	
	cAliasSCJ := cString
	dbSelectArea(cAliasSCJ)
	cKey := IndexKey()	
	cFilter := dbFilter()
	cFilter += If( Empty( cFilter ),""," .And. " )
	cFilter += 'CJ_FILIAL == "'+xFilial("SCJ")+'" .And. (CJ_NUM >= "'+mv_par01+'" .And. CJ_NUM <= "'+mv_par02+'")'
	IndRegua(cAliasSCJ,cIndex,cKey,,cFilter,STR0006)		//"Selecionando Registros..."
	#IFNDEF TOP
		DbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	SetRegua(RecCount())		// Total de Elementos da regua
	DbGoTop()
	#IFDEF TOP
	Endif
	#ENDIF	

While !((cAliasSCJ)->(Eof())) .and. xFilial("SCJ")==(cAliasSCJ)->CJ_FILIAL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a validacao dos filtros do usuario           	     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasSCJ)
	lFiltro := IIf((!Empty(aReturn[7]).And.!&(aReturn[7])),.F.,.T.)

	If lFiltro

		cCliEnt   := IIf(!Empty((cAliasSCJ)->(FieldGet(FieldPos("CJ_CLIENT")))),(cAliasSCJ)->CJ_CLIENT,(cAliasSCJ)->CJ_CLIENTE)

		aCabPed := {}

		MaFisIni(cCliEnt,;							// 1-Codigo Cliente/Fornecedor
			(cAliasSCJ)->CJ_LOJA,;			// 2-Loja do Cliente/Fornecedor
			"C",;	                         // 3-C:Cliente , F:Fornecedor
			"N",;				// 4-Tipo da NF
			_tipvend,;			// 5-Tipo do Cliente/Fornecedor
			aRelImp,;							// 6-Relacao de Impostos que suportados no arquivo
			,;						   			// 7-Tipo de complemento
			,;									// 8-Permite Incluir Impostos no Rodape .T./.F.
			"SB1",;							// 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
			"MATA461")							// 10-Nome da rotina que esta utilizando a funcao		

		/*
		MaFisIni(cCliEnt,;							// 1-Codigo Cliente/Fornecedor
			(cAliasSCJ)->CJ_LOJA,;			// 2-Loja do Cliente/Fornecedor
			"C",;	                         // 3-C:Cliente , F:Fornecedor
			"N",;				// 4-Tipo da NF
			_tipvend,;			// 5-Tipo do Cliente/Fornecedor
			aRelImp,;							// 6-Relacao de Impostos que suportados no arquivo
			,;						   			// 7-Tipo de complemento
			,;									// 8-Permite Incluir Impostos no Rodape .T./.F.
			"SB1",;							// 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
			"MATA461")							// 10-Nome da rotina que esta utilizando a funcao
			
		*/
		//Na argentina o calculo de impostos depende da serie.
		If cPaisLoc == 'ARG'
			SA1->(DbSetOrder(1))
			SA1->(MsSeek(xFilial()+(cAliasSCJ)->CJ_CLIENTE+(cAliasSCJ)->CJ_LOJA))
			MaFisAlt('NF_SERIENF',LocXTipSer('SA1',MVNOTAFIS))
		Endif

		nFrete		:= (cAliasSCJ)->CJ_FRETE
		nSeguro		:= (cAliasSCJ)->CJ_SEGURO
		nFretAut	:= (cAliasSCJ)->CJ_FRETAUT
		nDespesa	:= (cAliasSCJ)->CJ_DESPESA
		nDescCab	:= (cAliasSCJ)->CJ_DESCONT
		nPDesCab	:= (cAliasSCJ)->CJ_PDESCAB

		aItemPed:= {}
		aCabPed := {	(cAliasSCJ)->CJ_TIPO,;
			(cAliasSCJ)->CJ_CLIENTE,;
			(cAliasSCJ)->CJ_LOJA,;
			(cAliasSCJ)->CJ_TRANSP,;
			(cAliasSCJ)->CJ_CONDPAG,;
			(cAliasSCJ)->CJ_EMISSAO,;
			(cAliasSCJ)->CJ_NUM,;
			(cAliasSCJ)->CJ_VEND1,;
			(cAliasSCJ)->CJ_VEND2,;
			(cAliasSCJ)->CJ_VEND3,;
			(cAliasSCJ)->CJ_VEND4,;
			(cAliasSCJ)->CJ_VEND5,;
			(cAliasSCJ)->CJ_COMIS1,;
			(cAliasSCJ)->CJ_COMIS2,;
			(cAliasSCJ)->CJ_COMIS3,;
			(cAliasSCJ)->CJ_COMIS4,;
			(cAliasSCJ)->CJ_COMIS5,;
			(cAliasSCJ)->CJ_FRETE,;
			(cAliasSCJ)->CJ_TPFRETE,;
			(cAliasSCJ)->CJ_SEGURO,;
			(cAliasSCJ)->CJ_TABELA,;
			(cAliasSCJ)->CJ_VOLUME1,;
			(cAliasSCJ)->CJ_ESPECI1,;
			(cAliasSCJ)->CJ_MOEDA,;
			(cAliasSCJ)->CJ_REAJUST,;
			(cAliasSCJ)->CJ_BANCO,;
			(cAliasSCJ)->CJ_ACRSFIN;
			}
		nTotQtd:=0
		nTotVal:=0
		nPesBru:=0
		nPesLiq:=0
		aPedCli:= {}
		If !lQuery
			dbSelectArea(cAliasSCK)
			dbSetOrder(1)
			dbSeek(xFilial("SCK")+(cAliasSCJ)->CJ_NUM)
		EndIf
		cPedido    := (cAliasSCJ)->CJ_NUM
		aC5Rodape  := {}
		aadd(aC5Rodape,{(cAliasSCJ)->CJ_PBRUTO,(cAliasSCJ)->CJ_PESOL,(cAliasSCJ)->CJ_DESC1,(cAliasSCJ)->CJ_DESC2,;
			(cAliasSCJ)->CJ_DESC3,(cAliasSCJ)->CJ_DESC4,(cAliasSCJ)->CJ_MENNOTA})

		aPedCli := Mtr730Cli(cPedido)

		dbSelectArea(cAliasSCJ)
		For nY := 1 to Len(aFisGetSCJ)
			If !Empty(&(aFisGetSCJ[ny][2]))
				If aFisGetSCJ[ny][1] == "NF_SUFRAMA"
					MaFisAlt(aFisGetSCJ[ny][1],Iif(&(aFisGetSCJ[ny][2]) == "1",.T.,.F.),Len(aItemPed),.T.)		
				Else
					MaFisAlt(aFisGetSCJ[ny][1],&(aFisGetSCJ[ny][2]),Len(aItemPed),.T.)
				Endif	
			EndIf
		Next nY


		While !((cAliasSCK)->(Eof())) .And. xFilial("SCK")==(cAliasSCK)->CK_FILIAL .And.;
				(cAliasSCK)->CK_NUM == cPedido

			cNfOri     := Nil
			cSeriOri   := Nil
			nRecnoSD1  := Nil
			nDesconto  := 0

			If !Empty((cAliasSCK)->CK_NFORI)
				dbSelectArea("SD1")
				dbSetOrder(1)
				dbSeek(xFilial("SCK")+(cAliasSCK)->CK_NFORI+(cAliasSCK)->CK_SERIORI+(cAliasSCK)->CK_CLI+(cAliasSCK)->CK_LOJA+;
					(cAliasSCK)->CK_PRODUTO+(cAliasSCK)->CK_ITEMORI)
				cNfOri     := (cAliasSCK)->CK_NFORI
				cSeriOri   := (cAliasSCK)->CK_SERIORI
				nRecnoSD1  := SD1->(RECNO())
			EndIf

			dbSelectArea(cAliasSCK)

			If lEnd
				@ Prow()+1,001 PSAY STR0007 //"CANCELADO PELO OPERADOR"
				Exit
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o preco de lista                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValMerc  := (cAliasSCK)->CK_VALOR
			nPrcLista := (cAliasSCK)->CK_PRUNIT
			If ( nPrcLista == 0 )
				nPrcLista := NoRound(nValMerc/(cAliasSCK)->CK_QTDVEN,TamSX3("CK_PRCVEN")[2])
			EndIf
			nAcresFin := A410Arred((cAliasSCK)->CK_PRCVEN*(cAliasSCJ)->CJ_ACRSFIN/100,"D2_PRCVEN")
			nValMerc  += A410Arred((cAliasSCK)->CK_QTDVEN*nAcresFin,"D2_TOTAL")		
			nDesconto := a410Arred(nPrcLista*(cAliasSCK)->CK_QTDVEN,"D2_DESCON")-nValMerc
			nDesconto := IIf(nDesconto==0,(cAliasSCK)->CK_VALDESC,nDesconto)
			nDesconto := Max(0,nDesconto)
			nPrcLista += nAcresFin
			If cPaisLoc=="BRA"
				nValMerc  += nDesconto
			EndIf			
						
			MaFisAdd((cAliasSCK)->CK_PRODUTO,; 	  // 1-Codigo do Produto ( Obrigatorio )
				(cAliasSCK)->CK_TES,;			  // 2-Codigo do TES ( Opcional )
				(cAliasSCK)->CK_QTDVEN,;		  // 3-Quantidade ( Obrigatorio )
				nPrcLista,;		  // 4-Preco Unitario ( Obrigatorio )
				nDesconto,;       // 5-Valor do Desconto ( Opcional )
				cNfOri,;		                  // 6-Numero da NF Original ( Devolucao/Benef )
				cSeriOri,;		                  // 7-Serie da NF Original ( Devolucao/Benef )
				nRecnoSD1,;			          // 8-RecNo da NF Original no arq SD1/SD2
				0,;							  // 9-Valor do Frete do Item ( Opcional )
				0,;							  // 10-Valor da Despesa do item ( Opcional )
				0,;            				  // 11-Valor do Seguro do item ( Opcional )
				0,;							  // 12-Valor do Frete Autonomo ( Opcional )
				nValMerc,;// 13-Valor da Mercadoria ( Obrigatorio )
				0,;							  // 14-Valor da Embalagem ( Opiconal )
				0,;		     				  // 15-RecNo do SB1
				0) 							  // 16-RecNo do SF4

			aadd(aItemPed,	{	(cAliasSCK)->CK_ITEM,;
				(cAliasSCK)->CK_PRODUTO,;
				(cAliasSCK)->CK_DESCRI,;
				(cAliasSCK)->CK_TES,;
				(cAliasSCK)->CK_CF,;
				(cAliasSCK)->CK_UM,;
				(cAliasSCK)->CK_QTDVEN,;
				(cAliasSCK)->CK_PRCVEN,;
				(cAliasSCK)->CK_NOTA,;
				(cAliasSCK)->CK_SERIE,;
				(cAliasSCK)->CK_CLI,;
				(cAliasSCK)->CK_LOJA,;
				(cAliasSCK)->CK_VALOR,;
				(cAliasSCK)->CK_ENTREG,;
				(cAliasSCK)->CK_DESCONT,;
				(cAliasSCK)->CK_LOCAL,;
				(cAliasSCK)->CK_QTDEMP,;
				(cAliasSCK)->CK_QTDLIB,;
				(cAliasSCK)->CK_QTDENT,;
				(cAliasSCK)->CK_QTDCLI,;
				(cAliasSCK)->CK_EMBL,;
				(cAliasSCK)->CK_EMBL2,; 
				(cAliasSCK)->CK_CERTIF,; 
				})							
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Forca os valores de impostos que foram informados no SCK.              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(cAliasSCK)
			For nY := 1 to Len(aFisGet)
				If !Empty(&(aFisGet[ny][2]))
					MaFisAlt(aFisGet[ny][1],&(aFisGet[ny][2]),Len(aItemPed))
				EndIf
			Next nY

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calculo do ISS                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF4->(dbSetOrder(1))
			SF4->(MsSeek(xFilial("SF4")+(cAliasSCK)->CK_TES))
			If ( (cAliasSCJ)->CJ_INCISS == "N" .And. (cAliasSCJ)->CJ_TIPO == "N")
				If ( SF4->F4_ISS=="S" )
					nPrcLista := a410Arred(nPrcLista/(1-(MaAliqISS(Len(aItemPed))/100)),"D2_PRCVEN")
					nValMerc  := a410Arred(nValMerc/(1-(MaAliqISS(Len(aItemPed))/100)),"D2_PRCVEN")
					MaFisAlt("IT_PRCUNI",nPrcLista,Len(aItemPed))
					MaFisAlt("IT_VALMERC",nValMerc,Len(aItemPed))
				EndIf
			EndIf	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Altera peso para calcular frete              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->(dbSetOrder(1))
			SB1->(MsSeek(xFilial("SB1")+(cAliasSCK)->CK_PRODUTO))			
			MaFisAlt("IT_PESO",(cAliasSCK)->CK_QTDVEN*SB1->B1_PESO,Len(aItemPed))
			MaFisAlt("IT_PRCUNI",nPrcLista,Len(aItemPed))
			MaFisAlt("IT_VALMERC",nValMerc,Len(aItemPed))
			
			If !lQuery
				dbSelectArea(cAliasSCK)
			EndIf

			(cAliasSCK)->(dbSkip())
		EndDo
		MaFisAlt("NF_FRETE"   ,nFrete)
		MaFisAlt("NF_SEGURO"  ,nSeguro)
		MaFisAlt("NF_AUTONOMO",nFretAut)
		MaFisAlt("NF_DESPESA" ,nDespesa)

		If nDescCab > 0
			MaFisAlt("NF_DESCONTO",Min(MaFisRet(,"NF_VALMERC")-0.01,nDescCab+MaFisRet(,"NF_DESCONTO")))
		EndIf
		If nPDesCab > 0
			MaFisAlt("NF_DESCONTO",A410Arred(MaFisRet(,"NF_VALMERC")*nPDesCab/100,"CK_VALOR")+MaFisRet(,"NF_DESCONTO"))
		EndIf

		nItem := 0
		For nG := 1 To Len(aItemPed)
			nItem += 1
			IF li > 45
				IF lRodape
					ImpRodape(nPesLiq,nTotQtd,nTotVal,@li,nPesBru,aC5Rodape,cAliasSCJ,,cAliasSCK)
				Endif
				li := 0
				lRodape := ImpCabec(@li,aPedCli,cAliasSCJ)
			Endif
			ImpItem(nItem,@nPesLiq,@li,@nTotQtd,@nTotVal,@nPesBru,cAliasSCK,cAliasSCJ)
			li++
		Next

		IF lRodape
			ImpRodape(nPesLiq,nTotQtd,nTotVal,@li,nPesBru,aC5Rodape,cAliasSCJ,.T.,cAliasSCK)
			lRodape:=.F.
		Endif

		MaFisEnd()

		If !lQuery
			IncRegua()
			dbSelectArea(cAliasSCJ)
			dbSkip()
		Endif

	Else
		dbSelectArea(cAliasSCJ)
		dbSkip()
	EndIf

EndDo

If lQuery
	dbSelectArea(cAliasSCJ)
	dbCloseArea()
Endif	

Set Device To Screen
Set Printer To

RetIndex("SCJ")
dbSelectArea("SCJ")
dbClearFilter()

Ferase(cIndex+OrdBagExt())

dbSelectArea("SCK")
dbClearFilter()
dbSetOrder(1)
dbGotop()

If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AliqIcms()³ Autor ³ Juan Jose Pereira     ³ Data ³ 30/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna aliquota de Icms para a Operacao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marcos Simidu³26/11/97³11808A³Considerar Tipo cliente na venda.       ³±±
±±³ Marcelo Pime.³22/12/97³13811A³Ajuste na Aliquota de ICMS,qdo.cliente=F³±± 
±±³ Ben-Hur      ³21/01/98³14128A³Ajuste na Aliquota de ICMS,qdo.cliente=F³±±
±±³ Edson   M.   ³27/01/98³xxxxxx³Acerto do Calculo do ICMS,qdo.cliente=F ³±±
±±³ Marcos Simidu³27/04/98³XXXXXX³Desconsiderar tipo cliente F.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                    

User FUNCTION xAliqIcms(	cTpOper,; 	// Tipo de Operacao
					          cTpNf,;	// Tipo de Nota ('E'ntrada/'S'aida)
					      cTpCliFor,;	// Tipo do Cliente ou Fornecedor
						   cTipoAliq)	// Tipo da Aliquota ("S"olidario/"I"cms)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis 				                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nAliquota    := 0
Local cEstCliFor   := ''
Local cInscr       := ''
Local nMV_ICMPAD   := GetMv('MV_ICMPAD')
Local cGpTrib      := SB1->B1_GRTRIB
Local nPerIcm      := SB1->B1_PICM
Local nMargemLucro := 0
Local aExcecao     := {}
Local cGrpCli  
Local lCalcIss     := .F.

Private cMV_NORTE:=GetMv('MV_NORTE'),cMV_ESTADO:=GetMv('MV_ESTADO')
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca dados do Cliente ou Fornecedor                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cTpNf=='S' .and. !(cTpOper$'DB')) .OR. (cTpNf=='E' .and. (cTpOper$'DB'))
	cEstCliFor	:= IIf(EMPTY(SCJ->CJ_PROSPE),SA1->A1_EST,SUS->US_EST)
	cInscr		:= IIf(EMPTY(SCJ->CJ_PROSPE),SA1->A1_INSCR,"")
	cTpCliFor   := IIf(Empty(cTpCliFor),IIf(EMPTY(SCJ->CJ_PROSPE),SA1->A1_TIPO,SUS->US_TIPO),cTpCliFor)
	cGrpCli		:= IIf(EMPTY(SCJ->CJ_PROSPE),SA1->A1_GRPTRIB,SUS->US_GRPTRIB)    
Else
	cEstCliFor	:= SA2->A2_EST
	cInscr		:= SA2->A2_INSCR
	cTpCliFor   := IIf(Empty(cTpCliFor),SA2->A2_TIPO,cTpCliFor)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo da Margem de Lucro para Icms Retido                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cModulo$'FAT/DIS'
	nMargemLucro:=IIF(SC6->C6_PICMRET==0,SB1->B1_PICMRET,SC6->C6_PICMRET) 
Else
	nMargemLucro:=IIf(cTpNF=='S',SB1->B1_PICMRET,0)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Excessoes Fiscais (Somente no SIGAFAT/SIGALOJA/SIGATMK.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpNf=='S' .and. cModulo $ 'FAT/DIS/LOJ/TMK'
	aExcecao:=U_xExcecFis(cGpTrib,cGrpCli)
	If aExcecao[7]=="S"
		nMargemLucro:=aExcecao[3]
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca da aliquota de ICMS                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .t.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Para Servicos         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!Empty(SB1->B1_CODISS).or. (cModulo$"FAT/DIS" .And. !Empty(SC6->C6_CODISS))) .and. SF4->F4_ISS=='S'
		lCalcIss := .T.
		nAliquota:=If(SB1->B1_ALIQISS>0,SB1->B1_ALIQISS,GetMv("MV_ALIQISS"))
		If (Len(aExcecao) >= 9 .And. !aExcecao[9]=="S") .Or. Len(aExcecao) == 0 //ISS
			Exit
		EndIf
		If aExcecao[7]=="S"
			If cMV_ESTADO==cEstCliFor
				nAliquota:=aExcecao[1]  //Aliq. de ICMS Interna
			Else
				nAliquota:=IIf(aExcecao[8]>0,aExcecao[8],AliqDest(aExcecao,cEstCliFor))  //Aliq. de ICMS Destino
			Endif
		Else
			If cMV_ESTADO<>cEstCliFor
				If ( cTpOper$"DB" )
					nAliquota:=AliqDest(aExcecao,cMV_ESTADO)
				Else
					nAliquota:=AliqDest(aExcecao,cEstCliFor)
				EndIf
			Endif
		Endif
		Exit
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nas Exportacoes,verifica se h  exce‡„o fiscal, se houver, respeita-a, caso³
	//³ contr rio atribui 13% como valor default                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cTpCliFor == "X") .And. (((cTpNF == "S") .And. (cTpOper # "D")) .Or. ((cTpNF == "E") .And. (cTpOper == "D")))
		if len(aExcecao) >=7
			nAliquota := If( aExcecao[7] == "S",aExcecao[1],13) //Aliq. de ICMS Interna
			Exit
		Else
			nAliquota := 13
			Exit
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nas Importacoes       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cTpCliFor == "X") .And. (((cTpNF == "E") .And. (cTpOper # "D")) .Or. ((cTpNF == "S") .And. (cTpOper == "D")))
		nAliquota := If( Empty( nPerICM ),nMV_ICMPAD,nPerICM )
		Exit
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Excessao Fiscal                          ³
	//³ Utilizado pelo SIGAFAT e SIGALOJA.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpNf=="S" .and. cModulo $ "FAT/DIS/LOJ" .and. nMargemLucro>0 .and. cTpCliFor$ "S" .and. cTipoAliq=="S"
		If aExcecao[7]=="S"
			If cMV_ESTADO==cEstCliFor
				nAliquota:=aExcecao[1]  //Aliq. de ICMS Interna
			Else
				nAliquota:=IIf(aExcecao[8]>0,aExcecao[8],AliqDest(aExcecao,cEstCliFor))  //Aliq. de ICMS Destino
			Endif
		Else
			If ( cTpOper$"DB" )
				nAliquota:=AliqDest(aExcecao,cMV_ESTADO)
			Else
				nAliquota:=AliqDest(aExcecao,cEstCliFor)
			EndIf
			If cMV_ESTADO==cEstCliFor.and.nPerIcm>0
				nAliquota:=nPerIcm
			Endif
		Endif
		Exit
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pessoa Fisica         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nota de Saida sem inscr. Estadual ou isento						³
	//³ Nota de Devolucao de Saida e cliente Pessoa Fisica 			³
	//³ Nota de Devolucao de Entrada sem inscr. Estadual ou Isenta ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lCalcIss
		If (cTpNf=='S' .and. (Empty(cInscr).Or."ISENT"$Upper(cInscr))) .or. ;
			(cTpNf=='S' .and. cTpOper=='D'  .and. cTpCliFor =='F') .Or. ;
			(cTpNf=='E' .and. cTpOper=='D'  .and. (Empty(cInscr).Or."ISENT"$Upper(cInscr)))
			If (Empty(cInscr).Or."ISENT"$Upper(cInscr))
				If cTpNF=='S'
					If cModulo == "LOJ"  
						If ( (cTpNf=='S' .and. !(cTpOper$'DB')) .Or. (cTpNf=='E' .and. (cTpOper$'DB')) ) .And. ;
							cMV_ESTADO != cEstCliFor .And. ( !Empty(cInscr) .And. !("ISENT" $ cInscr) )
							If cMV_ESTADO $ cMV_NORTE
								nAliquota:=12
							Else
								nAliquota:=IIf( cEstCliFor $ cMV_NORTE , 7 , 12 )
							Endif
						Else     
							nAliquota:=IIf(nPerIcm>0,nPerIcm,nMV_ICMPAD)
						EndIf
				 	Else
						nAliquota:=IIf(nPerIcm>0,nPerIcm,nMV_ICMPAD)
					EndIf
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Quando for devolucao de vendas a aliquota da entrada deve  ³
					//³ ser igual a aliquota da Sa¡da.                     			³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpNf=='E' .and. cTpOper=='D'
						nAliquota := nMV_ICMPAD
					Else
						nAliquota:=If(nPerIcm>0,nPerIcm,AliqDest(aExcecao,cEstCliFor))
					EndIf
				Endif
			Else
				If cTpNf=='E' .and. cTpOper=='D'
					nAliquota := nMV_ICMPAD
				Else
					nAliquota:=IIf(nPerIcm>0,nPerIcm,nMV_ICMPAD)
				EndIf
			Endif
			If cEstCLiFor == cMV_ESTADO
				If ( Len(aExcecao) >= 1 )
					If ( aExcecao[1] ) != 0
						nAliquota := aExcecao[1]  //Aliq. de ICMS Interna
					EndIf	
				EndIf				
			Else
				If ( Len(aExcecao) >= 2 ).And.!(Empty(cInscr).Or."ISENT"$Upper(cInscr))
					If (aExcecao[2]) != 0
						nAliquota := aExcecao[2] //Aliq. de ICMS Externa
					EndIf	
				Else 
					if Len(aExcecao) >0
						If (aExcecao[1]) != 0
							nAliquota := aExcecao[1]  //Aliq. de ICMS Interna
						EndIf
					endif	
				EndIf				
			EndIf
			Exit
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nas Operacoes         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF cModulo $ "FAT/DIS/LOJ" 
		IF cEstCLiFor == cMV_ESTADO
			If Len(aExcecao) >=1
			IF !Empty(aExcecao[1])
				nAliquota := aExcecao[1]  //Aliq. de ICMS Interna
				Exit
			Endif
			Endif
		Else
			If Len(aExcecao) >= 2
			IF !Empty(aExcecao[2])
				nAliquota := aExcecao[2] //Aliq. de ICMS Externa
				Exit
				Endif
			Endif
		Endif
	Endif
	If cEstCliFor==cMV_ESTADO.or.cTipoAliq=='S'
		nAliquota:=IIf( nPerIcm > 0 , nPerIcm , nMV_ICMPAD )
	Else
		If (cTpNF=='S' .and. !(cTpOper$'DB')) .or.;
			(cTpNF=='E' .and. cTpOper$'DB')
			If cMV_ESTADO $ cMV_NORTE
				nAliquota:=12
			Else
				nAliquota:=IIf( cEstCliFor $ cMV_NORTE , 7 , 12 )
			Endif
		Else
			If cMV_ESTADO $ cMV_NORTE
				nAliquota:=IIf( cEstCliFor $ cMV_NORTE , 12 , 7)
			Else
				nAliquota:=12
			Endif
		Endif	
	Endif
	Exit
End

//msgbox(str(nAliquota))
  
Do Case
Case cEstCliFor $ "SP" 
    IF aExcecao[4] = '003' .AND. aExcecao[5] = 'R' .AND.  aExcecao[6] = 'SP'         //
		nAliquota := aExcecao[1]     // george 07/04/16
	ELSE                             //
		nAliquota := 18
	ENDIF
Case cEstCliFor $ "MG/PR/RJ/RS/SC/" 
	nAliquota := 12
Otherwise
	nAliquota := 7
EndCase

Return (nAliquota)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Funcao                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ExcecFis()³ Autor ³ Marcelo B. Abe        ³ Data ³05/05/1994³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica excecoes de Tributacao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Mata460                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function xExcecFis(cGrupo,cGrpCli,aExcecao)

LOCAL cAlia1:=Alias()
_cTipoCli   := ""
_cUFCli     := ""

aExcecao:=IIf(Empty(aExcecao),{0,0,0," "," "," ","N",0,If(SF7->(FieldPos("F7_ISS"))>0,SF7->F7_ISS,'N')},aExcecao)

// Estrutura do Array aExcecao
//	[01] - Aliq. de ICMS Interna
//	[02] - Aliq. de ICMS Externa
//	[03] - Margem de Lucro Presumida
//	[04] - Grupo de Tributacao
//	[05] - Tipo de Cliente
//	[06] - Estado Destino
//	[07] - "S"
//	[08] - Aliq. de ICMS Destino
//	[09] - Refere-se ao ISS "S/N"

If Empty(cGrupo).or.cGrpCli==NIL
    Return (aExcecao)
Endif	

If Empty(SCJ->CJ_PROSPE)
    _cTipoCli := SA1->A1_TIPO
	_cUFCli   := SA1->A1_EST
Else
    _cTipoCli := SUS->US_TIPO   
	_cUFCli   := SUS->US_EST    
Endif
   
If cGrupo == aExcecao[4] .And. IIf(cModulo="LOJ",_cTipoCli,SC5->C5_TIPOCLI) == aExcecao[5] .And. _cUFCli == aExcecao[6]
    aExcecao[7]:="S"
    Return(aExcecao)
Endif

dbSelectArea("SF7")
dbSeek(cFilial+cGrupo+cGrpCli)
While !Eof() .And. F7_FILIAL+F7_GRTRIB+F7_GRPCLI == cFilial+cGrupo+cGrpCli
    If (_cUFCli == F7_EST .Or. F7_EST == "**") .AND. (if(cModulo="LOJ",_cTipoCli,SC5->C5_TIPOCLI) == F7_TIPOCLI .Or. F7_TIPOCLI == "*")
        aExcecao[1]:=F7_ALIQINT
        aExcecao[2]:=F7_ALIQEXT
        aExcecao[3]:=F7_MARGEM
        aExcecao[4]:=F7_GRTRIB
        aExcecao[5]:=if(cModulo="LOJ",_cTipoCli,SC5->C5_TIPOCLI)
        aExcecao[6]:=_cUFCli
        aExcecao[7]:="S"
        aExcecao[8]:=F7_ALIQDST     
	    aExcecao[9]:=If(FieldPos("F7_ISS")>0,F7_ISS,'N')
        Exit
    Endif
    dbSkip()
End

DbSelectArea(cAlia1)

Return(aExcecao)
