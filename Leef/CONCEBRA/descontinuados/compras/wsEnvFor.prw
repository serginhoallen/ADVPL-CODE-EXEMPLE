#INCLUDE 'TOTVS.CH'
#INCLUDE 'RESTFUL.CH'
#INCLUDE "topconn.ch"


#DEFINE STR001 'Rota_ConfirmacaoRecebimentoFornecedor'

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦ wdEnvFor  ¦ Autor ¦João Elso      ¦ Data ¦ 2020/06/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦E-mail	 ¦ joaoelsovieira@gmail.com									  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Webservice para receber a confirmacao de download da capa  ¦¦¦
¦¦¦do pedido de compras                                                   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
/*
WSRESTFUL COM001 DESCRIPTION STR001 FORMAT APPLICATION_JSON

    WSMETHOD POST DESCRIPTION STR001 WSSYNTAX '/COM001'

END WSRESTFUL


WSMETHOD POST WSSERVICE COM001
    local aArea := getArea()
    local lRet := .F.
    local cError := ""
    local dtRecebi := Date()

    If Len(::aURLParms) > 0
        cId := ::aURLParms[1]
        cId := substring(cId,at("=",cId)+1,len(cId))
    endif

    DbSelectArea("ZZH")
    ZZH->(DbSetOrder(2))//ZZH_ARQUIV, R_E_C_N_O_, D_E_L_E_T_


    if ZZH->(DbSeek(cId))
        //Alteracao
        ZZH->(RecLock("ZZH",.F.))
        ZZH->ZZH_RECEBI := .T.
        ZZH->ZZH_DTREC := dtRecebi

        ZZH->(MsUnlock())
        lRet := .T.
    endif
    
    if lRet
        u_GwLog("\openroad\COM001.log","Finalizado importacao com sucesso!")
        ::SetResponse(EncodeUtf8('{"errorCode":0,"errorMessage":"Operation completed successfully" }'))
    else
        EncodeUtf8((cError))
        SetRestFault(200, cError,.T.)
    endif
    restArea(aArea)
Return lRet
*/
