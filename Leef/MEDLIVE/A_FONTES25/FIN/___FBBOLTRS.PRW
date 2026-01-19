#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#include "rwmake.ch"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE 'PROTHEUS.ch'
// MACHADO 27/05/21
// [APENAS PARA TESTE]
User Function BOLSAF()

	U_FBBOLTRS()//, "1  ", "000002   ", "002261", "1 ")
Return

/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Programa  ³ FBBOLTRS ³ Autor ³Claudio H. Ferreira    ³ Data ³ 13.10.14 ³±±
	±±³Descricao ³ Emissao de boletos bancarios                               ³±±
	±±³          ³                                                            ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Uso       ³ Especifico para Clientes Totvs TRS                         ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Observacao³                                                            ³±±
	±±³          ³                                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FBBOLTRS(oDuplic, _cSerie, _cDoc, _cCliente, _cLoja)

	Local oFont06		:= TFont():New("Times New Roman",06,06,,.F.,,,,.T.,.F.)
	Local oFont08		:= TFont():New("Times New Roman",08,08,,.F.,,,,.T.,.F.)
	Local oFont08N		:= TFont():New("Times New Roman",08,08,,.T.,,,,.T.,.F.)
	Local oFont10N		:= TFont():New("Times New Roman",10,10,,.T.,,,,.T.,.F.)

	Local aCpos  := {}
	Local aCores := {}

	Local lInverte := .F.

	Local oBtnAlt   := NIL
	Local oBtnExclu := NIL
	Local oBtnConf  := NIL
	Local oBtnSair  := NIL

	Default oDuplic := nil

	Private nOpc := 0
	Private oOK := LoadBitmap(GetResources(),'LBOK')
	Private oNO := LoadBitmap(GetResources(),'LBNO')

	Private oGreen := LoadBitmap(GetResources(),'BR_VERDE')
	Private oRed   := LoadBitmap(GetResources(),'BR_VERMELHO')

	Private _oDlg  := NIL

	Private oMark  := NIL
	Private cMark  := GetMark()



	Private cPerg 	:= PADR(("FBBOLTR5"+ cFilAnt),LEN(SX1->X1_GRUPO)," ")

	Private _lAuto  := iif (valtype (_cDoc) == "C", .T., .F.)

	Private cNomeArq := ""
	CONOUT('[BOL+DFE] FBBOLTRS 69 '+TIME())
	ValidPerg()

	if Pergunte(cPerg, !_lAuto) .or. _lAuto
		if _lAuto
			dbselectarea("SA1")
			SA1->(dbsetorder(1))
			SA1->(dbseek(xfilial("SA1") + _cCliente + _cLoja))

			mv_par01:= _cSerie
			mv_par02:= _cSerie
			mv_par03:= _cDoc
			mv_par04:= _cDoc

			// [APENAS PARA TESTE]
			/*mv_par05:= 	"422"
			mv_par06:=  "0390 "
			mv_par07:=  "200748    "
			mv_par08:=  "001"*/
			
			mv_par05:= 	SA1->A1_BCO1
			mv_par06:=  SA1->A1_MAGENCI
			mv_par07:=  SA1->A1_MCONTA
			mv_par08:=  SA1->A1_MSCONTA
			
			mv_par09:=	""
			
			// [
			if empty(SA1->A1_BCO1) .or. empty(SA1->A1_MAGENCI) .or. empty(SA1->A1_MCONTA)
				MsgBox('Banco em branco no cadastro de Clientes.', 'Atencao!', 'STOP')
				return
			endif
			
		endif
		
		_aBancos:= {}
		aadd(_aBancos, '001') // Banco do Brasil
		aadd(_aBancos, '041') // Banco Banrisul
		aadd(_aBancos, '237') // Banco Bradesco
		aAdd(_aBancos, '104') // Caixa
		aAdd(_aBancos, '422') // SAFRA
		aAdd(_aBancos, '341') // ITAU
		aAdd(_aBancos, '246') // ABC
			
		if !_lAuto
		    CONOUT('[BOL+DFE] FBBOLTRS 113 '+TIME())	
			if aScan(_aBancos, MV_par05) == 0
				MsgBox('Banco não liberado.', 'Atencao!', 'STOP')
				return
			endif
			
			DEFINE MSDIALOG _oDlg FROM 0,0 TO oMainWnd:nClientHeight - 70, oMainWnd:nClientWidth - 10 OF oMainWnd PIXEL TITLE "Impressão de Boletos"
			
			
			// Crio TRB utilizado no MsSelect
			
			_criaArqT()
			
			// Define as cores dos itens de legenda.
			aCores := {}
			// Define quais colunas (campos da MTRB) serao exibidas na MsSelect
			_criaSelect(@aCpos)
			
			_CarregaTrb()
			
			// Coordenadas MsSelect
			// [1] = Coordenada vertical inicial
			// [2] = Coordenada horizontal inicial
			// [3] = Altura do objeto MsSelect
			// [4] = Largura do objeto MsSelect
			
			// Cria a MsSelect - Ordens de Produção
			
			oMark := MsSelect():New("MTRB","OK","",aCpos,@lInverte,@cMark,{10,5,_oDlg:nClientHeight / 2 - 45, _oDlg:nClientWidth / 2 - 20},,,,,aCores)
			oMark:bMark := {|| _MarkTRB() }
			
			
			@ (_oDlg:nClientHeight / 2 - 35), 090  BUTTON "Imprimir"   SIZE 60, 14 ACTION Processa({|| IniciaBol() }) OBJECT oBtnConf
			@ (_oDlg:nClientHeight / 2 - 35), 170  BUTTON "(Des)Marcar"   SIZE 60, 14 ACTION Processa({|| _Markall() }) OBJECT oBtnConf
			@ (_oDlg:nClientHeight / 2 - 35), 250  BUTTON "Sair"       SIZE 60, 14 ACTION _Sair () OBJECT oBtnSair
			
			
			ACTIVATE DIALOG _oDlg CENTERED
			
			//Elimina arquivo de trabalho
			dbSelectArea("MTRB")
			MTRB->(dbCloseArea())
			SET FILTER TO
			
		else
		    CONOUT('[BOL+DFE] FBBOLTRS LAUTO 158 '+TIME())
			_criaArqT()
			
			_criaSelect(@aCpos)
			
			_CarregaTrb()
			
			processa({|| FBBOL001(@oDuplic)}, "Imprimindo Boletos...")
		endif
	endif
	
Return

Static Function IniciaBol(oDuplic)
	local cStartPath:= ""
	LOCAL LEEF:=.F.
	CONOUT('[BOL+DFE] INICIABOL 174 '+TIME())
	IF LEEF
	   //  CONFIGURAÇÃO LEEF
   	   lAdjustToLegacy := .F. 
       lDisableSetup  := .T.
       oDuplic:=FWMSPrinter():New("BOLETO_PROTHEUS",IMP_PDF,lAdjustToLegacy, ,lDisableSetup)
       oDuplic:cPathPDF := "c:\temp\"
	ELSE
      // configuração MEDLIVE
	   oDuplic:=FWMSPrinter():New("BOLETO_PROTHEUS",IMP_PDF, .F.,cStartPath,,,@oDuplic,,,,,.T.)
	ENDIF
	oDuplic:SetResolution(72)
	oDuplic:SetPortrait()
	oDuplic:SetPaperSize(DMPAPER_A4)
	oDuplic:SetMargin(10,10,10,10)
	PixelX  := oDuplic:nLogPixelX()
	PixelY  := oDuplic:nLogPixelY()
	nMM     := 0
	
	processa({|| FBBOL001(oDuplic)}, "Buscando Dados...")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ TERMINO ROTINA DE IMPRESSAO                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oDuplic:Preview()
	
	
return

