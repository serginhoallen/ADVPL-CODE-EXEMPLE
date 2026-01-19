#INCLUDE "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "PARMTYPE.CH"

/*/{Protheus.doc} KLLC6TES
Rotina de validação de edição do campo C6_TES NO PEDIDO DE VENDAS

@type function
@author Rafael Scheibler
@since 19/04/2021 
@version P12.1.25

@return null
/*/
User Function KLLC6TES()

Local lRet  := .f.
Local cUser := RetCodUsr()

if cUser $ GETMV("ES_USRTESP")
    lRet := .t.
endif

Return lRet
