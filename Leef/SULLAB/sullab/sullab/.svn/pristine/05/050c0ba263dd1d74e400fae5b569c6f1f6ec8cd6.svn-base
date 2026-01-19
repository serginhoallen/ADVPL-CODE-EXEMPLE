#Include "Protheus.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "Topconn.ch"
#include "common.ch"
#INCLUDE "TBICONN.CH"   
#INCLUDE "TBICODE.CH"
#Include "RPTDEF.CH"
#INCLUDE "RESTFUL.CH"
#include "fileio.ch"
//#include "xmlcsvcs.ch"
//#Include "aarray.ch"
//#Include "json.ch"

#define CRLF "" // chr(13) + Chr(10)


/*/{Protheus.doc} xWSTIT
//Posiciona no titulo e monta Json para registro da cobranca ONLINE
@author Celso Rene
@since 07/02/2019
@version 1.0
@return ${return}, ${return_description}
@param _cCliente, , descricao
@param _cLoja, , descricao
@param _cNum, , descricao
@param _cPref, , descricao
@param _cParcela, , descricao
@type function
/*/
User Function xWSTITB(_cCliente,_cLoja,_cPref,_cNum,_cParcela,_cTipo,_cNossNum,_cCodBar, _nValtit)

	Local _aArea		:= GetArea()
	Local _lRet			:= .F.

	Private _oJson 	
	Private _aRetReg	:= { .F. , "", "", 0}
	Private _cJason		:= ""

	Private _cNossoNum	:= _cNossNum
	Private	xCGC		:= ""

	//Private xNomeBanco  := "ITAU"
	//Private xNumBanco   := "3417"
	//Private xCartCob    := "109"
	//Private xAgencia    := "2938"
	//Private xDVAgencia  := ""
	//Private xCodCedente := ""
	//Private xConta      := "32950"
	//Private xDVConta    := "1"
	//Private xBanco		:= "341"


	dbSelectArea("SE1")
	dbSetOrder(1) // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                                                                                                                                                 
	If dbSeek(xFilial("SE1") + _cPref +_cNum + _cParcela + _cTipo  )

		//boleto ja gera•do 
		If (!Empty( SE1->E1_NUMBCO ))
			RestArea(_aArea)
			Return( { .T. , "Boleto gerado" , "" , 0 } )
		EndIf


		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA)


		//preparando dados para codigo de barras
		_cAgenc			:= Alltrim(xAgencia) 
		_cConta			:= xConta
		_cCarteira		:= "09"
		snn  			:= Alltrim(xAgencia) + Alltrim(xConta) + xCartCob + _cNossNum
		dvnn 			:= modulo10(snn)    // Digito verificador no Nosso Numero.
		NN 			  	:= xCartCob + _cNossNum + AllTrim(Str(dvnn)) //_cNNum
		xDvNossoNum   	:= AllTrim(Str(dvnn))

		// Calculo do fator de vencimento do titulo.
		dDtBase	   := ctod("07/10/1997")
		cFatorVencto := ""
		cFatorVencto := Str( (SE1->E1_VENCREA + 10) - dDtBase, 4 )

		_cNossoNum  := _cNossNum //_cNNum	
		//xNomeBanco  := "ITAU"
		//xNumBanco   := "3419"
		//xCartCob    := "109"
		//xAgencia    := "2938"
		//xDVAgencia  := ""
		//xCodCedente := ""
		//xConta      := "32950"
		//xDVConta    := "1"


		xCGC		 := "88484969000126" 


		//funcao para calculo do codigo de barras
		aCB := Ret_cBarra("341",xAgencia,xConta,xDVConta,xCartCob,_cNossoNum,_nValtit)
		CB := aCB[1] //_cCodBar - codigo de barras  

		/*DbSelectArea("SX6")
		DbSetOrder(1)
		If ( !dBseek("  "+"MV_XCOBAMB") )
		RecLock("SX6", .T.)
		SX6->X6_FIL    	:= "  "
		SX6->X6_VAR    	:= "MV_XCOBAMB"
		SX6->X6_TIPO   	:= "C"
		SX6->X6_DESCRIC	:= "Ambiente Cobranca - producao / teste"
		SX6->X6_CONTEUD	:= "teste"
		MsUnLock()
		EndIf  */

		_cAmbProd := Alltrim(GetMv("MV_XCOBAMB"))
		_cAmbProd := If ("teste" $ _cAmbProd,"1","2")
		
		// # - Valida se o campo E1_IDCNAB está preenchido. Necessário para o retorno do cnab.
		// Mauro - Solutio. 25/06/2019.
		If Empty(Alltrim(SE1->E1_IDCNAB))
			RecLock("SE1",.F.)
			SE1->E1_IDCNAB := GetSxeNum('SE1','E1_IDCNAB',"E1_IDCNAB"+cEmpAnt)
			ConfirmSX8()
			MsUnlock()
		Endif


		//montando Json para a aplicacao PMI
		//  Montar para o Bradesco.
		_cJason	:= '{ ' + CRLF 
		_cJason	+= ' "nuCPFCNPJ": '				+ Substr(xCGC,1,9)				+', ' + CRLF
		_cJason	+= ' "nuCPFCNPJ": '				+ Substr(xCGC,10,4) 			+', ' + CRLF
		_cJason	+= ' "ctrlCPFCNPJ": '			+ Substr(xCGC,13,2) 			+', ' + CRLF
		
		_cJason	+= ' "cdTipoAcesso": '			+ "2" 							+', ' + CRLF
		_cJason	+= ' "clubBanco": '				+ "2269651" 					+', ' + CRLF
		_cJason	+= ' "cdTipoContrato": '		+ "48" 							+', ' + CRLF
		_cJason	+= ' "nuSequenciaContrato": '	+ "124628" 						+', ' + CRLF // 0124628 (informado pelo bradesco)
		_cJason	+= ' "idProduto": '				+ _cCarteira 					+', ' + CRLF // carteira 09
		_cJason	+= ' "nuNegociacao": '			+ _cAgenc + Replicate("0",7) + _cConta +', ' + CRLF // agencia(4)+zeros(7)+conta(7)
		_cJason	+= ' "cdBanco": '				+ "237" +', ' 					+ CRLF
		_cJason	+= ' "eNuSequenciaContrato": '	+ Replicate("0",10) 			+', ' + CRLF
		_cJason	+= ' "tpRegistro": '			+ "1" 							+', ' + CRLF // Tipo de registro de boleto
		_cJason	+= ' "cdProduto": '				+ Replicate("0",8)				+', ' + CRLF // Não obrigatório
		_cJason	+= ' "nuTitulo": '				+ _cNossNum						+', ' + CRLF // Nossonumero (11, sem dígito)
		_cJason	+= ' "nuCliente": '				+ SE1->E1_IDCNAB 				+', ' + CRLF // Seunumero
		
		_cEmis  := Right(DtoS(SE1->E1_EMISSAO),2) + "." + SubStr(DtoS(SE1->E1_EMISSAO),5,2) + "." + Left(DtoS(SE1->E1_EMISSAO),4)
		_cJason	+= ' "dtEmissaoTitulo": '		+ _cEmis 						+', ' + CRLF
		_cVenc  := Right(DtoS(SE1->E1_VENCREA),2) + "-" + SubStr(DtoS(SE1->E1_VENCREA),5,2) + "-" + Left(DtoS(SE1->E1_VENCREA),4)
		_cJason	+= ' "dtVencimentoTitulo": '	+ _cVenc 						+', ' + CRLF
		
		_cJason	+= ' "tpVencimento": '			+ "0" 							+', ' + CRLF
		_cJason	+= ' "vlNominalTitulo": '		+ STRZERO(_nValtit * 100,17)	+', ' + CRLF
		_cJason	+= ' "cdEspecieTitulo": '		+ "01" 							+', ' + CRLF // Confirmar
		_cJason	+= ' "tpProtestoAutomaticoNegativacao": '	+ "00" +', ' 		+ CRLF // (Não disponível para o Registro Online)
		_cJason	+= ' "prazoProtestoAutomaticoNegativacao": '	+ Replicate("0",3) +', ' + CRLF // (Não disponível para o Registro Online)
		_cJason	+= ' "controleParticipante": '	+ Space(25) 					+', ' + CRLF // Não obrigatório. 
		_cJason	+= ' "cdPagamentoParcial": '	+ "0" +', ' 					+ CRLF // ( Indicador de pagamento parcial, segundo regra da nova Plataforma de Cobrança) (Campo não disponível para o registro online)
		_cJason	+= ' "qtdePagamentoParcial": '	+ Replicate("0",3) 				+', ' + CRLF // Quantidade de Pagamentos Parciais Obrigatório se cdPagamentoParcial = ‘S’
		_cJason	+= ' "percentualJuros": '		+ "00450000"					+', ' + CRLF // Percentual, não obrigatório. 
		_cJason	+= ' "vlJuros": '				+ Replicate("0",17)				+', ' + CRLF
		_cJason	+= ' "qtdeDiasJuros": '			+ "01" 							+', ' + CRLF // Confirmar
		_cJason	+= ' "percentualMulta": '		+ Replicate("0",8) 				+', ' + CRLF // Percentual de multa
		_cJason	+= ' "vlMulta": '				+ Replicate("0",17) 			+', ' + CRLF
		_cJason	+= ' "qtdeDiasMulta": '			+ Replicate("0",3)  			+', ' + CRLF
		_cJason	+= ' "percentualDesconto1": '	+ Replicate("0",8) 				+', ' + CRLF
		_cJason	+= ' "vlDesconto1": '			+ Replicate("0",17) 			+', ' + CRLF
		_cJason	+= ' "dataLimiteDesconto1": '	+ Space(10) 					+', ' + CRLF
		_cJason	+= ' "percentualDesconto2": '	+ Replicate("0",8) 				+', ' + CRLF
		_cJason	+= ' "vlDesconto2": '			+ Replicate("0",17) 			+', ' + CRLF
		_cJason	+= ' "dataLimiteDesconto2": '	+ Space(10) 					+', ' + CRLF 
		_cJason	+= ' "percentualDesconto3": '	+ Replicate("0",8) 				+', ' + CRLF 
		_cJason	+= ' "vlDesconto3": '			+ Replicate("0",17) 			+', ' + CRLF
		_cJason	+= ' "dataLimiteDesconto3": '	+ Space(10) 					+', ' + CRLF
		_cJason	+= ' "prazoBonificacao": '		+ "0" 							+', ' + CRLF
		_cJason	+= ' "percentualBonificacao": '	+ Replicate("0",8) 				+', ' + CRLF
		_cJason	+= ' "vlBonificacao": '			+ Replicate("0",17) 			+', ' + CRLF
		_cJason	+= ' "dtLimiteBonificacao": '	+ Space(10) 					+', ' + CRLF
		_cJason	+= ' "vlAbatimento": '			+ Replicate("0",17) 			+', ' + CRLF
		_cJason	+= ' "vlIOF": '					+ Replicate("0",17) 			+', ' + CRLF
		_cJason	+= ' "nomePagador": '			+ SA1->A1_NOME 					+', ' + CRLF
		_cJason	+= ' "logradouroPagador": '		+ Left(SA1->A1_END,40) 			+', ' + CRLF
		_cJason	+= ' "nuLogradouroPagador": '	+ Space(10) 					+', ' + CRLF
		_cJason	+= ' "complementoLogradouroPagador": '	+ Space(15) 			+', ' + CRLF
		_cJason	+= ' "cepPagador": '			+ Substr(Alltrim(SA1->A1_CEP),1,5) +', ' + CRLF
		_cJason	+= ' "complementoCepPagador": '	+ Substr(Alltrim(SA1->A1_CEP),6,3) +', ' + CRLF
		_cJason	+= ' "bairroPagador": '			+ Left(SA1->A1_BAIRRO,40) 		+', ' + CRLF
		_cJason	+= ' "municipioPagador": '		+ Left(SA1->A1_MUN,30) 			+', ' + CRLF
		_cJason	+= ' "ufPagador": '				+ SA1->A1_EST 					+', ' + CRLF
		_cJason	+= ' "cdIndCpfcnpjPagador": '	+ IIf(SA1->A1_PESSOA=="J","2","1") +', ' + CRLF
		_cJason	+= ' "nuCpfcnpjPagador": '		+ STRZERO(val(SA1->A1_CGC),14) 	+', ' + CRLF
		_cJason	+= ' "endEletronicoPagador": '	+ Left(SA1->A1_EMAIL,70) 		+', ' + CRLF
		_cJason	+= ' "nomeSacadorAvalista": '	+ Space(40) 					+', ' + CRLF
		_cJason	+= ' "logradouroSacadorAvalista": '	+ Space(40) 				+', ' + CRLF
		_cJason	+= ' "nuLogradouroSacadorAvalista": '	+ Space(10) 			+', ' + CRLF
		_cJason	+= ' "complementoLogradouroSacadorAvalista": '	+ Space(15) 	+', ' + CRLF
		_cJason	+= ' "cepSacadorAvalista": '	+ Space(5) 						+', ' + CRLF
		_cJason	+= ' "complementoCepSacadorAvalista": '	+ Space(3) 				+', ' + CRLF
		_cJason	+= ' "bairroSacadorAvalista": '	+ Space(40) 					+', ' + CRLF
		_cJason	+= ' "municipioSacadorAvalista": '	+ Space(40)					+', ' + CRLF
		_cJason	+= ' "ufSacadorAvalista": '		+ Space(2)						+', ' + CRLF
		_cJason	+= ' "cdIndCpfcnpjSacadorAvalista": '	+ "0"					+', ' + CRLF
		_cJason	+= ' "nuCpfcnpjSacadorAvalista": '	+ Replicate("0",14) 		+', ' + CRLF
		_cJason	+= ' "endEletronicoSacadorAvalista": '	+ Space(70)				+ CRLF
		_cJason += ' } ' + CRLF

		
		
		/*
		_cJason	:= '{ ' + CRLF 
		_cJason	+= ' "tipo_ambiente": '+ _cAmbProd +', ' + CRLF //1 = teste / 2 = producao
		_cJason	+= ' "tipo_registro": 1, ' + CRLF
		_cJason	+= ' "tipo_cobranca": 1, ' + CRLF
		_cJason += ' "tipo_produto": "00006", ' + CRLF
		_cJason += ' "subproduto": "00008",  ' + CRLF
		_cJason += ' "beneficiario": { ' + CRLF
		_cJason += ' "cpf_cnpj_beneficiario": "' + xCGC + '", ' + CRLF
		_cJason += ' "agencia_beneficiario": "'+ Alltrim(xAgencia) +'", ' + CRLF
		_cJason += ' "conta_beneficiario": "' + STRZERO(val(xConta),7) +'", ' + CRLF
		_cJason += ' "digito_verificador_conta_beneficiario": "'+ xDVConta +'" ' + CRLF
		_cJason += ' }, ' + CRLF

		_cAceit := "N" //Posicione( "SEE",1,xFilial("SEE") + xBanco + xAgencia + xConta, "EE_ACEITE" )
		_cJason += ' "titulo_aceite": "' + _cAceit + '", ' + CRLF 
		_cJason += ' "pagador": { ' + CRLF
		_cJason += ' "cpf_cnpj_pagador": "' + STRZERO(val(SA1->A1_CGC),14) + '", ' + CRLF
		_cJason += ' "nome_pagador": "' + Left(SA1->A1_NOME,30) + '", ' + CRLF
		_cJason += ' "logradouro_pagador": "' + Left(SA1->A1_END,40) + '", ' + CRLF
		_cJason += ' "cidade_pagador": "' + Left(SA1->A1_MUN,20) + '", ' + CRLF
		_cJason += ' "uf_pagador": "' + SA1->A1_EST + '", ' + CRLF
		_cJason += ' "cep_pagador": "' + SA1->A1_CEP+ '" ' + CRLF
		_cJason += ' }, ' + CRLF
		_cJason += ' "tipo_carteira_titulo": "' + xCartCob + '" , ' + CRLF   //109 
		_cJason += ' "moeda": { ' //+ CRLF
		_cJason += ' "codigo_moeda_cnab": "09"  ' + CRLF 
		_cJason += ' }, ' + CRLF
		_cJason += ' "nosso_numero": "' + _cNossNum + '", ' + CRLF
		_cJason += ' "digito_verificador_nosso_numero": "' + cValtoChar(dvnn)  + '", ' + CRLF
		_cJason += ' "codigo_barras": "'+ CB  + '",'+ CRLF  

		_cVenc  := Left(DtoS(SE1->E1_VENCREA),4) + "-" + SubStr(DtoS(SE1->E1_VENCREA),5,2) + "-" + Right(DtoS(SE1->E1_VENCREA),2) 
		_cJason += ' "data_vencimento": "' + _cVenc + '", ' + CRLF
		_cJason += ' "valor_cobrado": "' + STRZERO(_nValtit * 100,17) + '", ' + CRLF //00000000000015000
		_cJason += ' "seu_numero": "' + Right(SE1->E1_NUM,7) + " " + SE1->E1_PARCELA + '", ' + CRLF //SE1->E1_IDCNAB
		_cJason += ' "especie": "01", ' + CRLF

		_cEmis  := Left(DtoS(SE1->E1_EMISSAO) ,4) + "-" + SubStr(DtoS(SE1->E1_EMISSAO) ,5,2) + "-" + Right(DtoS(SE1->E1_EMISSAO) ,2)
		_cJason += ' "data_emissao": "' + _cEmis +  '", ' + CRLF

		_cJason += ' "tipo_pagamento": 3,'+ CRLF
		_cJason += ' "indicador_pagamento_parcial": "false", ' + CRLF


		//protestos
		_cProtesto := Posicione("SA1",1,xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA,"A1_PROTESTO")
		If (_cProtesto == "1") //1=SIM/2=NAO
			_cVencP := Left(DtoS(SE1->E1_VENCREA + 1),4) + "-" + SubStr(DtoS(SE1->E1_VENCREA + 1),5,2) + "-" + Right(DtoS(SE1->E1_VENCREA + 1),2)
			_cJason += ' "instrucao_cobranca_1": "09",'+ CRLF //PROTESTAR (envia ao cartório após quantidade_dias dias úteis ou corridos
			_cJason += ' "data_instrucao_1": "' + _cVencP + '" ,' + CRLF
			_cJason += ' "quantidade_dias_1": 8,'+ CRLF
			_cMensPro := "O BOLETO SERÁ PROTESTADO EM 7 DIAS APÓS O VENCIMENTO."
		Else
			_cJason += ' "instrucao_cobranca_1": "10",'+ CRLF //Não protestar (inibe protesto, quando houver)
			_cMensPro := ""
		EndIf


		//juros
		_cVencJM  := Left(DtoS(SE1->E1_VENCREA + 1),4) + "-" + SubStr(DtoS(SE1->E1_VENCREA + 1),5,2) + "-" + Right(DtoS(SE1->E1_VENCREA + 1),2)
		_cJason += ' "juros": { ' + CRLF
		_cJason += ' "data_juros":  "' + _cVencJM + '" ,' + CRLF
		_cJason += ' "tipo_juros": 8 ,' + CRLF  //Percentual mensal para incidência de juros após um dia útil da Data de Vencimento
		////_nvJuros:= Round((_nValtit * 1 ) /100,2)
		////_cJason += ' "valor_juros": "' + STRZERO(_nvJuros * 100,17) + '", ' + CRLF
		_cJason += ' "percentual_juros": "000000450000" ' + CRLF   //MV_XCOBJUR
		_cJason += ' }, ' + CRLF


		//_cJason +=  ' "juros": { "tipo_juros": 5  },' 
		_cJason += ' "multa": { "tipo_multa": 3  },' 


		//multa
		//_cJason += ' "multa": { ' + CRLF
		//_cJason += ' "data_multa": "' +_cVencJM + '" , '+ CRLF
		//_cJason += ' "tipo_multa": 2 , ' + CRLF
		////_nvMulta:= Round((_nValtit * 1 ) /100,2)
		////_cJason += ' "valor_multa": "' + STRZERO(_nvMulta * 100,17) + '", ' + CRLF
		//_cJason += ' "percentual_multa": "000001500000" ' + CRLF //MV_XCOBMUL
		//_cJason += ' }, ' + CRLF

		_cJason += ' "grupo_desconto": [{ ' + CRLF
		_cJason += ' "tipo_desconto": 0 ' + CRLF
		_cJason += '  }], ' + CRLF
		_cJason += ' "recebimento_divergente": { ' + CRLF
		_cJason += ' "tipo_autorizacao_recebimento": "1" ' + CRLF
		_cJason += ' } ' + CRLF
		_cJason += ' } ' + CRLF 
		*/
		/*
		If FWJsonDeserialize(_cJason,@_oJson)
			//transformou a string do Json em um objeto

			_cTokAcess := u_ReqToken() //requisitando token

			_aRetReg := u_RegBoleto(_cTokAcess)    //transmitindo boleto

			If _aRetReg[1] == .T. //sucesso no retistro
				dbSelectArea("SE1")
				RecLock("SE1", .F.)
				SE1->E1_CODBAR := _aRetReg[3]:CODIGO_BARRAS
				SE1->E1_CODDIG := _aRetReg[3]:NUMERO_LINHA_DIGITAVEL
				SE1->(MsUnlock())
			EndIf

			GravaZE9( _aRetReg[1] ) //gravando registro na tabela de Log ZE9.

			_aRetReg[4] := ZE9->(RECNO()) 

		Else 
			//problema ao transformar a string do Json em um objeto
		EndIF
		*/
	EndIf


	RestArea(_aArea)


