#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLGAT001
Função para limpar ou preencher campos SH4 - Ferramenta do Cliente
Preenche apenas o H4_CODCLI

@type function
@author Rafael Scheibler
@since 16/09/2021
@version P12.1.25

@return null
/*/

User Function xSH4CLI()

Local cRet := ""

IF INCLUI
    cRet         := SPACE(TamSX3("H4_CODCLI")[1])
ENDIF

IF ALTERA
    IF M->H4_PROPRI == "S"
        cRet         := SH4->H4_CODCLI
    ELSE
        cRet         := SPACE(TamSX3("H4_CODCLI")[1])
    ENDIF
ENDIF

Return cRet

//---------------------------------------------------
User Function xSH4LOJ()

Local cRet := ""

IF INCLUI
    cRet         := SPACE(TamSX3("H4_LOJCLI")[1])
ENDIF

IF ALTERA
    IF M->H4_PROPRI == "S"
        cRet         := SH4->H4_LOJCLI
    ELSE
        cRet         := SPACE(TamSX3("H4_LOJCLI")[1])
    ENDIF
ENDIF

Return cRet
