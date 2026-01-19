/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT110LEG  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Após a montagem do Array contendo as legendas da tabela SC1 ¦¦¦
¦¦¦e antes da execução da função Brwlegenda que monta a dialog com as     ¦¦¦ 
¦¦¦legendas, utilizado para adicionar legendas na dialog. Deve ser usado  ¦¦¦ 
¦¦¦em conjunto com o ponto MT110COR que manipula o Array com as regras 	  ¦¦¦
¦¦¦para apresentação das cores dos estatus na Mbrowse.		  			  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

user function MT110LEG
	local gwLegenda  := PARAMIXB[1]
		local lRAprSC := GetMV("MV_XAPRSC",,.F.)
	
	if	!lRAprSC
		return gwLegenda
	endif
	
	aAdd(gwLegenda,{'BR_MARRON_OCEAN' , 'Em Aprovacao'})
	aAdd(gwLegenda,{  "BR_CANCEL" , 'Rejeitado'})
return gwLegenda