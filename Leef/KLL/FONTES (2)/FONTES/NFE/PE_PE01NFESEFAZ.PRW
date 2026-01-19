#include 'protheus.ch'
#include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PE       ³ Autor ³ MAIA				    ³ Data ³`24/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada para tratamento dos dados do XML da nota  ³±±
±±³          ³ fiscal eletronica. Disparado de NFESEFAZ.PRW               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function PE01NFESEFAZ()

// ===================================================================================================================================== ***** //
// ***** ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ***** //
// Valores passados em PARAMIXB para o P.E. via NFESEFAZ.PRW                                                                             ***** //
// o NFESEFA.PRW foi ajustado para passar os dados da aDI (Importacao) e da aExp (exportacao) e aTotal (Totalizacoes da Nota)            ***** //
//                                                                                                                                       ***** //
// aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque, aTotal, aDI, aExp}       ***** //
//                                                                                                                                       ***** //
// ***** ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ATENCAO ***** //
// ===================================================================================================================================== ***** //

Local aArea     := GetArea()
Local aAreaSF2  := SF2->( GetArea() )
Local aAreaSD2  := SD2->( GetArea() )
Local aAreaSF1  := SF1->( GetArea() )
Local aAreaSD1  := SD1->( GetArea() )
Local aAreaSF4  := SF4->( GetArea() )

Local aProduto  := PARAMIXB[1]
Local cMensCli  := PARAMIXB[2]
Local cMensFis  := PARAMIXB[3]
Local aDest 	:= PARAMIXB[4]
Local aNota 	:= PARAMIXB[5]
Local aInfoItem	:= PARAMIXB[6]
Local aDupl		:= PARAMIXB[7]
Local aTransp	:= PARAMIXB[8]
Local aEntrega	:= PARAMIXB[9]
Local aRetirada	:= PARAMIXB[10]
Local aVeiculo	:= PARAMIXB[11]
Local aReboque	:= PARAMIXB[12]
// Jean Rehermann - Solutio IT - 20/05/2020
Local aEspvol   := PARAMIXB[14]
// Machado - Leef - 17/03/23
Local aProcRef  := PARAMIXB[18]
Local nVolume   := 0
Local cEspeci   := ""
Local lSemFret  := .F. // Jean Rehermann - Solutio IT - 02/07/2020 - .F. É com frete e .T. é sem frete
//-----------------------------------------

/* vetores incluidos a mais no nfesefaz */
//Local aTotal    := PARAMIXB[13]
//Local aDI       := PARAMIXB[14]
//Local aExp      := PARAMIXB[15]

Local nI
Local nPos
Local cTipo         := ''
Local aMsgTES       := {}
Local aMsgFormulas  := {}
Local aNFOri        := {}
Local cNum          := ""
Local cNotasDev     := ""
local lc5AtoConc    := .f.  // se Ato Concessorio já foi incluido em infAdic

// uso o CFOP para identificar o tipo da nota fiscal (entrada ou saida)
If aProduto[1,7] >= '5000'
	cTipo := '1'    // saida
Else
	cTipo := '0'    // entrada
EndIf

