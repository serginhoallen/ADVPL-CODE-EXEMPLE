#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} GetNextA4
Pega o Próximo Numero para a A4 e grava no parâmetro para não 

@type function
@author Rafael Scheibler
@since 17/03/2021
@version P12.1.25

@return char
/*/

User function GetNextA4()

Local cRet      := ""
Local cQuery    := ""
Local cAliasSA4 := GetNextAlias()

cQuery := "SELECT MAX(A4_COD) AS A4_COD "
cQuery += "FROM SA4020  "
cQuery += "WHERE D_E_L_E_T_ <> '*' "
cQuery += "AND A4_COD < '950324' AND LEN(A4_COD) = 6 "
//cQuery += "AND A4_COD < '950324' AND LENGTH(LTRIM(RTRIM(A4_COD))) > 5 "

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAliasSA4, .F., .F. )

If (cAliasSA4)->( EOF() )
    Alert( "Erro, contate o administrador do sistemas - Numeração inválida!" )
EndIf

cRet      := SOMA1((cAliasSA4)->A4_COD)

(cAliasSA4)->(DbCloseArea())

Return cRet
