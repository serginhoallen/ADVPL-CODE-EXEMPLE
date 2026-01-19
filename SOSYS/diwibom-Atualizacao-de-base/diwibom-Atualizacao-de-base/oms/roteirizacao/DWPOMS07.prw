#include "Topconn.ch"
#include 'protheus.ch'
#include "tbiconn.ch"
#include "rwmake.ch"  
#include "totvs.ch"

#Define ENTER        Chr(13)+Chr(10)

User Function DWPOMS07()

	Private oWs		:= Nil

	RPCSetType(3) 
	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "00"  

	U_BuscaCarga()

	RESET ENVIRONMENT

Return

User Function BuscaCarga()

	Local cQuery	:= ""
	Local cAliasTMP	:= GetNextAlias()
	Local cPedido	:= ""
	Local aPedidos	:= {}
	Local lGera		:= .F.
	Local i
	Local x
	Local nX
	Local _nPos		:= 0
	Private cSenh	:= SuperGetMv("DW_WAYPSW") //20190726 //20200821 klaus era cSenha
	Private cMotori	:= ""
	Private cCaminh := ""
	_Log("INICIANDO Busca Cargas WAY...") //20220119 - Marchi - Adição de logs
	//BUSCA NO BANCO AS CARGAS QUE ESTÃO DISPONÍVEIS PARA MONTAGEM DA CARGA
	cQuery := " SELECT DISTINCT(C5_WAYCARG) FROM" + RetSQLTab("SC5") + ENTER
	cQuery += " WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND C5_WAYSITU = '' " + ENTER 
	cQuery += "   AND C5_WAYCARG <> '' " + ENTER 
	cQuery += "   AND C5_NOTA = '' " //20190704

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	While !(cAliasTMP)->(EOF())
		_Log("Carga " + (AllTrim((cAliasTMP)->C5_WAYCARG)) + " disponível para roteirização")
		oWs:=WSRoteirizacao():New()
		oWS:CEMAIL:= "ti@diwibom.com.br"
		oWS:CSENHA:= cSenh //"abcd1234" //"123456" - 20190729 //20200821 klaus era cSenha
		oWs:nCodigoRoteirizacao := Val((cAliasTMP)->C5_WAYCARG)
		//BUSCA A ROTEIRIZAÇÃO NA WAY
		If oWs:BuscarRoteirizacao()
			If Type("oWs:oWsBuscarRoteirizacaoResult:cStatus") <> "U"
				If oWs:oWsBuscarRoteirizacaoResult:cStatus == "OK"
					//ALIMENTA O ARRAY APEDIDOS COM NOME DO VEICULO, MOTORISTA E PEDIDOS, FIZ DESSA FORMA POIS A MESMA CARGA PODE TER MAIS DE UM CAMINHÃO
					For i:= 1 to Len(oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos)
						If !Empty(oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CNOMEVEICULO)						
							_nPos := aScan(aPedidos, {|x| x[1] == SubStr(oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CNOMEVEICULO,7,7)})
							If _nPos == 0
								aadd(aPedidos, {SubStr(oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CNOMEVEICULO,7,7),;
								oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:NCODIGOMOTORISTA})
								_nPos := aScan(aPedidos, {|x| x[1] == SubStr(oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CNOMEVEICULO,7,7)})
								aadd(aPedidos[_nPos], (oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CCODIGOPEDIDO))
							Else
								aadd(aPedidos[_nPos], (oWs:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CCODIGOPEDIDO))
							EndIf								
						EndIf
					Next i
					For x:= 1 to Len(aPedidos)
						cLog := "Alterando o status (C5_WAYSITU) para (L)iberado. Pedidos: "
						//no array aPedidos a posição 1 é placa do veículo e a posição 2 o motorista
						For nX:= 3 to Len(aPedidos[x])
							cPedido := aPedidos[x][nX]  

							_regtot := strzero(len(aPedidos[x]) - 2,3)
							_regatu := strzero(nX - 2,3)
									
							DbSelectArea("SC5")
							if DbSeek(xFilial("SC5")+cPedido)
								If Empty(SC5->C5_WAYSITU) .and. substr(cPedido,1,1) <> "0" .and. len(alltrim(cPedido)) == 6 //20190129  irp9219 
									If Reclock("SC5", .F.) 
										//Ajusta o C5_WAYSITU = (L)iberado para na função MontaCarga identificar quais pedidos estão liberados para montagem da carga
										SC5->C5_WAYSITU := "L"
										SC5->C5_WAYORDE := _regatu + "/" + _regtot
										SC5->C5_MENNOTA := "Car.:"+_regatu + "/" + _regtot + alltrim(SC5->C5_MENNOTA)
										DbSelectArea("SC5")
										MsUnlock()
									EndIf
								EndIf
								lGera := .T.
								cLog +=	cPedido + ", "
							EndIf
						Next nx

						_Log(cLog)
						If lGera
							cCaminh	:= BuscaCaminh(aPedidos[x][1])
							cMotori := BuscaMotori(aPedidos[x][2]) 
							MontaCarga((cAliasTMP)->C5_WAYCARG)
						EndIf					
					Next x
				Else
					//
				EndIf
			EndIf
		EndIf		

		(cAliasTMP)->(DbSkip())
	EndDo
	(cAliasTMP)->(DbCloseArea())	

	_Log("Busca Cargas WAY FINALIZADO...") //20220119 - Marchi - Adição de logs
