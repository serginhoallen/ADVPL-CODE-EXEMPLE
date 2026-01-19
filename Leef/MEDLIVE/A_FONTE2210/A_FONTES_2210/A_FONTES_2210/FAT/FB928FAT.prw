#Include 'Protheus.ch'

/*/{Protheus.doc} FB928FAT
(long_description)
@type function
@author alisson.totvs
@since 19/10/2017
@version 1.0
@param cPedido, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/
User Function FB928FAT(cPedido,lMemo)
	Local   aTRB   := GetArea()
	Local   lBloq  := .F.
	Local   nParPer:= GetMV("FB_MBALPV")
	Local   cMsg   := "Pedido bloqueado por frete superior" 
	Local   crlf   :=chr(13)+chr(10)
	Default cPedido:= ""
	Default lMemo  := .F.	
	//
    if FWIsInCallStack( "U_T5" )
       // CALLCENTER NOVO 17/03/19 - MACHADO - LEEF
       // SE PEDIDO FEITO POR LÁ, AS REGRAS JÁ FORAM AVALIADAS.
       Return .f.
    endif
    //
	if !empty(cPedido)
		SC5->(MsSeek( xFilial("SC5") + cPedido))
	endif
   
	// -- verifica percentual do pedido
	_nPerc := u_getPerSin(cPedido,lMemo) 
	
	if _nPerc >= nParPer
		
		lBloq := .T.
		msgInfo(cMsg+crlf+"Perc: "+alltrim(str(_nPerc,6,2))+"%"+crlf+"Max : "+alltrim(str(nParPer,6,2))+"%" )
		
		// -- grava o campo de bloqueado no pedido de venda correspondente
		if !lMemo	
			//alert("bloqueado tabela")
			RecLock("SC5",.F.)
			SC5->C5_BLQ   := "1"
			SC5->C5_MBLQSF:= "1"	
			SC5->(MsUnlock())
		else
			//alert("bloqueado temporario") 
			M->C5_BLQ := "1"
			M->C5_MBLQSF:= "1"
		endif
		
	endif
	
	RestArea(aTRB)
Return lBloq

