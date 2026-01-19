#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPRINTSETUP.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"
#INCLUDE "AP5MAIL.CH"

#IFNDEF WINDOWS
	#DEFINE PSAY SAY
#ENDIF


#Define AjuLinC			  0		// Valor para ajustar o cabeçalho
#Define AjuLinR			100		// Valor para ajustar o rodapé
#Define Salto			 45		// Valor do salto de linha dos itens
#Define LnInicial		340		// Valor em pixels da linha inicial do item
#Define TamLnMemo		170		// Tamanho da linha do campo memo
#Define QLinha			 45		// Quantidade de linhas onde ocorre a quebra
#Define PAD_LEFT		  0		// Alinhamento 'a esquerda
#Define PAD_RIGHT		  1		// Alinhamento ao centro
#Define PAD_CENTER		  2		// Alinhamento 'a direita

#Define  _LF  Chr(10)
#Define   LF CHR(13) + CHR(10) // SALTO DE LINHA (CARRIAGE RETURN + LINE FEED)

User Function SOLPVMAIL()   //Pedido de Venda

	Local aArea     := GetArea()

	If  !Empty(SC5->C5_CLIENTE)
		PvCli("Cliente")
	EndIf

	RestArea(aArea)

Return

Static Function PvCli(cTipo)

	Private lAdjustToLegacy := .T.
	Private lDisableSetup   := .T.
	Private nPag       := 1
	Private nPagina    := 1
	Private nTotPag    := 1
	Private _nMaxItens := 24		// Quantidade maxima de itens por pagina
	Private lIngles    := .T.
	Private NFAZSS     := .T.
	Private cBMPLogo1  := "logo.bmp"
	Private oFont, cCode, oPrn, oPrint
	Private cTotIpi		:= 0
	Private cTotIcm     := 0
	Private cTotSt      := 0
	Private cPesLiq     := 0
	Private cPesBru     := 0

	Private oFont1  := TFont():New("Arial", , 16, , .F., , , , , .F.)
	Private oFont1b := TFont():New("Arial", , 16, , .T., , , , , .F.)
	Private oFont2  := TFont():New("Arial", , 14, , .F., , , , , .F.)
	Private oFont2b := TFont():New("Arial", , 14, , .T., , , , , .F.)
	Private oFont3  := TFont():New("Arial", , 12, , .T., , , , , .F.)
	Private oFont3b := TFont():New("Arial", , 12, , .T., , , , , .F.)
	Private oFont4  := TFont():New("Arial", , 10, , .F., , , , , .F.)
	Private oFont4b := TFont():New("Arial", , 10, , .T., , , , , .F.)
	Private oFont5  := TFont():New("Arial", , 06, , .T., , , , , .F.)
	Private oFont6  := TFont():New("Arial", , 08, , .F., , , , , .F.)
	Private oFont6b := TFont():New("Arial", , 08, , .T., , , , , .F.)
	Private oFont7  := TFont():New("Arial", , 14, , .T., , , , , .F.)
	Private oFont8  := TFont():New("Arial", , 14, , .F., , , , , .F.)
	Private oFont9  := TFont():New("Arial", , 12, , .T., , , , , .F.)
	Private oFont10 := TFont():New("Arial", , 12, , .F., , , , , .F.)

	Private oFont1c  := TFont():New("Courier New", , 16, , .T., , , , , .F.)
	Private oFont2c  := TFont():New("Courier New", , 16, , .F., , , , , .F.)
	Private oFont3c  := TFont():New("Courier New", , 10, , .T., , , , , .F.)
	Private oFont4c  := TFont():New("Courier New", , 10, , .F., , , , , .F.)
	Private oFont5c  := TFont():New("Courier New", , 09, , .T., , , , , .F.)
	Private oFont6c  := TFont():New("Courier New", , 09, , .T., , , , , .F.)
	Private oFont7c  := TFont():New("Courier New", , 14, , .T., , , , , .F.)
	Private oFont8c  := TFont():New("Courier New", , 14, , .F., , , , , .F.)
	Private oFont9c  := TFont():New("Courier New", , 12, , .T., , , , , .F.)
	Private oFont10c := TFont():New("Courier New", , 12, , .F., , , , , .F.)
	Private oBrush1  := TBrush():New("", RGB(190, 190, 190))	// Mais escuro
	Private oBrush2  := TBrush():New("", RGB(215, 215, 215))	// Mais claro
	Private oBrush3  := TBrush():New("", RGB(255, 255, 255))	// Branco

	Define PEN oPen   WIDTH 1 COLOR CLR_BLACK
	Define PEN oBoard WIDTH 5 COLOR CLR_BLACK

	Private aPergs := {}
	Private aRet   := {}
	Private aRetFis:= {}
	Private Condss := 1
	Private cPerg  := 'PVMAIL'
	Private cLocal := "\cprova\"//  "D:\temp\"
	Private nFlags 		  := PD_ISTOTVSPRINTER+PD_DISABLEORIENTATION+PD_DISABLEPAPERSIZE+PD_DISABLEMARGIN
	Private _cEmail  := Space(TamSX3('A1_EMAIL')[01])
	Private _cCopia  := Space(TamSX3('A1_EMAIL')[01])

	cCepPict := PesqPict("SA1", "A1_CEP")
	cCGCPict := PesqPict("SA1", "A1_CGC")


	cArqPed := 'Pedido' +Alltrim(SC5->C5_NUM)+ '.pdf'

	mv_par01 := SC5->C5_NUM
	cFile := cLocal  + cArqPed
	If File( cFile )
		fErase( cFile )
	Endif

