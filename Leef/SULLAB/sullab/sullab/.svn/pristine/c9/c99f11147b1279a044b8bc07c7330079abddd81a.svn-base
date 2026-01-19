#include "rwmake.ch"

//  EFETIVACAO DO ORCAMENTO !!!!


User Function MTA416PV()
	Local nAux := PARAMIXB 
	Local _xNatureza := ""
	// _aCols[nAux][5] := 2000  // C6_PRCVEN 
	// _aCols[nAux][6] := 2000  //C6_VALOR                        
	// _aCols[nAux][7] := 2000  //C6_PRUNI                        
	_aCols[nAux][7] := _aCols[nAux][5]
	_xNatureza := POSICIONE("SA1",1,xFilial("SA1")+SCJ->CJ_CLIENTE+SCJ->CJ_LOJA,"A1_NATUREZ")
	M->C5_NATUREZ := _xNatureza
	M->C5_OBSINT := SCJ->CJ_OBS +  chr(13)+chr(10)+ alltrim(SA1->A1_OBSCLI)
	//if  SA1->A1_TPESSOA="EP"
	//    _xNatureza := "101005"
	//endif
	//_aCols[nAux][19] := date() // #27964, Se esse campo for prenchido, gera erro na confirmação do pedido.
	// msb_ret:=Msgbox('Confirma a geração do Pedido ?','BAIXA ORCAMENTO','YESNO')
	// Alert('Passou pelo ponto entrada MTA416PV. Lendo item ' + str(nAux,3) + CHR(13) + chr(10) + 'Cliente:' + SCJ->CJ_CLIENTE +' Loja:'+ SCJ->CJ_LOJA )
	// u_zArrToTxt(_aCols, .T., "E:\acolsMTA416PV.txt")
	// u_zArrToTxt(_aHeader, .T., "E:\aHeaderMTA416PV.txt")
Return Nil
