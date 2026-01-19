#INCLUDE "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"

User Function CNTA121()
	Local aParam := PARAMIXB
	Local lRet := .T.
	Local oModel := ''
	Local cIdPonto := ''
	Local cIdModel := ''
	local oModelCNE := nil
	Local oModelCNZ := nil
	local nPosCNE := 0
	local nPosCNZ := 0
	local lRateio := .F.
    local aArea := getArea()

	local lValMed := getMv("MV_XVALMED",,.F.)

	If aParam <> NIL
		oModel  := aParam[1]
		cIdPonto:= aParam[2]
		cIdModel:= aParam[3]

		if  (cIdPonto == "MODELPOS")
			oModelCNE := oModel:GetModel('CNEDETAIL')
			oModelCNZ := oModel:GetModel('CNZDETAIL')
			//Itera nos itens da planilha
			For nPosCNE := 1 to oModelCNE:Length()
				lRateio := .F.
				oModelCNE:GoLine(nPosCNE)
				//Verifica se nao esta deletado
				if !oModelCNE:IsDeleted()
					//itera nos itens de rateio
					For nPosCNZ := 1 to oModelCNZ:Length()
						oModelCNZ:GoLine(nPosCNZ)
						//Verifica se nao esta deletado
						if !oModelCNZ:IsDeleted()
							//verifica se o campo nao esta vazio
							if !Empty(oModelCNZ:GetValue('CNZ_CC'))
								lRateio := .T. //Se nao esta vazio possui rateio
							endif
						endif
					next nPosCNZ
				endif
				//Se possui rateio exclui os campos de Centro de custo, conta contabil e classe valor.
				if lRateio
					oModelCNE:LoadValue('CNE_CC','')
					oModelCNE:LoadValue('CNE_CONTA','')
					oModelCNE:LoadValue('CNE_CLVL','')
				endif

                if !Empty(oModelCNE:GetValue('CNE_PRODUT')) .and. !lRateio .and. Empty(oModelCNE:GetValue('CNE_CC'))
                    MsgError := "Produto: "+alltrim(oModelCNE:GetValue('CNE_PRODUT'))+" Item: "+alltrim(oModelCNE:GetValue('CNE_ITEM'))+" Centro de Custo nao informado."
                    Help(NIL, NIL, "Campo obrigatorio nao preenchido CNE_CC", NIL, MsgError, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Por favor preencher o campo centro de custo do item"})
                    restArea(aArea)
                    return .F.
                endif

                 if !Empty(oModelCNE:GetValue('CNE_PRODUT')) .and. Empty(oModelCNE:GetValue('CNE_XAPROV'))
                    MsgError := "Produto: "+alltrim(oModelCNE:GetValue('CNE_PRODUT'))+" Item: "+alltrim(oModelCNE:GetValue('CNE_ITEM'))+" Grupo Aprovador nao informado."
                    Help(NIL, NIL, "Campo obrigatorio nao preenchido CNE_XAPROV", NIL, MsgError, 1, 0, NIL, NIL, NIL, NIL, NIL, {"Por favor preencher o campo centro de custo do item para preencher o grupo aprovador"})
                    restArea(aArea)
                    return .F.
                endif

			next nPosCNE

			if lValMed .and. lRet
				lRet := fValMed()
			endif
		endif
	EndIf
    
    restArea(aArea)

Return lRet


static function fValMed()
	local aArea := getarea()
	local cGprProdCtb := ""
	local lObgClVl := .F.
	local lRet := .T.

	DbSelectArea("CNE")
	CNE->(DbSetOrder(5))//CNE_FILIAL, CNE_CONTRA, CNE_REVISA, CNE_NUMMED, R_E_C_N_O_, D_E_L_E_T_

	DbSelectArea("CNZ")
	CNZ->(DbSetOrder(2))//CNZ_FILIAL, CNZ_CONTRA, CNZ_REVISA, CNZ_NUMMED, CNZ_ITCONT, CNZ_ITEM, R_E_C_N_O_, D_E_L_E_T_

	DbSelectArea("SB1")
	SB1->(DbSetOrder(1))//B1_FILIAL, B1_COD, R_E_C_N_O_, D_E_L_E_T_

	if CNE->(DbSeek(FWFldGet("CNE_FILIAL")+FWFldGet("CNE_CONTRA")+FWFldGet("CNE_REVISA")+FWFldGet("CNE_NUMERO")+FWFldGet("CNE_NUMMED")))
		while CNE->(!EoF()) .AND. FWFldGet("CNE_FILIAL")+FWFldGet("CNE_CONTRA")+FWFldGet("CNE_REVISA")+FWFldGet("CNE_NUMERO")+FWFldGet("CNE_NUMMED")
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

	restArea(aArea)
return lRet
