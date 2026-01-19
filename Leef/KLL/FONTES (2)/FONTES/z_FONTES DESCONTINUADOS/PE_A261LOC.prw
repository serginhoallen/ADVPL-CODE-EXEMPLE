#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A261LOC
Função para validação do Local de Origem e Destino de Transferências

Busca os armazéns permitidos para o usuário, tanto na origem, quanto no
destino de transferências ... 
Apenas para MATA261

@type function
@author Rafael Scheibler
@since 28/01/2021
@version P12.1.25

@return null
/*/
User Function A261LOC

Local lRet := .t.
Local _cUsrTrans := RetCodUsr()
Local nOpcao    := PARAMIXB[3]
Local cArmDig   := PARAMIXB[2]

IF "MATA261" $ FUNNAME()

    DBSelectArea("ZZF")
    DBSetOrder(1)
    IF DBSeek(xFilial("ZZF")+_cUsrTrans)
        IF nOpcao == 1
            lRet := cArmDig $ ZZF->ZZF_ORPERM
        ELSEIF nOpcao == 2
            lRet := cArmDig $ ZZF->ZZF_DEPERM
        ENDIF
    else
        MsgAlert("Você não tem permissão para transferência deste Armazém","A L E R T A")
        &__READVAR := SPACE(TamSX3("D3_LOCAL")[1])
        Return .f.
    ENDIF

ENDIF   

if !lRet .and. nOpcao == 1
    MsgAlert("Local de Origem não permitido!","A T E N Ç Ã O")
elseif !lRet .and. nOpcao == 2
    MsgAlert("Local de Destino não permitido!","A T E N Ç Ã O")
endif

Return lRet
