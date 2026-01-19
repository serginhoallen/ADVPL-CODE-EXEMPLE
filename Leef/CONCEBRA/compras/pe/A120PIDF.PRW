
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A120PIDF  ¦ Autor ¦      ¦ Data ¦ 2019/02/15 	          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Ponto de Entrada está localizado na função A120PID(), 	  ¦¦¦
¦¦¦responsável pela carga das Solicitações de Compras / Contratos de 	  ¦¦¦
¦¦¦Parceria (Inteira) para o Pedido de Compras / Autorização de Entrega.  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

/*
1 - String - Filtro no SC1 para ISAM ( Sintaxe xBase ) 
2 - String - Filtro no SC1 para SQL ( Sintaxe SQL para futura implementaçao ) 
*/
User Function A120PIDF 
	//local cSAMSC1 := ""
	local cSQLSC1 := ""
	local lRAprSC := GetMV("MV_XAPRSC",,.F.)
	
	if	!lRAprSC
		return {}
	endif
	
	cSQLSC1 := "C1_XSTAP = '0'"
	
return {cSQLSC1}