Return(_aRetReg)



/*/{Protheus.doc} ReqToken
//Busca requisicao Token para transmitir boleto
@author Celso Rene
@since 13/03/2019
@version 1.0
@type function
/*/
User Function ReqToken()

	Local _cURL		:= ""
	Local nTimeOut 	:= 120
	Local aHeadOut 	:= {}
	Local cHeadRet 	:= ""
	Local cPostRet 	:= ""
	Local _oJRet
	Local _cRet		:= ""


	_cURL		:= Alltrim(GetMv("MV_XENDPRO"))
	_cAutoriz	:= Alltrim(GetMv("MV_XAUTORI"))

	aadd(aHeadOut,"Authorization: Basic "+ _cAutoriz)
	aadd(aHeadOut,"Content-Type: application/x-www-form-urlencoded")

	_cPost := "scope=readonly&grant_type=client_credentials"


	cPostRet := HTTPsPost( _cURL, "","" , "", "", _cPost, nTimeOut, aHeadOut, @cHeadRet ,.T.)

	If ( Empty( cPostRet ) )
		conout( "Fail HTTPSPost - protocolo:token" )
	Else
		FWJsonDeserialize(cPostRet,@_oJRet)
		conout( "OK HTTPSPost - protocolo:token" )
		varinfo( "WebPage", cPostRet )
		_cRet := _oJRet:ACCESS_TOKEN
	EndIf


