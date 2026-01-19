#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} DWPCOM07

    20220927
    Chama a rotina pra efetuar download do XML no SEFAZ
    e
    Logo chama a rotina padrão de importação XML

@type function
@version  
@author DWT Luciano Souza
@since 27/09/2022
@return variant, return_description
/*/
User Function DWPCOM07()
Local lRetorno AS Boolean

    lRetorno := .T.

    RPCSetEnv("01","00",,,"COM",,)

        GetXML()

        COLAUTOREAD()

    ConOut( "--->>> DWPCOM07 FIM <<<--- ")

    RpcClearEnv()

Return lRetorno

Static Function GetXML()

    ConOut( "--->>> DWPCOM07 INICIO <<<--- ")

Return .T.

