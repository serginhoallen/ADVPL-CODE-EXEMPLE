#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTA650E
Ponto de entrada para validar se o user atual pode excluir Ops de outros usuários.

@type function
@author Rafael Scheibler
@since 23/12/2020
@version P12.1.25

@return null
/*/

user function MTA650E()

Local lRet := .f.
Local cUserAtu := RetCodUsr()

Local cUserOP := SC2->C2_BATUSR

IF cUserOP == cUserAtu
    //Pode Excluir
    lRet := .t.
ELSE

    IF !cUserAtu $ GETMV("ES_USREOP")
        MsgAlert("Você não possui permissão para excluir Ops de outro usuário.","A T E N Ç Ã O")
    ELSE
        lRet := .t.
    ENDIF

ENDIF

Return lRet
