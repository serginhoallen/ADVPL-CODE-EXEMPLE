
//grava um historico complementar para a baixa do titulo do contas a pagar

User Function FA080PE()
_cHist	:= ""

If UPPER(ALLTRIM(SE5->E5_HISTOR))=="VALOR PAGO S/ TITULO"
	_cHist	:= "PGTO "
//	_cHist	+= SE5->E5_TIPO+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA
//	_cHist	+= "-"
	_cHist	+= POSICIONE("SA2",1,xFilial("SA2")+SE5->E5_CLIFOR+SE5->E5_LOJA,"A2_NREDUZ")
	RecLock("SE5",.F.)
		SE5->E5_HISTOR	:= _cHist
	MsUnLock()
EndIf                 

Return()