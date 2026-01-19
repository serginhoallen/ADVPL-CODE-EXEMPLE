#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'APWEBSRV.CH'
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

WSSERVICE TESTETOTVS Description "Servico Teste SOAPFAULT COM PATCH"

WSDATA cErro 		as String
WSDATA cReturn	    as String OPTIONAL

WSMETHOD TESTESOAP 	Description "Teste SOAP"

ENDWSSERVICE

WSMETHOD TESTESOAP WSRECEIVE cErro WSSEND cReturn WSSERVICE TESTETOTVS
Local lReturn

Begin Transaction 

If Alltrim(cErro)=="S"
	SetSoapFault("ERRO","ERRO SOAPFAULT SEM DISARM!")
	Conout("**********ERRO SOAPFAULT SEM DISARM!"+time()+"**********")
	::cReturn:="ERRO SEM DISARM"  
	lReturn:=.F.
ElseIf Alltrim(cErro)=="D"
	SetSoapFault("ERRO","ERRO SOAPFAULT COM DISARM!")
	Conout("**********ERRO SOAPFAULT COM DISARM! "+time()+"**********")
	::cReturn:="ERRO COM DISARM"  
	lReturn:=.F.
    DisarmTransaction()
Else
	::cReturn:="OK" 
	lReturn:=.T.
Endif

End Transaction 

Return lReturn
