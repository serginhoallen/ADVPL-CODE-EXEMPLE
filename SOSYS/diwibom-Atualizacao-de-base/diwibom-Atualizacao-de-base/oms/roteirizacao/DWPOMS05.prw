#include "Topconn.ch"
#include 'protheus.ch'
#include "tbiconn.ch"
#include "rwmake.ch"  
#include "totvs.ch"

#Define ENTER        Chr(13)+Chr(10)

User Function DWPOMS05()

	Private oWs		:= Nil

	RPCSetType(3) 
	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"  

	U_EnvPedWay()


	RESET ENVIRONMENT

Return

User Function EnvPedWay(_aPed, _DtIni, _DtFim)

	Local cQuery		:= ""
	Local cAliasTMP		:= GetNextAlias()
	//Local cRota			:= ""
	Local i
	Local x
	Local lRet			:= .F.
	Local cLog			:= ""
	Local dDtIni		
	Local dDtFim		
	Private aPedidos	:= aClone(_aPed)
	Private cNomeCarga	:= ""
	Private cSenh		:= SuperGetMv("DW_WAYPSW") //20190726 //20200821 klaus era cSenha

	//For i:= 1 to 3 //Testa os tipos de rota, 1-Diária, 2-Semanal, 3-Bissemanal
	cTipoRota	:= i
	cNomeCarga	:= DToS(DDataBase) //NomeCarga(cTipoRota) 20190418


	//U_BuscPedWay(cRota)
	U_BuscPedWay(cNomeCarga)
	/* //20220127 - Marchi - Substituição da qry abaixo pela seguinte para melhoria de performance
	cQuery := " SELECT C5_CLIENTE, A1_VEND, C5_NUM, CONVERT(date, C5_EMISSAO) C5_EMISSAO, C5_FRETE, C5_PBRUTO, C5_WAYCARG, C5_NOMEROT, " + ENTER
	cQuery += " SUM((ROUND((B5_ALTURLC*B5_COMPRLC*B5_LARGLC),4)*C6_QTDVEN)) VOLUME, SUM(C6_VALOR) AS VALOR, SC5.R_E_C_N_O_ RECNO, CC2_TPROTA " + ENTER
	cQuery += " FROM" + RetSQLTab("SC5") + "LEFT JOIN " + RetSQLTab("SC6") + " ON C6_FILIAL = C5_FILIAL " + ENTER 
	cQuery += " 									 AND C6_NUM = C5_NUM " + ENTER
	cQuery += " 									 AND C6_CLI = C5_CLIENT " + ENTER
	cQuery += " 									 AND C6_LOJA = C5_LOJACLI " + ENTER
	cQuery += " 				 LEFT JOIN" + RetSQLTab("SA1") + "ON A1_COD = C5_CLIENT " + ENTER 
	cQuery += " 									 AND A1_LOJA = C5_LOJACLI " + ENTER
	cQuery += " 				 LEFT JOIN" + RetSQLTab("SB5") + "ON C6_PRODUTO = B5_COD " + ENTER
	cQuery += " 				 LEFT JOIN" + RetSQLTab("CC2") + "ON CC2_EST = A1_EST AND CC2_CODMUN = A1_COD_MUN  " + ENTER
	cQuery += "  WHERE SC5.D_E_L_E_T_ = '' AND SC6.D_E_L_E_T_ = '' " + ENTER 
	cQuery += "    AND SA1.D_E_L_E_T_ = '' AND CC2.D_E_L_E_T_ = '' " + ENTER
	cQuery += "	   AND C5_BLOQFIN = '' " + ENTER
	If !Empty(aPedidos)
		cQuery	+= " AND C5_NUM IN ("
		For x:=1 to len(aPedidos)		
			cQuery	+= "'"+ AllTrim(aPedidos[x]) + "'"
			If x < len(aPedidos)
				cQuery	+= ", "
			EndIf
		Next x		
		cQuery	+= ") "	+ ENTER
	EndIf
	//cQuery += "	   AND A1_VEND = '" + cRota + "' " + ENTER 
	//cQuery += "    AND CC2_TPROTA = '" + CValToChar(i) + "' " + ENTER //20190418
	cQuery += " GROUP BY CC2_TPROTA, C5_CLIENTE, A1_VEND, C5_NUM, C5_EMISSAO, C5_FRETE, C5_PBRUTO, C5_WAYCARG, C5_NOMEROT, SC5.R_E_C_N_O_ " + ENTER 
	cQuery += " ORDER BY C5_WAYCARG DESC " + ENTER
	*/

	cQuery := " SELECT C5_CLIENTE, A1_VEND, C5_NUM, CONVERT(date, C5_EMISSAO) C5_EMISSAO, C5_FRETE, C5_PBRUTO, C5_WAYCARG, C5_NOMEROT, " + ENTER
	cQuery += " SUM((ROUND((B5_ALTURLC*B5_COMPRLC*B5_LARGLC),4)*C6_QTDVEN)) VOLUME, SUM(C6_VALOR) AS VALOR, SC5.R_E_C_N_O_ RECNO, CC2_TPROTA " + ENTER
	cQuery += " FROM" + RetSQLTab("SC5") + "LEFT JOIN " + RetSQLTab("SC6") + " ON C6_FILIAL = C5_FILIAL " + ENTER 
	cQuery += " 									 AND C6_NUM = C5_NUM " + ENTER
	cQuery += " 									 AND C6_CLI = C5_CLIENT " + ENTER
	cQuery += " 									 AND C6_LOJA = C5_LOJACLI " + ENTER
	cQuery += " 									 AND SC6.D_E_L_E_T_ = '' " + ENTER
	cQuery += " 				 LEFT JOIN" + RetSQLTab("SA1") + "ON A1_COD = C5_CLIENT " + ENTER 
	cQuery += " 									 AND A1_LOJA = C5_LOJACLI " + ENTER
	cQuery += " 									 AND SA1.D_E_L_E_T_ = '' " + ENTER
	cQuery += " 				 LEFT JOIN" + RetSQLTab("SB5") + "ON C6_PRODUTO = B5_COD " + ENTER
	cQuery += " 									 AND SB5.D_E_L_E_T_ = '' " + ENTER
	cQuery += " 				 LEFT JOIN" + RetSQLTab("CC2") + "ON CC2_EST = A1_EST AND CC2_CODMUN = A1_COD_MUN  " + ENTER
	cQuery += " 									 AND CC2.D_E_L_E_T_ = '' " + ENTER
	cQuery += "  WHERE SC5.D_E_L_E_T_ = ''  " + ENTER 
	cQuery += "	   AND C5_BLOQFIN = '' " + ENTER
	If !Empty(aPedidos)
		cQuery	+= " AND C5_NUM IN ("
		For x:=1 to len(aPedidos)		
			cQuery	+= "'"+ AllTrim(aPedidos[x]) + "'"
			If x < len(aPedidos)
				cQuery	+= ", "
			EndIf
		Next x		
		cQuery	+= ") "	+ ENTER
	EndIf
	//cQuery += "	   AND A1_VEND = '" + cRota + "' " + ENTER 
	//cQuery += "    AND CC2_TPROTA = '" + CValToChar(i) + "' " + ENTER //20190418
	cQuery += " GROUP BY CC2_TPROTA, C5_CLIENTE, A1_VEND, C5_NUM, C5_EMISSAO, C5_FRETE, C5_PBRUTO, C5_WAYCARG, C5_NOMEROT, SC5.R_E_C_N_O_ " + ENTER 
	cQuery += " ORDER BY C5_WAYCARG DESC " + ENTER
	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )
	_Log("INICIANDO Montagem de Pedidos...") //20220119 - Marchi - Adição de logs
	If !(cAliasTMP)->(EOF())
		While !(cAliasTMP)->(EOF())	
			If !Empty(_DtIni)
				dDtIni := DToS(_DtIni)
				dDtIni := SubStr(dDtIni,1,4)+"-"+SubStr(dDtIni,5,2)+"-"+SubStr(dDtIni,7,2)
				dDtFim := DToS(_DtFim)
				dDtFim := SubStr(dDtFim,1,4)+"-"+SubStr(dDtFim,5,2)+"-"+SubStr(dDtFim,7,2)	
			Else
				dDtIni := (cAliasTMP)->C5_EMISSAO
				dDtFim := "2049-12-31"
			EndIf

			// Chamada do metodo e envio
			oWs:=WSRoteirizacao():New()
			oWS:CEMAIL:= "ti@diwibom.com.br"
			oWS:CSENHA:= cSenh //"abcd1234" //"123456" //20200821 klaus era cSenha
			oWs:oWSRoteirizacao:cNomeRoteirizacao	:= cNomeCarga
			oWs:oWSRoteirizacao:cDataInicial		:= dDtIni //DATA DEVE IR EM FORMATO DATETIME, FIZ A CONVERSÃO NA PRÓPRIA QUERY
			oWs:oWSRoteirizacao:cDataFinal			:= dDtFim
			oWs:oWSRoteirizacao:nCodigoClientePontoPartina := 1839 //FIXO CLIENTE DIWIBOM
			If !Empty((cAliasTMP)->C5_WAYCARG)
				oWs:oWSRoteirizacao:nCodigoRoteirizacao := Val((cAliasTMP)->C5_WAYCARG)
			Else
				oWs:oWSRoteirizacao:nCodigoRoteirizacao := 0
			EndIf	
			oWs:oWSRoteirizacao:lFlagCustoFrete		:= .F. //20190704 - Novo campo devido atualização da WAY	
			oWs:oWSRoteirizacao:oWSListaClientesVeiculos := Roteirizacao_ArrayOfClientesVeiculos():New()

			_Log("INICIANDO Montagem de Pedidos - Entrando no  laço do Buscacliente")
			While !(cAliasTMP)->(EOF())
			
				//20190521
				// BuscaCli((cAliasTMP)->C5_CLIENTE)

				oPedido := Roteirizacao_ClientesVeiculos():New()
				oPedido:nCodigoCliente  := Val((cAliasTMP)->C5_CLIENTE)
				oPedido:cCodigo•Pedido   := (cAliasTMP)->C5_NUM
				oPedido:nVolume         := (cAliasTMP)->VOLUME
				oPedido:nPeso           := (cAliasTMP)->C5_PBRUTO
				oPedido:nValor          := (cAliasTMP)->VALOR
				oPedido:nValorFrete		:= (cAliasTMP)->C5_FRETE
				oPedido:cNomeVeiculo	:= " "
				oPedido:nCodigoMotorista:= 0
				oPedido:nCodigoVendedor := Val((cAliasTMP)->A1_VEND)
				oPedido:nNotaFiscal		:= 0 //20190718
				//oPedido:nTipoPagamento	:= 0 //20200909
				//oPedido:cManifestoORNumeroDT    := " " //20200909
				
				AAdd(oWs:oWSRoteirizacao:oWSListaClientesVeiculos:oWSClientesVeiculos, oPedido)		
				
				_Log("INICIANDO Montagem de Pedidos - Enviado o Pedido: " + (cAliasTMP)->C5_CLIENTE + (cAliasTMP)->C5_NUM )
				(cAliasTMP)->(DbSkip())
			End
		End
		_Log("INICIANDO ImportarRoteirizacaoComVeiculos()...") //20220119 - Marchi - Adição de logs
		If oWs:ImportarRoteirizacaoComVeiculos() 
			_Log("ImportarRoteirizacaoComVeiculos() RETORNADO DA WAY...") //20220119 - Marchi - Adição de logs
			If Type("oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus") <> "U"
				If oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus == "OK"
					cLog := "Pedidos "
					lRet := .T.
					(cAliasTMP)->(DbGoTop())
					Do While !(cAliasTMP)->(Eof())
						cLog += (cAliasTMP)->C5_NUM + ", "
						DbSelectArea("SC5")
						DbGoTo((cAliasTMP)->RECNO)
						If Reclock("SC5", .F.)
							SC5->C5_NOMEROT := cNomeCarga
							SC5->C5_WAYCARG := CValToChar(oWs:oWsImportarRoteirizacaoComVeiculosResult:nCodigoRoteirizacao)
							MsUnlock()
						EndIf
						(cAliasTMP)->(DbSkip())
					EndDo
					cLog += " enviados com sucesso! Código de roteirização: " + CValToChar(oWs:oWsImportarRoteirizacaoComVeiculosResult:nCodigoRoteirizacao)
					_Log(cLog)
				//20190521
				//ElseIf oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus == "Erro ao salvar roteirizacao"
				Else
					MsgAlert(oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus,"Falha no envio")
					_Log(oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus)
				EndIf
			EndIf
			
		Else
			cLog += " Erro sem tratamento, verificar com a WAY"
			_Log(cLog)
		EndIf
		_Log("ImportarRoteirizacaoComVeiculos()...FINALIZADO") //20220119 - Marchi - Adição de logs
	EndIf
	_Log("Montagem de Pedidos...FINALIZADO") //20220119 - Marchi - Adição de logs
	(cAliasTMP)->(DbCloseArea())	
	//Next i

