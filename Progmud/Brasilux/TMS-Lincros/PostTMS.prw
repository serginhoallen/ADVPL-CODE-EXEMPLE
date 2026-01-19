
// ------------------------------------------------------------------------------                                                                    
// Desenvolvido por: Sérgio Ortória Simões                                       |                             
// Data: 05/02/2025                                                              |      
// Empresa: Progmud                                                              |                     
// Descrição: Post para o TMS e criação da Pré-Nota.                             |                                                                   
// ------------------------------------------------------------------------------

//Bibliotecas
#INCLUDE "totvs.ch"
#INCLUDE "restful.ch"
#include "protheus.ch"

User Function POSTTMS(cC5Fil,cC5Ped,lContinua)
	Local cJson      := ""
	Local cUrl       := "https://deployment-tms.lincros.com/api" As Character
	Local cUri       := "/prenota/criarSync" As Character
	Local cPass      := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local nC6Pallet  := 0 As Number
	Local nC6Quant   := 0 As Number
	Local nX         := 0 As Number
	Local aAreaC5    := {}
	Local aAreaA1    := {}
	Local aAreaA4    := {}
	Local aC6Prod    := {}
	Local aB1Prod    := {}
	Local cQuery :=  ""
	Local cAliasNew :=  GetNextAlias()
	Local cAuth   := " Bearer " + cPass
	Local cRes    := '' As Character
	Local cToken  := "" As Character
	Local cC6FIL   := "" As Character
	Local cC6PROD  := "" As Character
	Local nC6QTDV  := 0 As Number
	Local cAno  := "" As Character
	Local cMes  := "" As Character
	Local cDia  := date() As Character
	Local bRoteiro  := .T.
	Local aHeader := {}
	local aRetirar1 := {"a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z", " ", ",", ";",".","'","*","&","¨","!","?","-","+","/","|","@","#"}
	local aRetirar2 := {",", ";", ".", "0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}

	Private oRest   := FWRest():New(cUrl) As Object
	Private oJson   := JsonObject():New() As Object

	cAno := alltrim(str(year(cDia)))
	cMes := alltrim(Month2Str(cDia))
	cDia := alltrim(str(day(cDia)))
	cDayJSON := cAno + "-" + cMes + "-" + cDia +" "+ time()

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	DbSelectArea("SC5")
	DbSetOrder(1)
	if SC5->(DbSeek(alltrim(cC5Fil)+cC5Ped))
		if SC5->C5_ENVTMS == 'N'
			//===========================
			//Cabeçalho do Pedido       |
			//===========================

			aAreaC5   := SC5->(GetArea())
			cC5Serie  := SC5->C5_SERIE
			cC5OBS    := SC5->C5_X_OBSFA
			nC5PBrut  := SC5->C5_PBRUTO
			nC5Pesol  := SC5->C5_PESOL
			nC5Volum  := SC5->C5_VOLUME1
			nC5CUBAG  := SC5->C5_VOLUME2
			cCliente  := SC5->C5_CLIENTE
			cTransp   := SC5->C5_TRANSP
			nFrete    := SC5->C5_FRETE
			nVlrtotal := SC5->C5_VLRDUP
			dEmissao  := SC5->C5_EMISSAO

			if C5_TPFRETE $ "R"
				cTipFret := "0"
			endif

			if C5_TPFRETE $ "D"
				cTipFret := "1"
			endif

			if C5_TPFRETE $ "T"
				cTipFret := "2"
			endif
			if C5_TPFRETE $ "C"
				cTipFret := "3"
			endif

			if C5_TPFRETE $ "F"
				cTipFret := "4"
			endif

			if C5_TPFRETE $ "S"
				cTipFret := "9"
			endif

			//===========================
			//itens do Pedido           |
			//===========================

			cQuery += " SELECT C6_PRODUTO, C6_DESCRI, C6_QTDVEN, C6_VALOR, C6_PALLET, C6_VOLITEM, C6_FILIAL, dbo.DetCubagem(C6_FILIAL, C6_PRODUTO) * C6_QTDVEN AS CUBAGEM_TOTAL "
			cQuery += " FROM " + RetSqlName("SC6")+ " C6"
			cQuery += " WHERE C6_NUM = '"+cC5Ped+"'"
			cQuery += " AND C6_FILIAL = '"+cC5Fil+"'"
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query
			while (cAliasnew)->(!EOF())

				aadd(aC6Prod, {alltrim((cAliasnew)->C6_PRODUTO), alltrim((cAliasnew)->C6_DESCRI), (cAliasnew)->C6_QTDVEN, (cAliasnew)->C6_VALOR, (cAliasnew)->C6_PALLET, (cAliasnew)->C6_VOLITEM, (cAliasnew)->C6_FILIAL, (cAliasnew)->CUBAGEM_TOTAL})
				nC6Pallet += (cAliasnew)->C6_PALLET
				nC6Quant  += (cAliasnew)->C6_QTDVEN
				(cAliasnew)->(DbSkip())

			End do

			//===========================
			//Produto                   |
			//===========================

			DbSelectArea("SB1")
			DbSetOrder(1)
			For nX :=1 to len(aC6Prod)
				SB1->(DbSeek(FWxFilial('SB1')+ aC6Prod[nX][1]))
				aadd(aB1Prod, {alltrim(SB1->B1_COD),alltrim(SB1->B1_DESC),SB1->B1_PESO})
			next

			//===========================
			//Cliente                   |
			//===========================

			DbSelectArea("SA1")
			DbSetOrder(1)
			SA1->(DbSeek(FWxFilial('SA1')+ cCliente))
			cCliCNPJ  := Alltrim(SA1->A1_CGC)
			cCliNome  := Alltrim(SA1->A1_NOME)
			cCliFant  := Alltrim(SA1->A1_NREDUZ)
			cClinscr  := Alltrim(SA1->A1_INSCR)
			cCliEmail := Alltrim(SA1->A1_EMAIL)
			cCliEnd   := Alltrim(SA1->A1_END)
			cCliBair  := Alltrim(SA1->A1_BAIRRO)
			cCliMun   := Alltrim(SA1->A1_COD_MUN)
			cCliCEP   := Alltrim(SA1->A1_CEP)
			cCliEst   := Alltrim(SA1->A1_EST)
			cCliDDD   := Alltrim(SA1->A1_DDD)
			cCliTel   := Alltrim(SA1->A1_TEL)
			cCliEntr  := Alltrim(SA1->A1_ENDREC)
			cCliIBGE  := Alltrim(SA1->A1_CODCID)

			if empty(cCliCEP)
				alert("CEP do cliente não cadastrado")
				Return .F.
			endif

			//===========================
			//Transportadora            |
			//===========================

			DbSelectArea("SA4")
			DbSetOrder(1)
			SA4->(DbSeek(FWxFilial('SA4')+ cTransp))
			cA4CNPJ := Alltrim(SA4->A4_CGC)
			cA4Nome := Alltrim(SA4->A4_NOME)
			cA4Fant := Alltrim(SA4->A4_NREDUZ)
			cA4Insc := Alltrim(SA4->A4_INSEST)
			cA4Email:= Alltrim(SA4->A4_EMAIL)
			cA4End  := Alltrim(SA4->A4_END)
			cA4Bair := Alltrim(SA4->A4_BAIRRO)
			cA4Mun  := Alltrim(SA4->A4_COD_MUN)
			cA4CEP  := Alltrim(SA4->A4_CEP)
			cA4DDDT := Alltrim(SA4->A4_DDD)
			cA4Fone := Alltrim(SA4->A4_TEL)
			cA4Est  := Alltrim(SA4->A4_EST)

			if empty(cA4CEP)
				alert("CEP do cliente não cadastrado")
				Return .F.
			endif

			if !empty(cC5Ped)
				cJson += '{'
				cJson += '    "numero": '+alltrim(cC5Ped)+','
				cJson += '    "serie": "1",'
				cJson += '    "emitente": {'
				cJson += '        "cnpj": "'+SM0->M0_CGC+'",'
				cJson += '        "nome": "'+SM0->M0_NOME+'",'
				cJson += '        "codigoUnidadeNegocio": "string",'
				cJson += '        "fantasia":  "'+SM0->M0_NOMECOM+'",'
				cJson += '        "inscricaoEstadual":  "'+SM0->M0_INSC+'",'
				cJson += '        "email": "",'
				cJson += '        "idEstrangeiro": " ",'
				cJson += '        "logradouro": "'+SubString(SM0->M0_ENDENT, 1,11 )+'",'
				cJson += '        "numero": "'+SubString(SM0->M0_ENDENT, 14, 3)+'",'
				cJson += '        "bairro":  "'+SM0->M0_BAIRENT+'",'
				cJson += '        "codigoMunicipio": "'+SM0->M0_CODMUN+'",'
				cJson += '        "cep":  '+SM0->M0_CEPENT+','
				cJson += '        "fone":  "'+SM0->M0_TEL+'"'
				cJson += '        },'
				cJson += '    "destinatario": {'
				cJson += '        "cnpj": "'+cCliCNPJ+'",'
				cJson += '        "nome": "'+cCliNome+'",'
				cJson += '        "codigoUnidadeNegocio": " ",'
				cJson += '        "fantasia": "'+cCliFant+'",'
				cJson += '        "inscricaoEstadual": "'+cClinscr+'",'
				cJson += '        "email": "'+cCliEmail+'",'
				cJson += '        "idEstrangeiro": " ",'
				cJson += '        "logradouro": "'+StrDelChr(cCliEnd, aRetirar2)+'",'
				cJson += '        "numero": "'+StrDelChr(cCliEnd, aRetirar1)+'",
				cJson += '        "bairro": "'+cCliBair+'",'
				cJson += '        "codigoMunicipio": "'+cCliMun+'",'
				cJson += '        "cep": '+cCliCEP+','
				cJson += '        "fone": "'+cCliTel+'",'
				cJson += '        "observacao": ""'
				cJson += '    },'
				cJson += '    "transportadora": {'
				cJson += '        "cnpj": "'+cA4CNPJ+'",'
				cJson += '        "nome": "'+cA4Nome+'",'
				cJson += '        "codigoUnidadeNegocio": " ",'
				cJson += '        "fantasia": "'+cA4Fant+'",'
				cJson += '        "inscricaoEstadual": "'+cA4Insc+'",'
				cJson += '        "email": "'+cA4Email+'",'
				cJson += '        "idEstrangeiro": " ",'
				cJson += '        "logradouro": "'+cA4End+'",'
				cJson += '        "numero": "'+StrDelChr(cA4End, aRetirar1)+'",
				cJson += '        "bairro": "'+cA4Bair+'",'
				cJson += '        "codigoMunicipio": "'+cA4Mun+'",'
				cJson += '        "cep": '+cA4CEP+','
				cJson += '        "fone": "'+cA4DDDT+cA4Fone+'",'
				cJson += '        "observacao": " "'
				cJson += '    },'
				cJson += '    "enderecoRetirada": {'
				cJson += '        "logradouro": "'+StrDelChr(cA4End,aRetirar2)+'",'
				cJson += '        "numero": "'+StrDelChr(cA4End, aRetirar1)+'",
				cJson += '        "complemento": " ",'
				cJson += '        "bairro": "'+cA4Bair+'",'
				cJson += '        "uf": "'+cA4Est+'",'
				cJson += '        "cep": '+cA4CEP+','
				cJson += '        "ibge": " "'
				cJson += '    },'
				cJson += '    "enderecoEntrega": {'
				cJson += '        "logradouro": "'+StrDelChr(cCliEnd, aRetirar2)+'",'
				cJson += '        "numero":"'+StrDelChr(cCliEnd, aRetirar1)+'",
				cJson += '        "complemento": "string",'
				cJson += '        "bairro": "'+cCliBair+'",'
				cJson += '        "uf": "'+cCliEst+'",'
				cJson += '        "cep": '+cCliCEP+','
				cJson += '        "ibge":"'+cCliIBGE+'"'
				cJson += '    },'
				cJson += '    "observacao":  " ",'
				cJson += '    "modalidadeFrete": "'+cTipFret+'",'
				cJson += '    "tipoOperacao": 1,'
				cJson += '    "dataEmissao":  "'+cDayJSON+'",'
				cJson += '    "peso": '+cValToChar(nC5PBrut)+','
				cJson += '    "pesoLiquido": '+cValToChar(nC5Pesol)+','
				cJson += '    "cubagem": '+cValToChar(nC5CUBAG)+','
				cJson += '    "volumes": '+cValToChar(nC5Volum)+','
				cJson += '    "quantidadeItens":'+cValToChar(nC6Quant)+','
				cJson += '    "valor":'+cValToChar(nVlrtotal)+','
				cJson += '    "valorProdutos": '+cValToChar(nVlrtotal)+','
				cJson += '    "codigoProduto": " ",'
				cJson += '    "cnpjUnidade": "'+SM0->M0_CGC+'",'
				cJson += '    "grupoVeiculo": " ",'
				cJson += '    "roteirizar": true,'
				cJson += '    "itens": [{'
				For nX :=1 to len(aC6Prod)
					cJson += '        "produto": "'+aC6Prod[nX][1]+'",'
					cJson += '        "nomeProduto": "'+aB1Prod[nX][2]+'",'
					cJson += '        "peso": '+cValToChar(aB1Prod[nX][3])+','
					cJson += '        "cubagem":'+cValToChar(aC6Prod[nX][8])+','
					cJson += '        "quantidade": '+cValToChar(aC6Prod[nX][3])+','
					cJson += '        "volumes": '+cValToChar(aC6Prod[nX][6])+','
					cJson += '        "valor": '+cValToChar(aC6Prod[nX][4])+''
					if len(aC6Prod) > 1 .AND. len(aC6Prod) > nX
						cJson += '    },{'
					endIf
				next
				cJson += '    }],'
				cJson += '    "substituicaoTributaria": true,'
				cJson += '    "valorFreteReferencia": '+cValToChar(nFrete)+','
				cJson += '    "pallets": '+cValToChar(int(nC6Pallet))+''
				cJson += '}'

			endif

			oRest:SetPath(cUri)
			oJson := JsonObject():New()
			oJson:FromJson(cJson)
			oRest:SetPostParam(oJson:ToJson())

			oJson := JsonObject():New()

			If oRest:Post(aHeader)

				cRes := DecodeUTF8(oRest:GetResult(), "cp1252")
				oJson:FromJson(cRes)

				if !(oJson['status']  $ "ERRO")
					DbSelectArea("SC5")
					DbSetOrder(1)
					SC5->(DbSeek(alltrim(cC5Fil)+cC5Ped))
					RecLock("SC5",.F.)
					SC5->C5_ENVTMS := "S"
					SC5->C5_RETTMS := "N"
					SC5->C5_ERRTMS := "N"
					SC5->C5_PROTCMS := "Protocolo: "+cvaltocharr(oJson['protocolo'])+" Status: "+ oJson['status']
					MsUnlock()
					FWAlertSuccess("Pedido enviado ao TMS, protocolo: " +cValToChar(oJson['protocolo']), oJson['status'])
					lContinua := .T.
				Else
					DbSelectArea("SC5")
					DbSetOrder(1)
					SC5->(DbSeek(alltrim(cC5Fil)+cC5Ped))
					RecLock("SC5",.F.)
					SC5->C5_ENVTMS := "N"
					SC5->C5_RETTMS := "N"
					SC5->C5_ERRTMS := "S"
					SC5->C5_PROTCMS := oJson['mensagem']
					MsUnlock()
					FWAlertWarning("Erro: " + oJson['mensagem'], "Atenção")
				EndIf

				cRes := oJson:FromJson(oRest:cResult)
				cToken := ""
			EndIf

		else
			FWAlertWarning("Pedido ja enviado ao TMS", "Atenção")
			Return .F.
		endif
	else
		alert("Pedido não encontrado!")
	endif

	RestArea(aAreaC5)
	RestArea(aAreaA1)
	RestArea(aAreaA4)

Return lContinua


User Function EXCPOSTMS(cC5Fil,cC5Ped)
	Local cJson      := ""
	Local cUrl       := "https://deployment-tms.lincros.com/api" As Character
	Local cUri       := "/prenota/cancelar" As Character
	Local cPass      := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character

	//RpcSetEnv('99','01')

	Local oRest   := FWRest():New(cUrl) As Object
	Local oJson   := JsonObject():New() As Object
	Local cAuth   := " Bearer " + cPass
	Local cRes    := '' As Character
	Local cToken  := "" As Character
	Local aHeader := {}

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	DbSelectArea("SC5")
	DbSetOrder(1)
	if SC5->(DbSeek(alltrim(cC5Fil)+cC5Ped))
		aAreaC5   := SC5->(GetArea())
		cCliente  := SC5->C5_CLIENTE
		cC5Serie  := "1"
	endif
	DbSelectArea("SA1")
	DbSetOrder(1)
	if SA1->(DbSeek(FWxFilial('SA1')+ cCliente))
		cCliCNPJ  := Alltrim(SA1->A1_CGC)
	endif

	cJson += '{'
	cJson += '    "cnpjEmissorPreNotaFiscal":"'+SM0->M0_CGC+'",'
	cJson += '    "numeroPreNotaFiscal":'+alltrim(cC5Ped)+','
	cJson += '    "seriePreNotaFiscal": "'+cC5Serie+'",'
	cJson += '    "justificativaCancelamento": "Cancelamneto tamanho das info das infomrçamooes " '
	cJson += '}'

	oRest:SetPath(cUri)
	oJson := JsonObject():New()
	oJson:FromJson(cJson)
	oRest:SetPostParam(oJson:ToJson())

	oJson := JsonObject():New()

	If oRest:Post(aHeader)
		cRes := DecodeUTF8(oRest:GetResult(), "cp1252")
		oJson:FromJson(cRes)

		if (oJson['status']  $ "CANCELADO")
			DbSelectArea("SC5")
			DbSetOrder(1)
			SC5->(DbSeek(alltrim(cC5Fil)+cC5Ped))
			RecLock("SC5",.F.)
			SC5->C5_ENVTMS := "N"
			SC5->C5_RETTMS := "N"
			SC5->C5_ERRTMS := "N"
			SC5->C5_PROTCMS := oJson['mensagem']
			MsUnlock()
			FWAlertSuccess("Pré-Nota cancelada, resetado os status do pedido.","Pré-Nota cancelada!")
		Else
			DbSelectArea("SC5")
			DbSetOrder(1)
			SC5->(DbSeek(alltrim(cC5Fil)+cC5Ped))
			RecLock("SC5",.F.)
			SC5->C5_ERRTMS := "S"
			SC5->C5_PROTCMS := oJson['mensagem']
			MsUnlock()
			FWAlertWarning("Erro: " + oJson['mensagem'], "Atenção")
		EndIf

	endif

RETURN oJson


