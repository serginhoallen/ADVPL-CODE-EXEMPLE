#Include 'Protheus.ch'

/*/f/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
<Descricao>	 : MTA120EX - Ponto de Entrada excluir PC (MATA120)
<Data>		 : 07/11/2022
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : COMFICA
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : PE
<Autor>		 : Henrique Martins
<Obs>		 :
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
*/

User Function MTA120E()

	Local ExpN1   := PARAMIXB[1]
	Local ExpC1   := PARAMIXB[2]
	Local ExpL1   := .T.
	Local aArray  := {}
	Local cCompM  := Alltrim(GetMV("ZZ_USRVSBC"))
	Local cUsrExPc  := GETMV("ZZ_USREXPC")
	Local _cUsers := ""

	PRIVATE lMsErroAuto := .F.

	If  ExpN1 == 1

		_cUsers := cCompM + IIF(SUBSTR(cCompM,-1,1) == '|','','|') +Alltrim(cUsrExPc)

		If !(__CUSERID $ _cUsers)

			MsgAlert("AtenÁ„o usu·rio sem permiss„o para excluir Pedido de Compra!!!")
			ExpL1 := .F.

		EndIf
	/* Retirado apÛs solicitaÁ„o do Marcelo - deixar o desenvolvimento 16/11/22 Henrique Martins 

		If ExpL1 == .T.

			DbSelectArea("SE2")
			DbSetOrder(6)
			If(DbSeek(xFilial("SC7")+SC7->C7_FORNECE+SC7->C7_LOJA+"COM"+SC7->C7_NUM))

				While SE2->(!EOF()) .and. alltrim(SE2->E2_NUM) == SC7->C7_NUM

					aArray := { { "E2_PREFIXO"  , "COM"             , NIL },;
								{ "E2_NUM"      , SE2->E2_NUM       , NIL },;
								{ "E2_TIPO"     , "PR"              , NIL },;
								{ "E2_PARCELA"  , SE2->E2_PARCELA   , NIL },;
								{ "E2_NATUREZ"  , "OUTROS"          , NIL },;
								{ "E2_FORNECE"  , SE2->E2_FORNECE   , NIL },;
								{ "E2_LOJA"     , SE2->E2_LOJA      , NIL } }

					MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 5)  // 3 - Inclusao, 4 - AlteraÁ„o, 5 - Exclus„o

					If lMsErroAuto
						MostraErro()
						ExpL1 := .F.
					Endif

					SE2->(DbSkip())

				EndDo

			EndIf

		EndIf
     */

	Endif

	//SE2->(DbCloseArea())

Return (ExpL1)
