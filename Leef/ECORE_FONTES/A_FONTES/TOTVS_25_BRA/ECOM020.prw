#Include "Totvs.ch"

// Array com as cotacoes
#Define DTCOTACAO	1
#Define MOEDA		2
#Define COMPRA		3
#Define VENDA		4
#Define SIGLABC  	5

// -----------------------------------------------------------------------------
// || Programa  | ECOM020   | Autor | Leandro Marquardt    | Data |26/08/2016 ||
// ||-------------------------------------------------------------------------||
// || Descricao | Programa que baixa o arquivo CSV do Banco Central e grava   ||
// ||           | as cotacoes das moedas na tabela SM2.                       ||
// ||-------------------------------------------------------------------------||
// || Sintaxe   | u_ECOM020()                                                 ||
// ||-------------------------------------------------------------------------||
// || Parametros|                                                             ||
// ||-------------------------------------------------------------------------||
// || Retorno   | Nenhum                                                      ||
// ||-------------------------------------------------------------------------||
// ||  Uso      | Especifico E-CORE                                           ||
// ||-------------------------------------------------------------------------||
// ||                           ULTIMAS ALTERACOES                            ||
// ||-------------------------------------------------------------------------||
// || Programador |  Data  | Motivo da Alteracao                              ||
// ||-------------------------------------------------------------------------||
// ||             |        |                                                  ||
// -----------------------------------------------------------------------------

User Function ECOM020( aParam )

	Local lAuto		:= ( ValType(aParam) = "A" )
	Local cCadastro	:= "Atualizaização das das moedas"
	Local cDescRot	:= ""
	Local aInfCust	:= {}
	Local bProcess	:= {||}
	Local oProcess  

	Private lBaixou	:= .F.

	If lAuto// chamada via schedule
		Conout('aParam__ 1-' + aParam[1] + '  2-'+ aParam[2])
		RpcClearEnv()
		RPCSETTYPE(3) // para não consumir licenças
		If RpcSetEnv( aParam[1],aParam[2],,,"FAT","ECOM020",{"SM2","SX5"},,,,)
			BatchProcess( cCadastro, cCadastro, "ECOM020", { || M020Exec( Nil, lAuto ) }, { || .F. }  )
		EndIf
		RpcClearEnv()
	Else
		aAdd( aInfCust, { "Cancelar", { |oPanelCenter| oPanelCenter:oWnd:End() }, "CANCEL" })
		bProcess := {|oProcess| M020Exec( oProcess, lAuto ) }
		cDescRot := " Este programa tem o objetivo, atualizar as moedas na tabela SM2."
		oProcess := tNewProcess():New("ECOM020",cCadastro,bProcess,cDescRot,,aInfCust, .T.,5, "", .T. )
	EndIf
return


