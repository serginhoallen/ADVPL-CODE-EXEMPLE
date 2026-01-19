#include "rwmake.ch"

User Function KLLQ01()

Local _aArea := GetArea()

If !MsgYesNo("Deseja replicar este resultado para todos os itens da NF que tem produto e lote iguais ?")
    RestArea(_aArea)
    Return
EndIf

Processa( {|| xReplica() }, "Aguarde...", "Replicando resultados...",.F.)   

RestArea(_aArea)
Return


**************************
Static Function xReplica()
**************************

Local _cNotaFiscal := QEK->QEK_NTFISC
Local _cSerie      := QEK->QEK_SERINF
Local _cProduto    := QEK->QEK_PRODUT
Local _cLote       := QEK->QEK_LOTE
Local _cFornec     := QEK->QEK_FORNEC
Local _cLojaFor    := QEK->QEK_LOJFOR
Local _cNumSeq     := QEK->QEK_NUMSEQ
Local _cItemNF     := QEK->QEK_ITEMNF
Local _cEntInv     := QEK->QEK_ENTINV
Local _cLotInv     := QEK->QEK_LOTINV
Local _cCerfor     := QEK->QEK_CERFOR
Local _cCerqua     := QEK->QEK_CERQUA
Local _cIdente     := QEK->QEK_IDENTE
Local _cIdeinv     := QEK->QEK_IDEINV
Local _cQuery      := ""
Local _nRet        := 0
Local nRegQEK      := RECNO()
Local _aAreaQEK    := GetArea()
Local _nRev := 0
//BUSCA DADOS DO REGISTRO POSICIONADO E SUAS TABELA DERIVADAS

_cQuery := ""
_cQuery := " SELECT * FROM "+RetSqlName("QEK")+" QEK "
_cQuery += " WHERE QEK.D_E_L_E_T_=' ' "
_cQuery += " AND QEK.QEK_NTFISC = '"+AllTrim(_cNotaFiscal)+"' "
_cQuery += " AND QEK.QEK_PRODUT = '"+AllTrim(_cProduto)+"' "
_cQuery += " AND QEK.QEK_SERINF = '"+AllTrim(_cSerie)+"' "
_cQuery += " AND QEK.QEK_LOTE = '"+AllTrim(_cLote)+"' "
_cQuery += " AND QEK.QEK_FORNEC = '"+AllTrim(_cFornec)+"' "
_cQuery += " AND QEK.QEK_LOJFOR = '"+AllTrim(_cLojaFor)+"' "
 _cQuery += " AND QEK.QEK_ITEMNF = '"+AllTrim(_cItemNF)+"' "      // comentado por Assis em 010223 0930

