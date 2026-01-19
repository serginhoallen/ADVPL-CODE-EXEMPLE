/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fLogTitulo  ¦ Autor ¦João Elso      ¦ Data ¦ 2019/11/26	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Funcao para escrita do log dos titulos tabela ZZE           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/



user function fLogTitulo(gwPrefixo,gwNumero,gwParcela,gwTipo,gwCliente,gwLoja,gwCCusto,gwValTit,gwHist,gwOpc,aArray)
	local aArea := getArea()
	
	
	//Carregar campos do array
	gdPosKey := Ascan(aArray,{ |x| x[1] == 'E1_XOPKEY'})
	gdPosPer := Ascan(aArray,{ |x| x[1] == 'E1_XTPPR'})
	gdPosDCon := Ascan(aArray,{ |x| x[1] == 'E1_XDTCON'})
	gdPosDInc := Ascan(aArray,{ |x| x[1] == 'E1_XDTINP'})
	gdPosHInc := Ascan(aArray,{ |x| x[1] == 'E1_XHRINP'})
	gdPosDGer := Ascan(aArray,{ |x| x[1] == 'E1_XDTGER'})
	gdPosHGer := Ascan(aArray,{ |x| x[1] == 'E1_XHRGER'})


	iif(gdPosKey != 0,gdOpKey := aArray[gdPosKey][2],gdOpKey := "")

	iif(gdPosPer != 0,gdTpPR := aArray[gdPosPer][2],gdTpPR := "")

	iif(gdPosDCon != 0,gdDtCon := aArray[gdPosDCon][2],gdDtCon := StoD(""))

	iif(gdPosDInc != 0,gdDtInc := aArray[gdPosDInc][2],gdDtInc := StoD(""))
	
	iif(gdPosHInc != 0,gdHrInc := aArray[gdPosHInc][2],gdHrInc := "")
	
	iif(gdPosDGer != 0,gdDtGer := aArray[gdPosDGer][2],gdDtGer := StoD(""))
	
	iif(gdPosHGer != 0,gdHrGer := aArray[gdPosHGer][2],gdHrGer := "")

	Reclock("ZZE",.T.)
	ZZE->ZZE_PREFIX := gwPrefixo
	ZZE->ZZE_NUMERO := gwNumero
	ZZE->ZZE_PARCEL := gwParcela
	ZZE->ZZE_TIPO := gwTipo
	ZZE->ZZE_CLIENT := gwCliente
	ZZE->ZZE_LOJA := gwLoja
	ZZE->ZZE_CCUSTO := gwCCusto
	ZZE->ZZE_VALOR := gwValTit
	ZZE->ZZE_HIST := gwHist
	ZZE->ZZE_OPERA := alltrim(str(gwOpc))
	ZZE->ZZE_OPKEY := gdOpKey
	ZZE->ZZE_TPPER := gdTpPR
	ZZE->ZZE_DTCON := gdDtCon
	ZZE->ZZE_DTINP := gdDtInc
	ZZE->ZZE_HRINP := gdHrInc
	ZZE->ZZE_DTGER := gdDtGer
	ZZE->ZZE_HRGER := gdHrGer
	ZZE->(MsUnLock())

	restArea(aArea)
return