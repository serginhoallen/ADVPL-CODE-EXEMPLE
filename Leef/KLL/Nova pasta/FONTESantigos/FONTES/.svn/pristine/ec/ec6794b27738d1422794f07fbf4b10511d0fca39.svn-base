#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLA003
Rotina que fará a limpeza de Serviços Executados e que impedem exclusão da OP

@type function
@author Rafael Scheibler
@since 06/07/2021
@version P12.1.25

@return char
/*/

User function KLLA003()

Local cPerg := PadR("KLLA003",10)

IF RetCodUsr() <> "000000"
    MsgAlert("Você não tem permissão para acessar esta rotina!","A T E N Ç Ã O")
ENDIF

IF !Pergunte(cPerg,.T.)
    Return
ENDIF

Processa({|| ProcLimp()}, "Executando limpeza ... " ) 

Return



//Executa a busca dos dados e executa a limpeza
Static Function ProcLimp()

Local cQuery    := ""
Local cTRB      := GetNextAlias()
Local lContinua := .f.

//Valida se a OP não tem produção.
DBSelectArea("SC2")
DBSetOrder(1)
IF DBSeek(xFilial("SC2")+MV_PAR01)
    IF SC2->C2_QUJE == 0
        lContinua := .t.
    ELSE
        IF MsgYesNo("Deseja remover todos os serviços desta OP?","I N F O")
            xExcSRV(MV_PAR01)
        ENDIF
    ENDIF
ELSE
    MsgAlert("OP não localizada!","A T E N Ç Ã O")
    Return
ENDIF

If (Select(cTRB) <> 0)
    dbSelectArea(cTRB)
    (cTRB)->(dbCloseArea ())
Endif

IF lContinua

    //Busca dados
    cQuery := "SELECT DISTINCT D4_IDDCF,D4_COD,R_E_C_N_O_ "
    cQuery += "FROM "+RetSqlName("SD4")+" WHERE D_E_L_E_T_ <> '*' "
    cQuery += "AND D4_OP = '"+MV_PAR01+"' "
    cQuery += "AND D4_IDDCF <> ' ' "

    dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cTRB, .F., .T.) // executa query dos orcamentos

    DBSelectArea(cTRB)
    (cTRB)->(DBGotop())
    nTotalReg := Contar(cTRB, "!EOF()")

    (cTRB)->(DBGoTop())
    ProcRegua(nTotalReg)

    IF nTotalReg > 0

        While (cTRB)->(!eof())

            IncProc('Processando... '+(cTRB)->D4_IDDCF)

            //Executa a limpeza dos Serviços na Tabela DCF
            DBSelectArea("DCF")
            DBSetOrder(9) //DCF_FILIAL+DCF_ID+DCF_SEQUEN
            IF DBSEEK(xFilial("DCF")+(cTRB)->D4_IDDCF) .AND. DCF->DCF_CODPRO == (cTRB)->D4_COD

                //Executa a limpeza do SDB correspondente (DB_ATUEST == 'N')
                DBSelectArea("SDB")
                SET FILTER TO DB_IDDCF == DCF->DCF_ID .AND. DB_PRODUTO == DCF->DCF_CODPRO .AND. DB_ATUEST == 'N'
                SDB->(DBGOTOP())

                While SDB->(!EOF())

                    Reclock("SDB",.f.)
                        SDB->( dbDelete() )
                    MsUnlock()

                    SDB->(DBSkip())
                EndDo

                DBSelectArea("SDB")
	            SET Filter TO

                //Apaga o Registro da DCF
                 Reclock("DCF",.f.)
                    DCF->( dbDelete() )
                MsUnlock()

                //Limpa o serviço da SD4
                DBSelectArea("SD4")
                SD4->(DBGoTo((cTRB)->R_E_C_N_O_))

                Reclock("SD4",.f.)
                    SD4->D4_IDDCF := " "
                MsUnlock(   )

            ENDIF
            (cTRB)->(DBSkip())
        EndDo

    else
        MsgAlert("Não foram localizados serviços nos empenhos desta OP.","A T E N Ç Ã O")

    ENDIF

    (cTRB)->(DBCloseArea())

ENDIF

Return

//Exclui forçadamente os Serviços de OPs
Static Function xExcSRV(_cOP)

Local cQuery    := ""
Local cComando1 := ""
Local cComando2 := ""
Local cComando3 := ""

Local cTRB      := GetNextAlias()

If (Select(cTRB) <> 0)
    dbSelectArea(cTRB)
    (cTRB)->(dbCloseArea ())
Endif

cQuery := "SELECT DISTINCT D4_IDDCF,D4_COD,R_E_C_N_O_ "
cQuery += "FROM "+RetSqlName("SD4")+" WHERE D_E_L_E_T_ <> '*' "
cQuery += "AND D4_OP = '"+MV_PAR01+"' "
cQuery += "AND D4_IDDCF <> ' ' "

dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cTRB, .F., .T.) // executa query dos orcamentos

DBSelectArea(cTRB)
(cTRB)->(DBGotop())
nTotalReg := Contar(cTRB, "!EOF()")

(cTRB)->(DBGoTop())
ProcRegua(nTotalReg)

IF nTotalReg > 0

    While (cTRB)->(!eof())

        cComando1 := "UPDATE SD4010 SET D4_IDDCF = ' ' WHERE D4_IDDCF IN ('"+(cTRB)->D4_IDDCF+"') "
        cComando2 := "UPDATE DCF010 SET D_E_L_E_T_ = '*' WHERE DCF_ID IN ('"+(cTRB)->D4_IDDCF+"') "
        cComando3 := "UPDATE SDB010 SET D_E_L_E_T_ = '*' WHERE DB_IDDCF IN ('"+(cTRB)->D4_IDDCF+"') AND DB_ATUEST = 'N' "
    
        TCSQLEXEC(cComando1)
        IF "ORACLE" $ cBanco
            TCSQLEXEC("COMMIT")
        Endif

        TCSQLEXEC(cComando2)
        IF "ORACLE" $ cBanco
            TCSQLEXEC("COMMIT")
        Endif

        TCSQLEXEC(cComando3)
        IF "ORACLE" $ cBanco
            TCSQLEXEC("COMMIT")
        Endif

        (cTRB)->(DBSkip())

    Enddo
ENDIF

(cTRB)->(DBCloseArea())

Return
