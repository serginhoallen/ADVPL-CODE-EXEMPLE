#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"

WSRESTFUL ordem_servico DESCRIPTION "Classe para Ordens de Serviço"

WSDATA count AS INTEGER
WSDATA startIndex AS INTEGER


WSMETHOD GET DESCRIPTION "Retorno O.S." WSSYNTAX "/ordem_servico || /ordem_servico/{id}"
WSMETHOD POST DESCRIPTION "Inclusão/alteração de O.S. " WSSYNTAX "/ordem_servico/{id}"


END WSRESTFUL

WSMETHOD GET WSRECEIVE startIndex, count WSSERVICE ordem_servico

	::SetContentType("application/json")

	If LEN( ::aURLParms ) > 0

		conout("::aURLParms[1] " + ::aURLParms[1] )
		if ::aURLParms[1] $ "data/status/osalte" // informar data desejada

			Conout("Busca por data / status / osalte")
			//BUSCA POR DATA
			cTmpAlias := GetNextAlias()
			sQry := ""
			sQry += " SELECT TJ_FILIAL, TJ_TIPO, TJ_ORDEM, TJ_DTORIGI, TJ_CODBEM, TJ_CLIENTE,
			sQry += " TJ_LOJA, TJ_CCUSTO, TJ_SITUACA,TJ_TERMINO, TJ_USUARIO, TJ_PRIORID, TJ_SEQRELA, "
			sQry += " TJ_PLANO, TJ_SERVICO, TJ_CODAREA, TJ_HORACO1, TJ_DTMPINI, TJ_HOMPINI, TJ_DTMPFIM, "
			sQry += " TJ_HOMPFIM,  TJ_TIPOOS,TJ_SITPALM, TJ_ORIINCL, TJ_PLANO, TJ_SERVICO,TJ_STASSIS,TJ_DATAALT "
			//sQry += " FROM " + RETSQLNAME("STJ") +" STJ  , " + RETSQLNAME("ST9") +" ST9 " - 20180629
			sQry += " FROM " + RETSQLTAB("STJ") + " LEFT JOIN " + RETSQLTAB("ST9") + " ON TJ_CODBEM = T9_CODBEM "
			sQry += " 								LEFT JOIN " + RETSQLTAB("ZZM") + " ON ZZM_ORDEM = TJ_ORDEM "
			sQry += " WHERE STJ.D_E_L_E_T_ = '' "
			sQry += " AND ST9.D_E_L_E_T_ = '' "
			sQry += " AND ZZM.D_E_L_E_T_ = '' "

			If  ::aURLParms[1] == "data"  //http://172.16.1.249:43001/ws/ordem_servico/data/20160804
				sQry += " AND TJ_DTORIGI = '"+ CVALTOCHAR(::aURLParms[2])+"'"  //data informada
			ElseIf ::aURLParms[1] == "status"  //http://172.16.1.249:43001/ws/ordem_servico/status/1
				sQry += " AND TJ_STASSIS = '"+ CVALTOCHAR(::aURLParms[2])+"'"
			ElseIf ::aURLParms[1] == "osalte"  //http://172.16.1.249:43001/ws/ordem_servico/data/20161122
				sQry += " AND TJ_DATAALT = '"+ CVALTOCHAR(::aURLParms[2])+"'"  //data alteração
				If LEN( ::aURLParms ) > 2
					sQry += " AND TJ_DATAALT = ZZM_DATA "
					sQry += " AND ZZM_HORA >= '" + Substr(CVALTOCHAR(::aURLParms[3]),1,2) + ":" + Substr(CVALTOCHAR(::aURLParms[3]),3,2) + "'"
				EndIf
			Endif


			//sQry += " AND TJ_CODBEM = T9_CODBEM "
			sQry += " AND T9_CODFAMI = '000100' " // Apenas conservadoras

			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,sQry),cTmpAlias,.F.,.T.)
			TcSetField(cTmpAlias,"TJ_DTORIGI","D")
			TcSetField(cTmpAlias,"TJ_DTMPINI","D")
			TcSetField(cTmpAlias,"TJ_DTMPFIM","D")
			TcSetField(cTmpAlias,"TJ_DATAALT","D")
			//conout(sQry)

			Count to _nRec
			(cTmpAlias)->(dbgoTop())

			//conout(_nRec)
			//conout(sQry)
			If _nRec > 0

				DEFAULT ::startIndex := 1

				//conout(::startIndex)
				::SetResponse('[')
				i:=1
				Do While !(cTmpAlias)->(EOF())


					If i > ::startIndex
						::SetResponse(',')
					EndIf

					sJson := MontaJson() //usa alias e monta retorno em Json

					::SetResponse( sJson )

					(cTmpAlias)->(DbSkip())
					i++
				Enddo
				::SetResponse(']')
			Else
				::SetResponse('{"cod_erro":101, "desc_erro":"NÃO FORAM ENCONTRADAS OS NESTA DATA/STATUS "}')
			Endif



		Else  // parametro deve ser o numero da os /ws/ordem_servico/215371

			//Conout("Parametro informado "+ CVALTOCHAR(::aURLParms[1]))
			//BUSCA UNITARIA
			cTmpAlias := GetNextAlias()

			sQry := ""
			sQry += " SELECT  TJ_FILIAL, TJ_TIPO, TJ_ORDEM, TJ_DTORIGI, TJ_CODBEM, TJ_CLIENTE, TJ_LOJA,TJ_CCUSTO, TJ_SITUACA, TJ_TERMINO, TJ_USUARIO,"
			sQry += " TJ_PRIORID, TJ_SEQRELA,  TJ_PLANO, TJ_SERVICO, TJ_CODAREA, TJ_HORACO1, TJ_DTMPINI, TJ_HOMPINI, TJ_DTMPFIM, TJ_HOMPFIM,"
			sQry += " TJ_TIPOOS,TJ_STASSIS, TJ_ORIINCL, A1_NOME,A1_BAIRRO, (A1_END + A1_COMPLEM) AS ENDERECO,A1_COD_MUN, A1_MUN, A1_EST,"
			sQry += " A1_CEP, A1_TEL , A1_CGC,A1_CONTATO,T9_NOME,TJ_DATAALT"
			sQry += "   	FROM "+RETSQLNAME("STJ")+" STJ, "+RETSQLNAME("SA1")+" SA1, "+RETSQLNAME("ST9")+" ST9 "
			sQry += " 		WHERE 	STJ.D_E_L_E_T_ = '' "
			sQry += " 		AND SA1.D_E_L_E_T_ = '' "
			sQry += " 		AND ST9.D_E_L_E_T_ = '' "
			sQry += " 		AND A1_LOJA = TJ_LOJA "
			sQry += " 		AND A1_COD  = TJ_CLIENTE "
			sQry += " 		AND TJ_CODBEM = T9_CODBEM "
			sQry += " 		AND TJ_ORDEM = '"+ CVALTOCHAR(::aURLParms[1])+"'"

			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,sQry),cTmpAlias,.F.,.T.)
			TcSetField(cTmpAlias,"TJ_DTORIGI","D")
			TcSetField(cTmpAlias,"TJ_DTMPINI","D")
			TcSetField(cTmpAlias,"TJ_DTMPFIM","D")
			TcSetField(cTmpAlias,"TJ_DATAALT","D")

			//conout(sQry)

			Count to _nRec
			(cTmpAlias)->(dbgoTop())

			//conout(_nRec)
			//conout(sQry)
			If _nRec > 0

				DEFAULT ::startIndex := 1

				//conout(::startIndex)
				::SetResponse('[')
				i:=1
				Do While !(cTmpAlias)->(EOF())


					If i > ::startIndex
						::SetResponse(',')
					EndIf

					sJson := MontaJson() //usa alias e monta retorno em Json

					::SetResponse( sJson )

					(cTmpAlias)->(DbSkip())
					i++
				Enddo
				::SetResponse(']')
			Else
				::SetResponse('{"cod_erro":105, "desc_erro":"O.S. NAO ENCONTRADA!"}')
			Endif


		Endif

	ELSE
		//BUSCA POR DIA
		cTmpAlias := GetNextAlias()
		sQry := ""
		sQry += " SELECT TJ_FILIAL, TJ_TIPO, TJ_ORDEM, TJ_DTORIGI, TJ_CODBEM, TJ_CLIENTE,
		sQry += " TJ_LOJA, TJ_CCUSTO, TJ_SITUACA,TJ_TERMINO, TJ_USUARIO, TJ_PRIORID, TJ_SEQRELA, "
		sQry += " TJ_PLANO, TJ_SERVICO, TJ_CODAREA, TJ_HORACO1, TJ_DTMPINI, TJ_HOMPINI, TJ_DTMPFIM, "
		sQry += " TJ_HOMPFIM,  TJ_TIPOOS,TJ_SITPALM, TJ_ORIINCL, TJ_PLANO, TJ_SERVICO,TJ_STASSIS,TJ_DATAALT"
		sQry += " FROM " + RETSQLNAME("STJ") +" STJ  , " + RETSQLNAME("ST9") +" ST9 "
		sQry += " WHERE STJ.D_E_L_E_T_ = '' "
		sQry += " AND ST9.D_E_L_E_T_ = '' "
		sQry += " AND TJ_DTORIGI = '"+ DTOS(DATE())+"'"
		sQry += " AND TJ_CODBEM = T9_CODBEM "
		sQry += " AND T9_CODFAMI = '000100' " // Apenas conservadoras

		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,sQry),cTmpAlias,.F.,.T.)
		TcSetField(cTmpAlias,"TJ_DTORIGI","D")
		TcSetField(cTmpAlias,"TJ_DTMPINI","D")
		TcSetField(cTmpAlias,"TJ_DTMPFIM","D")
		TcSetField(cTmpAlias,"TJ_DATAALT","D")

		Count to _nRec
		(cTmpAlias)->(dbgoTop())

		//conout(_nRec)
		//conout(sQry)
		If _nRec > 0

			DEFAULT ::startIndex := 1

			//conout(::startIndex)
			::SetResponse('[')
			i:=1
			Do While !(cTmpAlias)->(EOF())
				//

				If i > ::startIndex
					::SetResponse(',')
				EndIf

				sJson := MontaJson() //usa alias e monta retorno em Json

				::SetResponse( sJson )

				(cTmpAlias)->(DbSkip())
				i++
			Enddo
			::SetResponse(']')


		ELSE
			::SetResponse('{"cod_erro":106, "desc_erro":"NAO ENCONTRADA O.S. PARA O DIA DE HOJE!"}')
		ENDIF
	ENDIF

