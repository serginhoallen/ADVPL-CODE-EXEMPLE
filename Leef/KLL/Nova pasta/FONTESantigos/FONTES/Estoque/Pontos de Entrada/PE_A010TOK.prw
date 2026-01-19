#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A010TOK
Função de Validação para inclusão ou alteração do Produto.

EM QUE PONTO: No início das validações após a confirmação da inclusão ou alteração, 
antes da gravação do Produto; deve ser utilizado para validações adicionais para a 
INCLUSÃO ou ALTERAÇÃO do Produto.

@type function
@author Rafael Scheibler
@since 10/12/2020
@version P12.1.25

@return null
/*/

User Function A010TOK()

Local lRet     := .t.

IF INCLUI
    
    IF EMPTY(M->B1_DTCAD)
        M->B1_DTCAD := dDataBase
    ENDIF

ENDIF

IF INCLUI .OR. ALTERA

    //VALIDACAO PARA DATAMATRIX MBB
    IF M->B1_XPCPCLI == "7" .AND. EMPTY(M->B1_MBBTIPO)
        MsgAlert("Informe o campo do tipo de produto MBB.","ATENCAO")
        lRet := .f.
    ENDIF

    //Validação Produto com CQ
    IF M->B1_TIPOCQ == "Q" .AND. M->B1_LOCPAD == "10" .AND. M->B5_SERVENT <> "810"
        MsgAlert("Selecione o serviço adequado para produto com CQ", "ERRO")
        lRet := .f.
    ELSEIF M->B1_TIPOCQ <> "Q" .AND. M->B1_LOCPAD == "10" .AND. M->B5_SERVENT == "810"
        MsgAlert("Selecione o serviço adequado para produto sem CQ", "ERRO")
        lRet := .f.
    ENDIF

ENDIF

Return lRet
