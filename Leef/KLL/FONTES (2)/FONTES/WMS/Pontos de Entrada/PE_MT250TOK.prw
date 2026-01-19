#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MT250TOK
Ponto de Entrada não permitir apontamento via MATA250
quando produto tiver operações (SG2)
- Alterado para permitir apontamento para o armazém DS - 29/07/2021
CFE DEFINICOES DA CONTROLADORIA

@type function
@author Rafael Scheibler
@since 03/05/2019
@version P12.1.17

@return null
/*/

user function MT250TOK()

Local lRet := .t.
Local _aArea	:= GetArea()

Local cUsers := GETMV("ES_USRM250")
Local cUserA := RetCodUsr()

//Verifica o usuário permitido
IF lret .and. !cUserA $ cUsers 
    MsgAlert("Usuário não permitido", "A L E R T A")
    lRet := .f.
ENDIF

if lRet
    DBSelectArea("SG2")
    DBSetOrder(1) //G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
    IF DBSEEK(xFilial("SG2")+M->D3_COD) 
        Alert("N?o ? poss?vel apontar via MATA250. Produto com roteiro!")
    ELSE
        lRet := .t.
    ENDIF
endif

RestArea(_aArea)

return lret
