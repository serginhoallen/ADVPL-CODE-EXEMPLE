
// ------------------------------------------------------------------------------                                                                    
// Desenvolvido por: Sérgio Ortória Simões                                       |                             
// Data: 03/03/2025                                                              |      
// Empresa: Progmud                                                              |                     
// Descrição: Post para o TMS e criação da Pré-Nota.                             |                                                                   
// ------------------------------------------------------------------------------

//Bibliotecas
#INCLUDE "totvs.ch"
#INCLUDE "restful.ch"
#include "protheus.ch"

User Function SolicitOC()

	Local aHeader := {}
	Local aOrdCol := {}
	Local cJson   := ""
	Local cUrl    := "https://deployment-tms.lincros.com/api/ordemcoleta"     As Character
	Local cUri1   := "/buscarRegistrosParaIntegracao?" As Character
	Local cUri2   := "/recuperarDados" As Character
	Local cPass   := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth   := " Bearer " + cPass
	Local nX      := 0
	Local nZ      := 0
	local lC5Igual := .F.
	local lC6Igual := .F.
	local lA4Igual := .F.
	local lA1Igual := .F.
	local lRet     := .F.

	RpcSetEnv('99','01')

	Private cOrdColet,cStatInt,cCodMen,cTMSMSG
	Private lMsErroAuto := .F.
	Private oRest   := FWRest():New(cUrl) As Object
	Private oJson   := JsonObject():New() As Object

	aAdd(aHeader, "Accept-Encoding: UTF-8")
	aAdd(aHeader, "Content-Type: application/json")
	aAdd(aHeader, 'Authorization:'+cAuth)

	cColeta := "01"

	oJson   := JsonObject():New()
	oC6Json := JsonObject():New()
	oRest:SetPath(cUri1 + cColeta)

	If oRest:GET(aHeader)

		oJson := JsonObject():New()
		oJson:FromJson(oRest:GetResult())

		aOrdCol := aClone(oJSON["Ordem de Coleta"])

		If !Empty(aOrdCol)
			oJson := JsonObject():New()
			oRest := FWRest():New(cUrl)
			oRest:SetPath(cUri2)

			For nX := 1 To len(aOrdCol)

				cJson := ""
				cJson += '{"oidOrdemColeta": ' + cValToChar(aOrdCol[nX]) + ' }'

				oJson:FromJson(cJson)
				oRest:SetPostParam(oJson:ToJson())

				If oRest:POST(aHeader)
					oJson := JsonObject():New()
					oJson:FromJson(oRest:GetResult())

					if oJson["status"] <> NIL
						If "ERRO" $ oJson['status']
							FWAlertError(cValToChar(aOrdCol[nX])+" "+DecodeUtf8(oJson['mensagem'],"cp1252"),"Erro na busca da coleta")
						Endif
					Endif

					If "GERADA" == oJson['ordemColeta']['situacao']
						oEmbarq  := oJson['ordemColeta']['embarques']
						oConhec  := oJson['ordemColeta']['embarques'][1]["conhecimentos"][1]
						oC5Doc   := oJson['ordemColeta']['embarques'][1]["conhecimentos"][1]['documentos']

						if "PRE_NOTA_FISCAL" $ oC5Doc[1]['tipoDocumento']

							cFilTest := oJson['ordemColeta']['cnpjUnidade']


							if cFilTest == AllTrim(SM0->M0_CGC)

								cC5Fil := AllTrim(cFilTest)
								cNumC5 := cValToChar(oC5Doc[1]['numeroNota'])
								nValFret := oC5Doc[1]['valorFreteCalculadoNota']

								cTMSAno :=SubStr(oC5Doc[1]['dataEmissao'],1,4)
								cTMSMes :=SubStr(oC5Doc[1]['dataEmissao'],6,2)
								cTMSDia :=SubStr(oC5Doc[1]['dataEmissao'],9,2)
								cOrdColet := cValToChar(oJson['ordemColeta']['numeroOrdemColeta'])

								dTMSEmiss := STOD(cTMSAno+cTMSMes+cTMSDia)

								DBSelectArea("SC5")
								Dbsetorder(1)
								IF Dbseek(cC5Fil+cNumC5)

									IF cValToChar(oC5Doc[1]['valorNota']) == SC5->C5_VLRDUP
										lRet:= .T.
									else
										FWAlertError("Valor da Pré-Nota esta diferente do Protheus","Erro na comparação TMS")
										cStatInt := "5"
										cCodMen := "Estorno ERP"
										cTMSMSG := "Valor da Pré-Nota esta diferente do Protheus"
										SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
										return
									endif

									IF cValToChar(oC5Doc[1]['serie']) == "1"
										lRet:= .T.
									else
										FWAlertError("Série da Pré-Nota esta diferente do Protheus","Erro na comparação TMS")
										cStatInt := "5"
										cCodMen := "Estorno ERP"
										cTMSMSG := "Série da Pré-Nota esta diferente do Protheus"
										SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
										return
									endif

									If dTMSEmiss == SC5->C5_EMISSAO
										lRet:= .T.
									else
										FWAlertError("Emissão da Pré-Nota esta diferente do Protheus","Erro na comparação TMS")
										cStatInt := "5"
										cCodMen := "Estorno ERP"
										cTMSMSG := "Emissão da Pré-Nota esta diferente do Protheus"
										SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
										return
									endif

									IF lRet
										lC5Igual := .T.
										lRet := .F.
									EndIf

									cTransp  :=SC5->C5_TRANSP
									cCliente :=SC5->C5_CLIENTE

									DbSelectArea("SA1")
									DbSetOrder(1)
									IF SA1->(DbSeek(FWxFilial('SA1')+ cCliente))

										IF cValToChar(oC5Doc[1]['cnpjDestinatario']) == alltrim(SA1->A1_CGC)
											lRet:= .T.
										else
											FWAlertError("CNPJ -Destinatario da Pré-Nota esta diferente do cliente no Protheus","Erro na comparação TMS")
											cStatInt := "5"
											cCodMen := "Estorno ERP"
											cTMSMSG := "CNPJ -Destinatario da Pré-Nota esta diferente do cliente no Protheus"
											SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
											return
										endif

										IF cValToChar(oConhec['cepDestinoConhecimento']) == alltrim(SA1->A1_CEP)
											lRet:= .T.
										else
											FWAlertError("CEP Destinatario da Pré-Nota esta diferente do cliente no Protheus","Erro na comparação TMS")
											cStatInt := "5"
											cCodMen := "Estorno ERP"
											cTMSMSG := "CEP Destinatario da Pré-Nota esta diferente do cliente no Protheus"
											SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
											return
										endif

										IF cValToChar(oConhec['cepDestinoConhecimento']) == alltrim(SA1->A1_CEP)
											lRet:= .T.
										else
											FWAlertError("CEP Destinatario da Pré-Nota esta diferente do cliente no Protheus","Erro na comparação TMS")
											cStatInt := "5"
											cCodMen := "Estorno ERP"
											cTMSMSG := "CEP Destinatario da Pré-Nota esta diferente do cliente no Protheus"
											SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
											return
										endif

										If lRet
											lA1Igual := .T.
											lRet := .F.
										Endif

									endif

									DbSelectArea("SA4")
									DbSetOrder(1)
									IF SA4->(DbSeek(FWxFilial('SA4')+ cTransp))

										if oJson['nomeTransportadora'] == Alltrim(SA4->A4_NOME)
											lRet := .T.
										else
											FWAlertError("Nome da transportadora da Pré-Nota esta diferente do cliente no Protheus","Erro na comparação TMS")
											cStatInt := "5"
											cCodMen := "Estorno ERP"
											cTMSMSG := "Nome da transportadora da Pré-Nota esta diferente do cliente no Protheus"
											SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
											return
										endif

										if oJson['ordemColeta']['cnpjTransportadora'] == Alltrim(SA4->A4_CGC)
											lRet := .T.
										else
											FWAlertError("CNPJ da transportadora da Pré-Nota esta diferente do cliente no Protheus","Erro na comparação TMS")
											cStatInt := "5"
											cCodMen := "Estorno ERP"
											cTMSMSG := "CNPJ da transportadora da Pré-Nota esta diferente do cliente no Protheus"
											SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
											return
										endif

										if lRet
											lA4Igual := .T.
											lRet := .F.
										Endif

									EndIf

									For nZ := 1 To len(oJson['ordemColeta']['embarques'][1]['conhecimentos'][1]['documentos'][1]['itens'])

										lRet := .F.

										oC6Json := oJson['ordemColeta']['embarques'][1]['conhecimentos'][1]['documentos'][1]['itens'][nZ]

										cQuery += " SELECT C6_PRODUTO, C6_DESCRI, C6_QTDVEN, C6_VALOR, C6_PALLET, C6_VOLITEM, C6_FILIAL, dbo.DetCubagem(C6_FILIAL, C6_PRODUTO) * C6_QTDVEN AS CUBAGEM_TOTAL,B1_PESO "
										cQuery += " FROM " + RetSqlName("SC6")+ " C6"
										cQuery += " INNER JOIN " + RetSqlName("SB1")+ " B1 ON C6_PRODUTO = B1_COD"
										cQuery += " WHERE C6_NUM = '"+cNumC5+"'"
										cQuery += " AND C6_FILIAL = '"+cC5Fil+"'"
										DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasnew,.T.,.T.) //entra na query
										while (cAliasnew)->(!EOF())

											if oC6Json['codigo']  == (cAliasnew)->C6_PRODUTO
												lRet := .T.
											else
												FWAlertError("O codigo do TMS não é igual ao pedido no protheus","Erro na comparação TMS")
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "O codigo do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											endif

											if oC6Json['descricao'] == (cAliasnew)->C6_DESCRI
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "A descricao do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											else
												FWAlertError("A descricao do TMS não é igual ao pedido no protheus","Erro na comparação TMS")
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "A descricao do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											endif

											if oC6Json['quantidade']  == (cAliasnew)->C6_QTDVEN
												lRet := .T.
											else
												FWAlertError("A quantidade do TMS não é igual ao pedido no protheus","Erro na comparação TMS")
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "A quantidade do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											endif

											if oC6Json['valor'] == (cAliasnew)->C6_VALOR
												lRet := .T.
											else
												FWAlertError("O valor do TMS não é igual ao pedido no protheus","Erro na comparação TMS")
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "O valor do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											endif

											if oC6Json['volumes'] == (cAliasnew)->C6_VOLITEM
												lRet := .T.
											else
												FWAlertError("O volumes do TMS não é igual ao pedido no protheus","Erro na comparação TMS")
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "O volumes do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											endif

											if oC6Json['cubagem'] == (cAliasnew)->CUBAGEM_TOTAL
												lRet := .T.
											else
												FWAlertError("A cubagem do TMS não é igual ao pedido no protheus","Erro na comparação TMS")
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "A cubagem do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											endif

											if oC6Json['peso'] == (cAliasnew)->B1_PESO
												lRet := .T.
											else
												FWAlertError("O peso do TMS não é igual ao pedido no protheus","Erro na comparação TMS")
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "O peso do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											endif

											if oC6Json['codigo'] == (cAliasnew)->C6_PRODUTO
												lRet := .T.
											else
												FWAlertError("do TMS não é igual ao pedido no protheus","Erro na comparação TMS")
												cStatInt := "5"
												cCodMen := "Estorno ERP"
												cTMSMSG := "do TMS não é igual ao pedido no protheus"
												SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
												return
											endif

											(cAliasnew)->(DbSkip())

										End Do

										if lRet
											lC6Igual := .T.
											lRet := .F.
										endif

									Next

									if lA1Igual .AND. lA4Igual .AND. lC5Igual .AND. lC6Igual
										RecLock("SC5",.F.)
										SC5->C5_FRETE  := nValFret
										SC5->C5_RETTMS := 'S'
										MsUnlock()
										FWAlertSuccess("Validada as informações do TMS, frete importado","TMS -> Protheus Sucesso")
										lRet := .T.
										cStatInt := "0"
									endif

									if lRet
										//0 - Integrado, 1 - Não Integrado, 2 - Erro integração, 3 - Aguardando Integração, 4 - Enviar Publicação, 5 - Estorno ERP
										If cStatInt ==  "0"
											cCodMen := "Integrado"
											cTMSMSG :="Validada as informações do TMS, frete importado"
										endif
										SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)
									Endif
								endif
							endif
						endif
					Endif
				endif
			Next
		endif
	endif

