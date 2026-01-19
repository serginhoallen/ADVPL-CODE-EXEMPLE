#INCLUDE "PROTHEUS.CH"

#DEFINE nPosCCotacao            1
#DEFINE nPosCComprador          2
#DEFINE nPosCCondicao_Pagamento 3
#DEFINE nPosDInicio_Cotacao     4
#DEFINE nPosDFim_Cotacao        5
#DEFINE nPosDValidade_Preco     6
#DEFINE nPosDEntrega            7
#DEFINE nPosDFiliais            8
#DEFINE nPosDCotacao            9
#DEFINE nPosNUsuario            10
#DEFINE nPosDObservacao         11
#DEFINE nPosaProdutos           12

static oWSDLSnt := Nil

User function Sintese
	Local  aMedCot :={}
	aMedCot  := U_SitGetCot()
	lIsCstmr := U_LFProsp(aMedCot)
return

User function SitGetCot
	Local oXmlCot
	Local nCot
	Local nPrdCot
	Local aMedCota:={}
	if  oWSDLSnt == NIL
		conout("##############################################")
		conout("# Classe WSSinteseSVC - NEW - Starting -L33F #")
		oWSDLSnt := WSSinteseSVC():New()
		conout("# NEW() - Initializado Ok !                  #")
		conout("# CONECTA() ....                             #")
		oWSDLSnt:conecta()
		if !(oWSDLSnt:lIsConnect)
			conout("# ERRO - CONECTA() Falou                     #")
			conout("# " + oWSDLSnt:cErro)
			conout("##############################################")
		else
			conout("# CONECTA() OK!                              #")
		endif
		conout("##############################################")
	Endif
	if !(empty(oWSDLSnt:cErro))
		FWAlertError(oWSDLSnt:cErro, "Síntese - Obter Cotação")
	else
		//  oWSDLSnt:getCotacao()
		//  if !(oWSDLSnt:lIsConnect)
		//  	conout("# ERRO -GetCotação Falhou                    #")
		//  else
		//  	conout("# Busca ok das Cotações                      #")
		//  endif
		//  //  MONTAR o TRATAMENTO DO RETORNO
		if (Empty(oWSDLSnt:cErro))
			//  cCotXml := oWSDLSnt:creturn
			cCotXml := xCota()
			cCotXml := StrTran(cCotXml,'<ObterCotacoesResult><![CDATA[','')
			cCotXml := StrTran(cCotXml,']]></ObterCotacoesResult>','')
			oXmlCot := TXMLManager():New()
			if !oXmlCot:Parse( cCotXml )
				FWAlertError("Erro TXTXML - Parse de memoria Leitura da cotação ", "Síntese - Obter Cotação")
				return({})
			endif
			//oXmlCot := XmlParser(cCotXml, "_", @cError, @cWarning )
			//aCota := oXmlCot:_Cotacoes
			//If (valType(aCota) == "O")
			//	aCota := {oXmlCot:_Cotacoes}
			//EndIf
			aMedCota:={}
			aChildren := oXmlCot:XPathGetChildArray( "/Cotacoes" )
			For nCot:=1 to Len(aChildren)
				aCota:= oXmlCot:XPathGetChildArray( aChildren[nCot,2] )
				xVCd_Cotacao              :=aCota[nPosCCotacao,3]               // 1
				xVCd_Comprador            :=aCota[nPosCComprador,3]             // 2
				xVCd_Condicao_Pagamento   :=aCota[nPosCCondicao_Pagamento,3]    // 3
				xVDt_Inicio_Cotacao       :=aCota[nPosDInicio_Cotacao,3]        // 4
				xVDt_Fim_Cotacao          :=aCota[nPosDFim_Cotacao,3]           // 5
				xVDt_Validade_Preco       :=aCota[nPosDValidade_Preco,3]        // 6
				xVDs_Entrega              :=aCota[nPosDEntrega,3]               // 7
				xVDs_Filiais              :=aCota[nPosDFiliais,3]               // 8
				xVDs_Cotacao              :=aCota[nPosDCotacao,3]               // 9
				xVNm_Usuario              :=aCota[nPosNUsuario,3]               // 10
				xVDs_Observacao           :=aCota[nPosDObservacao,3]            // 11
				aPrdCot := oXmlCot:XPathGetChildArray( aCota[nPosaProdutos,2] )
				aMedPdCt:={}
				For nPrdCot:= 1 to len(aPrdCot)
					aItemCot := oXmlCot:XPathGetChildArray( aPrdCot[nPrdCot,2])
					// Poderia fazedr um laço e pegar a posicao 1 (nome do campo) e a posicao 3 (conteudo do campo)
					xId_Produto_Sintese     :=aItemCot[1,3]
					xCd_Produto_Comprador   :=aItemCot[2,3]
					xDs_Produto_Comprador   :=aItemCot[3,3]
					xDs_Unidade_Compra      :=aItemCot[4,3]
					xDs_Complementar        :=aItemCot[5,3]
					xQt_Produto_Total       :=aItemCot[6,3]
					aadd(aMedPdCt,{xId_Produto_Sintese,xCd_Produto_Comprador,xDs_Produto_Comprador,xDs_Unidade_Compra,xDs_Complementar,xQt_Produto_Total})
				Next
				AADD(aMedCota,{xVCd_Cotacao,xVCd_Comprador,xVCd_Condicao_Pagamento,xVDt_Inicio_Cotacao,xVDt_Fim_Cotacao,xVDt_Validade_Preco,xVDs_Entrega,;
					xVDs_Filiais,xVDs_Cotacao,xVNm_Usuario,xVDs_Observacao,aMedPdCt})
			Next
		else
			FWAlertError("Leitura da Cotação será abortada, erro : " + CRLF + oWSDLSnt:cErro, "Síntese - Obter Cotação")
			return({})
		endif
	endif