//	oPrn := TMSPrinter():New(SM0->M0_NOMECOM)	// Empresa
	oPrn := FWMSPrinter():New(	cArqPed	, IMP_PDF, lAdjustToLegacy	,cLocal	, lDisableSetup, , , , , , .F., )
	oPrn:SetPortrait()							// SetPortrait = Retrato / SetLandscape = Paisagem
	oPrn:SetPaperSize(9)						// Tamanho A4
	oPrn:SetViewPDF(.F.) // Nao abrir o PDF na tela

	LjMsgRun("Por favor aguarde, Gerando Pedido de Venda...",,{|| IniImpri(cTipo) })

//	RptStatus({|| IniImpri(cTipo)}, SM0->M0_NOMECOM)

	oPrn:cPathPDF:= cLocal

	//oPrn:Print()
	//oprn:Preview()
	oPrn:EndPage()
	oPrn:lViewPDF := .T.
	oPrn:Print()

	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI)

	DbSelectArea("SA3")
	DbSetOrder(1)
	DbSeek(xFilial("SA3") + SC5->C5_VEND1)

	aAdd(aPergs, {1, "Email ?? ",     SA1->A1_EMAIL, "", ".T.", " AP5Wab()",    ".T.", 120, .T.})
	aAdd(aPergs, {1, "Copia ??" ,     SA3->A3_EMAIL, "", ".T.", "",    ".T.", 120, .F.})

// 1 - < aParametros > - Vetor com as configurações
// 2 - < cTitle >      - Título da janela
// 3 - < aRet >        - Vetor passador por referencia que contém o retorno dos parâmetros
// 4 - < bOk >         - Code block para validar o botão Ok
// 5 - < aButtons >    - Vetor com mais botões além dos botões de Ok e Cancel
// 6 - < lCentered >   - Centralizar a janela
// 7 - < nPosX >       - Se não centralizar janela coordenada X para início
// 8 - < nPosY >       - Se não centralizar janela coordenada Y para início
// 9 - < oDlgWizard >  - Utiliza o objeto da janela ativa
//10 - < cLoad >       - Nome do perfil se caso for carregar
//11 - < lCanSave >    - Salvar os dados informados nos parâmetros por perfil
//12 - < lUserSave >   - Configuração por usuário

	If ParamBox(aPergs, "Informe os parâmetros",,,,,,,,,.F.)

		LjMsgRun("Por favor aguarde, Enviando PV Por Email...",,{|| EnvMail(MV_PAR01, MV_PAR02,cLocal+cArqPed) })

	ENDIF
	//	ferase(cLocal)
	aPergs := {}
Return

// Funcao para selecionar os dados do Pedido de venda
Static Function IniImpri(cTipo)

	Local lDebug  := .F.

	Private aProd := {}


	IF cTipo == "Cliente"
		cQuery := "SELECT SC6.*, SC5.*, SA1.*,SA3.*, SE4.E4_DESCRI, SB1.B1_DESC " + _LF
		cQuery += "FROM " + RetSQLName("SC5") + " SC5 " + _LF
		cQuery += "	INNER JOIN " + RetSQLName("SE4") + " SE4 " + _LF
		cQuery += "		 ON SE4.E4_FILIAL  = '" + xFilial("SE4") + "' " + _LF
		cQuery += "		AND SE4.E4_CODIGO  = SC5.C5_CONDPAG " + _LF
		cQuery += "		AND SE4.D_E_L_E_T_ = ' ' " + _LF
		cQuery += "	INNER JOIN " + RetSQLName("SA1") + " SA1 " + _LF
		cQuery += "		 ON SA1.A1_FILIAL  = '" + xFilial("SA1") + "' " + _LF
		cQuery += "		AND SA1.A1_COD     = SC5.C5_CLIENTE " + _LF
		cQuery += "		AND SA1.A1_LOJA    = SC5.C5_LOJACLI " + _LF
		cQuery += "		AND SA1.D_E_L_E_T_ = ' ' " + _LF
		cQuery += "	INNER JOIN " + RetSQLName("SC6") + " SC6 " + _LF
		cQuery += "		ON SC5.C5_FILIAL = '" + xFilial("SC6") + "' " + _LF
		cQuery += "		AND SC6.C6_NUM     = SC5.C5_NUM " + _LF
		cQuery += "		AND SC6.D_E_L_E_T_ = ' ' " + _LF
		cQuery += "	INNER JOIN " + RetSQLName("SB1") + " SB1 " + _LF
		cQuery += "		 ON SB1.B1_FILIAL  = '" + xFilial("SB1") + "' " + _LF
		cQuery += "		AND SB1.B1_COD     = SC6.C6_PRODUTO " + _LF
		cQuery += "		AND SB1.D_E_L_E_T_ = ' ' " + _LF
		cQuery += " LEFT JOIN " + RetSQLName("SA3") + " SA3 " + _LF
		cQuery += "      ON SA3.A3_FILIAL = '" + xFilial("SA3") + "' " + _LF
		cQuery += "      AND SA3.A3_COD = SC5.C5_VEND1 " + _LF
		cQuery += "      AND SA3.D_E_L_E_T_ = '' " + _LF
		cQuery += "WHERE   SC5.C5_FILIAL = '" + xFilial("SC5") + "' " + _LF
		cQuery += "	AND SC5.C5_NUM     = '" + mv_par01 + "' " + _LF
		cQuery += "	AND SC5.D_E_L_E_T_ = ' ' " + _LF
		cQuery += "ORDER BY SC5.C5_NUM, SC5.C5_LOJACLI, SC6.C6_ITEM"
	Endif

	If lDebug
		AutoGrLog(cQuery)
		MostraErro()
	EndIf

	TcQuery cQuery New Alias "PV"

	TcSetField('PV', 'C5_DATA1', 'D')
	TcSetField('PV', 'C6_ENTREG', 'D')

	PV->(dbGoTop())
	aAdd(aProd, {})

	While (PV->(!Eof()))
		If Len(aProd[Len(aProd)]) = _nMaxItens
			aAdd(aProd, {})
		EndIf

		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1") + PV->C6_CLI + PV->C6_LOJA)

		cTipoCli := SA1->A1_TIPO

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicializa a funcao fiscal                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaFisSave()
		MaFisEnd()
		MaFisIni(SA1->A1_COD, SA1->A1_LOJA, IIf(cTipo $ "DB","F","C"), cTipo, cTipoCli, Nil, Nil, Nil, Nil, "MATA461")

		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1") + PV->C6_PRODUTO)
		nRecProd := Recno()

		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial("SF4") + PV->C6_TES)
		nRecTes := Recno()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrega os itens para a funcao fiscal         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MaFisAdd(PV->C6_PRODUTO,;  // Codigo do Produto ( Obrigatorio )
		PV->C6_TES,;	  // Codigo do TES ( Opcional )
		PV->C6_QTDVEN,;	  // Quantidade ( Obrigatorio )
		PV->C6_PRCVEN,;	  // Preco Unitario ( Obrigatorio )
		PV->C6_VALDESC,;   // Valor do Desconto ( Opcional )
		"",;	  // Numero da NF Original ( Devolucao/Benef )
		"",;	  // Serie da NF Original ( Devolucao/Benef )
		0,;		  // RecNo da NF Original no arq SD1/SD2
		0,;  // Valor do Frete do Item ( Opcional )
		0,;  // Valor da Despesa do item ( Opcional )
		0,;  // Valor do Seguro do item ( Opcional )
		0,;  // Valor do Frete Autonomo ( Opcional )
		PV->C6_VALOR,;  // Valor da Mercadoria ( Obrigatorio )
		0,;  // Valor da Embalagem ( Opiconal )
		nRecProd,;		  // RecNo do SB1
		nRecTes) 		  // RecNo do SF4
		MaFisWrite(1)

		aRetFis := {MaFisRet(1, "IT_ALIQIPI"), MaFisRet(1, "IT_VALICM"), MaFisRet(1,"IT_ALIQSOL"),MaFisRet(1,"IT_VALSOL"),MaFisRet(1,"IT_VALIPI")} // ALIQ IPI, ALIQ ICM, ALIQ ST

		MaFisEnd()

		aRet := Aclone(aRetFis)


