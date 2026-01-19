///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑบPrograma  ณPE_Mt120LOk บAutor ณJP                  บ Data ณ  27/03/23  บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณPE para valida็ใo da liha no Pedido de Compras              บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ MP 12                                                      บฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/



User Function  MT120LOK()

	Local nPosCTA 	    := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_CONTA"})
	Local cConta        := aCols[n][nPosCTA]
	Local nPosCC	    := Ascan(aHeader,{|x| allTrim(x[2]) == "C7_CC"})
	Local cCC           := aCols[n][nPosCC]
	Local lValido 		:= .T.


	dbSelectArea('SC7')
	dbSetOrder(4)
	If SUBSTR(cConta,1,1) == "3" .AND. (Empty(cCC))
		lValido := .F.
		MsgAlert("DIGITE CENTRO DE CUSTO VALIDO! ", "CONTA DE DESPESA")
	EndIf
Return(lValido)
