#include "protheus.ch"
#include "totvs.ch"
#include "tbiconn.ch"
#include "restful.ch"
#Include "XMLXFUN.CH"

#DEFINE _sEnter  CHR(13)+CHR(10)


/*--------------------------------------------------------------------------------------------------*
| Func:  DWPB2B01()                                                      							|
| Autor: Valmor Marchi                                              								|
| Data:  05/05/2020                                                   								|
| Desc:  Webservice RESTFUL de integração de CLIENTES vindos do B2B da Unilever 					|
|		 (Infracommerce)																			|
|		 Endpoint: https://api.diwibom.com.br:9910/CUSTOMERSERVICES.apw						    	|
|		 																							|
| Alterações .:  /                                                            						|
*--------------------------------------------------------------------------------------------------*/

WSRESTFUL CUSTOMERSERVICES DESCRIPTION "Classe para Clientes"

WSMETHOD POST DESCRIPTION "Inclusão/Alteração de Pré-Cadastro de Clientes" WSSYNTAX "/NOTIFYCUSTOMERCREATION" path "/NOTIFYCUSTOMERCREATION"

END WSRESTFUL

WSMETHOD POST WSSERVICE CUSTOMERSERVICES
Local _aResposta := {}
local lRet as logical
local oXml as object
local cError as char
local cWarning as char
local cContentType as char
local cXml as char
local _aDadosCli := {}
Local _sLog := ""
Local _nLC := 0.00
Local _lOkLC := .F.
Local _nI := 0

Private _sLocalPath := "\Log_Integracao_B2B"
Private _sArqLog := "B2B_Cliente.log"
Private tValSub  := .T.


conout("Iniciando Integracao de CLIENTE...")
_sLog := ">>> INICIO Integração de CLIENTE..."
U_GravaLog(_sLocalPath,_sArqLog,_sLog)	

//If Select("SX2") <> 0
//	_lMenu := .t.
//Endif

//If !_lMenu
//	RPCSetType(3)
//	PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
//EndIf

lRet := .T.

cContentType := self:getHeader("Content-Type")

self:setHeader("Accept", APPLICATION_XML)

if cContentType != nil .and. APPLICATION_XML $ Lower(cContentType)
    cError := ""
    cWarning := ""

	conout(self:getContent())

    oXml := XmlParser( self:getContent(), "_", @cError, @cWarning )
    
//	VarInfo( "CUSTOMERSERVICES", self:getContent() )

	If (oXml == NIL )
	  conout("Falha ao gerar Objeto XML : "+cError+" / "+cWarning)
	  _sLog := "Falha ao gerar Objeto XML : "+cError+" / "+cWarning"
	  U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	  Return
	Endif

	If !("<stateSubscription>" $ self:getContent() )           //SOSYS Sérgio = Validação para os XML's que estao vindo sem inscrição estadual. 10/10/24
	    _sAviso := "Tag: <stateSubscription> inexistente"
		conout("Tag <stateSubscription> inexistente : "+cError+" / "+cWarning)
	    _sLog := "Tag <stateSubscription> inexistente : "+cError+" / "+cWarning"
        tValSub := .F.
	Endif
	 
	
	//Gera Array de Dados do Cliente
	_aDadosCli := GeraArrCli(oXML)

	For _nI := 1 to len(_aDadosCli)
		    _aResposta := IncAltCli(_aDadosCli[_nI])

			cXML := '	<soapenv:Envelope xmlns:cus="http://www.accurate.com/acec/CustomerServices" xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/">
			cXML += '		<soapenv:Header/>
			cXML += '		<soapenv:Body>
			cXML += '			<cus:notifyCustomerCreationResponse>
			cXML += '				<cus:status>'+_aResposta[2]+'</cus:status>
			cXML += '			</cus:notifyCustomerCreationResponse>
			cXML += '		</soapenv:Body>
			cXML += '	</soapenv:Envelope>
			
			::SetResponse(cXml)
			self:SetStatus(200)

			U_GravaLog(_sLocalPath,_sArqLog,cXML)
		
		If _aResposta[1]
		//	If !_lMenu
		//		RESET ENVIRONMENT
		//		RPCSetType(3)
		//		PREPARE ENVIRONMENT EMPRESA '01' FILIAL "00" MODULO "SIGAFAT"
		//	EndIf

			DbSelectArea("SA1")
			DbSetOrder(3)
			
			If DbSeek(xFilial("SA1")+ _aDadosCli[_nI][1])//se o cliente existe

				RecLock("SA1",.F.)
					SA1->A1_B2B = '1' //Se OK no envio do status, atualiza o campo para informar que o cliente compra pelol B2B também.
				SA1->(MsUnlock())

				if SA1->A1_MSBLQL <> '1'
					_nLC := SA1->A1_LC
				else
					_nLC := 0
				endIf
				
				//Envia o limite de crédito do cliente para o B2B
				_lOkLC := StartJob("U_DWPB2B06", GetEnvServer(),.T.,SA1->A1_COD,SA1->A1_LOJA, _nLC)

				If _lOkLC
					_sLog := "Limite de Crédito Atualizado no B2B. Limite: ==> "+cValToChar(_nLC)
					U_GravaLog(_sLocalPath,_sArqLog,_sLog)
				Else
					_sLog := "ERRO ao enviar o Limite de Crédito para o B2B. Cliente: "+SA1->A1_COD+" Loja: "+SA1->A1_LOJA+" LC: "+cvaltochar(SA1->A1_LC)
					U_GravaLog(_sLocalPath,_sArqLog,_sLog)  		
				EndIf

				//Envia a política de preço do cliente //20210701 - Marchi - Integração Módulo Pricing
				U_DWPB2B10(SA1->A1_COD)

			Endif

			SA1->(DbCloseArea())
		EndIf
	Next