Return lRet

Static Function NomeCarga(cTipoRota)

	//Local cDia	:= UPPER(DiaSemana(Date(),3))
	Local cData := DToS(DDataBase) //DToS(Date())
	Local cCarga
	
	Do Case
		Case cTipoRota = 1
			cTipoRota := "DIARIA"
		Case cTipoRota = 2
			cTipoROta := "SEMANAL"
		Case cTipoRota = 3
			cTipoRota := "BISSEMANAL"		
	EndCase
	
	cCarga := cTipoRota + cData

Return cCarga

User Function BuscPedWay(cNomeCarga)

	Local cQuery	:= ""
	Local cAliasTMP	:= GetNextAlias()
	Local i	
	
	_Log("INICIANDO BuscPedWay()...Carga "+cNomeCarga) //20220119 - Marchi - Adição de logs
	cQuery := " SELECT C5_NUM, C5_WAYCARG FROM " + RetSQLTab("SC5") + " " 
	cQuery += " WHERE D_E_L_E_T_ = '' "
	cQuery += "   AND C5_NOMEROT = '" + cNomeCarga + "' "
	//cQuery += "   AND C5_VEND1 = '" + cRota + "' "
	//cQuery += "   AND C5_WAYSITU = '' "
	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	If !(cAliasTMP)->(EOF())
		oWs:=WSRoteirizacao():New()
		oWS:CEMAIL:= "ti@diwibom.com.br"
		oWS:CSENHA:= cSenh //"abcd1234" //"123456" //20200821 klaus era cSenha
		oWs:nCodigoRoteirizacao := Val((cAliasTMP)->C5_WAYCARG)

		_Log("INICIANDO BuscarRoteirizacao()...") //20220119 - Marchi - Adição de logs
		If oWs:BuscarRoteirizacao()
			_Log("BuscarRoteirizacao() FINALIZADO...") //20220119 - Marchi - Adição de logs
			If Type("oWs:oWsBuscarRoteirizacaoResult:cStatus") <> "U"
				If oWs:oWsBuscarRoteirizacaoResult:cStatus == "OK"					
					For i:= 1 to Len(oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos)
						//If Empty(oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CNOMEVEICULO)
							aadd(aPedidos,oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CCODIGOPEDIDO)
						//EndIf
					Next i
					//RemoveWay()
				Else
					//
				EndIf
			EndIf
		EndIf
	EndIf
	_Log("BuscPedWay()...Carga "+cNomeCarga+" FINALIZADO...") //20220119 - Marchi - Adição de logs
