/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ iCNEAPROV  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/12	      ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ Iniciador padrao para na medicao o campo customizado       ¦¦¦
¦¦¦CNE_XAPROV ja venha preenchido conforme contrato CN9_APROV	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function iCNEAPROV()
	local gwAprov := ""
	
	
	DbSelectArea("CN9")
	CN9->(DbSetOrder(1)) //CN9_FILIAL, CN9_NUMERO, CN9_REVISA, R_E_C_N_O_, D_E_L_E_T_
	
	if CN9->(DbSeek(M->CND_FILIAL + M->CND_CONTRA + M->CND_REVISAO))
		gwAprov := CN9->CN9_APROV
	endif
	
return gwAprov