//alert('PE01NFESEFAZ')
If cTipo = '1' // saida   SF2 SD2

	cMensPed:= ""
	cNotasDev := ""
	nItem := 0

	cQuery := " SELECT  D2_FILIAL,D2_DOC,D2_SERIE,D2_CLIENTE,D2_LOJA,D2_ITEM,D2_COD, SD2.R_E_C_N_O_ AS RECSD2 "
	cQuery += " FROM " + RetSqlName("SD2") + " SD2 "
	cQuery += " WHERE SD2.D2_FILIAL  = '" + xFilial("SD2") + "' "
	cQuery += "   AND SD2.D2_DOC     = '" + SF2->F2_DOC    + "' "
	cQuery += "   AND SD2.D2_SERIE   = '" + SF2->F2_SERIE  + "' "
	cQuery += "   AND SD2.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY   D2_FILIAL,D2_DOC,D2_SERIE,D2_CLIENTE,D2_LOJA,D2_ITEM "

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "CLAS", .F., .T.)
	
	DbGoTop()
	While !Eof()

	    DbSelectArea("SD2")
	    DbGoto( CLAS->RECSD2 )

		dbSelectArea("SC5")
		dbSetOrder(1)
		MsSeek(xFilial("SC5")+SD2->D2_PEDIDO)

		lSemFret := ( C5_TPFRETE == "S" ) // Jean Rehermann - Solutio IT - 02/07/2020

		/* ponto 1.1  Pedido */
		If !Empty( SD2->D2_PEDIDO ) //.and. Empty( cMensPed )

			If !( "Pedido: " $ cMensCli )
				cMenscli	+= ' Pedido: ' + SD2->D2_PEDIDO
			EndIf

			If !( SD2->D2_PEDIDO $ cMensCli )
				cMenscli	+= '/' + SD2->D2_PEDIDO
			EndIf

		EndIF

		//------------------------------------------------
		// leef - machado - ch 62852 - 22/10/22
		// aproveitando que o C5 esta posicionado.
		if !empty(sc5->c5_atoconc) .and. !lc5AtoConc
		   lc5AtoConc:=.t.
           aadd(aProcRef, {AllTrim(sc5->c5_atoconc), "3"})	
           //                  tag nProc             tag indProc SECEX/RFB
		endif
		//------------------------------------------------
		/* ponto 1.3  - Descricao Condicao de Pagamento */
		DbSelectArea("SF4") // * Tipos de Entrada e Saida
		dbSetOrder(1)
		SF4->( dbSeek(xFilial('SF4') + SD2->D2_TES) )
		If SF4->F4_DUPLIC == "S"
			dbSelectArea("SE4")
			dbSetOrder(1)
			IF DBSeek(xFilial("SE4")+SC5->C5_CONDPAG)
				if !Empty( SE4->E4_DESCRI ) .and. !( SE4->E4_DESCRI $ cMensCli )
					cMenscli	+= ' Condicao de Pagamento: ' + SE4->E4_DESCRI
				Endif
			endif
		Endif

		/* ponto 1.6  - Repascho */
		if !(empty(SC5->C5_REDESP))
			dbSelectArea("SA4")
			dbSetOrder(1)
			IF DBSeek(xFilial("SA4")+SC5->C5_REDESP)
				if !Empty( SA4->A4_NOME ) .and. !( SA4->A4_NOME $ cMensCli )
				 	cMenscli	+= ' Redespacho: ' + alltrim(SA4->A4_NOME) +  ' Cgc: '  + cvaltochar(SA4->A4_CGC) + ' Tel: ' + cvaltochar(SA4->A4_DDD) + '-' + cvaltochar(SA4->A4_TEL) + ' End: ' + cvaltochar(SA4->A4_END)
				endif
			endif
		endif

		// ponto 1.8 nota de Devolucao
		if SF2->F2_TIPO = "D" .and. !Empty(SD2->D2_NFORI)
			//nPos := aScan( aNFOri, SD2->D2_NFORI  )
			//
			nPos := aScan(aNFOri,{|x| x[1]==SD2->D2_NFORI })
			If nPos == 0
				Aadd( aNFOri, { SD2->D2_NFORI,;
				                 SD2->D2_SERIORI} )
			EndIf
		EndIf

		/* ponto 1.7  - formulas TES */
		//   - informacao de mensagens das TES
		DbSelectArea("SM4") // * Formulas
		dbSetOrder(1)
		DbSelectArea("SF4") // * Tipos de Entrada e Saida
		dbSetOrder(1)
		SF4->( dbSeek(xFilial('SF4') + SD2->D2_TES) )
		aMsgTES := {SF4->F4_FORMULA,SF4->F4_FORM1,SF4->F4_FORM2}
		For nI := 1 to Len(aMsgTES)
			If ! Empty(aMsgTES[nI])
				nPos := aScan( aMsgFormulas , aMsgTES[nI] )
				If nPos == 0
					aAdd( aMsgFormulas , aMsgTES[nI] )
					cMensCli += Iif(Empty(AllTrim(FORMULA(aMsgTES[nI]))), '', AllTrim(FORMULA(aMsgTES[nI]))+'/p/')
				Endif
			Endif
		Next

		DbSelectArea("CLAS")
		DbSkip()
	EndDo
	CLAS->( DbCloseArea() )

	If !lSemFret // Jean Rehermann - Solutio IT - 02/07/2020 - Se não for sem frete

		// Jean Rehermann - Solutio IT - 20/05/2020 - Ajusta a quantidade de volumes
		nVolume := GetVolD00( SF2->F2_DOC, SF2->F2_SERIE )
		cEspeci := Iif( nVolume == 0, SF2->F2_ESPECI1, Iif( nVolume > 1 , "VOLUMES", "VOLUME" ) )
		nVolume := Iif( nVolume == 0, SF2->F2_VOLUME1, nVolume )

		Reclock("SF2",.F.)
			SF2->F2_VOLUME1	:= nVolume
			SF2->F2_VOLUME2	:= 0
			SF2->F2_VOLUME3	:= 0
			SF2->F2_VOLUME4	:= 0
			SF2->F2_ESPECI1 := cEspeci
			SF2->F2_ESPECI2 := ""
			SF2->F2_ESPECI3 := ""
			SF2->F2_ESPECI4 := ""
		SF2->( MsUnlock() )

		// Jean Rehermann - Solutio IT - 16/09/2020 - Não poderá adicionar apenas, terá que zerar o array
		// para adicionar apenas os dados tratados acima de volume e espécie
		// Removi em 16/09/2020 o ajuste inserido pelo Jorge Alberto em 20/08/2020
		aEspVol := {}
		aAdd( aEspVol, {cEspeci, nVolume, SF2->F2_PLIQUI, SF2->F2_PBRUTO} )

	EndIf

	// 	ponto 1.9  - dados adicionais da nota de devolucao
	If Len( aNFOri ) > 0
		cMensCli += ' Devolucao ref. Nota(s) Num: '
		cNum := Space(0)
		For nI := 1 to Len( aNFOri )
			cNum += AllTrim(aNFOri[nI,1])+' Serie ' + AllTrim(aNFOri[nI,2])+'/p/'
		Next
		cMensCli += cNum+'/p/'
	Endif

	//Envia E-mail MAN
	IF ALLTRIM(SF2->F2_CLIENTE) $ "003669"
		xEmlMAN(SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA)
	ENDIF

