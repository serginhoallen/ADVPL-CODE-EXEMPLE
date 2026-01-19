#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLA004
Rotina que fará a de registros com IDDCF que nao existe

@type function
@author Rafael Scheibler
@since 06/07/2021
@version P12.1.25

@return char
/*/

User function KLLA004()

IF RetCodUsr() <> "000000"
    MsgAlert("Você não tem permissão para acessar esta rotina!","A T E N Ç Ã O")
ENDIF

Processa({|| PLimpSD4()}, "Executando limpeza SD4 ... " ) 
Processa({|| PLimpSDA()}, "Executando limpeza SDA ... " ) 
Processa({|| PLimpSD3()}, "Executando limpeza SD3 ... " ) 
Processa({|| PLimpSC9()}, "Executando limpeza SC9 ... " ) 
Processa({|| PLimpSDB()}, "Executando limpeza SDB ... " ) 

Return



//LIMPEZA DA TABELA SD4 x DCF INEXISTENTE X SDB
Static Function PLimpSD4()

Local cQuery    := ""
Local cTRB      := GetNextAlias()

If (Select(cTRB) <> 0)
    dbSelectArea(cTRB)
    (cTRB)->(dbCloseArea ())
Endif

cQuery := "SELECT DISTINCT D4_IDDCF,R_E_C_N_O_ "
cQuery += "FROM "+RetSqlName("SD4")+" "
cQuery += "WHERE D4_IDDCF <> ' '
cQuery += "AND D_E_L_E_T_ <> '*'
cQuery += "AND D4_IDDCF NOT IN (SELECT DISTINCT DCF_ID FROM "+RetSqlName("DCF")+" WHERE D_E_L_E_T_ <> '*')
cQuery += "ORDER BY D4_IDDCF" 

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cTRB, .F., .T.) // executa query dos orcamentos

DBSelectArea(cTRB)
(cTRB)->(DBGotop())
nTotalReg := Contar(cTRB, "!EOF()")

(cTRB)->(DBGoTop())
ProcRegua(nTotalReg)

    IF nTotalReg > 0

        While (cTRB)->(!eof())

            IncProc('Processando... '+(cTRB)->D4_IDDCF)

            //Executa a limpeza do SDB correspondente (DB_ATUEST == 'N')
            DBSelectArea("SDB")
            SET FILTER TO DB_IDDCF == (cTRB)->D4_IDDCF
            SDB->(DBGOTOP())

                While SDB->(!EOF())

                    IF SDB->DB_ATUEST == "N"
                        Reclock("SDB",.f.)
                            SDB->( dbDelete() )
                        MsUnlock()
                    ELSE
                        Reclock("SDB",.f.)
                            SDB->DB_IDDCF := " "
                        MsUnlock()
                    ENDIF

                    SDB->(DBSkip())
                EndDo

                DBSelectArea("SDB")
	            SET Filter TO

                //Limpa o serviço da SD4
                DBSelectArea("SD4")
                SD4->(DBGoTo((cTRB)->R_E_C_N_O_))

                Reclock("SD4",.f.)
                    SD4->D4_IDDCF := " "
                MsUnlock(   )

            (cTRB)->(DBSkip())
        EndDo

    else
        MsgAlert("Não foram localizados serviços dados (SD4).","A T E N Ç Ã O")
    ENDIF

    (cTRB)->(DBCloseArea())

Return


//LIMPEZA DA TABELA SD4 x DCF INEXISTENTE X SDB
Static Function PLimpSDA()

Local cQuery    := ""
Local cTRB      := GetNextAlias()

If (Select(cTRB) <> 0)
    dbSelectArea(cTRB)
    (cTRB)->(dbCloseArea ())
Endif

cQuery := "SELECT DISTINCT DA_IDDCF,R_E_C_N_O_ "
cQuery += "FROM "+RetSqlName("SDA")+" "
cQuery += "WHERE DA_IDDCF <> ' '
cQuery += "AND D_E_L_E_T_ <> '*'
cQuery += "AND DA_IDDCF NOT IN (SELECT DISTINCT DCF_ID FROM "+RetSqlName("DCF")+" WHERE D_E_L_E_T_ <> '*')
cQuery += "ORDER BY DA_IDDCF" 

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cTRB, .F., .T.) // executa query dos orcamentos

DBSelectArea(cTRB)
(cTRB)->(DBGotop())
nTotalReg := Contar(cTRB, "!EOF()")

(cTRB)->(DBGoTop())
ProcRegua(nTotalReg)

    IF nTotalReg > 0

        While (cTRB)->(!eof())

            IncProc('Processando... '+(cTRB)->DA_IDDCF)

            //Executa a limpeza do SDB correspondente (DB_ATUEST == 'N')
            DBSelectArea("SDB")
            SET FILTER TO DB_IDDCF == (cTRB)->DA_IDDCF
            SDB->(DBGOTOP())

                While SDB->(!EOF())

                    IF SDB->DB_ATUEST == "N"
                        Reclock("SDB",.f.)
                            SDB->( dbDelete() )
                        MsUnlock()
                    ELSE
                        Reclock("SDB",.f.)
                            SDB->DB_IDDCF := " "
                        MsUnlock()
                    ENDIF

                    SDB->(DBSkip())
                EndDo

                DBSelectArea("SDB")
	            SET Filter TO

                //Limpa o serviço da SD4
                DBSelectArea("SDA")
                SDA->(DBGoTo((cTRB)->R_E_C_N_O_))

                Reclock("SDA",.f.)
                    SDA->DA_IDDCF := " "
                MsUnlock(   )

            (cTRB)->(DBSkip())
        EndDo

    else
        MsgAlert("Não foram localizados serviços dados (SDA) .","A T E N Ç Ã O")
    ENDIF

    (cTRB)->(DBCloseArea())

Return


//LIMPEZA DA TABELA SD3 x DCF INEXISTENTE X SDB
Static Function PLimpSD3()

Local cQuery    := ""
Local cTRB      := GetNextAlias()

If (Select(cTRB) <> 0)
    dbSelectArea(cTRB)
    (cTRB)->(dbCloseArea ())
Endif

cQuery := "SELECT DISTINCT D3_IDDCF,R_E_C_N_O_ "
cQuery += "FROM "+RetSqlName("SD3")+" "
cQuery += "WHERE D3_IDDCF <> ' '
cQuery += "AND D_E_L_E_T_ <> '*'
cQuery += "AND D3_IDDCF NOT IN (SELECT DISTINCT DCF_ID FROM "+RetSqlName("DCF")+" WHERE D_E_L_E_T_ <> '*')
cQuery += "ORDER BY D3_IDDCF" 

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cTRB, .F., .T.) // executa query dos orcamentos

DBSelectArea(cTRB)
(cTRB)->(DBGotop())
nTotalReg := Contar(cTRB, "!EOF()")

(cTRB)->(DBGoTop())
ProcRegua(nTotalReg)

    IF nTotalReg > 0

        While (cTRB)->(!eof())

            IncProc('Processando... '+(cTRB)->D3_IDDCF)

            //Executa a limpeza do SDB correspondente (DB_ATUEST == 'N')
            DBSelectArea("SDB")
            SET FILTER TO DB_IDDCF == (cTRB)->D3_IDDCF
            SDB->(DBGOTOP())

                While SDB->(!EOF())

                    IF SDB->DB_ATUEST == "N"
                        Reclock("SDB",.f.)
                            SDB->( dbDelete() )
                        MsUnlock()
                    ELSE
                        Reclock("SDB",.f.)
                            SDB->DB_IDDCF := " "
                        MsUnlock()
                    ENDIF

                    SDB->(DBSkip())
                EndDo

                DBSelectArea("SDB")
	            SET Filter TO

                //Limpa o serviço da SD4
                DBSelectArea("SD3")
                SD3->(DBGoTo((cTRB)->R_E_C_N_O_))

                Reclock("SD3",.f.)
                    SD3->D3_IDDCF := " "
                MsUnlock(   )

            (cTRB)->(DBSkip())
        EndDo

    else
        MsgAlert("Não foram localizados serviços dados (SD3) .","A T E N Ç Ã O")
    ENDIF

    (cTRB)->(DBCloseArea())

Return



//LIMPEZA DA TABELA SD3 x DCF INEXISTENTE X SDB
Static Function PLimpSC9()

Local cQuery    := ""
Local cTRB      := GetNextAlias()

If (Select(cTRB) <> 0)
    dbSelectArea(cTRB)
    (cTRB)->(dbCloseArea ())
Endif

cQuery := "SELECT DISTINCT C9_IDDCF,R_E_C_N_O_ "
cQuery += "FROM "+RetSqlName("SC9")+" "
cQuery += "WHERE C9_IDDCF <> ' '
cQuery += "AND D_E_L_E_T_ <> '*'
cQuery += "AND C9_IDDCF NOT IN (SELECT DISTINCT DCF_ID FROM "+RetSqlName("DCF")+" WHERE D_E_L_E_T_ <> '*')
cQuery += "ORDER BY C9_IDDCF" 

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cTRB, .F., .T.) // executa query dos orcamentos

DBSelectArea(cTRB)
(cTRB)->(DBGotop())
nTotalReg := Contar(cTRB, "!EOF()")

(cTRB)->(DBGoTop())
ProcRegua(nTotalReg)

    IF nTotalReg > 0

        While (cTRB)->(!eof())

            IncProc('Processando... '+(cTRB)->C9_IDDCF)

            //Executa a limpeza do SDB correspondente (DB_ATUEST == 'N')
            DBSelectArea("SDB")
            SET FILTER TO DB_IDDCF == (cTRB)->C9_IDDCF
            SDB->(DBGOTOP())

                While SDB->(!EOF())

                    IF SDB->DB_ATUEST == "N"
                        Reclock("SDB",.f.)
                            SDB->( dbDelete() )
                        MsUnlock()
                    ELSE
                        Reclock("SDB",.f.)
                            SDB->DB_IDDCF := " "
                        MsUnlock()
                    ENDIF

                    SDB->(DBSkip())
                EndDo

                DBSelectArea("SDB")
	            SET Filter TO

                //Limpa o serviço da SC9
                DBSelectArea("SC9")
                SC9->(DBGoTo((cTRB)->R_E_C_N_O_))

                Reclock("SC9",.f.)
                    SC9->C9_IDDCF := " "
                MsUnlock(   )

            (cTRB)->(DBSkip())
        EndDo

    else
        MsgAlert("Não foram localizados serviços dados (SC9) .","A T E N Ç Ã O")
    ENDIF

    (cTRB)->(DBCloseArea())

Return



//LIMPEZA DA TABELA SD3 x DCF INEXISTENTE X SDB
Static Function PLimpSDB()

Local cQuery    := ""
Local cTRB      := GetNextAlias()

If (Select(cTRB) <> 0)
    dbSelectArea(cTRB)
    (cTRB)->(dbCloseArea ())
Endif

cQuery := "SELECT DISTINCT DB_IDDCF,R_E_C_N_O_ "
cQuery += "FROM "+RetSqlName("SDB")+" "
cQuery += "WHERE DB_IDDCF <> ' '
cQuery += "AND D_E_L_E_T_ <> '*'
cQuery += "AND DB_IDDCF NOT IN (SELECT DISTINCT DCF_ID FROM "+RetSqlName("DCF")+" WHERE D_E_L_E_T_ <> '*')
cQuery += "ORDER BY DB_IDDCF" 

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cTRB, .F., .T.) // executa query dos orcamentos

DBSelectArea(cTRB)
(cTRB)->(DBGotop())
nTotalReg := Contar(cTRB, "!EOF()")

(cTRB)->(DBGoTop())
ProcRegua(nTotalReg)

    IF nTotalReg > 0

        While (cTRB)->(!eof())

            IncProc('Processando... '+(cTRB)->DB_IDDCF)

            //Executa a limpeza do SDB correspondente (DB_ATUEST == 'N')
            DBSelectArea("SDB")
            SET FILTER TO DB_IDDCF == (cTRB)->DB_IDDCF
            SDB->(DBGOTOP())

                While SDB->(!EOF())

                    IF SDB->DB_ATUEST == "N"
                        Reclock("SDB",.f.)
                            SDB->( dbDelete() )
                        MsUnlock()
                    ELSE
                        Reclock("SDB",.f.)
                            SDB->DB_IDDCF := " "
                        MsUnlock()
                    ENDIF

                    SDB->(DBSkip())
                EndDo

                DBSelectArea("SDB")
	            SET Filter TO

            (cTRB)->(DBSkip())
        EndDo

    else
        MsgAlert("Não foram localizados serviços dados (SDB) .","A T E N Ç Ã O")
    ENDIF

    (cTRB)->(DBCloseArea())

Return
