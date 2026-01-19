#include "protheus.ch"
#INCLUDE "topconn.ch"     

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT103EXC  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/08/06	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Ponto de entrada para validação da exclusão do documento de ¦¦¦
¦¦¦ entrada.  															  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User function MT103EXC
	local lRet := .T.
	local aArea := GetArea()

	lRet := fVerPA(SF1->F1_FILIAL,SF1->F1_DOC,SF1->F1_SERIE, SF1->F1_FORNECE, SF1->F1_LOJA)
	
	restArea(aArea)
return lRet

static function fVerPA(filial,cDocumento,cSerie, cFornece, cLoja)
	local lRet := .T.
	local lVldPA := getMV("MV_XVLDEPA",,.F.)//Valida a exclusao de documento de entrada se tiver PA com baixa parcial

	if(lVldPA)
		DbSelectArea("SD1")
		SD1->(DbSetOrder(1))//D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_COD, D1_ITEM, R_E_C_N_O_, D_E_L_E_T_

		if SD1->(DbSeek(filial + cDocumento + cSerie + cFornece + cLoja))
			while SD1->(D1_FILIAL+ D1_DOC+ D1_SERIE+ D1_FORNECE+ D1_LOJA) == SF1->(F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA )
				lRet := fItemPA(SD1->D1_FILIAL, SD1->D1_PEDIDO, SD1->D1_FORNECE, SD1->D1_LOJA)
				if !lRet
					EXIT
				endif
				SD1->(DbSkip())
			enddo
		endif
	endif
return lRet

static function fItemPA(filial,cPedido, cFornece, cLoja)
	local lRet := .T.
	local cQuery := ""
	local cEoL := chr(13)+chr(10)

	cQuery := "SELECT SE2.E2_NUM "+ cEoL
	cQuery += "FROM "+ RetSqlName("SE2") +" SE2" + cEoL
	cQuery += "WHERE SE2.D_E_L_E_T_ <> '*' AND SE2.E2_TIPO = 'PA' AND SE2.E2_VALOR <> SE2.E2_SALDO"+ cEoL
	cQuery += " AND SE2.E2_XPCFIL = '"+filial+"' AND SE2.E2_XPEDIDO = '"+cPedido+"' AND SE2.E2_FORNECE = '"+cFornece+"' AND SE2.E2_LOJA = '"+cLoja+"'"+ cEoL

	MemoWrite("C:\temp\MT103EXC.sql",cQuery)

	cQuery := ChangeQuery(cQuery)

	if Select("TMP") > 0
		TMP->(DbCloseArea())
	endif

	TcQuery cQuery New Alias "TMP"  

	if TMP->(!EoF())
		MsgStop("Existem PAs baixados ou com baixa parcial relacionados a filial: "+filial+" pedido: "+ cPedido+ " fornecedor: "+cFornece+" loja: "+cLoja+" deste Documento de Entrada.","Existem PAs com Baixa! (MT103EXC)")
		lRet := .F.
	end

return lRet