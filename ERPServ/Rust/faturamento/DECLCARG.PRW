#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"

User Function DECLCARG()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL   oDlg := NIL
LOCAL   cString	:= "SD2"
LOCAL 	cCLIENTE:= ""       // GEORGE 25/07/12
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "DECLCARG"
PRIVATE nomeProg:= FunName()
Private nTotal	:= 0
Private nSubTot	:= 0
PRIVATE cQUERY   := ""
PRIVATE cALIASTOP:= ""
PRIVATE Linha := 0
PRIVATE Espaco := 0
PRIVATE Pag := 1

//AjustaSx1()
If !Pergunte(cPerg,.T.)
	Return
Endif

wnrel := FunName()            //Nome Default do relatorio em Disco

PRIVATE cTitulo := "DECLARAÇÃO DE CARGA"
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

DEFINE FONT oFont1 NAME "Arial" SIZE 0,18 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Arial" SIZE 0,12 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Arial" SIZE 0,12 OF oPrn
DEFINE FONT oFont4 NAME "Arial" SIZE 0,12 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Arial" SIZE 0,12 OF oPrn
DEFINE FONT oFont6 NAME "Arial" BOLD

oFont06	 := TFont():New("Arial",04,04,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Arial",04,04,,.T.,,,,.T.,.F.)
oFont08	 := TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
oFont11  := TFont():New("Arial",09,09,,.F.,,,,.T.,.F.)
oFont12  := TFont():New("Arial",10,08,,.F.,,,,.T.,.F.)
oFont12N := TFont():New("Arial",10,08,,.T.,,,,.T.,.F.)
oFont14	 := TFont():New("Arial",12,12,,.F.,,,,.T.,.F.)
oFont14N := TFont():New("Arial",12,12,,.T.,,,,.T.,.F.)
oFont16	 := TFont():New("Arial",14,14,,.F.,,,,.T.,.F.)
oFont16N := TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)

aAdd(_aEmp, "Razão Social: " + SM0->M0_NOMECOM)//Nome da Empresa
aAdd(_aEmp, "Endereço:" + SM0->M0_ENDCOB)//Rua
aAdd(_aEmp, "Bairro: " + AllTrim(SM0->M0_BAIRCOB))//Bairro
aAdd(_aEmp, "Cidade: " + AllTrim(SM0->M0_CIDCOB))//Cidade
aAdd(_aEmp, "Estado: " + SM0->M0_ESTCOB)//Estado
aAdd(_aEmp, "Cep: " + Transform(SM0->M0_CEPCOB, "@R 99999-999")) //CEP
aAdd(_aEmp, "PABX/FAX: 55 " + SUBSTR(SM0->M0_TEL,4,2)+"-"+SUBSTR(SM0->M0_TEL,7,4)+" "+SUBSTR(SM0->M0_TEL,11,4)+" / 55 "+ SUBSTR(SM0->M0_FAX,4,2)+"-"+SUBSTR(SM0->M0_FAX,7,4)+" "+SUBSTR(SM0->M0_FAX,11,4)) //Telefones   alterei digitos 11-11-2014 Paulo
aAdd(_aEmp, "CNPJ : " + Transform(SM0->M0_CGC, "@R 99.999.999/9999-99")) //CGC
aAdd(_aEmp, "I.E.: " + Transform(SM0->M0_INSC, "@R 999.999.999.999")) // IE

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
@ 030,017 SAY oemtoansi("o Relatório de Declaração de Carga.  ")	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 045,017 SAY "            " 				OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

@ 06,167 BUTTON "&Imprime" 		SIZE 036,012 ACTION oPrn:Print()	OF oDlg PIXEL
@ 28,167 BUTTON "Pre&view" 		SIZE 036,012 ACTION oPrn:Preview() 	OF oDlg PIXEL
@ 49,167 BUTTON "Sai&r"    		SIZE 036,012 ACTION oDlg:End()     	OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED

oPrn:End()

Return