else
    self:setStatus(400)    
endif
_sLog := "<<< FIM Integração de CLIENTE..."
conout("Fim Integracao de CLIENTE...")
U_GravaLog(_sLocalPath,_sArqLog,_sLog)

//If !_lMenu	
//	RESET ENVIRONMENT
//EndIf

return lRet



Static Function IncAltCli(_aDadosCli)
	Local _sRet := ""
	Local _aErro := {}
	Local _sLog := ""
	Local _nLC := 0.00
	Local _lOkLC := .T.
	
	//Verifica se o cliente existe
	DbSelectArea("SA1")
	DbSetOrder(3)
		
	If DbSeek(xFilial("SA1")+ _aDadosCli[1]) //CGC
		
		_sLog := "Cliente alterado com Sucesso! CGC ==> "+SA1->A1_CGC
		_aErro := {.F., _sLog}	    
		conout(_sLog)
		
		//_aErro := AtuCadCli(_aDadosCli)// Atualiza o cadastro
		_sTipo := "A"
		
  	Else
  		//_aErro := PreCadCli(_aDadosCli)//Efetua o pré-cadastro do cliente
  		_aErro := {.T., "PEN"}
		_sLog := "Cliente Novo nao sera incluido sem pedido! CGC ==> "+_aDadosCli[1]
		_sTipo := "I"
  	EndIf
  	
  	U_GravaLog(_sLocalPath,_sArqLog,_sLog)
	  
  	If !_aErro[1]  	
  		_lOk := .T.
		
		if SA1->A1_MSBLQL <> '1'
			_nLC := SA1->A1_LC
		endIf

  		_sRet := AtuPA1(SA1->A1_FILIAL,SA1->A1_COD,SA1->A1_LOJA,_nLC, _sTipo )
  	
  	Else
  		_sMsgErro := Alltrim (_aErro[2])
  		_sMsgErro := FwCutOff(_sMsgErro, .T.)
  		_sRet := _sMsgErro
  		_lOk := .F.
  	Endif
   	
   _aRetorno := {_lOk,_sRet,SA1->A1_COD,SA1->A1_NOME}
   
   SA1->(DbCloseArea())
Return _aRetorno