Return aPedidos

Static Function RemoveWay()

	Local cQuery		:= ""
	Local cAliasTMP		:= GetNextAlias()
	Local x
	Local cLog			:= ""

	If !Empty(aPedidos)
		cQuery := " SELECT C5_NUM, C5_WAYCARG, C5_NOMEROT, R_E_C_N_O_ RECNO"
		cQuery += " FROM" + RetSQLTab("SC5")
		cQuery += " WHERE D_E_L_E_T_ = ''
		cQuery += "	   AND C5_NOMEROT = '" + cNomeCarga + "' " + ENTER 
		cQuery += "	   AND C5_BLOQFIN = '' " + ENTER
		cQuery	+= "   AND C5_NUM NOT IN ("
		For x:=1 to len(aPedidos)		
			cQuery	+= "'"+ AllTrim(aPedidos[x]) + "'"
			If x < len(aPedidos)
				cQuery	+= ", "
			EndIf
		Next x		
		cQuery	+= ") "	+ ENTER

		DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )
		
		cLog := "Pedidos "
		While !(cAliasTMP)->(Eof())
			DbSelectArea("SC5")
			DbGoTo((cAliasTMP)->RECNO)
			cLog += (cAliasTMP)->C5_NUM + ", "
			If Reclock("SC5", .F.)
				SC5->C5_NOMEROT := ""
				SC5->C5_WAYCARG := ""
				MsUnlock()
			EndIf
			(cAliasTMP)->(DbSkip())
		End
		cLog += " removidos da Way pelo portal. Atualizado no Protheus"
		_Log(cLog)
		(cAliasTMP)->(DbCloseArea())	
	EndIf