Else // entrada  SF1 SD1

	SD1->( dbSetOrder(1) )
	SD1->( dbSeek(xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA) )
	Do While !Eof() .and. xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA == SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA

	    // nota de importacao
		DbSelectArea("CD5")
		DbSetOrder(4)
		// Procura algum registro na CD5 referente a nota que foi complementada
		If MsSeek(xFilial("CD5")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_ITEM)

		   	If !Empty( CD5->CD5_NDI ) .and. !(  CD5->CD5_NDI $ cMensCli )
				cMensCli += 'Numero da DI:  '  + cvaltochar(CD5->CD5_NDI) + " / " + ;
				            'Data de DI:  '	+  cvaltochar(CD5->CD5_DTDI)+  " / " + ;
							'Base Cofins:  '	+  cvaltochar(CD5->CD5_BSCOF)+  " / " + ;
							'Base Pis:  '	+  cvaltochar(CD5->CD5_BSPIS)+  " / " + ;
							'Valor Imp.I:  '	+  cvaltochar(CD5->CD5_VLRII)+  " / " + ;
							'Valor Desp.Acess:  '	+  cvaltochar(CD5->CD5_DSPAD)+  " / " + ;
							'Valor Cofins:  '	+  cvaltochar(CD5->CD5_VLCOF)+  " / " + ;
							'Valor Pis:  '	+  cvaltochar(CD5->CD5_VLPIS) + " - "
				// CD5_NDI = Numero da DI
				// CD5_DTDI= Data de DI
				// CD5_VLCOF= Valor Cofins
				// CD5_VLPIS= Valor Pis
			Endif
	    ENDIF

		/* formulas TES */
		//   - informacao de mensagens das TES
		DbSelectArea("SM4") // * Formulas
		dbSetOrder(1)
		DbSelectArea("SF4") // * Tipos de Entrada e Saida
		dbSetOrder(1)
		SF4->( dbSeek(xFilial('SF4') + SD1->D1_TES) )
		aMsgTES := {SF4->F4_FORMULA,SF4->F4_FORM1,SF4->F4_FORM2}
		For nI := 1 to Len(aMsgTES)
			If ! Empty(aMsgTES[nI])
				nPos := aScan( aMsgFormulas , aMsgTES[nI] )
				If nPos == 0
					aAdd( aMsgFormulas , aMsgTES[nI] )
					cMensCli += Iif(Empty(AllTrim(FORMULA(aMsgTES[nI]))), '', AllTrim(FORMULA(aMsgTES[nI]))+'/p/')
				Endif
			Endif
		Next

  		DbSelectArea("SD1")
 		Dbskip()
	EndDo

Endif

// atualiza dados para o NFESEFAZ
PARAMIXB[1]   := aProduto
PARAMIXB[2]   := cMensCli
PARAMIXB[3]   := cMensFis
PARAMIXB[4]   := aDest
PARAMIXB[5]   := aNota
PARAMIXB[6]   := aInfoItem
PARAMIXB[7]   := aDupl
PARAMIXB[8]   := aTransp
PARAMIXB[9]   := aEntrega
PARAMIXB[10]  := aRetirada
PARAMIXB[11]  := aVeiculo
PARAMIXB[12]  := aReboque

