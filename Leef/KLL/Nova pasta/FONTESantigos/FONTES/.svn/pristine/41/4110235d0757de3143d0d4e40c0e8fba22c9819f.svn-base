#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLA009
Apaga os empenhos com QTDEORI zerados

@type function
@author Rafael Scheibler
@since 01/09/2020
@version P12.1.25

@return
/*/

User Function KLLA009()

Local cComando := "DELETE FROM "+RetSqlName("SD4")+" WHERE (D4_QTDEORI = 0 AND D_E_L_E_T_ <> '*') OR D_E_L_E_T_ = '*' "
Local cBanco := Alltrim(Upper(TCGetDb()))

TCSQLEXEC(cComando)
IF substr(cBanco,1,6) == "ORACLE"
    TCSQLEXEC("COMMIT")
Endif

Return