Return

//20190521 - Função que busca o cliente na WAY para evitar erros de cadastro, função também é utilizada no PE MA030TOK
Static Function BuscaCli(cCodCli)

	//Local _lRet		:= .T.
	Private oWsCli	:= Nil

	// Chamada do metodo e envio
	oWsCli:=DWSCliente():New()
	oWsCli:CEMAIL:= "ti@diwibom.com.br"
	oWsCli:CSENHA:= cSenh //"abcd1234" //"123456" //20200821 klaus era cSenha
	oWsCli:NCODIGODOCLIENTE:=Val(cCodCli)
	oWsCli:BuscarCliente()

	If oWsCli:BuscarCliente()
		If Type("oWsCli:oWsBuscarClienteResult:cStatus") <> "U"
			If oWsCli:oWsBuscarClienteResult:cStatus == "Cliente Não Encontrado" 
				_Log("Cliente " + CValToChar(cCodCli) + " não encontrado na WAY, o cadastro do mesmo será realizado")
				ImportarClientesIBGE(cCodCli)
			EndIf
		EndIf
	Endif
Return

//20190521 - Função que cadastra o cliente na WAY, caso não exista. Função também é utilizada no PE MA030TOK
Static Function ImportarClientesIBGE(cCodCli)

	//Local _lRet		:= .T.
	Local oCliente	:= Nil
	Local aUF		:= {}
	Local cMSG		:= ""

	aadd(aUF,{"RO","11"})
	aadd(aUF,{"AC","12"})
	aadd(aUF,{"AM","13"})
	aadd(aUF,{"RR","14"})
	aadd(aUF,{"PA","15"})
	aadd(aUF,{"AP","16"})
	aadd(aUF,{"TO","17"})
	aadd(aUF,{"MA","21"})
	aadd(aUF,{"PI","22"})
	aadd(aUF,{"CE","23"})
	aadd(aUF,{"RN","24"})
	aadd(aUF,{"PB","25"})
	aadd(aUF,{"PE","26"})
	aadd(aUF,{"AL","27"})
	aadd(aUF,{"MG","31"})
	aadd(aUF,{"ES","32"})
	aadd(aUF,{"RJ","33"})
	aadd(aUF,{"SP","35"})
	aadd(aUF,{"PR","41"})
	aadd(aUF,{"SC","42"})
	aadd(aUF,{"RS","43"})
	aadd(aUF,{"MS","50"})
	aadd(aUF,{"MT","51"})
	aadd(aUF,{"GO","52"})
	aadd(aUF,{"DF","53"})
	aadd(aUF,{"SE","28"})
	aadd(aUF,{"BA","29"})	
	
	DbSelectArea("SA1")
	If DbSeek(xFilial("SA1")+cCodCli)
		nPosEst	:= aScan(aUF, {|x| AllTrim(x[1])== SA1->A1_EST})
	
		// Chamada do metodo e envio
		oWsCli:OWSLISTACLIENTESIBGE:OWSCLIENTES := Cliente_ArrayOfClienteIBGE():New()
		oCliente := Cliente_ClienteIBGE():New()
		oCliente:CCODIGO 	:= CValToChar(Val(cCodCli))
		oCliente:CNOME		:= AllTrim(SA1->A1_NREDUZ)
	    //oCliente:CDDD		:= AllTrim(SubStr(SA1->A1_TEL,1,3))
		oCliente:CDDD		:= RIGHT(AllTrim(SubStr(M->A1_TEL,1,3)),2) 
		oCliente:CTELEFONE	:= AllTrim(SubStr(SA1->A1_TEL,5,9))
		oCliente:CLATITUDE	:= CValToChar(SA1->A1_DLATI) 
		oCliente:CLONGITUDE	:= CValToChar(SA1->A1_DLONG)
		oCliente:CCODIGOIBGE := aUF[nPosEst][2] + SA1->A1_COD_MUN
		If AllTrim(SA1->A1_VEND) == "999"
			oCliente:CCLASSIFICACAO := "45"
		elseif AllTrim(M->A1_VEND) == "B2B" //20211116 - Marchi - Ajuste no envio da Rota para Way para clientes B2B
			oCliente:CCLASSIFICACAO := "B"
		else
			oCliente:CCLASSIFICACAO := Substr(SA1->A1_VEND,2,2)
		EndIf	
		AAdd(oWsCli:OWSLISTACLIENTESIBGE:OWSCLIENTES:OWSCLIENTEIBGE, oCliente)
		
		oWsCli:LFLAGSOBRESCREVER:= .T.
	
		If oWsCli:ImportarClientesIBGE()
			If Type("oWsCli:oWsImportarClientesIBGEResult:OWSCLIENTES:OWSCLIENTEIBGE[1]:CSTATUS") <> "U"
			//msgalert(cCodCli)
				If oWsCli:oWsImportarClientesIBGEResult:OWSCLIENTES:OWSCLIENTEIBGE[1]:CSTATUS == "OK" 
					cMSG := "Cliente " + cCodCli + " - " + AllTrim(SA1->A1_NREDUZ) + " cadastrado na Way!"
				Else
					cMSG := "Cliente " + cCodCli + " - " + AllTrim(SA1->A1_NREDUZ) + " não cadastrado na Way. Mensagem de retorno: " + oWsCli:oWsImportarClientesIBGEResult:OWSCLIENTES:OWSCLIENTEIBGE[1]:CSTATUS
					Processa({|| U_emailway(cCodCli, SA1->A1_NOME)}, "Enviando e-mail...")
				EndIf
				_Log(cMSG)
			EndIf
		Endif
		
	EndIf
Return

Static Function _Log(_sTexto)

	Local _nHdl    := 0
	Local _sArqLog := "waydata\pedidos" + DToS(Date()) + ".log"
	
	If file (_sArqLog)
		_nHdl = fOpen(_sArqLog, 1)
	Else
		_nHdl = fCreate(_sArqLog, 0)
	Endif
	
	fSeek(_nHdl, 0, 2)      // Encontra final do arquivo
	fWrite(_nHdl, DTOS(Date())+" - "+Time()+" - " +_sTexto + chr (13) + chr (10))
	fClose(_nHdl)

Return