Return .T.


WSMETHOD POST WSSERVICE ordem_servico

	Local lPost := .T.
	Local cBody
	Local oDados
	Local cAssisten := ""
	Local _nLocalInsu

	Local _aProd := {}
	Local _codOrd   := ""
	Local _codCli   := ""
	Local _codBem   := ""
	Local _sObs     := ""


	_cErro := ""

	//PEGANDO CONTEUDO DO POST QUE ESTÁ NO BODY
	cBody := ::GetContent()
	conout(cBody)
	//PASSANDO O POST PARA OBJETO EM ADVPL
	FWJsonDeserialize(cBody ,@oDados)

	conout("Inicou POST:" + oDados:cod_os)
	conout(oDados:cod_os)

	If oDados:cod_os<> NIl .or. !Empty(oDados:cod_os)

		conout("Inicou POST:" + oDados:cod_os)
		sQry        :=""
		sQry  		+= " SELECT R_E_C_N_O_ FROM " + RETSQLNAME("STJ") +" WHERE D_E_L_E_T_ = '' "
		sQry  		+= " AND TJ_ORDEM =  '"+oDados:cod_os+"'

		RetSTJ      := U_QRY2ARRAY( sQry )

	Else
		RetSTJ := {}
	Endif


	If Len(RetSTJ) > 0 //encontrou OS, então altera


		//TODO Verificar quais podem ser alteradas


		//realiza alteração
		dbselectarea("STJ")
		DbgoTo(RetSTJ[1][1]) // posiciona na OS
		/*
		"cod_os": "213527", // não pode alterar
		"cod_cli": "000001",
		"loja_cli": "01",
		"cod_bem": "101010",

		"status": "N",
		"obs": "teste obs",
		"km": 11131,
		"insumos": [
		{"cod_insumo": "0001" },
		{"cod_insumo": "0002"}
		]
		}
		Campos obrigatórios do POST
		cod_os, status, obs
		*/


		conout("Alterando ordem:" + STJ->TJ_ORDEM)
		// só pode alterar , status, insumos e obs
		recLock("STJ",.F.)
		STJ->TJ_DATAALT := Date()
		MsUnlock()

		if At("status",cBody) > 0 // tem status
			If ValType(oDados:status) == "A"
				For ni := 1 to len(oDados:status)
					conout("status - " + oDados:status[ni]:status)
					STJ->TJ_STASSIS := oDados:status[ni]:status
					//grava no log
					Reclock("ZZM",.T.)
					ZZM->ZZM_FILIAL := xFilial("ZZM")
					ZZM->ZZM_ORDEM  := STJ->TJ_ORDEM
					ZZM->ZZM_DATA   := DataStr(oDados:status[ni]:data)
					ZZM->ZZM_HORA   := oDados:status[ni]:hora
					ZZM->ZZM_STASSI := oDados:status[ni]:status
					ZZM->ZZM_QUEM   := oDados:status[ni]:quem
					MsUnlock()

					conout("dtStatus - " + oDados:status[ni]:data)
					conout("HrStatus - " + oDados:status[ni]:hora)
				Next
			Else
				conout("status sem array -  " + oDados:status)
				recLock("STJ",.F.)
				STJ->TJ_STASSIS := oDados:status
				MsUnlock() 

				Reclock("ZZM",.T.)
				ZZM->ZZM_FILIAL := xFilial("ZZM")
				ZZM->ZZM_ORDEM  := STJ->TJ_ORDEM
				ZZM->ZZM_DATA	:= Date() 
				ZZM->ZZM_HORA 	:= Time()
				ZZM->ZZM_STASSI := oDados:status
				ZZM->ZZM_QUEM 	:= "WS Integracao"
				MsUnlock()
			Endif
		Endif


		if At("obsdefeito",cBody) > 0 // tem obs
			conout("obsdefeito - " + oDados:obsdefeito )
			recLock("STJ",.F.)
			STJ->TJ_OBSDEFE := oDados:obsdefeito  
			msunlock()
		Endif


		if At('"obs"',cBody) > 0 // tem obs
			conout("OBS - " + oDados:obs )
			recLock("STJ",.F.)
			STJ->TJ_OBSERVA := oDados:obs  
			msunlock()
		Endif

		if At("km",cBody) > 0 // tem obs
			conout("KM - " + str(oDados:km) )
			recLock("STJ",.F.)
			STJ->TJ_KMASSIS := oDados:km  
			msunlock()
		Endif

		if At("assistencia",cBody) > 0 // tem obs
			conout("assistencia - " + oDados:assistencia )
			cAssisten := oDados:assistencia

			sQry  := ""
			sQry  += "select A2_ARMASSI "
			sQry  += "From "+ RetSqlName("SA2")+" SA2 "
			sQry  += "where SA2.D_E_L_E_T_ = '' "
			sQry  += "and A2_CASSIST  ='"+cAssisten+"' "

			aAssis := U_QRY2ARRAY( sQry )

			If Len(aAssis) > 0
				_nLocalInsu := aAssis[1][1]
				conout("Local Insumo:" + _nLocalInsu )
			Endif


		Endif


		If At("defeitos",cBody) > 0 
			//If Type("oDados:defeitos")<>"U" 
			If ValType(oDados:defeitos) == "A"
				For ni := 1 to len(oDados:defeitos)
					conout("defeito encontrado: " + oDados:defeitos[ni]:id )
					DbSelectArea("TTC")
					DbSetOrder(1)
					If !DbSeek(xFilial("TTC")+STJ->TJ_ORDEM+STJ->TJ_PLANO+oDados:defeitos[ni]:id)
						Reclock("TTC",.T.)
						TTC->TTC_FILIAL := xFilial("TTC")
						TTC->TTC_CODBEM :=  STJ->TJ_CODBEM
						TTC->TTC_ORDEM  :=  STJ->TJ_ORDEM
						TTC->TTC_PLANO  :=  STJ->TJ_PLANO
						TTC->TTC_INCLUD := "E" //apenas o primeiro caracter //R= Relatado, E=Encontrado
						TTC->TTC_DATA   := Date()
						TTC->TTC_CDSINT := oDados:defeitos[ni]:id
						MsUnlock()
					Else
						conout("defeito já registrado")
					Endif
				Next
			Endif
			//Endif
		Endif


		//TODO ao finalizar atendimento, incluir insumo de mão de obra

		if At("insumos",cBody) > 0 // tem insumos
			If ValType(oDados:insumos) == "A"
				//if STJ->TJ_STASSIS  == '4'//solicitação de peças
				ChkFile("ZZN")

				For ni := 1 to len(oDados:insumos)
					conout("Gravando insumos na ZZN")
					_cProdInsu := PADR(oDados:insumos[ni]:cod_insumo,TamSx3("B1_COD")[1]," ")				
					_cDescInsu  := FBuscaCpo("SB1",1,xFilial("SB1")+_cProdInsu, "B1_DESC")
					_nQuanInsu  := oDados:insumos[ni]:quant
					_cUniMed    := FBuscaCpo("SB1",1,xFilial("SB1")+_cProdInsu, "B1_UM")

					//Verifica se existe
					//se existir , altera
					//se não existir, cria

					DbSelectArea("ZZN")
					DbSetOrder(1)
					//ZZN_FILIAL+ZZN_ORDEM+ZZN_CODIGO
					If DbSeek(xFilial("ZZN")+STJ->TJ_ORDEM+_cProdInsu)

						Reclock("ZZN",.F.)
						ZZN->ZZN_QUANTI := _nQuanInsu
						ZZN->ZZN_ALTERA := "S"
						MsUnlock()

					Else

						Reclock("ZZN",.T.)
						ZZN->ZZN_ORDEM := STJ->TJ_ORDEM
						ZZN->ZZN_CODIGO := _cProdInsu
						ZZN->ZZN_DESC   := _cDescInsu
						ZZN->ZZN_QUANTI := _nQuanInsu
						ZZN->ZZN_ALTERA := "S"
						MsUnlock()						

					Endif

				Next

				//igual ao ponto de entrada após confirmação da os
				_aProd := {}
				_codOrd   := STJ->TJ_ORDEM
				_codCli   := STJ->TJ_CLIENTE
				_codBem   := STJ->TJ_CODBEM
				_sObs     := STJ->TJ_OBSERVA

				//SELECIONA OS PRODUTOS QUE DEVEM SER SEPARADOS PARA ENVIO
				DbSelectArea("ZZN")
				DbSetOrder(1)
				//ZZN_FILIAL+ZZN_ORDEM+ZZN_CODIGO
				If DbSeek(xFilial("ZZN")+STJ->TJ_ORDEM)
					While ZZN->(!Eof()) .and. ZZN->ZZN_ORDEM = STJ->TJ_ORDEM  

						If ZZN->ZZN_ALTERA == "S" // apenas os novos ou alterados
							AADD(_aProd, {ZZN->ZZN_CODIGO, ZZN->ZZN_DESC, ZZN->ZZN_QUANTI} )
						Endif

						ZZN->(DbSkip())
					Enddo
				Endif
				
				/*
				//FUNCAO QUE ENVIA EMAIL
				If Len(_aProd) > 0
					Conout("Enviando e-mail.")
					U__AlmoxMail(_codCli, _codOrd, _codBem, _sObs, _aProd)
				EndIf*/

				//Endif
				//20170314 - a efetivação dos insumos será feita na proxima etapa. Quando o Técnico trocar para atendimento de peças ou finalizar
				/*For ni := 1 to len(oDados:insumos)

				Conout("Insumo - " + oDados:insumos[ni]:cod_insumo)
				conout("tipo - " + oDados:insumos[ni]:tipo)
				conout("Quantidade - " + str(oDados:insumos[ni]:quant))	

				_cProdInsu	:= PADR(oDados:insumos[ni]:cod_insumo,TamSx3("B1_COD")[1]," ")				
				_cDescInsu  := FBuscaCpo("SB1",1,xFilial("SB1")+_cProdInsu, "B1_DESC")
				_nQuanInsu  := oDados:insumos[ni]:quant
				_cUniMed    := FBuscaCpo("SB1",1,xFilial("SB1")+_cProdInsu, "B1_UM")

				PORDEM – Número da ordem de serviço.
				PPLANO – Número do plano de manutenção.
				PTIPO – Tipo de manutenção C igual a corretiva e P para preventiva.
				PCODBEM – Código do bem da O.S.
				PSERVICO – Código do serviço.
				PSEQUENC – Número da sequencia da O.S.
				PTAREFA – Código da tarefa.
				PTIPOINS – Tipo do insumo, P para produto, M para mão de obra, F para ferramenta e T para terceiro.
				PCODIGO – Código do insumo.
				PQUANTID – Quantidade consumida.
				PUNIDADE – Unidade do consumo.
				PDESTINO – Destino do consumo.
				PDESCRIC – Descrição do serviço efetuado.
				PDATAINI – Data início do consumo.
				PHORAINI – Hora início do consumo.
				PGERAFES – Indica se gera funcionário ou especialidade.
				PLOCAL – Código do almoxarifado do produto.
				PLOTEC – Número do lote.
				PNUMLOTE – Número do sub-lote.
				PDTVALID – Data de validade do lote.
				PERCMDOE – Percentual de execução.
				PCALEND – Usa calendário “S” para sim e “N” para não.
				PGARANT – Tem garantia “S” para sim e “N” para não.
				PLEST – Movimenta estoque .T. para verdade .F. para falso.
				@cErro – Variável referência com a descrição do erro.
				nCUSTO – Custo do insumo, tratado em algumas situações específicas como insumo igual a terceiro.

				//TODO verificar se insumo já está vinculado a OS.

				NGRETINS(STJ->TJ_ORDEM,STJ->TJ_PLANO,'C',,,,'0';
				,'P',_cProdInsu,_nQuanInsu,_cUniMed,"T",_cDescInsu,dDataBase,Left(Time(),5),"F",_nLocalInsu,;
				PLOTEC,	PNUMLOTE,PDTVALID,PLOCALIZ,PERCMDOE,;
				PCALEND,PGARANT,PLOCAPL,PQTDGAR,PUNIGAR,PCONGAR,;
				.T.,@_cErro)

				Conout(_cErro)
				//funciona mao de obra
				//NGRETINS(STJ->TJ_ORDEM,STJ->TJ_PLANO,'C',,,,'0','M',"000485",1,'UN',,"descricao",DDATABASE,"08:00",'F',,,,) //'Consumo Padrao'

				Next*/

			Endif
		Endif
		
		//Finaliza OS 
		//If STJ->TJ_STASSIS  == '7'

		//20170404 , grava o insumos que estão na ZZN para a Ordem antes de finalizar

		//SELECIONA OS PRODUTOS QUE DEVEM SER SEPARADOS PARA ENVIO
		DbSelectArea("ZZN")
		DbSetOrder(1)
		//ZZN_FILIAL+ZZN_ORDEM+ZZN_CODIGO
		Conout("Lançando insumos na OS "+STJ->TJ_ORDEM)		
		Conout(xFilial("ZZN")+STJ->TJ_ORDEM)
		If DbSeek(xFilial("ZZN")+STJ->TJ_ORDEM)
			Conout("Incluindo insumos na OS "+STJ->TJ_ORDEM)		
			While ZZN->(!Eof()) .and. ZZN->ZZN_ORDEM = STJ->TJ_ORDEM  

				_cProdInsu := ZZN->ZZN_CODIGO				
				_cDescInsu  := ZZN->ZZN_DESC
				_nQuanInsu  := ZZN->ZZN_QUANTI
				_cUniMed    := FBuscaCpo("SB1",1,xFilial("SB1")+_cProdInsu, "B1_UM")

				NGRETINS(STJ->TJ_ORDEM,STJ->TJ_PLANO,'C',,,,'0';
				,'P',_cProdInsu,_nQuanInsu,_cUniMed,"T",_cDescInsu,dDataBase,Left(Time(),5),"F",_nLocalInsu,;
				/*PLOTEC*/,	/*PNUMLOTE*/,/*PDTVALID*/,/*PLOCALIZ*/,/*PERCMDOE*/,;
				/*PCALEND*/,/*PGARANT*/,/*PLOCAPL*/,/*PQTDGAR*/,/*PUNIGAR*/,/*PCONGAR*/,;
				.T.,@_cErro,/*nCUSTO*/)
				
				If !Empty(_cErro)
					conout("erro inclusão insumo:" +_cErro )
				EndIf	

				//funciona mao de obra
				//NGRETINS(STJ->TJ_ORDEM,STJ->TJ_PLANO,'C',,,,'0','M',"000485",1,'UN',,"descricao",DDATABASE,"08:00",'F',,,,) //'Consumo Padrao'
				ZZN->(DbSkip())
			Enddo

		Endif

		//Incluir insumo de serviço, de acordo com o total de serviço prestado
		//TODO - Incluir insumo de serviço (verificar produto)
		/*NGRETINS(STJ->TJ_ORDEM,STJ->TJ_PLANO,'C',,,,'0';
		,'P',_cProdInsu,_nQuanInsu,_cUniMed,"T",_cDescInsu,dDataBase,Left(Time(),5),"F",_nLocalInsu,;
		PLOTEC,	PNUMLOTE,PDTVALID,PLOCALIZ,PERCMDOE,;
		PCALEND,PGARANT,PLOCAPL,PQTDGAR,PUNIGAR,PCONGAR,;
		.T.,@_cErro,nCUSTO)*/





		//a OS será finalizada apenas quando for feita a revisão pelo vendedor.	
		/*Conout("Finalizando OS "+STJ->TJ_ORDEM)
		Reclock("STJ",.F.)

		If Empty(STJ->TJ_DTPRINI)
		STJ->TJ_DTPRINI := STJ->TJ_DTMPINI
		STJ->TJ_HOPRINI := STJ->TJ_HOMPINI
		Endif


		STJ->TJ_DTPRFIM := Date()
		STJ->TJ_HOPRFIM := Left(Time(),5)
		MsUnlock()

		cAORDEM := STJ->TJ_ORDEM
		cAPLANO := STJ->TJ_PLANO
		cACODBEM := STJ->TJ_CODBEM
		cASERVICO := STJ->TJ_SERVICO
		nASEQUENC := STJ->TJ_SEQRELA
		nCONTSTJ := STJ->TJ_POSCONT
		nDIFX := nCONTSTJ - nCONTBEM
		nDIF := If(nDIFX > 0,nDIFX,0)
		nDIF := 0 
		NGFINAL(cAORDEM, cAPLANO ,STJ->TJ_DTPRINI,STJ->TJ_HOPRINI,STJ->TJ_DTPRFIM, ;
		STJ->TJ_HOPRFIM,STJ->TJ_POSCONT,STJ->TJ_POSCON2,cACODBEM,STJ->TJ_HORACO1,STJ->TJ_HORACO2,nDIF)*/
		//Endif

		::SetResponse('{"status": 1003,"os_id":"'+ STJ->TJ_ORDEM+'","msg":"O.S Alterada com sucesso!" }')

	Else

		//1- VERIFICAR O CODIGO DO BEM
		//1.1 - VERIFICAR SE O CODIGO DO BEM EXISTE
		sQry        :=""
		sQry  		+= " SELECT T9_CODBEM, T9_NOME, T9_DESCSTA, T9_DESCGRP, T9_CCUSTO ,TJ_STASSIS, R_E_C_N_O_  FROM " + RETSQLNAME("ST9")
		sQry  		+= " WHERE D_E_L_E_T_ = '' AND T9_CODBEM = '"+oDados:cod_bem +"'"
		RetST9 		:=  U_Qry2Array( sQry )

		IF LEN(RetST9)  > 0
			//1.2 - VERIFICA SE JA EXISTE OS ABERTA
			sQry        :=""
			sQry  		+= " SELECT TJ_ORDEM FROM " + RETSQLNAME("STJ") +" WHERE D_E_L_E_T_ = '' "
			sQry  		+= " AND TJ_CODBEM =  '"+oDados:cod_bem+"' AND TJ_STASSIS = '1'"  //AND TJ_SITPALM = 'A'
			RetSTJ      := U_QRY2ARRAY( sQry )
			IF LEN(RetSTJ) > 0
				SetRestFault(1001, "Codigo do Bem ja possui OS aberta!")
				lPost := .F.
			ENDIF
		ELSE
			SetRestFault(1000, "Codigo do Bem incorreto!")
			lPost := .F.
		ENDIF

		//VERIFICA SE O CLIENTE EXISTE
		IF lPost

			sQry  := ""   //	 [1]    [2]      [3]       [4]       [5]        [6]      [7]       [8]    [9]    [10]          [11]              [12]      [13]
			sQry  += " SELECT A1_COD, A1_LOJA, A1_NOME, A1_NREDUZ,A1_PESSOA, A1_BAIRRO, A1_END, A1_MUN, A1_EST, A1_CEP, (A1_DDD+A1_TEL) AS TEL, A1_CGC ,R_E_C_N_O_"
			sQry  += "  FROM "+RETSQLNAME("SA1")+" WHERE D_E_L_E_T_ = '' AND  A1_COD = '"+oDados:cod_cli+"' AND A1_LOJA = '"+oDados:loja_cli+"'"
			RetSA1 	:=  U_Qry2Array( sQry )

			IF  LEN(RetSA1) == 0
				SetRestFault(1002, "Cliente nao encontrado!")
				lPost := .F.
			ENDIF

		ENDIF


		IF lPost

			cOsNum := GETSXENUM("STJ", "TJ_ORDEM")
			dbselectarea("STJ")
			recLock("STJ",.T.)
			STJ->TJ_FILIAL  := XFILIAL('STJ')
			STJ->TJ_TIPO    := 'C03'						//OS CORRETIVA ( ALTA PRIORIDADE )
			STJ->TJ_ORDEM   := cOsNum						//NUMERO DA OS
			STJ->TJ_DTORIGI := DDATABASE //STOD( oDados:dtoriginal  )   //DATA ORIGINAL
			STJ->TJ_CODBEM  := RetST9[1][1]					//CODIGO DO BEM
			STJ->TJ_CLIENTE := RetSA1[1][1]					//CODIGO DO CLIENTE
			STJ->TJ_LOJA    := RetSA1[1][2]					//LOJA DO CLIENTE
			STJ->TJ_CCUSTO  := RetST9[1][5]					//CENTRO DE CUSTO DO BEM
			STJ->TJ_SITUACA := 'L'
			STJ->TJ_TERMINO := 'N'
			STJ->TJ_USUARIO := "WEB SERVICE"
			STJ->TJ_PRIORID := 'ZZZ'
			STJ->TJ_SEQRELA := '0'
			STJ->TJ_PLANO   := '000000'
			STJ->TJ_SERVICO := '000002'						//CODIGO DO SERVICO DA OS CORRETIVA
			STJ->TJ_CODAREA := "500000"
			STJ->TJ_OBSERVA := oDados:obs					//OBS DA O.S.
			Conout("OBS :"  + oDados:obs)
			STJ->TJ_TIPOOS  := "B"							//TIPO DA OS POR BEM
			STJ->TJ_STASSIS := "1" //campo novo para registrrar alteração no status na assistencia

			msunlock()


			CONFIRMSX8()

			Conout("Incluindo OS : "+cOsNum)
			::SetResponse('{"status": 1003,"os_id":"'+cOsNum+'","msg":"O.S Cadastrada com sucesso!" }')
		ENDIF
	Endif
	//