/********************************************
Função: GeraArrCli(var1)
Descrição: Recebe um XML e retorna os dados 
			do cliente em formato de Array
********************************************/
Static Function GeraArrCli(_oXML)
	Local _oXmlReduz as Object
	Local _nX 	  := 0
	Local _aCadCli := {}
	Local _aEndereco := {}
	Local _aTelefone := {}
	Local _sCGC 	  := ""
	Local _sNome 	  := ""
	Local _sEmail   := ""
	Local _sInscEst := ""
	Local _sDtCad   := ""  
	Local _sNomeDest := ""
	Local _sRua     := ""
	Local _sNumero  := ""
	Local _sCompl   := ""
	Local _sBairro  := ""
	Local _sUF      := ""
	Local _sCEP      := ""
	Local _sTpFone  := ""
	Local _sDDD     := ""
	Local _sNrFone  := ""
	
    Private _sAviso := ""

	_oXmlReduz := _oXML:_Soapenv_Envelope:_Soapenv_Body:_Cus_NotifyCustomerCreationRequest:_Customer
	
	//Objetos do tipo List<> devem obrigatoriamente ser convertidos para Array. Caso contrário irá ocorrer erro quando houver apenas 1 ou nenhum registro vindo do XML
	XmlNode2Arr(_oXmlReduz:_AddressList:_Address, "_Address")
	XmlNode2Arr(_oXmlReduz:_PhoneList:_Phone, "_Phone")
	
	
	_sCGC     := _oXmlReduz:_DocumentNr:Text
	_sNome    := Alltrim(U_NoCharEs(LEFT(_oXmlReduz:_Name:Text,40)))
  	_sEmail   :=      _oXmlReduz:_Email:Text

    If tValSub 
        _sInscEst := _oXmlReduz:_StateSubscription:Text
	else 
	    _sInscEst := ""
	endif 
	_sVended  :=  Alltrim(U_NoCharEs(_oXmlReduz:_RepresentativeNm:Text))
  	_sDtCad   := StrTran(LEFT(_oXmlReduz:_CreateDate:Text,10),"-","")    
  		
	For _nX := 1 to Len (_oXmlReduz:_addressList:_Address)
		_sNomeDest := _oXmlReduz:_addressList:_Address[_nX]:_RecipientNm:Text
		_sRua      := U_NoCharEs(_oXmlReduz:_addressList:_Address[_nX]:_Address:Text)
		_sNumero   := _oXmlReduz:_addressList:_Address[_nX]:_AddressNr:Text
		_sCompl    := _oXmlReduz:_addressList:_Address[_nX]:_AdditionalInfo:Text
	    _sBairro   := _oXmlReduz:_addressList:_Address[_nX]:_Quarter:Text
	    _sCidade   := _oXmlReduz:_addressList:_Address[_nX]:_City:Text
	    _sUF       := _oXmlReduz:_addressList:_Address[_nX]:_State:Text
	    _sCEP      := _oXmlReduz:_addressList:_Address[_nX]:_PostalCd:Text
	  	
	 	aAdd(_aEndereco,{_sNomeDest,; //1
	 					 _sRua,;      //2
	 					 _sNumero,;   //3
	 					 _sCompl,;    //4
	 					 _sBairro,;   //5
	 					 _sCidade,;   //6
	 					 _sUF,;       //7
	 					 _sCEP })     //8
	
	Next
	
	For _nX := 1 to Len (_oXmlReduz:_PhoneList:_Phone)
		_sTpFone := cValToChar(_oXmlReduz:_PhoneList:_Phone[_nX]:_PhoneTp:Text)
		_sDDD    :=            _oXmlReduz:_PhoneList:_Phone[_nX]:_AreaCd:Text
		_sNrFone := cValToChar(_oXmlReduz:_PhoneList:_Phone[_nX]:_PhoneNr:Text)

		aAdd(_aTelefone,{_sTpFone,;  //1
						_sDDD,;     //2
						_sNrFone})  //3
	Next
  
  	aAdd(_aCadCli,{_sCGC,;        //1
  				   _sNome,;       //2 
  				   _sEmail,;      //3
  				   _sInscEst,;    //4
  				   _sVended,;     //5
  				   _sDtCad,;      //6
  				   _aEndereco,;   //7
  				   _aTelefone})   //8



Return _aCadCli

