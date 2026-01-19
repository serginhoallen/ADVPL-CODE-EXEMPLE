#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT260TOK
Validacao final da MATA260 - vai verificar se o user tem permissões entre Armazem
de origem e Destino

@type function
@author Rafael Scheibler
@since 28/01/2021
@version P12.1.25

@return null
/*/
User Function MT260TOK()

Local lRet  := .t.
Local lRetO := .f.
Local lRetD := .f.
Local _cUsrTrans := RetCodUsr()

IF "MATA260" $ FUNNAME()

    DBSelectArea("ZZF")
    DBSetOrder(1)
    IF DBSeek(xFilial("ZZF")+_cUsrTrans)

        lRetO := cLocOrig $ ZZF->ZZF_ORPERM
        lRetD := cLocDest $ ZZF->ZZF_DEPERM

    else
        MsgAlert("Você não tem permissão para transferência entre estes armazéns.","A L E R T A")
        Return .f.
    ENDIF

ENDIF

lRet := lRetO .and. lRetD

if !lRet
    MsgAlert("Verifique os armazéns de Origem e Destino! SEM PERMISSÃO!!! ","A T E N Ç Ã O")
endif







Return lRet
