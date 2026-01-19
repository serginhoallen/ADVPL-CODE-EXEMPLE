#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT381EXC
Rotina para gravar Log de exclusão de Empenhos

@type function
@author Rafael Scheibler
@since 10/08/2020
@version P12.1.25

@return
/*/

User Function MT381EXC()

Local lRet     := .t.

Local dData := Date()
Local cHora := Time()
Local cRotina := Funname()

RecLock("ZZL", .T.)
    ZZL_FILIAL  := xFilial("ZZL")
    ZZL_TIPO    := "E"
    ZZL_OP      := cOP
    ZZL_DATA    := dData
    ZZL_HORA    := cHora
    ZZL_USER    := RetCodUsr()
    ZZL_CAMPO   := ""
    ZZL_OLDV    := ""
    ZZL_NEWV    := ""
    ZZL_HOST    := UPPER(GetComputerName())
    ZZL_MODULO  := CMODULO
    ZZL_ROTINA  := cRotina
MsUnlock()

Return lRet