Return

Static Function SaveRetOC(lRet,cOrdColet,cStatInt,cCodMen,cTMSMSG)

	Local cUrl  := "https://deployment-tms.lincros.com/api/ordemcoleta"     As Character
	Local cUri3 := "/salvarRetornoOrdemColeta" As Character
	Local cPass := "JE92dFNwo9yPhZy4oN9T56yVqzcCL70U3XmgR7nCvt" As Character
	Local cAuth := " Bearer " + cPass
	Local cJson := ""
	Local cResult:= ""
	Local oRest := FWRest():New(cUrl)
	Local oJson := JsonObject():New()
	Local aHeadOut := {}

	aAdd(aHeadOut, "Accept-Encoding: UTF-8")
	aAdd(aHeadOut, "Content-Type: application/json")
	aAdd(aHeadOut, 'Authorization:'+cAuth)

	cOrdColet := "606309"
	cStatInt  := '0'
	cCodMen   := 'Integrado'

	//cStatInt = 0 - Integrado, 1 - Não Integrado, 2 - Erro integração, 3 - Aguardando Integração, 4 - Enviar Publicação, 5 - Estorno ERP

	cJson += '{'
	cJson += '"oidOrdemColeta":'+cValToChar(cOrdColet)+ ','
	cJson += '"statusIntegracao":'+cValToChar(cStatInt)+','
	cJson += '"codigoMensagem":"'+cCodMen+'",'
	cJson += '"mensagem":"'+cTMSMSG+'"'
	cJson += '}'

	oJson:FromJson(cJson)
	oRest:SetPath(cUri3)
	oRest:SetPostParam(oJson:ToJson())

	if oRest:Post(aHeadOut)

		oJson := JsonObject():New()
		cResult := oRest:GetResult()
		oJson:FromJson(cResult)

		FWAlertInfo(oJson['status'], "Status Retorno Protheus -> TMS ")

	endif

Return .T.
