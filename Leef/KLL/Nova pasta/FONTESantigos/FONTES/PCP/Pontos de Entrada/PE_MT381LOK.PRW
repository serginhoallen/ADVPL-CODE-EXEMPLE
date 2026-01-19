#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT381LOK
Rotina para validar a linha e impedir a exclusão de item no empenho

@type function
@author Rafael Scheibler
@since 10/08/2020
@version P12.1.25

@return
/*/

User Function MT381LOK()

Local lRet := .T.

//Validação 1 - NÃO PERMITE EXCLUIR LINHA
if aCols[n,len(acols[n])]
    lRet := .f.
    MsgAlert("Não é permitido apagar o empenho", "A T E N Ç Ã O")
end

Return lRet