Return

Static Function MontaCarga(cCarga)

	Local aCab		:= {}
	Local aItem		:= {} 
	Local cQuery	:= ""
	Local cRota		:= ""
	Local cAliasTMP	:= GetNextAlias() 
	Local cAliasDAI	:= GetNextAlias() 
	Private lMsHelpAuto := .T.
	Private lMsErroAuto := .F.

	cQuery := " SELECT C5_NUM, A1_VEND, C5_CLIENTE, C5_LOJACLI, A1_NOME, A1_BAIRRO, A1_MUN, A1_EST, C5_WAYSITU, SC5.R_E_C_N_O_ RECNO " + ENTER
	cQuery += " FROM" + RetSQLTab("SC5") + "LEFT JOIN" + RetSQLTab("SA1") + "ON A1_COD = C5_CLIENT  " + ENTER
	cQuery += " 									 AND A1_LOJA = C5_LOJACLI AND SA1.D_E_L_E_T_ = ''" + ENTER
	cQuery += " WHERE SC5.D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND C5_WAYSITU = 'L' " + ENTER 
	cQuery += "   AND C5_WAYCARG = '" + cCarga + "' "
	//20230706 - Ordenação que vem da way
    cQuery += "   ORDER BY C5_WAYORDE, C5_NUM "

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	If !(cAliasTMP)->(EOF())
		cRota	:= (cAliasTMP)->A1_VEND
		aCab	:= {;   
		{"DAK_FILIAL", xFilial("DAK"),             Nil},;
		{"DAK_COD"   , GETSX8NUM("DAK","DAK_COD"), Nil},; //Campo com inicializador padrão para pegar GESX8NUM
		{"DAK_SEQCAR", "01",                       Nil},;
		{"DAK_ROTEIR", cRota,				       Nil},;
		{"DAK_CAMINH", cCaminh,                    Nil},;
		{"DAK_MOTORI", cMotori,		               Nil},;
		{"DAK_PESO"  , 0,                          Nil},; // Calculado pelo OMSA200
		{"DAK_DATA"  , DATE(),                     Nil},;
		{"DAK_HORA"  , TIME(),                     Nil},;
		{"DAK_JUNTOU", "Manual",                   Nil},;
		{"DAK_ACECAR", "2",                        Nil},;
		{"DAK_ACEVAS", "2",                        Nil},;
		{"DAK_ACEFIN", "2",                        Nil},;
		{"DAK_FLGUNI", "2",                        Nil},; //Campo com inicializador padrão  - 2
		{"DAK_TRANSP", "",                    	   Nil};
		}	

		cLog := "Pedidos "

		While !(cAliasTMP)->(EOF())
			cLog += (cAliasTMP)->C5_NUM + ", "

			Aadd(aItem, {;
			aCab[2,2],; // 01 - Código da carga
			cRota,; //"999999" ,; // 02 - Código da Rota - 999999 (Genérica)
			"999999" ,; // 03 - Código da Zona - 999999 (Genérica)
			"999999" ,; // 04-  Código do Setor - 999999 (Genérico)
			(cAliasTMP)->C5_NUM   ,; // 05 - Código do Pedido Venda
			(cAliasTMP)->C5_CLIENTE   ,; // 06 - Código do Cliente
			(cAliasTMP)->C5_LOJACLI   ,; // 07 - Loja do Cliente
			(cAliasTMP)->A1_NOME  ,; // 08 - Nome do Cliente
			(cAliasTMP)->A1_BAIRRO,; // 09 - Bairro do Cliente
			(cAliasTMP)->A1_MUN   ,; // 10 - Município do Cliente
			(cAliasTMP)->A1_EST   ,; // 11 - Estado do Cliente
			xFilial("SC5"),; // 12 - Filial do Pedido Venda
			xFilial("SA1"),; // 13 - Filial do Cliente
			0             ,; // 14 - Peso Total dos Itens
			0             ,; // 15 - Volume Total dos Itens	
			"08:00"       ,; // 16 - Hora Chegada
			"0001:00"     ,; // 17 - Time Service
			Nil           ,; // 18 - Não Usado
			dDatabase     ,; // 19 - Data Chegada
			dDatabase     ,; // 20 - Data Saída
			Nil           ,; // 21 - Não Usado
			Nil           ,; // 22 - Não Usado
			0             ,; // 23 - Valor do Frete
			0             ,; // 24- Frete Autonomo
			0             ,; // 25 - Valor Total dos Itens
			0             }) // 26 - Quantidade Total dos Itens

			(cAliasTMP)->(DbSkip())	
		EndDo

		//SetFunName("OMSA200")

		MSExecAuto( { |x, y, z| OMSA200(x, y, z) }, aCab, aItem, 3 )
		If lMsErroAuto
			cLog += " com problema na geração da carga. Verificar! "
			RollbackSx8()
			//Alert("Erro no ExecAuto do OMSA200")
			MostraErro()
			DisarmTransaction()
			//Alert(cMsgErro)
		Else
			cLog += " vinculados com sucesso na carga " + DAK->DAK_COD + "! "
			ConfirmSx8()		
			(cAliasTMP)->(DbGoTop())
			Do While !(cAliasTMP)->(Eof())
				DbSelectArea("SC5")
				DbGoTo((cAliasTMP)->RECNO)
				If (cAliasTMP)->C5_WAYSITU == "L" 
					If Reclock("SC5", .F.)
						SC5->C5_WAYSITU := "R"
						DbSelectArea("SC5")  //20190510
						MsUnlock()//20190510
					EndIf
				EndIf
				(cAliasTMP)->(DbSkip())
			End

			DbSelectArea("DAK")
			DbSeek(xFilial("DAK")+DAK->DAK_COD)
			If Reclock("DAK", .F.)
				DAK->DAK_CAMINH := cCaminh            
				DAK->DAK_MOTORI := cMotori            
				DAK->DAK_AJUDA1 := Posicione("DA4",1,xFilial("DA4")+cMotori,"DA4_AJUDA1") //20190129
				MsUnlock("DAK")			
			EndIf		
			
			//ordem do DAI - ITENS DA CARGA
			cQueryd := " SELECT DAI.R_E_C_N_O_ RECNO " + ENTER
			cQueryd += " FROM " + RetSQLTab("SC5") + ", " + RetSQLTab("DAI")  + ENTER
			cQueryd += " WHERE SC5.D_E_L_E_T_ = '' " + ENTER
			cQueryd += " AND   DAI.D_E_L_E_T_ = '' " + ENTER
			cQueryd += " AND   SC5.C5_NUM = DAI.DAI_PEDIDO  " + ENTER
			cQueryd += " AND DAI_COD = '" + DAK->DAK_COD + "'"
			cQueryd += " ORDER BY C5_WAYORDE "

			DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQueryd ), cAliasDAI, .F., .T. )
			
			_Reg := 5

			While !(cAliasDAI)->(EOF())

				DbSelectArea("DAI")
				DbGoTo((cAliasDAI)->RECNO)
				If Reclock("DAI", .F.)

					
					_cQryUp := "UPDATE " + RetSqlName( "SC9" ) + " SET C9_SEQENT = 'A" + strzero(_Reg,5) + "' " 
					_cQryUp := _cQryUp + "WHERE C9_CARGA = '" + DAK->DAK_COD  + "'"
					_cQryUp := _cQryUp + " AND  C9_SEQENT = '" + DAI->DAI_SEQUEN  + "'"

					TCSQLEXEC(_CQRYUP)

					DAI->DAI_SEQUEN := strzero(_Reg,6)
					DbSelectArea("DAI")  //20190510
					MsUnlock()//20190510
					_Reg := _Reg+5
				EndIf
				
				(cAliasDAI)->(DbSkip())
			EndDo

			_cQryUp := "UPDATE " + RetSqlName( "SC9" ) + " SET C9_SEQENT = REPLACE(C9_SEQENT,'A','0') 
			_cQryUp := _cQryUp + "WHERE C9_CARGA = '" + DAK->DAK_COD  + "'"

			TCSQLEXEC(_CQRYUP)

			(cAliasDAI)->(DbCloseArea())	

		//	MsgInfo("Carga " + DAK->DAK_COD + " gerada com sucesso! ") 
			MsgInfo("Carga " +  AITEM[1][1] + " gerada com sucesso! ")  //SOSYS 09/09/2024
		EndIf
		_Log(cLog)		
	EndIf
	(cAliasTMP)->(DbCloseArea())	