// -----------------------------------------------------------------------------
// || Funcao    | M020EXEC  | Autor | Leandro Marquardt    | Data |26/08/2016 ||
// ||-------------------------------------------------------------------------||
// || Descricao | Processa a rotina de gravacao.                              ||
// ||-------------------------------------------------------------------------||
// || Parametros| oExp01 - Propriedades do objeto tNewProcess                 ||
// ||           | lExp01 - Se esta sendo executado via schedule ou manual     ||
// ||-------------------------------------------------------------------------||
// || Retorno   |                                                             ||
// -----------------------------------------------------------------------------
Static Function M020Exec( oProcess, lAuto )
	Local cMoeda2	:= AllTrim( Posicione( "SX5",1,xFilial("SX5") + "Z2" + "MOEDA2" , "X5_DESCRI" ) )
	//Local cMoeda3	:= AllTrim( Posicione( "SX5",1,xFilial("SX5") + "Z2" + "MOEDA3" , "X5_DESCRI" ) )
	//Local cMoeda4	:= AllTrim( Posicione( "SX5",1,xFilial("SX5") + "Z2" + "MOEDA4" , "X5_DESCRI" ) )
	//Local cMoeda5	:= AllTrim( Posicione( "SX5",1,xFilial("SX5") + "Z2" + "MOEDA5" , "X5_DESCRI" ) )
	Local cMsg		:= ""
	Local lGrava	:= .F.
	Local lOk		:= .F.
	Local aCotacao	:= {} // M020CSV( oProcess, lAuto ) // array com as cotacoes do Banco Central
	Local nM2		:= 0
	Local nM3		:= 0
	Local nM4		:= 0
	Local nM5		:= 0
	Local dDataAtu
	Local dDataCot
	Local nDias	:= 0
	Local nI		:= 0
	Default oProcess := Nil
	aCotacao	:= M020CSV( oProcess, lAuto )
	nM2		:= aScan( aCotacao,{|x| x[2] = cMoeda2 })
	//nM3		:= aScan( aCotacao,{|x| x[2] = cMoeda3 })
	//nM4		:= aScan( aCotacao,{|x| x[2] = cMoeda4 })
	//nM5		:= aScan( aCotacao,{|x| x[2] = cMoeda5 })
	If !lAuto
		oProcess:SaveLog("Atualizando taxas das moedas.")
		oProcess:SetRegua1( 0 )
		oProcess:IncRegua1("Processando...")
	Else
		Conout("ECOM020 - Atualizando taxas das moedas." )
	EndIf

	If Len( aCotacao ) > 0
		lOk := .T.
		dDataCot	:= aCotacao[1,DTCOTACAO]
		dDataAtu := DaySum(dDataCot, 1) //Data do dia posterior
		nDias := ( Val(DtoS(DataValida(dDataAtu,.T.))) - Val(DtoS(dDataCot)) )
		For nI := 1 to nDias //Quantidade de dias a serem atualizados
			dbSelectArea("SM2")
			dbSetOrder(1)
			lGrava := !dbSeek( dDataAtu )
			if !(cEmpAnt == '03')  // Assis em 19/03/24 - 10:15 - tratamento para Dolar na MX
				Reclock("SM2",lGrava)
				SM2->M2_DATA	:= dDataAtu
				If cEmpAnt $ '01|05'
					SM2->M2_MOEDA2	:= Val( StrTran( aCotacao[nM2,COMPRA ],",","." ) )
				elseif cEmpAnt == '02'  //
					SM2->M2_MOEDA2	:= 1 / Val( StrTran( aCotacao[nM2,COMPRA ],",","." ) )
				Endif
				SM2->M2_ATUALIZ:=DTOC(dDataBase)+" "+Time()
				MsUnlock()
				dbSelectArea("CTP")
				dbSetorder(1)
				IF dbSeek(xFilial("CTP")+dtos(dDataAtu)+"02")
					RECLOCK("CTP",.F.)
					If cEmpAnt $ '01|05'
						CTP->CTP_TAXA:= Val( StrTran( aCotacao[nM2,COMPRA ],",","." ) )
						Conout("#LEEF Atualizando CTP  CTP_TAXA - Empresa " + cEmpAnt + " - Dia " + dtoc(dDataAtu)  + ' ' + aCotacao[nM2,SIGLABC] + " - R$ " + transform(Val( StrTran( aCotacao[nM2,COMPRA ],",","." ) ) ,"@E 99,999.9999"   ))
					elseif cEmpAnt == '02'
						CTP->CTP_TAXA:= 1 / Val( StrTran( aCotacao[nM2,COMPRA ],",","." ) )
						Conout("#LEEF Atualizando CTP  CTP_TAXA - Empresa " + cEmpAnt + " - Dia " + dtoc(dDataAtu)  + ' ' + aCotacao[nM2,SIGLABC] + " - R$ " + transform(Val( StrTran( aCotacao[nM2,COMPRA ],",","." ) ) ,"@E 99,999.9999"   ))
					Endif
					MsUnlock()
				Endif
			endif
			// BMX empresa 03 - MEX
			if cEmpAnt == '03'
				aRetBmx:=U_BMXGET()
				dDatMX:=dDataBase
				dDtGrMX:=dDataBase+1
				if aRetBmx[2] == 0.00
					dDatMX:=dDtGrMX
					n_VEzDow:=0
					Do while .T. .and. n_VEzDow<=20
						n_VEzDow++
						dDatMX:=dDatMX-1
						dbSelectArea("SM2")
						dbSetOrder(1)
						if dbSeek(dDatMX)
							if SM2->M2_MOEDA3>0.00
								aRetBmx[2] =SM2->M2_MOEDA3
								dDtGrMX := dDatMX +1
								exit
							endif
						endif
					enddo
				endif
				dbSelectArea("SM2")
				dbSetOrder(1)
				lGrava := !dbSeek( dDtGrMX )
				Reclock("SM2",lGrava)
				if lGrava
					SM2->M2_DATA	:= dDtGrMX
					SM2->M2_ATUALIZ:=DTOC(dDataBase)+" "+Time()+"BMX"
				endif
				SM2->M2_MOEDA3 := aRetBmx[2]
				MsUnlock()
				dbSelectArea("CTP")
				dbSetorder(1)
				IF dbSeek(xFilial("CTP")+dtos(dDataAtu)+"03")
					RECLOCK("CTP",.F.)
					CTP->CTP_TAXA:= 1 / Val( StrTran( aCotacao[nM2,COMPRA ],",","." ) )
					MsUnlock()
				Endif
			endif
			dDataAtu := DaySum(dDataAtu, 1)
		Next nI
	Else
		cMsg := "Nao foi possivel executar a rotina."
		If !lAuto
			oProcess:SaveLog( cMsg )
		EndIf

	EndIf
	If lOk
		cMsg := "Taxas das moedas atualizadas."
		If !lAuto
			oProcess:SaveLog( cMsg )
		EndIf
	EndIf
	If !lAuto
		Aviso( "ECOM020",cMsg,{"OK"} )
	Else
		Conout("ECOM020 - Atualizacao das moedas - " + DtoC( Date() ) + " | " + Time() )
		Conout("ECOM020 - " + cMsg )
	EndIf