//	aAdd(aProd, {PV->CK_ITEM, PV->CK_PRODUTO, PV->CK_UM, PV->CK_QTDVEN, PV->CK_PRCVEN, PV->CK_VALOR, PV->CK_OBS, PV->CK_ENTREG})
		aAdd(aProd[Len(aProd)], {PV->C6_ITEM, PV->C6_PRODUTO, PV->C6_UM, PV->C6_QTDVEN, PV->C6_PRCVEN, PV->C6_VALOR, "PV->C5_XOBS", PV->C6_ENTREG, PV->B1_DESC,aRet[3],aRet[1]})


		cTotIcm += aRet[2]
		cTotIpi += aRet[5]
		cTotSt  += aRet[4]
		cPesLiq += PV->C6_QTDVEN * SB1->B1_PESO
		cPesBru += PV->C6_QTDVEN * SB1->B1_PESBRU

		PV->(dbSkip())
	End

	PV->(dbGoTop())

	ImpPV(cTipo)

	PV->(dbCloseArea())

//	oPrn:Preview()

Return


Static function EnvMail(cTo,cCC,cAnexo) //Clerio 18.10.2018

	Local cMsg := "", cFile := ""
	Local cUser := "", cPass := ""
	Local xRet
	Local oServer, oMessage
	Local nSendPort := 0
	Local nSendSec := 60
	Local nTimeout := 60


	cUser     := GetMv("MV_RELACNT")//lisscomercio
	cServer   := GetMv("MV_RELSERV")//smtplw.com.br:587
	lRelauth  := SuperGetMv("MV_RELAUTH",, .F.)
	nSendPort := 0
	nSendSec  := 60
	nTimeout  := 0
	cFile := cAnexo
	_cBody := ""+CHR(13)+CHR(10)
	_cBody += ""+CHR(13)+CHR(10)
	_cBody +="Segue anexo cópia do seu pedido, qualquer divergência entrar em contato. SAC 08000 55 9088 | Grande São Paulo (11) 5922-9088"

	oMessage := TMailMessage():New()
	oMessage:Clear()

	oMessage:cDate     := cValToChar( Date() )
	oMessage:cFrom     := GetMv("MV_RELFROM")//"nfe@luisance.com.br"
	oMessage:cTo       := alltrim(cTo)
	oMessage:cCC       := alltrim(cCC)
	oMessage:cSubject  := "Pedido Tintas SOLVENTEX Nº: "+SC5->C5_NUM+".
	oMessage:cBody     := _cBody

	xRet := oMessage:AttachFile( cFile )
	if xRet < 0
		cMsg := "Could not attach file " + cFile
		conout( cMsg )
		return
	endif

	oServer := tMailManager():New()

	If nSendSec == 0
		nSendPort := 25
	Elseif nSendSec == 1
		nSendPort := 465
		oServer:SetUseSSL( GetMV("MV_RELSSL") )
	Else
		nSendPort := 587
		oServer:SetUseTLS( GetMV("MV_RELTLS") )
	Endif

	cUser  := GetMv("MV_RELACNT")//lisscomercio
	cPass  := GETMV("MV_RELPSW")//25luis@nc&

	xRet := oServer:Init( "", cServer, cUser, cPass, , nSendPort )

	if xRet != 0
		cMsg := "Could not initialize SMTP server: " + oServer:GetErrorString( xRet )
		conout( cMsg )
		return
	endif

	xRet := oServer:SetSMTPTimeout( 60 )
	if xRet != 0
		cMsg := "Could not set " + cProtocol + " timeout to " + cValToChar( nTimeout )
		conout( cMsg )
	endif

	xRet := oServer:SMTPConnect()
	if xRet <> 0
		cMsg := "Could not connect on SMTP server: " + oServer:GetErrorString( xRet )
		conout( cMsg )
		return
	endif

	xRet := oServer:SmtpAuth( cUser, cPass )
	if xRet <> 0
		cMsg := "Could not authenticate on SMTP server: " + oServer:GetErrorString( xRet )
		conout( cMsg )
		oServer:SMTPDisconnect()
		return
	endif

	xRet := oMessage:Send( oServer )
	if xRet <> 0
		cMsg := "Could not send message: " + oServer:GetErrorString( xRet )
		conout( cMsg )
	endif

	xRet := oServer:SMTPDisconnect()
	if xRet <> 0
		cMsg := "Could not disconnect from SMTP server: " + oServer:GetErrorString( xRet )
		conout( cMsg )
	endif

	_cLogAnt := Alltrim(SC5->C5_XENVIO)

	_cLogGrv := LF + Replicate( "-", 095 )
	_cLogGrv += LF + Dtoc( dDataBase ) + " - " + Time() +' - ' + AllTrim( Upper( SubStr( cUsuario,7,15 ) ) )
	_cLogGrv += LF + Replicate( "-", 095 )
	_cLogGrv += LF + "Email " + " - " + Time() +' - ' +cTo+" - "+cCC
	_cLogGrv += LF + AllTrim(_cLogAnt)

	RecLock("SC5", .F.)
	SC5->C5_XENVIO := _cLogGrv
	SC5->(MSUNLOCK())

