#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} ACD023PR
Valida Gravação de Apontamentos da Produção Mod.1e2 e Perdas
@type function
@author
@since 20/11/2012
@version P12.1.17

@return lógico
/*/

User Function ACD023PR()

Local lRet 		 := .F.
Local cOp        := PARAMIXB[1] // Ordem de produção
Local cOperacao  := PARAMIXB[2] // Operação
Local cRecurso   := PARAMIXB[3] // Recurso
Local cOperador  := PARAMIXB[4] // Operador
Local nQtd       := PARAMIXB[5] // Quantidade
Local cTransacao := PARAMIXB[6] // Cód.Transação
Local cLote      := PARAMIXB[7] // Cód. Lote
Local cApont     := 0

dbSelectArea("SC2")
dbSetOrder(1)
    IF dbSeek(xFilial("SC2")+cOp)
	cApont := SC2->C2_QUANT - SC2->C2_QUJE
        If nQtd > cApont
		lRet := .F.
        Else
		lRet := .T.
        Endif
    ENDIF

Return lRet