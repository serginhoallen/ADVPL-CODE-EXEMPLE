#Include "TOTVS.ch"
#Include "PROTHEUS.CH"
#Include "TBICONN.ch"


/*/{Protheus.doc} DLA150MK
//Ponto de entrada:  Marca ou Desmarca todos os servicos de uma mesma Carga/Documento
@author Celso Rene
@since 06/07/2019
@version 1.0
@type function
/*/
User Function DLA150MK()

Local _aArea := GetARea()
Local _lRet  := .T.

if ( DCF->DCF_SERVIC == "907" .and. DCF->DCF_STSERV $ "012" .and. !Empty(DCF->DCF_OK) )
    
    dbSelectArea("SC5")
    dbSetOrder(1)
    dbSeek(xFilial("SC5") + Alltrim(DCF->DCF_DOCTO))
    if (Found())
        dbSelectArea("DCS")
        dbSetOrder(2) //DCS_FILIAL+DCS_CARGA+DCS_PEDIDO+DCS_CODMNT                                                                                                                      
        dbSeek(xFilial("DCS") + Padr( "" , TamSx3("DCS_CARGA")[1] ) + SC5->C5_NUM )
        if !(Found())
            _lRet  := .F.
            //oBrowse:cMark := ""
            Reclock('DCF',.F.)
			    DCF->DCF_OK := ""
			MsUnlock()
            oBrowse:Refresh()
            GETDREFRESH()
            Aviso("# Doc. Montagem Volume","Documento Montagem Volume não encontrado para o pedido de venda: " + SC5->C5_NUM + chr(10) +;
            ", crie um volume para o pedido.", { "OK"} , 2 ) 
        endIf

    endif

endif

RestArea(_aArea)


Return(_lRet)