Return(_cRet)



/*/{Protheus.doc} RegBoleto
//Registrando boleto
@author Celso Rene
@since 13/03/2019
@version 1.0
@type function
/*/
User Function RegBoleto(_cReq)

	Local _cURL2 		:= "https://gerador-boletos.itau.com.br/router-gateway-app/public/codigo_barras/registro"
	Local _cChavItau	:= ""
	Local nTimeOut2 	:= 120
	Local aHeadOut2 	:= {}
	Local cHeadRet2 	:= ""
	Local cPostRet2		:= ""
	Local _cRet2		:= ""
	Local _aRegistro	:= { .F. , "", "", 0} 
	Local _cMens		:= ""

	Private _oJRet2


	/*DbSelectArea("SX6")
	DbSetOrder(1)
	If ( !dBseek("  "+"MV_XENDREG") )
	RecLock("SX6", .T.)
	SX6->X6_FIL    	:= "  "
	SX6->X6_VAR    	:= "MV_XENDREG"
	SX6->X6_TIPO   	:= "C"
	SX6->X6_DESCRIC	:= "Endereco registros boletos itau"
	SX6->X6_CONTEUD	:= "https://gerador-boletos.itau.com.br/router-gateway-app/public/codigo_barras/registro"
	MsUnLock()
	EndIf   

	DbSelectArea("SX6")
	DbSetOrder(1)
	If ( !dBseek("  "+"MV_XITAU") )
	RecLock("SX6", .T.)
	SX6->X6_FIL    	:= "  "
	SX6->X6_VAR    	:= "MV_XITAU"
	SX6->X6_TIPO   	:= "C"
	SX6->X6_DESCRIC	:= "itau chave"
	SX6->X6_CONTEUD	:= "9a6a013b-54df-49a5-bf99-f674761f5775"
	MsUnLock()
	EndIf  */


	_cURL2 		:= Alltrim(GetMv("MV_XENDREG"))
	_cChavItau	:= Alltrim(GetMv("MV_XITAU"))	


	aadd(aHeadOut2,"Accept: application/vnd.itau")
	aadd(aHeadOut2,"access_token: "+ _cReq)
	aadd(aHeadOut2,"itau-chave: "+ _cChavItau)
	aadd(aHeadOut2,"identificador: " + xCGC + "") //CGC cadastro - Cobranca Itau //15347566000161
	//aadd(aHeadOut2,"content-type: application/json") 

	//_cJson2	:= '{"tipo_ambiente": 1,"tipo_registro": 1,"tipo_cobranca": 1,"tipo_produto": "00006","subproduto": "00008","beneficiario": {"cpf_cnpj_beneficiario": "12345678000100","agencia_beneficiario": "1500","conta_beneficiario": "0005206","digito_verificador_conta_beneficiario": "1"},"titulo_aceite": "S","pagador": {"cpf_cnpj_pagador": "99916320004","nome_pagador": "CELSO RENE","logradouro_pagador": "RUADOPAGADOR","cidade_pagador": "BARRA DO RIBEIRO","uf_pagador": "RS","cep_pagador": "96790000"},"tipo_carteira_titulo": "109","moeda": {"codigo_moeda_cnab": "09"},"nosso_numero": "12345678","digito_verificador_nosso_numero": "1","data_vencimento": "2016-12-31","valor_cobrado": "00000000000015000","especie": "01","data_emissao": "2016-11-21","tipo_pagamento": 3,"indicador_pagamento_parcial": "false","juros": {"tipo_juros": 5},"multa": {"tipo_multa": 3},"grupo_desconto": [{"tipo_desconto": 0}],"recebimento_divergente": {"tipo_autorizacao_recebimento": "1"}}'   

	_cPost2 := _cJason

	cPostRet2 := HTTPsPost( _cURL2, "","" , "", "",   _cPost2 , nTimeOut2, aHeadOut2, @cHeadRet2 ,.T. )


	If Empty( cPostRet2 )
		conout( "Fail HTTPSPost2 - Reg:Boleto Itau" )
	ElseIf !("200 OK" $ cHeadRet2)
		FWJsonDeserialize(cPostRet2,@_oJRet2)
		conout( "OK HTTPSPost2 - Reg falha: Boleto Itau" )
		//varinfo( "WebPage", cPostRet2 )
		//If (type("_oJRet2") <> "U" .and. _oJRet2:CODIGO == "validation_error")
			_cMens := ""
			/*For _x:= 1 to Len(_oJRet2:CAMPOS)
				_cMens += If (_cMens == "", DecodeUtf8(_oJRet2:CAMPOS[_x]:CAMPO,"cp1252") +  " = " + cValtoChar(_oJRet2:CAMPOS[_x]:VALOR), " , " +  DecodeUtf8(_oJRet2:CAMPOS[_x]:CAMPO,"cp1252") + " = " + cValtoChar(_oJRet2:CAMPOS[_x]:VALOR) )
			Next _x
			_cMens := DecodeUtf8(_cMens, "cp1252")*/
			_cMens := DecodeUtf8(cPostRet2,"cp1252")
			_aRegistro:= { .F. , _cMens , "" , 0 }
		//ElseIf ( type("_oJRet2") <> "U" .and.  "inválido" $ DecodeUtf8(_oJRet2:MENSAGEM, "cp1252") )
			//_aRegistro:= { .F. , DecodeUtf8(_oJRet2:MENSAGEM ,"cp1252") , "" , 0 }		
		//ElseIf (type("_oJRet2") == "U" )
			//_aRegistro:= { .F. , DecodeUtf8(cPostRet2,"cp1252") , "" , 0 }		
		//EndIf	
	ElseIf ("200 OK" $ cHeadRet2)
		FWJsonDeserialize(cPostRet2,@_oJRet2)
		conout( "OK HTTPSPost2 - Reg: Boleto Itau" )
		_nSub := At( "Set-Cookie:" ,cHeadRet2 ) + 12
		_cRegistro 	:= Substring(cHeadRet2,_nSub,85)
		_aRegistro	:= { .T. , _cRegistro , _oJRet2 , 0 , cPostRet2}
	EndIf

	If ( type("cPostRet2") <> "U" .and. Empty(_aRegistro[2]) )
		_aRegistro[2] := cPostRet2
	EndIf


