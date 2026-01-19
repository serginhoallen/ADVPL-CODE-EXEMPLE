User Function MTA650I()

	msunlock()
//	msgalert("Produto: "+sc2->c2_produto + " Quant Orig " + str(sc2->c2_quant,14,2))
	sb1->(dbsetorder(1))
	sb1->(DBSEEK(XFILIAL("SB1")+sc2->c2_produto))
//	msgalert(" Quant com perda: " +	str(	sc2->c2_quant + (sc2->c2_quant /100 * sb1->b1_xperda)	,14,2)	)

    reclock("SC2",.f.)
	replace c2_quant   with sc2->c2_quant + (sc2->c2_quant /100 * sb1->b1_xperda)
	replace c2_xdescri with sb1->b1_desc
	
Return