static function FBBOL001(oDuplic)
	Local oFont06		:= TFont():New("Times New Roman",06,06,,.F.,,,,.T.,.F.)
	Local oFont07    	:= TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)	//Fonte Times New Roman 07
	Local oFont07N    	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)	//Fonte Times New Roman 07
	
	Local oFont12B    	:= TFont():New("Arial",12,12,,.T.,,,,.T.,.F.)	//Fonte Times New Roman 12
	
	Local oFont08    	:= TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)	//Fonte Times New Roman 08
	Local oFont10    	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)	//Fonte Times New Roman 08
	Local oFont24 	    := TFont():New("Arial",,20,,.T.,,,,,.F.)
	Local oFont08N   	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)	//Fonte Times New Roman 08 Negrito
	Local oFont12  		:= TFont():New("Arial",,12,,.T.,,,,,.F.)
	Local cAliasAll  	:= GetNextAlias()
	Local _x 			:= 0
	Local _j 			:= 0
	Local aDadosEmp		:= {}
	Local lRet246:=.T.
 	
	Local cMsgEmiss     := AllTrim(GetNewPar("MV_ZMSGCBR", ""))
	
	// alert('FBBOL001')
	CONOUT('[BOL+DFE] FBBOL001 223 '+TIME())
	
	STR_NUM:=ARRAY(99)
	AFILL(STR_NUM,0)
	_XXA:=array(5)
	_XXB:=array(5)
	AFILL(_XXA,"A")
	AFILL(_XXB,"A")
	
	DbSelectArea("SA6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA6")+mv_par05 + mv_par06 + mv_par07,.t.)
		MsgBox("Banco / Agencia / Conta nao cadastrados" + chr(13) + mv_par05 + ' / ' + mv_par06 + ' / ' + mv_par07 ,"ATENCAO!!!","STOP")
		Return
	Endif

	
	aAdd(aDadosEmp, ALLTRIM(SM0->M0_NOMECOM))															// Nome da Empresa
	aAdd(aDadosEmp, SM0->M0_ENDCOB)																// Endereço
	aAdd(aDadosEmp, AllTrim(SM0->M0_BAIRCOB)+",  "+AllTrim(SM0->M0_CIDCOB)+", "+SM0->M0_ESTCOB)	// Complemento
	aAdd(aDadosEmp, "CEP: "  + Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3))			// CEP
	aAdd(aDadosEmp, "FONE: " + SM0->M0_TEL)														// Telefones
	aAdd(aDadosEmp, "CNPJ: " + tran(SM0->M0_CGC, '@R 99.999.999/9999-99'))						// CNPJ
	aAdd(aDadosEmp, "I.E.: " + ALLTRIM(SM0->M0_INSC))											// Inscricao Estadual
	
	MTRB->(dbGoTop())
	
	While MTRB->(!EoF())
		
		If MTRB->OK == cMark
			
			
			dbselectarea("SE1")
			Dbsetorder(1)
			SE1->(DBseek(xFilial("SE1")+MTRB->PREFIXO+MTRB->TITULO+MTRB->PARCELA+MTRB->TIPO ))
			
			DbSelectArea("SEE")
			DbSetOrder(1)
			If DbSeek(xFilial("SEE") + mv_par05 + mv_par06 + mv_par07,.f.)

				if MV_PAR05='246'
				    lRet246:=.F.
					If	Len(AllTrim(SEE->EE_FAXATU))  <> 10 .Or.;
							Len(AllTrim(SEE->EE_CODCART)) <> 03 .Or.;
							Len(AllTrim(SEE->EE_AGENCIA)) <> 04 .Or.;
							Len(AllTrim(SEE->EE_CODEMP))  <> 07 .or.;
							AllTrim(SEE->EE_CODCART) <> "121"
							cMsg := "Campos com tamanhos Divergentes (Tabela SEE) Parâmetros de Bancos" + CRLF
							cMsg += IIf(Len(AllTrim(SEE->EE_AGENCIA))<>04,"Agência"               + CRLF,"")
							cMsg += IIf(Len(AllTrim(SEE->EE_CODEMP)) <>07,"Conta"                 + CRLF,"")
							cMsg += IIf(Len(AllTrim(SEE->EE_FAXATU)) <>10,"Faixa Atual"           + CRLF,"")
							cMsg += IIf(Len(AllTrim(SEE->EE_CODCART))<>03,"Cod Carteira"          + CRLF,"")
							cMsg += IIf((AllTrim(SEE->EE_CODCART) <> "121"),"Cod Carteira <> de '121'" + CRLF,"")
							cMsg += CRLF + "Altere o Cadastro e Execute novamente a Rotina" + CRLF
							lRet246 := .T.
					endIf
					if lRet246
	   		   			Help( "", 1, "LFXBL01|PARAM06", , cMsg, 1, 0 )
					endif
				endif
				_nNumBco := val(SEE->EE_FAXATU)
				_nBolIni := val(SEE->EE_FAXINI)
				_nBolFim := val(SEE->EE_FAXFIM)
				_nRecno  :=	SEE->(RECNO())
				_cBcoBol := SEE->EE_CODIGO
				_cAgeBol := SEE->EE_AGENCIA
				_cDigAge	:= SEE->EE_DVAGE
				_cDigCon	:= SEE->EE_DVCTA
				_cCtaBol := SEE->EE_CONTA
			Else
				MsgBox("Nao Econtrado Dados Param. Bancos.", "ATENCAO!!!","STOP")
				DbSelectArea("SE1")
				exit
			Endif
			
			// [
			If SE1->E1_BOLIMP == "S" .and. !(EMPTY(SE1->E1_NUMBCO))
				If SE1->E1_PORTADO == mv_par05
					If !_lAuto		 // Adicionado por Maurício C.Dani - 30/12/2016 - TRS - Feliz Ano Novo
						If MsgBox("Boleto " + AllTrim(SE1->E1_NUMBCO) + " Titulo " + SE1->E1_NUM + " ja impresso","Confirma re-impressao??","YESNO")
							_nNumBco := SE1->E1_NUMBCO
							nOpc := 1
						Else
							nOpc := 3
							MTRB->(dbSkip())
							Loop
						Endif
					Else
						_nNumBco := SE1->E1_NUMBCO
						nOpc := 1
					EndIf
				Else
					_cTexto := "Boleto " + AllTrim(SE1->E1_NUMBCO) + " Titulo " + SE1->E1_NUM + " ja impresso no Banco " + SE1->E1_PORTADO + chr(13)
					_cTexto += "Este boleto nao sera re-impresso"
					MsgBox(_cTexto, " ATENCAO!!!","STOP")
					nOpc := 3
					MTRB->(dbSkip())
					Loop
				Endif
			EndIf
			
			if nOpc == 0
				DbSelectArea("SE1")
				Reclock("SE1", .F.)
				Se1->E1_PORTADO:= mv_par05
				
				MSunlock()
				
				nossonumero()
				_nNumBco := SE1->E1_NUMBCO
			endif
			
			aBitMap := {}
			aAdd(aBitMap, alltrim (GetSrvProfString("StartPath",""))+"banco"+mv_par05+".bmp")					   // logo do banco
			aAdd(aBitMap, FisxLogo("1") )   				   // Logo da Empresa
			
			aDadosTit   := {}
			aAdd(aDadosTit, Substr(SE1->E1_PREFIXO,1,2)  + Right(Alltrim(SE1->E1_NUM),6) + SE1->E1_PARCELA)	// Número do título - Sempre enviar a mesma coisa que vai no IDCNAB se utilizado o PE fa060bde
			aAdd(aDadosTit, SE1->E1_EMISSAO)						   // Data da emissão do título
			aAdd(aDadosTit, Date())									   // Data da emissão do boleto
			aAdd(aDadosTit, SE1->E1_VENCTO)   						   // Data do vencimento
			aAdd(aDadosTit, SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES) // Valor do título
			
			aadd(aDadosTit,ALLTRIM(SE1->E1_NUMBCO))
			
			aAdd(aDadosTit, DDATABASE)								   // Data do Processamento
			aAdd(aDadosTit, SE1->E1_DECRESC)								   // Data do Processamento
			
			aDadosBanco := {}
			aAdd(aDadosBanco, SA6->A6_COD)						       // Numero do Banco
			
			// Nome do Banco
			aAdd(aDadosBanco, SA6->A6_NREDUZ)
			
			//AGENCIA
			aadd(aDadosBanco,ALLTRIM(SEE->EE_AGENCIA)+IIF(!EMPTY(SEE->EE_DVAGE),"-"+ALLTRIM(SEE->EE_DVAGE),""))
			
			//CONTA
			aadd(aDadosBanco,ALLTRIM(SEE->EE_CONTA)+IIF(!EMPTY(SEE->EE_DVCTA),"-"+ALLTRIM(SEE->EE_DVCTA),""))
			
			//cedente
			aadd(aDadosBanco,ALLTRIM(SEE->EE_CODEMP))
			
			//cedente Caixa
			
			// [
			aadd(aDadosBanco,ALLTRIM(SEE->EE_FIDENTI))
			
			dbselectarea("SA1")
			SA1->(dbsetorder(1))
			SA1->(dbseek(xfilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA))
			
			_xCGCCPF    := IIf(Len(AllTrim(SA1->A1_CGC))<>14,Transform(SA1->A1_CGC,"@R 999.999.999-99"),Transform(SA1->A1_CGC,"@R 99.999.999/9999-99"))
			aDatSacado  := {}
			aAdd(aDatSacado, AllTrim(SA1->A1_NOME))									// Razão Social
			aAdd(aDatSacado, AllTrim(SA1->A1_COD))  								// Código
			If !Empty(SA1->A1_ENDCOB)
				aAdd(aDatSacado, AllTrim(SA1->A1_ENDCOB )+" "+SA1->A1_BAIRROC)		// Endereço
			Else
				aAdd(aDatSacado, AllTrim(SA1->A1_END )+" "+SA1->A1_BAIRRO)			// Endereço
			EndIf
			If !Empty(SA1->A1_MUNC)
				aAdd(aDatSacado, AllTrim(SA1->A1_MUNC))								// Cidade
				// Cidade
			Else
				aAdd(aDatSacado, AllTrim(SA1->A1_MUN))								// Cidade
			EndIf
			If !Empty(SA1->A1_ESTC)
				aAdd(aDatSacado, SA1->A1_ESTC)										// Estado
			Else
				aAdd(aDatSacado, SA1->A1_EST)										// Estado
			EndIf
			_xCEPBANRI:=SA1->A1_CEP
			
			If !Empty(SA1->A1_CEPC)
				aAdd(aDatSacado, LEFT(SA1->A1_CEPC,5)+"-"+RIGHT(SA1->A1_CEPC,3))	// CEP
				_xCEPBANRI:=SA1->A1_CEPC
			Else
				aAdd(aDatSacado, LEFT(SA1->A1_CEP,5)+"-"+RIGHT(SA1->A1_CEP,3))		// CEP
				_xCEPBANRI:=SA1->A1_CEP
			EndIf
			aAdd(aDatSacado, _xCGCCPF)
			
			CB_RN := CODIGOBARRAS()
			
			oDuplic:StartPage()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ BOX: Inciais Padrões				                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oDuplic:Box(0030 + _x, 0015, 0130 + _x, 0550)
			oDuplic:Box(0160 + _x, 0015, 0430 + _x, 0550)
			oDuplic:Box(0490 + _x, 0015, 0765 + _x, 0550)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tracejados Entre Comprovantes                         				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Entrega
			for _j := 15 to 550 step 2
				oDuplic:Say( 0135 + _x ,_j + _x, "-",oFont07)
			next _j
			
			//Recibo Sacado
			for _j := 15 to 550 step 2
				oDuplic:Say( 0470 + _x ,_j + _x, "-",oFont07)
			next _j
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ BOX: Comprovante de Entrega                         				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			oDuplic:Line(0013+ _x, 0120, 0030+ _x, 0120)
			oDuplic:Line(0013+ _x, 0170, 0030+ _x, 0170)
			oDuplic:Line(0105+ _x, 0350, 0105+ _x, 0550)
			oDuplic:Line(0030+ _x, 0350, 0130+ _x, 0350)
			
			oDuplic:Line(105+ _x, 0430, 0130+ _x, 0430)
			oDuplic:Line(105+ _x, 0480, 0130+ _x, 0480)
			
			oDuplic:SayBitMap(0008+ _x,0018,aBitMap[2], 50, 20)
			
			oDuplic:Say(0025+ _x, 0470, "Comprovante de Entrega",oFont07N)
			oDuplic:Say(0040+ _x, 0018, "Beneficiário",oFont07)
			
			IF MV_PAR05 == '237' .and. ALLTRIM(SEE->EE_CONTA) == '10813'
				oDuplic:Say(0050+ _x, 0018 ,"RED S.A 			 CNPJ 67.915.785/0001-01  ",oFont10)
				oDuplic:Say(060+ _x, 0018 ,"AV. Cidade Jardim 400 - 14º and. São Paulo/SP"	,oFont07)
			else
				
				oDuplic:Say(0050+ _x, 0018 ,aDadosEmp[1]   ,oFont10)
				oDuplic:Say(0060+ _x, 0018 ,aDadosEmp[6]   ,oFont10)
			endif
			
			oDuplic:Say(0070+ _x, 0018, "Pagador",oFont07)
			oDuplic:Say(0080+ _x, 0018 ,left(aDatSacado[1],55) + " (" + aDatSacado[2] + ")" 		,oFont10)
			oDuplic:Say(0090+ _x, 0018, "Data de Vencimento",oFont07)
			oDuplic:Say(0100+ _x, 0018 ,substr(Dtos(aDadosTit[4]),7,2)+"/"+substr(Dtos(aDadosTit[4]),5,2)+"/"+substr(Dtos(aDadosTit[4]),1,4),oFont10)
			oDuplic:Say(0090+ _x, 0100, "Nro. Documento",oFont07)
			oDuplic:Say(0100+ _x, 0100 ,aDadosTit[1]                              		,oFont10)
			oDuplic:Say(0090+ _x, 0200, "Moeda",oFont07)
			oDuplic:Say(0100+ _x, 0200 ,"R$"                              		,oFont10)
			oDuplic:Say(0090+ _x, 0280, "Valor",oFont07)
			oDuplic:Say(0100+ _x, 0280 ,alltrim(Tran(aDadosTit[5],"@E 9,999,999.99")) 	,oFont10)
			
			oDuplic:Say(0110+ _x, 0018, "Agencia/ Cod. Beneficiário",oFont07)
			
			if mv_par05 = '748'
				oDuplic:Say(0120+ _x, 0018 ,Substr(aDadosBanco[5], 1,4)+ "." + Substr(aDadosBanco[5], 5,2) + "." + Substr(aDadosBanco[5], 7,5) ,oFont10)
			elseif mv_par05 = '001' .or. mv_par05 = '237'
				oDuplic:Say(0120+ _x, 0018 ,aDadosBanco[3]+"/"+ aDadosBanco[4],oFont10)
			elseif mv_par05 = '104'
				oDuplic:Say(0120+ _x, 0018 ,Substr(aDadosBanco[3],1,4)+"/"+ substr(aDadosBanco[5],1,6) +"-" + substr(aDadosBanco[5],7,1),oFont10)
			ElseIf mv_par05 = '422'
				
				oDuplic:Say(0120+ _x, 0018 , Left(GetNewPar("MV_ZAGITSF", "1248"), 3) + "-" + Right(GetNewPar("MV_ZAGITSF", "1248"), 1) + "/" + Left(AllTrim(aDadosBanco[5]), 4) + "-" + Right(AllTrim(aDadosBanco[5]), 1), oFont10)
				
			else
				oDuplic:Say(0120+ _x, 0018 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
			endif
			
			
			oDuplic:Say(0110+ _x, 0150, "Nosso Numero",oFont07)
			if aDadosBanco[1] == '104'
				
				oDuplic:Say(0120+ _x, 0150 ,substr(aDadosTit[6],1,17) +"-"+substr(aDadosTit[6],18) ,oFont10)
				
			else
				oDuplic:Say(0120+ _x, 0150 ,IIF(aDadosBanco[1]=='341' .Or. aDadosBanco[1]=='422',left(aDadosTit[6],3)+'/'+substr(aDadosTit[6],4),aDadosTit[6]),oFont10)
			endif
			
			oDuplic:Say(0040+ _x, 0355, "MOTIVOS DE NÃO ENTREGA(para uso do entregador)",oFont07)
			oDuplic:Say(0060+ _x, 0355, "[  ] Mudou-se",oFont07)
			oDuplic:Say(0080+ _x, 0355, "[  ] Recusado",oFont07)
			oDuplic:Say(0100+ _x, 0355, "[  ] Desconhecido",oFont07)
			
			oDuplic:Say(0060+ _x, 0400, "[  ] Ausente",oFont07)
			oDuplic:Say(0080+ _x, 0400, "[  ] Não Procurado",oFont07)
			oDuplic:Say(0100+ _x, 0400, "[  ] Endereço Insuficiente",oFont07)
			
			oDuplic:Say(0060+ _x, 0465, "[  ] Não Existe o Número",oFont07)
			oDuplic:Say(0080+ _x, 0465, "[  ] Falecido",oFont07)
			oDuplic:Say(0100+ _x, 0465, "[  ] Outros (anotar no verso)",oFont07)
			
			oDuplic:Say(0110+ _x, 0355, "Recebí(emos) o bloqueto",oFont07)
			oDuplic:Say(0120+ _x, 0355, "com os dados ao lado.",oFont07)
			
			oDuplic:Say(0110+ _x, 0435, "Data",oFont07)
			oDuplic:Say(0110+ _x, 0485, "Assinatura",oFont07)
			
			
			if mv_par05=='001'
				oDuplic:Say(0028 + _x , 0125, '001-9' ,oFont24 )
				oDuplic:Say(0158 + _x , 0125, '001-9' ,oFont24 )
				oDuplic:Say(0488 + _x , 0125, '001-9' ,oFont24 )
			elseif mv_par05=='341' .Or. MV_PAR05 == '422'
				oDuplic:Say(0028 + _x , 0125, '341-7' ,oFont24 )
				//oDuplic:Say(0158 + _x , 0125, '341-7' ,oFont24 )
				oDuplic:Say(0488 + _x , 0125, '341-7' ,oFont24 )
				
				If MV_PAR05 == '422'
					
					oDuplic:Say(0488 + _x, 0025, "Banco Itaú S.A.", oFont12B)
					
				EndIf
				
			elseif mv_par05=='041'
				oDuplic:Say(0028 + _x, 0125, '041-8' ,oFont24 )
				oDuplic:Say(0158 + _x, 0125, '041-8' ,oFont24 )
				oDuplic:Say(0488 + _x, 0125, '041-8' ,oFont24 )
			elseif mv_par05=='399'
				oDuplic:Say(0028 + _x, 0125, '399-9' ,oFont24 )
				oDuplic:Say(0158 + _x , 0125, '399-9' ,oFont24 )
				oDuplic:Say(0488 + _x, 0125, '399-9' ,oFont24 )
			elseif mv_par05=='237'
				oDuplic:Say(0028 + _x, 0125, '237-2' ,oFont24 )
				oDuplic:Say(0158 + _x , 0125, '237-2' ,oFont24 )
				oDuplic:Say(0488 + _x, 0125, '237-2' ,oFont24 )
			elseif mv_par05=='033'
				oDuplic:Say(0028 + _x , 0125, '033-7' ,oFont24 )
				oDuplic:Say(0158 + _x , 0125, '033-7' ,oFont24 )
				oDuplic:Say(0488 + _x , 0125, '033-7' ,oFont24 )
			elseif mv_par05=='748'
				oDuplic:Say(0028 + _x , 0125, '748-X' ,oFont24 )
				oDuplic:Say(0158 + _x , 0125, '748-X' ,oFont24 )
				oDuplic:Say(0488 + _x , 0125, '748-X' ,oFont24 )
			elseif mv_par05=='104'
				oDuplic:Say(0028 + _x , 0125, '104-0' ,oFont24 )
				oDuplic:Say(0158 + _x , 0125, '104-0' ,oFont24 )
				oDuplic:Say(0488 + _x , 0125, '104-0' ,oFont24 )
				
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³  BOX: Recibo do Sacado                           				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If MV_PAR05 == '422' // Adicionado layout específico para quando for Banco SAFRA com praça Itaú
				
				oDuplic:SayBitMap(0140+ _x,0017,aBitmap[1], 60, 18)
				
				oDuplic:Say(0150+ _x, 0025, "Banco Safra S.A.", oFont12B)
				
				oDuplic:Say(0150+ _x, 0470, "Recibo do Pagador",oFont07N)
				
				//-----------------------
				
				oDuplic:Line(0180 + _x, 0015, 0180 + _x, 0550) // linha 1
				
				oDuplic:Say(0165 + _x, 0017, "Beneficiário",oFont07)
				
				oDuplic:Say(0177 + _x, 0017 , AllTrim(aDadosEmp[1]) + " | " +  AllTrim(SM0->M0_CGC) , oFont10)
				
				oDuplic:Line(0160 + _x, 0290, 0180 + _x, 0290) // coluna 1 linha 1
				
				oDuplic:Say(0165 + _x, 0292, "Nosso Número", oFont07)
				
				oDuplic:Say(0177 + _x, 0297, Left(aDadosTit[6], 3) + '/' + SubStr(aDadosTit[6], 4), oFont10)
				
				oDuplic:Line(0160 + _x, 0420, 0180 + _x, 0420) // coluna 2 linha 1
				
				oDuplic:Say(0165 + _x, 0424, "Vencimento",oFont07)
				
				oDuplic:Say(0177 + _x, 0430, DToC(aDadosTit[4]), oFont10)
				
				//-----------------------
				
				oDuplic:Line(0200 + _x, 0015, 0200 + _x, 0550) // linha 2
				
				oDuplic:Say(0185+ _x, 0017, "Data do Documento",oFont07)
				
				oDuplic:Say(0197 + _x, 0017, DToC(aDadosTit[2]), oFont10)
				
				oDuplic:Line(0180 + _x, 0110, 0200 + _x, 0110) // coluna 1 linha 1
				
				oDuplic:Say(0185 + _x, 0112, "Número do Documento",oFont07)
				
				oDuplic:Say(0197 + _x, 0114, aDadosTit[1], oFont10)
				
				oDuplic:Line(0180 + _x, 0210, 0200 + _x, 0210) // coluna 2 linha 1
				
				oDuplic:Say(0185 + _x, 0212, "Carteira", oFont07)
				
				oDuplic:Say(0197 + _x, 0214, AllTrim(SEE->EE_CODCART), oFont10)
				
				oDuplic:Line(0180 + _x, 0290, 0200 + _x, 0290) // coluna 3 linha 1
				
				oDuplic:Say(0185 + _x, 0292, "Agência/Cod Beneficiário",oFont07)
				
				oDuplic:Say(0197 + _x, 0294 , Left(GetNewPar("MV_ZAGITSF", "1248"), 3) + "-" + Right(GetNewPar("MV_ZAGITSF", "1248"), 1) + "/" + Left(AllTrim(aDadosBanco[5]), 4) + "-" + Right(AllTrim(aDadosBanco[5]), 1), oFont10)
				
				oDuplic:Line(0180 + _x, 0420, 0200 + _x, 0420) // coluna 4 linha 1
				
				oDuplic:Say(0185 + _x, 0424, "Valor",oFont07)
				
				oDuplic:Say(0197 + _x, 0426, alltrim(Tran(aDadosTit[5],"@E 9,999,999.99")), oFont10)
				
				//-----------------------
				
				oDuplic:Line(0220 + _x, 0015, 0220 + _x, 0550) // linha 3
				
				oDuplic:Say(0205 + _x, 0017, "Pagador",oFont07)
				
				oDuplic:Say(0217 + _x, 0017 , aDatSacado[1] + " (" + aDatSacado[2] + ")" + SPACE(5) + aDatSacado[7], oFont10)
				
				//-----------------------
				
				oDuplic:Say(0225 + _x, 0017, "INSTRUÇÕES (Todas as informações deste bloqueto são de exclusiva responsabilidade do Sacador/Avalista)", oFont07n)
				
				If !Empty(cMsgEmiss)
					
					oDuplic:Say(0240 + _x, 0017, cMsgEmiss, oFont06)
					
				EndIf
				
				oDuplic:Say(0260 + _x, 0017, AllTrim(MV_PAR09), oFont07n)
				
				if !empty(SEE->EE_FORMEN1)
					oDuplic:Say(0275+ _x, 0017, SEE->EE_FORMEN1,oFont07n)
				endif
				if !empty(SEE->EE_FORMEN2)
					oDuplic:Say(0285+ _x, 0017, SEE->EE_FORMEN2,oFont07n)
				endif
				if !empty(SEE->EE_FOREXT1)
					oDuplic:Say(0300+ _x, 0017, SEE->EE_FOREXT1,oFont07n)
				endif
				if !empty(SEE->EE_FOREXT2)
					oDuplic:Say(0315+ _x, 0017, SEE->EE_FOREXT2,oFont07n)
				endif
				
				oDuplic:Say(0330 + _x, 0017, "* ESTE BOLETO REPRESENTA DUPLICATA CEDIDA FIDUCIARIAMENTE AO BANCO SAFRA S/A, FICANDO ", oFont07n)
				oDuplic:Say(0340 + _x, 0017, " VEDADO O PAGAMENTO DE QUALQUER OUTRA FORMA QUE NÃO ATRAVÉS DO PRESENTE BOLETO. ", oFont07n)
				
			Else
				
				oDuplic:Say(0158 + _x, 0200 ,CB_RN[2], oFont12)
				
				oDuplic:Line(0143+ _x, 0120, 0160+ _x, 0120)
				oDuplic:Line(0143+ _x, 0170, 0160+ _x, 0170)
				
				
				oDuplic:Line(0180+ _x, 0015, 0180+ _x, 0550)
				oDuplic:Line(0200+ _x, 0015, 0200+ _x, 0550)
				
				oDuplic:Line(0240+ _x, 0100, 0200+ _x, 0100)
				
				oDuplic:Line(0240+ _x, 0150, 0220+ _x, 0150)
				oDuplic:Line(0220+ _x, 0270, 0200+ _x, 0270)
				
				oDuplic:Line(0240+ _x, 0320, 0200+ _x, 0320)
				oDuplic:Line(0240+ _x, 0210, 0200+ _x, 0210)
				
				oDuplic:Line(0220+ _x, 0015, 0220+ _x, 0550)
				oDuplic:Line(0240+ _x, 0015, 0240+ _x, 0550)
				
				oDuplic:Line(0260+ _x, 0420, 0260+ _x, 0550)
				oDuplic:Line(0280+ _x, 0420, 0280+ _x, 0550)
				oDuplic:Line(0300+ _x, 0420, 0300+ _x, 0550)
				oDuplic:Line(0320+ _x, 0420, 0320+ _x, 0550)
				
				oDuplic:Line(0160+ _x, 0420, 0340+ _x, 0420)
				oDuplic:Line(0340+ _x, 0015, 0340+ _x, 0550)
				
				oDuplic:Line(0200+ _x, 0045, 0180+ _x, 0045)
				
				oDuplic:SayBitMap(0140+ _x,0017,aBitmap[1], 60, 18)
				
				oDuplic:Say(0140+ _x, 0470, "Recibo do Pagador",oFont07N)
				
				oDuplic:Say(0165+ _x, 0017, "Local de Pagamento",oFont07)
				
				if mv_par05 == '041'
					oDuplic:Say(0175+ _x, 0017 ,_CepBR(_xCEPBANRI),oFont10)
				Elseif mv_par05 == '399'
					oDuplic:Say(0175+ _x, 0017 ,"Pagar preferencialmente em agencias HSBC" 	,oFont10)
				Elseif  mv_par05 == '237'
					
					if  ALLTRIM(SEE->EE_CONTA) == '10813'
						oDuplic:Say(0175+ _x, 0017 ,"Pagável preferencialmente na Rede Bradesco ou no Bradesco Expresso"   ,oFont10)
					else
						oDuplic:Say(0175+ _x, 0017 ,"Pagável preferencialmente nas agencias BRADESCO"   ,oFont10)
					endif
				Elseif  mv_par05 == '341' .Or. mv_par05 == '422'
					oDuplic:Say(0175+ _x, 0017 ,"Até o vencimento pagável em qualquer banco. Após o vencimento, somente no ITAÚ."   ,oFont10)
				Elseif  mv_par05 == '033'
					oDuplic:Say(0175+ _x, 0017 ,"Pagável preferencialmente no Grupo Santander."   ,oFont10)
				Elseif  mv_par05 == '748'
					oDuplic:Say(0175+ _x, 0017 ,"Pagável preferencialmente nas Coop. de Crédito do Sicredi"   ,oFont10)
				Elseif  mv_par05 == '104'
					oDuplic:Say(0175+ _x, 0017 ,"Preferencialmente nas Casas Lotéricas até o valor limite"   ,oFont10)
				else
					oDuplic:Say(0175+ _x, 0017 ,"Pagável em Qualquer Banco até o Vencimento" 	,oFont10)
				endif
				
				
				oDuplic:Say(0165+ _x, 0423, "Vencimento",oFont07)
				oDuplic:Say(0175+ _x, 0423 ,substr(Dtos(aDadosTit[4]),7,2)+"/"+substr(Dtos(aDadosTit[4]),5,2)+"/"+substr(Dtos(aDadosTit[4]),1,4),oFont10)
				oDuplic:Say(0193+ _x, 0017, "Beneficiário",oFont07)
				IF MV_PAR05 == '237' .and. ALLTRIM(SEE->EE_CONTA) == '10813'
					oDuplic:Say(0188+ _x, 0050 ,"RED S.A 			 CNPJ 67.915.785/0001-01  ",oFont10)
					oDuplic:Say(0198+ _x, 0050 ,"AV. Cidade Jardim 400 - 14º and. São Paulo/SP"	,oFont07)
				else
					oDuplic:Say(0188+ _x, 0050 ,aDadosEmp[1]               ,oFont10)
					oDuplic:Say(0198+ _x, 0050 ,aDadosEmp[6] +"|"+  alltrim(SM0->M0_ENDCOB) +" - "+ AllTrim(SM0->M0_BAIRCOB)+" - "+AllTrim(SM0->M0_CIDCOB)+" - "+SM0->M0_ESTCOB + " - "  + Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3)	,oFont07)
				endif
				oDuplic:Say(0185+ _x, 0423, "Agencia/Cod. Beneficiário",oFont07)
				
				if mv_par05 = '748'
					oDuplic:Say(0195+ _x, 0423 ,Substr(aDadosBanco[5], 1,4)+ "." + Substr(aDadosBanco[5], 5,2) + "." + Substr(aDadosBanco[5], 7,5) ,oFont10)
				elseif mv_par05 = '001' .or. mv_par05 = '237' .or. mv_par05 = '341'
					oDuplic:Say(0195+ _x, 0423 ,aDadosBanco[3]+"/"+ aDadosBanco[4],oFont10)
				elseif mv_par05 = '104'
					oDuplic:Say(0195+ _x, 0423 , Substr(aDadosBanco[3],1,4)+"/"+ substr(aDadosBanco[5],1,6) +"-" + substr(aDadosBanco[5],7,1),oFont10)
					
				else
					oDuplic:Say(0195+ _x, 0423 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
				endif
				
				oDuplic:Say(0205+ _x, 0017, "Data Documento",oFont07)
				oDuplic:Say(0215+ _x, 0017 ,substr(Dtos(aDadosTit[2]),7,2)+"/"+substr(Dtos(aDadosTit[2]),5,2)+"/"+substr(Dtos(aDadosTit[2]),1,4)                        		,oFont10)
				
				oDuplic:Say(0205+ _x, 0103, "Nro. Documento",oFont07)
				oDuplic:Say(0215+ _x, 0103 ,aDadosTit[1]                                	,oFont10)
				
				oDuplic:Say(0205+ _x, 0215, "Espécie Doc.",oFont07)
				oDuplic:Say(0215+ _x, 0215 ,'DM'		                                	,oFont10)
				
				oDuplic:Say(0205+ _x, 0277, "Aceite",oFont07)
				oDuplic:Say(0215+ _x, 0277 ,"N"                                       ,oFont10)
				
				oDuplic:Say(0205+ _x, 0323, "Data do Processamento",oFont07)
				oDuplic:Say(0215+ _x, 0323 ,substr(Dtos(aDadosTit[7]),7,2)+"/"+substr(Dtos(aDadosTit[7]),5,2)+"/"+substr(Dtos(aDadosTit[7]),1,4)                        		,oFont10)
				
				oDuplic:Say(0205+ _x, 0423, "Nosso Numero",oFont07)
				
				If(aDadosBanco[1]=='341' .Or. aDadosBanco[1]=='422')
					oDuplic:Say(0215+ _x, 0423 ,left(aDadosTit[6],3)+'/'+substr(aDadosTit[6],4),oFont10)
				Elseif(aDadosBanco[1]=='237')
					oDuplic:Say(0215+ _x, 0423 ,substr(aDadosTit[6],1,2)+'/'+substr(aDadosTit[6],3),oFont10)
				elseif aDadosBanco[1]=='104'
					oDuplic:Say(0215+ _x, 0423 ,Substr(aDadosTit[6], 1,17) + "-" + Substr(aDadosTit[6],18) ,oFont10)
				else
					oDuplic:Say(0215+ _x, 0423 ,aDadosTit[6],oFont10)
				Endif
				
				
				oDuplic:Say(0225+ _x, 0017, "Uso do Banco",oFont07)
				oDuplic:Say(0225+ _x, 0103, "Carteira",oFont07)
				If (aDadosBanco[1]!='237')
					if aDadosBanco[1] =='104'
						oDuplic:Say(0235+ _x , 0103 ,"RG"            ,oFont10)
					else
						oDuplic:Say(0235+ _x , 0103 ,SEE->EE_CODCART + IIF(!Empty(SEE->EE_VARCART),"/" + SEE->EE_VARCART,"")            ,oFont10)
					endif
				else
					oDuplic:Say(0235+ _x , 0103 ,SEE->EE_CODCART 	            ,oFont10)
				endif
				
				oDuplic:Say(0225+ _x, 0153, "Moeda",oFont07)
				oDuplic:Say(0235+ _x, 0153 ,"R$"                                        	,oFont10)
				
				oDuplic:Say(0225+ _x, 0213, "Quantidade",oFont07)
				oDuplic:Say(0225+ _x, 0323, "Valor",oFont07)
				oDuplic:Say(0225+ _x, 0423, "(=) Valor do Documento",oFont07)
				oDuplic:Say(0235+ _x, 0423 ,Transform(aDadosTit[5],"@E 9,999,999.99")   	,oFont10)
				
				oDuplic:Say(0245+ _x, 0017, "Instruções/Texto de Responsabilidade do Beneficiário",oFont07n)
				
				If !Empty(cMsgEmiss)
					
					oDuplic:Say(0260 + _x, 0017, cMsgEmiss, oFont07n)
					
				EndIf
				
				If(aDadosBanco[1]!='001')
					//oDuplic:Say( 0265 + _x, 0017, "Cobrar juros de: R$" + Transform((((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)* 0.03) / 30),"@E 9,999,999.99") + " ao dia.",oFont07n)
				endif
				
				oDuplic:Say(0280+ _x, 0017, alltrim(MV_PAR09)		,oFont07n)
				if !empty(SEE->EE_FORMEN1)
					oDuplic:Say(0295+ _x, 0017, SEE->EE_FORMEN1,oFont07n)
				endif
				if !empty(SEE->EE_FORMEN2)
					oDuplic:Say(0305+ _x, 0017, SEE->EE_FORMEN2,oFont07n)
				endif
				if !empty(SEE->EE_FOREXT1)
					oDuplic:Say(0315+ _x, 0017, SEE->EE_FOREXT1,oFont07n)
				endif
				if !empty(SEE->EE_FOREXT2)
					oDuplic:Say(0325+ _x, 0017, SEE->EE_FOREXT2,oFont07n)
				endif
				
				
				if MV_par05 == "041"
					oDuplic:Say(0340+ _x, 0017, "SAC BANRISUL - 0800 646 1515    OUVIDORIA BANRISUL - 0800 644 2200",oFont07n)
				elseif MV_par05 == "104"
					oDuplic:Say(0320+ _x, 0017, "SAC CAIXA: 0800 726 0101 (informações, reclamações, sugestões e elogios).",oFont07n)
					oDuplic:Say(0330+ _x, 0017, "Para pessoas com deficiência auditiva ou de fala: 0800 726 2492. ",oFont07n)
					oDuplic:Say(0330+ _x, 0017, "Ouvidoria: 0800 725 7474.",oFont07n)
				endif
				
				
				oDuplic:Say(0245+ _x, 0423, "(-) Desconto/Abatimento",oFont07)
				oDuplic:Say(0255+ _x, 0423 ,iif((aDadosTit[5] * SE1->E1_DESCFIN ) / 100 == 0, "" , Transform( (aDadosTit[5] * SE1->E1_DESCFIN ) / 100 ,"@E 9,999,999.99") )    	,oFont10)
				oDuplic:Say(0265+ _x, 0423, "(-) Outras Deduções",oFont07)
				oDuplic:Say(0285+ _x, 0423, "(+) Mora/Multa/Juros",oFont07)
				oDuplic:Say(0305+ _x, 0423, "(+) Outros Acréscimos",oFont07)
				oDuplic:Say(0325+ _x, 0423, "(=) Valor Cobrado",oFont07)
				
				oDuplic:Say(0345+ _x, 0017, "Pagador",oFont07)
				oDuplic:Say(0355+ _x, 0017 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont10)
				oDuplic:Say(0365+ _x, 0017 ,aDatSacado[3]                                                ,oFont10)
				oDuplic:Say(0375+ _x, 0017 ,aDatSacado[4]+" - "+aDatSacado[5]                            ,oFont10)
				oDuplic:Say(0385+ _x, 0017 ,aDatSacado[6]                                                ,oFont10)
				
				oDuplic:Say(0400+ _x, 0017, "Sacador/Avalista",oFont07)
				IF MV_PAR05 == '237' .and. ALLTRIM(SEE->EE_CONTA) == '10813'
					oDuplic:Say(0410+ _x, 0017 ,aDadosEmp[1]               ,oFont10)
					oDuplic:Say(0420+ _x, 0017 ,aDadosEmp[6] +"|"+  alltrim(SM0->M0_ENDCOB) +" - "+ AllTrim(SM0->M0_BAIRCOB)+" - "+AllTrim(SM0->M0_CIDCOB)+" - "+SM0->M0_ESTCOB + " - "  + Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3)	,oFont07)
				endif
				
				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³  BOX: Ficha de Compensação                             				  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oDuplic:Line(0473+ _x, 0120, 0490+ _x, 0120)
			oDuplic:Line(0473+ _x, 0170, 0490+ _x, 0170)
			
			
			oDuplic:Line(0510+ _x, 0015, 0510+ _x, 0550)
			oDuplic:Line(0530+ _x, 0015, 0530+ _x, 0550)
			oDuplic:Line(0550+ _x, 0015, 0550+ _x, 0550)
			oDuplic:Line(0570+ _x, 0015, 0570+ _x, 0550)
			
			oDuplic:Line(0570+ _x, 0100, 0530+ _x, 0100)
			
			oDuplic:Line(0570+ _x, 0320, 0530+ _x, 0320)
			oDuplic:Line(0570+ _x, 0210, 0530+ _x, 0210)
			
			oDuplic:Line(0570+ _x, 0150, 0550+ _x, 0150)
			oDuplic:Line(0550+ _x, 0270, 0530+ _x, 0270)
			
			oDuplic:Line(0590+ _x, 0420, 0590+ _x, 0550)
			oDuplic:Line(0610+ _x, 0420, 0610+ _x, 0550)
			oDuplic:Line(0630+ _x, 0420, 0630+ _x, 0550)
			oDuplic:Line(0650+ _x, 0420, 0650+ _x, 0550)
			
			oDuplic:Line(0490+ _x, 0420, 0670+ _x, 0420)
			oDuplic:Line(0670+ _x, 0015, 0670+ _x, 0550)
			
			oDuplic:Line(0530+ _x, 0045, 0510+ _x, 0045)
			
			oDuplic:SayBitMap(0470+ _x,0017,aBitmap[1], 60, 18)
			
			oDuplic:Say(0495+ _x, 0017, "Local de Pagamento",oFont07)
			
			oDuplic:Say(0488 + _x, 0200 ,CB_RN[2]    ,oFont12)
			
			if mv_par05 == '041'
				oDuplic:Say(0505+ _x, 0017 ,_CepBR(_xCEPBANRI),oFont10)
			Elseif mv_par05 == '399'
				oDuplic:Say(0505+ _x, 0017 ,"Pagar preferencialmente em agencias HSBC" 	,oFont10)
			Elseif  mv_par05 == '237'
				if  ALLTRIM(SEE->EE_CONTA) == '10813'
					oDuplic:Say(0175+ _x, 0017 ,"Pagável preferencialmente na Rede Bradesco ou no Bradesco Expresso"   ,oFont10)
				else
					oDuplic:Say(0505+ _x, 0017 ,"Pagável preferencialmente nas agencias BRADESCO"   ,oFont10)
				endif
			Elseif  mv_par05 == '341' .Or. mv_par05 == '422'
				oDuplic:Say(0505+ _x, 0017 ,"Até o vencimento pagável em qualquer banco. Após o vencimento, somente no ITAÚ."   ,oFont10)
			Elseif  mv_par05 == '033'
				oDuplic:Say(0505+ _x, 0017 ,"Pagável preferencialmente no Grupo Santander."   ,oFont10)
			Elseif  mv_par05 == '748'
				oDuplic:Say(0505+ _x, 0017 ,"Pagável preferencialmente nas Coop. de Crédito do Sicredi"   ,oFont10)
			Elseif  mv_par05 == '104'
				oDuplic:Say(0505+ _x, 0017 ,"Preferencialmente nas Casas Lotéricas até o valor limite"   ,oFont10)
			else
				oDuplic:Say(0505+ _x, 0017 ,"Pagável em Qualquer Banco até o Vencimento" 	,oFont10)
			endif
			
			oDuplic:Say(0495+ _x, 0423, "Vencimento",oFont07)
			oDuplic:Say(0505+ _x, 0423 ,substr(Dtos(aDadosTit[4]),7,2)+"/"+substr(Dtos(aDadosTit[4]),5,2)+"/"+substr(Dtos(aDadosTit[4]),1,4),oFont10)
			oDuplic:Say(0523+ _x, 0017, "Beneficiário",oFont07)
			If MV_PAR05 == '422'
				oDuplic:Say(0523+ _x, 0050 ,"BANCO SAFRA S/A       CNPJ: 0581607890001/28",oFont10)
			ElseIf MV_PAR05 == '237' .and. ALLTRIM(SEE->EE_CONTA) == '10813'
				oDuplic:Say(0523+ _x, 0050 ,"RED S.A 			 CNPJ 67.915.785/0001-01  ",oFont10)
				oDuplic:Say(0528+ _x, 0050 ,"AV. Cidade Jardim 400 - 14º and. São Paulo/SP"	,oFont07)
				
			Else
				oDuplic:Say(0518+ _x, 0050 ,aDadosEmp[1]               ,oFont10)
				oDuplic:Say(0528+ _x, 0050 ,aDadosEmp[6] +"|"+  alltrim(SM0->M0_ENDCOB) +" - "+ AllTrim(SM0->M0_BAIRCOB)+" - "+AllTrim(SM0->M0_CIDCOB)+" - "+SM0->M0_ESTCOB + " - "  + Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3)	,oFont07)
			EndIf
			oDuplic:Say(0515+ _x, 0423, "Agencia/Cod. Beneficiário",oFont07)
			
			if mv_par05 = '748'
				oDuplic:Say(0525+ _x, 0423 ,Substr(aDadosBanco[5], 1,4)+ "." + Substr(aDadosBanco[5], 5,2) + "." + Substr(aDadosBanco[5], 7,5) ,oFont10)
			elseif mv_par05 = '001' .or. mv_par05 = '237' .or. mv_par05 = '341'
				oDuplic:Say(0525+ _x, 0423 ,aDadosBanco[3]+"/"+ aDadosBanco[4],oFont10)
			elseif mv_par05 = '104'
				oDuplic:Say(0525+ _x, 0423 ,Substr(aDadosBanco[3],1,4)+"/"+ substr(aDadosBanco[5],1,6) +"-" + substr(aDadosBanco[5],7,1),oFont10)
			ElseIf MV_PAR05 == '422'
				oDuplic:Say(0525+ _x, 0423 , Left(GetNewPar("MV_ZAGITSF", "1248"), 3) + "-" + Right(GetNewPar("MV_ZAGITSF", "1248"), 1) + "/" + Left(AllTrim(aDadosBanco[5]), 4) + "-" + Right(AllTrim(aDadosBanco[5]), 1), oFont10)
			else
				oDuplic:Say(0525+ _x, 0423 ,aDadosBanco[3]+"/"+ aDadosBanco[5],oFont10)
			endif
			oDuplic:Say(0535+ _x, 0017, "Data Documento",oFont07)
			oDuplic:Say(0545+ _x, 0017 ,substr(Dtos(aDadosTit[2]),7,2)+"/"+substr(Dtos(aDadosTit[2]),5,2)+"/"+substr(Dtos(aDadosTit[2]),1,4)                        		,oFont10)
			oDuplic:Say(0535+ _x, 0103, "Nro. Documento",oFont07)
			oDuplic:Say(0545+ _x, 0103 ,aDadosTit[1]                                	,oFont10)
			oDuplic:Say(0535+ _x, 0213, "Espécie Doc.",oFont07)
			oDuplic:Say(0545+ _x, 0213 ,'DM'		                                	,oFont10)
			oDuplic:Say(0535+ _x, 0277, "Aceite",oFont07)
			oDuplic:Say(0545+ _x, 0277 ,"N"                                       ,oFont10) //Aqui
			oDuplic:Say(0535+ _x, 0323, "Data do Processamento",oFont07)
			oDuplic:Say(0545+ _x, 0323 ,substr(Dtos(aDadosTit[7]),7,2)+"/"+substr(Dtos(aDadosTit[7]),5,2)+"/"+substr(Dtos(aDadosTit[7]),1,4)                        		,oFont10)
			oDuplic:Say(0535+ _x, 0423, "Nosso Numero",oFont07)
			
			If(aDadosBanco[1]=='341' .Or. aDadosBanco[1]=='422')
				oDuplic:Say(0545+ _x, 0423 ,left(aDadosTit[6],3)+'/'+substr(aDadosTit[6],4),oFont10)
			Elseif(aDadosBanco[1]=='237')
				oDuplic:Say(0545+ _x, 0423 ,substr(aDadosTit[6],1,2)+'/'+substr(aDadosTit[6],3),oFont10)
			elseif aDadosBanco[1]=='104'
				oDuplic:Say(0545+ _x, 0423 ,Substr(aDadosTit[6], 1,17) + "-" + Substr(aDadosTit[6],18) ,oFont10)
			else
				oDuplic:Say(0545+ _x, 0423 ,aDadosTit[6],oFont10)
			Endif
			
			oDuplic:Say(0555+ _x, 0017, "Uso do Banco",oFont07)
			oDuplic:Say(0555+ _x, 0103, "Carteira",oFont07)
			If aDadosBanco[1]=='422'
				oDuplic:Say(0565+ _x, 0103 ,SEE->EE_CODCART             ,oFont10)
			ElseIf(aDadosBanco[1]!='237')
				if aDadosBanco[1] =='104'
					oDuplic:Say(0565+ _x , 0103 ,"RG"            ,oFont10)
				else
					oDuplic:Say(0565+ _x, 0103 ,SEE->EE_CODCART + IIF (!Empty(SEE->EE_VARCART),"/" + SEE->EE_VARCART,"")             ,oFont10)
				endif
			else
				oDuplic:Say(0565+ _x, 0103 ,SEE->EE_CODCART              ,oFont10)
			endif
			
			oDuplic:Say(0555+ _x, 0153, "Moeda",oFont07)
			oDuplic:Say(0565+ _x, 0153 ,"R$"                                        	,oFont10)
			oDuplic:Say(0555+ _x, 0213, "Quantidade",oFont07)
			oDuplic:Say(0555+ _x, 0323, "Valor",oFont07)
			oDuplic:Say(0555+ _x, 0423, "(=) Valor do Documento",oFont07)
			oDuplic:Say(0565+ _x, 0423 ,Transform(aDadosTit[5],"@E 9,999,999.99")   	,oFont10)
			
			If MV_PAR05 == '422'
				
				oDuplic:Say(0575 + _x, 0017, "INSTRUÇÕES (Todas as informações deste bloqueto são de exclusiva responsabilidade do Sacador/Avalista)", oFont07n)
				
			Else
				
				oDuplic:Say(0575+ _x, 0017, "Instruções/Texto de Responsabilidade do Beneficiário",oFont07n)
				
			EndIf
			
			If(aDadosBanco[1]!='001')
				//oDuplic:Say(0595+ _x, 0017, "Cobrar juros de: R$"+ Transform((((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)* 0.03) / 30),"@E 9,999,999.99") + " ao dia.",oFont07n)
			endif
			
			If !Empty(cMsgEmiss)
				
				oDuplic:Say(0590 + _x, 0017, cMsgEmiss, oFont06)
				
			EndIf
			
			oDuplic:Say(0610+ _x, 0017, alltrim(MV_PAR09),oFont07n)
			if !empty(SEE->EE_FORMEN1)
				oDuplic:Say(0625+ _x, 0017, SEE->EE_FORMEN1,oFont07n)
			endif
			if !empty(SEE->EE_FORMEN2)
				oDuplic:Say(0635+ _x, 0017, SEE->EE_FORMEN2,oFont07n)
			endif
			if !empty(SEE->EE_FOREXT1)
				oDuplic:Say(0645+ _x, 0017, SEE->EE_FOREXT1,oFont07n)
			endif
			if !empty(SEE->EE_FOREXT2)
				oDuplic:Say(0655+ _x, 0017, SEE->EE_FOREXT2,oFont07n)
			endif
			
			if MV_par05 == "041"
				oDuplic:Say(0670+ _x, 0017, "SAC BANRISUL - 0800 646 1515    OUVIDORIA BANRISUL - 0800 644 2200",oFont07n)
			elseif MV_par05 == "104"
				oDuplic:Say(0650+ _x, 0017, "SAC CAIXA: 0800 726 0101 (informações, reclamações, sugestões e elogios).",oFont07n)
				oDuplic:Say(0660+ _x, 0017, "Para pessoas com deficiência auditiva ou de fala: 0800 726 2492.",oFont07n)
				oDuplic:Say(0660+ _x, 0017, "Ouvidoria: 0800 725 7474.",oFont07n)
			endif
			
			oDuplic:Say(0575+ _x, 0423, "(-) Desconto/Abatimento",oFont07)
			oDuplic:Say(0585+ _x, 0423 ,iif((aDadosTit[5] * SE1->E1_DESCFIN ) / 100 == 0, "" , Transform( (aDadosTit[5] * SE1->E1_DESCFIN ) / 100 ,"@E 9,999,999.99") )  	,oFont10)
			oDuplic:Say(0595+ _x, 0423, "(-) Outras Deduções",oFont07)
			oDuplic:Say(0615+ _x, 0423, "(+) Mora/Multa/Juros",oFont07)
			oDuplic:Say(0635+ _x, 0423, "(+) Outros Acréscimos",oFont07)
			oDuplic:Say(0655+ _x, 0423, "(=) Valor Cobrado",oFont07)
			
			oDuplic:Say(0675+ _x, 0017, "Pagador",oFont07)
			
			oDuplic:Say(0685+ _x, 0017 ,aDatSacado[1]+" ("+aDatSacado[2]+")"+SPACE(15)+aDatSacado[7] ,oFont10)
			oDuplic:Say(0695+ _x, 0017 ,aDatSacado[3]                                                ,oFont10)
			oDuplic:Say(0705+ _x, 0017 ,aDatSacado[4]+" - "+aDatSacado[5]                            ,oFont10)
			oDuplic:Say(0715+ _x, 0017 ,aDatSacado[6]                                                ,oFont10)
			
			
			oDuplic:Say(0730+ _x, 0017, "Sacador/Avalista",oFont07)
			IF MV_PAR05 == '237' .and. ALLTRIM(SEE->EE_CONTA) == '10813'
				oDuplic:Say(0740+ _x, 0017 ,aDadosEmp[1]               ,oFont10)
				oDuplic:Say(0750+ _x, 0017 ,aDadosEmp[6] +"|"+  alltrim(SM0->M0_ENDCOB) +" - "+ AllTrim(SM0->M0_BAIRCOB)+" - "+AllTrim(SM0->M0_CIDCOB)+" - "+SM0->M0_ESTCOB + " - "  + Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3)	,oFont07)
			endif
			
			oDuplic:Say(0770+ _x, 0470, "Ficha de Compensação",oFont07N)
			oDuplic:Say(0770+ _x, 0380, "Autenticação Mecânica",oFont07)
			
			If MV_PAR05 == '422'
				oDuplic:FWMsBar("INT25", 0066 + _x, 0002, CB_RN[1], oDuplic, .F.,,, 0.025, 1.2,,,, .F.)
			Else
				oDuplic:Code128C(0820 + _x, 020,CB_RN[1], 53)
			EndIf
			
			If MV_PAR05 == '422'
				
				oDuplic:Say(0755 + _x, 90, AllTrim(aDadosEmp[1]) + " | " +  AllTrim(SM0->M0_CGC), oFont10)
				
			EndIf
			
			oDuplic:EndPage()
			
		endif
		
		MTRB->(dbSkip())
		
	Enddo
	MTRB->(dbgotop())
	
