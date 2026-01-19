#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#DEFINE IMP_SPOOL 2

#DEFINE VBOX      080
#DEFINE VSPACE    008
#DEFINE HSPACE    010
#DEFINE SAYVSPACE 008
#DEFINE SAYHSPACE 008
#DEFINE HMARGEM   030
#DEFINE VMARGEM   030

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ML_BDN    ³ Autor ³Jose Vergani           ³ Data ³13.10.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao de boletos graficos utilizando as novas funciona- ³±±
±±³          ³lidades disponibilizadas pela TOTVS.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ML_BDN()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Exclusivo para empresa Diwibom Ltda.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ML_BDN()

Local aArea     := GetArea()

Local oBoleto
Local nHRes  := 0
Local nVRes  := 0
Local nDevice
Local cFilePrinte := "BOLETO_"+Dtos(MSDate())+StrTran(Time(),":","")
Local oSetup

Private _aArqTrb := {}
Private cPerg    := ""

cPerg := PADR("BLLSR", LEN(SX1->X1_GRUPO)," ")
_ValidPerg()
Pergunte(cPerg,.T.)

lAdjustToLegacy := .F. // Inibe legado de resolução com a TMSPrinter
oBoleto := FWMSPrinter():New(cFilePrinte, IMP_PDF, lAdjustToLegacy, /*cPathInServer*/, .T.)

// ----------------------------------------------
// Cria e exibe tela de Setup Customizavel
// OBS: Utilizar include "FWPrintSetup.ch"
// ----------------------------------------------
nFlags := PD_ISTOTVSPRINTER+ PD_DISABLEORIENTATION + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
oSetup := FWPrintSetup():New(nFlags, "BOLETO")

// ----------------------------------------------
// Define saida
// ----------------------------------------------
oSetup:SetPropert(PD_PRINTTYPE, 2) // 1=Spool / 2=PDF
oSetup:SetPropert(PD_MARGIN, {70,70,70,70})
oSetup:SetPropert(PD_PAPERSIZE, DMPAPER_A4)

// ----------------------------------------------
// Pressionado botão OK na tela de Setup
// ----------------------------------------------
If oBoleto:lInJob .Or. oSetup:Activate() == PD_OK // PD_OK =1
	// ----------------------------------------------
	// Ordem obrigatória de definição de parametros
	// ----------------------------------------------
	oBoleto:SetResolution(78) // Tamanho estipulado para a Danfe - 78
	oBoleto:SetPortrait()
	oBoleto:SetPaperSize(DMPAPER_A4)
	oBoleto:SetMargin(60,60,60,60)
	// ----------------------------------------------
	// Define saida de impressão
	// ----------------------------------------------
	If oSetup:GetProperty(PD_PRINTTYPE) == 1
		oBoleto:nDevice := IMP_SPOOL
		// ----------------------------------------------
		// Salva impressora selecionada
		// ----------------------------------------------
		WriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
	ElseIf oSetup:GetProperty(PD_PRINTTYPE) == 2
		oBoleto:nDevice := IMP_PDF
		// ----------------------------------------------
		// Define para salvar o PDF
		// ----------------------------------------------
		oBoleto:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
	EndIf
Else
	Alert("Impressão cancelada.")
	Return
Endif

Private PixelX := oBoleto:nLogPixelX()
Private PixelY := oBoleto:nLogPixelY()

// Execução via thread de smartclient
RptStatus({|lEnd| BolProc(@oBoleto,@lEnd)},"Imprimindo Boletos...")

oBoleto:Preview() //Visualiza antes de imprimir

u_ArqTrb ("FechaTodos",,,,_aArqTrb) //Exclui os arquivos temporarios

FreeObj(oBoleto)
oBoleto := Nil
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ BOLProc  ³ Autor ³                       ³ Data ³ 13/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rdmake de controle para impressao de boletos em formato     ³±±
±±³          ³ laser e orientacao retrato                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                    (OPC) ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BolProc(oBoleto,lEnd)

Local aArea       := GetArea()
Local cArqTrb     := GetNextAlias()
Local cAliasTmp   := GetNextAlias()
Local _dDataInic  := CTOD('07/10/1997')
Local WWC         := 0
Local _aCampos    := {}
Local _NumBco     := ""
Local	_sInstr1    := ""
Local	_sInstr2    := ""
Local	_sInstr3    := ""
Local	_sInstr4    := ""
Local	_cCodAg     := ""
Local	_cCdEmp     := ""
Local _cCodBarras := ""
Local _cDigitavel := ""
Local _cTmp       := ""
Local _cCampo     := ""
Local _cNumBco    := ""
Local _nOpc       := 0

DbSelectArea("SEE")
DbSetOrder(1)
DbSeek(xFilial("SEE")+mv_par01+mv_par02+mv_par03+mv_par04)
If Found()
	
	_NumBco  := SEE->EE_BOLATU
	_sInstr1 := SEE->EE_INSTRU1
	_sInstr2 := SEE->EE_INSTRU2
	_sInstr3 := SEE->EE_INSTRU3
	_sInstr4 := SEE->EE_INSTRU4
	_cCodAg  := SEE->EE_AGENCIA
	_cCdEmp  := PADL(ALLTRIM(SEE->EE_CODEMP),8,'0')
	
	If _NumBco < SEE->EE_BOLINI .Or. _NumBco > SEE->EE_BOLFIN
		MsgAlert("Atencao! Intervalo Sequencia de Boleto Invalida.")
		Return
	EndIf
Else
	MsgAlert("Atencao! Verifique os parametros informados.")
	Return
EndIf