/*
Static Function PreCadCli(_aCadCli)
 	Local aSA1Auto := {}
 	Local _nI := 0
 	Local _nJ := 0
 	Local _nAux := 0
 	Local _sCodigo := ""
 	Local _sLogTxt := ""
 	Local _aLogAuto := {}
 	Local _aErro := .F.
 	Local _sCampo := ""
 	
 	
 	_sCodigo := RetProxCod()
 	
 	_sCodMun := RetCodMun(_aCadCli[7][1][6],_aCadCli[7][1][7]) //(CIDADE, UF)
 	
 	
 	_sInscrEst := ValidaIE(_aCadCli[4],_aCadCli[7][1][7]) //(INSCR. ESTADUAL, UF)
 	
    aAdd(aSA1Auto,{"A1_COD"     ,_sCodigo 		        ,Nil})
    aAdd(aSA1Auto,{"A1_LOJA"    ,"01"                   ,Nil})
    aAdd(aSA1Auto,{"A1_NOME"    ,_aCadCli[2]	    ,Nil})
    aAdd(aSA1Auto,{"A1_NREDUZ"  ,LEFT(_aCadCli[2],25) ,Nil}) 
    aAdd(aSA1Auto,{"A1_PESSOA"  ,Iif(len(alltrim(_aCadCli[1]))>=14,"J","F")       ,Nil}) 
    aAdd(aSA1Auto,{"A1_END"     ,_aCadCli[7][1][2]    ,Nil})  
    aAdd(aSA1Auto,{"A1_BAIRRO"  ,_aCadCli[7][1][5]    ,Nil}) 
    aAdd(aSA1Auto,{"A1_EST"     ,_aCadCli[7][1][7]    ,Nil})
    aAdd(aSA1Auto,{"A1_MUN"     ,_aCadCli[7][1][6]    ,Nil})
    aAdd(aSA1Auto,{"A1_CEP"     ,_aCadCli[7][1][8]    ,Nil})
	    
    //TODO Ajustar regra do cadastro de telefones
    //For _nJ := 1 to Len (_aCadCli[_nI][8])
	  //  If (_aCadCli[_nI][8][_nJ][1] == "1")
	       aAdd(aSA1Auto,{"A1_DDD"     ,_aCadCli[8][1][2]    ,Nil})
	       aAdd(aSA1Auto,{"A1_TEL"     ,_aCadCli[8][1][2] + "-" +_aCadCli[8][1][3]    ,Nil})		
	 //   ElseIf (_aCadCli[_nI][8][_nJ][1] == "2")
	 //      aAdd(aSA1Auto,{"A1_CELULAR" ,_aCadCli[_nI][8][_nJ][2] + "-" +_aCadCli[_nI][8][_nJ][3]    ,Nil}) 
	 //   EndIf
    //Next
	    
    aAdd(aSA1Auto,{"A1_TIPO"    ,"R"                    ,Nil}) // Verificar com Diogo qual será o tipo de cliente que será colocado como padrão
    aAdd(aSA1Auto,{"A1_CGC"     ,_aCadCli[1]       		,Nil})
    aAdd(aSA1Auto,{"A1_INSCR"   ,_sInscrEst ,Nil})
    aAdd(aSA1Auto,{"A1_NATUREZ" ,"10201"                ,Nil})
    aAdd(aSA1Auto,{"A1_COD_MUN" ,_sCodMun               ,Nil})
    aAdd(aSA1Auto,{"A1_EMAIL"   ,Iif(empty(_aCadCli[3]),"diwibom@diwibom.com.br",_aCadCli[3]) ,Nil})
    aAdd(aSA1Auto,{"A1_VEND"    ,"000001"                  ,Nil}) //Verificar com Diogo qual Vendedor será utilizado
    aAdd(aSA1Auto,{"A1_DTCAD"   ,STOD(_aCadCli[6]) 		,Nil}) 	    
    aAdd(aSA1Auto,{"A1_LC"      , 1                     ,Nil})
    aAdd(aSA1Auto,{"A1_VENCLC"  ,STOD("20501231")       ,Nil})
    aAdd(aSA1Auto,{"A1_COORDE"  ,"203"                  ,Nil}) //Verificar com Diogo qual Coordenador será utilizado
    aAdd(aSA1Auto,{"A1_DLINCOM" ,"A DEFINIR"            ,Nil}) //Verificar com Diogo qual Lin.Comerc. será utilizado
    aAdd(aSA1Auto,{"A1_COND"    ,"000"                  ,Nil}) //Verificar com Diogo qual Condição de Pagamento será utilizada  //000 = À VISTA
    aAdd(aSA1Auto,{"A1_TABELA"  ,"354"                  ,Nil}) //Verificar com Diogo qual Tabela de Preço será utilizada  // 354 = ROTA
    aAdd(aSA1Auto,{"A1_POSFREG" ,"N"                    ,Nil}) //Verificar com Diogo qual Possui Freguesia será utilizada //N = Não
    aAdd(aSA1Auto,{"A1_EXCLUSI" ,"K"                    ,Nil}) //Verificar com Diogo qual Exclusivo  será utilizada  //K = Exclusivo
    aAdd(aSA1Auto,{"A1_CODCANC" ,"01"                   ,Nil}) //Verificar com Diogo qual Cod.Mvt Canc será utilizada //01 = Ativo
    aAdd(aSA1Auto,{"A1_FREQUEN" ,"5"                    ,Nil}) //Verificar com Diogo qual Frequência será utilizada  // 5 = Outros
    aAdd(aSA1Auto,{"A1_CODCONC" ,"000000"               ,Nil}) //Verificar com Diogo qual Concorrente será utilizada  // 000000 = Kibon
    aAdd(aSA1Auto,{"A1_PRAZO"   ,"08"                   ,Nil}) //Verificar com Diogo qual Prazo de Entrega será utilizada  // 08 = Pré Venda 168hrs
    aAdd(aSA1Auto,{"A1_CODDIV"  ,"99"                   ,Nil}) //Verificar com Diogo qual Divisão será utilizada  // 99 = Outros
    aAdd(aSA1Auto,{"A1_CODCAN"  ,"B3"                   ,Nil}) //Verificar com Diogo qual Canal será utilizada  // B3 = BI PEQUENO VAREJO
    aAdd(aSA1Auto,{"A1_WTIPNEG" ,"BN"                   ,Nil}) //Verificar com Diogo qual Segmento será utilizada  // BN = BI OUTROS PV
    aAdd(aSA1Auto,{"A1_CANAL"   ,"221"                  ,Nil}) //Verificar com Diogo qual Tipo Negocio será utilizada  // 221 = BI OUTROS
    aAdd(aSA1Auto,{"A1_WCLASVI" ,"35"                   ,Nil}) //Verificar com Diogo qual Classe Visib será utilizada  // 35 = BI OUTROS
    aAdd(aSA1Auto,{"A1_WLOCALI" ,"006"                  ,Nil}) //Verificar com Diogo qual Localizacao será utilizada  // 006 = Outros
    aAdd(aSA1Auto,{"A1_DESDMS"  ,"1"                    ,Nil}) //Verificar com Diogo qual Ignora DMS será utilizada  // 1 = Sim
    aAdd(aSA1Auto,{"A1_DLATI"   ,-29.1547688            ,Nil}) //Verificar com Diogo qual Latitude será utilizada
    aAdd(aSA1Auto,{"A1_DLONG"   ,-51.1933071       		,Nil}) //Verificar com Diogo qual Longitude será utilizada
    aAdd(aSA1Auto,{"A1_NATJUR"  ,"B2B"       		    ,Nil}) //Campo Origem do cadastro de clientes
	aAdd(aSA1Auto,{"A1_B2B"     ,"1"       		        ,Nil}) //Campo que indica se o cliente utiliza B2B ou não
	    
    //Variáves de controle de Log Execauto
    lMSHelpAuto  := .T.
    lAutoErrNoFile := .T.
    lMsErroAuto := .F.	    
    Begin Transaction
	    MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,3)
	   
	    If lMsErroAuto  
	    	
	        //Pegando log do ExecAuto
			_aLogAuto := GetAutoGRLog()
			 
			//Percorrendo o Log e incrementando o texto (para usar o CRLF deve-se usar a include "Protheus.ch")
			For _nAux := 1 To Len(_aLogAuto)
			_sLogTxt += _aLogAuto[_nAux] + CRLF
			If "< -- INVALIDO" $ upper(_aLogAuto[_nAux])
				_sCampo := Alltrim(Substr(_aLogAuto[_nAux],1,At("- A1",_aLogAuto[_nAux])-1))
			EndIf
			Next
			 conout("Log ==> " + _sLogTxt)				
			_aErro := {.T., _aCadCli[1] +" - "+_aLogAuto[1]+" - "+_sCampo}
			
			DisarmTransaction()
		Else
			_aErro := {.F., "Cliente inserido com Sucesso! CGC ==> "+_aCadCli[1]}
			conout("Cliente inserido com Sucesso! ==> "+ _sCodigo)
	    EndIf
    end Transaction
              
Return _aErro
*/