return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VALIDPERG ³ Autor ³ Claudio H. Ferreira  ³ Data ³10.06.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria perguntas no SX1. Se a pergunta ja existir, atualiza. ³±±
±±³          ³ Se houver mais perguntas no SX1 do que as definidas aqui,  ³±±
±±³          ³ deleta as excedentes do SX1.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg()
	local _aArea  := GetArea ()
	local _aRegs  := {}
	local _aHelps := {}
	local _i      := 0
	local _j      := 0
	
	_aRegs = {}
	//           GRUPO  ORDEM PERGUNT                           PERSPA PERENG VARIAVL   TIPO TAM DEC PRESEL GSC  VALID         VAR01       DEF01              DEFSPA1             DEFENG1             CNT01 VAR02 DEF02             DEFSPA2             DEFENG2            CNT02 VAR03 DEF03   DEFSPA3  DEFENG3  CNT03 VAR04 DEF04  DEFSPA4  DEFENG4  CNT04 VAR05 DEF05   DEFSPA5   DEFENG5  CNT05  F3   PYME   GRPSXG   HELP   PICTURE
	AADD(_aRegs,{cPerg, "01", "Prefixo de:                   ", "",    "",    "mv_ch1", "C", 03, 0,  0,     "G", "",           "mv_par01", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "02", "Prefixo até:                  ", "",    "",    "mv_ch2", "C", 03, 0,  0,     "G", "",           "mv_par02", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "03", "Título de:                    ", "",    "",    "mv_ch3", "C", 09, 0,  0,     "G", "",           "mv_par03", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "04", "Título até:                   ", "",    "",    "mv_ch4", "C", 09, 0,  0,     "G", "",           "mv_par04", "",                "",                 "",                 "",   "",   "",                "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "05", "Banco p/ Emissão:             ", "",    "",    "mv_ch5", "C", 03, 0,  0,     "G", "",           "mv_par05", "",				  "",                 "",                 "",   "",   "",          		 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "A64","S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "06", "Agência:                      ", "",    "",    "mv_ch6", "C", 05, 0,  0,     "G", "",           "mv_par06", "",                "",                 "",                 "",   "",   "",             	 "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "07", "Conta:                        ", "",    "",    "mv_ch7", "C", 10, 0,  0,     "G", "",           "mv_par07", "",           	  "",                 "",                 "",   "",   "",    			 "",                "",                "",   "",   "",	   "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "08", "Sub-Conta:                    ", "",    "",    "mv_ch8", "C", 03, 0,  0,     "G", "",           "mv_par08", "",                "",                 "",                 "",   "",   "",         	     "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	AADD(_aRegs,{cPerg, "09", "Mensagem Extra:               ", "",    "",    "mv_ch9", "C", 60, 0,  0,     "G", "",           "mv_par09", "",                "",                 "",                 "",   "",   "",   	         "",                "",                "",   "",   "",     "",      "",      "",   "",   "",    "",      "",      "",   "",   "",      "",      "",      "",   "",   "S",   "",	   "",    ""            })
	
	// Definicao de textos de help (versao 7.10 em diante): uma array para cada linha.
	_aHelps = {}
	//              Ordem   1234567890123456789012345678901234567890    1234567890123456789012345678901234567890    1234567890123456789012345678901234567890
	//AADD (_aHelps, {"01", {"                                        ", "                                        ", "                                        "}})
	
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _criaArqT  ³ Autor ³Cláudio H. Ferreira         ³ Data ³ 18/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Cria área de trabalho.                                            ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FBBOLTRS                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _criaArqT()
	
	Local aCampos		:= {}
	
	AADD(aCampos,{"OK", "C", 02, 0}) // CAMPO DE SELEÇÃO
	
	AADD(aCampos,{"STATUS", "C", 01, 0})
	
	aTam:=TamSX3 ("E1_NOMCLI")
	AADD(aCampos,{"Cliente",         aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("E1_PREFIXO")
	AADD(aCampos,{"Prefixo",    aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("E1_NUM")
	AADD(aCampos,{"Titulo",      aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("E1_PARCELA")
	AADD(aCampos,{"Parcela",         aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("E1_VALOR")
	AADD(aCampos,{"Valor",      aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("E1_VENCTO")
	AADD(aCampos,{"Vencimento",   aTam[3],aTam[1],aTam[2]})
	
	aTam:=TamSX3 ("E1_TIPO")
	AADD(aCampos,{"Tipo",   aTam[3],aTam[1],aTam[2]})
	
	cNomeArq   := CriaTrab(aCampos)
	cIndOrdPag := CriaTrab(Nil,.F.)
	
	If Select("MTRB") <> 0
		DbSelectArea("MTRB")
		MTRB->(DbCloseArea())
	EndIf
	
	dbUseArea( .T., __cRDDNTTS, cNomeArq,"MTRB", .T., .F. )
	IndRegua("MTRB",cNomeArq,"Cliente",,,OemToAnsi("Selecionando Registros...")) // Índice
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _criaSelect³ Autor ³Claudio H. Ferreira         ³ Data ³ 18/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Cria vetor utilizado no MsSelect.                                 ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ fbboltrs                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _criaSelect(aCpos)
	
	dbSelectArea("SX3")
	_nOrdem := IndexOrd()
	
	SX3->(dbSetOrder(2))
	
	AADD(aCpos,{"OK",""," "})
	
	AADD(aCpos,{"STATUS", "", "Status", "@!"})
	
	SX3->(DbSeek("E1_NOMCLI"))
	AADD(aCpos,{"Cliente","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("E1_PREFIXO"))
	AADD(aCpos,{"Prefixo","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("E1_NUM"))
	AADD(aCpos,{"Titulo","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("E1_PARCELA"))
	AADD(aCpos,{"Parcela","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("E1_VALOR"))
	AADD(aCpos,{"Valor","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("E1_VENCTO"))
	AADD(aCpos,{"Vencimento","",X3Titulo(),SX3->X3_PICTURE})
	
	SX3->(DbSeek("E1_TIPO"))
	AADD(aCpos,{"Tipo","",X3Titulo(),SX3->X3_PICTURE})
	
	dbSetOrder(_nOrdem)
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _CarregaTrb³ Autor ³Claudio H. Ferreira         ³ Data ³ 18/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Cria area de trabalho com a  duplicata					         ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FB110PCP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _CarregaTrb()
	
	cAliasTmp := GetNextAlias()
	
	cQuery := " SELECT E1_NOMCLI,E1_PREFIXO,E1_NUM,E1_PARCELA, E1_VALOR, E1_VENCTO, E1_TIPO  "
	cQuery += " FROM "+RetSqlName("SE1")+" SE1 "
	cQuery += " WHERE " + RetSqlCond("SE1") + " AND "
	cQuery += "E1_PREFIXO >= '" + mv_par01 + "' AND "
	cQuery += "E1_PREFIXO <= '" + mv_par02 + "' AND "
	cQuery += "E1_NUM >= '" + mv_par03 + "' AND "
	cQuery += "E1_NUM <= '" + mv_par04 + "' AND "
	//cQuery += "E1_TIPO <> 'NF' AND "
	cQuery += "E1_TIPO <> 'DP' AND "
	//cQuery += "E1_TIPO <> 'FT' AND "
	cQuery += "E1_SALDO > 0"
	
	
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTmp, .F., .T. )
	
	dbSelectArea("MTRB")
	
	Do While !(cAliasTmp)->(EoF())
		
		RecLock("MTRB",.T.)
		
		Replace MTRB->OK        With cMark
		Replace MTRB->STATUS    With " "
		Replace MTRB->CLIENTE    With (cAliasTmp)->E1_NOMCLI
		Replace MTRB->PREFIXO   With (cAliasTmp)->E1_PREFIXO
		Replace MTRB->TITULO       With (cAliasTmp)->E1_NUM
		Replace MTRB->PARCELA   With (cAliasTmp)->E1_PARCELA
		Replace MTRB->VALOR	   With (cAliasTmp)->E1_VALOR
		Replace MTRB->VENCIMENTO    With Stod((cAliasTmp)->E1_VENCTO)
		Replace MTRB->TIPO    With (cAliasTmp)->E1_Tipo
		MsUnLock()
		
		(cAliasTmp)->(dbSkip())
	EndDo
	
	(cAliasTmp)->(dbCloseArea())
	
	dbSelectArea("MTRB")
	MTRB->(dbGotop())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _Sair      ³ Autor ³Claudio H. Ferreira         ³ Data ³ 23/11/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Fecha rotina                                                       ±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FB110PCP                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _Sair()
	
	_oDlg:End()
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _MarkTRB   ³ Autor ³Claudio H. Ferreira         ³ Data ³ 23/11/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Função executada ao marcar algum item no grid.                     ±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FBBOLTRS                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _MarkTRB()
	
	RecLock("MTRB",.F.)
	If Marked("OK")
		MTRB->OK := cMark
	Else
		MTRB->OK := ""
	Endif
	MsUnLock()
	
	oMark:oBrowse:Refresh()
	
Return()

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ _MarkAll   ³ Autor ³Claudio H. Ferreira         ³ Data ³ 13/05/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Função executada para marcar todos os registros validos.           ±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ FBBOLTRS                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _MarkAll()
	
	
	
	MTRB->(dbGoTop())
	
	While MTRB->(!EoF())
		
		RecLock("MTRB",.F.)
		
		If !Marked("OK")
			MTRB->OK := cMark
		Else
			MTRB->OK := ""
		Endif
		
		MsUnLock()
		
		MTRB->(dbSkip())
	Enddo
	
	MTRB->(dbGoTop())
	
	oMark:oBrowse:Refresh()
	
Return()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao Modulo10()                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Modulo10(cData)
	
	Local L,D,P := 0
	Local B     := .F.
	L := Len(cData)
	B := .T.
	D := 0
	While L > 0
		P := Val(SubStr(cData, L, 1))
		If (B)
			P := P * 2
			If P > 9
				P := P - 9
			Endif
		Endif
		D := D + P
		L := L - 1
		B := !B
	Enddo
	D := 10 - (Mod(D,10))
	If D = 10
		D := 0
	Endif
	
Return(D)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao CODIGOBARRAS()                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function CODIGOBARRAS()
	local _j := 0
	local _ix := 0
	Local i := 0
	_xCodbar := ""
	_ccodbar := ""
	DO CASE
	CASE SE1->E1_PORTADO == "001"   // Banco Do Brasil
		if SEE->EE_POSCONV = '6' //Convenio 6 Posiçoes
			i:=1
			Do While i<= 44
				STR_NUM[i] := 1
				i:=i+1
			Enddo
			
			STR_NUM[1]:=0
			STR_NUM[2]:=0
			STR_NUM[3]:=1
			STR_NUM[4]:=9    && MOEDA
			_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)
			STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
			STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
			STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
			STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
			STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
			STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
			STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
			STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
			STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
			STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
			STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
			STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
			STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
			STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
			_XX:=SUBSTR(SE1->E1_NUMBCO,1,11)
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
			_XX:=strzero(val(SEE->EE_AGENCIA),4)
			
			STR_NUM[31]:=VAL(SUBSTR(_XX,1,1))
			STR_NUM[32]:=VAL(SUBSTR(_XX,2,1))
			STR_NUM[33]:=VAL(SUBSTR(_XX,3,1))
			STR_NUM[34]:=VAL(SUBSTR(_XX,4,1))
			_XX:=strzero(val(SEE->EE_CONTA), 8)
			
			STR_NUM[35]:=VAL(SUBSTR(_XX,1,1))
			STR_NUM[36]:=VAL(SUBSTR(_XX,2,1))
			STR_NUM[37]:=VAL(SUBSTR(_XX,3,1))
			STR_NUM[38]:=VAL(SUBSTR(_XX,4,1))
			STR_NUM[39]:=VAL(SUBSTR(_XX,5,1))
			STR_NUM[40]:=VAL(SUBSTR(_XX,6,1))
			STR_NUM[41]:=VAL(SUBSTR(_XX,7,1))
			STR_NUM[42]:=VAL(SUBSTR(_XX,8,1))
			STR_NUM[43]:=1
			STR_NUM[44]:=8
			*---------------------------------- CALCULO DIGITO POS. 5
			_xx:=44
			_yy:=2
			_ZZ:=0
			do while _XX<>0
				if _yy>9
					_YY:=2
				Endif
				IF _XX==5
					_XX:=_XX-1
				ENDIF
				_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
				_YY:=_YY+1
				_XX:=_XX-1
			enddo
			IF _ZZ<11
				_DIG5:=_ZZ
			ELSE
				_DIG5:=MOD(_ZZ,11)
			ENDIF
			IF _DIG5<>0
				_DIG5:=11-_DIG5
			ENDIF
			IF _DIG5==10
				_DIG5:=1
			ENDIF
			IF _DIG5==11
				_DIG5:=1
			ENDIF
			IF _DIG5==0
				_DIG5:=1
			ENDIF
			STR_NUM[5]:=_DIG5
			
			//----------------------------------- DIGITO VERIFICADOR 1
			_XX:=(0*2)+(0*1)+(1*2)+(9*1)
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			IF _XX<10
				_YY:=_XX
			ELSE
				_YY:=mod(_XX,10)
			ENDIF
			IF _YY==0
				_XX:=0
			ELSE
				_XX:=10-_YY
			ENDIF
			*----------------------------------- DIGITO VERIFICADOR 2
			_AA1:=25
			_XX1:=0
			_BB1:=1
			DO WHILE _AA1<=34
				IF STR_NUM[_AA1]*_BB1>9
					_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
					_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
					_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
				ELSE
					_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
				ENDIF
				IF _BB1==1
					_BB1:=2
				ELSE
					_BB1:=1
				ENDIF
				_AA1:=_AA1+1
			ENDDO
			IF _XX1<10
				_YY:=_XX1
			ELSE
				_YY:=mod(_XX1,10)
			ENDIF
			IF _YY==0
				_XX1:=0
			ELSE
				_XX1:=10-_YY
			ENDIF
			*----------------------------------- DIGITO VERIFICADOR 3
			_AA1:=35
			_XX2:=0
			_BB1:=1
			DO WHILE _AA1<=44
				IF STR_NUM[_AA1]*_BB1>9
					_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
					_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
					_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
				ELSE
					_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
				ENDIF
				IF _BB1==1
					_BB1:=2
				ELSE
					_BB1:=1
				ENDIF
				_AA1:=_AA1+1
			ENDDO
			IF _XX2<10
				_YY:=_XX2
			ELSE
				_YY:=mod(_XX2,10)
			ENDIF
			IF _YY==0
				_XX2:=0
			ELSE
				_XX2:=10-_YY
			ENDIF
			
			
			_ccodbar:=""
			FOR I:=1 to 44
				_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
			NEXT
			
			_cCampo1 := '0019' + substr(_cCodBar,20,5)  	+ _DvDigit('0019' + substr(_cCodBar,20,5))
			_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
			_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
			_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do código de barras
			_cCampo5 := substr(_cCodBar,6,4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)	// valor
			
			_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		else // convenio com 7 posicoes
			
			_XX:=STR((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,14,0)
			STR_NUM[1]:=0
			STR_NUM[2]:=0
			STR_NUM[3]:=1
			STR_NUM[4]:=9    && MOEDA
			_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10,0)
			STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
			STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
			STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
			STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
			STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
			STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
			STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
			STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
			STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
			STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
			STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
			STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
			STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
			STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
			STR_NUM[20]:=0
			STR_NUM[21]:=0
			STR_NUM[22]:=0
			STR_NUM[23]:=0
			STR_NUM[24]:=0
			STR_NUM[25]:=0
			
			_XX:=SUBSTR(SE1->E1_NUMBCO,1,17)
			STR_NUM[26]:=VAL(SUBSTR(_XX,1,1))
			STR_NUM[27]:=VAL(SUBSTR(_XX,2,1))
			STR_NUM[28]:=VAL(SUBSTR(_XX,3,1))
			STR_NUM[29]:=VAL(SUBSTR(_XX,4,1))
			STR_NUM[30]:=VAL(SUBSTR(_XX,5,1))
			STR_NUM[31]:=VAL(SUBSTR(_XX,6,1))
			STR_NUM[32]:=VAL(SUBSTR(_XX,7,1))
			STR_NUM[33]:=VAL(SUBSTR(_XX,8,1))
			STR_NUM[34]:=VAL(SUBSTR(_XX,9,1))
			STR_NUM[35]:=VAL(SUBSTR(_XX,10,1))
			STR_NUM[36]:=VAL(SUBSTR(_XX,11,1))
			STR_NUM[37]:=VAL(SUBSTR(_XX,12,1))
			STR_NUM[38]:=VAL(SUBSTR(_XX,13,1))
			STR_NUM[39]:=VAL(SUBSTR(_XX,14,1))
			STR_NUM[40]:=VAL(SUBSTR(_XX,15,1))
			STR_NUM[41]:=VAL(SUBSTR(_XX,16,1))
			STR_NUM[42]:=VAL(SUBSTR(_XX,17,1))
			STR_NUM[43]:=1
			STR_NUM[44]:=7
			
			*---------------------------------- CALCULO DIGITO POS. 5
			_xx:=44
			_yy:=2
			_ZZ:=0
			do while _XX<>0
				if _yy>9
					_YY:=2
				Endif
				IF _XX==5
					_XX:=_XX-1
				ENDIF
				_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
				_YY:=_YY+1
				_XX:=_XX-1
			enddo
			IF _ZZ<11
				_DIG5:=_ZZ
			ELSE
				_DIG5:=MOD(_ZZ,11)
			ENDIF
			IF _DIG5<>0
				_DIG5:=11-_DIG5
			ENDIF
			IF _DIG5==10
				_DIG5:=1
			ENDIF
			IF _DIG5==11
				_DIG5:=1
			ENDIF
			IF _DIG5==0
				_DIG5:=1
			ENDIF
			STR_NUM[5]:=_DIG5
			
			//----------------------------------- DIGITO VERIFICADOR 1
			_XX:=(0*2)+(0*1)+(1*2)+(9*1)
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,17),1,1))*2
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,17),2,1))*1
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,17),3,1))*2
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,17),4,1))*1
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,17),5,1))*2
			IF _wX1>9
				_wY1:=LEFT(STR(_wX1,2,0),1)
				_wY2:=RIGHT(STR(_wX1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+_wX1
			ENDIF
			IF _XX<10
				_YY:=_XX
			ELSE
				_YY:=mod(_XX,10)
			ENDIF
			IF _YY==0
				_XX:=0
			ELSE
				_XX:=10-_YY
			ENDIF
			*----------------------------------- DIGITO VERIFICADOR 2
			_AA1:=25
			_XX1:=0
			_BB1:=1
			DO WHILE _AA1<=34
				IF STR_NUM[_AA1]*_BB1>9
					_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
					_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
					_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
				ELSE
					_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
				ENDIF
				IF _BB1==1
					_BB1:=2
				ELSE
					_BB1:=1
				ENDIF
				_AA1:=_AA1+1
			ENDDO
			IF _XX1<10
				_YY:=_XX1
			ELSE
				_YY:=mod(_XX1,10)
			ENDIF
			IF _YY==0
				_XX1:=0
			ELSE
				_XX1:=10-_YY
			ENDIF
			*----------------------------------- DIGITO VERIFICADOR 3
			_AA1:=35
			_XX2:=0
			_BB1:=1
			DO WHILE _AA1<=44
				IF STR_NUM[_AA1]*_BB1>9
					_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
					_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
					_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
				ELSE
					_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
				ENDIF
				IF _BB1==1
					_BB1:=2
				ELSE
					_BB1:=1
				ENDIF
				_AA1:=_AA1+1
			ENDDO
			IF _XX2<10
				_YY:=_XX2
			ELSE
				_YY:=mod(_XX2,10)
			ENDIF
			IF _YY==0
				_XX2:=0
			ELSE
				_XX2:=10-_YY
			ENDIF
			
			
			_ccodbar:=""
			FOR I:=1 to 44
				_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
			NEXT
			
			_cCampo1 := '0019' + substr(_cCodBar,20,5)  	+ _DvDigit('0019' + substr(_cCodBar,20,5))
			_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
			_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
			_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do código de barras
			_cCampo5 := substr(_cCodBar,6,4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)	// valor
			
			_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
			
		endif
		
		
	CASE SE1->E1_PORTADO $ "237"
		
		i:=1
		Do While i<= 44
			STR_NUM[i] := 0
			i:=i+1
		Enddo
		
		STR_NUM[1]:=2
		STR_NUM[2]:=3
		STR_NUM[3]:=7
		STR_NUM[4]:=9    // MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		_XX:=ALLTRIM(SEE->EE_AGENCIA)
		
		STR_NUM[20]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[21]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[22]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,4,1))
		
		_XX:=ALLTRIM(SEE->EE_codcart)
		
		STR_NUM[24]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,2,1))
		
		_XX:=substr(SE1->E1_NUMBCO,3,14)
		
		STR_NUM[26]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,11,1))
		
		_XX:="00"+(alltrim(SEE->EE_CONTA))
		
		STR_NUM[37]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[42]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[43]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[44]:=0
		
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(3*1)+(5)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_Flag1:=1
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		_cCampo1 := '2379' + substr(_cCodBar,20,5)  	+ _DvDigit('2379' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do código de barras
		_cCampo5 := substr(_cCodBar,6,4) + substr(_cCodBar,10,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999 99999.999999 99999.999999 9 99999999999999')
		
		MEMOWRITE("C:\TEMP\TESTEBRADE.TXT", _xCodbar + chr(13) + _ccodbar)
		
		
	CASE SE1->E1_PORTADO $ "748"
		
		i:=1
		
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		STR_NUM[1]:=7
		STR_NUM[2]:=4
		STR_NUM[3]:=8
		STR_NUM[4]:=9    && MOEDA
		//FATOR DE VENCIMENTO
		_XX:=STR(SE1->E1_VENCTO - CTOD("07/10/1997"),4,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,01,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,02,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,03,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,04,1))
		//valor
		_XX:=STRZERO((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)
		STR_NUM[10]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,10,1))
		//fixos
		STR_NUM[20]:=1 // COM REGISTRO
		STR_NUM[21]:=1 // CARTEIRA SIMPLES
		//nosso numero
		_XX:=STRZERO(VAL(SUBSTR(SE1->E1_NUMBCO,1,2) + SUBSTR(SE1->E1_NUMBCO,4,6)/*+SUBSTR(SE1->E1_NUMBCO,8,1)*/),8)
		STR_NUM[22]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[26]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,8,1))
		//_XX:=STRZERO(VAL(SUBSTR(SE1->E1_NUMBCO,10,1)),1)
		_XX:=STRZERO(VAL(SUBSTR(SE1->E1_NUMBCO,11,1)),1)
		STR_NUM[30]:=VAL(SUBSTR(_XX,1,1))
		//agencia + posto + cedente
		_XX:=substr(SEE->EE_CODEMP,1,11)
		STR_NUM[31]:=VAL(SUBSTR(_XX,01,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,02,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,03,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,04,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,05,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,06,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,07,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,08,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,09,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,11,1))
		//fixos
		STR_NUM[42]:=1
		STR_NUM[43]:=0
		*---------------------------------- CALCULO DIGITO POS 44 - MOD 11
		_X44    :=    ""
		For _ix := 20 to 43
			_X44    +=    StrZero(STR_NUM[_ix],1)
		Next _ix
		//_X44    +=    STRZERO(VAL(SUBSTR(SE1->E1_NUMBCO,1,8)),8)
		//_xx:=19
		_xx:=24
		_yy:=2
		_ZZ:=0
		do while _XX>=1
			if _yy>9
				_YY:=2
			Endif
			_ZZ:=_ZZ+(VAL(substr(_X44,_XX,1))*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_XX2:=_ZZ
		ELSE
			_XX2:=MOD(_ZZ,11)
		ENDIF
		IF _XX2<>0
			_XX2:=11-_XX2
		Else
			_XX2:=0
		ENDIF
		If _XX2 >= 10
			_XX2:=0
		Endif
		STR_NUM[44]:=_XX2
		*---------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		//----------------------------------- DIGITO VERIFICADOR 1
		_AA1:=20
		_XX:=25
		_BB1:=2
		DO WHILE _AA1<=24
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX:=_XX+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX:=_XX+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		*----------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		*----------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		_xCodbar:="7489"+STRZERO(STR_NUM[20],1)+"."
		_AA1:=21
		DO WHILE _AA1<=24
			_xCodbar:=_xCodbar+STRZERO(STR_NUM[_AA1],1)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+STRZERO(_XX,1)+"  "
		_AA1:=25
		DO WHILE _AA1<=34
			IF _AA1==30
				_xCodbar:=_xCodbar+"."
			ENDIF
			_xCodbar:=_xCodbar+STRZERO(STR_NUM[_AA1],1)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+str(_XX1,1,0)+"  "
		_AA1:=35
		DO WHILE _AA1<=44
			IF _AA1==40
				_xCodbar:=_xCodbar+"."
			ENDIF
			_xCodbar:=_xCodbar+STRZERO(STR_NUM[_AA1],1)
			_AA1:=_AA1+1
		ENDDO
		_xCodbar:=_xCodbar+str(_XX2,1,0)+"  "
		_XFATVEN    :=    ""
		For _ix:= 6 to 9
			_XFATVEN    +=    STRZERO(STR_NUM[_ix],1)
		Next _ix
		_xCodbar:=_xCodbar+STRZERO(STR_NUM[5],1)+"  "+_XFATVEN+STRZERO((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)
		_Flag1:=1
		_ccodbar:=""
		FOR _j:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[_j],1,0)
		NEXT
		
		
		
		_cCampo1 := '7489' + substr(_cCodBar,20,5)  	+ _DvDigit('7489' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do código de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		
		
		MEMOWRITE("C:\TEMP\TESTESICRE.TXT", _xCodbar + chr(13) + _ccodbar)
		
	CASE SE1->E1_PORTADO == "041"  // Banrisul
		i:=1
		Do While i<= 44
			STR_NUM[i] := 1
			i:=i+1
		Enddo
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero(((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)) *100,10,0)
		STR_NUM[1]:=0
		STR_NUM[2]:=4
		STR_NUM[3]:=1
		STR_NUM[4]:=9    // MOEDA
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		STR_NUM[20]:=2
		STR_NUM[21]:=1
		_XX:=substr(SEE->EE_AGENCIA,1,4)
		STR_NUM[22]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[23]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[24]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[25]:=VAL(SUBSTR(_XX,4,1))
		_XX:=substr(SEE->EE_CODEMP,1,7)
		
		STR_NUM[26]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[27]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[28]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[29]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[30]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[31]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,7,1))
		_XX:=SUBSTR(SE1->E1_NUMBCO,1,8)
		STR_NUM[33]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[41]:=4
		STR_NUM[42]:=0
		
		//-------------------------------------------- DIG MOD 10
		_AA1:=20
		_XX1:=0
		_BB1:=2
		DO WHILE _AA1<=42
			_XX1:=_XX1+(STR_NUM[_AA1]*_BB1-IIF(STR_NUM[_AA1]*_BB1>9,9,0))
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		STR_NUM[43]:=_XX1
		//-------------------------------------------- DIG MOD 11
		_xx:=43
		_yy:=2
		_ZZ:=0
		do while _XX>=20
			if _yy>7
				_YY:=2
			Endif
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_XX2:=_ZZ
		ELSE
			_XX2:=MOD(_ZZ,11)
		ENDIF
		IF _XX2==1
			IF STR_NUM[43]+1==10
				STR_NUM[43]:=0
			ELSE
				STR_NUM[43]:=STR_NUM[43]+1
			ENDIF
			_xx:=43
			_yy:=2
			_ZZ:=0
			do while _XX>=20
				if _yy>7
					_YY:=2
				Endif
				_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
				_YY:=_YY+1
				_XX:=_XX-1
			enddo
			IF _ZZ<11
				_XX2:=_ZZ
			ELSE
				_XX2:=MOD(_ZZ,11)
			ENDIF
		ENDIF
		IF _XX2<>0
			_XX2:=11-_XX2
		ENDIF
		STR_NUM[44]:=_XX2
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//---------------------------------- DIGITO VERIFICADOR 1
		_XX:=(0*2)+(4*1)+(1*2)+(9*1)+(2*2)+(1*1)
		_XX:=_XX+VAL(SUBS(SEE->EE_AGENCIA,1,1))*2-IIF(VAL(SUBS(SEE->EE_AGENCIA,1,1))*2>9,9,0)
		_XX:=_XX+VAL(SUBS(SEE->EE_AGENCIA,2,1))*1-IIF(VAL(SUBS(SEE->EE_AGENCIA,2,1))*1>9,9,0)
		_XX:=_XX+VAL(SUBS(SEE->EE_AGENCIA,3,1))*2-IIF(VAL(SUBS(SEE->EE_AGENCIA,3,1))*2>9,9,0)
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_XX1:=     VAL(SUBS(SEE->EE_CODEMP,4,1))*1-IIF(VAL(SUBS(SEE->EE_CODEMP,4,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,5,1))*2-IIF(VAL(SUBS(SEE->EE_CODEMP,5,1))*2>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,6,1))*1-IIF(VAL(SUBS(SEE->EE_CODEMP,6,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,7,1))*2-IIF(VAL(SUBS(SEE->EE_CODEMP,7,1))*2>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,8,1))*1-IIF(VAL(SUBS(SEE->EE_CODEMP,8,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,9,1))*2-IIF(VAL(SUBS(SEE->EE_CODEMP,9,1))*2>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SEE->EE_CODEMP,10,1))*1-IIF(VAL(SUBS(SEE->EE_CODEMP,10,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),1,1))*2-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),1,1))*2>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),2,1))*1-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),2,1))*1>9,9,0)
		_XX1:=_XX1+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),3,1))*2-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),3,1))*2>9,9,0)
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_XX2:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),4,1))*1-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),4,1))*1>9,9,0)
		_XX2:=_XX2+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),5,1))*2-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),5,1))*2>9,9,0)
		_XX2:=_XX2+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),6,1))*1-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),6,1))*1>9,9,0)
		_XX2:=_XX2+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),7,1))*2-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),7,1))*2>9,9,0)
		_XX2:=_XX2+VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),8,1))*1-IIF(VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,8),8,1))*1>9,9,0)
		_XX2:=_XX2+(0*2)+(4*1)+(1*2)
		_XX2:=_XX2+STR_NUM[43]*1-IIF(STR_NUM[43]*1>9,9,0)
		_XX2:=_XX2+STR_NUM[44]*2-IIF(STR_NUM[44]*2>9,9,0)
		
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		
		_ccodbar:=""
		FOR I:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[i],1,0)
		NEXT
		
		
		_cCampo1 := '0419' + substr(_cCodBar,20,5)  	+ _DvDigit('0419' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do código de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero(((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES) ) *100,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		
		
	CASE SE1->E1_PORTADO == "341" .Or. SE1->E1_PORTADO == "422" // Itau ou Banco Safra com Boleto pelo Itau.
		
		i:=1
		Do While i<= 44
			STR_NUM[i] := 0
			i:=i+1
		Enddo
		
		STR_NUM[1]:=3
		STR_NUM[2]:=4
		STR_NUM[3]:=1
		STR_NUM[4]:=9    // MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES) * 100, 10, 0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		_XX := left(SE1->E1_NUMBCO,11) + right(alltrim(SE1->E1_NUMBCO),1)
		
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
		STR_NUM[31]:=VAL(SUBSTR(_XX,12,1))
		If MV_PAR05 == "422"
			_XX := Left(GetNewPar("MV_ZAGITSF", "1248"), 4)
		Else
			_XX := substr(SEE->EE_AGENCIA, 1, 4)
		EndIf
		STR_NUM[32]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,4,1))
		If MV_PAR05 == "422"
			_XX := StrZero(Val(GetNewPar("MV_ZCTITSF", "01592")), 5)
		Else
			_XX := SubStr(SEE->EE_CONTA,1,6)
		EndIf
		STR_NUM[36]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,5,1))
		If MV_PAR05 == "422"
			
			STR_NUM[41] := Val(Left(GetNewPar("MV_ZDVITSF", "5"), 1))
			
		Else
			
			STR_NUM[41]:=VAL(SEE->EE_DVCTA)
			
		EndIf
		
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(2*2)+(3*1)+(5)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_Flag1:=1
		_ccodbar:=""
		FOR _j:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[_j],1,0)
		NEXT
		
		_cCampo1 := '3419' + substr(_cCodBar,20,5)  	+ _DvDigit('3419' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do código de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)	// valor
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999 99999.999999 99999.999999 9 99999999999999')
		
		MEMOWRITE("C:\TEMP\TESTEITAU.TXT", _xCodbar + chr(13) + _ccodbar)
		
	CASE SE1->E1_PORTADO == "033"   // SANTANDER
		
		
		i:=1
		Do While i<= 44
			STR_NUM[i] := 0
			i:=i+1
		Enddo
		
		STR_NUM[1]:=0
		STR_NUM[2]:=3
		STR_NUM[3]:=3
		STR_NUM[4]:=9    // MOEDA
		_XX := str(SE1->E1_VENCTO-ctod('07/10/1997'),4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10,0)
		STR_NUM[6]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[7]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[8]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[9]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[10]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[11]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[12]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[13]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[14]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[15]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[16]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[17]:=VAL(SUBSTR(_XX,12,1))
		STR_NUM[18]:=VAL(SUBSTR(_XX,13,1))
		STR_NUM[19]:=VAL(SUBSTR(_XX,14,1))
		
		
		_XX:=left(SE1->E1_NUMBCO,10)  + right(alltrim(SE1->E1_NUMBCO),1)
		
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
		
		_XX:=alltrim(SEE->EE_CODEMP)
		STR_NUM[31]:=VAL(SUBSTR(_XX,1,1))
		STR_NUM[32]:=VAL(SUBSTR(_XX,2,1))
		STR_NUM[33]:=VAL(SUBSTR(_XX,3,1))
		STR_NUM[34]:=VAL(SUBSTR(_XX,4,1))
		STR_NUM[35]:=VAL(SUBSTR(_XX,5,1))
		STR_NUM[36]:=VAL(SUBSTR(_XX,6,1))
		STR_NUM[37]:=VAL(SUBSTR(_XX,7,1))
		STR_NUM[38]:=VAL(SUBSTR(_XX,8,1))
		STR_NUM[39]:=VAL(SUBSTR(_XX,9,1))
		STR_NUM[40]:=VAL(SUBSTR(_XX,10,1))
		STR_NUM[41]:=VAL(SUBSTR(_XX,11,1))
		STR_NUM[42]:=0
		STR_NUM[43]:=0
		STR_NUM[44]:=1
		//--------------------------------- CALCULO DIGITO POS. 5
		_xx:=44
		_yy:=2
		_ZZ:=0
		do while _XX<>0
			if _yy>9
				_YY:=2
			Endif
			IF _XX==5
				_XX:=_XX-1
			ENDIF
			_ZZ:=_ZZ+(STR_NUM[_xx]*_YY)
			_YY:=_YY+1
			_XX:=_XX-1
		enddo
		IF _ZZ<11
			_DIG5:=_ZZ
		ELSE
			_DIG5:=MOD(_ZZ,11)
		ENDIF
		IF _DIG5<>0
			_DIG5:=11-_DIG5
		ENDIF
		IF _DIG5==10
			_DIG5:=1
		ENDIF
		IF _DIG5==11
			_DIG5:=1
		ENDIF
		IF _DIG5==0
			_DIG5:=1
		ENDIF
		STR_NUM[5]:=_DIG5
		
		//----------------------------------- DIGITO VERIFICADOR 1
		_XX:=(3*2)+(8*1)+(9)+(9*1)
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),1,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),2,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),3,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),4,1))*1
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		_wX1:=VAL(SUBS(SUBSTR(SE1->E1_NUMBCO,1,11),5,1))*2
		IF _wX1>9
			_wY1:=LEFT(STR(_wX1,2,0),1)
			_wY2:=RIGHT(STR(_wX1,2,0),1)
			_XX:=_XX+VAL(_wY1)+VAL(_wY2)
		ELSE
			_XX:=_XX+_wX1
		ENDIF
		IF _XX<10
			_YY:=_XX
		ELSE
			_YY:=mod(_XX,10)
		ENDIF
		IF _YY==0
			_XX:=0
		ELSE
			_XX:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 2
		_AA1:=25
		_XX1:=0
		_BB1:=1
		DO WHILE _AA1<=34
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX1:=_XX1+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX1:=_XX1+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX1<10
			_YY:=_XX1
		ELSE
			_YY:=mod(_XX1,10)
		ENDIF
		IF _YY==0
			_XX1:=0
		ELSE
			_XX1:=10-_YY
		ENDIF
		//---------------------------------- DIGITO VERIFICADOR 3
		_AA1:=35
		_XX2:=0
		_BB1:=1
		DO WHILE _AA1<=44
			IF STR_NUM[_AA1]*_BB1>9
				_wY1:=LEFT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_wY2:=RIGHT(STR(STR_NUM[_AA1]*_BB1,2,0),1)
				_XX2:=_XX2+VAL(_wY1)+VAL(_wY2)
			ELSE
				_XX2:=_XX2+(STR_NUM[_AA1]*_BB1)
			ENDIF
			IF _BB1==1
				_BB1:=2
			ELSE
				_BB1:=1
			ENDIF
			_AA1:=_AA1+1
		ENDDO
		IF _XX2<10
			_YY:=_XX2
		ELSE
			_YY:=mod(_XX2,10)
		ENDIF
		IF _YY==0
			_XX2:=0
		ELSE
			_XX2:=10-_YY
		ENDIF
		
		_Flag1:=1
		_ccodbar:=""
		FOR _j:=1 to 44
			_ccodbar:=_ccodbar+STR(STR_NUM[_j],1,0)
		NEXT
		
		_cCampo1 := '0339' + substr(_cCodBar,20,5)  	+ _DvDigit('0339' + substr(_cCodBar,20,5))
		_cCampo2 := substr(_cCodBar,25,10)			 	+ _DvDigit(substr(_cCodBar,25,10))
		_cCampo3 := substr(_cCodBar,35,10) 				+ _DvDigit(substr(_cCodBar,35,10))
		_cCampo4 := substr(_cCodBar,5,1)					// digito verificador do código de barras
		_cCampo5 := substr(_cCodBar,6,4) + strzero((SE1->E1_SALDO - SE1->E1_DECRESC + SE1->E1_SDACRES)*100,10)	// valor
		
		MEMOWRITE("C:\TEMP\TESTESANT.TXT", _xCodbar + chr(13) + _ccodbar)
		
		
		_xCodBar := tran(_cCampo1 + _cCampo2 + _cCampo3 + _cCampo4 + _cCampo5,'@R 99999.99999  99999.999999  99999.999999  9  99999999999999')
		
	CASE SE1->E1_PORTADO == "104"   // Caixa
		//_aCaixa  := Ret_cBarra(Subs(aDadosBanco[1],1,3)+"9", Subs(aDadosBanco[3],1,4), aDadosBanco[4], aDadosBanco[5], "12", AllTrim(SE1->E1_NUM)+AllTrim(SE1->E1_PARCELA),;
			//	(SE1->E1_SALDO), SE1->E1_VENCTO, alltrim(SEE->EE_CODEMP), alltrim(SE1->E1_NUMBCO), Iif(SE1->E1_DECRESC > 0 .OR. SE1->E1_DESCFIN > 0,.t.,.f.), SE1->E1_PARCELA, aDadosBanco[3], 1)
		//_ccodbar := _aCaixa[1]
		//_xCodBar := _aCaixa[2]
		//MEMOWRITE("C:\TEMP\TESTECAIXA.TXT", _xCodbar + chr(13) + "-" + _ccodbar)
		If SEE->EE_POSCONV = "2" //Convenio 17 Posicoes Nosso Numero
			
			_aCaixa := Ret_cBarra( ;
				SubStr( aDadosBanco[1], 1, 3 )  + "9", ;
				SubStr( aDadosBanco[3], 1, 4 ), ;
				aDadosBanco[4], ;
				aDadosBanco[5], ;
				"12", ;
				AllTrim( SE1->E1_NUM )  + AllTrim( SE1->E1_PARCELA ), ;
				( SE1->E1_SALDO ), ;
				SE1->E1_VENCTO, ;
				substr(AllTrim( SEE->EE_CODEMP ), 1,6), ;
				AllTrim( SE1->E1_NUMBCO ), ;
				IIf( SE1->E1_DECRESC  >  0 .OR. SE1->E1_DESCFIN  >  0, .t., .f. ), ;
				SE1->E1_PARCELA, ;
				aDadosBanco[3], ;
				2;
				)
			
		Else
			
			_aCaixa  := Ret_cBarra( SubStr( aDadosBanco[1], 1, 3 )  + "9", SubStr( aDadosBanco[3], 1, 4 ), aDadosBanco[4], aDadosBanco[5], "12", AllTrim( SE1->E1_NUM )  + AllTrim( SE1->E1_PARCELA ), ;
				( SE1->E1_SALDO ), SE1->E1_VENCTO, AllTrim( SEE->EE_FIDENTI ), AllTrim( SE1->E1_NUMBCO ), IIf( SE1->E1_DECRESC  >  0 .OR. SE1->E1_DESCFIN  >  0, .t., .f. ), SE1->E1_PARCELA, aDadosBanco[3], 1 )
			
		EndIf
		
		_ccodbar := _aCaixa[1]
		_xCODBAR := _aCaixa[2]
		
	CASE SE1->E1_PORTADO == "422"   // SAFRA
		
		_aRet := CdBarSafra()
		
		_ccodbar := _aRet[1]
		_xCODBAR := _aRet[2]
		
	OTHERWISE
		If SE1->E1_PORTADO <> "099"
			MsgBox("Banco / Tipo Formulario Nao Disponivel!","ATENCAO!!!","STOP")
		Endif
	ENDCASE
	
	DbSelectArea("SE1")
	