u_ArqTrb ("Cria", cArqTrb, {{"NOSSONUMER" , "C", 13, 0},;
									 {"VENCIMENTO" , "D", 08, 0},;
									 {"VALOR"      , "N", 12, 2},;
									 {"NUMERODOC"  , "C", 12, 0},;
									 {"SACADO"     , "C", 40, 0},;
									 {"ENDERECO"   , "C", 80, 0},;
									 {"DATADOC"    , "D", 08, 0},;
									 {"BARCOD"     , "C", 44, 0},;
									 {"LINHA1"     , "C", 50, 0},;
									 {"LINHA2"     , "C", 50, 0},;
									 {"LINHA3"     , "C", 50, 0},;
									 {"LINHA4"     , "C", 50, 0},;
									 {"LINHA5"     , "C", 50, 0},;
									 {"DIGITAVEL"  , "C", 60, 0},;
									 {"DESCONTO"   , "C", 15, 0},;
									 {"CGC"        , "C", 50, 0}},;
									 {},;
									 _aArqTrb)

_sQuery := ""
_sQuery := "SELECT SE1.E1_PREFIXO,"
_sQuery += "       SE1.E1_NUM, "
_sQuery += "       SE1.E1_PARCELA, "
_sQuery += "       SE1.E1_TIPO, "
_sQuery += "       SE1.E1_VENCTO, "
_sQuery += "       SE1.E1_EMISSAO, "
_sQuery += "       SE1.E1_SALDO, "
_sQuery += "       SE1.E1_DECRESC, "
_sQuery += "       SE1.E1_PORT2, "
_sQuery += "       SE1.E1_BOLIMP, "
_sQuery += "       SE1.E1_NUMBCO, "
_sQuery += "       SA1.A1_COD, "
_sQuery += "       SA1.A1_NOME, "
_sQuery += "       SA1.A1_CEP, "
_sQuery += "       SA1.A1_MUN, "
_sQuery += "       SA1.A1_EST, "
_sQuery += "       SA1.A1_END, "
_sQuery += "       SA1.A1_CGC, "
_sQuery += "       SA1.A1_INSCR "
_sQuery += "  FROM "+RetSQLName("SE1")+" SE1, "
_sQuery += "       "+RetSQLName("SA1")+" SA1 "
_sQuery += " WHERE SA1.D_E_L_E_T_ = '' "
_sQuery += "   AND SA1.A1_FILIAL  = '"+xFilial("SA1")+"' "
_sQuery += "   AND SA1.A1_COD     = SE1.E1_CLIENTE "
_sQuery += "   AND SA1.A1_LOJA    = SE1.E1_LOJA "
_sQuery += "   AND SA1.A1_BOLETO  = 'S' "
_sQuery += "   AND SE1.D_E_L_E_T_ = '' "
_sQuery += "   AND SE1.E1_FILIAL  = '"+xFilial("SE1")+"' "
_sQuery += "   AND SE1.E1_NUM     BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"' "
_sQuery += "   AND SE1.E1_PREFIXO = '"+MV_PAR07+"' "
_sQuery += "   AND SE1.E1_HIST    = '' "
_sQuery += "   AND SE1.E1_SALDO   > 0 "
_sQuery += " ORDER BY SE1.E1_PREFIXO, "
_sQuery += "          SE1.E1_NUM, "
_sQuery += "          SE1.E1_PARCELA, "
_sQuery += "          SE1.E1_TIPO "
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,_sQuery),cAliasTmp,.F.,.F.)
TCSetField(cAliasTmp,"E1_VENCTO","D")
TCSetField(cAliasTmp,"E1_EMISSAO","D")
Do While !(cAliasTmp)->(Eof())
	
	IncProc()              // Termometro de Impressao
	
	//VALIDA O BANCO DE IMPRESSAO DO BOLETO
	If (cAliasTmp)->E1_BOLIMP == "S" .And. (cAliasTmp)->E1_PORT2 != mv_par01
		MsgAlert("Boleto da Nota Fiscal:"+ALLTRIM((cAliasTmp)->E1_NUM)+" ja foi gerado e impresso para outro banco."+;
		CHR(10)+CHR(13)+"Verifique com o financeiro.")
		
		(cAliasTmp)->(DbSkip())
		Loop
	EndIf
	
	//VALIDA A GRAVACAO DAS INFORMACOES DO BOLETO
	If (cAliasTmp)->E1_BOLIMP == "S" .And. MV_PAR08 == 2
	   If _nOpc != 1
		   If MsgYesNo("Boleto(s) Já Gerado(s). Deseja Regravar Todas as Informações?")
		      _nOpc := 1
		   EndIf
	   EndIf
	   If _nOpc == 0
	      MsgAlert("Impressão Cancelada.")
	      Return
	   EndIf
	EndIf
	
	DO CASE
		CASE MV_PAR01 == "001"         //BANCO DO BRASIL
			DbSelectArea(cArqTrb)
			RecLock(cArqTrb,.T.)
			(cArqTrb)->VENCIMENTO := (cAliasTmp)->E1_VENCTO
			(cArqTrb)->DATADOC    := (cAliasTmp)->E1_EMISSAO
			(cArqTrb)->NUMERODOC  := (cAliasTmp)->E1_NUM+" "+(cAliasTmp)->E1_PARCELA
			(cArqTrb)->VALOR      := (cAliasTmp)->E1_SALDO
			_nDesconto            := (cAliasTmp)->E1_DECRESC    //(SE1->E1_VALOR * SA1->A1_DESCBOL) / 100
			If _nDesconto > 0
				(cArqTrb)->DESCONTO   := TRAN(_nDesconto,'@E 999,999,999.99')
			EndIf
			(cArqTrb)->LINHA1     := _sInstr1
			(cArqTrb)->LINHA2     := _sInstr2
			(cArqTrb)->LINHA3     := _sInstr3
			(cArqTrb)->LINHA4     := "NOTA FISCAL Nº: " + ALLTRIM((cAliasTmp)->E1_NUM)
			(cArqTrb)->LINHA5     := _sInstr4
			(cArqTrb)->SACADO     := ALLTRIM((cAliasTmp)->A1_NOME) + '   ' + (cAliasTmp)->A1_COD
			(cArqTrb)->ENDERECO   := TRAN((cAliasTmp)->A1_CEP,'@R 99999-999') + '  ' + AllTrim((cAliasTmp)->A1_MUN)+"  "+(cAliasTmp)->A1_EST+"  "+AllTrim((cAliasTmp)->A1_END)
			(cArqTrb)->CGC        := TRAN((cAliasTmp)->A1_CGC,"@R 99.999.999/9999-99") + '  ' + (cAliasTmp)->A1_INSCR
			(cArqTrb)->(MsUnLock())
			_Impresso:=1
		OTHERWISE
			MsgAlert("Banco e/ou Tipo de formulário não disponível.")
			Exit
	ENDCASE
	
	If MV_PAR08 == 2 //IMPRESSAO
		DbSelectArea("SE1")
		DbSetOrder(1)
		DbSeek(xFilial("SE1")+(cAliasTmp)->E1_PREFIXO+(cAliasTmp)->E1_NUM+(cAliasTmp)->E1_PARCELA+(cAliasTmp)->E1_TIPO)
		Do While !Eof() .And. SE1->E1_PREFIXO == (cAliasTmp)->E1_PREFIXO;
			.And. SE1->E1_NUM == (cAliasTmp)->E1_NUM;
			.And. SE1->E1_PARCELA == (cAliasTmp)->E1_PARCELA;
			.And. SE1->E1_TIPO == (cAliasTmp)->E1_TIPO
			
			RecLock("SE1",.F.)
			
			_char2 := ""
			_char2 := STRZERO(_NumBco,11,0)
			Z_DVBCO(@_char2)
			_cNumBco := STRZERO(_NumBco,11,0)+"-"+_char2
			
			SE1->E1_NUMBCO := _cNumBco
			SE1->E1_NUMBCO2 := SE1->E1_NUMBCO
			SE1->E1_PORT2  := MV_PAR01
			SE1->E1_BOLIMP := "S"
			MsUnlock("SE1")
			
			DbSelectArea("SE1")
			DbSkip()
		EndDo
		_NumBco++
	Else             //REIMPRESSAO
		_NumBco  := VAL(LEFT((cAliasTmp)->E1_NUMBCO,11))
		_cNumBco := (cAliasTmp)->E1_NUMBCO
	EndIf
	
	WWC++
	
	//FUNCAO QUE GERA O CODIGO DE BARRAS CONFORME OS PARAMETROS
	_cCodBarras := _fCodBarras((cAliasTmp)->E1_VENCTO, _dDataInic, (cAliasTmp)->E1_SALDO, _NumBco, _cCodAg, _cCdEmp)
	
	_cCampo     := '0019' + substr(_cCodBarras,20,5)
	_cTmp       := _DigVer(@_cCampo)
	_cDigitavel += _cTmp
	_cCampo     := substr(_cCodBarras,25,10)
	_cTmp       := CVALTOCHAR(_DigVer(@_cCampo))
	_cDigitavel += _cTmp
	_cCampo     := substr(_cCodBarras,35,10)
	_cTmp       := CVALTOCHAR(_DigVer(@_cCampo))
	_cDigitavel += _cTmp
	_cDigitavel += SUBSTR(_cCodBarras,5,1) + '  '
	
	_cValor     := STRZERO((cAliasTmp)->E1_SALDO,10,2)
	_cValor     := STRZERO(VAL(LEFT(_cValor,7) + RIGHT(_cValor,2)),10)
	
	_cDigitavel := _cDigitavel + STRZERO((cAliasTmp)->E1_VENCTO-_dDataInic,4) + _cValor
	
	DbSelectArea(cArqTrb)
	RecLock(cArqTrb,.F.)
	(cArqTrb)->NOSSONUMER := _cNumBco
	(cArqTrb)->DIGITAVEL  := _cDigitavel
	(cArqTrb)->BARCOD     := _cCodBarras
	(cArqTrb)->(MsUnLock())
	
	//CONTROLE DE NUMERACAO DE BOLETOS
	//GRAVA SOMENTE BOLETOS NOVOS
	If MV_PAR08 == 2
		DbSelectArea("SEE")
		DbSetOrder(1)
		DbSeek(xFilial("SEE")+mv_par01+mv_par02+mv_par03+mv_par04)
		If Found()
			RecLock("SEE",.F.)
			SEE->EE_BOLATU := _NumBco
			MsUnlock("SEE")
		EndIf
	EndIf
	
	(cAliasTmp)->(DbSkip())
	
	_cNumBco := ""
	