Static Function RetProxCod()
	Local _sNextCod := ""
	/*
	_sQuery := "SELECT MAX(A1_COD) COD      "      + CRLF
	_sQuery += "  FROM "+RetSqlName("SA1")+" SA1"  + CRLF
	_sQuery += " WHERE "+RetSqlCond("SA1")         + CRLF
	_sQuery += "   AND A1_COD < '999980' "         + CRLF	
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'CODCLI', .F., .T.)
    If !CODCLI->(Eof())
       _sNextCod := SOMA1(CODCLI->COD)
    EndIf
    CODCLI->(dbclosearea())
    */

	//  _sNextCod := GETSXENUM("SA1", "A1_COD")

	_sNextCod := SUPERGETMV("DW_B2BCODI") //utiliza um código inicial para preencher as lacunas

	_sQuery := "SELECT A1_COD     "      + CRLF
	_sQuery += "  FROM "+RetSqlName("SA1")+" SA1"  + CRLF
	_sQuery += " WHERE "+RetSqlCond("SA1")         + CRLF
	_sQuery += "   AND A1_COD BETWEEN '"+_sNextCod+"' < '999980' "         + CRLF
	_sQuery += " ORDER BY A1_COD" + CRLF
	DbUseArea(.T., 'TOPCONN', TcGenQry (,, _sQuery), 'CODCLI', .F., .T.)
	While !CODCLI->(Eof())
		if Alltrim(Upper(CODCLI->A1_COD)) == Alltrim(Upper(_sNextCod))
			_sNextCod := SOMA1(_sNextCod)
		else
			EXIT
		endIf

		CODCLI->(dbSkip())
	End
	CODCLI->(dbclosearea())

