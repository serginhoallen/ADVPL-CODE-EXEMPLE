#include 'protheus.ch'

/*/{Protheus.doc} User Function F260DUPL
    Ponto de entrada. Tratamento de duplicidades no processo de Conciliação DDA.
    @type Function
    @author Henrique Martins
    @since 17/10/2022
    @version 1.0
    @return logical, retorno do ponto de entrada
    /*/
User Function F260DUPL()

	Local _aAreaMem := GetArea()
	Local _aAreaTRB := TRB->(GetArea())
	Local _aAreaSE2 := SE2->(GetArea())
	Local _aParam   := Paramixb
	Local _lRet     := .T.
	Local _nRecTRB  := TRB->(Recno())
	Local _dVencMin	:= CToD('')
	Local _dVencMax	:= CToD('')
	Local _nValMin  := 0
	Local _nValMax  := 0
	Local _bValid   := {|| TRB->VLR_DDA >= Transform(_nValMin, "@E 999,999,999,999.99") .And. TRB->VLR_DDA <= Transform(_nValMax, "@E 999,999,999,999.99") .And. TRB->DTV_DDA >= _dVencMin .And. TRB->DTV_DDA <= _dVencMax }

	/*
	**************************************** ATENÇÃO *************************************
	Este ponto de entrada necessita do P.E. F260LJCON() para ajustar a loja do fornecedor.
	**************************************************************************************
	*/

	If AllTrim(_aParam[1]) == 'ONBUILDTRB'

		SE2->(DBGoTo(_aParam[4]))

		_dVencMin := IIf(MV_PAR08 == 1, SE2->E2_VENCTO, SE2->E2_VENCREA) - MV_PAR14
		_dVencMax := IIf(MV_PAR08 == 1, SE2->E2_VENCTO, SE2->E2_VENCREA) + MV_PAR13
		_nValMin  := SE2->E2_VALOR - MV_PAR15
		_nValMax  := SE2->E2_VALOR + MV_PAR16

		// Indice 1 - FOR_DDA+LOJ_DDA+DTV_DDA+TIT_DDA
		// Indice 2 - FOR_DDA+LOJ_DDA+TIT_DDA+DTV_DDA

        //TRB->(DbGoTop(_nRecTRB))

		If TRB->(DBSeek(SE2->E2_FORNECE+SE2->E2_LOJA))

			While TRB->(!EOF()) .And. TRB->FOR_DDA == SE2->E2_FORNECE .And. TRB->LOJ_DDA == SE2->E2_LOJA

				If TRB->OK == 9 // Se o registro não estiver conciliado.
                    
                    If AllTrim(SE2->E2_NUM) $ TRB->TIT_DDA .And. Eval(_bValid)

                        CONCILIA(_nRecTRB)

						Exit

                    ElseIf !LETRA(SE2->E2_NUM) .And. AllTrim(Str(Val(SE2->E2_NUM))) $ TRB->TIT_DDA  .And. Eval(_bValid)

                        CONCILIA(_nRecTRB)

						Exit

                    ElseIf Eval(_bValid)

                        // Faz a conciliação por ordem. Ex.: Primeiro do DDA com o primeiro título SE2 do Protheus.
                        CONCILIA(_nRecTRB)

						Exit

                    EndIf

                EndIf

				TRB->(DBSkip())

			EndDo

		EndIf

	ElseIf AllTrim(_aParam[1]) == 'AFTERBUILDTRB'

		// Sem ação.

	EndIf

	RestArea(_aAreaMem)
	RestArea(_aAreaTRB)
	RestArea(_aAreaSE2)

Return _lRet

/*/{Protheus.doc} CONCILIA
    Faz a conciliação do registro.
    @type Function
    @author Ciro Pedreira
    @since 29/09/2021
    @version 1.0
/*/
Static Function CONCILIA(_nRecTRB)

	Local _nRecDDA := TRB->(Recno())

	TRB->(DBGoTo(_nRecTRB))
	TRB->(DBDelete()) // Deleta o registro que contem os dados do título a pagar. A rotina padrão faz isso!

	TRB->(DBGoTo(_nRecDDA)) // Posiciona no registro que contem os dados do título DDA.

	RecLock("TRB", .F.)

	TRB->SEQCON  := StrZero(_nRecTRB, 5)
	TRB->FIL_SE2 := SE2->E2_FILIAL
	TRB->FOR_SE2 := SE2->E2_FORNECE
	TRB->LOJ_SE2 := SE2->E2_LOJA
	TRB->NOM_SE2 := SE2->E2_NOMFOR
	TRB->TIT_SE2 := SE2->E2_PREFIXO + "-" + SE2->E2_NUM + "-" + SE2->E2_PARCELA
	TRB->KEY_SE2 := SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA
	TRB->TIP_SE2 := SE2->E2_TIPO
	TRB->DTV_SE2 := IIf(MV_PAR08 == 1, SE2->E2_VENCTO, SE2->E2_VENCREA)
	TRB->VLR_SE2 := Transform(SE2->E2_VALOR, "@E 999,999,999,999.99")
	TRB->VLQ_SE2 := Transform(SE2->E2_SALDO, "@E 999,999,999,999.99")
	TRB->REC_SE2 := SE2->(Recno())
	TRB->OK      := 1 // Nível de conciliação.

	TRB->(MSUnlock())

Return

/*/{Protheus.doc} LETRA
    Verifica se há uma letra no texto informado.
    @type Function
    @author Ciro Pedreira
    @since 29/09/2021
    @version 1.0
    @param _cTexto, character, texto para comparação
    @return logical, indica se há letra no texto
/*/
Static Function LETRA(_cTexto)

	Local _aAlfabeto := {'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z'}
	Local _lRet      := .F.
	Local _nL        := 0

	For _nL := 1 To Len(_aAlfabeto)

		If _aAlfabeto[_nL] $ _cTexto .Or. Upper(_aAlfabeto[_nL]) $ _cTexto

			_lRet := .T.

			Exit

		EndIf

	Next _nL

Return _lRet
