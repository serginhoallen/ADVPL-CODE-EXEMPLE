#DEFINE CRLF Chr(13)+Chr(10)

User Function MNTA280I

    Local lRetorno  := .T.
    Local cMsgOld	:=	""
    Local cMsgAtu	:=	""
    Local cUserName	:=	""
    
    cUserName	:=	UsrRetName(RetCodUsr())

    If Empty(M->TQB_ZDSCS1)
    	cMsgOld	:=	AllTrim(M->TQB_DESCSS)
    
    Else
    	cMsgOld	:=	AllTrim(M->TQB_ZDSCS1)
   	EndIf
	cMsgAtu	:=	"Em "	
	cMsgAtu	+=	DtoC( dDataBase ) + ' - ' + Time() + " " + CRLF
	cMsgAtu	+=	cUserName + " escreveu:" + CRLF
	cMsgAtu	+=	cMsgOld
	M->TQB_ZDSCS1	:=	cMsgAtu

    //lRetorno := MsgYesNo("Atenção", "Deseja realmente incluir/alterar esse registro?")
 
Return lRetorno
