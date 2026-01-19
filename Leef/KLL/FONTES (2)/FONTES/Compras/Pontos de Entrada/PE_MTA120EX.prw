#Include 'Protheus.ch'

/*/{Protheus.doc} MTA120EX
Ponto de Entrada valida exclusão de Pedido de Compras

@author  Rafael Scheibler
@since   04/10/2021
@version P12.1.25

@return _lOk = .T. : Permite excusao | .F. : Não permite exclusao
/*/

User Function MTA120EX()

Local lRet := .f.

IF RetCodUsr() == SC7->C7_USER
    lRet := .t.
ELSE
    MsgAlert("Pedidos de Compras somente podem ser excluídos pelo seu criador!", "ATENÇÃO")
ENDIF

Return lRet
