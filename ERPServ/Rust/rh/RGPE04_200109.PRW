#INCLUDE "RWMAKE.CH"
#include "TbiConn.ch"
#include "TbiCode.ch"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#include "topconn.ch"


User Function RGPE04()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL   oDlg := NIL
LOCAL   cString	:= "SRA"
PRIVATE nLastKey:= 0
PRIVATE cPerg	:= "RGPE04"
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

PRIVATE cTitulo := "ACORDO DE COMPENSAÇÃO DE HORAS DE TRABALHO"
PRIVATE oPrn    := NIL
PRIVATE oFont1  := NIL
PRIVATE oFont2  := NIL
PRIVATE oFont3  := NIL
PRIVATE oFont4  := NIL
PRIVATE oFont5  := NIL
PRIVATE oFont6  := NIL
Private nLastKey := 0
Private _aEmp   := {}

DEFINE FONT oFont1 NAME "Courier New" SIZE 0,20 BOLD  OF oPrn
DEFINE FONT oFont2 NAME "Courier New" SIZE 0,14 BOLD OF oPrn
DEFINE FONT oFont3 NAME "Courier New" SIZE 0,14 OF oPrn
DEFINE FONT oFont4 NAME "Courier New" SIZE 0,14 ITALIC OF oPrn
DEFINE FONT oFont5 NAME "Courier New" SIZE 0,14 OF oPrn
DEFINE FONT oFont6 NAME "Courier New" BOLD

oFont08	 := TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
oFont08N := TFont():New("Courier New",08,08,,.T.,,,,.T.,.F.)
oFont10	 := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
oFont11  := TFont():New("Courier New",11,11,,.F.,,,,.T.,.F.)
oFont14	 := TFont():New("Courier New",14,14,,.F.,,,,.T.,.F.)
oFont16	 := TFont():New("Courier New",16,16,,.F.,,,,.T.,.F.)
oFont10N := TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.)
oFont12  := TFont():New("Courier New",12,10,,.F.,,,,.T.,.F.)
oFont12N := TFont():New("Courier New",12,10,,.T.,,,,.T.,.F.)
oFont16N := TFont():New("Courier New",16,16,,.T.,,,,.T.,.F.)
oFont14N := TFont():New("Courier New",14,14,,.T.,,,,.T.,.F.)
oFont06	 := TFont():New("Courier New",06,06,,.F.,,,,.T.,.F.)
oFont06N := TFont():New("Courier New",06,06,,.T.,,,,.T.,.F.)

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
oPrn:SetPortrait()//SetPortrait = Retrato //SetLansCape = Paisagem
oPrn:SETPAPERSIZE(9)
//oPrn:SETSIZE(21,29.7)
oPrn:StartPage()
Print01()
oPrn:EndPage()
oPrn:End()

DEFINE MSDIALOG oDlg FROM 264,182 TO 441,613 TITLE cTitulo OF oDlg PIXEL
@ 004,010 TO 082,157 LABEL "" OF oDlg PIXEL

@ 015,017 SAY "Esta rotina tem por objetivo imprimir"	OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 030,017 SAY "o Acordo de Compensação de horas"		OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE
@ 045,017 SAY "de trabalho." 				OF oDlg PIXEL Size 150,010 FONT oFont6 COLOR CLR_HBLUE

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

cQuery1 := "SELECT DISTINCT RA_FILIAL,PJ_DIA,  RA_MAT, PJ_ENTRA1, PJ_SAIDA1, PJ_ENTRA2, PJ_SAIDA2,"
cQuery1 += " RA_NOME,RA_NUMCP, RA_SERCP, RA_UFCP, PJ_TPDIA"
cQuery1 += " FROM   " + retsqlname("SRA") +" INNER JOIN " + retsqlname("SPJ") +" ON RA_TNOTRAB = PJ_TURNO AND RA_FILIAL = PJ_FILIAL "
cQuery1 += " WHERE  RA_FILIAL = '"+(MV_PAR01)+"' AND RA_MAT >= '"+(MV_PAR02)+"' AND RA_MAT <='"+(MV_PAR03)+"' AND RA_SITFOLH <> 'D'"
cQuery1 += " ORDER BY RA_NOME,PJ_TPDIA DESC"

