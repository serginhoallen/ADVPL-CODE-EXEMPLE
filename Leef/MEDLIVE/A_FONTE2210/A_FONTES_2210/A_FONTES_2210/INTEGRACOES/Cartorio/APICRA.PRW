#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "XMLXFUN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOPCONN.CH"
#Include "FWMVCDef.CH"                              
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : GETTOKEN                                                    ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Cartorio                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   
User Function getToken()
// Declaração de variavel
// Cria o objeto da classe TWsdlManager
Local oWsdl := TWsdlManager():New()
Local cError        :=  ""
Local cWarning      :=  ""
Local oXML          :=  Nil
Local aOps  
Local cToken
Local cUser         := SUPERGETMV("LF_USECEN",.F.,"medilar123_WS")
Local cSenh         := SUPERGETMV("LF_SENCEN",.F.,"ws_dsil2226")
Local cApre         := SUPERGETMV("LF_APRCEN",.F.,"95P")
Local cURL         := SUPERGETMV("LF_URLCEN",.F.,"https://www.cenprotsc.com.br/ieptb/services/ProtestoInterface?wsdl")

oWsdl:lSSLInsecure := .T.
oWsdl:lVerbose := .T.
oWsdl:lUseNSPrefix := .T.

// Faz o parse de uma URL

//xRet := oWsdl:ParseURL( "https://homolog.cenprotsc.com.br/ieptb/services/ProtestoInterface?wsdl" )
xRet := oWsdl:ParseURL( cURL )
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif

aOps := oWsdl:ListOperations()
 
If Len( aOps ) == 0
    conout( "Erro: " + oWsdl:cError )
    Return
Endif
 
varinfo( "", aOps )

// Define a operação
xRet := oWsdl:SetOperation( "Autenticar" )
//xRet := oWsdl:SetOperation( aOps[1][1] )
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif
 
aComplex := oWsdl:NextComplex()
varinfo( "", aComplex )
 
aSimple := oWsdl:SimpleInput()
varinfo( "", aSimple )
 
// Define o valor de cada parâmeto necessário
//xRet := oWsdl:SetValue( 0, "90210" )
xRet := oWsdl:SetValue( aSimple[1][1], cUser)
xRet := oWsdl:SetValue( aSimple[2][1], cSenh)
xRet := oWsdl:SetValue( aSimple[3][1], cApre)
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif
 
// Exibe a mensagem que será enviada
conout( oWsdl:GetSoapMsg() )
  
// Envia a mensagem SOAP ao servidor
xRet := oWsdl:SendSoapMsg()
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif
 
// Pega a mensagem de resposta
cRetorno := oWsdl:GetSoapResponse()
 
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif

oXML := XmlParser(cRetorno,"_",@cError,@cWarning)

cToken := oXML:_SOAP_ENVELOPE:_SOAP_BODY:_NS2_AUTENTICARRESPONSE:_CREDENCIAIS:_TOKEN:TEXT

Return cToken                           
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : ENVIART                                                     ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Cartorio                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   
User Function ENVIART()
// Declaração de variavel
// Cria o objeto da classe TWsdlManager
Local oWsdl := TWsdlManager():New()
Local cError        :=  ""
Local cWarning      :=  ""
Local oXML          :=  Nil
Local aOps  
Local cToken        := u_GETTOKEN()
Local cURL         := SUPERGETMV("LF_URLCEN",.F.,"https://www.cenprotsc.com.br/ieptb/services/ProtestoInterface?wsdl")
oWsdl:lSSLInsecure := .T.
oWsdl:lVerbose := .T.
oWsdl:lUseNSPrefix := .T.

//Acessa cadastro de cliente
DbselectArea("SA1")
Dbsetorder(1)
Dbgotop()
Dbseek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)

DbselectArea("SE1")

// Faz o parse de uma URL
xRet := oWsdl:ParseURL( cURL )
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif

aOps := oWsdl:ListOperations()
 
If Len( aOps ) == 0
    conout( "Erro: " + oWsdl:cError )
    Return
Endif
 
varinfo( "", aOps )

