#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} A265NACD
Valida Endereçamento via Protheus ou ACD ( [ ] ) --> lReto
Se o serviço for 800 não permitirá fazer o endereçamento

@type function
@author Rafael Scheibler
@since 10/12/2020
@version P12.1.25

@return null
/*/

User Function A265NACD()

Local lRet      := .t.
Local _lTelnet  := IsTelnet()

    DbSelectArea("DCF")
    DbSetOrder(9) //DCF_FILIAL+DCF_ID+DCF_SEQUEN
    IF DBSEEK(xFilial("DCF")+SDA->DA_IDDCF) .and. !_lTelnet .and. !"000000" $ RetCodUsr()
        IF DCF->DCF_SERVIC == "800"
            lRet := .f.
            MsgAlert("Produtos com CQ não podem usar esta rotina! Faça a conferência via coletor.", "A T E N Ç Ã O")
        ENDIF
    ENDIF

Return lRet