Return(_aRegistro)



/*/{Protheus.doc} GravaZE9
//Grava registros da funcao ZE9
@author Celso Rene
@since 20/03/2019
@version 1.0
@type function
/*/
Static Function GravaZE9(_lRZE9)

	//Local _lRZE9	:= .F.

	dbSelectArea("ZE9")
	RecLock("ZE9", .T.)

	If (_lRZE9 == .T. )  //sucesso no registro

		ZE9->ZE9_FILIAL := xFilial("ZE9")
		ZE9->ZE9_PREFIX	:= SE1->E1_PREFIXO
		ZE9->ZE9_NUM	:= SE1->E1_NUM
		ZE9->ZE9_PARCEL	:= SE1->E1_PARCELA		
		ZE9->ZE9_TIPO   := SE1->E1_TIPO
		ZE9->ZE9_EMIS	:= SE1->E1_EMISSAO
		ZE9->ZE9_VENCR	:= StoD(strtran(_aRetReg[3]:VENCIMENTO_TITULO,"-","")) //SE1->E1_VENCREA
		ZE9->ZE9_VALOR	:= SE1->E1_SALDO
		ZE9->ZE9_CLIENT := SE1->E1_CLIENTE
		ZE9->ZE9_LOJA	:= SE1->E1_LOJA
		ZE9->ZE9_NOSNUM := _aRetReg[3]:NOSSO_NUMERO //_cNossoNum 
		ZE9->ZE9_DIGVER := cValtoChar(dvnn)
		ZE9->ZE9_CODBAR	:= SE1->E1_CODBAR
		ZE9->ZE9_CODDIG := SE1->E1_CODDIG
		ZE9->ZE9_DATAWS	:= date()
		ZE9->ZE9_HORAWS := Left(Time(),5)
		ZE9->ZE9_USER	:= cUserName
		ZE9->ZE9_JSONENV:= _cJason
		ZE9->ZE9_JSONRET:= _aRetReg[5]
		ZE9->ZE9_IDWS	:= _aRetReg[2]
		ZE9->ZE9_PROTOC := _cTokAcess
		ZE9->ZE9_OCORRE := "01"
		ZE9->ZE9_CGCBEN := _aRetReg[3]:BENEFICIARIO:CPF_CNPJ_BENEFICIARIO
		ZE9->ZE9_AGBEN  := _aRetReg[3]:BENEFICIARIO:AGENCIA_BENEFICIARIO
		ZE9->ZE9_CCBEN  := _aRetReg[3]:BENEFICIARIO:CONTA_BENEFICIARIO

	Else  //falha no registro

		ZE9->ZE9_FILIAL := xFilial("ZE9")
		ZE9->ZE9_PREFIX	:= SE1->E1_PREFIXO
		ZE9->ZE9_NUM	:= SE1->E1_NUM
		ZE9->ZE9_PARCEL	:= SE1->E1_PARCELA	
		ZE9->ZE9_TIPO   := SE1->E1_TIPO	
		ZE9->ZE9_EMIS	:= SE1->E1_EMISSAO
		ZE9->ZE9_VENCR	:= SE1->E1_VENCREA
		ZE9->ZE9_VALOR	:= SE1->E1_SALDO
		ZE9->ZE9_CLIENT := SE1->E1_CLIENTE
		ZE9->ZE9_LOJA	:= SE1->E1_LOJA
		ZE9->ZE9_NOSNUM := _cNossoNum + cValtoChar(dvnn) //nosso numero + digito verificador 
		ZE9->ZE9_DIGVER := cValtoChar(dvnn)
		ZE9->ZE9_CODBAR	:= ""
		ZE9->ZE9_CODDIG := ""
		ZE9->ZE9_DATAWS	:= date()
		ZE9->ZE9_HORAWS := Left(Time(),5)
		ZE9->ZE9_USER	:= cUserName
		ZE9->ZE9_JSONENV:= _cJason
		ZE9->ZE9_JSONRET:= _aRetReg[2]
		ZE9->ZE9_IDWS	:= ""
		ZE9->ZE9_PROTOC := _cTokAcess
		ZE9->ZE9_OCORRE := "00"
		ZE9->ZE9_CGCBEN := xCGC
		ZE9->ZE9_AGBEN  := xAgencia
		ZE9->ZE9_CCBEN  := xConta

	EndIf

	ZE9->(MsUnlock())


