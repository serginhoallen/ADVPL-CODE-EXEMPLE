#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} DL150BEX
Este Ponto de Entrada é executado apenas quando as Ordens de Serviço são executadas 
manualmente pela rotina de Execução de Serviços (WMSA150).

Objetivo: impedir que os serviços sejam estornados indevidamente

@type function
@author Rafael Scheibler
@since 20/10/2021
@version P12.1.25

@return null
/*/

User Function DL150BEX()

Local nOpcao := PARAMIXB[1]
Local lRet := .T.
Local cUserP := GETMV("ES_ESOSWMS") //User permitido estorno OS WMS

If nOpcao == 2 .AND. !RetCodUsr() $ cUserP //-- Estorno de OS
      MsgInfo('Você não tem permissão para estornar OS WMS','DL150BEX')
      lRet := .F.
EndIf

Return lRet
