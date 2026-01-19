#include "Totvs.ch"
#include "protheus.ch"
#include "rptdef.ch"
#include "tbiconn.ch"
#include "rwmake.ch"
#include "topconn.ch"  
#DEFINE EMP_USADA 2
#DEFINE FIL_USADA 6

/*/{Protheus.doc} PayTra01

Rotina para Validar se ID paytrack ja incluido

@type function
@author Katieli de Oliviera - BMTEC
@since 04/01/2022
@version P11,P12
@database SQL Server,Oracle

@history 04/01/2022, Liberacao inicial

@param oParseJSON, objeto, Objeto json com os dados enviados
@param lConta, Logico, deve incrementar a numeração 

@return caracter, ID valido

@see WsPayTrac01
@see PayTra02
@see PayTra03
@see PayTra04
@see PayTra05
@see PayTra06

/*/

User Function PayTra01(oParseJSON,lConta) //ValidaID(oParseJSON,lConta)
  
    Local cID   := oParseJSON:ID
    Local cIDValido := ""
    Local cQuery := ""
    
    CONOUT('[WSPAYTRAC - '+TIME()+'] INICIO RETORNAR SALDO')

    if SELECT("SQL_ID") <> 0
      SQL_ID->(dbCloseArea())
    endIf
    
    cQuery := "SELECT "+CRLF
	cQuery += "	 E2_IDPAYTR "+CRLF
	cQuery += "	FROM " + RetSqlName("SE2") + " SE2" +CRLF
	cQuery += " WHERE SE2.D_E_L_E_T_ <> '*' AND E2_IDPAYTR = '" + cID + "' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL_ID",.T.,.T.)
	DbSelectArea("SQL_ID");DbGoTop()	
    if SQL_ID->( !Eof() )
		CONOUT('[WSPAYTRAC - '+TIME()+'] TITULO DISPONIVEL')
		cIDValido = SQL_ID->CONTASUP
		lConta := .t.
	else
		CONOUT('[WSPAYTRAC - '+TIME()+'] TITULO REEMBOLSO JA CADASTRADO')
		cErro    := " Duplicidade de Registro. Titulo ja cadastrado."   
		lConta := .F.
	endIf
    SQL_ID->(dbCloseArea())
    
	CONOUT('[WSPAYTRAC - '+TIME()+'] FIM RETORNAR VALIDA ID')
Return cIDValido
