#include 'protheus.ch'
#include 'parmtype.ch'

user function FA070TIT()
	
	Local _lRet := .T.
	Local _cInde :=Space(6)
	Public _cZBInde := ""
	
	
	If  SE1->E1_TIPO == 'NCC'
		//Solicita numero da  NCC
		_cInde := U__Get ("Cód. Indenização:", ;
				"C", ;
				TamSX3 ("ZB_CODIGO")[1], ;
				"@!", ;
				"SZB", ;
				Space(6)	,;
				"Indenização")
		
		_cZBInde := _cInde
		
		//pesquisa indenização
		DbSelectArea("SZB")
		If DbSeek(xFilial("SZB")+_cInde) 
			If SZB->ZB_CLIENTE+SZB->ZB_LOJA  <> SE1->E1_CLIENTE+SE1->E1_LOJA
				If !MsgYesNo("Cliente da indenização é diferente do título, deseja continuar?","Continuar?")
				//MsgAlert("Cliente da indenização é diferente do título","Baixa não efetuada")
					_lRet := .F.
					_cZBInde := space(6)
				Endif
				
			Elseif SZB->ZB_SITUA <>  '11' .or. SZB->ZB_SALDO == 0 //liberado para pagamento
				MsgAlert("Indenização não liberada para pagamento.","Baixa não efetuada")
				_lRet := .F.
				_cZBInde := space(6)
			ELse
				_cZBInde := _cInde
							
			Endif
		Endif
		
		//Ok / grava codigo no titulo
		Reclock("SE1",.F.)
			SE1->E1_CODINDE := _cZBInde
		MsUnlock()
	Endif
	
return _lRet