EndDo
(cAliasTmp)->(DbCloseArea())

DbSelectArea(cArqTrb)

If WWC==0
	MsgAlert("Nao Houve Duplicatas Selecionadas para Impressao.")
	Return
EndIf

//AJUSTA A ORDEM DOS BOLETOS NO ARQUIVO TEMPORARIO
_nLastRec := (cArqTrb)->(LASTREC())
For _nI := 1 to _nLastrec / 2
	
	For _nh := 1 to 2
		
		//ORDENA O ARQUIVO CONFORME A NUMERACO DOS BOLETOS
		If _nh == 1
			(cArqTrb)->(DbGoTo(_nI))
		Else
			(cArqTrb)->(DbGoTo((_nI*_nh/2) + (_nLastrec/2) ))
		EndIf
		
		//ALIMENTA O ARRAY COM AS INFORMACOES DO ARQUIVO TEMPORARIO
		_aCampos := {}
		For _nJ := 1 to (cArqTrb)->(fCount())
			aAdd(_aCampos,FieldGet(_nJ))
		Next
		
		//ESVAZIA O CAMPO NOSSONUMER PARA LIMPEZA
		//DO ARQUIVO TEMPORARIO POSTERIORMENTE
		RECLOCK(cArqTrb,.f.)
		(cArqTrb)->NOSSONUMER := ""
		MSUNLOCK(cArqTrb)
		
		//GRAVA AS INFORMACOES NOS REGISTROS ORDENADOS
		RECLOCK(cArqTrb,.T.)
		For _nJ := 1 to fCount()
			FieldPut(_nJ,_aCampos[_nJ])
		Next _nJ
		MSUNLOCK(cArqTrb)
		
	Next _nh
	
