#Include 'RestFul.CH'
#include "Totvs.ch"
#DEFINE EMP_USADA 2
#DEFINE FIL_USADA 6

WsRestful WsPayTrac01 Description "Serviço REST de Saldos, Reembolso, Nf "
   
  WsMethod POST ValidaID;
    Description "Valida ID ";
    PATH "/api/v1/ValidaID";
    WSSYNTAX "/api/v1/ValidaID";
    PRODUCES APPLICATION_JSON
	
  WsMethod POST SaldoOrcamento;
    Description "Retorna Saldo ";
    PATH "/api/v1/SaldoOrcamento";
    WSSYNTAX "/api/v1/SaldoOrcamento";
    PRODUCES APPLICATION_JSON

  WsMethod POST TituloReembolso;
    Description "Inclui Titulo de Reembolso";
    PATH "/api/v1/TituloReembolso";
    WSSYNTAX "/api/v1/TituloReembolso";
    PRODUCES APPLICATION_JSON
  
  WsMethod POST NfReembolso;
    Description "Inclui Nf de Reembolso";
    PATH "/api/v1/NfReembolso";
    WSSYNTAX "/api/v1/NfReembolso";
    PRODUCES APPLICATION_JSON

  WsMethod POST PedidoCompra;
    Description "Inclui Pedido de Compras";
    PATH "/api/v1/PedidoCompra";
    WSSYNTAX "/api/v1/PedidoCompra";
    PRODUCES APPLICATION_JSON    


END WsRestful


WsMethod POST ValidaID WSREST WsPayTrac01

  Local lOk        := .T.
  Local oResponse  := JsonObject():New()	
  Local cJson      := ::GetContent()
  Local oParseJSON := Nil
  Local cErro      := ""   
  Local cRet       := .F.
  Local lConta     := .T.
  
  // define o tipo de retorno do método
  ::SetContentType("application/json; charset=iso-8859-1")
	
  if !FWJsonDeserialize(cJson, @oParseJSON)   
    lOk := .F.						
    SetRestFault( 1, "Nao foi possivel processar a estrutura Json." ) 
  else 
	WSSetEnv(LEFT(oParseJSON:Filial,EMP_USADA), RIGHT(oParseJSON:Filial,FIL_USADA), 'SIGAFIN', 'FIN')
    lRet := u_PayTra01(oParseJSON,@lConta)
  endIf

  If alltrim(cRet)==""
	
    lOk := .T.
		
    oResponse["content"] := JsonObject():New()			
    oResponse["content"]["id"]	    := "01"
    oResponse["content"]["Type"]	  := "OK"
	oResponse["content"]["Message"]	:= "Id disponivel"

	cResponse := EncodeUTF8(FWJsonSerialize(oResponse, .F., .F., .T.))
	::SetResponse(cResponse)
	
  Else	
  
	lOk := .F.
    
    oResponse["content"] := JsonObject():New()			
    oResponse["content"]["id"]	    := "A2"
    oResponse["content"]["Type"]	  := "ERRO"
    oResponse["content"]["Message"]	:= 'Id ja incluido'
    
	cErro := EncodeUTF8(FWJsonSerialize(oResponse, .F., .F., .T.))
    SetRestFault(400, EncodeUTF8(cErro))
    
  EndIf

Return (lOk) 

