#Include 'Protheus.ch'

/*/{Protheus.doc} MSC1110D
Ponto de Entrada valida exclusão de Solicitacao de Compras

@author  Rafael Scheibler
@since   04/10/2021
@version P12.1.25

@return _lOk = .T. : Permite excusao | .F. : Não permite exclusao
/*/

User Function MSC1110D()

Local lRet := .f.

IF RetCodUsr() == SC1->C1_USER
    lRet := .t.
ELSE
    MsgAlert("Solicitações de Compras somente podem ser excluídos pelo seu criador!", "ATENÇÃO")
ENDIF

Return lRet
