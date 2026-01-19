#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PEMONLLK

Ponto de Entrada do Monitor Logi - Valida linha do gride da NF.

@author    Joaquim Novaes Jr
@version   12
@since     22/08/2024
/*/
//------------------------------------------------------------------------------------------

User Function PEMONLLK(aCols,oXML)

    Local lRet := .T.
    Local cNCM_SB1 := aCols[n,GdfieldPos("NCMPROD")]
    Local cNCM_XML := aCols[n,GdfieldPos("NCMXML")]
    
    If SubStr(cNCM_SB1,1,4) <> SubStr(cNCM_XML,1,4)
        Aviso("Atenção!!!","Divergência entre NCM do produto e do XML importado. Obrigatório que os 4 primeiros dígitos do NCM sejam iguais:"+Chr(13)+Chr(10)+"NCM Produto XML: "+AllTrim(cNCM_XML)+Chr(13)+Chr(10)+"NCM Produto Protheus: "+AllTrim(cNCM_SB1),{"Ok"},3)
        lRet := .T.
    EndIf

Return(lRet)