Next _nI

//FINALIZA A MANUTENCAO DO ARQUIVO TEMPORARIO
//ELIMINANDO OS ARQUIVOS COM O CAMPO NOSSONUMER EM BRANCO
DbSelectArea(cArqTrb)
(cArqTrb)->(DbGoTop())
Do While !(cArqTrb)->(EOF())
	If EMPTY((cArqTrb)->NOSSONUMER)
		RecLock(cArqTrb,.F.)
		(cArqTrb)->(DbDelete())
		(cArqTrb)->(MsUnLock())
	EndIf
	(cArqTrb)->(DbSkip())
EndDo

ImpDet(@oBoleto, cArqTrb)

RestArea(aArea)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Eduardo Riera         ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                    (OPC) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDet(oBoleto, cArqTrb)

PRIVATE oFont10N   := TFontEx():New(oBoleto,"Times New Roman",09,09,.T.,.T.,.F.)// 1
PRIVATE oFont07N   := TFontEx():New(oBoleto,"Times New Roman",06,06,.T.,.T.,.F.)// 2
PRIVATE oFont07    := TFontEx():New(oBoleto,"Times New Roman",06,06,.F.,.T.,.F.)// 3
PRIVATE oFont08    := TFontEx():New(oBoleto,"Times New Roman",07,07,.F.,.T.,.F.)// 4
PRIVATE oFont08N   := TFontEx():New(oBoleto,"Times New Roman",07,07,.T.,.T.,.F.)// 5
PRIVATE oFont09N   := TFontEx():New(oBoleto,"Times New Roman",08,08,.T.,.T.,.F.)// 6
PRIVATE oFont09    := TFontEx():New(oBoleto,"Times New Roman",08,08,.F.,.T.,.F.)// 7
PRIVATE oFont10    := TFontEx():New(oBoleto,"Times New Roman",09,09,.F.,.T.,.F.)// 8
PRIVATE oFont11    := TFontEx():New(oBoleto,"Times New Roman",10,10,.F.,.T.,.F.)// 9
PRIVATE oFont12    := TFontEx():New(oBoleto,"Times New Roman",11,11,.F.,.T.,.F.)// 10
PRIVATE oFont11N   := TFontEx():New(oBoleto,"Times New Roman",10,10,.T.,.T.,.F.)// 11
PRIVATE oFont14    := TFontEx():New(oBoleto,"Times New Roman",14,14,.F.,.T.,.F.)// 14
PRIVATE oFont14N   := TFontEx():New(oBoleto,"Times New Roman",14,14,.T.,.T.,.F.)// 14
PRIVATE oFont18N   := TFontEx():New(oBoleto,"Times New Roman",17,17,.T.,.T.,.F.)// 12
PRIVATE OFONT12N   := TFontEx():New(oBoleto,"Times New Roman",11,11,.T.,.T.,.F.)// 12

PrtBol(@oBoleto, cArqTrb)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PrtDanfe  ³ Autor ³Eduardo Riera          ³ Data ³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do formulario DANFE grafico conforme laytout no   ³±±
±±³          ³formato retrato                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrtDanfe()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto grafico de impressao                          ³±±
±±³          ³ExpO2: Objeto da NFe                                        ³±±
±±³          ³ExpC3: Codigo de Autorizacao do fiscal                (OPC) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrtBol(oBoleto, cArqTrb)

Local _nPage := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do objeto grafico                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oBoleto == Nil
	lPreview := .T.
	oBoleto 	:= FWMSPrinter():New("BOLETO", IMP_SPOOL)
	oBoleto:SetPortrait()
	oBoleto:Setup()
EndIf

