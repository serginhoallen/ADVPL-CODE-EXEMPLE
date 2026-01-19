#include 'protheus.ch'


/*/{Protheus.doc} MS520DEL
//Esse ponto de entrada está localizado na função MaDelNfs e é executado antes da exclusão do registro da tabela SF2.
@author Celso Rene
@since 27/08/2019
@version 1.0
@type function
/*/
User Function MS520DEL()
	
Local _aArea := GetArea()

if (cEmpAnt == "01") 

    dbSelectArea("ZE9")
    dbSetOrder(1) //ZE9_FILIAL + ZE9_PREFIX +  ZE9_NUM + ZE9_PARCEL
    dbSeek(xFilial("ZE9") + SF2->F2_SERIE + SF2->F2_DOC )
    if (Found())
        dbSelectArea("ZE9")
        do while (!ZE9->(EOF()) .and. ZE9->ZE9_PREFIX + ZE9->ZE9_NUM + ZE9->ZE9_CLIENT + ZE9->ZE9_LOJA == SF2->F2_SERIE + SF2->F2_DOC + SF2->F2_CLIENTE + SF2->F2_LOJA )
            if (Alltrim(ZE9->ZE9_TIPO) == "NF")
                RecLock("ZE9",.F.)
                ZE9->ZE9_OCORRE := "02"
                ZE9->(MsUnlock())
            endif
            ZE9->(dbSkip())
        enddo
    endIf

    dbCloseArea("ZE9")

endif


RestArea(_aArea )

	
Return()