// Define a operação
xRet := oWsdl:SetOperation( "EnviarTitulo" )
//xRet := oWsdl:SetOperation( aOps[1][1] )
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif

// Multa e juros
//aDIV := u_GetDIV()

cMen := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ser="http://grupobst.com.br/services">'
cMen += '   <soapenv:Header/>'
cMen += '   <soapenv:Body>'
cMen += '      <ser:EnviarTitulo>'
cMen += '         <token>'+cToken+'</token>'
cMen += '         <titulo>'
cMen += '            <devedor>'
cMen += '               <nome>'+Alltrim(SA1->A1_NOME)+'</nome>'
cMen += '               <documentoTipo>'+IIF(SA1->A1_PESSOA=="J",'2','1')+'</documentoTipo>'
cMen += '               <documento>'+SA1->A1_CGC+'</documento>'
cMen += '               <endereco>'+FISGETEND(SA1->A1_END)[1]+'</endereco>'
cMen += '               <numero>'+FISGETEND(SA1->A1_END)[3]+'</numero>'
cMen += '               <cep>'+STRTRAN(SA1->A1_CEP,"-","")+'</cep>'
cMen += '               <bairro>'+SA1->A1_BAIRRO+'</bairro>'
cMen += '               <municipio>'+SA1->A1_MUN+'</municipio>'
cMen += '               <uf>'+SA1->A1_EST+'</uf>'
cMen += '            </devedor>'
cMen += '            <divida>'
cMen += '               <especie>DMI</especie>'
cMen += '               <numero>'+SE1->E1_NUM+SE1->E1_PARCELA+'</numero>'
cMen += '               <nossoNumero>'+SE1->E1_IDCNAB+'</nossoNumero>'
cMen += '               <valor>'+Alltrim(Str(SE1->E1_SALDO+SE1->E1_JUROS+SE1->E1_MULTA))+'</valor>'
cMen += '               <saldo>'+Alltrim(Str(SE1->E1_SALDO+SE1->E1_JUROS+SE1->E1_MULTA))+'</saldo>'
cMen += '               <tipoEndosso>M</tipoEndosso>'
cMen += '               <aceite>S</aceite>'
cMen += '               <finsFalimentares>N</finsFalimentares>'
cMen += '               <declaracaoPortador>D</declaracaoPortador>'
cMen += '               <emissao>'+DTOC(SE1->E1_EMISSAO)+'</emissao>'
cMen += '               <vencimento>'+DTOC(SE1->E1_VENCREA)+'</vencimento>'


/*
cMen += '               <planilha>'
cMen += '                  <juros>'+Alltrim(Str(SE1->E1_JUROS))+'</juros>'
cMen += '                   <multa>'+Alltrim(Str(SE1->E1_MULTA))+'</multa>'
cMen += '                   <mora>0</mora>'
cMen += '               </planilha>'
*/
cMen += '            </divida>'
cMen += '         </titulo>'
cMen += '      </ser:EnviarTitulo>'
cMen += '   </soapenv:Body>'
cMen += '</soapenv:Envelope>'
   
// Envia a mensagem SOAP ao servidor
oWsdl:SendSoapMsg(cMen)

// Pega a mensagem de resposta
cRetorno := oWsdl:GetSoapResponse()

oXML := XmlParser(cRetorno,"_",@cError,@cWarning)

Return oXML

