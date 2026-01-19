#include "protheus.ch"
#INCLUDE "topconn.ch" 

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT235G2  ¦ Autor ¦ 				    ¦ Data ¦ 2019/07/15   ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Ponto de entrada para validar a eliminacao de residuo      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LOCALIZAÇÃO : Funções MA235PC(), MA235CP(), MA235SC()				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦EM QUE PONTO: Antes de processar a eliminação de cada Pedido de Compra,¦¦¦
¦¦¦por residuo.															  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function MT235G2
	local lRet := .T.
	local aArea := GetArea()
	local nArq := PARAMIXB[2] //nArq 1 para "SC7" ; 2 para "SC3" ; 3 para "SC1"
	local lValPag := GetMv("MV_XVALPAG",,.F.) //Validar Financeiro para eliminacao de residuo
	local cUsrPer := GetMv("MV_XPAGUSR",,"") //Usuarios com excecao para validacao no financeiro eliminacao de residuo
	
	local xUserId := RetCodUsr()
	
	if xUserId $ cUsrPer
		return .T.
	endif
	
	if !lValPag
		return .T.
	endif
	
	//Para SC7 - Pedidos de Compras
	if nArq == 1
		lRet := fVAdiant()
		if lRet
			lRet := fVBaixa()
		endif
	endif


	restArea(aArea)
return lRet

static function fVAdiant() 
	local lRet := .T.
	local gwFilial
	local gwNumero
	local gwItem
	local gwFornece
	local gwLoja
	local gwCond
	local aArea := getArea()

	gwFilial := SC7->C7_FILIAL
	gwNumero := SC7->C7_NUM
	gwItem	 := SC7->C7_ITEM
	gwFornece:= SC7->C7_FORNECE
	gwLoja	 := SC7->C7_LOJA
	gwCond := SC7->C7_COND

	if gwCond == '000'
		restArea(aArea)
		return .F.
	endif

	DbSelectArea("SE4")
	SE4->(DbSetOrder(1))//E4_FILIAL, E4_CODIGO, R_E_C_N_O_, D_E_L_E_T_
	SE4->(DbGoTop())

	if SE4->(DbSeek(xFilial("SE4")+gwCond))
		if SE4->E4_CTRADT == '1'
			restArea(aArea)
			return .F.
		endif
	endif

	//Verificar se existe vinculo com PA
	DbSelectArea("FIE")
	FIE->(DbSetOrder(3))//FIE_FILIAL+FIE_CART+FIE_PEDIDO+FIE_FORNEC+FIE_LOJA, R_E_C_N_O_, D_E_L_E_T_
	FIE->(DbGoTop())

	if FIE->(DbSeek(xFilial("FIE")+"P"+gwNumero+gwFornece+gwLoja))
		restArea(aArea)
		return .F.
	endif

return lRet

static function fVBaixa()
	local lRet := .T.
	local gwFilial
	local gwNumero
	local gwItem
	local gwFornece
	local gwLoja
	local gwCond
	local aArea := getArea()
	local aAreaSD1 := getArea("SD1")
	local cQuery := "" //Variavel com a Query
	local cEoL := chr(13)+chr(10) //Variavel quebra de linha
	local lVBaixa := GetMv("MV_XVBAIXA",,.F.)

	if !lVBaixa
		restArea(aAreaSD1)
		restArea(aArea)
		return lRet
	endif

	gwFilial := SC7->C7_FILIAL
	gwNumero := SC7->C7_NUM
	gwItem	 := SC7->C7_ITEM
	gwFornece:= SC7->C7_FORNECE
	gwLoja	 := SC7->C7_LOJA
	gwCond 	 := SC7->C7_COND

	DbSelectArea("SD1")
	SD1->(DbSetOrder(22))//D1_FILIAL, D1_PEDIDO, D1_ITEMPC, R_E_C_N_O_, D_E_L_E_T_
	SD1->(DbGoTop())

	If SD1->(DbSeek(gwFilial+gwNumero))
		gwSerie := SD1->D1_SERIE
		gwDoc 	:= SD1->D1_DOC
		gwD1For := SD1->D1_FORNECE
		gwD1Loj := SD1->D1_LOJA

		cQuery := "SELECT SE2.E2_BAIXA, SE2.E2_VALOR, SE2.E2_SALDO" + cEoL
		cQuery += "FROM "+ RetSqlName("SE2")+ " SE2" + cEoL
		cQuery += "WHERE SE2.D_E_L_E_T_ <> '*'" + cEoL
		cQuery += "AND SE2.E2_TIPO = 'NF'"+ cEoL
		cQuery += "AND SE2.E2_PREFIXO = '"+gwSerie+"' AND SE2.E2_NUM = '"+gwDoc+"'"+ cEoL
		cQuery += "AND SE2.E2_FORNECE = '"+gwD1For+"'  AND SE2.E2_LOJA = '"+gwD1Loj+"'" + cEoL

		MemoWrite("C:\temp\fVBaixa.txt",cQuery)
		cQuery := ChangeQuery(cQuery)

		if Select("XSE2") > 0
			XSE2->(DbCloseArea())
		endif

		TcQuery cQuery New Alias "XSE2"  

		while !XSE2->(EoF())
			if	!Empty(XSE2->E2_BAIXA)
				lRet := .F.
				EXIT
			endif

			if XSE2->E2_VALOR <> XSE2->E2_SALDO
				lRet := .F.
				EXIT
			endif
			XSE2->(DbSkip())
		enddo

	endif

	restArea(aAreaSD1)
	restArea(aArea)
return lRet