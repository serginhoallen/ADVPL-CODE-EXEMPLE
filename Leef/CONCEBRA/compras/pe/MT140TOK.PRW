/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT140TOK  ¦ Autor ¦                ¦ Data ¦ 2018/07/31	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Este ponto é executado após verificar se existemitens serem ¦¦¦
¦¦¦ gravados e tem como objetivo validar todos os itens do pré-documento  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Localizacao¦Function MA140Tudok() - Responsável por validar todos os   ¦¦¦
¦¦¦itens do pré-document												  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function MT140TOK()
	local lRet := PARAMIXB[1]
	local nPosPed := ""
	local xCount := 1
	local cDataApro := sToD("")
	local lDtApro := getMv("MV_XDTAPR",,.F.)
	local gwFornece := CA100FOR
	local gwLoja := CLOJA
	if lDtApro

		DbSelectArea("SA2")
		SA2->(DbSetOrder(1))//A2_FILIAL, A2_COD, A2_LOJA, R_E_C_N_O_, D_E_L_E_T_
		if SA2->(DbSeek(xFilial("SA2") + gwFornece + gwLoja)) .And. SA2->A2_XNFEMIS <> 'S'

			nPosPed :=  ascan(aHeader,{|x|Alltrim(x[2])=="D1_PEDIDO"})

			for xCount := 1 to len(aCols) 

				//Rotina para verificar se data de emissao da nota fiscal e menor que a data de aprovacao do pedido
				if !Empty(aCols[xCount,nPosPed]) 
					DbSelectArea("SCR")
					SCR->(DbSetOrder(2)) //CR_FILIAL, CR_TIPO, CR_NUM, CR_USER, R_E_C_N_O_, D_E_L_E_T_

					if SCR->(DbSeek(xFilial("SCR") + "PC" + aCols[xCount,nPosPed]))
						cDataApro := SCR->CR_DATALIB
						if dToS(dDEmissao) < dToS(cDataApro)
							MsgStop("Data de emissao da nota fiscal: "+substr(dToS(dDEmissao),7,2)+"/"+substr(dToS(dDEmissao),5,2)+"/"+substr(dToS(dDEmissao),1,4)+" menor que a data de aprovacao: "+substr(dToS(cDataApro),7,2)+"/"+substr(dToS(cDataApro),5,2)+"/"+substr(dToS(cDataApro),1,4)+" do pedido: "+aCols[xCount,nPosPed]+", por favor verifique a data de emissao.","Data de emissao inferior a data de aprovacao (MT140TOK)")
							lRet := .F.
						endif
					else
						MsgStop("Filial: " +xFilial("SF1")+ " Pedido: "+aCols[xCount,nPosPed]+" nao encontrado na SCR.","Erro registro nao encontrado(MT140TOK)")
						lRet := .F.
					endif

				endif
			next xCount

		endif

	endif

return lRet