memowrite("c:\ACORDO_COMP_HORAS.sql",cQuery1)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery1),cAliasTop1,.T.,.T.)

If SM0->M0_CODIGO = "01"
	cBitMap := "Y:\LOGO_RUST.BMP"
ElseIf SM0->M0_CODIGO = "02"
	cBitMap := "Y:\LOGO_RESINAR.BMP"
EndIf

dbSelectArea(cAliasTop1)
DBGOTOP()

If SM0->M0_CODIGO = "01"
	
	oPrn:StartPage()
	oPrn:SayBitmap(0600,0400,cBitMap,1500,1275)// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
	//1 Box
	oPrn:Box(0100,0020,0220,2320,)
	oPrn:Say(0120,0400,cTitulo,oFont1)
	
	oPrn:Say(0280,0030,"Pelo  presente  acordo  para  compensação de horas de  trabalho, firmado  entre  a  empresa",oFont14N)//Razao
	oPrn:Say(0340,0030,"Rust Engenharia com estabelecimento em " + AllTrim(SM0->M0_CIDCOB)+"/" + AllTrim(SM0->M0_ESTCOB) + ", na " + AllTrim(SM0->M0_ENDCOB)+ " - " + AllTrim(SM0->M0_BAIRCOB)+",",oFont14N)//Razao
	oPrn:Say(0400,0030,"inscrita no CNPJ sob o número " + Transform(SM0->M0_CGC, "@R 99.999.999/9999-99") + " neste ato representado pelo(a) Sr(a) " + AllTrim(MV_PAR04)+"," + AllTrim(MV_PAR05) +" e seu ",oFont14N)//Razao
	oPrn:Say(0460,0030," RG nº empregado(a) " + AllTrim((cALIASTOP1)->RA_NOME) + ", portador(a) da Carteira de Trabalho e Previdência Social",oFont14N)//Razao
	oPrn:Say(0520,0030,"nº/série " + AllTrim((cALIASTOP1)->RA_NUMCP)+"/" + AllTrim((cALIASTOP1)->RA_SERCP) + "/" +  (cALIASTOP1)->RA_UFCP + ", fica convencionado, de acordo com as disposições legais vigentes. Com o seguinte ",oFont14N)
	oPrn:Say(0580,0030,"hórario normal de trabalho semanal.",oFont14N)
	//2 Box
	oPrn:Box(0720,0020,0820,2320)
	oPrn:Box(0720,0020,1600,0500)
	oPrn:Box(0720,0500,1600,1100)
	oPrn:Box(0720,1100,1600,2320)
	
	oPrn:Say(0750,0030,"  DIAS DA SEMANA      HORÁRIO DE TRABALHO       INTERVALO PARA REPOUSO E ALIMENTAÇÃO",oFont14N)
	
	oPrn:Say(1700,0030,"E, por estarem de acordo, as partes contratantes assinam o presente em 2(duas) vias, o qual vigorará por prazo",oFont14N)
	oPrn:Say(1760,0030,"indeterminado.",oFont14N)
	oPrn:Say(2000,0030,AllTrim(SM0->M0_CIDCOB) + ", " + cDataImpressao,oFont14N)
	oPrn:Say(2300,0040,"___________________________________________",oFont14N)
	oPrn:Say(2300,1200,"___________________________________________",oFont14N)
	oPrn:Say(2365,0060,AllTrim((cALIASTOP1)->RA_NOME),oFont14N)
	oPrn:Say(2365,1280,AllTrim(SM0->M0_NOMECOM),oFont14N)
	
	oPrn:Say(2640,0040,"______________________________________",oFont14N)
	oPrn:Say(2640,1200,"______________________________________",oFont14N)
	oPrn:Say(2700,0190,"Testemunha",oFont14N)
	oPrn:Say(2700,1390,"Testemunha",oFont14N)
	
	While !Eof()
		Do Case
			Case (cALIASTOP1)->PJ_DIA == "2"
				oPrn:Say(0880,0100,"Segunda-Feira ",oFont14N)
				oPrn:Say(0880,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás     " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                  "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás     " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "3"
				oPrn:Say(0980,0110," Terça-Feira  ",oFont14N)
				oPrn:Say(0980,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás     " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "4"
				oPrn:Say(1080,0105,"Quarta-Feira  ",oFont14N)
				oPrn:Say(1080,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "5"
				oPrn:Say(1180,0105,"Quinta-Feira  ",oFont14N)
				oPrn:Say(1180,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "6"
				oPrn:Say(1280,0110," Sexta-Feira  ",oFont14N)
				oPrn:Say(1280,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "7"
				oPrn:Say(1380,0100,"    Sábado  ",oFont14N)
				If (cALIASTOP1)->PJ_TPDIA = "C"
					oPrn:Say(1380,0650,"Compensado",oFont14N)
				Else
					oPrn:Say(1380,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				End If
				
			Case (cALIASTOP1)->PJ_DIA == "1"
				oPrn:Say(1480,0110,"   Domingo  ",oFont14N)
				If (cALIASTOP1)->PJ_TPDIA = "D"
					oPrn:Say(1480,0680,"  DSR",oFont14N)
				Else
					oPrn:Say(1480,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				End If
		EndCase
		dbSelectArea(cAliasTop1)
		DBSKIP()
	End Do
	////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	
ElseIf SM0->M0_CODIGO = "02"
	
	oPrn:StartPage()
	oPrn:SayBitmap(0600,0400,cBitMap,1500,1275)// Imprime logo da Empresa: 1- Posicao  2 - Comprimento X Altura
	//1 Box
	oPrn:Box(0100,0020,0220,2320,)
	oPrn:Say(0120,0400,cTitulo,oFont1)
	
	oPrn:Say(0280,0030,"Pelo  presente  acordo  para  compensação  de  horas  de  trabalho,  firmado  entre  a  empresa ",oFont14N,,,,2)//Razao
	If SM0->M0_CODIGO = "01"
		oPrn:Say(0340,0030,"Rust Engenharia com estabelecimento em " + AllTrim(SM0->M0_CIDCOB)+"/" + AllTrim(SM0->M0_ESTCOB) + ", na " + AllTrim(SM0->M0_ENDCOB)+ " - " + AllTrim(SM0->M0_BAIRCOB)+ ", inscrita no CNPJ sob o",oFont14N)//Razao
	ElseIf SM0->M0_CODIGO = "02"
		oPrn:Say(0340,0030,"Resinar Mat. Compostos com estabelecimento em " + AllTrim(SM0->M0_CIDCOB)+"/" + AllTrim(SM0->M0_ESTCOB) + ", na " + AllTrim(SM0->M0_ENDCOB)+ " - " + AllTrim(SM0->M0_BAIRCOB)+ ", inscrita no CNPJ sob o",oFont14N)//Razao
	EndIf
	oPrn:Say(0400,0030,"número " + Transform(SM0->M0_CGC, "@R 99.999.999/9999-99") + " neste ato representado pelo(a) Sr(a) " + AllTrim(MV_PAR04) + ", RG nº " + AllTrim(MV_PAR05) +" e seu ",oFont14N)//Razao
	oPrn:Say(0460,0030,"empregado(a) " + AllTrim((cALIASTOP1)->RA_NOME) + ", portador(a) da Carteira de Trabalho e Previdência Social",oFont14N)//Razao
	oPrn:Say(0520,0030,"nº/série " + AllTrim((cALIASTOP1)->RA_NUMCP)+"/" + AllTrim((cALIASTOP1)->RA_SERCP) + "/" +  (cALIASTOP1)->RA_UFCP + ", fica convencionado, de acordo com as disposições legais vigentes. Com o seguinte ",oFont14N)
	oPrn:Say(0580,0030,"hórario normal de trabalho semanal.",oFont14N)
	//2 Box
	oPrn:Box(0720,0020,0820,2320)
	oPrn:Box(0720,0020,1600,0500)
	oPrn:Box(0720,0500,1600,1100)
	oPrn:Box(0720,1100,1600,2320)
	
	oPrn:Say(0750,0030,"     DIAS DA SEMANA         HORÁRIO DE TRABALHO               INTERVALO PARA REPOUSO E ALIMENTAÇÃO",oFont14N)
	
	oPrn:Say(1700,0030,"E, por estarem de acordo, as partes contratantes assinam o presente em 2(duas) vias, o qual vigorará por prazo",oFont14N)
	oPrn:Say(1760,0030,"indeterminado.",oFont14N)
	oPrn:Say(2000,0030,AllTrim(SM0->M0_CIDCOB) + ", " + cDataImpressao,oFont14N)
	oPrn:Say(2300,0040,"___________________________________________",oFont14N)
	oPrn:Say(2300,1200,"___________________________________________",oFont14N)
	oPrn:Say(2365,0060,AllTrim((cALIASTOP1)->RA_NOME),oFont14N)
	oPrn:Say(2365,1280,AllTrim(SM0->M0_NOMECOM),oFont14N)
	
	oPrn:Say(2640,0040,"______________________________________",oFont14N)
	oPrn:Say(2640,1200,"______________________________________",oFont14N)
	oPrn:Say(2700,0190,"Testemunha",oFont14N)
	oPrn:Say(2700,1390,"Testemunha",oFont14N)
	
	While !Eof()
		Do Case
			Case (cALIASTOP1)->PJ_DIA == "2"
				oPrn:Say(0880,0100,"Segunda-Feira ",oFont14N)
				oPrn:Say(0880,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás     " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                  "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás     " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "3"
				oPrn:Say(0980,0110," Terça-Feira  ",oFont14N)
				oPrn:Say(0980,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás     " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "4"
				oPrn:Say(1080,0105,"Quarta-Feira  ",oFont14N)
				oPrn:Say(1080,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "5"
				oPrn:Say(1180,0105,"Quinta-Feira  ",oFont14N)
				oPrn:Say(1180,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "6"
				oPrn:Say(1280,0110," Sexta-Feira  ",oFont14N)
				oPrn:Say(1280,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "     ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				
			Case (cALIASTOP1)->PJ_DIA == "7"
				oPrn:Say(1380,0100,"    Sábado  ",oFont14N)
				If (cALIASTOP1)->PJ_TPDIA = "C"
					oPrn:Say(1380,0650,"Compensado",oFont14N)
				Else
					oPrn:Say(1380,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				End If
				
			Case (cALIASTOP1)->PJ_DIA == "1"
				oPrn:Say(1480,0110,"   Domingo  ",oFont14N)
				If (cALIASTOP1)->PJ_TPDIA = "D"
					oPrn:Say(1480,0680,"  DSR",oFont14N)
				Else
					oPrn:Say(1480,0600,Transform((cALIASTOP1)->PJ_ENTRA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_SAIDA2, "@R 99.99") + "                                                   "   + Transform((cALIASTOP1)->PJ_SAIDA1, "@R 99.99") + "    ás    " + Transform((cALIASTOP1)->PJ_ENTRA2, "@R 99.99") ,oFont14N)
				End If
		EndCase
		dbSelectArea(cAliasTop1)
		DBSKIP()
	End Do
EndIf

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
PutSx1(cPerg,"01","Filial:         "," "," ","mv_ch1","C",02,0,0,	"G","","   ","","","mv_par01"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{""},{""},{""})
PutSx1(cPerg,"02","Funcionario de: "," "," ","mv_ch2","C",06,0,0,	"G","","   ","","","mv_par02"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{""},{""},{""})
PutSx1(cPerg,"03","Funcionario até:"," "," ","mv_ch3","C",06,0,0,	"G","","   ","","","mv_par03"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{""},{""},{""})
PutSx1(cPerg,"04","Representante:  "," "," ","mv_ch4","C",30,0,0,	"G","","   ","","","mv_par04"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{""},{""},{""})
PutSx1(cPerg,"05","RG:             "," "," ","mv_ch5","C",14,0,0,	"G","","   ","","","mv_par05"," "," "," ","",	" "," "," "," "," "," ", " "," "," "," ",	" "," ",{""},{""},{""})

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