Return()



/*/{Protheus.doc} xCadZE9
//Rotina de visualizacoes dos cadastros relaizados na tabela ZE9
@author Celso Rene
@since 20/03/2019
@version 1.0
@type function
/*/
User Function xCadZE9(_lOpc)

	default _lOpc := .F.

	Private oBrw
	Private aHead		:= {}
	Private cCadastro	:= "ZE9"


	   oBrw := FWMBrowse():New()

	aRotina := {}

	AADD(aRotina, {"Visualizar"	, "AxVisual"  	, 0	, 2 })
	//AADD(aRotina, {"Excel"	,"u_EXPZZX()" 	, 0 , 3 })

	DbSelectArea("SX3")
	dbsetorder(1)
	DbSeek("ZE9")
	While SX3->(!Eof()).And.(SX3->X3_ARQUIVO=="ZE9")

		If X3USO(X3_USADO)
			Aadd(aHead,{ AllTrim(X3_TITULO), X3_CAMPO, X3_PICTURE,X3_TAMANHO, X3_DECIMAL,"AllwaysTrue()",X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT } )
		Endif

		SX3->(dbSkip())

	End

	dbSelectArea("ZE9")
	dbgotop()

	oBrw:SetAlias("ZE9")

	If (_lOpc)
		SET FILTER TO (ZE9->ZE9_CLIENT = SE1->E1_CLIENTE .and. ZE9->ZE9_LOJA = SE1->E1_LOJA .and. ZE9->ZE9_PREFIX = SE1->E1_PREFIXO;
		.and. ZE9->ZE9_PARCEL = SE1->E1_PARCELA .and. ZE9->ZE9_NUM = SE1->E1_NUM )  
	EndIf


	oBrw:AddLegend("'01' $ ZE9_OCORRE","GREEN","Transmitido") 
	oBrw:AddLegend("'01' # ZE9_OCORRE","RED","Falha Transmissão") 
	oBrw:SetFields(aHead)
	oBrw:SetDescription( "Registro Boleto Online" )
	oBrw:Activate()