WsMethod POST SaldoPcoOrc WSREST WsPayTrac01

  Local lOk        := .T.
 	//Local lPost  	   := .T.	
	Local oResponse  := JsonObject():New()	
  Local cJson      := ::GetContent()
  Local oParseJSON := Nil
  Local cErro      := ""   
  Local nSaldo     := 0  
  Local lConta     := .T.
          
            
  // define o tipo de retorno do método
	::SetContentType("application/json; charset=iso-8859-1")
	
  if !FWJsonDeserialize(cJson, @oParseJSON)   
    lOk := .F.						
    SetRestFault( 1, "Nao foi possivel processar a estrutura Json." ) 
  else 
	WSSetEnv(LEFT(oParseJSON:Filial,EMP_USADA), RIGHT(oParseJSON:Filial,FIL_USADA), 'SIGAFIN', 'FIN')
    nSaldo := u_PayTra02(oParseJSON,@lConta)
  endIf

  If lConta
	
    lOk := .T.
		
    oResponse["content"] := JsonObject():New()			
    oResponse["content"]["id"]	    := "01"
    oResponse["content"]["Type"]	  := "OK"
		oResponse["content"]["Message"]	:= nSaldo
							            
		cResponse := EncodeUTF8(FWJsonSerialize(oResponse, .F., .F., .T.))
		::SetResponse(cResponse)
	
  Else	
  
		lOk := .F.
    
    oResponse["content"] := JsonObject():New()			
   
	oResponse["content"]["id"]	    := "A2"
	oResponse["content"]["Type"]	  := "ERRO"
    oResponse["content"]["Message"]	:= 'Conta Invalida'
    
		cErro := EncodeUTF8(FWJsonSerialize(oResponse, .F., .F., .T.))
    SetRestFault(400, EncodeUTF8(cErro))
    
	EndIf

Return (lOk) 


WsMethod POST TituloReembolso  WSREST WsPayTrac01

  Local lOk := .T.
  	
	//Local lPost  	   := .T.	
	Local oResponse  := JsonObject():New()	
  Local cJSON      := ::GetContent()
  Local oParseJSON := Nil
  Local cErro      := ""     
          
  // define o tipo de retorno do método
	::SetContentType("application/json; charset=iso-8859-1")
	
  if !FWJsonDeserialize(cJson, @oParseJSON)   
    lOk := .F.						
    SetRestFault( 1, "Nao foi possivel processar a estrutura Json." ) 
  else 
  
    //WSSetEnv(left(oParseJSON:Filial,2), right(oParseJSON:Filial,4), 'SIGAFIN', 'FIN')
    //WSSetEnv(LEFT(oParseJSON:Filial,EMP_USADA), RIGHT(oParseJSON:Filial,FIL_USADA), 'SIGAFIN', 'FIN')
    //BEGIN TRANSACTION	

      cErro := u_PayTra03(oParseJSON)
      
    //END TRANSACTION		

  endIf
	If Empty(cErro)
		//lPost := .T.
		
    oResponse["content"] := JsonObject():New()			
    oResponse["content"]["id"]	    := "01"
    oResponse["content"]["Type"]	  := "OK"
		oResponse["content"]["Message"]	:= "Inclusao de Titulo de Reembolso"
		
    //::SetResponse(oResponse:ToJson())					            
		
    cResponse := EncodeUTF8(FWJsonSerialize(oResponse, .F., .F., .T.))
		::SetResponse(cResponse)

	Else	
		//lPost := .F.
    
    oResponse["content"] := JsonObject():New()			
    oResponse["content"]["id"]	    := "A1"
    oResponse["content"]["Type"]	  := "ERRO"
    oResponse["content"]["Message"]	:= cErro
    
    //::SetResponse(oResponse:ToJson())

		cErro :=  u_PayTra06(EncodeUTF8(FWJsonSerialize(oResponse, .F., .F., .T.)))
     SetRestFault(400, EncodeUTF8(cErro))
    lOk := .F.
    
	EndIf
	
Return (lOk) 


