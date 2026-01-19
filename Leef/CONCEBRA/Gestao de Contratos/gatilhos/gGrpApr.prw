/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ gC7CC  ¦ Autor ¦ Joao Elso   ¦ Data ¦ 2018/08/08		      ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Finalidade¦ gatilho do campo C7_CC para preencher o campo grupo        ¦¦¦
¦¦¦aprovador durante execucao automatica L120Auto de pedido no            ¦¦¦
¦¦¦encerremanto	da medição												  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Dominio: C7_CC														  ¦¦¦
¦¦¦Contra Dominio: C7_APROV 												  		  ¦¦¦  
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


user function gC7CC()
	local gGrpApr := ""
	local aArea := getArea()
	Local nPosMIt := 0
	Local nPosCtr := 0
	Local nPosRev := 0
	Local nPosMdc := 0
	
	if  l120auto
		nPosCtr := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "CONTRA"})
		nPosRev := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "REV"})
		nPosNPl := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "NUMPLA"})
		nPosMdc := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "NUMMED"})
		nPosMIt := Ascan(aAutoItens[n],{|x| Upper(AllTrim(x[1])) == "C7_ITEMED"})
		
		DbSelectArea("CNE")
		CNE->(DbSetOrder(1))//CNE_FILIAL, CNE_CONTRA, CNE_REVISA, CNE_NUMERO, CNE_NUMMED, CNE_ITEM, R_E_C_N_O_, D_E_L_E_T_
		
		
		if CNE->(DbSeek(xFilial("CNE") +aAutoItens[n][nPosCtr][2] + aAutoItens[n][nPosRev][2] +aAutoItens[n][nPosNPl][2]+ aAutoItens[n][nPosMdc][2] + aAutoItens[n][nPosMIt][2] ))
			gGrpApr := CNE->CNE_XAPROV
		endif
	endif
	
	restArea(aArea)
return gGrpApr