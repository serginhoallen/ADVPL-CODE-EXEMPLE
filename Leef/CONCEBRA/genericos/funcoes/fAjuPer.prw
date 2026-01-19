

/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ fAjuPer  ¦ Autor ¦ Joao Elso      ¦ Data ¦ 2018/07/25	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Fonte para ajuste de arredondamento 	 					  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


User function fAjuPer(aIRateio,PerTot,Percentual)
	local xCount := 1
	local ajuPer := 0


	//Para o caso do percentual ficar maior que 100% diminuir o menor valor
	if(TRANSFORM( PerTot,"@R 9.99999999" ) > TRANSFORM( Percentual,"@R 9.99999999" ) )
		ASORT(aIRateio, , , { | x,y | x[4] < y[4] } )
		ajuPer := Percentual - PerTot
		aIRateio[1][4] := ROUND(aIRateio[1][4] + ajuPer,8)
	endif

	//Para o caso do percentual ficar menor que 100% aumentar o maior valor
	if(TRANSFORM( PerTot,"@R 9.99999999" ) < TRANSFORM( Percentual,"@R 9.99999999" ))
		ASORT(aIRateio, , , { | x,y | x[4] > y[4] } )
		ajuPer := Percentual - PerTot 
		aIRateio[1][4] := ROUND(aIRateio[1][4] + ajuPer,8)
	endif
	
return aIRateio