DbSelectArea(cArqTrb)
(cArqTrb)->(DbGoTop())
Do While !(cArqTrb)->(EOF())
	
	If _nPage == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicializacao da pagina do objeto grafico                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oBoleto:StartPage()
		
		nHPage := oBoleto:nHorzRes()
		nHPage *= (300/PixelX)
		nHPage -= HMARGEM
		nVPage := oBoleto:nVertRes()
		nVPage *= (300/PixelY)
		nVPage -= VBOX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Boleto da Parte Superior                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//RECIBO DO SACADO
		//oBoleto:Say(002, 200, (cArqTrb)->DIGITAVEL, oFont10N:oFont)                    //NUMERO DIGITAVEL
		oBoleto:Say(006, 420, (cArqTrb)->NOSSONUMER, oFont11N:oFont)                   //NOSSO NUMERO
		oBoleto:Say(006, 550, (cArqTrb)->NUMERODOC, oFont11N:oFont)                    //NUMERO DO DOCUMENTO
		oBoleto:Say(021, 420, DTOC((cArqTrb)->VENCIMENTO), oFont11N:oFont)             //VENCIMENTO
		oBoleto:Say(021, 550, TRAN((cArqTrb)->VALOR, "@E 999,999.99"), oFont11N:oFont) //VALOR DO DOCUMENTO
		oBoleto:Say(031, 010, (cArqTrb)->DESCONTO, oFont11:oFont)                      //DESCONTO
		oBoleto:Say(063, 010, (cArqTrb)->SACADO, oFont11N:oFont)                       //SACADO
		oBoleto:Say(063, 240, (cArqTrb)->DIGITAVEL, oFont11N:oFont)                    //NUMERO DIGITAVEL
		//FICHA DE COMPENSACAO
		oBoleto:Say(115, 220, (cArqTrb)->DIGITAVEL, oFont14N:oFont)                    //NUMERO DIGITAVEL
		oBoleto:Say(137, 510, DTOC((cArqTrb)->VENCIMENTO), oFont11N:oFont)             //VENCIMENTO
		oBoleto:Say(177, 008, DTOC((cArqTrb)->DATADOC), oFont11N:oFont)                //DATA DO DOCUMENTO
		oBoleto:Say(177, 120, (cArqTrb)->NUMERODOC, oFont11N:oFont)                    //NUMERO DO DOCUMENTO
		oBoleto:Say(177, 270, "2",         oFont11N:oFont)                             //ACEITE
		oBoleto:Say(177, 510, (cArqTrb)->NOSSONUMER, oFont11N:oFont)                   //NOSSO NUMERO
		oBoleto:Say(202, 510, TRAN((cArqTrb)->VALOR, "@E 999,999.99"), oFont11N:oFont) //VALOR DO DOCUMENTO
		oBoleto:Say(222, 510, (cArqTrb)->DESCONTO, oFont11N:oFont)                     //DESCONTO
		
		oBoleto:Say(289, 050, (cArqTrb)->NUMERODOC, oFont11N:oFont)                    //NUMERO DO DOCUMENTO
		
		oBoleto:Say(321, 010, (cArqTrb)->SACADO, oFont11N:oFont)                       //SACADO
		oBoleto:Say(331, 010, (cArqTrb)->ENDERECO, oFont11N:oFont)                     //SACADO
		oBoleto:Say(341, 010, (cArqTrb)->CGC, oFont11N:oFont)                          //SACADO
		
		nFontSize := 40
		oBoleto:Code128C(401,005,(cArqTrb)->BARCOD, nFontSize )                        //CODIGO DE BARRAS 
		
	ElseIf _nPage == 2
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definicao do Boleto da Parte Inferior                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//RECIBO DO SACADO
		oBoleto:Say(465, 220, (cArqTrb)->DIGITAVEL, oFont14N:oFont)                    //NUMERO DIGITAVEL
		oBoleto:Say(490, 420, (cArqTrb)->NOSSONUMER, oFont11N:oFont)                   //NOSSO NUMERO
		oBoleto:Say(490, 550, (cArqTrb)->NUMERODOC, oFont11N:oFont)                    //NUMERO DO DOCUMENTO
		oBoleto:Say(510, 420, DTOC((cArqTrb)->VENCIMENTO), oFont11N:oFont)             //VENCIMENTO
		oBoleto:Say(510, 550, TRAN((cArqTrb)->VALOR, "@E 999,999.99"), oFont11N:oFont) //VALOR DO DOCUMENTO
		oBoleto:Say(520, 010, (cArqTrb)->DESCONTO, oFont11:oFont)                      //DESCONTO
		oBoleto:Say(540, 010, (cArqTrb)->SACADO, oFont11N:oFont)                       //SACADO
		//FICHA DE COMPENSACAO
		oBoleto:Say(595, 220, (cArqTrb)->DIGITAVEL, oFont14N:oFont)                    //NUMERO DIGITAVEL
		oBoleto:Say(620, 510, DTOC((cArqTrb)->VENCIMENTO), oFont11N:oFont)             //VENCIMENTO
		oBoleto:Say(665, 008, DTOC((cArqTrb)->DATADOC), oFont11N:oFont)                //DATA DO DOCUMENTO
		oBoleto:Say(665, 120, (cArqTrb)->NUMERODOC, oFont11N:oFont)                    //NUMERO DO DOCUMENTO
		oBoleto:Say(665, 270, "2",         oFont11N:oFont)                             //ACEITE
		oBoleto:Say(665, 510, (cArqTrb)->NOSSONUMER, oFont11N:oFont)                   //NOSSO NUMERO
		oBoleto:Say(685, 510, TRAN((cArqTrb)->VALOR, "@E 999,999.99"), oFont11N:oFont) //VALOR DO DOCUMENTO
		oBoleto:Say(705, 510, (cArqTrb)->DESCONTO, oFont11N:oFont)                     //DESCONTO
		
		oBoleto:Say(771, 050, (cArqTrb)->NUMERODOC, oFont11N:oFont)                    //NUMERO DO DOCUMENTO
		
		oBoleto:Say(811, 010, (cArqTrb)->SACADO, oFont11N:oFont)                       //SACADO
		oBoleto:Say(821, 010, (cArqTrb)->ENDERECO, oFont11N:oFont)                     //SACADO
		oBoleto:Say(831, 010, (cArqTrb)->CGC, oFont11N:oFont)                          //SACADO
		
		nFontSize := 40
		oBoleto:Code128C(885,005,(cArqTrb)->BARCOD, nFontSize )                        //CODIGO DE BARRAS
		
		oBoleto:EndPage()
		_nPage := 0
	EndIf
	
	(cArqTrb)->(DbSkip())
	_nPage++
	
