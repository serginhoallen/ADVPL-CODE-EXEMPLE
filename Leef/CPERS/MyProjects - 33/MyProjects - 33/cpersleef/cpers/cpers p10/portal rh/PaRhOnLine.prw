#INCLUDE "TOTVS.ch"
#Include "PROTHEUS.Ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PaRhOnLine ³ Autor ³ Jorge Alberto       ³ Data ³22/05/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Alterar parametros relacionados ao RH on-line              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_PaRhOnLine()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente CEPERS                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function PaRhOnLine()

	Local nLin     := 05
	Local cAlias   := Alias()
	Local aArea    := GetArea()

	Local cFolMes  := Padr( GetMV( "MV_FOLMES" ), 30, "" )
	Local cTCF013A := Padr( GetMV( "MV_TCF013A"), 30, "" )
	Local cTCFD131 := Padr( GetMV( "MV_TCFD131"), 30, "" )
	Local cTCFD132 := Padr( GetMV( "MV_TCFD132"), 30, "" )
	Local cTCFDAdt := Padr( GetMV( "MV_TCFDADT"), 30, "" )
	Local cTCFDFol := Padr( GetMV( "MV_TCFDFOL"), 30, "" )
	Local cTCFMarc := Padr( GetMV( "MV_TCFMARC"), 30, "" )
	Local cTCFMFec := Padr( GetMV( "MV_TCFMFEC"), 30, "" )
	
	Local lConfirma := .F.
	
	Local oDlg
	
	Local oFontD := TFont():New( "Arial",0,-11,,.F.,0,,700,.F.,.F.,,,,,, )
	
	Local oGetFolMes
	Local oGetTCF013A
	Local oGetTCFD131
	Local oGetTCFD132
	Local oGetTCFDADT
	Local oGetTCFDFOL
	Local oGetTCFMARC
	Local oGetTCFMFEC
	
	DEFINE MSDIALOG oDlg TITLE "Parâmetros do RH ON-Line" FROM 000,000 TO 530,800 PIXEL

	@ nLin,08 MSGET oFolMes  VAR oGetFolMes  WHEN .F. SIZE 00,00 OF oDlg PIXEL
	oGetFolMes  := TGet():New( nLin,055,{|u| IF(PCOUNT()>0,cFolMes :=u,cFolMes )},oDlg,80,010,'',,CLR_BLACK,CLR_WHITE,oFontD,,,.T.,,,,,,,.T.,.F.,,cFolMes,,)
	nLin := nLin + 13
	@ nLin,08 say OEMTOANSI( "Mês/Ano do fechamento Folha.") SIZE 150,07 OF oDlg PIXEL
	
	nLin := nLin + 15
	
	@ nLin,08 MSGET oTCF013A VAR cTCF013A WHEN .F. SIZE 00,00 OF oDlg PIXEL
	oGetTCF013A := TGet():New( nLin,055,{|u| IF(PCOUNT()>0,cTCF013A:=u,cTCF013A)},oDlg,80,010,'',,CLR_BLACK,CLR_WHITE,oFontD,,,.T.,,,,.F.,.F.,,.F.,.F.,"","",,)
	nLin := nLin + 13
	@ nLin,08 say OEMTOANSI( "01-Adiantamento, 02-Folha, 03-1ª parcela do 13º, 04-2ª parcela do 13ª e 05-Valores Extras Informa-se, separado por ") SIZE 350,07 OF oDlg PIXEL
	nLin := nLin + 08
	@ nLin,08 say OEMTOANSI( "ponto (.), os números que correspondam as possibilidades de consulta e/ou impressão de demonstrativos do funcionário no RH On-line.") SIZE 700,07 OF oDlg PIXEL

	nLin := nLin + 15
	
	@ nLin,08 MSGET oTCFD131 VAR cTCFD131 WHEN .F. SIZE 00,00 OF oDlg PIXEL
	oGetTCFD131 := TGet():New( nLin,055,{|u| IF(PCOUNT()>0,cTCFD131:=u,cTCFD131)},oDlg,80,010,'',,CLR_BLACK,CLR_WHITE,oFontD,,,.T.,,,,.F.,.F.,,.F.,.F.,"","",,)
	nLin := nLin + 13
	@ nLin,08 say OEMTOANSI( "Define o dia do mês a partir do qual a 1ª parcela do 13º salário estão liberada para consulta no RH On-line.") SIZE 350,07 OF oDlg PIXEL

	nLin := nLin + 15
	
	@ nLin,08 MSGET oTCFD132 VAR cTCFD132 WHEN .F. SIZE 00,00 OF oDlg PIXEL
	oGetTCFD132 := TGet():New( nLin,055,{|u| IF(PCOUNT()>0,cTCFD132:=u,cTCFD132)},oDlg,80,010,'',,CLR_BLACK,CLR_WHITE,oFontD,,,.T.,,,,.F.,.F.,,.F.,.F.,"","",,)
	nLin := nLin + 13
	@ nLin,08 say OEMTOANSI( "Define o dia do mês a partir do qual a 2ª parcela do 13º salário estão liberada para consulta no RH On-line.") SIZE 350,07 OF oDlg PIXEL

	nLin := nLin + 15
	
	@ nLin,08 MSGET oTCFDADT VAR cTCFDAdt WHEN .F. SIZE 00,00 OF oDlg PIXEL
	oGetTCFDADT := TGet():New( nLin,055,{|u| IF(PCOUNT()>0,cTCFDAdt:=u,cTCFDAdt)},oDlg,80,010,'',,CLR_BLACK,CLR_WHITE,oFontD,,,.T.,,,,.F.,.F.,,.F.,.F.,"","",,)
	nLin := nLin + 13
	@ nLin,08 say OEMTOANSI( "Define o dia do mês a partir do qual o adiantamento estão liberado para consulta no RH On-line.") SIZE 350,07 OF oDlg PIXEL

	nLin := nLin + 15
	
	@ nLin,08 MSGET oTCFDFOL VAR cTCFDFol WHEN .F. SIZE 00,00 OF oDlg PIXEL
	oGetTCFDFOL := TGet():New( nLin,055,{|u| IF(PCOUNT()>0,cTCFDFol:=u,cTCFDFol)},oDlg,80,010,'',,CLR_BLACK,CLR_WHITE,oFontD,,,.T.,,,,.F.,.F.,,.F.,.F.,"","",,)
	nLin := nLin + 13
	@ nLin,08 say OEMTOANSI( "Define a quantidade de dias que serão somada ao último dia do mês corrente para formar a data a partir da qual estão liberada para consulta no RH On-line.") SIZE 500,07 OF oDlg PIXEL

	nLin := nLin + 15
	
	@ nLin,08 MSGET oTCFMARC VAR cTCFMarc WHEN .F. SIZE 00,00 OF oDlg PIXEL
	oGetTCFMARC := TGet():New( nLin,055,{|u| IF(PCOUNT()>0,cTCFMarc:=u,cTCFMarc)},oDlg,80,010,'',,CLR_BLACK,CLR_WHITE,oFontD,,,.T.,,,,.F.,.F.,,.F.,.F.,"","",,)
	nLin := nLin + 13
	@ nLin,08 say OEMTOANSI( "Define o limite máximo de períodos a serem mostrados no RH On-line para consulta das marcações do Ponto Eletrónico.") SIZE 350,07 OF oDlg PIXEL

	nLin := nLin + 15
	
	@ nLin,08 MSGET oTCFMFEC VAR cTCFMFec WHEN .F. SIZE 00,00 OF oDlg PIXEL
	oGetTCFMFEC := TGet():New( nLin,055,{|u| IF(PCOUNT()>0,cTCFMFec:=u,cTCFMFec)},oDlg,80,010,'',,CLR_BLACK,CLR_WHITE,oFontD,,,.T.,,,,.F.,.F.,,.F.,.F.,"","",,)
	nLin := nLin + 13
	@ nLin,08 say OEMTOANSI( "Efetua a consistência para bloqueio/liberação da consulta ao recibo de pagamento em meses fechados (1=Sim/2=Não).") SIZE 350,07 OF oDlg PIXEL

	nLin := nLin + 20
		
	@ nLin,065 Button "Gravar"   SIZE 100,015 OF oDlg PIXEL ACTION ( lConfirma := .T., oDlg:END() )
	@ nLin,190 Button "Calcelar" SIZE 100,015 OF oDlg PIXEL ACTION ( oDlg:END() )
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If lConfirma
		PutMV( "MV_TCF013A", cTCF013A )
		PutMV( "MV_TCFD131", cTCFD131 )
		PutMV( "MV_TCFD132", cTCFD132 )
		PutMV( "MV_TCFDADT", cTCFDAdt )
		PutMV( "MV_TCFDFOL", cTCFDFol )
		PutMV( "MV_TCFMARC", cTCFMarc )
		PutMV( "MV_TCFMFEC", cTCFMFec )
	EndIf
	
	RestArea( aArea )
	
	If !Empty( cAlias )
		DbSelectArea( cAlias )
	EndIf

Return
                     