Return lPost




Static Function MontaJson()

	Local sJson   :=''
	Local mObs    :=  POSICIONE("STJ",1,XFILIAL("STJ")+(cTmpAlias)->TJ_ORDEM, "TJ_OBSERVA" )
	Local mObsDef := POSICIONE("STJ",1,XFILIAL("STJ")+(cTmpAlias)->TJ_ORDEM, "TJ_OBSDEFE" )
	Local cDataC  := ForData((cTmpAlias)->TJ_DTORIGI)
	Local cDataI  := ForData((cTmpAlias)->TJ_DTMPINI)
	LOcal cDataF  := ForData((cTmpAlias)->TJ_DTMPFIM)
	Local cDescBem := ''
	Local cMarca   := ''
	Local cTelef := ''
	Local cContato := ''
	Local cCGC		:= '' //20180201

	//Conout("OBS antes: "+mObs)

	//mObs := STRTRAN(mObs,chr(13)+chr(10),'\r\n') // definido com Paulo que seriam removidos os "ENTER"
	mObs := STRTRAN(mObs,chr(13)+chr(10),' ') // definido com Paulo que seriam removidos os "ENTER"
	//mObs := STRTRAN(mObs,"^M",'\r\n') // definido com Paulo que seriam removidos os "ENTER"
	mObs := STRTRAN(mObs,'"',"'") //20180201 - Aspas duplas estava dando problema no JSON

	//Conout("OBS Depois: "+mObs)

	mObs := FwCutOff(mObs,.F.)


	//mObsDef := STRTRAN(mObsDef,chr(13)+chr(10),'\r\n') // definido com Paulo que seriam removidos os "ENTER"
	mObsDef := STRTRAN(mObsDef,chr(13)+chr(10),' ') // definido com Paulo que seriam removidos os "ENTER"
	//mObsDef := STRTRAN(mObsDef,"^M",'\r\n') // definido com Paulo que seriam removidos os "ENTER"
	mObsDef := FwCutOff(mObsDef,.F.)

	DbSelectArea("ST9")
	DbSetOrder(1)
	DbSeek(xFilial("ST9")+(cTmpAlias)->TJ_CODBEM)


	cDescBem := ST9->T9_NOME
	cMarca   := TABELA("ZC",ST9->T9_CODMOD)

	//busca dados do cliente
	DbSelectAre("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+(cTmpAlias)->TJ_CLIENTE+(cTmpAlias)->TJ_LOJA)

	cTelef   := SA1->A1_TEL
	cContato := STRTRAN(SA1->A1_CONTATO, "\", ",")
	cContato := STRTRAN(SA1->A1_CONTATO, "/", ",")
	cCGC	 := SA1->A1_CGC

	sJson 	+='{'
	sJson 	+='"filial": "'+ALLTRIM((cTmpAlias)->TJ_FILIAL ) +'",' 			//TJ_FILIAL[1]
	sJson 	+='"tipo": "'+ALLTRIM((cTmpAlias)->TJ_TIPO ) +'",'				//TJ_TIPO[2]
	sJson 	+='"os_id": "'+ALLTRIM( (cTmpAlias)->TJ_ORDEM ) +'",' 			//TJ_ORDEM[3]
	sJson 	+='"data": "'+ cDataC +'",'										//TJ_DTORIGI[4]
	sJson 	+='"dataalt": "'+ ForData((cTmpAlias)->TJ_DATAALT) +'",'		//TJ_DATAALT
	sJson 	+='"cod_bem": "'+ALLTRIM((cTmpAlias)->TJ_CODBEM ) +'",'   		//TJ_CODBEM[5]
	sJson 	+='"desc_bem": "'+ALLTRIM(cDescBem ) +'",'   		
	sJson 	+='"marca": "'+ALLTRIM(cMarca ) +'",'
	sJson 	+='"cod_cli": "'+ALLTRIM( (cTmpAlias)->TJ_CLIENTE ) +'",'   	//TJ_CLIENTE[6]
	sJson 	+='"loja_cli": "'+ALLTRIM( (cTmpAlias)->TJ_LOJA ) +'",'         //TJ_LOJA[7]
	sJson 	+='"cnpj": "'+ALLTRIM( cCGC ) +'",'         					//20180201
	sJson 	+='"telefone": "'+ALLTRIM( cTelef ) +'",'        
	sJson 	+='"contato": "'+ALLTRIM( cContato ) +'",'
	sJson 	+='"ccusto": "'+ALLTRIM( (cTmpAlias)->TJ_CCUSTO ) +'",'           //TJ_CCUSTO[8]
	sJson 	+='"situacao": "'+ALLTRIM( (cTmpAlias)->TJ_SITUACA) +'",'         //TJ_SITUACA[9]
	sJson 	+='"termino": "'+ALLTRIM( (cTmpAlias)->TJ_TERMINO ) +'",'         //TJ_TERMINO[10]
	sJson 	+='"usuario": "'+ALLTRIM( (cTmpAlias)->TJ_USUARIO ) +'",'         //TJ_USUARIO[11]
	sJson 	+='"prioridade": "'+ALLTRIM( (cTmpAlias)->TJ_PRIORID ) +'",'      //TJ_PRIORID[12]
	sJson 	+='"plano": "'+ALLTRIM((cTmpAlias)->TJ_PLANO ) +'",'           //TJ_PLANO[14]
	sJson 	+='"servico": "'+ALLTRIM( (cTmpAlias)->TJ_SERVICO ) +'",'         //TJ_SERVICO[15]
	sJson 	+='"cod_area": "'+ALLTRIM( (cTmpAlias)->TJ_CODAREA ) +'",'        //TJ_CODAREA[16]
	sJson 	+='"dtinicio": "'+ cDataI +'",'          							//TJ_DTMPINI[18]
	sJson 	+='"hrinicio": "'+ALLTRIM( (cTmpAlias)->TJ_HOMPINI ) +'",'      //TJ_HOMPINI[19]
	sJson 	+='"dtfim": "'+ cDataF  +'",'		            				//TJ_DTMPFIM[20]
	sJson 	+='"hrfim": "'+ALLTRIM( (cTmpAlias)->TJ_HOMPINI ) +'",'           //TJ_HOMPINI[21]
	//sJson 	+='"tipo_os": "'+ALLTRIM( (cTmpAlias)->TJ_TIPOOS ) +'",'         //TJ_TIPOOS[22]

	//sJson 	+='"tipo_os": "'+ALLTRIM( IIF((cTmpAlias)->TJ_PLANO=="000000","CORRETIVA","PREVENTIVA") ) +'",'         //TJ_TIPOOS[22]

	_cTipoOS := ""
	If (cTmpAlias)->TJ_SERVICO=="000002"
		_cTipoOS := "CORRETIVA"
	ElseIf (cTmpAlias)->TJ_SERVICO=="200000"
		_cTipoOS := "PREVENTIVA"
	Endif

	sJson 	+='"tipo_os": "'+ _cTipoOS +'",'         //TJ_TIPOOS[22]

	sJson 	+='"sit_palm": "'+ALLTRIM( (cTmpAlias)->TJ_STASSIS ) +'",'        //TJ_SITPALM[23]
	sJson 	+='"obs": "'+Alltrim(EncodeUtf8(mObs) ) +'",'                 		//TJ_OBSERVA[24]
	sJson 	+='"obsDefeito": "'+Alltrim(EncodeUtf8(mObsDef) ) +'"'          

	//Inclui relação de defeitos relatados e encontrados - busca da tabela de Sintomas do protheus

	cAliasTMP := GetNextAlias() //20180621

	sQry        :=""
	//sQry  		+= " SELECT TTC_INCLUD,  TTC_DATA ,TTC_CDSINT " - 20180621
	sQry  		+= " SELECT TTC_INCLUD,  TTC_DATA, TTC_CDSINT, TTB_DESSIN " 
	sQry  		+= " FROM " + RETSQLTAB("TTC") +" LEFT JOIN " + RETSQLTAB("TTB") + " ON TTB_CDSINT = TTC_CDSINT " 
	sQry		+= " WHERE TTC.D_E_L_E_T_ = '' AND TTB.D_E_L_E_T_ = '' "
	sQry  		+= " AND TTC_ORDEM =  '"+alltrim((cTmpAlias)->TJ_ORDEM ) +"' "
	sQry  		+= " AND TTC_CODBEM =  '"+alltrim((cTmpAlias)->TJ_CODBEM ) +"' "
	sQry  		+= " ORDER BY 1 "	

	//aRetTTC      := U_QRY2ARRAY( sQry )

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,sQry),cAliasTMP,.F.,.T.)

	Do While !(cAliasTMP)->(EOF())
		//Conout("Defeitos"
		If (cAliasTMP)->TTC_INCLUD $ 'R| '
			nx := 1
			//sJson += ',"defeitos possiveis":['
			sJson += ',"defeitos possiveis":'	

			If nx > 1 
				sJson +=','
			EndIf
			//sJson 	+='{'		
			sJson 	+='"'+alltrim((cAliasTMP)->TTC_CDSINT) + " - " + alltrim((cAliasTMP)->TTB_DESSIN) +'"'
			//sJson 	+='}'		

			nx++

			//sJson += ']'
			(cAliasTMP)->(DbSkip())
		EndIf
		If (cAliasTMP)->TTC_INCLUD == 'E'
			nx := 1
			//sJson += ',"defeitos encontrados":['
			sJson += ',"defeitos encontrados":'	

			If nx > 1 
				sJson +=','
			EndIf
			//sJson 	+='{'		
			sJson 	+='"'+alltrim((cAliasTMP)->TTC_CDSINT) + " - " + alltrim((cAliasTMP)->TTB_DESSIN) +'"'
			//sJson 	+='}'		

			nx++

			//sJson += ']'
			(cAliasTMP)->(DbSkip())
		EndIf		
	EndDo


	/*	//Inclui relação de insumos
	sQry        :=""
	sQry  		+= " SELECT TL_TIPOREG, TL_CODIGO, TL_QUANTID, TL_UNIDADE, TL_DTINICI, TL_HOINICI, TL_DTFIM, TL_HOFIM, TL_SEQRELA "
	sQry  		+= " FROM " + RETSQLNAME("STL") +" WHERE D_E_L_E_T_ = '' "
	sQry  		+= " AND TL_ORDEM =  '"+alltrim((cTmpAlias)->TJ_ORDEM ) +"' "
	sQry  		+= " AND TL_SEQRELA <> 0 " // desconsidera os previstos.

	aRetTL      := U_QRY2ARRAY( sQry )

	If Len(aRetTL) > 0

	sJson += ',"insumos":['

	For nx := 1 to len(aRetTL)

	If nx > 1 
	sJson +=','
	EndIf
	sJson 	+='{'		
	sJson 	+='"tipo": "'+Alltrim(aRetTL[nx][1]) +'",'   

	_cCodigo := Alltrim(aRetTL[nx][2])
	If aRetTL[nx][1] == 'P'
	_cDescCod := FBuscaCpo("SB1",1,xFilial("SB1")+_cCodigo,"B1_DESC")
	Elseif aRetTL[nx][1] = 'M'
	_cDescCod := FBuscaCpo("ST1",1,xFilial("ST1")+_cCodigo,"T1_NOME")
	Elseif aRetTL[nx][1] = 'T'
	_cDescCod := FBuscaCpo("SA2",1,xFilial("SB1")+_cCodigo,"A2_NOME")
	Endif

	sJson 	+='"codigo": "'+_cCodigo +'",'
	sJson 	+='"desc_codigo": "'+ _cDescCod +'",'        // pode ser um produto, um nome de funcionario, ou um fornecedor
	sJson 	+='"quantidade": "'+  cvaltochar(aRetTL[nx][3])  +'",'
	sJson 	+='"unidade": "'+  aRetTL[nx][4] +'",'
	sJson 	+='"dt_inicio": "'+  ForData(aRetTL[nx][5])  +'",'
	sJson 	+='"hr_inicio": "'+ aRetTL[nx][6] +'",'
	sJson 	+='"dt_fim": "'+  ForData(aRetTL[nx][7])  +'",'
	sJson 	+='"hr_fim": "'+ aRetTL[nx][8]  +'"'
	sJson 	+='}'		


	Next

	sJson += ']'
	Endif */


	//20170404 - busca relação de insumos da lista de peças solicitadas
	//Inclui relação de insumos
	sQry        :=""
	sQry  		+= " SELECT ZZN_ORDEM, ZZN_CODIGO, ZZN_DESC,  ZZN_QUANTI, ZZN_ALTERA"
	sQry  		+= " FROM " + RETSQLNAME("ZZN") +" WHERE D_E_L_E_T_ = '' "
	sQry  		+= " AND ZZN_ORDEM =  '"+alltrim((cTmpAlias)->TJ_ORDEM ) +"' "


	aRetZZN      := U_QRY2ARRAY( sQry )

	If Len(aRetZZN) > 0

		sJson += ',"insumos":['

		For nx := 1 to len(aRetZZN)

			If nx > 1 
				sJson +=','
			EndIf
			sJson 	+='{'		
			sJson 	+='"tipo": "'+"P"+'",'   

			_cCodigo := aRetZZN[nx][2]
			_cDescCod := aRetZZN[nx][3]
			_cUniMed    := FBuscaCpo("SB1",1,xFilial("SB1")+_cCodigo, "B1_UM")

			sJson 	+='"codigo": "'+Alltrim(_cCodigo) +'",'
			sJson 	+='"desc_codigo": "'+ Alltrim(_cDescCod) +'",'     
			sJson 	+='"quantidade": "'+  cvaltochar(aRetZZN[nx][4])  +'",'
			sJson 	+='"unidade": "'+ _cUniMed +'"'
			sJson 	+='}'		

		Next
		sJson += ']'
	Endif



	//Incluir alteraçãoes de status da OS
	sQry        :=""
	sQry  		+= " SELECT ZZM_DATA  , ZZM_HORA  , ZZM_STASSI, ZZM_QUEM "
	sQry  		+= " FROM " + RETSQLNAME("ZZM") +" WHERE D_E_L_E_T_ = '' "
	sQry  		+= " AND ZZM_ORDEM =  '"+alltrim((cTmpAlias)->TJ_ORDEM ) +"' "
	//sQry  		+= " AND ZZM_CODBEM =  '"+alltrim((cTmpAlias)->TJ_CODBEM ) +"' "

	aRetZZM      := U_QRY2ARRAY( sQry )
	//conout(sQry)
	If Len(aRetZZM) > 0
		//Conout("status")
		sJson += ',"alt_status":['

		For nx := 1 to len(aRetZZM)

			If nx > 1 
				sJson +=','
			EndIf
			sJson 	+='{'		
			sJson 	+='"data": "'+  ForData(aRetZZM[nx][1])  +'",'
			sJson 	+='"hora": "'+ aRetZZM[nx][2]  +'",'
			sJson 	+='"status": "'+ aRetZZM[nx][3]  +'",'
			sJson 	+='"quem": "'+ aRetZZM[nx][4]  +'"'
			sJson 	+='}'		


		Next

		sJson += ']'
	Endif


	sJson 	+='}'


Return sJson



Static Function ForData(_dData)


Return SUBSTR( DTOS(_dData), 1,4) +"-"+ SUBSTR( DTOS(_dData), 5,2) +"-"+ SUBSTR( DTOS(_dData), 7,8)


Static Function DataStr(_cData)


Return STOD(strtran(_cData,"-",""))