User Function GetDIV
Local oDlg
Local nJuros    :=  E1_JUROS
Local nMulta    :=  E1_MULTA
Local nPxl      :=  5

    DEFINE DIALOG oDlg TITLE ("Informe juros, multa e mora.") FROM 0,0 TO 230,260 COLOR CLR_BLACK, CLR_WHITE PIXEL

        //_-_-_-_-_-_DATA_-_-_-_-_-_
        oSay1:= TSay():New(nPxl+1,05,{||'Juros'},oDlg,,oFont,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
        @ nPxl, 60 MSGET oJuros VAR nJuros PICTURE "@E 999,999.99" Size 60,10 Of oDlg PIXEL HASBUTTON
        nPxl+=15

        oSay2:= TSay():New(nPxl+1,05,{||'Multa'},oDlg,,oFont,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
        @ nPxl, 60 MSGET oMulta VAR nMulta PICTURE "@E 999,999.99" Size 60,10 Of oDlg PIXEL HASBUTTON
        nPxl+=15

        //_-_-_-_-_-_BOTOES_-_-_-_-_-_
	    @ nPxl,15  BUTTON oBtn1 PROMPT "Confirmar" SIZE 40,15;
		ACTION (lOk := .T. , oDlg:End()) OF oDlg PIXEL
	
        nPxl+=15

	ACTIVATE DIALOG oDlg CENTER


    DbselectArea("SE1")
    // Gravação de LOGS
    If Reclock("SE1",.F.)
        REPLACE E1_JUROS WITH nJuros
        REPLACE E1_MULTA WITH nMulta
        MSUNLOCK()
    Endif

    Return 









/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa  : ENVIART                                                     ±±
±± Autor     : Leandro - Leef tecnologia                                   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Cartorio                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso : MDELIVE geral                                                     ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/   
User Function RETART()
// Declaração de variavel
// Cria o objeto da classe TWsdlManager
Local oWsdl := TWsdlManager():New()
Local cError        :=  ""
Local cWarning      :=  ""
Local oXML          :=  Nil
Local aOps  
Local cToken        := u_GETTOKEN()
Local cURL         := SUPERGETMV("LF_URLCEN",.F.,"https://www.cenprotsc.com.br/ieptb/services/ProtestoInterface?wsdl")
oWsdl:lSSLInsecure := .T.
oWsdl:lVerbose := .T.
oWsdl:lUseNSPrefix := .T.

//Acessa cadastro de cliente
DbselectArea("SA1")
Dbsetorder(1)
Dbgotop()
Dbseek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA)

DbselectArea("SE1")

// Faz o parse de uma URL
xRet := oWsdl:ParseURL( cURL )
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif

aOps := oWsdl:ListOperations()
 
If Len( aOps ) == 0
    conout( "Erro: " + oWsdl:cError )
    Return
Endif
 
varinfo( "", aOps )

// Define a operação
xRet := oWsdl:SetOperation( "ConsultarTitulo" )
//xRet := oWsdl:SetOperation( aOps[1][1] )
If xRet == .F.
    conout( "Erro: " + oWsdl:cError )
    Return
Endif

cMen := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:ser="http://grupobst.com.br/services">'
cMen += '<soapenv:Header/>'
cMen += '<soapenv:Body>'
cMen += '<ser:ConsultarTitulo>'
cMen += '<token>'+cToken+'</token>'
//cMen := '<!--Optional:-->'
//cMen := '<completa>?</completa>'
//cMen := '<!--Optional:-->'
//cMen := '<instrumento>?</instrumento>'
//cMen := '<!--1 or more repetitions:-->'
cMen += '<titulo>'
cMen += '<devedor>'
cMen += '<documento>'+SA1->A1_CGC+'</documento>''
cMen += '</devedor>'
cMen += '<divida>'
cMen += '<numero>'+SE1->E1_NUM+SE1->E1_PARCELA+'</numero>'
cMen += '<nossoNumero>'+SE1->E1_IDCNAB+'</nossoNumero>'
//cMen := '<!--Optional:-->'
//cMen := '<especie>?</especie>'
cMen += '<vencimento>'+DTOC(SE1->E1_VENCREA)+'</vencimento>'
//cMen := '<!--Optional:-->'
//cMen := '<emissao>?</emissao>'
//cMen := '<!--Optional:-->'
//cMen := '<praca>?</praca>'
cMen += '</divida>'
cMen += '</titulo>'
cMen += '</ser:ConsultarTitulo>'
cMen += '</soapenv:Body>'
cMen += '</soapenv:Envelope>'
  
// Envia a mensagem SOAP ao servidor
oWsdl:SendSoapMsg(cMen)

// Pega a mensagem de resposta
cRetorno := oWsdl:GetSoapResponse()

oXML := XmlParser(cRetorno,"_",@cError,@cWarning)

Return oXML
