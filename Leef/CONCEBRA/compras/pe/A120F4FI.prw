/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A120F4FI  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦O ponto de entrada A120F4FI é executado caso haja algum     ¦¦¦
¦¦¦conteúdo no campo Produto. É encontrado  no ínicio da função e         ¦¦¦
¦¦¦disponibiliza a possibilidade de executar um filtro de tabelas SC1 -   ¦¦¦
¦¦¦Solicitações de Compras ou SC3 - Contratos de Parceria. 				  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/


/*
O retorno é um array contendo a seguinte estrutura:

1 - String - Filtro no SC1 para ISAM ( Sintaxe xBase ) 
2 - String - Filtro no SC1 para SQL ( Sintaxe SQL ) 
3 - String - Filtro no SC3 para ISAM ( Sintaxe xBase ) 
4 - String - Filtro no SC3 para SQL ( Sintaxe SQL ) 
*/

user function A120F4FI
	//local cSAMSC1 := ""
	local cSQLSC1 := ""
	//local cSAMSC3 := ""
	//local cSQLSC3 := ""
	
	local lRAprSC := GetMV("MV_XAPRSC",,.F.)
	
		
	if	!lRAprSC
		return {}
	endif
	
	cSQLSC1 := "C1_XSTAP = '0'"
	
return{,cSQLSC1,,}