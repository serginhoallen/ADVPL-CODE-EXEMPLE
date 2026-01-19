#INCLUDE "TOPCONN.CH"
#Include 'Protheus.ch'
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ CN120VENC  ¦ Autor ¦            ¦ Data ¦ 2018/08/23  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LOCALIZAÇÃO¦Function CN120MedEnc -> Executado antes do encerramento	  ¦¦¦
¦¦¦da medição.															  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Antes de encerrar a medição, o ponto de entrada é executado para 	  ¦¦¦
¦¦¦validar informações específicas. Será enviado um parâmetro para o ponto¦¦¦ 
¦¦¦de entrada, determinando se o usuário possui ou não direito de encerrar¦¦¦
¦¦¦ a medição para ocontrato atual. O retorno do ponto de entrada será do ¦¦¦
¦¦¦tipo lógico.															  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Ponto de entrada validacao medicao						  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function CN120VENC
	
	local lRet := PARAMIXB[1]
	local aArea := getArea()
	local lValMed := getMv("MV_XVALMED",,.F.)

	if !(lRet)
		MsgStop("Usuário sem permissao para encerrar essa medicao.")
		return lRet
	endif
	if lValMed
		lRet := fValMed()
	endif
	
	restArea(aArea)
return lRet

static function fValMed()
	local cGprProdCtb := ""
	local lObgClVl := .F.
	local lRet := .T.

	DbSelectArea("CNE")
	CNE->(DbSetOrder(5))//CNE_FILIAL, CNE_CONTRA, CNE_REVISA, CNE_NUMMED, R_E_C_N_O_, D_E_L_E_T_

	DbSelectArea("CNZ")
	CNZ->(DbSetOrder(2))//CNZ_FILIAL, CNZ_CONTRA, CNZ_REVISA, CNZ_NUMMED, CNZ_ITCONT, CNZ_ITEM, R_E_C_N_O_, D_E_L_E_T_

	DbSelectArea("SB1")
	SB1->(DbSetOrder(1))//B1_FILIAL, B1_COD, R_E_C_N_O_, D_E_L_E_T_

	if CNE->(DbSeek(xFilial("CNE")+ CND->CND_CONTRA + CND->CND_REVISA + CND->CND_NUMMED))
		while CNE->(!EoF()) .AND. CNE->(CNE_FILIAL+ CNE_CONTRA + CNE_REVISA + CNE_NUMMED) == CND->(CND_FILIAL + CND_CONTRA + CND_REVISA + CND_NUMMED)
			SB1->(DbGoTop())
			if SB1->(DbSeek(xFilial("SB1")+CNE->CNE_PRODUT)) 
				cGprProdCtb := SB1->B1_XCLACTB
			endif

			// Verifica se tem conta priorizada ao cadastro de amarracao C.C. x Produto x Conta
			DbSelectArea("SZ1")
			SZ1->(DbSetOrder(1))
			if !Empty(cGprProdCtb) .And. SZ1->(DbSeek(xFilial("SZ1")+cGprProdCtb,.F.))
				if SZ1->Z1_OBGCLVL == 'S'
					lObgClVl := .T.
				endif	
			endif

			CNZ->(DbGoTop())
			if CNZ->(DbSeek(xFilial("CNZ")+CNE->CNE_CONTRA+CNE->CNE_REVISA+CNE->CNE_NUMMED+CNE->CNE_ITEM))
				while CNZ->(!EoF()) .AND. CNZ->(CNZ_FILIAL +CNZ_CONTRA+CNZ_REVISA+CNZ_NUMMED+CNZ_ITCONT) == CNE->(CNE_FILIAL+ CNE_CONTRA + CNE_REVISA + CNE_NUMMED + CNE->CNE_ITEM)
					if Empty(CNZ->CNZ_CC)
						MsgStop("Produto: "+alltrim(CNE->CNE_PRODUT)+" Item: "+alltrim(CNE->CNE_ITEM)+" Item do Rateio: " +CNZ->CNZ_ITEM+" Centro de Custo nao informado.")
						return(.F.)	
					endif
					if Empty(CNZ->CNZ_CONTA)
						MsgStop("Produto: "+alltrim(CNE->CNE_PRODUT)+" Item: "+alltrim(CNE->CNE_ITEM)+" Item do Rateio: " +CNZ->CNZ_ITEM+" Conta Contabil nao informado.")
						return(.F.)	
					endif

					if lObgClVl .AND. Empty(CNZ->CNZ_CLVL)
						MsgStop("Produto: "+alltrim(CNE->CNE_PRODUT)+" Item: "+alltrim(CNE->CNE_ITEM)+" Item do Rateio: " +CNZ->CNZ_ITEM+" Classe Valor nao informado.")
						return(.F.)					
					endif
					CNZ->(DbSkip())
				enddo
				return .T.
			endif

			if Empty(CNE->CNE_CC)
				MsgStop("Produto: "+alltrim(CNE->CNE_PRODUT)+" Item: "+alltrim(CNE->CNE_ITEM)+" Centro de Custo nao informado.")
				return .F.
			endif
			if Empty(CNE->CNE_CONTA)
				MsgStop("Produto: "+alltrim(CNE->CNE_PRODUT)+" Item: "+alltrim(CNE->CNE_ITEM)+" Conta Contabil nao informado.")
				return .F.
			endif
			if lObgClVl .AND. Empty(CNE->CNE_CLVL)
				MsgStop("Produto: "+alltrim(CNE->CNE_PRODUT)+" Item: "+alltrim(CNE->CNE_ITEM)+" Classe Valor nao informado.")
				return .F.
			endif
			CNE->(DbSkip())
		enddo
	endif

return lRet