WsMethod POST NfReembolso WSREST WsPayTrac01

  Local lOk := .T.
      
	Local lPost  	   := .T.	
	Local oResponse  := JsonObject():New()	
  Local cJSON      := ::GetContent()
  Local oParseJSON := Nil
  Local cErro      := "" 

          
  // define o tipo de retorno do método
	::SetContentType("application/json; charset=iso-8859-1")
	
	if !FWJsonDeserialize(cJson, @oParseJSON)   
    lOk := .F.						
    SetRestFault( 1, "Nao foi possivel processar a estrutura Json." ) 
  else   
    
    WSSetEnv(LEFT(oParseJSON:Filial,EMP_USADA), RIGHT(oParseJSON:Filial,FIL_USADA), 'SIGAFAT', 'FAT')
	
    //BEGIN TRANSACTION	
        
      cErro := u_PayTra04(oParseJSON)
        
    //END TRANSACTION		

    If Empty(cErro) 
      lPost := .T.
        
      oResponse["content"] := JsonObject():New()			
      oResponse["content"]["id"]	    := "03"
      oResponse["content"]["Type"]	  := "OK"
      oResponse["content"]["Message"]	:= "Inclusao de documento de entrada de Reembolso."
                              
      cResponse := EncodeUTF8(FWJsonSerialize(oResponse, .F., .F., .T.))
      ::SetResponse(cResponse)
    Else	
      lOk := .F.
        
      oResponse["content"] := JsonObject():New()			
      oResponse["content"]["id"]	    := "A3"
      oResponse["content"]["Type"]	  := "ERRO"
      oResponse["content"]["Message"]	:= 	cErro
        
      cErro := u_PayTra06(EncodeUTF8(FWJsonSerialize(oResponse, .F., .F., .T.)))
      SetRestFault(400, EncodeUTF8(cErro))
        
    EndIf

  endIf

Return (lOk) 


WSMETHOD POST PedidoCompra WSREST WsPayTrac01

	Local lOk		     := .T.
	Local lPost  	   := .T.	
	Local oResponse  := JsonObject():New()	
  Local cJSON      := ::GetContent()
  Local oParseJSON := Nil
  Local cErro      := ""  
	
  
	::SetContentType("application/json")
	
	if !FWJsonDeserialize(cJSON,@oParseJSON)

		lOk := .F.						
		SetRestFault( 1, "Nao foi possivel processar a estrutura Json." )

	else
  
	WSSetEnv(LEFT(oParseJSON:Filial,EMP_USADA), RIGHT(oParseJSON:Filial,FIL_USADA), 'SIGACOM', 'COM')
	
    BEGIN TRANSACTION	
  
      cErro := u_PayTra05(oParseJSON)
  
    END TRANSACTION
	
  endIf
  
  If Empty(cErro) 
    lPost := .T.
        
    oResponse["content"] := JsonObject():New()			
    oResponse["content"]["id"]	    := "04"
    oResponse["content"]["Type"]	  := "OK"
    oResponse["content"]["Message"]	:= "Inclusao de Pedido de Compras."
                              
    cResponse := FwJsonSerialize(oResponse)
    ::SetResponse(cResponse)
  Else	
    lPost := .F.
        
    oResponse["content"] := JsonObject():New()			
    oResponse["content"]["id"]	    := "A4"
    oResponse["content"]["Type"]	  := "ERRO"
    oResponse["content"]["Message"]	:= 	cErro
        
    cErro := FwJsonSerialize(oResponse)
    SetRestFault(400, EncodeUTF8(cErro))
        
  EndIf

Return( lPost )

/*/{Protheus.doc} WSSetEnv

Prepara o ambiente por empresa

@type function
@author Katieli de Oliviera - BMTEC
@since 04/01/2022
@version P11,P12
@database SQL Server,Oracle

@history 04/01/2022, Liberacao inicial

@param _cEmpReg, string, empresa
@param _cFilReg, string, filial
@param _cModReg, string, modulo
@param _cSiglaMod, string, sigla do modulo

/*/
Static Function WSSetEnv(_cEmpReg, _cFilReg, _cModReg, _cSiglaMod)
  //Local cuserPay := SUPERGETMV('ES_WSPAYUS',.T.,'paytrack',_cFilReg)
  //Local cpassPay := ''
  //IIF(!ExisteSX6('ES_WSPAYUS'),CriarSX6('ES_WSPAYUS', 'C','Usuario acesso paytrack', 'paytrack'),)
  //IIF(!ExisteSX6('ES_WSPAYPS'),CriarSX6('ES_WSPAYPS', 'C','Senha acesso paytrack', 'paytrack'),)
	RpcClearEnv()
	RpcSetType(3)
	RpcSetEnv(_cEmpReg,,'paytrack','paytrack',,GetEnvServer(),{}, .f., .t., .t., .t. )	
	SetModulo( _cModReg, _cSiglaMod )	

Return