return(aMedCota)



User Function LFProsp(aMedCota)
	Local cError   := ""
	Local cWarning := ""
	local cCliXml  := ""
	Local oXmlCli 	:= NIL
	Local nKtd	  	:= 0
	Local aVetor	:={}
//	local cXMLASSIS := ''
//	local aXMLCLI   := {}
	aVetor:= {{"US_FILIAL" ,xFilial("SUS") ,Nil},; //Filial
	{"US_LOJA"   ,"01" ,Nil},;       //Loja
	{"US_NOME"   ,"Inc. Automatica",Nil},;    //Nome do Prospect
	{"US_CGC"    ,"",Nil},;       //CNPJ
	{"US_END"    ,"Inc. Automatica",Nil},;    //Logradouro
	{"US_TIPO"   ,"R" ,Nil},;       //Tipo de Prospect
	{"US_MUN"    ,"Inc. Automatica",Nil},;    //Municipio
	{"US_EST"    ,"RS",Nil},;       //Estado
	{"US_NREDUZ" ,"" ,Nil};       //Nome Fantasia
	}
	PRIVATE lMsErroAuto := .F.
	For nKtd:=1 to len(aMedCota)
		aCotUni := aMedCota[nKtd]
		cCGC    := U_OnlyNb(aCotUni[nPosCComprador])
		dbSelectArea("SA1")
		dbSetOrder(3)
		If !(SA1->(DBSeek(xFilial("SA1") + cCGC )))
			dbSelectArea("SUS")
			dbSetOrder(4)
			// -- tratamento de cgc
			If !(SUS->(DBSeek(xFilial("SUS") + cCGC )))
				///
				///   FAZER CONSUMO WSOBTERCLIOENT .
				///
				if  oWSDLSnt == NIL
					oWSDLSnt := WSSinteseSVC():New()
					oWSDLSnt:conecta()
					if !(oWSDLSnt:lIsConnect)
						conout("# ERRO - CONECTA() Falou                     #")
						conout("# " + oWSDLSnt:cErro)
					else
						conout("# CONECTA() OK!                              #")
					endif
				Endif
				if !(empty(oWSDLSnt:cErro))
					FWAlertError(oWSDLSnt:cErro, "Síntese - Obter Cliente" )
				else
					oWSDLSnt:ObtemCli(cCGC)
					if !(empty(oWSDLSnt:cErro))
						FWAlertError(oWSDLSnt:cErro, "Síntese - Obter Cliente")
					else
						oXmlCli := TXMLManager():New()
						if !oXmlCli:Parse( oWSDLSnt:creturn )
							FWAlertError("Erro TXTXML - Parse de memoria Leitura do Obeter Cliente ", "Síntese - Obter Cliente")
							return({.f.,''})
						endif
						cXMLCd  := oXmlCli:CTEXT
						FreeObj(oXmlCli)
						oXmlCli := XmlParser(cXMLCd, "_", @cError, @cWarning )
						If (oXmlCli == NIL )
							MsgStop("Falha ao gerar Objeto XML : "+cError+" / "+cWarning)
							return({.f.,''})
						else
							cNMRAZAO_SOCIAL :=oXmlCli:_CLIENTE:_CLIENTE:_NM_RAZAO_SOCIAL:Text
							cNMFANTASIA 	:=oXmlCli:_CLIENTE:_CLIENTE:_NM_FANTASIA:Text
							cNMLOGRADOURO 	:=oXmlCli:_CLIENTE:_CLIENTE:_NM_LOGRADOURO:Text
							cNMCIDADE 		:=oXmlCli:_CLIENTE:_CLIENTE:_NM_CIDADE:Text
							cNMUF 			:=oXmlCli:_CLIENTE:_CLIENTE:_NM_UF:Text
							cNMCEP 			:=U_OnlyNb(oXmlCli:_CLIENTE:_CLIENTE:_NM_CEP:Text)
							if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_NOME"})) != 0
								aVetor[nPos,2] := substr(cNMRAZAO_SOCIAL,1,TAMSX3("US_NOME")[1])
							endIf
							if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_END"})) != 0
								aVetor[nPos,2] := substr(cNMLOGRADOURO,1,TAMSX3("US_END")[1])
							endIf
							if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_MUN"})) != 0
								aVetor[nPos,2] := substr(cNMCIDADE,1,TAMSX3("US_MUN")[1])
							endIf
							if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_EST"})) != 0
								aVetor[nPos,2] :=  substr(cNMUF ,1,TAMSX3("US_EST")[1])
							endIf
							if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_NREDUZ"})) != 0
								aVetor[nPos,2] :=  substr(cNMFANTASIA,1,TAMSX3("US_NREDUZ")[1])
							endIf
							if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_CEP"})) != 0
								aVetor[nPos,2] :=  substr(strTran(strTran(cNMCEP,"-",""),".",""),1,TAMSX3("US_CEP")[1])
							endIf
							if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_CGC"})) != 0
								aVetor[nPos,2] := cCGC
							endIf
							// if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_INSCR"})) != 0
							// 	aVetor[nPos,2] :=  upper(substr(oProspect:_Inscricao_Estadual:TEXT,1,TAMSX3("US_INSCR")[1]))
							// endIf
							// if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_PAIS"})) != 0
							// 	aVetor[nPos,2] :=  substr(oProspect:_PAIS_SIGLA:TEXT,1,TAMSX3("US_PAIS")[1])
							// endIf
							// if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_TEL"})) != 0
							// 	aVetor[nPos,2] :=  substr(oProspect:_Telefone:TEXT,1,TAMSX3("US_TEL")[1])
							// endIf
							// if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_FAX"})) != 0
							// 	aVetor[nPos,2] :=  substr(oProspect:_Fax:TEXT,1,TAMSX3("US_FAX")[1])
							// endIf
							// if (nPos:= aScan(aVetor,{|x| AllTrim(x[1]) == "US_EMAIL"})) != 0
							// 	aVetor[nPos,2] :=  substr(oProspect:_Email:TEXT,1,TAMSX3("US_EMAIL")[1])
							// endIf
							lMsErroAuto := .F.
							BEGIN TRANSACTION
								//Ordena Vetor conforme a ordem da Tabela
								aVetor :=     aClone(U_OrdAuto(aVetor))
								MSExecAuto({|x,y| TMKA260(x,y)},aVetor, 3)
								ConfirmSx8()
								If lMsErroAuto
									disarmTransaction()
								Endif
							END TRANSACTION
						endif
						FreeObj(oXmlCli)
					endif
				endif
			endif
		endif
	Next nKtd