Return _sNextCod

Static Function  RetCodMun(_sCid,_sUF)
	Local _sQuery := ""
	Local _sCodMun := ""

	_sQuery := " SELECT CC2_CODMUN "                           + CRLF
	_sQuery += "   FROM " + RetSqlName("CC2") + " CC2 "        + CRLF
	_sQuery += "  WHERE " + RetSqlCond("CC2")                  + CRLF
	_sQuery += "    AND RTRIM(CC2_MUN) = '" + ALLTRIM(FwCutOff(UPPER(_sCid),.T.)) + "'"  + CRLF
	_sQuery += "    AND CC2_EST = '"+_sUF+"' "  + CRLF

	DbUseArea(.t.,'TOPCONN',TcGenQry(,,_sQuery), 'CODMUN',.F.,.T.)
	DbGoTop()

	If	!Empty(CODMUN->CC2_CODMUN)
		_sCodMun := CODMUN->CC2_CODMUN
	Endif

	CODMUN->(DbCloseArea())

Return _sCodMun

Static Function AtuPA1(_sFilial, _sCodCli, _sLojaCli,_nLimCred, _sTipo)
	Local _sStatus := ""
	Local _sCadOK  := ""
	Local _sFinOK  := ""

	DbSelectArea("PA1")
	DbSetOrder(1)
	If DbSeek(_sFilial + _sCodCli + _sLojaCli)
		_sStatus := PA1->PA1_STATOK
	Else

		If _sTipo == "I"
			_sStatus := "PEN"
		ElseIf _sTipo == "A"
			_sStatus := "APV"
			_sCadOK := "S"
			_sFinOK := "S"
		EndIf

		If _nLimCred <= 1
			_nLimCred := 0
		EndIf

		Reclock("PA1",.T.)
		PA1->PA1_FILIAL := _sFilial
		PA1->PA1_COD    := _sCodCli
		PA1->PA1_LOJA   := _sLojaCli
		PA1->PA1_STATOK := _sStatus
		PA1->PA1_CADOK  := _sCadOK
		PA1->PA1_FINOK  := _sFinOK
		PA1->PA1_VLRLC  := _nLimCred
		PA1->PA1_DTCAD  := Date() //20210726 - Marchi - Diogo solicitou que fosse salva a data que o cliente efetuou cadastro no B2B;
			MsUnlock()
	EndIf
	PA1->(DbCloseArea())

Return _sStatus


Static Function AtuCadCli(_aDadosCli)

	Local _aArea:= GetArea()
	Local aSA1Auto := {}
	Local _nI := 0
	Local _nJ := 0
	Local _nAux := 0
	Local _sLogTxt := ""
	Local _aLogAuto := {}
	Local _aErro := .F.

	_sCodMun := RetCodMun(_aDadosCli[7][1][6],_aDadosCli[7][1][7]) //(CIDADE, UF)

	aAdd(aSA1Auto,{"A1_COD"     , SA1->A1_COD          ,Nil})
	aAdd(aSA1Auto,{"A1_NOME"    , _aDadosCli[2]	    ,Nil})
	aAdd(aSA1Auto,{"A1_NREDUZ"  , LEFT(_aDadosCli[2],25) ,Nil})
	aAdd(aSA1Auto,{"A1_PESSOA"  , Iif(len(alltrim(_aDadosCli[1]))>=14,"J","F")       ,Nil})
	aAdd(aSA1Auto,{"A1_END"     , _aDadosCli[7][1][2]    ,Nil})
	aAdd(aSA1Auto,{"A1_BAIRRO"  , _aDadosCli[7][1][5]    ,Nil})
	aAdd(aSA1Auto,{"A1_EST"     , _aDadosCli[7][1][7]    ,Nil})
	aAdd(aSA1Auto,{"A1_MUN"     , _aDadosCli[7][1][6]    ,Nil})
	aAdd(aSA1Auto,{"A1_CEP"     , _aDadosCli[7][1][8]    ,Nil})
	aAdd(aSA1Auto,{"A1_CGC"     , _aDadosCli[1]         ,Nil})
	aAdd(aSA1Auto,{"A1_INSCR"   , Iif(Empty(_aDadosCli[4]),"ISENTO",_aDadosCli[4]) ,Nil})
	aAdd(aSA1Auto,{"A1_EMAIL"   , Iif(empty(_aDadosCli[3]),"diwibom@diwibom.com.br",_aDadosCli[3]) ,Nil})
	aAdd(aSA1Auto,{"A1_COD_MUN" , _sCodMun                   ,Nil})


	//TODO Ajustar regra do cadastro de telefones
	//For _nJ := 1 to Len (_aDadosCli[_nI][8])
	//  If (_aDadosCli[_nI][8][_nJ][1] == "1")
	aAdd(aSA1Auto,{"A1_DDD"     ,_aDadosCli[8][1][2]    ,Nil})
	aAdd(aSA1Auto,{"A1_TEL"     ,_aDadosCli[8][1][2] + "-" +_aDadosCli[8][1][3]    ,Nil})
	//   ElseIf (_aDadosCli[_nI][8][_nJ][1] == "2")
	//      aAdd(aSA1Auto,{"A1_CELULAR" ,_aDadosCli[_nI][8][_nJ][2] + "-" +_aDadosCli[_nI][8][_nJ][3]    ,Nil})
	//   EndIf
	//Next

