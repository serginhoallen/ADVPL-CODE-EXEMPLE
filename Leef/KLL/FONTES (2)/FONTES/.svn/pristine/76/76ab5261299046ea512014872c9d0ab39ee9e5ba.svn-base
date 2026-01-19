#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} WV073GQL
Executar tratamentos adicionais a partir do registro de produtos conferidos - ENTRADACQ
- Se serviço 800 e quantidade lida for maior que o registro unico do produto/lote/documento 
-- Abortará a leitura atual + mensagem refazer conferencia

@type function
@author Rafael Scheibler
@since 16/12/2021
@version P12.1.25

@return null
/*/

User Function WV073GQL()

Local lRet      := .t.

    IF SDB->DB_QTDLID <> SDB->DB_QUANT .and. SDB->DB_SERVIC = '800'
        DLVTAviso("ERRO","QTD LIDA DIFERNETE DO LOTE. REFAZER CONFERENCIA.") 
        lRet := .f. 
    ENDIF

Return lRet
