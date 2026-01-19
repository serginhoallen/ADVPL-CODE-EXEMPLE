#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE 'TOPCONN.CH'
#INCLUDE 'TOTVS.CH'

/*/{Protheus.doc} FB115FAT
Fonte para inclusão de orçamento do CallCenter, através dos dados vindos da tela customizada, rotina ""
@type function
@author Rhyan Macedo
@since 21/08/2017
@version 1.0
@return nil, nulo
@example
(examples)
@see (links_or_references)
/*/
User Function FB115FAT (aParCab, aParIte)

	Local aCabec 		:= {}
	Local aItens 		:= {}
	Local aLinha 		:= {}
	Local nI 			:= 1
	// Local cTES 			:= ''
	Local cLocal 		:= ''
	Local cTipoCli := ""

	Private lMsErroAuto := .F.
	Private _cNum 		:= ''


	// fSendMail(MsgYesNo("Orçamento gerado com sucesso! Deseja enviar e-mail de confirmação para o cliente?"))
	// Return

	// {cCodCli, cLojaCli, cCodOper, cCodVen, cCodCond}
	_cNum := GetSXENum("SUA", "UA_NUM")
	
	//RegToMemory( "SUA", .T., .F., .F. )

	cTipoCli := AllTrim( Posicione( 'SA1', 1, xFilial('SA1') + aParCab[1] + aParCab[2], 'A1_TIPO' ) )

	AADD(aCabec, {"UA_FILIAL"	, xFilial("SUA"), Nil})
	AADD(aCabec, {"UA_NUM"		, _cNum			, Nil})
	AADD(aCabec, {"UA_CLIENTE" 	, aParCab[1]	, Nil})
	AADD(aCabec, {"UA_LOJA"     , aParCab[2]	, Nil})
	AADD(aCabec, {"UA_OPERADO" 	, aParCab[3]	, Nil})	// Código do operador
	AADD(aCabec, {"UA_OPER"     , '2'			, Nil}) // 1-Faturamento ou 2-Orcamento ou 3-Atendimento
	AADD(aCabec, {"UA_TMK"     	, '1'			, Nil}) // 1-Ativo ou 2-Receptivo
	AADD(aCabec, {"UA_PROSPEC" ,  .F.           , Nil})
	AADD(aCabec, {"UA_CONDPG"  	, aParCab[5]	, Nil})  
	AADD(aCabec, {"UA_EMISSAO"	, dDataBase		, Nil})	
	AADD(aCabec, {"UA_VEND"  	, aParCab[4]	, Nil}) 
	AADD(aCabec, {"UA_ORCRAP"  	, .T.			, Nil})
	AADD(aCabec, {"UA_OBS"  	, aParCab[6]	, Nil})
	AADD(aCabec, {"UA_NATUREZ"  ,SA1->A1_NATUREZ, Nil})	
	AADD(aCabec, {"UA_MAVISO"  	, ""			, Nil})

	aCabec := FWVetByDic(aCabec,'SUA')

	For nI := 1 To Len(aParIte)
		aLinha 	:= {}
		
		
		nSocial 	:= U_FB904TMK( "M460FIM", "2", 1, aParIte[nI][1], Round( aParIte[nI][3], TamSX3( "UB_VRUNIT" )[2] ), aParIte[nI][2], aParIte[nI][6], MsDate(), aParCab[1], aParCab[2] )
		nSocial2 	:= U_FB904TMK( "M460FIM", "3", 1, aParIte[nI][1], Round( aParIte[nI][3], TamSX3( "UB_VRUNIT" )[2] ), aParIte[nI][2], aParIte[nI][6], MsDate(), aParCab[1], aParCab[2] )
		

		AADD(aLinha,{"UB_FILIAL"    , xFilial("SUB"), Nil})
		AADD(aLinha,{"UB_ITEM"      , StrZero(nI, 2), Nil})
		AADD(aLinha,{"UB_PRODUTO"	, aParIte[nI][1], Nil})
		AADD(aLinha,{"UB_QUANT"     , aParIte[nI][2], ".T."})
		AADD(aLinha,{"UB_MQTDF"		, aParIte[nI][2], ".T."})
		AADD(aLinha,{"UB_VLRITEM"   , Round( aParIte[nI][2] *  aParIte[nI][3], TamSX3( "UB_VLRITEM" )[2] ) , ".T."})
		AADD(aLinha,{"UB_VRUNIT" 	, Round( aParIte[nI][3], TamSX3( "UB_VRUNIT" )[2] ), ".T."})
		//AADD(aLinha,{"UB_VLRITEM"	, Round( aParIte[nI][4], TamSX3( "UB_VLRITEM" )[2] ), Nil})
		AADD(aLinha,{"UB_MPLUCRO"	, aParIte[nI][9], Nil})
		AADD(aLinha,{"UB_OPER"    	, aParIte[nI][5], Nil})
		AADD(aLinha,{"UB_TES"    	, aParIte[nI][6], Nil})
		AADD(aLinha,{"UB_PROMO"    	, aParIte[nI][7], Nil})
		AADD(aLinha,{"UB_LOTE"    	, aParIte[nI][8], Nil})
		
		AADD(aLinha,{"UB_MPERCS"    , nSocial , ".T."})
		AADD(aLinha,{"UB_MPERCS2"   , nSocial2, ".T."})
		 
		
		//alert(nSocial )
		//alert(nSocial2)

		//aLinha := aClone( FWVetByDic(aLinha, 'SUB', .T., 1 ) )

		AADD(aItens,aLinha)
	Next nI

	aItens := aClone( FWVetByDic(aItens, 'SUB', .T., 1 ) )
	
	//lTk271Auto  := .T.	
	lMsErroAuto := .F.
	lMsHelpAuto := .T.	

 	aCols := aClone(aItens) 
 	n := Len(aCols) 

	TMKA271(aCabec /*Cabeçalho*/, aItens /*Itens*/, 3 /*Inclusão*/, '2' /*Televendas*/)
	//MSExecAuto({ |w, x, y, z| TMKA271( w, x, y, z ) }, aCabec /*Cabeçalho*/, aItens /*Itens*/, 3 /*Inclusão*/, "2" /*tipo*/)
	

	lTk271Auto := .F.

	fSendMail(.T., aParCab, aParIte)// mudei o momento de envio do email, pois o Protheus esta considerando erro o aviso do bloqueio por regras

	If !lMsErroAuto
	
		ConfirmSX8()
		//fSendMail(MsgYesNo("Orçamento " + AllTrim(_cNum) + " gerado com sucesso! Deseja enviar e-mail de confirmação para o cliente?"), aParCab, aParIte)
		MsgInfo("Orçamento " + AllTrim(_cNum) + " gerado com sucesso!")
		//fSendMail(.T., aParCab, aParIte)
		//segundo o cliente Medlive, o e-mail por hora não deverá ir para o cliente, mas sim somente para os vendedores.
		Return .T.
		
	Else
	
		RollBackSX8()
		MsgInfo('Erro ao incluir atendimento!')
		MostraErro()
		DisarmTransaction()
		
		Return .F.
		
	EndIf