//	    aAdd(aSA1Auto,{"A1_TIPO"    , SA1->A1_TIPO          ,Nil}) // Verificar com Diogo qual será o tipo de cliente que será colocado como padrão
//	    aAdd(aSA1Auto,{"A1_NATUREZ" , SA1->A1_NATUREZ       ,Nil})
//	    aAdd(aSA1Auto,{"A1_VEND"    , SA1->A1_VEND          ,Nil})
//	    aAdd(aSA1Auto,{"A1_DTCAD"   , SA1->A1_DTCAD 		,Nil}) 	    
//	    aAdd(aSA1Auto,{"A1_LC"      , SA1->A1_LC            ,Nil})
//	    aAdd(aSA1Auto,{"A1_VENCLC"  , SA1->A1_VENCLC        ,Nil})
//	    aAdd(aSA1Auto,{"A1_COORDE"  , SA1->A1_COORDE        ,Nil}) //Verificar com Diogo qual Coordenador será utilizado
//	    aAdd(aSA1Auto,{"A1_DLINCOM" , SA1->A1_DLINCOM       ,Nil}) //Verificar com Diogo qual Coordenador será utilizado
//	    aAdd(aSA1Auto,{"A1_COND"    , SA1->A1_COND          ,Nil}) //Verificar com Diogo qual Condição de Pagamento será utilizada  //000 = À VISTA
//	    aAdd(aSA1Auto,{"A1_TABELA"  , SA1->A1_TABELA        ,Nil}) //Verificar com Diogo qual Tabela de Preço será utilizada  // 354 = ROTA
//	    aAdd(aSA1Auto,{"A1_POSFREG" , SA1->A1_POSFREG       ,Nil}) //Verificar com Diogo qual Possui Freguesia será utilizada //N = Não
//	    aAdd(aSA1Auto,{"A1_EXCLUSI" , SA1->A1_EXCLUSI       ,Nil}) //Verificar com Diogo qual Exclusivo  será utilizada  //K = Exclusivo
//	    aAdd(aSA1Auto,{"A1_CODCANC" , SA1->A1_CODCANC        ,Nil}) //Verificar com Diogo qual Cod.Mvt Canc será utilizada //01 = Ativo
//	    aAdd(aSA1Auto,{"A1_FREQUEN" , SA1->A1_FREQUEN       ,Nil}) //Verificar com Diogo qual Frequência será utilizada  // 5 = Outros
//	    aAdd(aSA1Auto,{"A1_CODCONC" , SA1->A1_CODCONC       ,Nil}) //Verificar com Diogo qual Concorrente será utilizada  // 000000 = Kibon
//	    aAdd(aSA1Auto,{"A1_PRAZO"   , SA1->A1_PRAZO         ,Nil}) //Verificar com Diogo qual Prazo de Entrega será utilizada  // 08 = Pré Venda 168hrs
//	    aAdd(aSA1Auto,{"A1_CODDIV"  , SA1->A1_CODDIV        ,Nil}) //Verificar com Diogo qual Divisão será utilizada  // 99 = Outros
//	    aAdd(aSA1Auto,{"A1_CODCAN"  , SA1->A1_CODCAN        ,Nil}) //Verificar com Diogo qual Canal será utilizada  // B3 = BI PEQUENO VAREJO
//	    aAdd(aSA1Auto,{"A1_WTIPNEG" , SA1->A1_WTIPNEG       ,Nil}) //Verificar com Diogo qual Segmento será utilizada  // BN = BI OUTROS PV
//	    aAdd(aSA1Auto,{"A1_CANAL"   , SA1->A1_CANAL         ,Nil}) //Verificar com Diogo qual Tipo Negocio será utilizada  // 221 = BI OUTROS
//	    aAdd(aSA1Auto,{"A1_WCLASVI" , SA1->A1_WCLASVI       ,Nil}) //Verificar com Diogo qual Classe Visib será utilizada  // 35 = BI OUTROS
//	    aAdd(aSA1Auto,{"A1_WLOCALI" , SA1->A1_WLOCALI       ,Nil}) //Verificar com Diogo qual Localizacao será utilizada  // 006 = Outros
//	    aAdd(aSA1Auto,{"A1_DESDMS"  , SA1->A1_DESDMS        ,Nil}) //Verificar com Diogo qual Ignora DMS será utilizada  // 2 = Não
//	    aAdd(aSA1Auto,{"A1_DLATI"   , SA1->A1_DLATI         ,Nil}) //Verificar com Diogo qual Latitude será utilizada
//	    aAdd(aSA1Auto,{"A1_DLONG"   , SA1->A1_DLONG         ,Nil}) //Verificar com Diogo qual Longitude será utilizada

	//Variáves de controle de Log Execauto
	lMSHelpAuto  := .T.
	lAutoErrNoFile := .T.
	lMsErroAuto := .F.
	Begin Transaction
		MSExecAuto({|x,y| Mata030(x,y)},aSA1Auto,4) //Alteração
		//MSExecAuto({|x,y| CRMA980(x,y)},aSA1Auto,4) //Alteração

		If lMsErroAuto


			//Pegando log do ExecAuto
			_aLogAuto := GetAutoGRLog()

			VarInfo( "CUSTOMERSERVICES - AtuCadCli", _aLogAuto )

			//Percorrendo o Log e incrementando o texto (para usar o CRLF deve-se usar a include "Protheus.ch")
			For _nAux := 1 To Len(_aLogAuto)
				_sLogTxt += _aLogAuto[_nAux] + CRLF
				If "< -- INVALIDO" $ upper(_aLogAuto[_nAux])
					_sCampo := Alltrim(Substr(_aLogAuto[_nAux],1,At("- A1",_aLogAuto[_nAux])-1))
				EndIf
			Next
			conout("Log ==> " + _sLogTxt)
			_aErro := {.T., _aLogAuto[1]+" - "+_sCampo}
			DisarmTransaction()
		Else
			_aErro := {.F., "Cliente alterado com Sucesso!"}
			conout("Cliente alterado com Sucesso! ==> "+ SA1->A1_COD)
		EndIf
	end Transaction

	RestArea(_aArea)

