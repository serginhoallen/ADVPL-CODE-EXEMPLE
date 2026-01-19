#Include "Protheus.ch"
#INCLUDE "RWMAKE.CH"
#INCLUDE "Topconn.ch"


/*/{Protheus.doc} FA040DEL
//O ponto de entrada FA040DEL tem como finalidade permitir executar rotinas personalizadas após o
//termino do processamento de exclusão do título, a partir da opção 'Excluir' do cadastro de contas a receber. 
//Neste ponto de entrada o título a receber já foi excluído da base de dados de contas a receber. 
//Não recebe parâmetros e não retorna nenhum resultado.
@author Celso Rene
@since 07/02/2019
@version 1.0
@type function
/*/
User Function FA040DEL()

if (cEmpAnt == "01" .and. !Empty( SE1->E1_NUMBCO ))

    dbSelectArea("ZE9")
    dbSetOrder(1) //ZE9_FILIAL + ZE9_PREFIX +  ZE9_NUM + ZE9_PARCEL
    dbSeek(xFilial("ZE9") + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA)
    if (Found())
        dbSelectArea("ZE9")
        do while (!ZE9->(EOF()) .and. ZE9->ZE9_PREFIX + ZE9->ZE9_NUM + ZE9->ZE9_PARCEL == SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA )
            //if (Alltrim(ZE9->ZE9_OCORRE) == "01")
                RecLock("ZE9",.F.)
                ZE9->ZE9_OCORRE := "02"
                ZE9->(MsUnlock())
            //endif
            ZE9->(dbSkip())
        enddo
    endIf

    dbCloseArea("ZE9")

endif


Return()
