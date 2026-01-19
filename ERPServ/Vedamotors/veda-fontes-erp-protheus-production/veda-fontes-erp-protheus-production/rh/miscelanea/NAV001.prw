#INCLUDE "rwmake.ch"
#include "colors.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NAV001     º Autor ³ MP8 IDE            º Data ³  29/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro do recibo de ferias                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao de Pessoal  - SIGAGPE                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function NAV001

Private cCadastro := "Cadastro de Historicos de Ferias."
Private Lrefresh
Private cString := "SRH"                                              
Private aRotina := { {"Pesquisar","AxPesqui",0,1} ,;
             {"Visualizar","AxVisual",0,2} ,;
             {"Incluir","U_Inclui",0,3} ,;
             {"Excluir","axDeleta",0,5} }
             
mBrowse( 6,1,22,75,"SRH",) //aCampos)


User Function INCLUI()
//AxInclui("SZG",RecNo(),3)
cMsg := ""
cMat := "      "
nSalmes := 0
DataBas := ctod("  /  /  ")
DBASEAT := ctod("  /  /  ")
DFERVEN := 0
DFERIAS := 0
DABONPE := 0
DATAINI := ctod("  /  /  ")
DATAFIM := ctod("  /  /  ")
DTAVISO := ctod("  /  /  ")
DTRECIB := ctod("  /  /  ")
cnome	:= space(40)

//DEFINE MSDIALOG oDlg TITLE OemToAnsi("Historico de Ferias") FROM 01,01 TO 427,700 PIXEL
//@ 004, 005 TO 210, 400 //AQUI DEFINE O TAMANHO DA TELA???
@ 377,300 To 0650,0960 Dialog oDlg Title "HISTORICO DE FERIAS"     //  LINHA,COLUNA
@ 004,004 Say "Matricula "         Size 025,008  COLOR CLR_HBLUE
@ 004,164 Say "Nome   "  Size 024,008
@ 018,004 Say "Salario no Mes   "  Size 044,008  COLOR CLR_HBLUE
@ 018,164 Say "Data Base De  "     Size 044,008  COLOR CLR_HBLUE
@ 031,004 Say "Data Base Até  "    Size 044,008
@ 031,164 Say "Dias Fer. Ven  "    Size 044,008
@ 045,004 Say "Dias de Ferias "    Size 044,008  COLOR CLR_HBLUE
@ 045,164 Say "Dias Abo.Pec.  "    Size 044,008
@ 059,004 Say "Inic. Ferias   "    Size 044,008  COLOR CLR_HBLUE
@ 059,164 Say "Fim  Ferias    "    Size 044,008
@ 073,004 Say "Dt.Av.Ferias   "    Size 044,008
@ 073,164 Say "Dt.Rec.Ferias  "    Size 044,008
//// GET
@ 004,051 Get cMat Picture "@! 999999" F3 "SRA" VALID ValidNome( cMat , @cNome ) Size 016,010
//@ 052 , 085.2 MSGET oTipRes VAR cTipRes   						SIZE 050,10 OF oDlg PIXEL PICTURE "99"  F3 cF3Res VALID ValidNome( cTipRes , @cDescRes , SubStr( cF3Res , -2 ) )
@ 018,051 Get nSalMes Picture "999,999,999.99"   Size 086,010
@ 018,210 Get DataBas     VALID ValidDaBs ( DataBas, @DbaseAt)         Size 066,010 
@ 031,051 Get Dbaseat              Size 066,010
@ 031,210 Get Dferven Picture "99.9"    Size 046,010
@ 045,051 Get DFerias Picture "99.9"	Size 046,010
@ 045,210 Get DAbonPe Picture "99.9"	Size 046,010
@ 059,051 Get DataIni	VALID ValidFim (DFerias, DataIni, @Datafim)   Size 066,010
@ 059,210 Get DataFim			   Size 066,010
@ 073,051 Get DtAviso			   Size 066,010
@ 073,210 Get DtRecib			   Size 066,010
@ 100,185 Button "_Cancelar"       Size 036,016 Action Sair()    
@ 100,090 Button "_Incluir"        Size 036,016  Action Incluir() 
Activate Dialog oDlg CENTERED
Return                                                        

Static Function Incluir()
dbselectArea("SRH")           
dbSetOrder(1)
IF !DBSEEK(XFILIAL("SRH")+cMat+dtos(Databas)+dtos(DataIni))
  
		recLock("SRH",.T.)
	SRH->RH_FILIAL	:= XFILIAL("SRH")
	SRH->RH_MAT		:= cMat	
	SRH->RH_SALMES	:= nSalMes
	SRH->RH_SALDIA  := nsalMes / 30
	SRH->RH_SALHRS	:= nSalMes / 220
	SRH->RH_DATABAS := DataBas
	SRH->RH_DBASEAT	:= DbaseAt
	SRH->RH_DFERVEN	:= DferVen
	SRH->RH_DFERIAS := DFerias
	SRH->RH_DABONPE := DAbonPe
	SRH->RH_DATAINI	:= DataIni
	SRH->RH_DATAFIM := DataFim
	SRH->RH_DTAVISO	:= DtAviso
	SRH->RH_DTRECIB := DtRecib
	msunlock("SRH")
ENDIF	
cMsg := ""
cMat := "      "
nSalmes := 0
DataBas := ctod("  /  /  ")
DBASEAT := ctod("  /  /  ")
DFERVEN := 0
DFERIAS := 0
DABONPE := 0
DATAINI := ctod("  /  /  ")
DATAFIM := ctod("  /  /  ")
DTAVISO := ctod("  /  /  ")
DTRECIB := ctod("  /  /  ")
cnome	:= space(40)
return

Static Function Sair()
close(oDlg)
return



/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³ValidTipRes³ Autor ³ Marinaldo de Jesus   ³ Data ³04/03/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Valida o Tipo de Rescisao Digitada               			³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ValidTipRes( cTipRes , @cDescRes , cF3Res )					³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cTipRes -> Codigo do Tipo de Rescisao						³
³          ³cDescRes-> <@> Descricao do Tipo de Rescisao Passado		³
³          ³cF3Res  -> Chave Para consulta no SRX               		³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Retorno   ³lRet														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³GPEM040   												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ValidNome( cMat , cnome )

Local lRet		:= .T.
Local nSpace	:= 30

dbSelectArea("SRA")
dbSetorder(1)
dbseek(XFILIAL("SRA")+cMat)
@ 004,210 say "                                            "
cNome := SRA->RA_NOME     
@ 004,210 say ""+cNome   COLOR CLR_RED
Return( lRet )


Static Function ValidDaBs ( DataBas, DbaseAt)         

Local lRet		:= .T.
dBaseAt := ctod("  /  /  ")
@ 031,051 Get Dbaseat              Size 066,010
dBaseAt := DataBas + 364
@ 031,051 Get Dbaseat              Size 066,010
Return( lRet )


Static Function ValidFim (DFerias, DataIni, Datafim)

Local lRet		:= .T.
DataFim := ctod("  /  /  ")
DtAviso := ctod("  /  /  ")
DtRecib := ctod("  /  /  ")
@ 059,210 Get DataFim			   Size 066,010
@ 073,051 Get DtAviso			   Size 066,010
@ 073,210 Get DtRecib			   Size 066,010
DataFim := DataIni + Dferias -1
DtAviso := DataIni - 30
DtRecib := DataIni - 02
@ 059,210 Get DataFim			   Size 066,010
@ 073,051 Get DtAviso			   Size 066,010
@ 073,210 Get DtRecib			   Size 066,010

Return( lRet )