Return _aErro

Static Function ValidaIE(_sNumIE, _sUF)
	Local _sIE := ""

	If Empty(_sNumIE).Or. _sNumIE == "0"
		_sIE := "ISENTO"
	End

	//Valida se a Inscr. Estadual é valida
	If !(IE(_sNumIE,_sUF))
		_sIE := "ISENTO"
	EndIf

Return _sIE

/*
Static Function SendMail(_sCodCli, _sNomeCli)
	Local _sNomeFrom := ""
	Local _sFrom := ""
	Local _sDest := ""
	Local oProcess := Nil
	
	_sNomeFrom := "Diwibom - Integração B2B Unilever."
	_sFrom     := SuperGetMv("DW_MEDIFRO")
	_sDest     := SuperGetMv("DW_B2BNCLI") //"valmor.marchi@dwtti.com.br"

	oProcess := TWFProcess():New( "B2B", "Integração de Clientes" )
	oProcess:NewTask("B2B", "\workflow\fontes\b2bimpcliente.html") 
	oHtml := oProcess:oHTML

	oProcess:cSubject := "B2B Unilever - Novo cliente cadastrado!!!! "

	AAdd( (oHtml:ValByName( "p.codcli"  )), Alltrim(_sCodCli))
	AAdd( (oHtml:ValByName( "p.nomecli" )), Alltrim(_sNomeCli))


	oProcess:cFromName:= _sNomeFrom
	oProcess:cFromAddr:= _sFrom
	oProcess:cTo      := _sDest
	oProcess:cCC      := "valmor.marchi@dwtti.com.br"
	oProcess:Start()

	oProcess:Free()  	

Return

*/
