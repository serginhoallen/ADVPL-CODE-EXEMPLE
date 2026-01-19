#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLG03
Função para validar TES conforme tipo do produto
Preenche apenas o D1_TES

@type function
@author Edson Deluca
@since 13/12/2021
@version P12.1.27

@return D1_TES
/*/

User Function KLLG03()

Local aArea := GetAra()
Local cRet  := ""
Local cTES  := M->D1_TES

dbSelectArea("SB1")
If SB1->B1_TIPO=="AI"
    dbSelectArea("SF4")
    dbSetOrder(1)
    If dbSeek(FWxFilial("SF4")+cTES,.F.)
        If SF4->F4_ESTOQUE == "S"
            MsgStop("Produto Ativo Imobilizado não pode uasr TES que movimenta estoque, Verifique!")
            Return cRet
        EndIf
    EndIf
EndIf

RestArea(aArea)
Return cTES