Return

Static Function BuscaMotori(cCod)

	Local cQuery	:= ""
	Local cAliasTMP	:= GetNextAlias()

	/*cQuery := " SELECT TOP 1 DA4_COD " + ENTER
	cQuery += " FROM" + RetSQLTab("SRA") + "LEFT JOIN" + RetSQLTab("DA4") + "ON DA4_FILIAL = RA_FILIAL " + ENTER
	cQuery += " 									AND DA4_MAT = RA_MAT " + ENTER
	cQuery += " WHERE SRA.D_E_L_E_T_ = '' AND DA4.D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND RA_MAT LIKE '%" + CValToChar(cCod) + "' " + ENTER 
	cQuery += " ORDER BY DA4_COD DESC "*/

	
	//20190129 - Alterado para buscar o vendedor que está vinculado ao veículo
	cQuery := " SELECT DA3_MOTORI " + ENTER
	cQuery += " FROM" + RetSQLTab("DA3") + " " + ENTER
	cQuery += " WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND DA3_COD = '" + cCaminh + "' " + ENTER

	/*//20190613 - Ajuste para buscar a partir da matricula
	cQuery := " SELECT TOP 1 DA4_COD " + ENTER
	cQuery += " FROM" + RetSQLTab("DA4") + " WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND DA4_MAT LIKE '%" + CValToChar(cCod) + "' "*/ 

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	cLog := "Motorista com o código " + (cAliasTMP)->DA3_MOTORI //20190613
	//cLog := "Motorista com o código " + CValToChar(cCod)

	If !(cAliasTMP)->(EOF())
		cLog += " encontrado " 
		cMotori := (cAliasTMP)->DA3_MOTORI //20190613
		//cMotori := (cAliasTMP)->DA4_COD
	Else
		cLog += " não encontrado, verificar! "
	EndIf
	_Log(cLog)
	(cAliasTMP)->(DbCloseArea())	

	/*//20190618
	DbSelectArea("DA3")
	If DbSeek(xFilial("DA3") + cCaminh)
		Reclock("DA3", .F.)
		DA3->DA3_MOTORI := cMotori
		MsUnlock()
	EndIf*/

