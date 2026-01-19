/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAprCont  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/08		  ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ identificar se possuí ou nao controle de alcada o contrato ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fAprCont(gwContra,gwRev,gwGrpApro)

	local aArea := getArea()
	local lAlcada := .F.
	local lRet := .F.

	DbSelectArea("CN9")
	CN9->(DbSetOrder(1))//CN9_FILIAL, CN9_NUMERO, CN9_REVISA, R_E_C_N_O_, D_E_L_E_T_

	DbSelectArea("CN1")
	CN1->(DbSetOrder(1))//CN1_FILIAL, CN1_CODIGO, CN1_ESPCTR, R_E_C_N_O_, D_E_L_E_T_

	if CN9->(DbSeek(xFilial("CN9") +gwContra + gwRev))
		if CN1->(DbSeek(xFilial("CN1") + CN9->CN9_TPCTO))
			if (CN1->CN1_CTRAPR == '1')
				lAlcada := .T.
			endif
		endif
	endif

	if lAlcada
		lRet := Empty(gwGrpApro)
	else
		lRet := !Empty(gwGrpApro)
	endif
	restArea(aArea)
return {lAlcada,lRet}