return (.t.)





/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
	±±³Funcao    ³ ImpPV   ³ Autor ³ Luiz Alberto V Alves  ³ Data ³ 14/12/10 ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
	±±³Descricao ³ Imprime PVamento de Vendas                                ³±±
	±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
	±±³ Uso      ³                                                            ³±±
	±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpPV(cTipo)

	Local _aAlturas  := {}		// Armazena as alturas de cada box
	Local _aCab      := {}		// Armazena os dados do cabecalho
	Local _aColunas  := {}		// Armazena as posicoes de cada coluna
	Local _aItens    := {}		// Armazena os dados dos itens do PVamento
	Local _aColParc  := {}		// Armazena as posicoes de cada coluna das parcelas
	Local _aParc     := {}		// Armazena os dados das parcelas
	Local _aObs      := {}		// Armazena os textos das observacoes
	Local _aBoxes    := {}		// Armazena os boxes
	Local _nLinIni   := 550		// Posicao inicial das linhas dos itens
	Local _nLinFim   := 1990	// Posicao final das linhas dos itens
	Local _nI        := 1	// Posicao final das linhas dos itens
	Local _nJ        := 1	// Posicao final das linhas dos itens
	Local  nY        := 1	// Posicao final das linhas dos itens
	Local  nPag      := 1	// Posicao final das linhas dos itens
	Local _nLinEsp   := 55		// Espacamento entre as linhas dos itens
	Local _aLimites  := {0050, 0050, 3000, 2300}	// Limites da borda (superior, esquerda, inferior, direita) janaina
// Define array complementar com posicoes superiores de cada box

	aAdd(_aAlturas, _aLimites[1]								)	// Logotipo
	aAdd(_aAlturas, 300											)	// Cabecalho do PVamento
	aAdd(_aAlturas, _nLinIni									)	// Itens
	aAdd(_aAlturas, _nLinFim									)  	// Total dos itens
	aAdd(_aAlturas, _aAlturas[Len(_aAlturas)] +  2 * _nLinEsp	)	// Condicao de pagamento
	aAdd(_aAlturas, _aAlturas[Len(_aAlturas)] +  2 * _nLinEsp	)	// Parcelas
	aAdd(_aAlturas, _aAlturas[Len(_aAlturas)] +  9 * _nLinEsp	)	// Observacoes

// Define array dos boxes
	aAdd(_aBoxes, {_aLimites[1]				, _aLimites[2]	, _aLimites[3]				, _aLimites[4]	, oBrush3	})	// Box total
	aAdd(_aBoxes, {_aAlturas[2]				, _aLimites[2]	, _nLinIni					, 1900			, oBrush2	})	// Box dados pedido e cliente
	aAdd(_aBoxes, {_aAlturas[2]				, 1900			, _nLinIni					, _aLimites[4]	, Nil		})	// Box numero do PVamento
	aAdd(_aBoxes, {_nLinIni					, 0050			, _nLinIni + _nLinEsp		, _aLimites[4]	, oBrush1	})	// Box cabecalho dos itens
	aAdd(_aBoxes, {_aAlturas[4]				, _aLimites[2]	, _aAlturas[5]-20			, _aLimites[4]	, oBrush1	})	// Box total dos produtos
	aAdd(_aBoxes, {_aAlturas[5]-20			, _aLimites[2]	, _aAlturas[6]-40			, _aLimites[4]	, oBrush1	})	// Box Total IPI
	aAdd(_aBoxes, {_aAlturas[6]-40			, _aLimites[2]	, _aAlturas[6] + 55			, _aLimites[4]	, oBrush1			})	// Box cabecalho das parcelas //janaina
	aAdd(_aBoxes, {_aAlturas[6] + 55		, _aLimites[2]	, _aAlturas[6] + 145		, _aLimites[4]	, oBrush1			})	// Box Total Icms
	aAdd(_aBoxes, {_aAlturas[6] + 145		, _aLimites[2]	, _aAlturas[6] + 235		, _aLimites[4]	, oBrush1			})	// Box Total Icms
	aAdd(_aBoxes, {_aAlturas[6]+235				, _aLimites[2]	, _aLimites[3]			, _aLimites[4]	, Nil		})	// Box observacoes


