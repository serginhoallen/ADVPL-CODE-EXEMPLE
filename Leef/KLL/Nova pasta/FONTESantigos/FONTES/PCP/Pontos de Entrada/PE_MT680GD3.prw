#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} MT680GD3
Ao gerar o registro SD3 de produção, cria os registros de QRCode para Mercedes-Benz
- SD3 gerado no último talão apontado pela OP ... Logo, somente quando gera o Saldo

@type function
@author Rafael Scheibler
@since 22/04/2021
@version P12.1.25
@return null
/*/

User Function MT680GD3()

Local cProduto    := PARAMIXB[1] // H6_PRODUTO
Local cOp         := PARAMIXB[2] // H6_OP
//Local cIdentOpPai := PARAMIXB[3] // H6_IDENT
Local lRet        := PARAMIXB[4] // Retorno
Local lAtivo      := .T.

Local aAreaSB1    := SB1->(GetArea())
Local lProd       := IIF(SD3->D3_CF == "PR0",.T.,.F.)

Local i

//Criação do registro para Produtos Mercedes Benz
DBSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cProduto)

if SB1->B1_XPCPCLI == "7" .and. lProd .and. lAtivo //Mercedes
 
    for i := 1 to SD3->D3_QUANT

        DbSelectArea("ZZM")
        DBSetOrder(1)

        Reclock("ZZM",.t.)
            ZZM->ZZM_FILIAL := xFilial("ZZM")
            ZZM->ZZM_BLANK  := SB1->B1_MBBTIPO
            ZZM->ZZM_OP     := cOP
            ZZM->ZZM_SEQ    := SOMA1(xUlSeq(cOP))
            ZZM->ZZM_DATA   := ddatabase
            ZZM->ZZM_SERDAY := xGetSerD()
            ZZM->ZZM_USER   := RetCodUsr()
            ZZM->ZZM_DTAPO  := Date()
            ZZM->ZZM_HRAPO  := SubStr( TIME(), 1, 5 )
            ZZM->ZZM_PRINT  := 'N'
        ZZM->(MsUnlock())
        
    next i

endif

RestArea(aAreaSB1)
Return lRet



//Rotina que atualiza Serial de Prod Diário
Static Function xGetSerD()

Local cRet := ""
Local dParam := substr(GETMV("ES_SERDAY"),1,8)  //DATA DO PARAMETRO
Local cSerP  := substr(GETMV("ES_SERDAY"),9,5) //SERIAL DO DIA - 5 CARACTERES

Local dHoje  := DTOS(Date())

if dParam <> dHoje
    dParam := dHoje
    cSerP  := "00000"
    PUTMV("ES_SERDAY", dParam+cSerP) //Atualiza o parâmetro
endif

//Pega o próximo
PUTMV("ES_SERDAY",soma1(dParam+cSerP)) //Atualiza o parâmetro
cRet := SUBSTR(GETMV("ES_SERDAY"),9,5)

Return cRet


//Rotina para pegar a última seq da OP
Static Function xUlSeq(_cOPAtu)

Local cRet   := ""
Local cQuery := ""

cQuery := "SELECT MAX(ZZM_SEQ) MAX "
cQuery += "FROM "+RetSqlName("ZZM")+" "
cQuery += "WHERE D_E_L_E_T_ <> '*' AND ZZM_FILIAL = '"+xFilial("ZZM")+"' AND ZZM_OP = '"+_cOPAtu+"' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),"ZZMMAX",.F.,.T. )

DbSelectArea("ZZMMAX")
ZZMMAX->(DBGotop())

IF EMPTY(ZZMMAX->MAX)
    cRet := "000"
ELSE
    cRet := ZZMMAX->MAX
ENDIF

ZZMMAX->(DBCloseArea())

Return cRet
