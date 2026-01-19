///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//ฑฑบPrograma  ณPE_Mt110TOk บAutor ณJP                  บ Data ณ  09/08/22  บฑฑ
//ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
//ฑฑบDescricao ณPE para valida็ใo da solicita็ใo de compras                 บฑฑ
//ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
//ฑฑบUso       ณ MP 12                                                      บฑฑ
//฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/


User Function  MT110LOK()
//Local nPosNum    := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_NUM'})
//Local nPosPrd    := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_PRODUTO'})
//Local nPosItem    := aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_ITEM'})
Local nPosCTA 	    := Ascan(aHeader,{|x| allTrim(x[2]) == "C1_CONTA"})
Local cConta        := aCols[n][nPosCTA]
Local nPosCC	    := Ascan(aHeader,{|x| allTrim(x[2]) == "C1_CC"})
Local cCC           := aCols[n][nPosCC]
Local lValido 		:= .T.

//MsgAlert("Conta "+aCols[n][nPosNum], "TESTE")
dbSelectArea('SC1')
dbSetOrder(2)

//If MsSeek(xFilial('SC1')+aCols[n][nPosPrd]+CA110NUM+aCols[n][nPosItem])    //C1_FILIAL+C1_PRODUTO+C1_NUM+C1_ITEM+C1_FORNECE+C1_LOJA                                                                                                           
	//MsgAlert("Conta "+cConta, "TESTE")
    If SUBSTR(cConta,1,1) == "3" .AND. (Empty(cCC))        
	lValido := .F.     
    MsgAlert("DIGITE CENTRO DE CUSTO VALIDO! ", "CONTA DE DESPESA")
	EndIf
//EndIf 

Return(lValido) 