return({.T.,''})



/// User Function zAlert()
/// 	FWAlertError("Mensagem de erro", "Título FWAlertError")
/// 	FWAlertExitPage("Mensagem de navegação de página", "Título FWAlertExitPage")
/// 	FWAlertHelp("Mensagem do problema", "Mensagem da solução - FWAlertHelp")
/// 	FWAlertInfo("Mensagem informativa", "Título FWAlertInfo")
/// 	FWAlertNoYes("Mensagem de pergunta Não / Sim", "Título FWAlertNoYes")
/// 	FWAlertSuccess("Mensagem de sucesso", "Título FWAlertSuccess")
/// 	FWAlertWarning("Mensagem de aviso", "Título FWAlertWarning")
/// 	FWAlertYesNo("Mensagem de pergunta Sim / Não", "Título FWAlertYesNo")
/// Return

Static Function xCliSin
	Local cVarRet := ''
	CVARRET :='<?XML VERSION="1.0" ENCODING="ISO-8859-1"?>'
	CVARRET +='<CLIENTE>'
	CVARRET +='	<CLIENTE>'
	CVARRET +='		<DT_GRAVACAO>13/03/2023 09:17:40</DT_GRAVACAO>'
	CVARRET +='		<CD_FORNECEDOR>28141190001158</CD_FORNECEDOR>'
	CVARRET +='		<CD_COMPRADOR>28141190001158</CD_COMPRADOR>'
	CVARRET +='		<NM_RAZAO_SOCIAL>IRMANDADE DA SANTA CASA DE MISERICORDIA DE VITORIA</NM_RAZAO_SOCIAL>'
	CVARRET +='		<NM_FANTASIA>GRUPO SCMV - REDE SAMU - SERRA - ES</NM_FANTASIA>'
	CVARRET +='		<NM_LOGRADOURO>TERMINAL INTERMODAL DA SERAA</NM_LOGRADOURO>'
	CVARRET +='		<NM_CIDADE>SERRA</NM_CIDADE>'
	CVARRET +='		<NM_UF>ES</NM_UF>'
	CVARRET +='		<NM_CEP>29.161-376</NM_CEP>'
	CVARRET +='	</CLIENTE>'