End Do	//oBoleto:StartPage()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³_fCodBarras ³ Autor ³ Totvs               ³ Data ³ ?        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o campo com o codigo de barras para a rotina de impres³±±
±±³          ³ sao de boletos.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ expC1 - Codigo do banco                                    ³±±
±±³          ³ expC2 - Nosso numero                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ expN1 - Digito verificador para o banco                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _fCodBarras(_dDtVcto, _dDataInic, _nSaldo, _NumBco, _cCodAg, _cCdEmp)

Local _cCodBar := ""
Local STR_NUM  := {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,}
Local _XX      := ""
Local _nNum    := 0
Local _nSoma   := 0
Local _nResto  := 0
Local _nDV     := 0
Local _nI      := 0

STR_NUM[1]:=0
STR_NUM[2]:=0
STR_NUM[3]:=1
STR_NUM[4]:=9    //MOEDA

_XX := STRZERO((_dDtVcto - _dDataInic),4)
STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))

_XX := STRZERO(_nSaldo*100,10)
STR_NUM[10]:=VAL(SUBSTR(_XX,01,1))
STR_NUM[11]:=VAL(SUBSTR(_XX,02,1))
STR_NUM[12]:=VAL(SUBSTR(_XX,03,1))
STR_NUM[13]:=VAL(SUBSTR(_XX,04,1))
STR_NUM[14]:=VAL(SUBSTR(_XX,05,1))
STR_NUM[15]:=VAL(SUBSTR(_XX,06,1))
STR_NUM[16]:=VAL(SUBSTR(_XX,07,1))
STR_NUM[17]:=VAL(SUBSTR(_XX,08,1))
STR_NUM[18]:=VAL(SUBSTR(_XX,09,1))
STR_NUM[19]:=VAL(SUBSTR(_XX,10,1))

_XX := STRZERO(_NumBco,11)
STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
STR_NUM[24]:=VAL(SUBSTR(_XX,5,1))
STR_NUM[25]:=VAL(SUBSTR(_XX,6,1))
STR_NUM[26]:=VAL(SUBSTR(_XX,7,1))
STR_NUM[27]:=VAL(SUBSTR(_XX,8,1))
STR_NUM[28]:=VAL(SUBSTR(_XX,9,1))
STR_NUM[29]:=VAL(SUBSTR(_XX,10,1))
STR_NUM[30]:=VAL(SUBSTR(_XX,11,1))

_XX:=_cCodAg
STR_NUM[31]:=VAL(SUBSTR(_XX,1,1))
STR_NUM[32]:=VAL(SUBSTR(_XX,2,1))
STR_NUM[33]:=VAL(SUBSTR(_XX,3,1))
STR_NUM[34]:=VAL(SUBSTR(_XX,4,1))

_XX := _cCdEmp
STR_NUM[35]:=VAL(SUBSTR(_XX,1,1))
STR_NUM[36]:=VAL(SUBSTR(_XX,2,1))
STR_NUM[37]:=VAL(SUBSTR(_XX,3,1))
STR_NUM[38]:=VAL(SUBSTR(_XX,4,1))
STR_NUM[39]:=VAL(SUBSTR(_XX,5,1))
STR_NUM[40]:=VAL(SUBSTR(_XX,6,1))
STR_NUM[41]:=VAL(SUBSTR(_XX,7,1))
STR_NUM[42]:=VAL(SUBSTR(_XX,8,1))
STR_NUM[43]:=1
STR_NUM[44]:=7

//---------------------------------- CALCULO DIGITO POS. 5
_nNum  := 9
_nSoma := 0
For _nI := 44 to 1 step -1
	
	If _nI == 5
		Loop
	EndIf
	
	If _nNum == 9
		_nNum := 2
	Else
		_nNum := _nNum +1
	EndIf
	
	_nMult := _nNum * Str_Num[_nI]
	//alert(str(_nNum) + str(str_num[_ni]) + str(_nMult))
	_nSoma := _nSoma + _nMult
	
Next _nI

_nResto := Mod(_nSoma,11)
_nDV    := 11 - _nResto
//alert(str(_nsoma) + str(_nresto) + str(_ndv))

If _nDV > 9 .or. _nDV == 0
	_nDV := 1
EndIf

STR_NUM[5] := _nDV

_ccodbar := ""

For I := 1 to 44
	_cCodbar := _ccodbar + str(str_num[I],1,0)
Next I

Return(_cCodBar)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ _DigVer   ³ Autor ³ Totvs                ³ Data ³ ?        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o campo com o codigo digitavel para a rotina de impres³±±
±±³          ³ sao de boletos.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ expC1 - Codigo do banco                                    ³±±
±±³          ³ expC2 - Nosso numero                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ expN1 - Digito verificador para o banco                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _DigVer(_cCampo)

Local _nNum       := 1
Local _nSoma      := 0
Local _nI         := 0
Local _nMult      := 0
Local _cNum       := ""
Local _nSoma      := 0
Local _nDV        := 0
Local _cDigitavel := ""

For _nI := len(_cCampo) to 1 step -1
	
	_nNum := iif(_nNum==1,2,1)
	
	_nMult := val(substr(_cCampo,_nI,1)) * _nNum
	
	If _nMult > 9
		_cNum  := STRZERO(_nMult,2)
		_nMult := VAL(LEFT(_cNum,1)) + VAL(right(_cNum,1))
	EndIf
	
	_nSoma += _nMult
	
Next _nI

