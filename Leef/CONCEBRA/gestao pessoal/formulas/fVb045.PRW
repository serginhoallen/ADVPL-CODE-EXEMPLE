/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fVb045  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2019/07/17	  	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte chamado na formula UFOR004, para calculo da verba 	  ¦¦¦
¦¦¦045 – Premio Fidelidade										  		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function fVb045
	local gwPeriodo
	local gwPerAtu
	local gw_PD045
	local gw_ADMISSA

	if lDissidio
		gwPeriodo := cPeriodo + '01'
		gwPerAtu := Stod(cPeriodo+'01')
		gw_PD045 := int( (LastDate(dDatabase) - (SRA->RA_ADMISSA+31)) / 365 )
		gw_ADMISSA := lastDate(SRA->RA_ADMISSA) + 1  


		gw_PD045 := IF(MONTH(gwPerAtu) == MONTH(gw_ADMISSA),IF(gw_PD045 > 5, 5, IF(gw_PD045 < 1,0,gw_PD045)),0)
		FGERAVERBA("045",(SRA->RA_SALARIO/100) * gw_PD045)
	else
		gw_PD045 := int( (LastDate(dDatabase) - (SRA->RA_ADMISSA+31)) / 365 )
		gw_ADMISSA := lastDate(SRA->RA_ADMISSA) + 1  

		gw_PD045 := IF(MONTH(dDatabase) == MONTH(gw_ADMISSA),IF(gw_PD045 > 5, 5, IF(gw_PD045 < 1,0,gw_PD045)),0)
		FGERAVERBA("045",(SRA->RA_SALARIO/100) * gw_PD045)
	endif

return