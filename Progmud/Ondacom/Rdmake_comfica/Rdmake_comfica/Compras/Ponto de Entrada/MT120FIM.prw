#INCLUDE "PROTHEUS.CH"

/*/f/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
<Descricao>	 : MT120FIM - Ponto de Entrada para gravar apÛs gravacao da SC7 (MATA120)
<Data>		 : 07/11/2022
<Parametros> : Nenhum
<Retorno>	 : Nenhum
<Processo>	 : COMFICA
<Tipo> (Menu,Trigger,Validacao,Ponto de Entrada,Genericas,Especificas ) : PE
<Autor>		 : Henrique Martins
<Obs>		 :
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
*/

User Function MT120FIM()

	Local nOpcao  := PARAMIXB[1]   // OpÁ„o Escolhida pelo usuario
	Local cNumPC  := PARAMIXB[2]   // Numero do Pedido de Compras
	Local nOpcA   := PARAMIXB[3]   // Indica se a aÁ„o foi Cancelada = 0  ou Confirmada = 1.CODIGO DE APLICA«√O DO USUARIO.....
	Local aArray  := {}
	Local aVencto := {}
	Local nXi     := 0

	PRIVATE lMsErroAuto := .F.

/* Retirado apÛs solicitaÁ„o do Marcelo - deixar o desenvolvimento 16/11/22 Henrique Martins 

	If nOpcA == 1 .and. nOpcao == 3

		aVencto := Condicao(aValores[6],cCondicao,0,dDataBase,0)

		For nXi := 1 to Len(aVencto)

			aArray := { { "E2_PREFIXO"  , "COM"             , NIL },;
                        { "E2_NUM"      , cNumPC            , NIL },;
                        { "E2_TIPO"     , "PR"              , NIL },;
                        { "E2_PARCELA"  ,  nXi              , NIL },;
                        { "E2_NATUREZ"  , "OUTROS"          , NIL },;
                        { "E2_FORNECE"  , SC7->C7_FORNECE   , NIL },;
                        { "E2_EMISSAO"  , SC7->C7_EMISSAO   , NIL },;
                        { "E2_VENCTO"   , aVencto[nXi][1]   , NIL },;
                        { "E2_VENCREA"  , aVencto[nXi][1]   , NIL },;
                        { "E2_FORMPAG"  , "01"              , NIL },;
                        { "E2_HIST"     , SC7->C7_OBS       , NIL },;
                        { "E2_VALOR"    , aVencto[nXi][2]   , NIL } }

			MsExecAuto( { |x,y,z| FINA050(x,y,z)}, aArray,, 3)  // 3 - Inclusao, 4 - AlteraÁ„o, 5 - Exclus„o


			If lMsErroAuto
				MostraErro()
			Else
				If nXi == Len(aVencto)

					Alert("TÌtulos provisÛrios incluÌdo com sucesso!")

				EndIf
			Endif

		Next nXi

	EndIf
*/

Return
