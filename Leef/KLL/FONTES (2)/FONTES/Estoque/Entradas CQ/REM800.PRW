#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE "APVT100.CH"

/*/{Protheus.doc} REM800
Programa que fará exclusão de Serviço WMS 800 quando NF é excluída do sistema

@type function
@author Rafael Scheibler
@since 01/12/2021
@version P12.1.25

@return
/*/

User Function REM800()

Local cDocumento := SF1->F1_DOC
Local cSerie     := SF1->F1_SERIE
Local cFornece   := SF1->F1_FORNECE
Local cLoja      := SF1->F1_LOJA
Local dDTDigit   := SF1->F1_DTDIGIT
Local cServico   := "800"

Local cQuery    := ""
Local cAlias800 := GetNextAlias()

    cQuery := "SELECT SDB.DB_IDDCF,SDB.R_E_C_N_O_ RECNOSDB,DCF.R_E_C_N_O_ RECNODCF "
    cQuery += "FROM "+RetSqlName("SDB")+" SDB INNER JOIN "+RetSqlName("DCF")+" DCF ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"' AND DCF.DCF_ID = SDB.DB_IDDCF "

    cQuery += "WHERE DB_ORIGEM = 'SD1' "
    cQuery += "AND DB_SERVIC = '"+cServico+"' "
    cQuery += "AND DB_DATA = '"+DTOS(dDTDigit)+"' "
    cQuery += "AND DB_DOC = '"+cDocumento+"' "
    cQuery += "AND DB_SERIE = '"+cSerie+"' "
    cQuery += "AND DB_CLIFOR = '"+cFornece+"' "
    cQuery += "AND DB_LOJA = '"+cLoja+"' "
    cQuery += "AND SDB.D_E_L_E_T_ <> '*' AND DCF.D_E_L_E_T_ <> '*' "
    cQuery += "AND SDB.DB_ESTORNO <> 'S' AND DB_ATUEST = 'N' AND SDB.DB_STATUS = '4' "
    cQuery += "ORDER BY SDB.DB_IDDCF "

    DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias800, .F., .F. )

    While (cAlias800)->(!eof())
        
        //REMOVE DCF
        DbSelectArea("DCF")
        DCF->(DBGoTo((cAlias800)->RECNODCF))
        RecLock("DCF", .F.)
            DCF->(DBDELETE())
        MsUnlock()

        //REMOVE SDB
        DbSelectArea("SDB")
        SDB->(DBGoTo((cAlias800)->RECNOSDB))
        RecLock("SDB", .F.)
            SDB->(DBDELETE())
        MsUnlock()

        (cAlias800)->(DBSkip())

    Enddo
    (cAlias800)->(DbCloseArea())

Return