STATIC FUNCTION Print01()
_lCont := .F.   // PRODUTO NÃO CLASSIFICADO
cDia := SubStr(DtoS(dDataBase),7,2)
cMes := SubStr(DtoS(dDataBase),5,2)
cAno := SubStr(DtoS(dDataBase),1,4)
cMesExt := MesExtenso(Month(dDataBase))
cDataImpressao := cDia+" de "+cMesExt+" de "+cAno

cAliasTop1 := "cqry" //GetNextAlias()

cQuery1 := "SELECT DISTINCT D2_COD, D2_DOC, D2_SERIE, D2_ITEM, D2_CLIENTE, D2_LOJA, D2_EMISSAO, F2_CLIENT, F2_LOJENT, B1_DESC "
cQuery1 += "FROM "+retsqlname("SD2")+", "+retsqlname("Sf2")+", "+retsqlname("SB1")+" "
cQuery1 += "WHERE "+retsqlname("SD2")+".D_E_L_E_T_ <> '*' AND "+retsqlname("SF2")+".D_E_L_E_T_ <> '*' AND "+retsqlname("SB1")+".D_E_L_E_T_ <> '*' "
cQuery1 += "AND D2_DOC >= '"+(MV_PAR01)+"' AND D2_DOC <= '" +(MV_PAR02)+ "' AND D2_SERIE = '"+(MV_PAR03)+ "' AND F2_DOC = D2_DOC AND F2_SERIE = D2_SERIE AND "

If SM0->M0_CODIGO = "01"
	cQuery1 += " D2_COD = B1_COD AND  B1_FILIAL = D2_FILIAL "                             //  George 23/08/12        -> AND  B1_FILIAL = D2_FILIAL
ELSE
	cQuery1 += " D2_COD = B1_COD  "                                                       //  George 23/08/12
ENDIF

cQuery1 += "ORDER BY D2_SERIE, D2_DOC, D2_COD"