Return

// TESTE ASSIS 
// User Function tstCGet()
//  Local dData		:= DataValida(dDataBase,.F.) // valida se e' dia util
//  Local cData		:= DToS(dData) + ".csv"
//  Local cURL         := "https://www4.bcb.gov.br/Download/fechamento/"
//  Local nTimeOut     := 180
//  Local aHeaderStr   :={}
//  Local cHeadRet     :=''
//  Local cPostRet :=''
//  Alert("cData =  " + cData) 
// 	If dData = dDataBase
// 		If Time() >= CValToChar(13)
// 		  	cData := DToS(dDataBase) + ".csv"						// data atual
// 		Else
// 			  cData := DToS(DataValida(dDataBase -1,.F.)) + ".csv"	// data anterior
// 		EndIf
// 	EndIf
// cTexto := httpGet("https://www4.bcb.gov.br/Download/fechamento/"+ cData) //, "",1200, aHeadStr, @cHeaderGet )
// cPostRet := HttpGet(cURL+cData, "", nTimeOut, aHeaderStr, @cHeadRet)
// Alert(cTexto)   
// Alert(cPostRet)
// return




// -----------------------------------------------------------------------------
// || Funcao    | M020CSV   | Autor | Leandro Marquardt    | Data |26/08/2016 ||
// ||-------------------------------------------------------------------------||
// || Descricao | Faz a importacao do csv do Banco Central com a cotacao      ||
// ||           | atualizada das moedas.                                      ||
// ||-------------------------------------------------------------------------||
// || Parametros| oExp01 - Propriedades do objeto tNewProcess                 ||
// ||           | lExp01 - Se esta sendo executado via schedule ou manual     ||
// ||-------------------------------------------------------------------------||
// || Retorno   |                                                             ||
// -----------------------------------------------------------------------------
Static Function M020CSV( oProcess, lAuto )

	Local dData		:= DataValida(dDataBase,.F.) // valida se e' dia util
	Local cArqImpor	:= "\moedas\moedasbcb.csv"
	Local cTexto  	:= ""
	Local cData		:= DToS(dData) + ".csv"
	local cCsvData	:= "\moedas\"+cData
	Local aCotacao	:= {}
	Local nArquivo	:= 0 	// cria o arquivo na pasta system
	Local lOk		:= .F.
	//Local aHeadStr := {}
	//Local cHeaderGet
	Local nTimeOut     := 3600
	Local aHeaderStr   :={}
	Local cHeadRet     :=''
	Local cURL         := "https://www4.bcb.gov.br/Download/fechamento/"
	                       //https://www4.bcb.gov.br/Download/fechamento/20240415.csv
	Default oProcess		:= Nil

	// O Banco Central faz o fechamento da cotacao as 13h.
	// Caso o programa seja executado antes das 13h,
	// o csv sera do dia anterior ï¿½ data base


	If dData = dDataBase
		If Time() >= CValToChar(13)
			cData := DToS(dDataBase) + ".csv"						// data atual
		Else
			cData := DToS(DataValida(dDataBase -1,.F.)) + ".csv"	// data anterior
		EndIf
	EndIf
	lBaixou:=file('\moedas\'+cData)
	If !lBaixou // verifica se arquivo CSV ja foi baixado
		If !lAuto
			oProcess:SaveLog("Baixando arquivo CSV do Banco Central.")
		Else
			Conout("ECOM020 - Baixando arquivo CSV do Banco Central." )
		EndIf
		cTexto := HttpGet(cURL+cData, "", nTimeOut, aHeaderStr, @cHeadRet)
		if valtype(cTexto) = 'U'
			conout('Retorno invalido da ctexto da URL ')
		endif
		lBaixou := .T.
		// ## Incluido por Assis em 13/03/*24
		nArquivo	:= FCreate( cCsvData )
		FWrite( nArquivo, cTexto)	// escreve no arquivo ja aberto
		FClose( nArquivo )			// fecha o arquivo
		// 	nArquivo	:= FCreate( cArqImpor )
		// 	FClose( nArquivo )			// fecha o arquivo
		nArquivo	:= FCreate( cArqImpor )
		FWrite( nArquivo, cTexto)	// escreve no arquivo ja aberto
		FClose( nArquivo )			// fecha o arquivo
		// ## Fim 130324
	endif				// confirma que ja baixou
	lOk:=.F.
	//	If ( At( "<!",cTexto ) > 0 ) // verifica se existe o arquivo csv // Ertira por assis em 13/03/24
	lBaixou := (File(cCsvData))
	if lBaixou
		aCotacao:=FillCot(cCsvData,lAuto,iif( !lAuto,oProcess,NIL),@lOk)
	Else
		If !lAuto
			oProcess:SaveLog("Arquivo " + cData + " nao encontrado no Banco Central.")
		Else
			Conout("ECOM020 - Arquivo " + cData + " nao encontrado no Banco Central." )
		EndIf
	endif
	If lOk .And. lBaixou
		If !lAuto
			oProcess:SaveLog("Download do arquivo concluído com sucesso.")
		Else
			Conout("ECOM020 - Download do arquivo concluído com sucesso.")
		EndIf
	else
		Conout("download com problema" )
		If !lAuto
			oProcess:SaveLog("Download do arquivo com Problemas.")
		endif
	EndIf
Return( aCotacao )


static function FillCot(cCsvData,lAuto,oProcess,lOk)
	Local  	aCotacao := {}
	Local	cLinha	:= ''
	Local	aLinha  := {}
	local 	nHdl	:= 0
	Default oProcess := Nil
	nHdl := FOpen( cCsvData )	// abre o arquivo que foi gravado anteriormente
	If	nHdl <> -1 // se nao houve erro ao abrir o arquivo
		FT_FUse( cCsvData )	// abre o arquivo
		FT_FGoTop()         	// posiciona na primeira linha do arquivo
		While !FT_FEoF() // fim do arquivo
			lOk		:= .T.
			cLinha	:= FT_FReadLn()
			Conout("Linha 318 - ECOM020 cLinha->"+ cLinha)
			aLinha  := Separa( cLinha,";",.T. )
			if len(aLinha) >= 6
				aAdd( aCotacao,{;
					CToD( aLinha[1] ),;	// data da cotacao
				aLinha[2],;		// codigo da moeda
				aLinha[5],;		// taxa de compra
				aLinha[6],;     // taxa de venda
				aLinha[4] ;     // Sigla Moeda
				} )
			endif
			FT_FSkip()
		EndDo
	Else
		If !lAuto
			oProcess:SaveLog("Erro ao abrir o arquivo: " + Str( FError(),4 ))
		Else
			Conout("ECOM020 - Erro ao abrir o arquivo: " + Str( FError(),4 ) )
		EndIf
	EndIf
	FClose( nHdl )			// fecha o arquivo
return(aCotacao)



// Leef - Assis Criação daAPI com o BMX (20/03/21 - 15:02 - 16:58 )
User Function BMXGET()  // Função que que faz uso da API  do Banco central do Mexico  para buscar o valor do dolar..
	Local lRet:=.F.
	Local aTax :=0.00
	Local cResponse := ''
	Local cUrl :="https://www.banxico.org.mx/SieAPIRest/service/v1/series/SF43718/datos/"
	Local aHeadStr   := {}
	Local cToken := "fed05b4bfe3943fbde2cecec4df500eb39fa85893b692b7d838ecff97e190869"
	Local cHeaderRet := ''
	Local dData := DataValida(dDataBase,.F.)
	Local cData := DToS(dData)
	cData := transform(cData,"@R 9999-99-99")	// 2021-03-19/2021-03-19
	AADD(aHeadStr,'Content-Type: application/json')
	AADD(aHeadStr,'bmx-token: ' + cToken)
	AADD(aHeadStr,'token: ' + cToken)
	cResponse := HTTPQuote(cUrl + cData+ '/' + cData, 'GET','','',120,aHeadStr,@cHeaderRet)
	aTrHeader := U_TrataHD(cHeaderRet,.F.)
	if !(aTrHeader[1][1]) // .and. left(aTrHeader[1,2],3) = '401'
	else
		nCodRet:=val(left(aTrHeader[1,2],3))
		if nCodRet == 200 .or. nCodRet == 201 .or.  nCodRet == 204
			lRet := .T.
		endif
	endif
	if lRet
		aTax:=TrBMX(cResponse)
	else
		Return({dtoc('  /  /  '),0})
	endif
Return(aTax)

static Function TrBMX(cJsonTxt)
	local ret
	Local dData  := .F.
	Local nDolar := 0.00
	Local oJson  := NIL
	Default cJsonTxt := '{"bmx": {"series": '+;
		'[ {"idSerie": "SF43718","titulo": "Tipo de cambio Pesos por dólar E.U.A. Tipo de cambio para solventar obligaciones denominadas en moneda extranjera Fecha de determinación (FIX)","datos": ['+;
		'{"fecha": "19/03/2021","dato": "20.4823"} ] } ] } }'
	// memowrit("C:\temp\bmx.txt",cJsonTxt)
	oJson := JsonObject():new()
	ret := oJson:fromJson(cJsonTxt)
	if ValType(ret) == "U"
		Conout("TrBMX - Json  populado com sucesso")
		if valtype(oJson['bmx']['series'][1]['datos']) <> "U"
			dData:=ctod(oJson['bmx']['series'][1]['datos'][1]['fecha'])
			nDolar:=val(oJson['bmx']['series'][1]['datos'][1]['dato'])
		endif
	else
		Conout("TrBMX - Falha ao popular JsonObject. Erro: " + ret)
	endif
	FreeObj(oJson)
return({dData,nDolar})

// TRatar o Json que retorna do BMX
/*
"bmx": {
        "series": [
            {
                "idSerie": "SF43718",
                "titulo": "Tipo de cambio                                          Pesos por dólar E.U.A. Tipo de cambio para solventar obligaciones denominadas en moneda extranjera Fecha de determinación (FIX)",
                "datos": [
                    {
                        "fecha": "19/03/2021",
                        "dato": "20.4823"
                    }
                ]
            }
        ]
    }
}
*/


User Function TrataHD(cHeaderRet,lShwMsg)
	Local aHeadOk:={}
	Local lRet
	Default lShwMsg := .F.
	aHeadOk:=U_CKHead(cHeaderRet)
	if  Len(aHeadOk)>0
		lRet:=aHeadOk[1,1]
		if !(lRet) .and. lShwMsg
			MsgBox("Falha na Requsiição de WebService." + aHeadOk[1,2]+' '+ aHeadOk[1,3] , "LEEF API", "ALERT")
		endif
	endif
	if len(aHeadOk) == 0
		aadd(aHeadOk,{.F.,'999 - Não Identificado',''})
	endif
return(aHeadOk)


User Function CKHead(cHeadRet) // Função para Checar o Header de Retorno da API.
	Local nLines := 0
	Local aRetHead := {}
	Local nx
	Local cRetHead
	Local aCdRtHead:={}
	aadd(aCdRtHead,{'200','OK','A chamada foi bem sucedida.',.T.})
	aadd(aCdRtHead,{'201','OK','Criado, Bem sucedido.',.T.})
	aadd(aCdRtHead,{'204','OK','A chamada foi bem sucedida.',.T.})
	aadd(aCdRtHead,{'400','Bad Request','A requisição é inválida, em geral conteúdo mal formado.',.F.})
	aadd(aCdRtHead,{'401','Unauthorized','O usuário e senha ou token de acesso são inválidos. Leia mais.',.F.})
	aadd(aCdRtHead,{'403','Forbidden','O acesso à API está bloqueado ou o usuário está bloqueado.',.F.})
	aadd(aCdRtHead,{'404','Not Found','O endereço acessado não existe.',.F.})
	aadd(aCdRtHead,{'422','Unprocessable Entity','A requisição é válida, mas os dados passados não são válidos.',.F.})
	aadd(aCdRtHead,{'429','Too Many Requests','O usuário atingiu o limite de requisições.',.F.})
	aadd(aCdRtHead,{'500','Internal Server Error','Houve um erro interno do servidor ao processar a requisição. Consulte o status dos servidores.',.F.})
	if len(alltrim(cHeadRet))>0
		nLines := MLCount( cHeadRet )
		cRetHead := MemoLine( cHeadRet, , 1 )
		For nX := 1 To Len(aCdRtHead)
			if aCdRtHead[nx,1] $ cRetHead
				aadd(aRetHead,{aCdRtHead[nx,4],aCdRtHead[nx,1]+' '+aCdRtHead[nx,2],aCdRtHead[nx,3]})
//                           .T.               200               OK               MSg   
			endif
		Next nX
		if len(aRetHead)>1
			Alert("ERRO - Leu mais de um Codigo de Retorno HTTP")
		endif
	else
		aadd(aRetHead,{.F.,'999-Erro nao Identificado',''})
	endif
Return(aRetHead)