Return()



/*/{Protheus.doc} Modulo10
//Calculo digiro verificador nosso numero
@author Celso
@since 21/03/2019
@version 1.0
@type function
/*/
Static Function Modulo10( cData )

	Local L, D, P, N := 0

	L := Len( cData )
	D := 0
	P := 2
	N := 0

	Do While L > 0
		N := ( Val( SubStr( cData, L, 1 ) ) * P )
		If N > 9
			D := D + ( N - 9 )
		Else
			D := D + N
		Endif
		If P = 2
			P := 1
		Elseif P = 1
			P := 2
		EndIf
		L := L - 1
	EndDo

	D := Mod( D, 10 )
	D := 10 - D

	If D == 10
		D := 0
	Endif


Return( D )		


/*/{Protheus.doc} Mod11CB
Modulo 11 com base 9 (codigo de barras Itau).
@type function
@author Celso Rene
@since 22/03/2019
@version 1.0
/*/

Static Function Mod11CB(cData)

	Local CBL, CBD, CBP := 0

	CBL := Len(cdata)
	CBD := 0
	CBP := 1

	Do While CBL > 0
		CBP := CBP + 1
		CBD := CBD + ( Val( SubStr( cData, CBL, 1 ) ) * CBP )
		If CBP = 9
			CBP := 1
		End
		CBL := CBL - 1
	EndDo

	_nCBResto := mod( CBD, 11 )  //Resto da divisao.

	CBD := 11 - _nCBResto
	If ( CBD == 0 .Or. CBD == 1 .Or. CBD == 10 .Or. CBD == 11 )
		CBD := 1
	End