// Define arrays dos itens
//              Item, Codigo,Desc, Und, Quant, Unit,Total, %Icm, %Ipi
//_aColunas := {0050, 0100, 0400, 1000, 1250 ,1510, 1600, 1800, 2000, 2300}     Janaina        
	_aColunas := {0050, 0100, 0430, 1200,1350, 1510, 1800, 2000, 2150, 2300}
	aAdd(_aItens, {"It"                , oFont3b, 'aProd[nPag][_nI, 1]'                             , oFont4, PAD_CENTER})
	aAdd(_aItens, {"CÓDIGO"            , oFont3b, 'aProd[nPag][_nI, 2]'                             , oFont4, PAD_LEFT  })
	aAdd(_aItens, {"DESCRIÇÃO MATERIAL", oFont3b, 'aProd[nPag][_nI, 9]'                             , oFont4, PAD_LEFT  })
	aAdd(_aItens, {"UND."	          , oFont3b, 'aProd[nPag][_nI, 3]' 			                    , oFont4, PAD_CENTER})
	aAdd(_aItens, {"QTDE." 	           , oFont3b, 'TransForm(aProd[nPag][_nI,4], "@E 999999.9")'    , oFont4, PAD_CENTER})
	aAdd(_aItens, {"UNITÁRIO"         , oFont3b, '"R$ " + TransForm(aProd[nPag][_nI,5], "@E 9,999,999.99")'  , oFont4, PAD_LEFT })
	aAdd(_aItens, {"TOTAL"          , oFont3b, '"R$ " + TransForm(aProd[nPag][_nI,6], "@E 9,999,999.99")', oFont4, PAD_LEFT })
	aAdd(_aItens, {"%ST"             , oFont3b, 'TransForm(aProd[nPag][_nI,10], "@E 999999.9")' , oFont4, PAD_RIGHT })
	aAdd(_aItens, {"%IPI"             , oFont3b, 'TransForm(aProd[nPag][_nI,11], "@E 999999.9")' , oFont4, PAD_RIGHT })

// Define arrays das parcelas
	_aColParc := {0050, 0400, 0800, 1350}
//_aColParc := {0050, 0400, 0800, 1350}
	aAdd(_aParc, {"PARCELA"   , oFont4b, 'StrZero(_nI, 2)'												, oFont4, PAD_CENTER})
	aAdd(_aParc, {"VENCIMENTO", oFont4b, 'DToC(aParcelas[_nI, 1])'										, oFont4, PAD_CENTER})
	aAdd(_aParc, {"VALORES"   , oFont4b, '"R$ " + TransForm(aParcelas[_nI, 2], "@E 999,999,999.99")'	, oFont4, PAD_RIGHT })
	aAdd(_aParc, {"TESTE"   , oFont4b, '"R$ " + TransForm(aParcelas[_nI, 3], "@E 999,999,999.99")'	, oFont4, PAD_RIGHT })




// Define array com as observacoes
	aAdd(_aObs, {0120, "Site: www.solventex.com.br  email: vendas@solventex.com.br " 	   																	, oFont4})
	aAdd(_aObs, {0120, "(11) 5922-9088 ou 08000-55-9088"  																									, oFont4})
//	aAdd(_aObs, {0120, "                                      "  						     														   		, oFont4})
	aAdd(_aObs, {0080, "Condicoes  Gerais :" 																												, oFont3})
	aAdd(_aObs, {0110, "Reservamo-nos o direito de negar a aprovacao do pedido ou parte dele.Nao reconhecemos cancelamentos"								, oFont4})
	aAdd(_aObs, {0110, "ou entendimentos verbais. Tambem nao serao aceitas por nos anulacoes de pedidos assinados, apos a entrega de mercadorias."			, oFont4})
	aAdd(_aObs, {0110, "Estragos ou extravios correm por conta e risco do comprador. Somente reconheceremos pagamento quando efetuados"						, oFont4})
	aAdd(_aObs, {0110, "diretamente a  nossa firma, nossa conta bancaria ou pessoa munida da procuracao por nos ortogada. Para efeitos judiciais"    		, oFont4})
	aAdd(_aObs, {0110, "as demandas correrao pelo fórum de SAO PAULO. As mercadorias por nos fornecidas estão sujeitas a cobranca de I.P.I. "				, oFont4})
	aAdd(_aObs, {0080, "OBSERVAÇÕES:"	 																													, oFont3})
	aAdd(_aObs, {0120, "PRAZO DE ENTREGA DE ATÉ 7 DIAS PARA PRODUTOS DE LINHA E ATÉ 10 DIAS PARA PRODUTOS"			, oFont4})
	aAdd(_aObs, {0120, " ESPECIAIS APÓS A LIBERAÇÃO DO CRÉDITO"														, oFont4})
	aAdd(_aObs, {0110, substr(PV->C5_XOBS,1,083)			, oFont4})
	aAdd(_aObs, {0110,  substr(PV->C5_XOBS,084,090)		, oFont4})
	aAdd(_aObs, {0110,  substr(PV->C5_XOBS,091,098)		, oFont4})
	aAdd(_aObs, {0110,  substr(PV->C5_XOBS,103,108)		, oFont4})
	aAdd(_aObs, {0110,  substr(PV->C5_XOBS,109,250)		, oFont4})
/*
*/
	nTotPag   := Len(aProd)
	aParcelas := Condicao(1000, PV->C5_CONDPAG, , dDataBase)