_nDV := (int(_nSoma/10) + 1 ) * 10
_nDV := _nDV - _nSoma

If _nDV == 10
	_nDv := 0
EndIf

_cDigitavel += alltrim(tran(_cCampo,'@R 99999.99999')) + str(_nDV,1) + '  '

Return(_cDigitavel)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Z_DVBCO   ³ Autor ³ Totvs                ³ Data ³ ?        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o digito verificador bancario para a rotina de impres-³±±
±±³          ³ sao de boletos.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ expC1 - Codigo do banco                                    ³±±
±±³          ³ expC2 - Nosso numero                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ expN1 - Digito verificador para o banco                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Z_DVBCO(_char2)

DO CASE
	CASE mv_par01 == "001"   //BANCO DO BRASIL
		_num3 := (VAL(subs(_char2,01,1)) * 7) +;
		(VAL(subs(_char2,02,1)) * 8) +;
		(VAL(subs(_char2,03,1)) * 9) +;
		(VAL(subs(_char2,04,1)) * 2) +;
		(VAL(subs(_char2,05,1)) * 3) +;
		(VAL(subs(_char2,06,1)) * 4) +;
		(VAL(subs(_char2,07,1)) * 5) +;
		(VAL(subs(_char2,08,1)) * 6) +;
		(VAL(subs(_char2,09,1)) * 7) +;
		(VAL(subs(_char2,10,1)) * 8) +;
		(VAL(subs(_char2,11,1)) * 9)
		
		_num2  := mod(_num3,11)
		
		If _num2==10
			_char2:="X"
		Else
			_char2:=str(_num2,1)
		EndIf
		
	case mv_par01 == "041"  //BANRISUL
		_num3 := (val(subs(_char2,1,1)) * 1) - iif(val(subs(_char2,1,1)) * 1 >9,9,0) +;
		(val(subs(_char2,2,1)) * 2) - iif(val(subs(_char2,2,1)) * 2 >9,9,0) +;
		(val(subs(_char2,3,1)) * 1) - iif(val(subs(_char2,3,1)) * 1 >9,9,0) +;
		(val(subs(_char2,4,1)) * 2) - iif(val(subs(_char2,4,1)) * 2 >9,9,0) +;
		(val(subs(_char2,5,1)) * 1) - iif(val(subs(_char2,5,1)) * 1 >9,9,0)
		_num3:=_num3+ (val(subs(_char2,6,1)) * 2) - iif(val(subs(_char2,6,1)) * 2 >9,9,0) +;
		(val(subs(_char2,7,1)) * 1) - iif(val(subs(_char2,7,1)) * 1 >9,9,0) +;
		(val(subs(_char2,8,1)) * 2) - iif(val(subs(_char2,8,1)) * 2 >9,9,0)
		if _num3<10
			_num2:=_num3
		else
			_num2 := mod(_num3,10)
		endif
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 10 - _num2
		endif
		_char2 := _char2+str(_num4,1)
		_num3 := (val(subs(_char2,1,1)) * 4) +;
		(val(subs(_char2,2,1)) * 3) + (val(subs(_char2,3,1)) * 2) +;
		(val(subs(_char2,4,1)) * 7) + (val(subs(_char2,5,1)) * 6) +;
		(val(subs(_char2,6,1)) * 5) + (val(subs(_char2,7,1)) * 4) +;
		(val(subs(_char2,8,1)) * 3) + (val(subs(_char2,9,1)) * 2)
		if _num3<11
			_num2:=_num3
		else
			_num2 := mod(_num3,11)
		endif
		if _num2 == 1
			IF VAL(RIGHT(_CHAR2,1))+1==10
				_CHAR2:=LEFT(_CHAR2,8)+"0"
			ELSE
				_CHAR2:=LEFT(_CHAR2,8)+STR(VAL(RIGHT(_CHAR2,1))+1,1)
			ENDIF
			_num3 := (val(subs(_char2,1,1)) * 4) +;
			(val(subs(_char2,2,1)) * 3) + (val(subs(_char2,3,1)) * 2) +;
			(val(subs(_char2,4,1)) * 7) + (val(subs(_char2,5,1)) * 6) +;
			(val(subs(_char2,6,1)) * 5) + (val(subs(_char2,7,1)) * 4) +;
			(val(subs(_char2,8,1)) * 3) + (val(subs(_char2,9,1)) * 2)
			if _num3<11
				_num2:=_num3
			else
				_num2 := mod(_num3,11)
			endif
		endif
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 11 - _num2
		endif
		_char2 := right(_char2,1)+str(_num4,1)
	case mv_par01 == "237"  //BRADESCO
		_num3 := (val(subs(_char2,1,1)) * 7) +;
		(val(subs(_char2,2,1)) * 6) + (val(subs(_char2,3,1)) * 5) +;
		(val(subs(_char2,4,1)) * 4) + (val(subs(_char2,5,1)) * 3) +;
		(val(subs(_char2,6,1)) * 2) + (val(subs(_char2,7,1)) * 7)
		_num3:=_num3+  (val(subs(_char2,8,1)) * 6) + (val(subs(_char2,9,1)) * 5) +;
		(val(subs(_char2,10,1)) * 4) + (val(subs(_char2,11,1)) * 3) +;
		(val(subs(_char2,12,1)) * 2)
		_num2  := mod(_num3,11)
		if (_num2 == 0) .or. (_num2 == 1)
			if (_num2 == 0)
				_char2 := "0"
			else
				_char2 := "P"
			endif
		else
			_num4  := 11 - _num2
			_char2 := str(_num4,1)
		endif
	case mv_par01 == "399"  //HSBC Bamerindus
		_num3 := (val(subs(_char2,1,1)) * 5) +;
		(val(subs(_char2,2,1)) * 4) + (val(subs(_char2,3,1)) * 3) +;
		(val(subs(_char2,4,1)) * 2) + (val(subs(_char2,5,1)) * 7) +;
		(val(subs(_char2,6,1)) * 6) + (val(subs(_char2,7,1)) * 5)
		_num3:=_num3+  (val(subs(_char2,8,1)) * 4) + (val(subs(_char2,9,1)) * 3) +;
		(val(subs(_char2,10,1)) * 2)
		_num2  := Mod(_num3,11)
		if _num2==0 .or. _num2==1
			_char2:="0"
		else
			_char2:=str(11-_num2,1)
		endif
	case mv_par01 == "008"  //MERIDIONAL
		_num3 := (val(subs(_char2,01,1)) * 5) +;
		(val(subs(_char2,02,1)) * 4) +;
		(val(subs(_char2,03,1)) * 3) +;
		(val(subs(_char2,04,1)) * 2) +;
		(val(subs(_char2,05,1)) * 7) +;
		(val(subs(_char2,06,1)) * 6) +;
		(val(subs(_char2,07,1)) * 5) +;
		(val(subs(_char2,08,1)) * 4) +;
		(val(subs(_char2,09,1)) * 3) +;
		(val(subs(_char2,10,1)) * 2)
		_num2 := mod(_num3,11)
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 11 - _num2
		endif
		if _num2 == 1
			_num4 := 6
		endif
		_char2 := str(_num4,1)
