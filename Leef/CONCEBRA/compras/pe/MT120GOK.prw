
/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT120GOK  ¦ Autor ¦                ¦ Data ¦ 2018/07/25	  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦LOCALIZAÇÃO ¦Função do Pedido de Compras e Autorização de Entrega 	  ¦¦¦
¦¦¦responsavel pela inclusão, alteração, exclusão e cópia dos PCs.		  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦EM QUE PONTO ¦Após a execução da função de gravação A120GRAVA e antes  ¦¦¦
¦¦¦da contabilização do Pedido de compras / AE, Pode ser utilizado para   ¦¦¦
¦¦¦ qualquer tratamento que o usuario necessite realizar no PC antes da   ¦¦¦
¦¦¦ contabilização do mesmo.	  										  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/

User Function MT120GOK

	Local cNumPC    := PARAMIXB[1]   // Numero do Pedido de Compras
	Local lInclui	:= PARAMIXB[2] 
	Local lAltera	:= PARAMIXB[3] 
	Local lExclusao	:= PARAMIXB[4] 
	local lEscRat := GetMv("MV_XESCRAT",,.F.)
	local lEscZZ5 := GetMv("MV_XESCZZ5",,.F.)
	local lLeadTime := getmv("MV_XLTIME",,.F.)
	
	//Envio de e-mail de inclusao de pedido de compras
	if lInclui
		u_CBRA022(cFilAnt,cNumPC,"INCLUSAO")
	endif

	if(lAltera .OR. lInclui )
		//Escrever informacoes de LeadTime
		if lLeadTime
			u_fLeadTime("SC7")
		endif
		//Escrever rateio do pedido pelo item
		if(lEscRat)
			u_fRatSC7(SC7->C7_FILIAL, SC7->C7_NUM, SC7->C7_FORNECE, SC7->C7_LOJA)
		endif
	endif
	
	if(lExclusao .OR. lAltera)
	//Excluir ZZ5, tabela de previsao de parcelas do pedido de compra
		if (lEscZZ5)
			u_fGrvCond(SC7->C7_FILIAL, SC7->C7_NUM, SC7->C7_FORNECE, SC7->C7_LOJA,3)
		endif
	endif
	
return