// Cabecalho
	If cTipo == "Cliente"
		aAdd(_aCab, {0325, 0070, "'CLIENTE: ' + PV->A1_COD + '-' + PV->A1_NOME"								, oFont3, PAD_LEFT  })
		aAdd(_aCab, {0360, 0070, "'ENDEREÇO: ' + PV->A1_END"													, oFont3, PAD_LEFT  })
		aAdd(_aCab, {0400, 0070, "'BAIRRO: ' + PV->A1_BAIRRO"													, oFont3, PAD_LEFT  })
		aAdd(_aCab, {0400, 0680, "'CIDADE: ' + alltrim(PV->A1_MUN) + ' / ' + PV->A1_EST"								, oFont3, PAD_LEFT  })
		aAdd(_aCab, {0400, 1600, "'CEP: ' + PV->A1_CEP"														, oFont3, PAD_LEFT  })
		aAdd(_aCab, {0440, 0070, "'FONE: ' + PV->A1_TEL"														, oFont3, PAD_LEFT  })
//		aAdd(_aCab, {0440, 0680, "'FAX: ' + PV->A1_FAX"														, oFont3, PAD_LEFT  })
		aAdd(_aCab, {0440, 1213, "'DATA DA EMISSÃO: ' + DToC(SToD(PV->C5_EMISSAO))"							, oFont3, PAD_LEFT  })

		DbSelectArea("SA4")
		DbSetOrder(1)
		DbSeek( xFilial("SA4")+PV->C5_TRANSP )
		_cTransp := alltrim(SA4->A4_NOME)

		aAdd(_aCab, {0480, 0070, "'CNPJ: ' + Transform(PV->A1_CGC, cCgcPict)"									, oFont3, PAD_LEFT  })
		aAdd(_aCab, {0440, 0680, "'IE: ' + PV->A1_INSCR"														, oFont3, PAD_LEFT  })
		aAdd(_aCab, {0480, 0680, "'TRANSPORTADORA: '+PV->C5_TRANSP + '-' + _cTransp "														, oFont3, PAD_LEFT  })

	EndIf

//	C=CIF;F=FOB;T=Por conta terceiros;R=Por conta remetente;D=Por conta destinatário;S=Sem frete  
	if PV->C5_TPFRETE == 'C'
		cFrete := 'CIF'
	elseif PV->C5_TPFRETE == 'F'
		cFrete := 'FOB'
	elseIf PV->C5_TPFRETE == 'T'
		cFrete := 'Por conta terceiros'
	elseif PV->C5_TPFRETE == 'R'
		cFrete := 'Por conta remetente'
	elseif PV->C5_TPFRETE == 'D'
		cFrete := 'Por conta destinatário'
	elseif PV->C5_TPFRETE == 'S'
		cFrete := 'Sem frete'
	endif



	aAdd(_aCab, {0530, 0070, "'VENDEDOR: ' + PV->C5_VEND1 + ' ' + AllTrim(PV->A3_NREDUZ) + '  (' + PV->A3_DDDTEL + ')' + PV->A3_TEL + ' ' + AllTrim(PV->A3_EMAIL)", oFont3, PAD_LEFT  })  //Adicionado por Martins
	IF cTipo == "Cliente"
		aAdd(_aCab, {0530, 1300, "'TIPO FRETE: ' +PV->C5_TPFRETE+' - '+cFrete", oFont3, PAD_LEFT  })  //Adicionado por Martins
	Endif
	aAdd(_aCab, {0360, 1920, "'Pedido de Venda Nº'"																, oFont1b, PAD_CENTER})
	aAdd(_aCab, {0440, 2050, "PV->C5_NUM"																	, oFont1, PAD_CENTER})
	aAdd(_aCab, {0020, _aLimites[4] - 50, "'Pág: ' + StrZero(nPag, 3) + ' de ' + StrZero(nTotPag, 3)"		, oFont6, PAD_RIGHT })

	nTotal := 0
	For nPag := 1 To nTotPag
		// Cria nova pagina
		If nPag > 1
			oPrn:StartPage()
		elseif nPag == 1

			oPrn:StartPage()
		EndIf

		// Imprime boxes
		For _nI := 1 To Len(_aBoxes)
			If _aBoxes[_nI, 5] <> Nil
				oPrn:FillRect({_aBoxes[_nI, 1], _aBoxes[_nI, 2], _aBoxes[_nI, 3], _aBoxes[_nI, 4]},oBrush2 )
			EndIf
			oPrn:Box(_aBoxes[_nI, 1], _aBoxes[_nI, 2], _aBoxes[_nI, 3], _aBoxes[_nI, 4],)	// Box Total
		Next
		// Imprime cor de fundo dos itens
		Li := _nLinIni + 2 * _nLinEsp
		For _nI := 2 To Len(aProd[nPag]) Step 2
			oPrn:FillRect({Li, _aLimites[2], Li + _nLinEsp, _aLimites[4]}, oBrush2)
			Li += 2 * _nLinEsp
		Next
		// Imprime cor de fundo das parcelas
