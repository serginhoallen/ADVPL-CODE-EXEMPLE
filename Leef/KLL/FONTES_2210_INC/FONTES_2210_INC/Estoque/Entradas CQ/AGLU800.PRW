#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE "APVT100.CH"

/*/{Protheus.doc} AGLU800
Programa que fará a aglutinação de serviços WMS de Conferência

@type function
@author Rafael Scheibler
@since 01/12/2021
@version P12.1.25

@return
/*/

User Function AGLU800()

Local cDocumento := SF1->F1_DOC
Local cSerie     := SF1->F1_SERIE
Local cFornece   := SF1->F1_FORNECE
Local cLoja      := SF1->F1_LOJA
Local dDTDigit   := SF1->F1_DTDIGIT
Local cQryProd   := ""

    cQryProd := "SELECT DISTINCT D1_COD "
    cQryProd += "FROM "+RetSqlName("SD1")+"  "
    cQryProd += "WHERE D_E_L_E_T_ <> '*' "
    cQryProd += "AND D1_DOC = '"+cDocumento+"' "
    cQryProd += "AND D1_SERIE = '"+cSerie+"' "
    cQryProd += "AND D1_FORNECE = '"+cFornece+"' "
    cQryProd += "AND D1_LOJA = '"+cLoja+"' "
    cQryProd += "AND D1_DTDIGIT = '"+DTOS(dDTDigit)+"' "
    cQryProd += "ORDER BY D1_COD "

    DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQryProd ), "TMP", .F., .F. )
    
    While TMP->(!EOF())
        
        xAgrupa(TMP->D1_COD,cDocumento,cSerie,cFornece,cLoja,dDTDigit)

        TMP->(DBSkip())
    EndDo

    TMP->(DBCloseArea())

RETURN

//Rotina que agrupa todos os serviços de um produto, wms 800 no mesmo documento
Static Function xAgrupa(cProduto,cDocumento,cSerie,cFornece,_cLoja,dDTDigit)

Local cServico   := "800"
Local cQuery     := ""
Local cAlias800  := GetNextAlias()
Local aDados     := {}
Local i
Local nQtde      := 0
Local cBanco     := Alltrim(Upper(TCGetDb()))

    cQuery := "SELECT SDB.DB_IDDCF,SDB.DB_QUANT,SDB.R_E_C_N_O_ RECNOSDB,DCF.R_E_C_N_O_ RECNODCF,SDA.R_E_C_N_O_ RECNOSDA "
    cQuery += "FROM "+RetSqlName("SDB")+" SDB INNER JOIN "+RetSqlName("DCF")+" DCF ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"' AND DCF.DCF_ID = SDB.DB_IDDCF "
    cQuery += "                               INNER JOIN "+RetSqlName("SDA")+" SDA ON SDA.DA_FILIAL = SDB.DB_FILIAL AND SDA.DA_IDDCF = SDB.DB_IDDCF "
    cQuery += "WHERE DB_ORIGEM = 'SD1' "
    cQuery += "AND DB_SERVIC = '"+cServico+"' "
    cQuery += "AND DB_DATA = '"+DTOS(dDTDigit)+"' "
    cQuery += "AND DB_DOC = '"+cDocumento+"' "
    cQuery += "AND DB_SERIE = '"+cSerie+"' "
    cQuery += "AND DB_CLIFOR = '"+cFornece+"' "
    cQuery += "AND DB_LOJA = '"+cLoja+"' "
    cQuery += "AND DB_PRODUTO = '"+cProduto+"' "
    cQuery += "AND SDB.D_E_L_E_T_ <> '*' AND DCF.D_E_L_E_T_ <> '*' AND SDA.D_E_L_E_T_ <> '*' "
    cQuery += "AND SDB.DB_ESTORNO <> 'S' AND DB_ATUEST = 'N' "
    cQuery += "ORDER BY SDB.DB_IDDCF "

    DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias800, .F., .F. )

    While (cAlias800)->(!eof())
        aadd(aDados,{(cAlias800)->DB_IDDCF,(cAlias800)->DB_QUANT,(cAlias800)->RECNOSDB,(cAlias800)->RECNODCF,(cAlias800)->RECNOSDA})
        (cAlias800)->(DBSkip())
    Enddo
    (cAlias800)->(DbCloseArea())

    IF LEN(aDados) > 1 //Se é zero ou 1 nao faz nada
    
        For i:=2 to len(aDados)
            nQtde := nQtde + aDados[i,2]

            DbSelectArea("SDB")
            SDB->( dbGoto( aDados[i,3] ) )
            RecLock("SDB", .f.)
                SDB->(DBDELETE())
            MsUnlock()

            DbSelectArea("SDA")
            SDA->( dbGoto( aDados[i,5] ) )
            RecLock("SDA", .f.)
                SDA->(DBDELETE())
            MsUnlock()

            DbSelectArea("DCF")
            DCF->( dbGoto( aDados[i,4] ) )
            RecLock("DCF", .f.)
                DCF->(DBDELETE())
            MsUnlock()
            
        Next

        //Adiciona a quantidade acumulada no primeiro registro SDB
        DbSelectArea("SDB")
        SDB->( dbGoto( aDados[1,3] ) )
        RecLock("SDB", .f.)
            SDB->DB_QUANT  := SDB->DB_QUANT + nQtde 
        MsUnlock()

        //Adiciona a quantidade acumulada no primeiro registro SDA
        DbSelectArea("SDA")
        SDA->( dbGoto( aDados[1,5] ) )
        RecLock("SDA", .f.)
            SDA->DA_SALDO  := SDA->DA_SALDO + nQtde 
            SDA->DA_QTDORI := SDA->DA_QTDORI + nQtde
        MsUnlock()

        //Adiciona a quantidade acumulada no primeiro registro SDB
        DbSelectArea("DCF")
        DCF->( dbGoto( aDados[1,4] ) )
        RecLock("DCF", .f.)
            DCF->DCF_QUANT  := DCF->DCF_QUANT + nQtde 
        MsUnlock()

    ENDIF

    cComando1 := "DELETE FROM "+RetSqlName("DCF")+" WHERE DCF_DOCTO = '"+cDocumento+"' AND DCF_SERIE = '"+cSerie+"' AND DCF_CLIFOR = '"+cFornece+"' AND D_E_L_E_T_ = '*' "
    cComando2 := "DELETE FROM "+RetSqlName("SDB")+" WHERE DB_DOC = '"+cDocumento+"' AND DB_SERIE = '"+cSerie+"' AND DB_CLIFOR = '"+cFornece+"' AND DB_ATUEST = 'N' AND D_E_L_E_T_ = '*' "
    cComando3 := "DELETE FROM "+RetSqlName("SDA")+" WHERE DA_DOC = '"+cDocumento+"' AND DA_SERIE = '"+cSerie+"' AND DA_CLIFOR = '"+cFornece+"' AND D_E_L_E_T_ = '*' "

    //Limpa DCF
    TCSQLEXEC(cComando1)
    IF "ORACLE" $ cBanco
        TCSQLEXEC("COMMIT")
    Endif

    //LIMPA SDB
    TCSQLEXEC(cComando2)
    IF "ORACLE" $ cBanco
        TCSQLEXEC("COMMIT")
    Endif

    //LIMPA SDA
    TCSQLEXEC(cComando3)
    IF "ORACLE" $ cBanco
        TCSQLEXEC("COMMIT")
    Endif

Return





