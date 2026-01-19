#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MNTA4008
Faz a criação de OP quando há erro na Ordem de Serviço.
Processo manual e paliativo

@type function
@author Rafael Scheibler
@since 13/05/2021
@version P12.1.25

@return null
/*/
User Function MNTAX400()

Local cItem   := "OS"
Local cSequen := "001"
Local cQuery := "SELECT COUNT(*) AS QUANT FROM "+RetSqlName("SC2")+" WHERE C2_NUM = '"+STJ->TJ_ORDEM+"' AND C2_ITEM = '"+cItem+"' AND C2_SEQUEN = '"+cSequen+"' "
    
    cQuery := ChangeQuery( cQuery )

    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),"TMP",.F.,.T. )

    DBSelectArea("TMP")
    TMP->(DBGotop())

    IF TMP->QUANT == 0 //Não achou a OS - Cria o registro

        Reclock("SC2",.t.)

            SC2->C2_FILIAL  := STJ->TJ_FILIAL
            SC2->C2_NUM     := STJ->TJ_ORDEM
            SC2->C2_ITEM    := cItem
            SC2->C2_SEQUEN  := cSequen
            SC2->C2_PRODUTO := "MANUTENCAO"
            SC2->C2_CC      := STJ->TJ_CCUSTO
            SC2->C2_EMISSAO := STJ->TJ_DTORIGI
            SC2->C2_OBS     := "PLANO 000000"
            SC2->C2_DATPRI  := STJ->TJ_DTPRINI
            SC2->C2_DATPRF  := STJ->TJ_DTPRINI
            SC2->C2_PRIOR   := "500"
            SC2->C2_STATUS  := "U"
            SC2->C2_DESTINA := "E"
            SC2->C2_DATAJI  := STJ->TJ_DTPRINI
            SC2->C2_DATAJF  := STJ->TJ_DTPRINI
            SC2->C2_REVISAO := "001"
            SC2->C2_BATUSR  := RetCodUsr()
            SC2->C2_SEQPAI  := "000"
            SC2->C2_BATROT  := "MNTA490"
            SC2->C2_BATCH   := "S"
            SC2->C2_BATORCA := "N"
            SC2->C2_DIASOCI := 99
            SC2->C2_LOCAL   := "01"
            SC2->C2_UM      := "UN"
            SC2->C2_TPPR    := "I"
            SC2->C2_BLQAPON := "2"
            SC2->C2_OPTERCE := "2"
            SC2->C2_QUANT   := 1

        MsUnlock()

        MsgInfo("OP criada com sucesso!","INFO")
    else
            MsgInfo("OP já existe!","INFO")
    ENDIF

    TMP->(DBCloseArea())

Return
