#include 'protheus.ch'
#include 'parmtype.ch'

user function FA330VLD()

	Local _lRet := .T.
	Local _cInde :=Space(6)
	Local Nx := 1 
	Local _lNcc := .F.
	Local nTotalComp := 0
	Local aRecno := {}
	Local aAreaSE1 := SE1->(GetArea())
	Local nPosATit := IIF(mv_par02 = 1,20,23) //se o parametro considerar cliente estiver nao , o array aTitulos está diferente.
	
	Private _cZBInde := ""
	
	If SE1->E1_TIPO == 'NF ' 
		For nX	:=1 	To Len(aTitulos)
			If aTitulos[nX][8] .and.  aTitulos[nX][4] == 'NCC'
				//Forcar a saida do FOR
				_lNcc := .T.
				aADD(aRecno, aTitulos[nX][nPosATit] ) //recno dos títulos marcados)
				//nX	:=	Len(aTitulos)+1
				nTotalComp+=aTitulos[nX][9] //acumula valores marcados
			Endif	
		Next
		
		If _lNcc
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
					
				ElseIf SZB->ZB_SITUA <>  '11' .or. SZB->ZB_SALDO == 0 //liberado para pagamento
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
			
			//grava nos registros marcados
			
			For nx:= 1 to Len(aRecno)
				SE1->(DbGoTo(aRecno[nx]))
				Reclock("SE1",.F.)
					SE1->E1_CODINDE := _cZBInde
				MsUnlock()
			Next
			
			
		Endif
	Endif
	
	RestArea(aAreaSE1)

return _lRet


//015810