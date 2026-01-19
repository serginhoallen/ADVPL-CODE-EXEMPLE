#include "protheus.ch"
#include "topconn.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SPURGWA   ºAutor  ³PRO_UPPER LTDA.     º Data ³ 15/JUL/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exportacao de arquivos para o sistema Webassist            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER Ltda.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SPURGWA()

	SETPRVT("CQUERY,_COP,_COPERAC,_CTRANSA,_CRECUR,_CINICIO,_CFIM,_NQTD,ODLG,_DDTENT")

	Private aButton 	:= Array(3)
	Private cr      	:= Chr(13) + Chr(10)
	Private cTab		:= CHR(9)
	Private cTitulo 	:= "Integracao SCHALTER - Webassist"
	Private cInicio 	:= "INICIO"
	Private _cForDoc	:= ""
	Private _cB1_DESC	:= ""
	Private _aLogs		:= {}
	Private _nCount		:= 0
	Private lCheckCL	:= .F.
	Private lCheckPR	:= .F.

	Private aFiles  :=	{	{"SCH" + "_CLIENTES.TXT"				, {|nHdl| CriaSA1a(nHdl)}}, ;		// Clientes
							{"SCH" + "_PRODUTOS.TXT"				, {|nHdl| CriaSB1a(nHdl)}   }   }	// Produtos

	DEFINE MSDIALOG oDlg FROM  150,001 TO 410,620 TITLE cTitulo PIXEL

	@ 010,010 SAY "Este programa ira gerar arquivos para Integracao com o Sistema Webassist" SIZE 215,8
	@ 020,010 SAY "no diretorio \DIRDOC\WEBASSIST\."										 SIZE 215,8

	@ 045,010 TO 110,300 TITLE "Arquivos"		//Of oDlg Pixel

	@ 055,020 CHECKBOX "Clientes"				VAR lCheckCL
	@ 055,085 CHECKBOX "Produtos"				VAR lCheckPR

	DEFINE SBUTTON aButton[2] FROM 115,228 TYPE  1 ACTION WAssProc()	ENABLE OF oDlg PIXEL
	DEFINE SBUTTON aButton[3] FROM 115,268 TYPE  2 ACTION oDlg:End()	ENABLE OF oDlg PIXEL
			
	ACTIVATE MSDIALOG oDlg CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WASSPROC  ºAutor  ³Microsiga           º Data ³  07/29/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento                                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SCHALTER Ltda.                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function WAssProc()

	Local oDlg
	Local x
	Local cIndex  := CriaTrab("", .F.)
	Local cFiltro
	Local nIndex 

	For x := 1 to Len(aFiles)

		If (x = 1  .and. lCheckCL) .or. ;
		   (x = 2  .and. lCheckPR) 		//.or. ;

			SysRefresh()
			nHdl := fCreate("\DIRDOC\WEBASSIST\" + aFiles[x, 1], 0)

			Eval(aFiles[x, 2], nHdl)
			fClose(nHdl)

		Endif

	Next	

	ApMsgInfo("Processamento Encerrado","Informação")	//Close(oDlg)	//:End()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CriaSA1a   ³ Autor ³ Josue Valente              ³ Data ³15/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria arquivo de Clientes (CLIENTES.TXT)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nHdl (Handle do arquivo), cTipo (Tipo do Atributo)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATEC       ³ Exportacao WEBASSIST                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CriaSA1a(nHdl)
                   
	If Select("WA1") > 0
		WA1->(dbCloseArea())
	Endif

	cQuery	:= ""

	cQuery	+= "SELECT "
	
	cQuery	+= "SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.A1_END, SA1.A1_BAIRRO, SA1.A1_MUN, SA1.A1_EST, SA1.A1_CEP, "
	cQuery	+= "SA1.A1_CONTATO, SA1.A1_TEL, SA1.A1_CGC, SA1.A1_PESSOA, SA1.A1_NREDUZ, SA1.A1_INSCRM, SA1.A1_EMAIL "
	
	cQuery	+= "FROM " + RetSQLName("SA1") + " SA1 "

	cQuery	+= "WHERE	SA1.A1_FILIAL = '" + xFilial("SA1") + "' "
	cQuery	+= "AND		SA1.D_E_L_E_T_ <> '*' "

    cQuery	+= "ORDER BY SA1.A1_COD, SA1.A1_LOJA "

	TCQuery cQuery ALIAS "WA1" NEW

	DbSelectArea("WA1")
	dbGotop()

	do While !Eof()

		fWrite(nHdl,	WA1->A1_COD + WA1->A1_LOJA + "#" + ;
						AllTrim(WA1->A1_NOME) + "#" + ;
						AllTrim(WA1->A1_END) + "#" + ;
						AllTrim(WA1->A1_BAIRRO) + "#" + ;
						AllTrim(WA1->A1_MUN) + "#" + ;
						WA1->A1_EST + "#" + ;
						WA1->A1_CEP + "#" + ;
						AllTrim(WA1->A1_CONTATO) + "#" + ;
						AllTrim(WA1->A1_TEL) + "#" + ;
						AllTrim(WA1->A1_CGC) + "#" + ;
						"08:00:00" + "#" + ;
						"18:00:00" + "#" + ;
						"12:00:00" + "#" + ;
						"13:00:00" + "#" + ;
						"2" + "#" + ;
						"6" + "#" + ;
						"NULL" + "#" + ;
						WA1->A1_PESSOA + "#" + ;
						AllTrim(WA1->A1_NREDUZ) + "#" + ;
						AllTrim(WA1->A1_INSCRM) + "#" + ;
						"NULL" + "#" + ;
						"1" + "#" + ;
						AllTrim(WA1->A1_EMAIL) + "#" + ;
						"NULL" + "#" + ;
						"NULL" + "#" + ;
						"NULL" + "#" + ;
						"NULL" + cr )

		dbSkip()
				
	EndDo

	WA1->(dbCloseArea())

	dbSelectArea("SA1")
	dbSetOrder(1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CriaSB1a   ³ Autor ³ Josue Valente              ³ Data ³22/07/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria arquivo de Clientes (PRODUTOS.TXT)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nHdl (Handle do arquivo), cTipo (Tipo do Atributo)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATEC       ³ Exportacao WEBASSIST                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CriaSB1a(nHdl)

	If Select("WB1") > 0
		WB1->(dbCloseArea())
	Endif

	cQuery	:= ""

	cQuery	+= "SELECT "
	
	cQuery	+= "SB1.B1_DESC, SB1.B1_COD, SB1.B1_GRUPO, SB1.B1_UM, SB1.B1_MSBLQL, SBM.BM_DESC "

	cQuery	+= "FROM " + RetSQLName("SB1") + " SB1 "
	cQuery	+= "INNER JOIN " + RetSQLName("SBM") + " SBM ON SB1.B1_GRUPO = SBM.BM_GRUPO "

	cQuery	+= "WHERE	SB1.B1_FILIAL = '" + xFilial("SB1") + "' "
	cQuery	+= "AND		SBM.BM_FILIAL = '" + xFilial("SBM") + "' "
	cQuery	+= "AND		SB1.D_E_L_E_T_ = ' ' "
	cQuery	+= "AND		SBM.D_E_L_E_T_ = ' ' "

    cQuery	+= "ORDER BY SB1.B1_COD "

	TCQuery cQuery ALIAS "WB1" NEW

	DbSelectArea("WB1") 
	dbGotop()

	do While !Eof()
	
		fWrite(nHdl,	"P" + "#" + ;
						AllTrim(WB1->B1_DESC) + "#" + ;
						AllTrim(WB1->B1_COD) + "#" + ;
						"NULL" + "#" + ;
						"NULL" + "#" + ;
						AllTrim(WB1->BM_DESC) + "#" + ;
						"NULL" + "#" + ;
						AllTrim(WB1->B1_UM) + "#" + ;
						"NULL" + "#" + ;
						WB1->B1_MSBLQL + cr )

		dbSkip()

	EndDo
	
	WB1->(dbCloseArea())
	dbSelectArea("SB1")
	dbSetOrder(1)

Return