Iif(Select("TMPQEK")>0,TMPQEK->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPQEK")

dbSelectArea("TMPQEK")
dbGoTop()
If TMPQEK->(Eof())
    MsgStop("Nao tem itens desta NF com produto e lotes iguais para replicar...")
    Return
EndIf

dbSelectARea("TMPQEK")
dbGoTop()

//=================================================================================

_cQuery := ""
_cQuery := " SELECT * FROM "+RetSqlName("QEK")+" QEK "
_cQuery += " WHERE QEK.D_E_L_E_T_=' ' "
_cQuery += " AND QEK.QEK_NTFISC = '"+AllTrim(_cNotaFiscal)+"' "
_cQuery += " AND QEK.QEK_PRODUT = '"+AllTrim(_cProduto)+"' "
_cQuery += " AND QEK.QEK_SERINF = '"+AllTrim(_cSerie)+"' "
_cQuery += " AND QEK.QEK_LOTE = '"+AllTrim(_cLote)+"' "
_cQuery += " AND QEK.QEK_FORNEC = '"+AllTrim(_cFornec)+"' "
_cQuery += " AND QEK.QEK_LOJFOR = '"+AllTrim(_cLojaFor)+"' "
//_cQuery += " AND QEK.QEK_ITEMNF <> '"+AllTrim(_cItemNF)+"' "// Douglas Fraga 030223 chamado 63304

Iif(Select("TMPQRY")>0,TMPQRY->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPQRY")

dbSelectArea("TMPQRY")
dbGoTop()
If TMPQRY->(Eof())
    MsgStop("Nao tem itens desta NF com produto e lotes iguais para replicar...")
    Return
EndIf

_cQuery := ""
_cQuery := " SELECT COUNT(*) AS NREGISTROS FROM "+RetSqlName("QEK")+" QEK "
_cQuery += " WHERE QEK.D_E_L_E_T_=' ' "
_cQuery += " AND QEK.QEK_NTFISC = '"+AllTrim(_cNotaFiscal)+"' "
_cQuery += " AND QEK.QEK_PRODUT = '"+AllTrim(_cProduto)+"' "
_cQuery += " AND QEK.QEK_SERINF = '"+AllTrim(_cSerie)+"' "
_cQuery += " AND QEK.QEK_LOTE = '"+AllTrim(_cLote)+"' "
_cQuery += " AND QEK.QEK_FORNEC = '"+AllTrim(_cFornec)+"' "
_cQuery += " AND QEK.QEK_LOJFOR = '"+AllTrim(_cLojaFor)+"' "
_cQuery += " AND QEK.QEK_ITEMNF <> '"+AllTrim(_cItemNF)+"' "

Iif(Select("TMPCON")>0,TMPCON->(dbCloseArea()),Nil)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPCON")

dbSelectArea("TMPCON")
dbGoTop()
_nRegistros := TMPCON->NREGISTROS

dbSelectARea("TMPQRY")
dbGoTop()

procregua(_nRegistros)

BEGIN TRANSACTION

While TMPQRY->(!Eof())

    IncProc()

    _cQuery := ""
    _cQuery := " SELECT * FROM "+RetSqlName("QER")+" QER "
    _cQuery += " WHERE QER.D_E_L_E_T_=' ' "
    _cQuery += " AND QER.QER_NTFISC = '"+AllTrim(_cNotaFiscal)+"' "
    _cQuery += " AND QER.QER_PRODUT = '"+AllTrim(_cProduto)+"' "
    _cQuery += " AND QER.QER_SERINF = '"+AllTrim(_cSerie)+"' "
    _cQuery += " AND QER.QER_LOTE = '"+AllTrim(_cLote)+"' "
    _cQuery += " AND QER.QER_FORNEC = '"+AllTrim(_cFornec)+"' "
    _cQuery += " AND QER.QER_LOJFOR = '"+AllTrim(_cLojaFor)+"' "
    _cQuery += " AND QER.QER_ITEMNF = '"+AllTrim(_cItemNF)+"' "

    Iif(Select("TMPQER")>0,TMPQER->(dbCloseArea()),Nil)
    dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPQER")

    dbSelectArea("TMPQER")
    dbGoTop()

    While TMPQER->(!Eof())
        
        aAreaQA2 := GetArea()
        _cChave  := QA_SXESXF("QER","QER_CHAVE",,4)
        RestArea(aAreaQA2)

        _cQuery := "UPDATE "+RetSqlName("QER")+" QER SET D_E_L_E_T_='*',R_E_C_D_E_L_ = R_E_C_N_O_ WHERE "
        _cQuery += "QER.QER_NTFISC = '"+AllTrim(_cNotaFiscal)+"' "
        _cQuery += "AND QER.QER_PRODUT = '"+AllTrim(_cProduto)+"' "
        _cQuery += "AND QER.QER_SERINF = '"+AllTrim(_cSerie)+"' "
        _cQuery += "AND QER.QER_LOTE = '"+AllTrim(_cLote)+"' "
        _cQuery += "AND QER.QER_FORNEC = '"+AllTrim(_cFornec)+"' "
        _cQuery += "AND QER.QER_LOJFOR = '"+AllTrim(_cLojaFor)+"' "
        _cQuery += "AND QER.QER_ITEMNF = '"+AllTrim(TMPQRY->QEK_ITEMNF)+"' "
//
        _nRet := TCSQLEXEC(_cQuery)
        _nRev++
        dbSelectArea("QER")
        If RecLock("QER",.T.)
            QER->QER_FILIAL := FWxFilial("QER")
            QER->QER_PRODUT := TMPQER->QER_PRODUT
            QER->QER_REVI   := STRzero(_nREV,2,0)
            QER->QER_FORNEC := TMPQER->QER_FORNEC
            QER->QER_LOJFOR := TMPQER->QER_LOJFOR
            QER->QER_DTENTR := STOD(TMPQER->QER_DTENTR)
            QER->QER_LOTE   := TMPQER->QER_LOTE
            QER->QER_RASTRE := TMPQER->QER_RASTRE
            QER->QER_LABOR  := TMPQER->QER_LABOR
            QER->QER_ENSAIO := TMPQER->QER_ENSAIO
            QER->QER_DTMEDI := STOD(TMPQER->QER_DTMEDI)
            QER->QER_HRMEDI := TMPQER->QER_HRMEDI
            QER->QER_AMOSTR := TMPQER->QER_AMOSTR
            QER->QER_FILMAT := TMPQER->QER_FILMAT
            QER->QER_ENSR   := TMPQER->QER_ENSR
            QER->QER_RESULT := TMPQER->QER_RESULT
            QER->QER_MBROWS := TMPQER->QER_MBROWS
            QER->QER_CHAVE  := _cCHAVE
            QER->QER_METODO := TMPQER->QER_METODO
            QER->QER_RVDOC  := TMPQER->QER_RVDOC
            QER->QER_DTINI  := STOD(TMPQER->QER_DTINI)
            QER->QER_HRINI  := TMPQER->QER_HRINI
            QER->QER_DTFIM  := STOD(TMPQER->QER_DTFIM)
            QER->QER_HRFIM  := TMPQER->QER_HRFIM
            QER->QER_NISERI  := TMPQER->QER_NISERI
            QER->QER_TIPONF := TMPQER->QER_TIPONF
            QER->QER_NUMSEQ := TMPQRY->QEK_NUMSEQ
            QER->QER_NTFISC := TMPQER->QER_NTFISC
            QER->QER_SERINF := TMPQER->QER_SERINF
            QER->QER_ITEMNF := TMPQRY->QEK_ITEMNF
            QER->QER_SDOC   := TMPQER->QER_SDOC
            MsUnLock("QER")
        EndIf

        _cQuery := ""
        _cQuery := " SELECT * FROM "+RetSqlName("QES")+" QES "
        _cQuery += " WHERE QES.D_E_L_E_T_=' ' "
        _cQuery += " AND QES.QES_CODMED = '"+AllTrim(TMPQER->QER_CHAVE)+"' "
        
        Iif(Select("TMPQES")>0,TMPQES->(dbCloseArea()),Nil)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPQES")

        dbSelectArea("TMPQES")
        dbGoTop()

        If TMPQES->(!Eof())
            dbSelectArea("QES")
            If RecLock("QES",.T.)
                QES->QES_FILIAL := FWxFilial("QES")
                QES->QES_CODMED := _cChave
                QES->QES_MEDICA := TMPQES->QES_MEDICA
                QES->QES_INDMED := TMPQES->QES_INDMED
                MsUnLock("QES")
            EndIf
        
            // CMM alterado em 14/04/22 - Campo RECDEL nao existe na tabea QES
            //_cQuery := "UPDATE "+RetSqlName("QES")+" QES SET D_E_L_E_T_='*',R_E_C_D_E_L_ = R_E_C_N_O_ WHERE "
            _cQuery := "UPDATE "+RetSqlName("QES")+" QES SET D_E_L_E_T_='*' WHERE "
            _cQuery += " QES.QES_CODMED = '"+AllTrim(TMPQER->QER_CHAVE)+"' "

            _nRet := TCSQLEXEC(_cQuery)
        EndIf

        _cQuery := ""
        _cQuery := " SELECT * FROM "+RetSqlName("QEQ")+" QEQ "
        _cQuery += " WHERE QEQ.D_E_L_E_T_=' ' "
        _cQuery += " AND QEQ.QEQ_CODMED = '"+AllTrim(TMPQER->QER_CHAVE)+"' "
        
        Iif(Select("TMPQEQ")>0,TMPQEQ->(dbCloseArea()),Nil)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPQEQ")

        dbSelectArea("TMPQEQ")
        dbGoTop()

        If TMPQEQ->(!Eof())
            dbSelectArea("QEQ")
            If RecLock("QEQ",.T.)
                QEQ->QEQ_FILIAL := FWxFilial("QEQ")
                QEQ->QEQ_CODMED := _cChave
                QEQ->QEQ_MEDICA := TMPQEQ->QEQ_MEDICA
                MsUnLock("QEQ")
            EndIf
        
            _cQuery := "UPDATE "+RetSqlName("QEQ")+" QEQ SET D_E_L_E_T_='*',R_E_C_D_E_L_ = R_E_C_N_O_ WHERE "
            _cQuery += " QEQ.QEQ_CODMED = '"+AllTrim(TMPQER->QER_CHAVE)+"' "

            _nRet := TCSQLEXEC(_cQuery)
        
        EndIf

        _cQuery := ""
        _cQuery := " SELECT * FROM "+RetSqlName("QEL")+" QEL "
        _cQuery += " WHERE QEL.D_E_L_E_T_=' ' "
        _cQuery += " AND SUBSTR(QEL.QEL_NISERI,1,9) = '"+AllTrim(_cNotaFiscal)+"' "
        _cQuery += " AND QEL.QEL_PRODUT = '"+AllTrim(_cProduto)+"' "
        _cQuery += " AND SUBSTR(QEL.QEL_NISERI,10,3) = '"+AllTrim(_cSerie)+"' "
        _cQuery += " AND QEL.QEL_LOTE = '"+AllTrim(_cLote)+"' "
        _cQuery += " AND QEL.QEL_FORNEC = '"+AllTrim(_cFornec)+"' "
        _cQuery += " AND QEL.QEL_LOJFOR = '"+AllTrim(_cLojaFor)+"' "
        _cQuery += " AND SUBSTR(QEL.QEL_NISERI,13,4) = '"+AllTrim(_cItemNF)+"' "

        Iif(Select("TMPQEL")>0,TMPQEL->(dbCloseArea()),Nil)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TMPQEL")

        dbSelectArea("TMPQEL")
        dbGoTop()
        
        _cQuery := "UPDATE "+RetSqlName("QEL")+" QEL SET D_E_L_E_T_='*',R_E_C_D_E_L_ = R_E_C_N_O_ WHERE "
        _cQuery += " SUBSTR(QEL.QEL_NISERI,1,9) = '"+AllTrim(_cNotaFiscal)+"' "
        _cQuery += " AND QEL.QEL_PRODUT = '"+AllTrim(_cProduto)+"' "
        _cQuery += " AND SUBSTR(QEL.QEL_NISERI,10,3) = '"+AllTrim(_cSerie)+"' "
        _cQuery += " AND QEL.QEL_LOTE = '"+AllTrim(_cLote)+"' "
        _cQuery += " AND QEL.QEL_FORNEC = '"+AllTrim(_cFornec)+"' "
        _cQuery += " AND QEL.QEL_LOJFOR = '"+AllTrim(_cLojaFor)+"' "
        _cQuery += " AND SUBSTR(QEL.QEL_NISERI,13,4) = '"+AllTrim(TMPQRY->QEK_ITEMNF)+"' "

        _nRet := TCSQLEXEC(_cQuery)

        dbSelectArea("TMPQEL")
        dbGoTop()
        
        While TMPQEL->(!Eof())

            dbSelectArea("QEL")
            If RecLock("QEL",.T.)
                QEL->QEL_FILIAL := FWxFilial("QEL")
                QEL->QEL_PRODUT := TMPQEL->QEL_PRODUT
                QEL->QEL_REVI   := TMPQEL->QEL_REVI
                QEL->QEL_FORNEC := TMPQEL->QEL_FORNEC
                QEL->QEL_LOJFOR := TMPQEL->QEL_LOJFOR
                QEL->QEL_DTENTR := STOD(TMPQEL->QEL_DTENTR)
                QEL->QEL_LOTE   := TMPQEL->QEL_LOTE
                QEL->QEL_LABOR  := TMPQEL->QEL_LABOR
                QEL->QEL_DTENLA := STOD(TMPQEL->QEL_DTENLA)
                QEL->QEL_HRENLA := TMPQEL->QEL_HRENLA
                QEL->QEL_LAUDO  := TMPQEL->QEL_LAUDO
                QEL->QEL_DTLAUD := STOD(TMPQEL->QEL_DTLAUD)
                QEL->QEL_HRLAUD := TMPQEL->QEL_HRLAUD
                QEL->QEL_DTVAL  := STOD(TMPQEL->QEL_DTVAL)
                QEL->QEL_TAMLOT := TMPQEL->QEL_TAMLOT
                QEL->QEL_QTDAPR := TMPQEL->QEL_QTDAPR
                QEL->QEL_QTREJ  := TMPQEL->QEL_QTREJ
                QEL->QEL_QTDEST := TMPQEL->QEL_QTDEST
                QEL->QEL_DTDILA := STOD(TMPQEL->QEL_DTDILA)
                QEL->QEL_HRDILA := TMPQEL->QEL_HRDILA
                QEL->QEL_JUSTLA := TMPQEL->QEL_JUSTLA
                QEL->QEL_NUMPER := TMPQEL->QEL_NUMPER
                QEL->QEL_CHAVEH := TMPQEL->QEL_CHAVEH
                QEL->QEL_NISERI  := SUBSTR(TMPQEL->QEL_NISERI,1,12)+AllTrim(TMPQRY->QEK_ITEMNF)
                QEL->QEL_TIPONF := TMPQEL->QEL_TIPONF
                QEL->QEL_NUMSEQ := TMPQEL->QEL_NUMSEQ
                QEL->QEL_NOMRES := TMPQEL->QEL_NOMRES
                QEL->QEL_NTFISC := TMPQEL->QEL_NTFISC
                QEL->QEL_SERINF := TMPQEL->QEL_SERINF
                QEL->QEL_ITEMNF := TMPQRY->QEK_ITEMNF
                QEL->QEL_SDOC   := TMPQEL->QEL_SDOC
                MsUnLock("QEL")
            EndIf

            dbSelectArea("TMPQEL")
            TMPQEL->(dbskip())

        End
        dbSelectARea("TMPQER")
        TMPQER->(dbSkip())

    End

    dbSelectArea("TMPQRY")
    dbSkip()

End

END TRANSACTION

Return