/*	Li := _aAlturas[6] + 2 * _nLinEsp
		For _nI := 2 To Len(aParcelas) Step 2
		oPrn:FillRect({Li, _aColParc[1], Li + _nLinEsp, _aColParc[4]}, oBrush2)
		Li += 2 * _nLinEsp
		Next
	*/
		For _nI := 1 To Len(_aCab)
			oPrn:Say(_aCab[_nI][1], _aCab[_nI][2], &(_aCab[_nI][3]), _aCab[_nI][4], , , , _aCab[_nI][5])
		Next

		Li     := _nLinIni

		// Imprime cabecalho dos itens
		For _nJ := 1 To Len(_aColunas) - 1
			oPrn:Say(Li + 20, (_aColunas[_nJ] + _aColunas[_nJ + 1]) / 2, _aItens[_nJ][1], _aItens[_nJ][2], , , , PAD_CENTER)
		Next
		Li += _nLinEsp
		// Itens
		For _nI := 1 To Len(aProd[nPag])
			SB1->(dbSetOrder(1), dbSeek(xFilial("SB1") + aProd[nPag][_nI, 2]))

			For _nJ := 1 To Len(_aColunas) - 1
				IF _nJ < 8
					oPrn:Say(Li + 20, If(_aItens[_nJ][5] == PAD_LEFT, _aColunas[_nJ] + 010, If(_aItens[_nJ][5] == PAD_RIGHT, _aColunas[_nJ + 1] - 010, (_aColunas[_nJ] + _aColunas[_nJ + 1]) / 2)), &(_aItens[_nJ][3]), _aItens[_nJ][4], , , , _aItens[_nJ][5])
				ELSE
					oPrn:Say(Li + 20, If(_aItens[_nJ][5] == PAD_LEFT, _aColunas[_nJ] + 010, If(_aItens[_nJ][5] == PAD_RIGHT, _aColunas[_nJ ] - 010, (_aColunas[_nJ] + _aColunas[_nJ + 1]) / 2)), &(_aItens[_nJ][3]), _aItens[_nJ][4], , , , _aItens[_nJ][5])
				ENDIF
			Next

			nTotal += aProd[nPag][_nI, 6]
			Li     += _nLinEsp
		Next
		//Linhas verticais
		For _nJ := 1 To Len(_aColunas)
			If _nJ == 4
				oPrn:Line(_nLinIni, _aColunas[_nJ], _nLinFim+455, _aColunas[_nJ]) // condicao para linha Vertical ir até os totalizadores
			else
				oPrn:Line(_nLinIni, _aColunas[_nJ], _nLinFim, _aColunas[_nJ])
			Endif
		Next

		If nPag = nTotPag
			oPrn:Say(_aAlturas[4] + 30, 1200				, 	"VALOR TOTAL DO ORÇAMENTO:"						, oFont3, , , , PAD_LEFT )
			oPrn:Say(_aAlturas[4] + 40, _aLimites[4] - 320 , 'R$ ' + TransForm(nTotal, "@E 999,999,999.99")  , oFont3, , , , PAD_LEFT)
			oPrn:Say(_aAlturas[6] + 10, 0080				, "CONDIÇÃO DE PAGAMENTO: " + PV->E4_DESCRI	, oFont3, , , , PAD_LEFT )


		EndIf

		// Imprime parcelas

		aParcelas := Condicao(nTotal, PV->C5_CONDPAG, , dDataBase)

		Li := _aAlturas[5]

		oPrn:Say(Li + 08, 1200				, 	'VALOR TOTAL IPI:'						, oFont3, , , , PAD_LEFT )
		oPrn:Say(Li, _aLimites[4] - 320 , 'R$ ' + TransForm(cTotIpi, "@E 999,999,999.99")  , oFont3, , , , PAD_LEFT)

		oPrn:Say(Li + 08, 0080				, 	'PESO LIQ: '	, oFont3, , , , PAD_LEFT )
		oPrn:Say(Li + 08, 0280	, 	TransForm(cPesLiq, "@E 999,999,999.99")	, oFont3, , , , PAD_LEFT )

		oPrn:Say(_aAlturas[4] + 30, 0080	, 	'PESO BRU: '	, oFont3, , , , PAD_LEFT )
		oPrn:Say(_aAlturas[4] + 30, 0280	, 	TransForm(cPesBru, "@E 999,999,999.99")	, oFont3, , , , PAD_LEFT )


		oPrn:Say(Li + 105, 1200				, 	'VALOR TOTAL ST:'						, oFont3, , , , PAD_LEFT )
		oPrn:Say(Li + 105, _aLimites[4] - 320 , 'R$ ' + TransForm(cTotSt, "@E 999,999,999.99")  , oFont3, , , , PAD_LEFT)

		oPrn:Say(Li + 205, 1200				, 	'VALOR TOTAL ICMS:'						, oFont3, , , , PAD_LEFT )
		oPrn:Say(Li + 205, _aLimites[4] - 320 , 'R$ ' + TransForm(cTotIcm, "@E 999,999,999.99")  , oFont3, , , , PAD_LEFT)

		oPrn:Say(Li + 295, 1200				, 	'VALOR TOTAL COM IMPOSTOS:'						, oFont3, , , , PAD_LEFT )
		oPrn:Say(Li + 295, _aLimites[4] - 320 , 'R$ ' + TransForm(nTotal+cTotSt+cTotIpi, "@E 999,999,999.99")  , oFont3, , , , PAD_LEFT)


		Li+=60

		SCJ->(dbSetOrder(1), dbSeek(xFilial("SCJ")+PV->C5_NUM))

		cTexto	:= '' //>>>>>>>>>>>>>>>>>>>>ADY->ADY_ZINFAD
		nLinTxt := MlCount(cTexto,130)
		For nY := 1 To nLinTxt
			cLin:=RTRIM(MEMOLINE(cTexto, 130, nY)) //recuperar

			oPrn:Say(Li, 0080,cLin, oFont4, , , , PAD_LEFT )

			Li+=40

			If Li > (_aAlturas[7]-50)
				Exit
			Endif
		Next

