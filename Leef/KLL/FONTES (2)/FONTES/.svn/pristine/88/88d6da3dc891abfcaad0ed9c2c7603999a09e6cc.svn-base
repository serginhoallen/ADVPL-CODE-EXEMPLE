#include 'protheus.ch'
#include 'parmtype.ch'
#include 'TOPCONN.ch'
#include 'TBICONN.ch'

/*/{Protheus.doc} MA330FIM
Executa limpeza tabelas SB2 E SB9 COM LOCAL VAZIO

@type function
@author Rafael Scheibler
@since 01/07/2021
@version P12.1.25

@return char
/*/

User Function MA330FIM()

Local cComando1 := "DELETE FROM "+RetSqlName("SB2")+" WHERE B2_LOCAL = ' ' "
Local cComando2 := "DELETE FROM "+RetSqlName("SB9")+" WHERE B9_LOCAL = ' ' "
Local cBanco    := Alltrim(Upper(TCGetDb()))

//Limpa SB2
TCSQLEXEC(cComando1)
IF "ORACLE" $ cBanco
    TCSQLEXEC("COMMIT")
Endif

//Limpa SB9
TCSQLEXEC(cComando2)
IF "ORACLE" $ cBanco
    TCSQLEXEC("COMMIT")
Endif

Return
