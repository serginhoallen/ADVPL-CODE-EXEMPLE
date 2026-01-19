/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ vSB1Nat  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/07/02	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para validar campo customizado de natureza do cadastro¦¦¦
¦¦¦de produto para rateio por produto	B1_XNATURE									 				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function vSB1Nat
	local lRet := .T.
	local gwNature := &(ReadVar())
	local lNatExt

	if !Empty(gwNature)
		lNatExt := ExistCpo("SED",gwNature)
		if !lNatExt
			return .F.
		elseif lNatExt
			return .T.
		endif
	else
		MsgStop("Natureza Vazia! Por favor preencha o campo.","Aviso Natureza Vazia(vSB1Nat)")
		return .F.
	endif

return lRet