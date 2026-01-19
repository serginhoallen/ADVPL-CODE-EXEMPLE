#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "apvt100.ch"

/*/{Protheus.doc} A250WMSO
Permite informar um endereço para o serviço WMS de endereçamento
Baseado em registros da tabela SDC - empenhos oriundos desta OP

@type function
@author Rafael Scheibler
@since 22/05/2019
@version P12.1.17

@return null
/*/

user function A250WMSO()

Local aAreaAnt  := GETAREA()
Local _cProduto := PARAMIXB[1]
Local _cOp      := PARAMIXB[2]
Local _aRet     := {}
Local _cEndCort := GETMV("ES_ENDCORT")
Local _lTelnet  := IsTelnet()

	//DESVIO PARA WMS X DS
	IF M->D3_LOCAL == "DS"

		AAdd( _aRet, PadR( "DIVSIST",TamSX3('DB_LOCALIZ')[1]) ) //-- Endereco - somente esse é requerido
		RestArea(aAreaAnt)

	ENDIF

    IF EMPTY(M->D3_SERVIC) //SERVIÇO NÃO PREENCHIDO

	DBSelectArea("SB1")
	DBSetOrder(1)
	DBSeek(xFilial("SB1")+_cProduto)

	DBSelectArea("SB5")
	DBSetOrder(1)
        IF DBSeek(xFilial("SB5")+SB1->B1_COD)
		_cServic := SB5->B5_SERVENT //SERVIÇO DE ENTRADA WMS
		_cAuxEst := POSICIONE("DC3",1,xFilial("DC3")+SB1->B1_COD+SB1->B1_LOCPAD,"DC3->DC3_TPESTR")
        ENDIF

    ENDIF

    if Select("TMPSDC") <> 0
	TMPSDC->(DbCloseArea())
    endif

//Procura o registro de movimentação SDC correspondente
cquery := "SELECT DISTINCT DC_LOCALIZ "
cquery += "FROM "+RetSqlName("SDC")+" "
cquery += "WHERE DC_OP = '"+_cOp+"' AND R_E_C_N_O_ = (SELECT MAX(R_E_C_N_O_) FROM "+RetSqlName("SDC")+" WHERE DC_OP LIKE '"+_cOp+"' AND D_E_L_E_T_ <> '*') AND D_E_L_E_T_ <> '*' "
//ULTIMO REGISTRO SDC PARA ESTA OP

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMPSDC", .F., .T.)

_cEndOrig := TMPSDC->DC_LOCALIZ


    IF EMPTY(_cEndOrig) .AND. SUBSTR(SB1->B1_COD,3,2) == "97"
		_cEndOrig := _cEndCort
    ELSEIF EMPTY(_cEndOrig) .and. SUBSTR(SB1->B1_COD,3,2) <> "97" .AND. _lTelnet
		_cEndOrig := U_VTENDER()
    ENDIF

	AAdd( _aRet, PadR( _cEndOrig,TamSX3('DB_LOCALIZ')[1]) ) //-- Endereco - somente esse é requerido

RestArea(aAreaAnt)

Return _aRet