Return cMotori

Static Function BuscaCaminh(cCod)

	Local cQuery	:= ""
	Local cAliasTMP	:= GetNextAlias()

	cQuery := " SELECT DA3_COD " + ENTER
	cQuery += " FROM" + RetSQLTab("DA3") + " " + ENTER
	cQuery += " WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND DA3_PLACA LIKE '%" + CValToChar(cCod) + "%' " + ENTER 

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	cLog := "Caminhão com a placa " + CValToChar(cCod)

	If !(cAliasTMP)->(EOF())
		cLog += " encontrado "
		cCaminh := (cAliasTMP)->DA3_COD
	Else
		cLog += " não encontrado, verificar! "
	EndIf
	_Log(cLog)
	(cAliasTMP)->(DbCloseArea())	

Return cCaminh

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

//20190718
User Function AtuCargaWAY(aPedAtu)

	Local cQuery	:= ""
	Local cAliasTMP	:= GetNextAlias()
	Local cLog	 	:= ""
	Local lOk		:= .F.
	Local x := 0
	Local i:= 0
	Private cSenh	:= SuperGetMv("DW_WAYPSW") //20190729 //20200821 klaus era cSenha
	
	_Log("INICIANDO Atualização de Carga WAY...")
	cQuery := " SELECT DISTINCT(C5_WAYCARG) FROM" + RetSQLTab("SC5") + ENTER
	cQuery += " WHERE D_E_L_E_T_ = '' " + ENTER
	cQuery += "   AND C5_WAYSITU = 'R' " + ENTER 
	cQuery += "   AND C5_WAYCARG <> '' " + ENTER 
	cQuery += "   AND C5_NOTA <> '' " 
	cQuery += "    AND C5_NUM IN ("	
	For x:=1 to len(aPedAtu)		
		cQuery	+= "'"+ AllTrim(aPedAtu[x]) + "'"
		If x < len(aPedAtu)
			cQuery	+= ", "
		EndIf
	Next x		
	cQuery	+= ") "	+ ENTER

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )

	If !(cAliasTMP)->(EOF())
		_Log("Carga " + (AllTrim((cAliasTMP)->C5_WAYCARG)) + " disponível para atualização")
		oWsBusca:=WSRoteirizacao():New()
		oWsBusca:CEMAIL:= "ti@diwibom.com.br"
		oWsBusca:CSENHA:= cSenh //"ti2018" //era cSenha //20200821 klaus era cSenha
		oWsBusca:nCodigoRoteirizacao := Val((cAliasTMP)->C5_WAYCARG)
		//BUSCA A ROTEIRIZAÇÃO NA WAY
		If oWsBusca:BuscarRoteirizacao()
			If Type("oWsBusca:oWsBuscarRoteirizacaoResult:cStatus") <> "U"
				If oWsBusca:oWsBuscarRoteirizacaoResult:cStatus == "OK"
					cLog := "Pedidos "
					oWs:=WSRoteirizacao():New()
					oWS:CEMAIL:= "ti@diwibom.com.br"
					oWS:CSENHA:= cSenh //20200821 klaus era cSenha
					oWs:oWSRoteirizacao:cNomeRoteirizacao	:= oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:cNomeRoteirizacao
					oWs:oWSRoteirizacao:cDataInicial		:= oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:cDataInicial
					oWs:oWSRoteirizacao:cDataFinal			:= oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:cDataFinal
					oWs:oWSRoteirizacao:nCodigoClientePontoPartina := 1839 //FIXO CLIENTE DIWIBOM
					oWs:oWSRoteirizacao:nCodigoRoteirizacao := oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:nCodigoRoteirizacao
					oWs:oWSRoteirizacao:lFlagCustoFrete		:= .F. 	
					oWs:oWSRoteirizacao:oWSListaClientesVeiculos := Roteirizacao_ArrayOfClientesVeiculos():New()				
					//ALIMENTA O ARRAY APEDIDOS COM NOME DO VEICULO, MOTORISTA E PEDIDOS, FIZ DESSA FORMA POIS A MESMA CARGA PODE TER MAIS DE UM CAMINHÃO
					For i:= 1 to Len(oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos)
						cPedido := oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CCODIGOPEDIDO
						If !Empty(oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:CNOMEVEICULO)						
							DbSelectArea("SC5")
							DbSeek(xFilial("SC5")+cPedido)
							If !Empty(SC5->C5_NOTA)
								cLog += SC5->C5_NUM + " - NF " + SC5->C5_NOTA + ", "
								oPedido := Roteirizacao_ClientesVeiculos():New()
								oPedido:nCodigoCliente  := oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:nCodigoCliente
								oPedido:cCodigoPedido   := oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:cCodigoPedido
								oPedido:nVolume         := oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:nVolume
								oPedido:nPeso           := oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:nPeso
								oPedido:nValor          := oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:nValor
								oPedido:nValorFrete		:= oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:nValorFrete
								oPedido:cNomeVeiculo	:= oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:cNomeVeiculo
								oPedido:nCodigoMotorista:= oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:nCodigoMotorista
								oPedido:nCodigoVendedor := oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:oWsListaClientesVeiculos:oWsClientesVeiculos[i]:nCodigoVendedor
								oPedido:nNotaFiscal		:= Val(SC5->C5_NOTA)
								AAdd(oWs:oWSRoteirizacao:oWSListaClientesVeiculos:oWSClientesVeiculos, oPedido)								
							EndIf	
						Else
							DbSelectArea("SC5")
							If DbSeek(xFilial("SC5")+cPedido)
								Reclock("SC5", .F. )
								SC5->C5_NOMEROT := ""
								SC5->C5_WAYCARG := ""
								MsUnlock()
							EndIf						
						EndIf
					Next i
					cLog += " atualizados com suas respectivas Notas Fiscais! Código de roteirização: " + CValToChar(oWsBusca:oWsBuscarRoteirizacaoResult:oWsRoteirizacao:nCodigoRoteirizacao)
					_Log("INICIANDO ImportarRoteirizacaoComVeiculos()...")
					If oWs:ImportarRoteirizacaoComVeiculos()
						If Type("oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus") <> "U"
							If oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus == "OK"
								lOk := .T.
								_Log(cLog)
							Else
								MsgAlert(oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus,"Falha no envio")
								cLog := oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus
								_Log(cLog)
							EndIf
						EndIf
					Else
						cLog := " Erro sem tratamento, verificar com a WAY"
						_Log(cLog)
					EndIf
					_Log("ImportarRoteirizacaoComVeiculos() FINALIZADO...")
				Else
					//
				EndIf
			EndIf
		EndIf		

		(cAliasTMP)->(DbCloseArea())
	EndIf	
	
			
	/*
	cQuery += " SELECT C5_CLIENTE, A1_VEND, C5_NUM, DAI_NFISCA, CONVERT(date, C5_EMISSAO) C5_EMISSAO, C5_FRETE, C5_PBRUTO, C5_WAYCARG, C5_NOMEROT, C5_WAYSITU, "
	cQuery += "	SUM((ROUND((B5_ALTURLC*B5_COMPRLC*B5_LARGLC),4)*C6_QTDVEN)) VOLUME, SUM(C6_VALOR) AS VALOR, SC5.R_E_C_N_O_ RECNO
	cQuery += "	FROM" + RetSQLTab("DAI") + "LEFT JOIN" + RetSQLTab("SC5") + "ON C5_FILIAL = DAI_FILIAL 
	cQuery += "										 AND C5_NUM = DAI_PEDIDO
	cQuery += "					 LEFT JOIN" + RetSQLTab("SC6") + "ON C6_FILIAL = C5_FILIAL  
	cQuery += "										 AND C6_NUM = C5_NUM 
	cQuery += "										 AND C6_CLI = C5_CLIENT 
	cQuery += "										 AND C6_LOJA = C5_LOJACLI 
	cQuery += "					 LEFT JOIN" + RetSQLTab("SA1") + "ON A1_COD = C5_CLIENT  
	cQuery += "										 AND A1_LOJA = C5_LOJACLI 
	cQuery += "					 LEFT JOIN" + RetSQLTab("SB5") + "ON C6_PRODUTO = B5_COD 
	cQuery += "										 AND SB5.D_E_L_E_T_ = ''
	cQuery += "	 WHERE SC5.D_E_L_E_T_ = '' AND SC6.D_E_L_E_T_ = ''  
	cQuery += "	   AND SA1.D_E_L_E_T_ = '' AND DAI.D_E_L_E_T_ = ''

	cQuery += "	GROUP BY C5_CLIENTE, A1_VEND, C5_NUM, DAI_NFISCA, C5_EMISSAO, C5_FRETE, C5_PBRUTO, C5_WAYCARG, C5_NOMEROT, C5_WAYSITU, SC5.R_E_C_N_O_ "  
	cQuery += "	ORDER BY C5_WAYCARG DESC " 

	DbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasTMP, .F., .T. )
	
	While !(cAliasTMP)->(EOF())	
	
		oWsBusca:=WSRoteirizacao():New()
		oWsBusca:CEMAIL:= "ti@diwibom.com.br"
		oWsBusca:CSENHA:= cSenha
		oWsBusca:nCodigoRoteirizacao := Val((cAliasTMP)->C5_WAYCARG)
		//BUSCA A ROTEIRIZAÇÃO NA WAY
		If oWsBusca:BuscarRoteirizacao()
			If Type("oWsBusca:oWsBuscarRoteirizacaoResult:cStatus") <> "U"
				If oWsBusca:oWsBuscarRoteirizacaoResult:cStatus == "OK"
					dDataIni := SubStr(oWsBusca:oWsBuscarRoteirizacaoResult:oWSRoteirizacao:cDataInicial,1,10)
					dDataFim := SubStr(oWsBusca:oWsBuscarRoteirizacaoResult:oWSRoteirizacao:cDataFinal,1,10)
				EndIf
			EndIf	
		EndIf
		
		// Chamada do metodo e envio
		oWs:=WSRoteirizacao():New()
		oWS:CEMAIL:= "ti@diwibom.com.br"
		oWS:CSENHA:= "abcd1234" //"123456"
		oWs:oWSRoteirizacao:cNomeRoteirizacao	:= (cAliasTMP)->C5_NOMEROT
		oWs:oWSRoteirizacao:cDataInicial		:= dDataIni 
		oWs:oWSRoteirizacao:cDataFinal			:= dDataFim		
		oWs:oWSRoteirizacao:nCodigoClientePontoPartina := 1839 //FIXO CLIENTE DIWIBOM
		oWs:oWSRoteirizacao:nCodigoRoteirizacao := Val((cAliasTMP)->C5_WAYCARG)
		oWs:oWSRoteirizacao:lFlagCustoFrete		:= .F. 	
		oWs:oWSRoteirizacao:oWSListaClientesVeiculos := Roteirizacao_ArrayOfClientesVeiculos():New()

		While !(cAliasTMP)->(EOF())
		
			oPedido := Roteirizacao_ClientesVeiculos():New()
			oPedido:nCodigoCliente  := Val((cAliasTMP)->C5_CLIENTE)
			oPedido:cCodigoPedido   := (cAliasTMP)->C5_NUM
			oPedido:nVolume         := (cAliasTMP)->VOLUME
			oPedido:nPeso           := (cAliasTMP)->C5_PBRUTO
			oPedido:nValor          := (cAliasTMP)->VALOR
			oPedido:nValorFrete		:= (cAliasTMP)->C5_FRETE
			//oPedido:cNomeVeiculo	:= " "
			//oPedido:nCodigoMotorista:= 0
			oPedido:nCodigoVendedor := Val((cAliasTMP)->A1_VEND)
			oPedido:nNotaFiscal		:= Val((cAliasTMP)->DAI_NFISCAL)
			AAdd(oWs:oWSRoteirizacao:oWSListaClientesVeiculos:oWSClientesVeiculos, oPedido)		

			(cAliasTMP)->(DbSkip())
		End
	End
	
	If oWs:ImportarRoteirizacaoComVeiculos()
		If Type("oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus") <> "U"
			If oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus == "OK"
				cLog := "Pedidos "
				(cAliasTMP)->(DbGoTop())
				Do While !(cAliasTMP)->(Eof())
					cLog += (cAliasTMP)->C5_NUM + " - NF " + (cAliasTMP)->DAI_NFISCA + ", "
					(cAliasTMP)->(DbSkip())
				EndDo
				cLog += " atualizados com suas respectivas Notas Fiscais! Código de roteirização: " + CValToChar(oWs:oWsImportarRoteirizacaoComVeiculosResult:nCodigoRoteirizacao)
				_Log(cLog)
			Else
				MsgAlert(oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus,"Falha no envio")
				_Log(oWs:oWsImportarRoteirizacaoComVeiculosResult:cStatus)
			EndIf
		EndIf
	Else
		cLog += " Erro sem tratamento, verificar com a WAY"
		_Log(cLog)
	EndIf*/

	_Log("Atualização de Carga WAY FINALIZADO...")
Return lOk