endcase

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ Totvs                ³ Data ³25/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function _ValidPerg()
local _aArea  := GetArea ()
local _aRegs  := {}
local _aHelps := {}
local _i      := 0
local _j      := 0

_aRegs = {}
//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP  PICTURE     IDFIL
AADD(_aRegs,{cPerg, "01", "Numero Banco ?                ", "",    "",    "mv_ch1", "C", 03, 0,  0,     "G", "",           "mv_par01", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "SA6", "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "02", "Agencia ?                     ", "",    "",    "mv_ch2", "C", 05, 0,  0,     "G", "",           "mv_par02", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "03", "Numero da Conta ?             ", "",    "",    "mv_ch3", "C", 10, 0,  0,     "G", "",           "mv_par03", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "04", "Sub Conta ?                   ", "",    "",    "mv_ch4", "C", 03, 0,  0,     "G", "",           "mv_par04", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "05", "Duplicata inicial ?           ", "",    "",    "mv_ch5", "C", 09, 0,  0,     "G", "",           "mv_par05", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "06", "Duplicata final ?             ", "",    "",    "mv_ch6", "C", 09, 0,  0,     "G", "",           "mv_par06", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "07", "Prefixo ?                     ", "",    "",    "mv_ch7", "C", 03, 0,  0,     "G", "",           "mv_par07", "",                 "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })
AADD(_aRegs,{cPerg, "08", "Reimpressao ?                 ", "",    "",    "mv_ch8", "N", 01, 0,  0,     "C", "",           "mv_par08", "Sim",              "",                 "",                 "",   "",   "Não",             "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",    "",    "",     "",   "",         "" })

// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
_aHelps = {}
//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
AADD (_aHelps, {"01", {"Numero do banco para a geracao da nume- ", " racao dos boletos.                     ", "                                        "}})
AADD (_aHelps, {"02", {"Codigo da Agencia para a geracao da nu- ", " meracao dos boletos.                   ", "                                        "}})
AADD (_aHelps, {"03", {"Numero da conta para a geracao da nume- ", " racao dos boletos.                     ", "                                        "}})
AADD (_aHelps, {"04", {"Numero da subconta para a geracao da nu-", " meracao dos boletos.                   ", "                                        "}})
AADD (_aHelps, {"05", {"Intervalo inicial de duplicatas para a  ", " impressao de boletos.                  ", "                                        "}})
AADD (_aHelps, {"06", {"Intervalo final de duplicatas para a im-", " pressao de boletos.                    ", "                                        "}})
AADD (_aHelps, {"07", {"Codigo do prefixo das duplicatas a se-  ", " rem impressas.                         ", "                                        "}})
AADD (_aHelps, {"08", {"Define se no momento da geracao sera gra", "vado o numero nas duplicatas ou somente ", "efetuada a reimpressao dos boletos.     "}})

DbSelectArea ("SX1")
DbSetOrder (1)
For _i := 1 to Len (_aRegs)
	If ! DbSeek (cPerg + _aRegs [_i, 2])
		RecLock("SX1", .T.)
	Else
		RecLock("SX1", .F.)
	Endif
	For _j := 1 to FCount ()
		// Campos CNT nao sao gravados para preservar conteudo anterior.
		If _j <= Len (_aRegs [_i]) .and. left (fieldname (_j), 6) != "X1_CNT" .and. fieldname (_j) != "X1_PRESEL"
			FieldPut(_j, _aRegs [_i, _j])
		Endif
	Next
	MsUnlock()
Next

// Deleta do SX1 as perguntas que nao constam em _aRegs
DbSeek (cPerg, .T.)
do while ! eof () .and. x1_grupo == cPerg
	if ascan (_aRegs, {|_aVal| _aVal [2] == sx1 -> x1_ordem}) == 0
		reclock("SX1", .F.)
		dbdelete()
		msunlock()
	endif
	dbskip()
enddo

// Gera helps das perguntas
For _i := 1 to Len (_aHelps)
	PutSX1Help ("P." + AllTrim(cPerg) + _aHelps [_i, 1] + ".", _aHelps [_i, 2], {}, {})
Next

Restarea(_aArea)

Return