Return

/*/{Protheus.doc} FB115FAT
Envia workflow informando a inclusao do atendimento do CallCenter
@type function
@author Rhyan Macedo
@since 21/08/2017
@version 1.0
@return nil, nulo
@example
(examples)
@see (links_or_references)
/*/
Static Function fSendMail(lCliente, aParCab, aParIte)
	Local lEnvia 		:= .F.
	Local oProcess 		:= Nil
	Local cID 			:= ''
	Local nI 			:= 1
	Local cQuery 		:= ''
	Local cTotalOrc 	:= 0
	Local cEmailVend	:= ''
	Local cEmailCli 	:= ''
	Local cObs 			:= ""
	
	SUA->(dbSetOrder(1))
	If SUA->(MsSeek(xFilial('SUA') + PadR(_cNum, TamSX3('UA_NUM')[1])))
	
		lMsErroAuto := .F.
	
		cObs := AllTrim( MSMM( SUA->UA_CODOBS, 43 ) )
	
		oProcess := TWFProcess():New( "FB115FAT", "E-mail - Atendimento CallCenter Gerado")
		oProcess:NewTask("AtendimentoCallCenter", "\workflow\FB115FAT.htm")
		oProcess:cSubject := "Gerado Atendimento do CallCenter"

		oHTML := oProcess:oHTML

		oHtml:ValByName("cnomeEmp"	, 'Medlive')
		oHtml:ValByName("cNum"		, AllTrim(SUA->UA_NUM))
		oHtml:ValByName("cCli"		, AllTrim(Posicione('SA1', 1, xFilial('SA1') + SUA->UA_CLIENTE + SUA->UA_LOJA 	, 'A1_NOME')))
		oHtml:ValByName("cCond"		, AllTrim(Posicione('SE4', 1, xFilial('SE4') + SUA->UA_CONDPG					, 'E4_DESCRI')))
		oHtml:ValByName("cVend1"	, AllTrim(Posicione('SA3', 1, xFilial('SA3') + SUA->UA_VEND 					, 'A3_NOME')))
		oHtml:ValByName("cTransp"	, AllTrim(Posicione('SA4', 1, xFilial('SA4') + SUA->UA_TRANSP 					, 'A4_NOME')))
		oHtml:ValByName("cFrete"	, AllTrim(Transform(SUA->UA_FRETE, "@E 99,999,999.99")))
		oHtml:ValByName("cObs"		, AllTrim(cObs))

		cQuery := " SELECT SUB.UB_ITEM AS ITEM, SUB.UB_PRODUTO AS PROD, SUB.UB_QUANT AS QTDV, "
		cQuery += " SUB.UB_UM AS UM, SUB.UB_VRUNIT AS VLUND, SUB.UB_VLRITEM AS VALOR "
		cQuery += " FROM "  + RetSQLName('SUB') + " SUB"
		cQuery += " WHERE " + RetSQLCond('SUB')
		cQuery += " AND SUB.UB_NUM =  '" + AllTrim(SUB->UB_NUM) + "'"
		cQuery += " ORDER BY SUB.UB_ITEM "

		MemoWrite('C:\Temp\FB115FAT.txt', cQuery)

		IIf (Select("TRN") <> 0, TRN->(dbCloseArea()), )
		TCQuery (cQuery) new alias TRN

		While !TRN->(EoF())
			AADD( (oHtml:ValByName( "t1.1" )), AllTrim(TRN->ITEM)) 	// Item
			AADD( (oHtml:ValByName( "t1.2" )), AllTrim(TRN->PROD)) 	// Produto
			AADD( (oHtml:ValByName( "t1.3" )), AllTrim(Posicione('SB1', 1, xFilial('SB1') + TRN->PROD, 'B1_DESC'))) // Desc. Produto
			AADD( (oHtml:ValByName( "t1.4" )), AllTrim(cValToChar(TRN->QTDV))) 	// Quantidade
			AADD( (oHtml:ValByName( "t1.5" )), AllTrim(TRN->UM )) 	// Unidade
			AADD( (oHtml:ValByName( "t1.6" )), AllTrim(Transform(TRN->VLUND, "@E 99,999,999.99"))) // Valor Und.
			AADD( (oHtml:ValByName( "t1.7" )), AllTrim(Transform(TRN->VALOR, "@E 99,999,999.99"))) // Total

			cTotalOrc += TRN->VALOR

			TRN->(dbSkip())
		End

		oHtml:ValByName("cTot", 'R$ ' + AllTrim(Transform(cTotalOrc, "@E 99,999,999.99"))) // Seta o valor total aqui pois precisa fazer a soma do valor dos itens antes

		lEnvia := .T.

		// Descomentar para a versão final - Rhyan Macedo
		// Tratativas para selecionar os destinatários do e-mail de workflow
		// If lCliente
		// 	cEmailCli := AllTrim(Posicione('SA1', 1, xFilial('SA1') + SUA->UA_CLIENTE + SUA->UA_LOJA, 'A1_EMAIL' ))
		// EndIf

		// cEmailVend := AllTrim(Posicione('SA3', 1, xFilial('SA3') + SUA->UA_VEND, 'A3_EMAIL')) + ';'

		 oProcess:cTo := AllTrim(Posicione('SA3', 1, xFilial('SA3') + SUA->UA_VEND, 'A3_EMAIL')) + ';'
		 //oProcess:cTo += IIf(Empty(cEmailCli ), '', cEmailCli  + ';')
		 //oProcess:cTo += IIf(Empty(cEmailVend), '', cEmailVend + ';')

		//oProcess:cTo := 'everson.almeida@totvs.com.br;everson.dacostaalmeida@gmail.com;'
		//

		If lEnvia
			cID := oProcess:Start()
			oProcess:Free()
			oProcess:Finish()
		EndIf
	Else
		MsgInfo('Dados do orçamento não encontrados, o e-mail não será enviado!')
	EndIf
Return