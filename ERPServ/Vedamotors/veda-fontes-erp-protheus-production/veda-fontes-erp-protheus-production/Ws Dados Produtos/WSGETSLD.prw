#INCLUDE "RESTFUL.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#include "rwmake.ch"

WSRESTFUL WSGETSLD DESCRIPTION 'VedaMotors - Consulta saldo produto' //FORMAT "application/json,text/html"

    WSDATA param1 As Char

	WSMETHOD GET Saldo;
		DESCRIPTION "Consulta saldo do produto";
		WSSYNTAX "/WSGETSLD" ;
		PRODUCES APPLICATION_JSON

END WSRESTFUL 

WSMETHOD GET Saldo WSREST WSGETSLD

  	Local aRet := {}
    Local dData := Date()
    Local cTime := Time()    

	aRet := u_VedaSaldoEstoque( Self:param1, dData, cTime )

	::SetContentType("application/json")
	
	If aRet[1]
		cRetorno := ENCODEUTF8(aRet[2])
		::SetResponse('{"Response": '+cRetorno+', "Status": "200"}')
	Else
		lRet := .F.
		cRetorno := ENCODEUTF8(aRet[2])
		SetRestFault(400,cRetorno)
	EndIf

Return aRet[1]