Return({_ccodbar,_xCODBAR})

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function _DvDigit(_cCampo)	// calcula o digito verificador da linha digitavel
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	Local _nJ := 0
	Local _nI := 0
	_cRet := ' '
	
	If SE1->E1_PORTADO == '001' .or. SE1->E1_PORTADO == '341'.or. SE1->E1_PORTADO == '041' .or. SE1->E1_PORTADO == '399' .OR. SE1->E1_PORTADO == '237'  .OR. SE1->E1_PORTADO == '748' .OR. SE1->E1_PORTADO == '422'
		_nSoma  := 0
		_nFator := 2
		For _nI := len(_cCampo) to 1 step -1
			_nMult := _nFator * val(substr(_cCampo,_nI,1))
			If _nMult > 9
				_nMult := 0
				For _nJ := 1 to 2
					_nMult += val(substr(strzero(_nFator * val(substr(_cCampo,_nI,1)),2),_nJ,1))
				Next
			EndIf
			_nSoma += _nMult
			_nFator := iif(_nFator == 1,2,1)
		Next
		_cRet  := str(mod((_nSoma * 9), 10),1)
	Endif
Return(_cRet)

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function NOSSONUMERO()
	/////////////////////////////
	
	DbSelectArea("SE1")
	_cBolImp := "" 					//para gerar numero do banco mesmo se o boleto ja tiver sido impresso
	RecLock("SE1",.F.)
	DO CASE
	CASE SE1->E1_PORTADO=="001"
		if SEE->EE_POSCONV == '6'
			_char2:=ALLTRIM(SEE->EE_NUMCONV)+StrZero(_nNumBco,05,0)
			Z_DVBCO()
			SE1->E1_NUMBCO:= ALLTRIM(SEE->EE_NUMCONV)+StrZero(_nNumBco,05,0) +"-"+_char2
			_nNumBco := _nNumBco + 1
		else
			SE1->E1_NUMBCO:= ALLTRIM(SEE->EE_NUMCONV)+StrZero(_nNumBco,10,0)
			_nNumBco := _nNumBco + 1
		endif
		
	CASE SE1->E1_PORTADO=="104"
		If SEE->EE_POSCONV <> "2"
			
			_cChar2 := "9" + StrZero( _nNumBco, 09, 0 )
			
			Z_DVBCO()
			
			SE1->E1_NUMBCO := "9" + StrZero( _nNumBco, 09, 0 )  + "-" + _cChar2
			
			_nNumBco := _nNumBco + 1
			
		Else
			
			_cChar2 := "14" + StrZero( _nNumBco, 15, 0 )
			
			Z_DVBCO()
			
			SE1->E1_NUMBCO := "14" + StrZero( _nNumBco, 15, 0 ) + _cChar2
			
			_nNumBco := _nNumBco + 1
			
		EndIf
		
		 
	CASE SE1->E1_PORTADO == "041"
		_char2 := StrZero(_nNumBco,08,0)
		Z_DVBCO()
		SE1->E1_NUMBCO := StrZero(_nNumBco,08,0)+"-"+_char2
		_nNumBco := _nNumBco + 1
	CASE SE1->E1_PORTADO == "237"            // Bradesco
		
		_char2:=alltrim(SEE->EE_CODCART) +StrZero(_nNumBco,11,0)
		Z_DVBCO()
		SE1->E1_NUMBCO:=alltrim(SEE->EE_CODCART) +StrZero(_nNumBco,11,0)+"-"+_char2
		_nNumBco := _nNumBco + 1
		
	CASE SE1->E1_PORTADO == "341"         //Itaú
		
		//_char2:=LEFT(SEE->EE_AGENCIA,4)+LEFT(SEE->EE_CONTA,5)+alltrim(SEE->EE_CODCART)+RIGHT(STRZERO(_nNumBco,11,0),8) 
		_char2:=LEFT(SEE->EE_AGENCIA,4)+strzero(val(SEE->EE_CONTA),5)+alltrim(SEE->EE_CODCART)+RIGHT(STRZERO(_nNumBco,11,0),8)
		
		Z_DVBCO()
		SE1->E1_NUMBCO:=alltrim(SEE->EE_CODCART) + StrZero(_nNumBco,8,0)+"-"+_char2
		_nNumBco:=_nNumBco+1
		
	CASE SE1->E1_PORTADO == "399"		// hsbc
		
		_char2:=StrZero(_nNumBco,10,0)
		Z_DVBCO()
		SE1->E1_NUMBCO:=StrZero(_nNumBco,10,0)+_char2
		
		_nNumBco:=_nNumBco+1
		
	CASE SE1->E1_PORTADO == "748"		// sicredi
		_cAno:= ""
		_cAno := (alltrim(str(year(ddatabase))))
		
		_char2:=Substr(_cAno,3,2)+ "2"+StrZero(_nNumBco,05,0)
		Z_DVBCO()
		SE1->E1_NUMBCO:=Substr(_cAno,3,2)+ "/2"+StrZero(_nNumBco,05,0)+"-"+_char2
		_nNumBco:=_nNumBco+1
		
	CASE SE1->E1_PORTADO == "422"		// SAFRA
		// Carteira
		_char2 := Left(GetNewPar("MV_ZAGITSF", "1248"), 4) + StrZero(Val(GetNewPar("MV_ZCTITSF", "01592")), 5) + "109" + StrZero(_nNumBco,8,0)
		
		Z_DVBCO()
		
		SE1->E1_NUMBCO := alltrim(SEE->EE_CODCART) + StrZero(_nNumBco,8,0) + "-" + _char2
		
		_nNumBco := _nNumBco+1
		
	ENDCASE
	
	// [
	SE1->E1_BOLIMP :="S"
	MsUnLock()
	
	If empty(_cBolImp)
		TcSqlExec("UPDATE "+RetSqlName('SEE')+" set EE_FAXATU = '"+ALLTRIM(STR(_nNumBco))+"' WHERE R_E_C_N_O_ = "+ALLTRIM(STR(_nRecno)))
	EndIf
	