// Jean Rehermann - Solutio IT - 20/05/2020
If !lSemFret
	PARAMIXB[14]  := aEspvol
EndIf

/* vetores incluidos a mais no nfesefaz */
//PARAMIXB[13]  := aTotal
//PARAMIXB[14]  := aDI
//PARAMIXB[15]  := aExp

PARAMIXB[18]  := aProcRef

RestArea( aAreaSF2 )
RestArea( aAreaSD2 )
RestArea( aAreaSF1 )
RestArea( aAreaSD1 )
RestArea( aAreaSF4 )
RestArea( aArea )

Return( PARAMIXB )

// Jean Rehermann - Solutio IT - 20/05/2020 - Verificar os volumes nas tabelas DCU, DCV e D00
Static Function GetVolD00( cNF, cSerie )

	Local _nVol     := 0
	Local cNota     := cNF
	Local aPedidos  := {}
	Local aRetVol   := {}
	Local _nX       := 0

	//Variáveis para gravação na D00
	Private _cNUMNF := cNF
	Private _cSERNF := cSerie

	aPedidos := RetPedido( cNota + cSerie )

	For _nX := 1 To Len( aPedidos )

		aRetVol := RetVolume( aPedidos[ _nX ] )

		_nVol += Len( aRetVol )

	Next

Return( _nVol )

// Jean Rehermann - Solutio IT - 20/05/2020 - Retorna os números de PV referente à nota fiscal informada
Static Function RetPedido( cNumNf )

	Local aPed := {}
	Local _cQuery := ""
	Local _cAlias := ""
	Local _aArea  := GetArea()

	_cQuery := "SELECT DISTINCT(D2_PEDIDO) D2_PEDIDO "
	_cQuery += " FROM "+ RetSqlName("SD2")
	_cQuery += " WHERE D2_FILIAL  = '"+ xFilial("SD2")     +"' "
	_cQuery += "   AND D2_DOC     = '"+ Left( cNumNf, 9 )  +"' "
	_cQuery += "   AND D2_SERIE   = '"+ Right( cNumNf, 3 ) +"' "
	_cQuery += "   AND D_E_L_E_T_ = ' ' "

	TCQuery _cQuery New Alias ( _cAlias := GetNextAlias() )

	While !(_cAlias)->( Eof() )

		aAdd( aPed, (_cAlias)->D2_PEDIDO )

		(_cAlias)->( dbSkip() )
	End

	(_cAlias)->( dbCloseArea() )

	RestArea( _aArea )

Return( aPed )

// Jean Rehermann - Solutio IT - 20/05/2020 - Retorna os volumes referente ao pedido informado
Static Function RetVolume( cNumPv )

	Local aVol := {}
	Local _cQuery := ""
	Local _cAlias := ""
	Local _aArea  := GetArea()

	_cQuery := "SELECT DISTINCT(D00_CODVOL) D00_CODVOL,D00.R_E_C_N_O_ "
	_cQuery += " FROM "+ RetSqlName("D00") +" D00, "+ RetSqlName("DCU") +" DCU "
	_cQuery += " WHERE D00_FILIAL  = '"+ xFilial("D00") +"' "
	_cQuery += "   AND DCU_FILIAL  = '"+ xFilial("DCU") +"' "
	_cQuery += "   AND DCU_CODVOL = D00_CODVOL "
	_cQuery += "   AND D00_PEDIDO  = '"+ cNumPv +"' "
	_cQuery += "   AND D00_DATEMB  = ' ' "
	_cQuery += "   AND DCU_STCONF = '2' "
	_cQuery += "   AND D00.D_E_L_E_T_ = ' ' "
	_cQuery += "   AND DCU.D_E_L_E_T_ = ' ' "
	_cQuery += "   AND D00.D00_NUMNF = ' ' AND D00.D00_SERNF = ' ' " //Somente registros que não geraram NF

	TCQuery _cQuery New Alias ( _cAlias := GetNextAlias() )

	While !(_cAlias)->( Eof() )

		//Grava NF e Serie na D00 - Rafael Scheibler - 05/01/2020
		DbSelectArea("D00")
		D00->(DbGoTo((_cAlias)->R_E_C_N_O_))
		RecLock("D00",.F.)
			D00->D00_NUMNF := _cNUMNF
			D00->D00_SERNF := _cSERNF
		MsUnlock()

		aAdd( aVol, (_cAlias)->D00_CODVOL )

		(_cAlias)->( dbSkip() )
	End

	(_cAlias)->( dbCloseArea() )

	RestArea( _aArea )

