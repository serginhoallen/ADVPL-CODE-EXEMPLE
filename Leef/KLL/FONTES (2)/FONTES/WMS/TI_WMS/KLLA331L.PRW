#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLA331L
Limpeza de Serviços com problemas

@type function
@author Rafael Scheibler
@since 06/04/2021
@version P12.1.25

@return char
/*/

User function KLLA331L()

Local cPerg := PadR("KLLA331",10)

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

Local cQuery := ""
Local cTRB := GetNextAlias()

//Busca dados
cQuery := "SELECT R_E_C_N_O_ "
cQuery += "FROM "+RetSqlName("SDB")+" "
cQuery += "WHERE D_E_L_E_T_ <> '*' "
cQuery += "AND DB_ATUEST = 'N' "
cQuery += "AND DB_SERVIC = '"+MV_PAR01+"' "
cQuery += "AND DB_STATUS = '2' "
cQuery += "AND DB_ESTORNO <> 'S' "
cQuery += "AND DB_DATA >= '20190920' " //Data da implantação do WMS
cQuery += "AND DB_DATA >= '"+DTOS(MV_PAR02)+"' AND DB_DATA <= '"+DTOS(MV_PAR03)+"'  "
cQuery += "AND DB_DOC >= '"+MV_PAR04+"' AND DB_DOC <= '"+MV_PAR05+"'  "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cTRB, .F., .T.) // executa query dos orcamentos

    DBSelectArea(cTRB)
	(cTRB)->(DBGotop())

    While (cTRB)->(!eof())

        DBSelectArea("SDB")
        SDB->(DBGoto((cTRB)->R_E_C_N_O_))

            //Procuro se na origem ainda existe algo:
            _cOrigem := SDB->DB_ORIGEM
            _cIDDCF  := SDB->DB_IDDCF

            if _cOrigem == "SD4" .and. SDB->DB_SERVIC <> '907'
                
                DBSelectArea("SD4")
                DBSetOrder(1)
                SET FILTER TO D4_IDDCF == _cIDDCF
                SD4->(DBGoTop())

                While SD4->(!EOF()) //LIMPA O IDDCF POIS SERVIÇO SERÁ REMOVIDO
                    RecLock("SD4",.f.)
                        SD4->D4_IDDCF := " "
                    MsUnlock()
                    SD4->(DBSkip())
                EndDo

                DBSelectArea("SD4")
	            SET Filter TO

                DbSelectArea("DCF")
                DBSetOrder(1) //DCF_FILIAL+DCF_ID+DCF_SEQUEN
                SET FILTER TO DCF_ID == _cIDDCF
                DCF->(DBGoTop())
                While DCF->(!EOF()) //APAGA O SERVIÇO
                    Reclock("DCF",.f.)
                        DCF->(DBDELETE())
                    MsUnlock()
                    DCF->(DBSkip())
                EndDo

                DBSelectArea("DCF")
	            SET Filter TO

                Reclock("SDB",.F.)
                    SDB->(DBDELETE())
                MsUnlock()

            endif

            if _cOrigem == "SC9" .and. SDB->DB_SERVIC == '907'
                
                DBSelectArea("SC9")
                DBSetOrder(1)
                SET FILTER TO C9_IDDCF == _cIDDCF
                SC9->(DBGoTop())

                While SC9->(!EOF()) //LIMPA O IDDCF POIS SERVIÇO SERÁ REMOVIDO
                    RecLock("SC9",.f.)
                        SC9->C9_IDDCF := " "
                    MsUnlock()
                    SC9->(DBSkip())
                EndDo

                DBSelectArea("SC9")
	            SET Filter TO

                DbSelectArea("DCF")
                DBSetOrder(1) //DCF_FILIAL+DCF_ID+DCF_SEQUEN
                SET FILTER TO DCF_ID == _cIDDCF
                DCF->(DBGoTop())
                While DCF->(!EOF()) //APAGA O SERVIÇO
                    Reclock("DCF",.f.)
                        DCF->(DBDELETE())
                    MsUnlock()
                    DCF->(DBSkip())
                EndDo

                DBSelectArea("DCF")
	            SET Filter TO

                Reclock("SDB",.F.)
                    SDB->(DBDELETE())
                MsUnlock()

            endif

        (cTRB)->(DBSkip())
    EndDo

Return
