/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT121BRW  ¦ Autor ¦      ¦ Data ¦ 2018/07/25 				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Adicionar boetões Pedido de compras 		 				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


User function MT121BRW
	Local area        := GetArea() 
	local lBlqImpr := GetMv("MV_XBLQIMP",,.F.)
	local nPosImp
	
	//aAdd(aRotina,{'Incluir Lancamento Fluxo de Caixa','U_CBRA024',0,4})
	aAdd(aRotina,{'Recalculo do Rateio Natureza','U_CBRA025',0,4})
	aAdd(aRotina, {"Alterar Previsao", "u_fDataPrf" , 0, 4,})
	aAdd(aRotina,{"Envio Pedido", "u_CBRA028" ,,0,4})
	if lBlqImpr
		nPosImp := Ascan(aRotina,{ |x| x[2] == "A120Impri"})
		aRotina[nPosImp][2] := "u_fimppdf"
	endif
	//aAdd(aRotina,{"Elimina PDF", "u_CBRA029" ,,0,4})
	//aAdd(aRotina,{"Notificar Comprador", "u_CBRA030" ,,0,4})
	RestArea(area)


return