Return( aVol )


//Rotina Envio E-mail
Static Function xEmlMAN(cNota,cSerie,cCliente,cLoja)

Local oServer
Local oMessage
Local cEnvios   := alltrim(GETMV("ES_EMLEXPE")) //Envio Aviso Nota Gerada - ASN (separado sempre por ; )
Local aUsrAux   := StrTokArr( cEnvios, ";" )

Local cPopAddr  := GETMV( "ES_POP3") 	// Endereco do servidor POP3
Local cSMTPAddr := GETMV( "ES_SMTP") 	// Endereco do servidor SMTP
Local cPOPPort  := GETMV( "MV_PORPOP3") 	// Porta do servidor POP
Local cSMTPPort := GETMV( "MV_PORSMTP") 	// Porta do servidor SMTP
Local cUser     := GETMV( "MV_RELACNT") 	// Usuario da conta
Local cPass     := GETMV( "MV_RELPSW")  	// Senha do usuario
Local lSSL      := GETMV( "MV_RELSSL")  	// Usa SSL
Local lTLS      := GETMV( "MV_RELTLS") 	    // Usa TLS
Local cRemetente:= GETMV( "MV_RELFROM") 	// Remetente
Local nSMTPTime := GETMV( "MV_RELTIME") 	// TimeOut do envio

Local cAssunto	:= "ALERTA NOTA GERADA - ASN"
Local cDestin	:= ""
Local cCopia	:= "user.protheus@safholland.com.br"
Local cBcc		:= "israel.lorenzini@safholland.com.br"
Local i
Local cNomCli   := AllTrim(Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,"SA1->A1_NOME"))

Private cMsgEnv := ""

//Emails destinatários
For i:=1 to len(aUsrAux)
	cDestin += UsrRetMail(aUsrAux[i]) + ","
Next i

if EMPTY(cDestin)
	return
else
	cDestin := SubStr(cDestin, 1, len(cDestin)-1) //tira ultima virgula
endif

//PREPARA MENSAGEM ORIGINAL PARA TODOS OS E-MAILS QUE SERÃO ENVIADOS
cMsgEnv := "<p>Ol&aacute;,</p>"
cMsgEnv += "<p>A nota <strong>"+ALLTRIM(cNota)+"</strong> - S&eacute;rie <strong>"+ALLTRIM(cSerie)+"</strong> foi emitida nesse momento!</p>"
cMsgEnv += "<hr />"
cMsgEnv += "<p>Por gentileza, confira o ASN para o cliente:&nbsp; <strong>"+ALLTRIM(cNomCli)+"</strong></p>"
cMsgEnv += "<hr />"
cMsgEnv += "<p><strong>&gt;&gt; AVISO AUTOM&Aacute;TICO - N&Atilde;O RESPONDA ESTA MENSAGEM &lt;&lt;</strong></p>"
cMsgEnv += "<p>&nbsp;</p>"

    oServer := TMailManager():New() //Crio a conexão com o server STMP ( Envio de e-mail )

	oServer:setUseSSL(lSSL) //Usa SSL na conexao - Server smtp Outlook.com
	oServer:SetUseTLS(lTLS) //Usa TLS na conexao - Server smtp Outlook.com

	// Inicializa
	oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

	// Define o Timeout SMTP
	if oServer:SetSMTPTimeout(nSMTPTime) != 0
	  U_xConout("[ERROR]Falha ao definir timeout")
	  return .F.
	endif

	// Conecta ao servidor
	nErr := oServer:smtpConnect()
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao conectar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Realiza autenticacao no servidor
	nErr := oServer:smtpAuth(cUser, cPass)
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao autenticar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Cria uma nova mensagem (TMailMessage)
	oMessage := tMailMessage():new()
	oMessage:clear()
	oMessage:cFrom    := cRemetente
	oMessage:cTo      := cDestin
	oMessage:cCC      := cCopia
	oMessage:cBCC     := cBcc
	oMessage:cSubject := cAssunto
	oMessage:cBody    := cMsgEnv

	// Envia a mensagem
	nErr := oMessage:send(oServer)
	if nErr <> 0
	  U_xConout("[ERROR]Falha ao enviar: " + oServer:getErrorString(nErr))
	  oServer:smtpDisconnect()
	  return .F.
	endif

	// Disconecta do Servidor
	oServer:smtpDisconnect()

Return