memowrite("DECLCARGA.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

If SM0->M0_CODIGO = "01"
	cBitMap := "\\SRV-SP04\SMARTCLIENT\LOGO_RUST.BMP"
ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "\\SRV-SP04\SMARTCLIENT\LOGO_RESINAR.BMP"
ElseIf SM0->M0_CODIGO = "04"
	cBitMap := "\\SRV-SP04\SMARTCLIENT\LOGO_ANANSE.BMP"    
ElseIf SM0->M0_CODIGO = "05"
	cBitMap := "\\SRV-SP04\SMARTCLIENT\LOGO_YAN.BMP"	
EndIf

dbSelectArea(cAliasTop1)
DBGOTOP()

cNumNF := (cALIASTOP1)->D2_DOC

while !eof()
	
	IF  Linha < 300 .or. cNumNF <> (cALIASTOP1)->D2_DOC
		
		oPrn:StartPage()
		
		oPrn:SayBitmap(0035,0035,cBitMap,0220,0180)					// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
		
		oPrn:Box(0030,0020,0220,2320)
		oPrn:Say(0100,0900,cTitulo,oFont1)
		Linha  := 250
		Espaco := 35
		oPrn:Say(Linha,0045,"Dados do Emitente:",oFont14N)
		oPrn:Say(Linha,0500,_aEmp[1],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aEmp[2],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aEmp[3],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aEmp[4],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aEmp[5],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aEmp[6],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aEmp[7],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aEmp[8],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aEmp[9],oFont12N)
		
		_aCli := {}
		DbSelectArea("SA1")
		DbSetOrder(1)
		If SM0->M0_CODIGO = "01"
			cCLIENTE:= (cALIASTOP1)->F2_CLIENT+(cALIASTOP1)->F2_LOJENT
		ELSE
			cCLIENTE:=  (cALIASTOP1)->D2_CLIENTE+(cALIASTOP1)->D2_LOJA
		ENDIF
		If DBSEEK(XFILIAL("SA1")+cCLIENTE)
			aAdd(_aCli, "Razão Social: " + SA1->A1_NOME)								//Nome da Empresa
			aAdd(_aCli, "Endereço:" + SA1->A1_END)										//Rua
			aAdd(_aCli, "Bairro: " + AllTrim(SA1->A1_BAIRRO))							//Bairro
			aAdd(_aCli, "Cidade: " + AllTrim(SA1->A1_MUN))								//Cidade
			aAdd(_aCli, "Estado: " + SA1->A1_EST)										//Estado
			aAdd(_aCli, "Cep: " + Transform(SA1->A1_CEP, "@R 99999-999")) 				//CEP
			aAdd(_aCli, "CNPJ : " + Transform(SA1->A1_CGC, "@R 99.999.999/9999-99")) 	//CGC
			aAdd(_aCli, "I.E.: " + Transform(SA1->A1_INSCR, "@R 999.999.999.999")) 		// IE
		Endif
		dbSelectArea(cAliasTop1)
		
		Linha  := 600
		If SM0->M0_CODIGO = "01"
			oPrn:Say(Linha,0045,"Local da  Obra:",oFont14N)     // GEORGE 25/07/12
		ELSE
			oPrn:Say(Linha,0045,"Dados do Cliente:",oFont14N)
		ENDIF
		oPrn:Say(Linha,0500,_aCli[1],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aCli[2],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aCli[3],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aCli[4],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aCli[5],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aCli[6],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aCli[7],oFont12N)
		Linha := Linha + Espaco
		oPrn:Say(Linha,0500,_aCli[8],oFont12N)
		Pag ++
		
		Linha := 1200
		
	ENDIF
	
	oPrn:Say(0950,0045,oemtoansi("Dados da Nota Fiscal:"),oFont14N)
	oPrn:Say(0950,0500,(cALIASTOP1)->D2_DOC,oFont14N)
	If !empty((cALIASTOP1)->D2_SERIE)
		oPrn:Say(0950,0705," - "+(cALIASTOP1)->D2_SERIE,oFont14N)
	Endif
	oPrn:Say(0950,1250,oemtoansi("Emissão:"),oFont14N)
	oPrn:Say(0950,1440,SubStr((cALIASTOP1)->D2_EMISSAO,7,2) + "/" + SubStr((cALIASTOP1)->D2_EMISSAO,5,2) + "/" + SubStr((cALIASTOP1)->D2_EMISSAO,1,4),oFont14N)
	
	oPrn:Say(1070,0045,oemtoansi("Informações dos Produtos:"),oFont14N)
	
	cProd := (cALIASTOP1)->D2_COD
	_aTRB  := {}
	_aTRB := STRUT(cProd)   // checa estrutura do produto
	
	If SM0->M0_CODIGO == "01"     // rust
		
		_aTexto := {}
		_aDesc  := {}
		_aUM    := {}
		_aTipo  := {}
		DbSelectArea("SB1")
		DbSetOrder(1)
		If DBSEEK(XFILIAL("SB1")+(cALIASTOP1)->D2_COD)
			If SB1->B1_TIPO == "PA" .or. SB1->B1_TIPO == "MA".or. SB1->B1_TIPO == "MC"
				aadd(_aTexto,IIF(!EMPTY(SB1->B1_ONU),SB1->B1_ONU+", ","")+;
				IIF(!EMPTY(SB1->B1_XNEMB),SB1->B1_XNEMB+", ","")+;
				IIF(!EMPTY(SB1->B1_XDCLASS),SB1->B1_XDCLASS+", ","")+;
				IIF(!EMPTY(SB1->B1_CLARISC),SB1->B1_CLARISC+", ","")+;
				IIF(!EMPTY(SB1->B1_XGREMB),SB1->B1_XGREMB,""))
				oPrn:Say(Linha,0055,(cALIASTOP1)->D2_COD+" - "+(cALIASTOP1)->B1_DESC,oFont12)
				//oPrn:Say(Linha,0255,(cALIASTOP1)->D2_COD,oFont12)
				//oPrn:Say(Linha,0180,_aDesc[1],oFont12)
				oPrn:Say(Linha,1000,_aTexto[1],oFont12)
				Linha := Linha + 35
			Endif
		Endif
		IF Linha >= 3200
			oPrn:EndPage()
			Linha := 0
		EndIf
		
	Elseif SM0->M0_CODIGO == "02" .OR.  SM0->M0_CODIGO == "04" .OR.  SM0->M0_CODIGO == "05"// resinar OU ANANSE ou Yan
		
		If len(_aTRB) >= 0
			_aTexto := {}
			_aDesc  := {}
			_aUM    := {}
			_aTipo  := {}
			p := 2
			For i:=1 to len(_aTRB)
				DbSelectArea("SB1")
				DbSetOrder(1)
				If DBSEEK(XFILIAL("SB1")+ _aTRB[i,p])   //(cALIASTOP1)->D2_COD)
				 	aadd(_aTipo,SB1->B1_TIPO) 
					p:= 3
					If (SB1->B1_TIPO == "PA")  .and. _aTRB[I,2] = CPROD            // GEORGE 12/02/14      -> .OR. SB1->B1_TIPO == "PI"
						aadd(_aDesc,SB1->B1_DESC)
						aadd(_aUM,SB1->B1_UM)
						aadd(_aTexto,IIF(!EMPTY(SB1->B1_ONU),SB1->B1_ONU+", ","")+;
						IIF(!EMPTY(SB1->B1_XNEMB),SB1->B1_XNEMB+", ","")+;
						IIF(!EMPTY(SB1->B1_XDCLASS),SB1->B1_XDCLASS+", ","")+;
						IIF(!EMPTY(SB1->B1_CLARISC),SB1->B1_CLARISC+", ","")+;
						IIF(!EMPTY(SB1->B1_XGREMB),SB1->B1_XGREMB,""))
					Else
						aadd(_aDesc," ")
						aadd(_aUM," ")
						//	aadd(_aTexto," ")
						aadd(_aTexto,IIF(!EMPTY(SB1->B1_ONU),SB1->B1_ONU+", ","")+;
						IIF(!EMPTY(SB1->B1_XNEMB),SB1->B1_XNEMB+", ","")+;
						IIF(!EMPTY(SB1->B1_XDCLASS),SB1->B1_XDCLASS+", ","")+;
						IIF(!EMPTY(SB1->B1_CLARISC),SB1->B1_CLARISC+", ","")+;
						IIF(!EMPTY(SB1->B1_XGREMB),SB1->B1_XGREMB,""))
						//			   _lCont := .T.
					Endif
				Endif
			Next
			IF len(_aTRB) = 0                 // para mp          11/11/14 George
				DbSelectArea("SB1")
				DbSetOrder(1)
				If DBSEEK(XFILIAL("SB1")+ (cALIASTOP1)->D2_COD)
					aadd(_aTexto,IIF(!EMPTY(SB1->B1_ONU),SB1->B1_ONU+", ","")+;
					IIF(!EMPTY(SB1->B1_XNEMB),SB1->B1_XNEMB+", ","")+;
					IIF(!EMPTY(SB1->B1_XDCLASS),SB1->B1_XDCLASS+", ","")+;
					IIF(!EMPTY(SB1->B1_CLARISC),SB1->B1_CLARISC+", ","")+;
					IIF(!EMPTY(SB1->B1_XGREMB),SB1->B1_XGREMB,""))
				Endif
			endif
		
			oPrn:Say(Linha,0055,(cALIASTOP1)->D2_COD + " - " + (cALIASTOP1)->B1_DESC  ,oFont12N)	//+ "  " + _aTexto[1]
			oPrn:Say(Linha,1000,_aTexto[1],oFont12)

			Linha := Linha + 35
			For i:=1 to len(_aTRB)
				If len(_aTipo) > 0 .and. (_aTipo[i] == "PA" ) .and. _aTRB[I,2] = CPROD         // GEORGE 12/02/14 ->.OR. _aTipo[i]== "PI"
					if i>=2
						oPrn:Say(Linha,0255,_aTRB[i,3],oFont12)
						oPrn:Say(Linha,0480,_aDesc[i],oFont12)
						//oPrn:Say(Linha,1000,_aUM[i],oFont12)
						oPrn:Say(Linha,1000,_aTexto[i],oFont12)
						Linha := Linha + 35
					ENDIF
				Endif
			Next
			IF Linha >= 3200
				oPrn:EndPage()
				Linha := 0
			EndIf
		End
		
	Endif
	
	dbSelectArea(cAliasTop1)
	dbSkip()
	
	IF  cNumNF <> (cALIASTOP1)->D2_DOC
		Linha := Linha + 400
		//		oPrn:Say(Linha,0045,"Data: _____/_____/_________",oFont14N)
		oPrn:Say(Linha,0845,SM0->M0_NOMECOM,oFont14N)
		cNumNF := (cALIASTOP1)->D2_DOC
		Linha := 0
	Endif
	
End

DbCloseArea(cALIASTOP1)

Return

STATIC FUNCTION STRUT(_CPROD)

NESTRU:= 0

AESTRUT := E2YESTRUT(_CPROD,1)

RETURN(AESTRUT)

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

PutSx1(cPerg,"01","De NF-e       " ," "," ","mv_ch1","C",09,0,0,"G","naovazio()","SF2","","","mv_par01","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"02","Ate NF-e      " ," "," ","mv_ch2","C",09,0,0,"G","naovazio()","SF2","","","mv_par02","","","","","","","","","","","","","","","","","","","","")
PutSx1(cPerg,"03","Da Serie ?    " ," "," ","mv_ch3","C",03,0,0,"G","naovazio()","","","","mv_par03","","","","","","","","","","","","","","","","","","","","")        //GEORGE 25/07/12

RestArea(aArea)

Return



Static Function E2YESTRUT(cProduto,nQuant,lOneLevel,lPreEstru)
LOCAL nRegi
LOCAL nQuantItem:=0
LOCAL cCodigo,cComponente,cTrt,cGrOpc,cOpc

DEFAULT lOneLevel := .F.
DEFAULT lPreEstru := .F.

nQuant:=IF(nQuant == NIL,1,nQuant)
nEstru++
If nEstru == 1
	aEstrutura:={}
EndIf
dbSelectArea(If(lPreEstru,"SGG","SG1"))
dbSetOrder(1)
dbSeek(xFilial()+cProduto)
While !Eof() .And. If(lPreEstru,GG_FILIAL+GG_COD,G1_FILIAL+G1_COD) == xFilial()+cProduto
	nRegi:=Recno()
	cCodigo    :=If(lPreEstru,GG_COD,G1_COD)
	cComponente:=If(lPreEstru,GG_COMP,G1_COMP)
	cTrt       :=If(lPreEstru,GG_TRT,G1_TRT)
	cGrOpc     :=If(lPreEstru,GG_GROPC,G1_GROPC)
	cOpc       :=If(lPreEstru,GG_OPC,G1_OPC)
	If cCodigo != cComponente
		nProcura:=aScan(aEstrutura,{|x| x[1] == nEstru .And. x[2] == cCodigo .And. x[3] == cComponente .And. x[5] == cTrt})
		If nProcura  = 0
			nQuantItem:=ExplEstr(nQuant,nil,nil,nil,nil,lPreEstru)
			AADD(aEstrutura,{nEstru,cCodigo,cComponente,nQuantItem,cTrt,cGrOpc,cOpc,Recno()})
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe sub-estrutura                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lOneLevel
			nRecno:=Recno()
			dbSeek(xFilial()+cComponente)
			IF Found()
				cCodigo:=If(lPreEstru,GG_COD,G1_COD)
				E2YESTRUT(cCodigo,nQuantItem,nil,lPreEstru)
				nEstru --
			Else
				dbGoto(nRecno)
				nProcura:=aScan(aEstrutura,{|x| x[1] == nEstru .And. x[2] == cCodigo .And. x[3] == cComponente .And. x[5] == cTrt})
				If nProcura  = 0
					nQuantItem:=ExplEstr(nQuant,nil,nil,nil,nil,lPreEstru)
					AADD(aEstrutura,{nEstru,cCodigo,cComponente,nQuantItem,cTrt,cGrOPc,cOpc,Recno()})
				EndIf
			Endif
		EndIf
	EndIf
	dbGoto(nRegi)
	dbSkip()
Enddo
Return(aEstrutura)
