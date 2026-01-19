#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLWMSF
Finaliza serviços do WMS em um período específico - não deixará nada ativo

@type function
@author Rafael Scheibler
@since 28/12/2021
@version P12.1.25
@return null
/*/

User Function KLLWMSF()

if MsgYesNo("Deseja concluir serviços WMS pendentes?", "ATENÇÃO")
	Processa({|| ProcDCF()}, "Carregando dados ... " )
ENDIF


Return

/* Rotina Processamento DCF
Procura serviços de acordo com a regra:
1- Não Executados
2- Interrompidos
3- Já Executados
4- Aptos a Execução (Não Executados e Interrompidos)
5- Aptos ao Estorno (Já Executados e Interrompidos)

-- BUSCA APENAS 1, 2 e 4
*/
Static Function ProcDCF()

Local cQuery    := ""
Local cAliasDCF := GetNextAlias()
Local aSDB      := {}
Local i

cQuery := "SELECT R_E_C_N_O_ RECNO "
cQuery += "FROM "+RetSqlName("DCF")+" "
cQuery += "WHERE D_E_L_E_T_ <> '*' "
cQuery += "AND DCF_STSERV IN ('1','2','4') "
cQuery += "ORDER BY DCF_STSERV "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliasDCF,.F.,.T. )

DBSelectArea(cAliasDCF)
(cAliasDCF)->(DBGotop())

nTotalReg := Contar(cAliasDCF, "!EOF()")
(cAliasDCF)->(DBGoTop())
ProcRegua(nTotalReg)

While (cAliasDCF)->(!eof())

    IncProc("Processando")
    
    DbSelectArea("DCF")
    DCF->( DbGoTo( (cAliasDCF)->RECNO ) )

    //Busca registos SDB para verificar status
    aSDB := xRegSDB(DCF->DCF_ID)

    IF len(aSDB) > 0

        For i:=1 to len(aSDB)
            DbSelectArea("SDB")
            DCF->( DbGoTo( aSDB[i,2]) )

            RecLock("SDB", .f.)
                SDB->DB_ESTORNO := 'S'
            MsUnlock()

        NEXT
    ENDIF

    //Atualiza DCF para EXECUTADO
    RecLock("DCF", .f.)
        DCF->DCF_STSERV := '3'
    MsUnlock()

    (cAliasDCF)->(DBSkip())

ENDDO

(cAliasDCF)->(DBCloseArea())

RETURN


//Retorna array com Recno dos registos SDB
Static Function xRegSDB(cID)

Local aRet := {}
Local cQuery := "" 

cQuery := "SELECT SDB.DB_STATUS,SDB.R_E_C_N_O_ RECNO "
cQuery += "FROM "+RetSqlName("SDB")+" SDB WHERE DB_IDDCF = '"+cID+"' AND D_E_L_E_T_ <> '*' AND DB_ATUEST = 'N' AND DB_ESTORNO <> 'S' AND DB_STATUS IN ('2','3','4') "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),"TMP",.F.,.T. )

DBSelectArea("TMP")
TMP->(DBGotop())

    While TMP->(!EOF())
        aadd(aRet,TMP->RECNO)
        TMP->(DBSkip())
    EndDo

TMP->(DBCloseArea())
Return aRet