Return


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao Z_DVBCO()                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Syntax: Z_DVBCO( <expC1>,<expC2> )  && cod. banco e Nosso Numero
// Return: Retorna <expN1> - Retorna Digito Verificador p/ Banco
Static FUNCTION Z_DVBCO()
	//* Syntax: Z_DVBCO( <expC1>,<expC2> )  && cod. banco e Nosso Numero
	//* Return: Retorna <expN1> - Retorna Digito Verificador p/ Banco
	
	Local nI
	
	Local nAux1
	Local nAux2
	
	Local nTot := 0
	Local nResto
	Local nVal
	
	do case
	case mv_par05=="237"
		
		_num3 :=(val(subs(_char2,1,1)) * 2) + (val(subs(_char2,2,1)) * 7)
		
		_num3 :=_num3 +(val(subs(_char2,3,1)) * 6) + (val(subs(_char2,4,1)) * 5) +;
			(val(subs(_char2,5,1)) * 4) + (val(subs(_char2,6,1)) * 3) +;
			(val(subs(_char2,7,1)) * 2) + (val(subs(_char2,8,1)) * 7)
		
		_num3:=_num3+  (val(subs(_char2,9,1)) * 6) + (val(subs(_char2,10,1)) * 5) +;
			(val(subs(_char2,11,1)) * 4) + (val(subs(_char2,12,1)) * 3) +;
			(val(subs(_char2,13,1)) * 2)
		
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
		
		
	case mv_par05=="001"  && P/ BANCO DO BRASIL
		_num3 := (val(subs(_char2,1,1)) * 7) +;
			(val(subs(_char2,2,1)) * 8) + (val(subs(_char2,3,1)) * 9) +;
			(val(subs(_char2,4,1)) * 2) + (val(subs(_char2,5,1)) * 3) +;
			(val(subs(_char2,6,1)) * 4) + (val(subs(_char2,7,1)) * 5)
		_num3:=_num3+  (val(subs(_char2,8,1)) * 6) + (val(subs(_char2,9,1)) * 7) +;
			(val(subs(_char2,10,1)) * 8) + (val(subs(_char2,11,1)) * 9)
		_num2  := mod(_num3,11)
		if _num2==10
			_char2:="X"
		else
			_char2:=str(_num2,1)
		endif
	case mv_par05=="041" && P/ BANRISUL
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
		
	case mv_par05=="399"  && P/ HSBC Bamerindus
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
		
	case mv_par05=="748"  && P/ BANCO SiCREDI
		_num3 := (val(subs(_char2,01,1)) * 9) +;
			(val(subs(_char2,02,1)) * 8) +;
			(val(subs(_char2,03,1)) * 7) +;
			(val(subs(_char2,04,1)) * 6) +;
			(val(subs(_char2,05,1)) * 5) +;
			(val(subs(_char2,06,1)) * 4) +;
			(val(subs(_char2,07,1)) * 3) +;
			(val(subs(_char2,08,1)) * 2) + 104//176 + 9
		
		_num2 := int(_num3/11)
		
		_num2 := _num2 * 11
		
		_num2 := _num3 - _num2
		
		if _num2 == 0
			_num4 := 0
		else
			_num4 := 11 - _num2
		endif
		if _num4 == 10 .OR. _num4 == 11
			_num4 := 0
		endif
		
		_char2 := str(_num4,1)
		
		
	case mv_par05=="341"  // P/ ITAU
		
		nNum3 :=  iif((val(subs(_char2,01,1)) * 1)<9,(val(subs(_char2,01,1)) * 1),val(substr(str((val(subs(_char2,01,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,01,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,02,1)) * 2)<9,(val(subs(_char2,02,1)) * 2),val(substr(str((val(subs(_char2,02,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,02,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,03,1)) * 1)<9,(val(subs(_char2,03,1)) * 1),val(substr(str((val(subs(_char2,03,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,03,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,04,1)) * 2)<9,(val(subs(_char2,04,1)) * 2),val(substr(str((val(subs(_char2,04,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,04,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,05,1)) * 1)<9,(val(subs(_char2,05,1)) * 1),val(substr(str((val(subs(_char2,05,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,05,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,06,1)) * 2)<9,(val(subs(_char2,06,1)) * 2),val(substr(str((val(subs(_char2,06,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,06,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,07,1)) * 1)<9,(val(subs(_char2,07,1)) * 1),val(substr(str((val(subs(_char2,07,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,07,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,08,1)) * 2)<9,(val(subs(_char2,08,1)) * 2),val(substr(str((val(subs(_char2,08,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,08,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,09,1)) * 1)<9,(val(subs(_char2,09,1)) * 1),val(substr(str((val(subs(_char2,09,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,09,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,10,1)) * 2)<9,(val(subs(_char2,10,1)) * 2),val(substr(str((val(subs(_char2,10,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,10,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,11,1)) * 1)<9,(val(subs(_char2,11,1)) * 1),val(substr(str((val(subs(_char2,11,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,11,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,12,1)) * 2)<9,(val(subs(_char2,12,1)) * 2),val(substr(str((val(subs(_char2,12,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,12,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,13,1)) * 1)<9,(val(subs(_char2,13,1)) * 1),val(substr(str((val(subs(_char2,13,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,13,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,14,1)) * 2)<9,(val(subs(_char2,14,1)) * 2),val(substr(str((val(subs(_char2,14,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,14,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,15,1)) * 1)<9,(val(subs(_char2,15,1)) * 1),val(substr(str((val(subs(_char2,15,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,15,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,16,1)) * 2)<9,(val(subs(_char2,16,1)) * 2),val(substr(str((val(subs(_char2,16,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,16,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,17,1)) * 1)<9,(val(subs(_char2,17,1)) * 1),val(substr(str((val(subs(_char2,17,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,17,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,18,1)) * 2)<9,(val(subs(_char2,18,1)) * 2),val(substr(str((val(subs(_char2,18,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,18,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,19,1)) * 1)<9,(val(subs(_char2,19,1)) * 1),val(substr(str((val(subs(_char2,19,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,19,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,20,1)) * 2)<9,(val(subs(_char2,20,1)) * 2),val(substr(str((val(subs(_char2,20,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,20,1)) * 2),2,0),2,1)))
		
		
		_num4  := MOD(nNum3, 10)
		
		if _num4==0
			_char2 := "0"
		else
			_char2 := STR(10-_num4,1)
		endif
		
		
	case  mv_par05=="422" //  P/ SAFRA com praça ITAU
		
		_num3 :=  iif((val(subs(_char2,01,1)) * 1)<9,(val(subs(_char2,01,1)) * 1),val(substr(str((val(subs(_char2,01,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,01,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,02,1)) * 2)<9,(val(subs(_char2,02,1)) * 2),val(substr(str((val(subs(_char2,02,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,02,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,03,1)) * 1)<9,(val(subs(_char2,03,1)) * 1),val(substr(str((val(subs(_char2,03,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,03,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,04,1)) * 2)<9,(val(subs(_char2,04,1)) * 2),val(substr(str((val(subs(_char2,04,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,04,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,05,1)) * 1)<9,(val(subs(_char2,05,1)) * 1),val(substr(str((val(subs(_char2,05,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,05,1)) * 1),2,0),2,1)))
		
		_num3 :=  _num3+iif((val(subs(_char2,06,1)) * 2)<9,(val(subs(_char2,06,1)) * 2),val(substr(str((val(subs(_char2,06,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,06,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,07,1)) * 1)<9,(val(subs(_char2,07,1)) * 1),val(substr(str((val(subs(_char2,07,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,07,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,08,1)) * 2)<9,(val(subs(_char2,08,1)) * 2),val(substr(str((val(subs(_char2,08,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,08,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,09,1)) * 1)<9,(val(subs(_char2,09,1)) * 1),val(substr(str((val(subs(_char2,09,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,09,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,10,1)) * 2)<9,(val(subs(_char2,10,1)) * 2),val(substr(str((val(subs(_char2,10,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,10,1)) * 2),2,0),2,1)))
		
		_num3 :=  _num3+iif((val(subs(_char2,11,1)) * 1)<9,(val(subs(_char2,11,1)) * 1),val(substr(str((val(subs(_char2,11,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,11,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,12,1)) * 2)<9,(val(subs(_char2,12,1)) * 2),val(substr(str((val(subs(_char2,12,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,12,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,13,1)) * 1)<9,(val(subs(_char2,13,1)) * 1),val(substr(str((val(subs(_char2,13,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,13,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,14,1)) * 2)<9,(val(subs(_char2,14,1)) * 2),val(substr(str((val(subs(_char2,14,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,14,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,15,1)) * 1)<9,(val(subs(_char2,15,1)) * 1),val(substr(str((val(subs(_char2,15,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,15,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,16,1)) * 2)<9,(val(subs(_char2,16,1)) * 2),val(substr(str((val(subs(_char2,16,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,16,1)) * 2),2,0),2,1)))
		
		_num3 :=  _num3+iif((val(subs(_char2,17,1)) * 1)<9,(val(subs(_char2,17,1)) * 1),val(substr(str((val(subs(_char2,17,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,17,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,18,1)) * 2)<9,(val(subs(_char2,18,1)) * 2),val(substr(str((val(subs(_char2,18,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,18,1)) * 2),2,0),2,1))) +;
			iif((val(subs(_char2,19,1)) * 1)<9,(val(subs(_char2,19,1)) * 1),val(substr(str((val(subs(_char2,19,1)) * 1),2,0),1,1))+val(substr(str((val(subs(_char2,19,1)) * 1),2,0),2,1))) +;
			iif((val(subs(_char2,20,1)) * 2)<9,(val(subs(_char2,20,1)) * 2),val(substr(str((val(subs(_char2,20,1)) * 2),2,0),1,1))+val(substr(str((val(subs(_char2,20,1)) * 2),2,0),2,1)))
		
		_num2  := (_num3/10)
		_num4  := (_num2-int(_num2))*10
		if _num4==0
			_char2 := "0"
		else
			_char2 := STR(10-_num4,1)
		endif
	case mv_par05 == '104'
		If SEE->EE_POSCONV <> "2"
			
			nNum3 := ( Val( SubStr( _cChar2, 01, 1  ) ) * 3 )  + ( Val( SubStr( _cChar2, 02, 1  ) ) * 2 )   + ;
				( Val( SubStr( _cChar2, 03, 1  ) ) * 9 )  + ( Val( SubStr( _cChar2, 04, 1  ) ) * 8 )   + ;
				( Val( SubStr( _cChar2, 05, 1  ) ) * 7 )  + ( Val( SubStr( _cChar2, 06, 1  ) ) * 6 )   + ;
				( Val( SubStr( _cChar2, 07, 1  ) ) * 5 )  + ( Val( SubStr( _cChar2, 08, 1  ) ) * 4 )   + ;
				( Val( SubStr( _cChar2, 09, 1  ) ) * 3 )  + ( Val( SubStr( _cChar2, 10, 1  ) ) * 2 )
			
			nNum2  := ( nNum3 / 11 ) + .09
			
			nNum4  := Right( LTrim( Str( nNum2, 12, 2  ) ) , 2 )
			
			nNum5  := 11 - ( Val( Left( nNum4, 1  ) ) )
			
			_cChar2 := Iif( nNum5 <= 9, Str( nNum5, 1 ), Str( Iif( nNum4 = "00", 1, 0 ), 1  ) )
			
		Else
			
			nNum3 := fModulo11( _cChar2, "104" )
			
			_cChar2 := nNum3
			
		EndIf
		
	endcase
return


/*/{Protheus.doc} fM11Caixa
Retorna código da  parcela
@type function
@author Claudio H. Ferreira\Everson da Costa Almeida
@since 10/06/2013
@version 1.0
@param cBar100DV, character, Codigo de Barras 100 DV
@param cBanc, character, Codigo Banco
@return D, Dígito Verificador
/*/
Static Function fM11Caixa( cdata, cBanc )
	Local L, D, P := 0

	If cBanc == "104"       // CAIXA

		L := Len( cdata )

		D := 0

		P := 1

		While L  >  0

			P := P + 1

			D := D + ( Val( SubStr( cData, L, 1  ) ) * P )

			If P = 9

				P := 1

			Endif

			L := L  -  1

		End

		D := 11  -  ( Mod( D, 11  ) )

		If ( D  >  9 )  .OR. ( D == 0 )  .OR. ( D == 1 )

			D := 1

		Endif

		D := AllTrim( Str( D  ) )

	EndIf

Return D


/*/{Protheus.doc} fModulo11
Chamada Mod11
@type function
@author Claudio H. Ferreira\Everson da Costa Almeida
@since 10/06/2013
@version 1.0
@param cData, character, ??
@param cBanc, character, Codigo Banco
@return D, Dígito Verificador
/*/
Static Function fModulo11( cData, cBanc )
	Local L, D, P := 0

	If cBanc == "104"       // CAIXA

		L := Len( cdata )

		D := 0

		P := 1

		While L  >  0

			P := P + 1

			D := D + ( Val( SubStr( cData, L, 1  ) ) * P )

			If P = 9

				P := 1

			Endif

			L := L  -  1

		End

		D := 11  -  ( Mod( D, 11  ) )

		If ( D  >  9 )

			D := 0

		Endif

		D := AllTrim( Str( D  ) )

	EndIf

Return( D )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CHAMADA DA FUNCAO RET_CBARRA()                                  ³
//³ Retorna os strings para inpressão do Boleto                     ³
//³ CB = String para o cód.barras, RN=String com o número digitável ³
//³ Cobrança não identificada, número do boleto = Título + Parcela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Ret_cBarra( cBanco, cAgencia, cConta, cDvCC, cCarteira, cNroDoc, nValor, dVenc, cConvenio, cSeq, lTemDesc, cParcela, cAgComplet, cTipoConv )
	Local cValorFim := StrZero( nValor * 100, 10 )
	Local cNNumSDig := ""
	Local cCpoLivre := ""
	Local cCBSemDig := ""
	Local cCodBarra := ""
	Local cNNum := ""
	Local cFatVenc := ""
	Local cNossoNum := ""

	cParcela := fNParcela( cParcela )
	cFatVenc  := StrZero( dVenc - CToD( "07/10/1997" ), 4 )// Fator Vencimento  -  POSICAO DE 06 A 09

	If cTipoConv == 1

		cNNumSDig := SubStr( cSeq, 1, 10 )

		cNNum := cNNumSDig + fModulo11( cNNumSDig, SubStr( cBanco, 1, 3  ) ) // Nosso Numero

		cNossoNum := cNNumSDig + "-" +  fModulo11( cNNumSDig, SubStr( cBanco, 1, 3  ) )// Nosso Numero para impressao

		cCpoLivre := SubStr( AllTrim( cConvenio ), 1, 15 )  +  cNNumSDig

	Else

		cNNumSDig := SubStr( cSeq, 1, 17 )

		cNNum     := cNNumSDig + fModulo11( cNNumSDig, SubStr( cBanco, 1, 3  ) )// Nosso Numero

		cNossoNum := cNNumSDig + "-" +  fModulo11( cNNumSDig, SubStr( cBanco, 1, 3  ) )// Nosso Numero para impressao

		cCpoLivre := cConvenio + fModulo11( cConvenio, SubStr( cBanco, 1, 3  ) ) + SubStr( cNNumSDig, 3, 3 )  + "1" +  SubStr( cNNumSDig, 6, 3 )  + "4" + SubStr( cNNumSDig, 9 )

		cCpoLivre := cCpoLivre + fModulo11( cCpoLivre, SubStr( cBanco, 1, 3  ) )

	EndIf


	// codigos de barras
	cCBSemDig := cBanco + cFatVenc + cValorFim + cCpoLivre// Dados para Calcular o Dig VerIficador Geral

	cCodBarra := cBanco + fM11Caixa( cCBSemDig, SubStr( cBanco, 1, 3  ) )  + cFatVenc + cValorFim + cCpoLivre// Codigo de Barras Completo

	cPrCpo   := cBanco + SubStr( cCodBarra, 20, 5 )// Digito VerIficador do Primeiro Campo
	cDvPrCpo := AllTrim( Str( fModulo10( cPrCpo  ) ) )

	cSgCpo   := SubStr( cCodBarra, 25, 10 )// Digito VerIficador do Segundo Campo
	cDvSgCpo := AllTrim( Str( fModulo10( cSgCpo  ) ) )

	cTrCpo   := SubStr( cCodBarra, 35, 10 )// Digito VerIficador do Terceiro Campo
	cDvTrCpo := AllTrim( Str( fModulo10( cTrCpo  ) ) )

	cDvGeral := SubStr( cCodBarra, 5, 1 )// Digito VerIficador Geral

	//Linha Digitavel
	cLinDig := SubStr( cPrCpo, 1, 5 )  + "." + SubStr( cPrCpo, 6, 4 )  + cDvPrCpo + " "// Primeiro campo
	cLinDig  += SubStr( cSgCpo, 1, 5 )  + "." + SubStr( cSgCpo, 6, 5 )  + cDvSgCpo + " "// Segundo campo
	cLinDig  += SubStr( cTrCpo, 1, 5 )  + "." + SubStr( cTrCpo, 6, 5 )  + cDvTrCpo + " "// Terceiro campo
	cLinDig  += " " + cDvGeral// Dig verIficador geral
	cLinDig  += "  " + SubStr( cCodBarra, 6, 4 )  + SubStr( cCodBarra, 10, 10 )// Fator de vencimento e valor nominal do titulo


Return( { cCodBarra, cLinDig, cNossoNum } )


/*/{Protheus.doc} ffModulo10
Chamada da Funcao fModulo10()
@type function
@author Claudio H. Ferreira
@since 10/06/2013
@version 1.0
@param cData, caractere, fator para calculo do Modulo10
@Return D, Digito verificador
/*/
Static Function fModulo10( cData  )

	Local L, D, P := 0
	Local B := .F.

	L := Len( cData  )

	B := .T.

	D := 0

	While L  >  0

		P := Val(  SubStr( cData, L, 1 ) )

		If ( B  )

			P := P * 2

			If P  >  9

				P := P  -  9

			EndIf

		EndIf

		D := D + P

		L := L  -  1

		B := !B

	End

	D := 10  -  ( Mod( D, 10  ) )

	If D = 10

		D := 0

	EndIf

Return D
/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Fun‡…o    ³_CepBANRI  ³ Autor³ Claudio H. Ferreira   ³ Data ³28/06/2013  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descri‡…o ³ Rotina que Verifica se o CEP e Valido Para o Banco BANRISUL  ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function _CepBR(_xCEP)

	Local _aArea   := GetArea()
	Local _aAreaSX5:= SX5->(GetArea())
	Local _lRet    := "ATE O VENCIMENTO PAGAR NA REDE BANCARIA"
	Local _xCEPINI := ""
	Local _xCEPFIN := ""

	DbSelectArea("SX5")
	DbSetOrder(1)
	DbSeek(xFilial("SX5")+"ZC",.T.)
	Do While !Eof() .And. SX5->X5_FILIAL==xFilial("SX5") .And. SX5->X5_TABELA == "ZC"
		_xCEPINI :=SubStr(SX5->X5_DESCRI,1,8)
		_xCEPFIN :=SubStr(SX5->X5_DESCRI,1,8)

		// Verifica Se eh Valido
		If left(_xCEP,5) = left(_xCEPINI,5)
			_lRet  :=SubStr(SX5->X5_DESCRI,10,20)
			Exit
		Endif

		DbSelectArea("SX5")
		DbSkip()
	Enddo

	RestArea(_aAreaSX5)
	RestArea(_aArea)
Return(_lRet)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CHAMADA DA FUNCAO NUMPARCELA()                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function NumParcela(_cParcela)
	Local _cRet := ""
	If ASC(_cParcela) >= 65 .Or. ASC(_cParcela) <= 90
		_cRet := StrZero(Val(Chr(ASC(_cParcela)-16)),2)
	Else
		_cRet := StrZero(Val(_cParcela),2)
	Endif
Return(_cRet)

Static Function Modulo11Caixa(cData,cBanc)

	Local L, D, P := 0
	If cBanc == "104"       // CAIXA
		L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
				P := 1
			End
			L := L - 1
		End
		D := 11 - (mod(D,11))

		If (D > 9) .or. (D == 0) .or. (D == 1)
			D := 1
		End
		D := AllTrim(Str(D))
	endif
return (D )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CHAMADA DA FUNCAO MODULO11()                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function Modulo11(cData,cBanc)

	Local L, D, P := 0

	If cBanc == "104"       // CAIXA
		L := Len(cdata)
		D := 0
		P := 1
		While L > 0
			P := P + 1
			D := D + (Val(SubStr(cData, L, 1)) * P)
			If P = 9
				P := 1
			End
			L := L - 1
		End
		D := 11 - (mod(D,11))

		If (D > 9)
			D := 0
		End

		D := AllTrim(Str(D))
	endif
Return(D)

/*/{Protheus.doc} fNParcela
Retorna código da  parcela
@type function
@author Claudio H. Ferreira\Everson da Costa Almeida
@since 10/06/2013
@version 1.0
@param cParcela, character, Codigo Parcela
@return cRet, Codigo Parcela
/*/
Static Function fNParcela( cParcela )
	Local cRet := ""

	If ASC( cParcela ) >=  65 .OR. ASC( cParcela ) <= 90

		cRet := StrZero( Val( Chr( ASC( cParcela )  - 16  ) ) , 2 )

	Else

		cRet := StrZero( Val( cParcela ), 2 )

	EndIf

Return cRet

Static Function CdBarSafra()

	Local cMoeda   := "9"
	Local cAgencia := SEE->EE_AGENCIA
	Local cDgAgen  := SEE->EE_DVAGE
	Local cNroDoc  := SE1->E1_NUMBCO
	Local cConta   := SEE->EE_CONTA
	Local cDgConta := SEE->EE_DVCTA
	Local cBanco   := "422"

	// campo livre
	cCampoL    := "7" + AllTrim(cAgencia) + AllTrim(cDgAgen) + AllTrim(cConta) + AllTrim(cDgConta) + AllTrim(cNroDoc) + '2'

	//campo livre do codigo de barra                   // verificar a conta
	cFatorValor  := fator(SE1->E1_VENCTO) + strzero(SE1->E1_SALDO * 100, 10)

	// campo do digito verificador do codigo de barra
	//cLivre := cBanco + cMoeda + cFatorValor + cCampoL

	cBarra    := cBanco + cMoeda + cFatorValor + cCampoL

	cDigBarra := CALC_5p(cBarra)

	// campo do codigo de barra
	cBarra    := cBanco + cMoeda + cDigBarra + cFatorValor + cCampoL

	// composicao da linha digitavel
	cParte1  := cBanco+cMoeda+Substr(cBarra,20,5)
	cDig1    := DIGIT001( cParte1 )
	cParte1  := cParte1 + cDig1

	cParte2  := SUBSTR(cBarra,25,10) // alterado aqui cParte2  := SUBSTR(cCampoL,7,10)
	cDig2    := DIGIT001( cParte2 )
	cParte2  := cParte2 + cDig2

	cParte3  := SUBSTR(cBarra,35,10)
	cDig3    := DIGIT001( cParte3 )
	cParte3  := cParte3 + cDig3

	cParte4  := cDigBarra
	cParte5  := cFatorValor

	cDigital :=  substr(cParte1,1,5)+"."+substr(cparte1,6,5)+" "+;
		substr(cParte2,1,5)+"."+substr(cparte2,6,6)+" "+;
		substr(cParte3,1,5)+"."+substr(cparte3,6,6)+" "+;
		cParte4+" "+;
		cParte5

	//Aadd(aRet,cBarra)
	//Aadd(aRet,cDigital)
	//Aadd(aRet,cNosso)

Return {cBarra, cDigital}

Static Function CALC_5p(cBarra)

	Local nI

	Local nAux1
	Local nAux2

	Local nTot := 0
	Local nResto
	Local nVal
	Local cRet := ""

	_cConst  := "4329876543298765432987654329876543298765432"

	_cLinha  := cBarra

	For nI := 1 To Len(cLinha)

		nAux1 := Val(SubStr(cLinha, nI, 1))

		nAux2 := Val(SubStr(cConst, nI, 1))

		nTot += (nAux1 * nAux2)

	Next nI

	nResto := nTot % 11

	nVal := 11 - nResto

	If nVal == 10 .Or. nVal == 0

		cRet := "1"

	Else

		cRet := cValToChar(nVal)

	EndIf

Return cRet

Static function Fator(dVencto)
	If Len(ALLTRIM(SUBSTR((dVencto),7,4))) = 4
		cData := SUBSTR((dVencto),7,4)+SUBSTR((dVencto),4,2)+SUBSTR((dVencto),1,2)
	Else
		cData := "20"+SUBSTR((dVencto),7,2)+SUBSTR((dVencto),4,2)+SUBSTR((dVencto),1,2)
	EndIf

	cFator := STR(1000+(STOD(dVencto)-STOD("20000703")),4)
Return(cFator)

Static Function DIGIT001(cVariavel)
	Local Auxi := 0, sumdig := 0

	cbase  := cVariavel
	lbase  := LEN(cBase)
	umdois := 2
	sumdig := 0
	Auxi   := 0
	iDig   := lBase
	While iDig >= 1
		auxi   := Val(SubStr(cBase, idig, 1)) * umdois
		sumdig := SumDig+If (auxi < 10, auxi, (auxi-9))
		umdois := 3 - umdois
		iDig:=iDig-1
	EndDo
	cValor:=AllTrim(STR(sumdig,12))
	nDezena:=VAL(ALLTRIM(STR(VAL(SUBSTR(cvalor,1,1))+1,12))+"0")
	auxi := nDezena - sumdig

	If auxi >= 10
		auxi := 0
	EndIf
Return(str(auxi,1,0))