return(cVarRet)





Static Function xCota
	Local cVarRet := ''
	cVarRet :='<?xml version="1.0" encoding="ISO-8859-1"?>'
	cVarRet +='<Cotacoes>'
	cVarRet +='	<Cotacao>'
	cVarRet +='		<Cd_Cotacao>COT19685-11</Cd_Cotacao>'
	cVarRet +='		<Cd_Comprador>07088017000191</Cd_Comprador>'
	cVarRet +='		<Cd_Condicao_Pagamento>Condição de Pagamento com erro. 30 dias.</Cd_Condicao_Pagamento>'
	cVarRet +='		<Dt_Inicio_Cotacao>05/01/2023 11:13:46</Dt_Inicio_Cotacao>'
	cVarRet +='		<Dt_Fim_Cotacao>31/01/2023 17:00:00</Dt_Fim_Cotacao>'
	cVarRet +='		<Dt_Validade_Preco>15/02/2023 17:00:00</Dt_Validade_Preco>'
	cVarRet +='		<Ds_Entrega>09/01/2023;15/01/2023;18/01/2023;</Ds_Entrega>'
	cVarRet +='		<Ds_Filiais>07088017000191;07088017000191;07088017000191;</Ds_Filiais>'
	cVarRet +='		<Ds_Cotacao>TESTE 3 DATAS DE ENTREGA 12/01/2023; 09/01/2023; 18/01/2023</Ds_Cotacao>'
	cVarRet +='		<Nm_Usuario>JULICE RODRIGUES PEREIRA</Nm_Usuario>'
	cVarRet +='		<Ds_Observacao/>'
	cVarRet +='		<Produtos_Cotacao>'
	cVarRet +='			<Produto_Cotacao>'
	cVarRet +='				<Id_Produto_Sintese>5785</Id_Produto_Sintese>'
	cVarRet +='				<Cd_Produto_Comprador>380</Cd_Produto_Comprador>'
	cVarRet +='				<Ds_Produto_Comprador>AEROLIN 100MCG/DOSE SPRAY FR 14,6ML - 380</Ds_Produto_Comprador>'
	cVarRet +='				<Ds_Unidade_Compra>FR C/ 14,6 ML</Ds_Unidade_Compra>'
	cVarRet +='				<Ds_Complementar/>'
	cVarRet +='				<Qt_Produto_Total>50</Qt_Produto_Total>'
	cVarRet +='			</Produto_Cotacao>'
	cVarRet +='			<Produto_Cotacao>'
	cVarRet +='				<Id_Produto_Sintese>6527</Id_Produto_Sintese>'
	cVarRet +='				<Cd_Produto_Comprador>45913</Cd_Produto_Comprador>'
	cVarRet +='				<Ds_Produto_Comprador>CIMETIDINA 300MG AMP 2ML - 45913</Ds_Produto_Comprador>'
	cVarRet +='				<Ds_Unidade_Compra>AMP</Ds_Unidade_Compra>'
	cVarRet +='				<Ds_Complementar/>'
	cVarRet +='				<Qt_Produto_Total>800</Qt_Produto_Total>'
	cVarRet +='			</Produto_Cotacao>'
	cVarRet +='			<Produto_Cotacao>'
	cVarRet +='				<Id_Produto_Sintese>6795</Id_Produto_Sintese>'
	cVarRet +='				<Cd_Produto_Comprador>421</Cd_Produto_Comprador>'
	cVarRet +='				<Ds_Produto_Comprador>METICORTEN 5MG CP - 421</Ds_Produto_Comprador>'
	cVarRet +='				<Ds_Unidade_Compra>CP</Ds_Unidade_Compra>'
	cVarRet +='				<Ds_Complementar/>'
	cVarRet +='				<Qt_Produto_Total>300</Qt_Produto_Total>'
	cVarRet +='			</Produto_Cotacao>'
	cVarRet +='		</Produtos_Cotacao>'
	cVarRet +='	</Cotacao>'
	cVarRet +='	<Cotacao>'
	cVarRet +='		<Cd_Cotacao>COT19685-12</Cd_Cotacao>'
	cVarRet +='		<Cd_Comprador>07088017000191</Cd_Comprador>'
	cVarRet +='		<Cd_Condicao_Pagamento>Condição de Pagamento com erro. 30 dias.</Cd_Condicao_Pagamento>'
	cVarRet +='		<Dt_Inicio_Cotacao>05/01/2023 11:14:59</Dt_Inicio_Cotacao>'
	cVarRet +='		<Dt_Fim_Cotacao>31/01/2023 18:00:00</Dt_Fim_Cotacao>'
	cVarRet +='		<Dt_Validade_Preco>15/02/2023 18:00:00</Dt_Validade_Preco>'
	cVarRet +='		<Ds_Entrega>12/01/2023;</Ds_Entrega>'
	cVarRet +='		<Ds_Filiais>07088017000191;</Ds_Filiais>'
	cVarRet +='		<Ds_Cotacao>TESTE INTEGRAÇÃO UMA DATA 12/01/2023</Ds_Cotacao>'
	cVarRet +='		<Nm_Usuario>JULICE RODRIGUES PEREIRA</Nm_Usuario>'
	cVarRet +='		<Ds_Observacao/>'
	cVarRet +='		<Produtos_Cotacao>'
	cVarRet +='			<Produto_Cotacao>'
	cVarRet +='				<Id_Produto_Sintese>6785</Id_Produto_Sintese>'
	cVarRet +='				<Cd_Produto_Comprador>36925</Cd_Produto_Comprador>'
	cVarRet +='				<Ds_Produto_Comprador>DORICO 750MG CP - 36925</Ds_Produto_Comprador>'
	cVarRet +='				<Ds_Unidade_Compra>CP</Ds_Unidade_Compra>'
	cVarRet +='				<Ds_Complementar/>'
	cVarRet +='				<Qt_Produto_Total>500</Qt_Produto_Total>'
	cVarRet +='			</Produto_Cotacao>'
	cVarRet +='			<Produto_Cotacao>'
	cVarRet +='				<Id_Produto_Sintese>7697</Id_Produto_Sintese>'
	cVarRet +='				<Cd_Produto_Comprador>37059</Cd_Produto_Comprador>'
	cVarRet +='				<Ds_Produto_Comprador>PLASIL 4MG/ML GOTAS FR 10ML - 37059</Ds_Produto_Comprador>'
	cVarRet +='				<Ds_Unidade_Compra>FR C/ 10ML</Ds_Unidade_Compra>'
	cVarRet +='				<Ds_Complementar/>'
	cVarRet +='				<Qt_Produto_Total>200</Qt_Produto_Total>'
	cVarRet +='			</Produto_Cotacao>'
	cVarRet +='			<Produto_Cotacao>'
	cVarRet +='				<Id_Produto_Sintese>10858</Id_Produto_Sintese>'
	cVarRet +='				<Cd_Produto_Comprador>36313</Cd_Produto_Comprador>'
	cVarRet +='				<Ds_Produto_Comprador>PRELONE 3MG/ML SOLUSAO ORAL FR 120 ML - 36313</Ds_Produto_Comprador>'
	cVarRet +='				<Ds_Unidade_Compra>FR C/ 120ML</Ds_Unidade_Compra>'
	cVarRet +='				<Ds_Complementar/>'
	cVarRet +='				<Qt_Produto_Total>10</Qt_Produto_Total>'
	cVarRet +='			</Produto_Cotacao>'
	cVarRet +='		</Produtos_Cotacao>'
	cVarRet +='	</Cotacao>'
	cVarRet +='</Cotacoes>'


	cVarRet := '<ObterCotacoesResult><![CDATA['
	cVarRet += '<?xml version="1.0" encoding="ISO-8859-1"?>'
	cVarRet += '<Cotacoes>'
	cVarRet += '	<Cotacao>'
	cVarRet += '		<Cd_Cotacao>COT19084-218</Cd_Cotacao>'
	cVarRet += '		<Cd_Comprador>28141190001158</Cd_Comprador>'
	cVarRet += '		<Cd_Condicao_Pagamento>Condição de Pagamento com erro. 28 dias.</Cd_Condicao_Pagamento>'
	cVarRet += '		<Dt_Inicio_Cotacao>09/03/2023 08:48:51</Dt_Inicio_Cotacao>'
	cVarRet += '		<Dt_Fim_Cotacao>09/03/2023 18:00:00</Dt_Fim_Cotacao>'
	cVarRet += '		<Dt_Validade_Preco>16/11/2022 12:00:00</Dt_Validade_Preco>'
	cVarRet += '		<Ds_Entrega>07/11/2022;</Ds_Entrega>'
	cVarRet += '		<Ds_Filiais>28141190001158;</Ds_Filiais>'
	cVarRet += '		<Ds_Cotacao>Geral</Ds_Cotacao>'
	cVarRet += '		<Nm_Usuario>ADRIELLE LEÃO SOUSA</Nm_Usuario>'
	cVarRet += '		<Ds_Observacao>MATERIAL SOLICITADO PELO SETOR DE MANUTENÇÃO DO SAMU 192 ES . - NOVA COTAÇÃO BASEADA NA COTAÇÃO COT19084-162</Ds_Observacao>'
	cVarRet += '		<Produtos_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>160</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>5517</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>CANALETA PVC 32X12 - 2 METROS - 5517</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>10</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>19493</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>5511</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>LAMPADA TUBULAR 24W LED BIVOLT - 5511</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>40</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '		</Produtos_Cotacao>'
	cVarRet += '	</Cotacao>'
	cVarRet += '	<Cotacao>'
	cVarRet += '		<Cd_Cotacao>COT12247-1450</Cd_Cotacao>'
	cVarRet += '		<Cd_Comprador>94862265000142</Cd_Comprador>'
	cVarRet += '		<Cd_Condicao_Pagamento>Condição de Pagamento com erro. 30 dias.</Cd_Condicao_Pagamento>'
	cVarRet += '		<Dt_Inicio_Cotacao>28/02/2023 11:32:38</Dt_Inicio_Cotacao>'
	cVarRet += '		<Dt_Fim_Cotacao>11/03/2023 00:00:00</Dt_Fim_Cotacao>'
	cVarRet += '		<Dt_Validade_Preco>26/03/2023 00:00:00</Dt_Validade_Preco>'
	cVarRet += '		<Ds_Entrega>24/12/2022;11/03/2023;</Ds_Entrega>'
	cVarRet += '		<Ds_Filiais>94862265000142;94862265000142;</Ds_Filiais>'
	cVarRet += '		<Ds_Cotacao>Geral</Ds_Cotacao>'
	cVarRet += '		<Nm_Usuario>Aline Ribeiro de Freitas</Nm_Usuario>'
	cVarRet += '		<Ds_Observacao/>'
	cVarRet += '		<Produtos_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>6878</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>1815</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>ACIDO ZOLEDRONICO 4 MG INJ - 1815</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>FRS/AMP</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>40</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>25684</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>77777</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>HIDROCLOROTIAZIDA 25MG - 77777</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UN</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>100</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>5618</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>77779</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>IPRATROPIO 0,25MG/ML 20ML - 77779</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UN</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>220</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>7501</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>77778</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>LEVOTIROXINA SODICA 25MCG CP - 77778</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UN</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>300</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>32100</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>1869</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>TAMOXIFENO 20MG CP - 1869</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>CMP</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>3000</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '		</Produtos_Cotacao>'
	cVarRet += '	</Cotacao>'
	cVarRet += '	<Cotacao>'
	cVarRet += '		<Cd_Cotacao>COT11501-1938</Cd_Cotacao>'
	cVarRet += '		<Cd_Comprador>88625686003849</Cd_Comprador>'
	cVarRet += '		<Cd_Condicao_Pagamento>Condição de Pagamento com erro. 30 dias.</Cd_Condicao_Pagamento>'
	cVarRet += '		<Dt_Inicio_Cotacao>07/03/2023 14:40:08</Dt_Inicio_Cotacao>'
	cVarRet += '		<Dt_Fim_Cotacao>13/03/2023 18:00:00</Dt_Fim_Cotacao>'
	cVarRet += '		<Dt_Validade_Preco>28/03/2023 18:00:00</Dt_Validade_Preco>'
	cVarRet += '		<Ds_Entrega>18/03/2023;</Ds_Entrega>'
	cVarRet += '		<Ds_Filiais>88625686003849;</Ds_Filiais>'
	cVarRet += '		<Ds_Cotacao>Geral</Ds_Cotacao>'
	cVarRet += '		<Nm_Usuario>ALEXANDRE DE OLIVEIRA</Nm_Usuario>'
	cVarRet += '		<Ds_Observacao/>'
	cVarRet += '		<Produtos_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>6645</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>15100</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>ISOMETEPTENO + DIPIRONA + CAFEINA DRAG - 15100</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>DRAGEA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>10</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '		</Produtos_Cotacao>'
	cVarRet += '	</Cotacao>'
	cVarRet += '	<Cotacao>'
	cVarRet += '		<Cd_Cotacao>COT10711-922</Cd_Cotacao>'
	cVarRet += '		<Cd_Comprador>60742616000160</Cd_Comprador>'
	cVarRet += '		<Cd_Condicao_Pagamento>Condição de Pagamento com erro. 30 dias.</Cd_Condicao_Pagamento>'
	cVarRet += '		<Dt_Inicio_Cotacao>09/03/2023 13:27:09</Dt_Inicio_Cotacao>'
	cVarRet += '		<Dt_Fim_Cotacao>25/03/2023 00:00:00</Dt_Fim_Cotacao>'
	cVarRet += '		<Dt_Validade_Preco>09/04/2023 00:00:00</Dt_Validade_Preco>'
	cVarRet += '		<Ds_Entrega>07/02/2023;20/03/2023;</Ds_Entrega>'
	cVarRet += '		<Ds_Filiais>60742616000160;60742616001301;</Ds_Filiais>'
	cVarRet += '		<Ds_Cotacao>Geral</Ds_Cotacao>'
	cVarRet += '		<Nm_Usuario>ELTON MESSIAS</Nm_Usuario>'
	cVarRet += '		<Ds_Observacao/>'
	cVarRet += '		<Produtos_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>7061</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>4243</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>ANLODIPINA 10 MG COMPRIMIDO - 4243</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>COMPRIMIDO</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>2</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>6665</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>66552</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>BETAMETASONA, DIPROPION. 5MG+FOSFATO 2MG AMPOLA 1ML - 66552</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>AMPOLA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>1</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>7160</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>64550</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>DIPIRIDAMOL 5 MG/ML AMPOLA 2 ML - 64550</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>AMPOLA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>2</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>25808</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>52793</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>FORMULA DE SOJA (0 A 1 ANO) 800 GR - 52793</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>LATA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>100</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>12913</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>11489</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>MUCILON DE MILHO 400 GR - 11489</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>LATA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>300</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>27918</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>1148</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>SONDA DE FOLEY SILICONIZADA 3 VIAS Nº 16 ESTERIL - 1148</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>400</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>20538</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>64075</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>TORNEIRA DE JARDIM 3/4" CROMADA C33 1148 - 64075</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>500</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '		</Produtos_Cotacao>'
	cVarRet += '	</Cotacao>'
	cVarRet += '	<Cotacao>'
	cVarRet += '		<Cd_Cotacao>COT10525-1456</Cd_Cotacao>'
	cVarRet += '		<Cd_Comprador>60742616000755</Cd_Comprador>'
	cVarRet += '		<Cd_Condicao_Pagamento>Condição de Pagamento com erro. 30 dias.</Cd_Condicao_Pagamento>'
	cVarRet += '		<Dt_Inicio_Cotacao>28/12/2022 08:20:25</Dt_Inicio_Cotacao>'
	cVarRet += '		<Dt_Fim_Cotacao>30/03/2023 00:00:00</Dt_Fim_Cotacao>'
	cVarRet += '		<Dt_Validade_Preco>18/01/2023 14:30:00</Dt_Validade_Preco>'
	cVarRet += '		<Ds_Entrega>02/01/2023;02/01/2023;02/01/2023;</Ds_Entrega>'
	cVarRet += '		<Ds_Filiais>60742616000755;60742616000755;60742616000755;</Ds_Filiais>'
	cVarRet += '		<Ds_Cotacao>SOL. 11617, 11620 e 11621 - MATERIAL HIDRÁULICO, PINTURA e FERRAGENS / TIGRE, SABONETEIRAS COLUMBUS, DECA, IMAB, NATRIELLI e ITAQUA.</Ds_Cotacao>'
	cVarRet += '		<Nm_Usuario>EDMILSON DA SILVA RAMOS</Nm_Usuario>'
	cVarRet += '		<Ds_Observacao>- NOVA COTAÇÃO BASEADA NA COTAÇÃO COT10525-1446</Ds_Observacao>'
	cVarRet += '		<Produtos_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>27419</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>13979</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>ÁGUA RAZ C/ 1 L. - 13979</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>GALÃO</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar>NATRIELLI</Ds_Complementar>'
	cVarRet += '				<Qt_Produto_Total>4</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>18631</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>3558</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>BASE DE REGISTRO DE GAVETA 3/4 - 3558</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar>DECA</Ds_Complementar>'
	cVarRet += '				<Qt_Produto_Total>5</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>27609</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>14181</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>CHUMBADOR CBA 5/16" - 14181</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>20</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>230</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>11884</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>ELEMENTO FILTRANTE EM PP 9.7/8" 5 MICRAS - 11884</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar>PAINTER OU HIDRONIX</Ds_Complementar>'
	cVarRet += '				<Qt_Produto_Total>6</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>21796</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>11231</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>ELETRODO ESAB OK - 46 3/32¨ 2,5 MM - 11231</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>QUILOGRAMA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar>ESAB</Ds_Complementar>'
	cVarRet += '				<Qt_Produto_Total>5</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>21608</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>59474</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>FECHADURA IMAB LINHA 1000 BANHEIRO - 59474</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>2</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>21608</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>59473</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>FECHADURA IMAB LINHA 1000 EXTERNA - 59473</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>10</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>230</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>60019</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>FILTRO EM POLIPROPILENO 10" 1 MICRA - 60019</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>6</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>12308</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>4400</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>FITA VEDA-ROSCA 18MM X 50 M. - 4400</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar>TIGRE</Ds_Complementar>'
	cVarRet += '				<Qt_Produto_Total>10</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>14070</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>64221</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>GAS 410º BOTIJA - 64221</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>BOTIJA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>1</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>14016</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>18010</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>GAS FREON R22 - 18010</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>QUILOGRAMA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>2</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>11457</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>52379</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>HIPOCLORITO DE SÓDIO SOLUÇÃO 10% - BB 20 LT - 52379</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>BOLBONA</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>20</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>18249</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>59111</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>SABONETEIRA MAZZO RESERVATORIO - COLUMBUS - 59111</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>20</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>32912</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>39051</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>SILICONE BRANCO ANTI-MOFO/ANTI-FUNGO 280 GRAMAS - 39051</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>4</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>17233</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>31728</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>SUPER BONDER UNIVERSAL  C/ 2 GR. - 31728</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>4</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>4133</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>27453</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>SUPORTE P/ PAPEL HIGIÊNICO ROLÃO C / 600 MTS - 27453</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>UNIDADE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>10</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>27419</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>4998</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>THINNER C/ 1000 ML. - 4998</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>FRASCO</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar>NATRIELLI OU ITAQUA</Ds_Complementar>'
	cVarRet += '				<Qt_Produto_Total>6</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '		</Produtos_Cotacao>'
	cVarRet += '	</Cotacao>'
	cVarRet += '	<Cotacao>'
	cVarRet += '		<Cd_Cotacao>COT15874-288</Cd_Cotacao>'
	cVarRet += '		<Cd_Comprador>10583920001105</Cd_Comprador>'
	cVarRet += '		<Cd_Condicao_Pagamento>Condição de Pagamento com erro. 30 dias.</Cd_Condicao_Pagamento>'
	cVarRet += '		<Dt_Inicio_Cotacao>15/02/2023 17:18:56</Dt_Inicio_Cotacao>'
	cVarRet += '		<Dt_Fim_Cotacao>22/08/2023 10:45:00</Dt_Fim_Cotacao>'
	cVarRet += '		<Dt_Validade_Preco>06/09/2023 10:45:00</Dt_Validade_Preco>'
	cVarRet += '		<Ds_Entrega>26/12/2023;</Ds_Entrega>'
	cVarRet += '		<Ds_Filiais>10583920001105;</Ds_Filiais>'
	cVarRet += '		<Ds_Cotacao>Geral</Ds_Cotacao>'
	cVarRet += '		<Nm_Usuario>ANA  KAROLINA FLORENTINO DA SILVA</Nm_Usuario>'
	cVarRet += '		<Ds_Observacao/>'
	cVarRet += '		<Produtos_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>1777</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>371</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>ABAIXADOR DE LINGUA DE MADEIRA PACOTE C/100 UNIDADES - 371</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>PACOTE</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>1</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>21943</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>406</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>LUVA CIRURGICA ESTERIL COM PO 7,0 PAR - 406</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>PAR</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>10</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '			<Produto_Cotacao>'
	cVarRet += '				<Id_Produto_Sintese>21943</Id_Produto_Sintese>'
	cVarRet += '				<Cd_Produto_Comprador>409</Cd_Produto_Comprador>'
	cVarRet += '				<Ds_Produto_Comprador>LUVA CIRURGICA ESTERIL COM PO 7,5 PAR - 409</Ds_Produto_Comprador>'
	cVarRet += '				<Ds_Unidade_Compra>PAR</Ds_Unidade_Compra>'
	cVarRet += '				<Ds_Complementar/>'
	cVarRet += '				<Qt_Produto_Total>10</Qt_Produto_Total>'
	cVarRet += '			</Produto_Cotacao>'
	cVarRet += '		</Produtos_Cotacao>'
	cVarRet += '	</Cotacao>'
	cVarRet += '</Cotacoes>'
	cVarRet += ']]></ObterCotacoesResult>'

return(cVarRet)



// pego em forum ( post de 15/02/22 devforum )
//// Local cXML := ""
//// //--Levando em conta que você já tem o objeto xml representado por oXml a sintaxe abaixo converte ele em uma string //--através do XMLSTRING e grava na variável que é passada logo à frente, que é a cXML nesse exemplo.
//// SAVE oXML XMLSTRING cXML
//// //--Depois da linha acima o texto do xml estará gravado na variável cXML
