#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} MTF4LOTE
Inibe na rotina MATA240 a tela de Saldos por Lote
e atribui ao campo Lote o lote mais velho do produto
digitado.

@type function
@author Rafael Scheibler
@since 17/09/2019
@version P12.1.17

@return lRet (true ou false)
/*/

user function MTF4LOTE()

Local lRet  	:= .t.
Local cProduto	:= M->D3_COD
Local cLocal	:= M->D3_LOCAL
Local cTM		:= M->D3_TM
Local nQuant 	:= M->D3_QUANT

Local cQuery	:= ""

IF "MATA240" $ FUNNAME()

	lRet := .f. //Não exibe tela padrão do F4Lote

	DbSelectArea("SF5")
	DBSetOrder(1)
	IF DBSeek(xFilial("SF5")+cTM)

		IF SF5->F5_TIPO == "R" .AND. SF5->F5_APROPR == "S" .AND. SF5->F5_ATUEMP == "S" .AND. SF5->F5_AGREGCU == '1'

			//Busco lote mais antigo e que tenha a quantidade maior ou igual a solicitada
			cQuery := "SELECT B8_LOTECTL "
			cQuery += "FROM "+RetSqlName("SB8")+" "
			cquery += "WHERE D_E_L_E_T_ <> '*' AND B8_SALDO-B8_EMPENHO > 0 AND B8_SALDO-B8_EMPENHO >= "+CVALTOCHAR(nQuant)+" "
			cquery += "  AND B8_PRODUTO = '"+cProduto+"' AND B8_LOCAL = '"+cLocal+"' "
			cquery += "ORDER BY B8_DTVALID ASC "

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMPSB8", .F., .T.)

			TMPSB8->(DBGoTop())
				M->D3_LOTECTL := TMPSB8->B8_LOTECTL
			TMPSB8->(DBCloseArea())

		ENDIF

	ENDIF

ENDIF

return lRet