Return(CBD)



/*/{Protheus.doc} Ret_cBarra
Retorna a linha digitavel, linha do codigo barras e nossonumero.
@type function
@author Celso Rene
@since 19/03/2019
@version 1.0
@param cBanco, character, (Descricao do parametro)
@param cAgencia, character, (Descricao do parametro)
@param cConta, character, (Descricao do parametro)
@param cDacCC, character, (Descricao do parametro)
@param cCarteira, character, (Descricao do parametro)
@param cNroDoc, character, (Descricao do parametro)
@param nValor, numErico, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function Ret_cBarra(cBanco,cAgencia,cConta,cDacCC,cCarteira,cNroDoc,nValor)

	Local bldocnufinal := IIf(xBanco == '033',Strzero( Val(cNroDoc), 12), AllTrim(cNroDoc) )
	Local blvalorfinal := StrZero( nValor * 100, 10 )
	Local dvnn         := 0
	Local dvcb         := 0
	Local dv           := 0
	Local NN           := ''
	Local RN           := ''
	Local CB           := ''
	Local s            := ''
	Local dDtBase	   := ctod("07/10/1997")
	Local cFatorVencto := ""

	// Calculo do fator de vencimento do titulo.
	cFatorVencto := Str( (SE1->E1_VENCREA ) - dDtBase, 4 ) //Str( (dDataBase + 10) - dDtBase, 4 )

	// Montagem do Nosso Numero.
	If	xBanco = "341"

		snn  := Alltrim(xAgencia) + SubStr(xConta,1,5) + cCarteira + bldocnufinal     // Agencia + Conta + Carteira + Nosso Numero.
		dvnn := modulo10(snn)    // Digito verificador no Nosso Numero.
		NN   := cCarteira + BlDocNuFinal + AllTrim(Str(dvnn))
		xDvNossoNum := AllTrim(Str(dvnn))

	ElseIf	xBanco = "237"

		snn  := cCarteira + bldocnufinal  // Nosso Numero.
		dvnn := ModSaf(cCarteira + snn)  // Digito verificador no Nosso Numero.
		NN   := cCarteira + BlDocNuFinal + AllTrim(dvnn)
		xDvNossoNum := AllTrim(dvnn)

	ElseIf	xBanco = "033"

		snn  := bldocnufinal     // Nosso Numero.
		dvnn := Mod11_033(snn)    // Digito verificador no Nosso Numero.
		NN   := BlDocNuFinal + AllTrim( Str( dvnn ) )
		xDvNossoNum := AllTrim( Str( dvnn ) )

	EndIf

	// Montagem dos dados para o codigo de barras.
	If 	xBanco = "341" // Itau

		scb  := cBanco + "9" + cFatorVencto + blvalorfinal + NN + Alltrim(cAgencia) + Alltrim(cConta) + cDacCC + "000"
		dvcb := mod11CB(scb)	// Digito verificador do codigo de barras.
		CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)

	ElseIf 	xBanco = "237" // Bradesco.

		scb  := cBanco + "9" + cFatorVencto + blvalorfinal + Strzero(Val(cAgencia),4) + cCarteira + cNroDoc + StrZero(Val(cConta),7) + "0"
		dvcb := mod11CB(scb)	// Digito verificador do codigo de barras.
		CB   := SubStr(scb,1,4) + AllTrim(Str(dvcb)) + SubStr(scb,5,39)

	ElseIf 	xBanco = "033" // Itau.

		scb  := cBanco + "9" + cFatorVencto + blvalorfinal + "9" + xCodCedente + NN + "0" + cCarteira
		dvcb := Mod11CB_033( scb )	// Digito verificador do codigo de barras.
		CB   := SubStr( scb, 1, 4 ) + AllTrim( Str( dvcb ) ) + SubStr( scb, 5, 39 )

	EndIf

	// Montagem da linha digitavel.
	If 	xBanco = "341" // Itau.

		srn := cBanco + "9" + cCarteira + SubsTr(BlDocNuFinal,1,2)
		dv := modulo10(srn)
		RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
		srn := SubsTr(bldocnuFinal,3) + (AllTrim(Str(DvNN))) + SubsTr(cAgencia,1,3) // Posicao 6 a 15 do campo livre.
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
		srn := SubsTr(cAgencia,4,1) + cConta + cDacCC + "000" // Posicao 16 a 25 do campo livre.
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5)+AllTrim(Str(dv)) + ' '
		RN := RN + AllTrim(Str(dvcb)) + ' '
		RN := RN + cFatorVencto + StrZero((nValor * 100),10)

	ElseIf 	xBanco = "237" // Bradesco.

		srnX := xBanco +"9"+ Left(xAgencia,4) + xCartCob + Left(xNossoNum,11) + Left(xCodCedente,7) + "0"
		campo1 := Left( srnX, 9 )
		dv1 := AllTrim( Str( modulo10( campo1 ) ) )
		campo2 := SubStr( srnX, 10, 10 )
		dv2 := AllTrim( Str( modulo10( campo2 ) ) )
		campo3 := Right( srnX, 10 )
		dv3 := AllTrim( Str( modulo10( campo3 ) ) )
		Campo1 := Left( Campo1, 5 ) +"."+ SubStr( Campo1, 6, 4 ) + dv1
		Campo2 := Left( Campo2, 5 ) +"."+ SubStr( Campo2, 6, 5 ) + dv2
		Campo3 := Left( Campo3, 5 ) +"."+ SubStr( Campo3, 6, 5 ) + dv3
		Campo4 := AllTrim( Str( dvcb ) ) +"  "+ cFatorVencto + StrZero( ( nValor * 100 ), 10 )
		RN := Campo1 + " " + Campo2 + " " + Campo3 + "  " + Campo4

	ElseIf 	xBanco = "033" // Santander.

		srn := cBanco + "99" + Left( xCodCedente, 4 )
		dv := modulo10(srn)
		RN := SubStr(srn, 1, 5) + '.' + SubStr(srn,6,4) + AllTrim(Str(dv)) + ' '
		srn := Right( xCodCedente, 3 ) + Left(NN,7)
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
		srn := SubsTr(NN,8) + "0" + xCartCob
		dv := modulo10(srn)
		RN := RN + SubStr(srn,1,5) + '.' + SubStr(srn,6,5) + AllTrim(Str(dv)) + ' '
		RN := RN + AllTrim(Str(dvcb)) + ' '
		RN := RN + cFatorVencto + StrZero((nValor * 100),10)

	EndIf


Return({CB,RN,NN})

/*/{Protheus.doc} ModSaf
Modulo 11 com base 7.
@type function
@author Celso Rene
@since 29/042019
@version 1.0
@param cData, character, (Descricao do parametro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Static Function ModSaf(cData)

	Local L, D, P := 0

	L := Len(AllTrim(cdata))
	D := 0
	P := 1
	DV:= " "
	nResto := 0

	Do While L > 0

		P := P + 1
		D := D + (Val(SubStr(cData, L, 1)) * P)
		If P = 7  // Volta para o inicio, ou seja comeca a multiplicar por 2,3,4...
			P := 1
		End
		L := L - 1
	EndDo

	nResto := mod(D,11)  // Resto da divisao.

	If 		nResto = 0
		DV := "0"
	ElseIf	nResto = 1
		DV := "P"
	Else
		DV := (11 - nResto)
		DV := AllTrim(Str(DV))
	EndIf


Return(DV)