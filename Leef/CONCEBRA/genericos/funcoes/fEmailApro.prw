#INCLUDE "PROTHEUS.CH"
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fEmailApro  ¦ Autor ¦ Joao Elso  ¦ Data ¦ 2018/08/08   	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Carregar os e-mails dos aprovadores						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
/*nAprovacao 0 - Inclusao,Alteracao,Exclusao e Eliminacao de Residuo;
  nAprovacao 1 - Aprovacao  */

User Function fEmailApro(cFil,cPedido,gwNivel,nAprovacao)
	local Emails 	:= ""
	local aArea 	:= getArea()
	local lAprov	:= GetMv("MV_XEMTOD",,.F.)// Se envia tambem para os aprovadores do Pedido de Compras
	
	default gwNivel := ""
	default nAprovacao := 0
	
	if!(lAprov)
		return ""
	endif

	DbSelectArea("SCR")
	SCR->(DbSetOrder(1))//CR_FILIAL, CR_TIPO, CR_NUM, CR_NIVEL, R_E_C_N_O_, D_E_L_E_T_
	SCR->(DbGotop())

	DbSelectArea("SAK")
	SAK->(DbSetOrder(1))//AK_FILIAL, AK_COD, R_E_C_N_O_, D_E_L_E_T_
	SAK->(DbGotop())


	if SCR->(DbSeek(cFil + iif(GetMv("MV_APRPCEC",,.F.),'IP','PC') + cPedido)) .AND. IIF( !Empty(gwNivel), SCR->CR_NIVEL == alltrim(gwNivel),.T. )

		While !SCR->(Eof()) .and. SCR->(CR_FILIAL + alltrim(CR_NUM)) == cFil+alltrim(cPedido)
			if SAK->(DbSeek(xFilial("SAK")+SCR->CR_APROV))
				//CR_STATUS='01' - Bloqueado (aguardando outros níveis); CR_STATUS='02' - Aguardando Liberação do usuário; CR_STATUS='03' - Documento Liberado pelo usuário; CR_STATUS='04' - Documento Bloqueado pelo usuário; CR_STATUS='05' - Documento Liberado por outro usuário; CR_STATUS='06' - Documento Rejeitado pelo usuário; CR_STATUS='07' - Documento Rejeitado ou Bloqueado por outro usuário
				
				// Carlos Galimberti 29/07/21 às 17:19
				// Não envia e-mails para aprovadores com CR_STATUS = 01
				if !(AllTrim(UsrRetMail(SAK->AK_USER)) $ Emails) .AND. nAprovacao == 0 .AND. SCR->CR_STATUS $ "02/03/06"
					Emails+= AllTrim(UsrRetMail(SAK->AK_USER))+";"
				endif

				if !(AllTrim(UsrRetMail(SAK->AK_USER)) $ Emails) .AND. nAprovacao == 1 .AND. SCR->CR_STATUS $ "02/06"
					Emails+= AllTrim(UsrRetMail(SAK->AK_USER))+";"
				endif

			endif
			SCR->(DbSkip())
		End

	Endif
	
	restArea(aArea)
return Emails