/*	// Cabecalho das parcelas
		For _nJ := 1 To Len(_aColParc) - 1
		oPrn:Say(Li + 10, (_aColParc[_nJ] + _aColParc[_nJ + 1]) / 2, _aParc[_nJ][1], _aParc[_nJ][2], , , , PAD_CENTER)
		Next
	Li += _nLinEsp
	// Parcelas
		If nPag = nTotPag
			For _nI := 1 To Len(aParcelas)
				For _nJ := 1 To Len(_aColParc) - 1
				oPrn:Say(Li + 10, If(_aParc[_nJ][5] == PAD_LEFT, _aColParc[_nJ] + 010, If(_aParc[_nJ][5] == PAD_RIGHT, _aColParc[_nJ + 1] - 010, (_aColParc[_nJ] + _aColParc[_nJ + 1]) / 2)), &(_aParc[_nJ][3]), _aParc[_nJ][4], , , , _aParc[_nJ][5])
				Next
			
			Li     += _nLinEsp
			Next
		EndIf
	//Linhas verticais
		For _nJ := 1 To Len(_aColParc)
		oPrn:Line(_aAlturas[6], _aColParc[_nJ], _aAlturas[7], _aColParc[_nJ])
		Next
	*/
		// Imprime observacoes
		Li := _aAlturas[7] - 240
		For _nI := 1 To Len(_aObs)
			oPrn:Say(Li, _aObs[_nI][1], _aObs[_nI][2], _aObs[_nI][3], , , , PAD_LEFT)
			Li += _nLinEsp
		Next

		//oPrn:SayBitmap(0070, 0080, "logo.bmp", 0741, 0200)
		//	oPrn:Say( 0070, 1000, SM0->M0_NOMECOM,oFont3,100 )
		oPrn:SayBitmap(0100, 0100, "lgrl"+cEmpAnt+".bmp", 0500, 0150)
		oPrn:Say( 0090, 0800, SM0->M0_NOMECOM,oFont1b,100 )
		oPrn:Say( 0150, 0800, SM0->M0_ENDENT,oFont1b,100 )
		oPrn:Say( 0200, 0800, TransForm(SM0->M0_CEPENT,cCepPict) + ' - ' + AllTrim(SM0->M0_CIDENT) + ' - ' + AllTrim(SM0->M0_ESTENT),oFont1b,100 )
		oPrn:Say( 0250, 0800, 'CNPJ: ' + TransForm(SM0->M0_CGC,cCGCPict) + ' IE.: ' + SM0->M0_INSC,oFont1b,100 )
//		oPrn:Say( 0250, 1730, "VALIDADE DA COTAÇÃO: 5 DIAS",oFont6b,100 )



//	oPrn:SayBitmap(0070, 0080, "logo.jpg", 0741, 0395)
//		oPrn:SayBitmap(_aAlturas[6] + 10, (_aColParc[4] + _aLimites[4] - 285) / 2 , "selo.jpg", 285, 535)
//	oPrn:SayBitmap(_aAlturas[6] + 10, _aColParc[4] + 20, "selo.jpg", 297, 535)

		oPrn:EndPage()
	Next nPag

Return

Static Function AjustaSX1(cPerg)

	Local _sAlias	:= Alias()
	Local aCposSX1	:= {}
	Local nX 		:= 0
	Local lAltera	:= .F.
	Local nCondicao
	Local cKey		:= ""
	Local nJ			:= 0


	Local aPerg   := {}
	Local i       := 0
	Default cPerg := ""

	aAdd(aPerg, {cPerg, '01', 'Email:'	, "MV_CH1", "C",60,0,"G","MV_PAR01","","","","","",""})
	aAdd(aPerg, {cPerg, '02', 'Copia:'	, "MV_CH2", "C",60,0,"G","MV_PAR02","","","","","",""})

	DbSelectArea("SX1")
	DbSetOrder(1)

	For i := 1 To Len(aPerg)

		If  !(SX1->( DbSeek( padr(aPerg[i,1],10) + aPerg[i,2])))

			RecLock("SX1",.T.)
			Replace X1_GRUPO   	With aPerg[i,01]
			Replace X1_ORDEM   	With aPerg[i,02]
			Replace X1_PERGUNT 	With aPerg[i,03]
			Replace X1_VARIAVL 	With aPerg[i,04]
			Replace X1_TIPO	   	With aPerg[i,05]
			Replace X1_TAMANHO	With aPerg[i,06]
			Replace X1_PRESEL  	With aPerg[i,07]
			Replace X1_GSC	   	With aPerg[i,08]
			Replace X1_VAR01   	With aPerg[i,09]
			Replace X1_F3	  	With aPerg[i,10]
			Replace X1_DEF01   	With aPerg[i,11]
			Replace X1_DEF02   	With aPerg[i,12]
			Replace X1_DEF03   	With aPerg[i,13]
			Replace X1_DEF04   	With aPerg[i,14]
			Replace X1_VALID   	With aPerg[i,15]
			SX1->( MsUnlock() )

		EndIf

	Next i


Return



User Function zAtuPerg(cPergAux, cParAux, xConteud)
	Local aArea      := GetArea()
	Local nPosCont   := 8
	Local nPosPar    := 14
	Local nLinEncont := 0
	Local aPergAux   := {}
	Default xConteud := ''

	//Se não tiver pergunta, ou não tiver ordem
	If Empty(cPergAux) .Or. Empty(cParAux)
		Return
	EndIf

	//Chama a pergunta em memória
	Pergunte(cPergAux, .F., /*cTitle*/, /*lOnlyView*/, /*oDlg*/, /*lUseProf*/, @aPergAux)

	//Procura a posição do MV_PAR
	nLinEncont := aScan(aPergAux, {|x| Upper(Alltrim(x[nPosPar])) == Upper(cParAux) })

	//Se encontrou o parâmetro
	If nLinEncont > 0
		//Caracter
		If ValType(xConteud) == 'C'
			&(cParAux+" := '"+xConteud+"'")

			//Data
		ElseIf ValType(xConteud) == 'D'
			&(cParAux+" := sToD('"+dToS(xConteud)+")'")

			//Numérico ou Lógico
		ElseIf ValType(xConteud) == 'N' .Or. ValType(xConteud) == 'L'
			&(cParAux+" := "+cValToChar(xConteud)+"")

		EndIf

		//Chama a rotina para salvar os parâmetros
		__SaveParam(cPergAux, aPergAux)
	EndIf

	RestArea(aArea)
Return
