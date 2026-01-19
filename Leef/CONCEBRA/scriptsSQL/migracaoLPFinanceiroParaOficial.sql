

--- Verifica diferenças entre cadastro de Classificacao Contabil oficial e homologacao

	--SELECT COUNT(*) FROM totvs_producao.dbo.SZ1010 WHERE D_E_L_E_T_ <> '*'

	--SELECT COUNT(*) FROM totvs_homologacao_rh.dbo.SZ1010 WHERE D_E_L_E_T_ <> '*'


	SELECT OFC.Z1_FILIAL, OFC.Z1_COD, OFC.Z1_DESC, OFC.Z1_MSBLQL, OFC.Z1_CONTA,
	TST.Z1_FILIAL, TST.Z1_COD, TST.Z1_DESC,TST.Z1_MSBLQL, TST.Z1_CONTA
	 FROM totvs_producao.dbo.SZ1010 OFC 
		
	LEFT JOIN  totvs_homologacao_rh.dbo.SZ1010 TST
	 
		ON OFC.Z1_FILIAL = TST.Z1_FILIAL 
			AND OFC.Z1_COD = TST.Z1_COD
			AND OFC.D_E_L_E_T_ = TST.D_E_L_E_T_
			--AND OFC.Z1_CONTA <> TST.Z1_CONTA

	WHERE OFC.D_E_L_E_T_ <> '*'








	
--- Verifica diferenças entre cadastro de Amarracao Contabil oficial e homologacao

	SELECT COUNT(*) FROM totvs_producao.dbo.SZ5010 WHERE D_E_L_E_T_ <> '*'

	SELECT COUNT(*) FROM totvs_homologacao_rh.dbo.SZ5010 WHERE D_E_L_E_T_ <> '*'

	

	SELECT OFC.Z5_FILIAL, OFC.Z5_CLAPROD,  OFC.Z5_DESCPRO, OFC.Z5_CLACCUS, OFC.Z5_CONTA,
	 TST.Z5_FILIAL, TST.Z5_CLAPROD, TST.Z5_CLACCUS, TST.Z5_CONTA
	 FROM totvs_producao.dbo.SZ5010 OFC 	
	LEFT JOIN  totvs_homologacao_rh.dbo.SZ5010 TST
	 
		ON OFC.Z5_FILIAL = TST.Z5_FILIAL 
			AND OFC.Z5_CLAPROD = TST.Z5_CLAPROD
			AND OFC.Z5_CLACCUS = TST.Z5_CLACCUS
			AND OFC.D_E_L_E_T_ = TST.D_E_L_E_T_
		--	AND OFC.Z5_CONTA <> TST.Z5_CONTA

	WHERE OFC.D_E_L_E_T_ <> '*'
	ORDER BY TST.Z5_CLAPROD, TST.Z5_CLACCUS







	--- Verifica contas no Centro de Custo


	SELECT COUNT(*) FROM totvs_producao.dbo.CTT010 WHERE D_E_L_E_T_ <> '*'

	SELECT COUNT(*) FROM totvs_homologacao_rh.dbo.CTT010 WHERE D_E_L_E_T_ <> '*'


	SELECT OFC.CTT_FILIAL, OFC.CTT_CUSTO,  OFC.CTT_XCONTA,
	TST.CTT_FILIAL, TST.CTT_CUSTO,  TST.CTT_XCONTA
	 FROM totvs_producao.dbo.CTT010 OFC 	
	INNER JOIN  totvs_homologacao_rh.dbo.CTT010 TST
	 
		ON OFC.CTT_FILIAL = TST.CTT_FILIAL 
			AND OFC.CTT_CUSTO = TST.CTT_CUSTO
			
			AND OFC.CTT_XCONTA <> TST.CTT_XCONTA

	WHERE OFC.D_E_L_E_T_ <> '*'




	

	--- Atualiza contas do Cadastro de Naturezas


	SELECT COUNT(*) FROM totvs_producao.dbo.SED010 WHERE D_E_L_E_T_ <> '*'

	SELECT COUNT(*) FROM totvs_homologacao_rh.dbo.SED010 WHERE D_E_L_E_T_ <> '*'


	SELECT OFC.ED_FILIAL, OFC.ED_CODIGO,  OFC.ED_CONTA, OFC.ED_XCLACTB,
	TST.ED_FILIAL, TST.ED_CODIGO,  TST.ED_CONTA, TST.ED_XCLACTB
	 FROM totvs_producao.dbo.SED010 OFC 	
	INNER JOIN  totvs_homologacao_rh.dbo.SED010 TST
	 
		ON OFC.ED_FILIAL = TST.ED_FILIAL 
			AND OFC.ED_CODIGO = TST.ED_CODIGO
			
			--AND OFC.ED_XCLACTB <> TST.ED_XCLACTB
			AND OFC.ED_CONTA <> TST.ED_CONTA

	WHERE OFC.D_E_L_E_T_ <> '*' AND OFC.ED_TIPO = '2'
		--AND TST.ED_XCLACTB <> ' '

	

---- Atualiza o ambiente oficial

	UPDATE SED010 SET ED_CONTA = ' ' , ED_XCLACTB = TST.ED_XCLACTB
	 FROM totvs_producao.dbo.SED010 OFC 	
	INNER JOIN  totvs_homologacao_rh.dbo.SED010 TST
	 
		ON OFC.ED_FILIAL = TST.ED_FILIAL 
			AND OFC.ED_CODIGO = TST.ED_CODIGO
			
		--	AND OFC.ED_XCLACTB <> TST.ED_XCLACTB
		--	AND OFC.ED_CONTA <> TST.ED_CONTA

	WHERE OFC.D_E_L_E_T_ <> '*' AND OFC.ED_TIPO = '2'
		AND TST.ED_XCLACTB <> ' '



	--- Checa o cadastro

			SELECT * FROM  totvs_producao.dbo.SED010 
			WHERE D_E_L_E_T_ <> '*' AND ED_CONTA <> ' ' AND ED_XCLACTB <> ' '
				AND ED_TIPO = '2' AND ED_MSBLQL <> '1'

			-- A PEDIDO DO GABRIEL
			--UPDATE SED010 SET ED_CONTA = ' ' WHERE ED_CODIGO = '111404' OR ED_CODIGO = '117127'

		SELECT * FROM  totvs_producao.dbo.SED010 
			WHERE D_E_L_E_T_ <> '*' AND ED_CONTA = ' ' AND ED_XCLACTB = ' '
				AND ED_TIPO = '2' AND ED_MSBLQL <> '1'




	--- atualiza a regra de debido e credito das regras contabeis

	
	SELECT COUNT(*) FROM totvs_producao.dbo.CT5010 WHERE D_E_L_E_T_ <> '*'

	SELECT COUNT(*) FROM totvs_homologacao_rh.dbo.CT5010 WHERE D_E_L_E_T_ <> '*'


		SELECT OFC.CT5_LANPAD, OFC.CT5_SEQUEN, OFC.CT5_DEBITO, OFC.CT5_CREDIT, TST.CT5_DEBITO, TST.CT5_CREDIT  FROM  totvs_producao.dbo.CT5010 OFC

		INNER JOIN  totvs_homologacao_rh.dbo.CT5010 TST

		 ON  TST.CT5_FILIAL = OFC.CT5_FILIAL
			AND TST.CT5_LANPAD = OFC.CT5_LANPAD
			AND TST.CT5_SEQUEN = OFC.CT5_SEQUEN
			AND TST.D_E_L_E_T_ = OFC.D_E_L_E_T_
		WHERE OFC.D_E_L_E_T_ <> '*'
			AND OFC.CT5_LANPAD >= '500' AND OFC.CT5_LANPAD <= '599'

			AND ( OFC.CT5_DEBITO <> TST.CT5_DEBITO OR OFC.CT5_CREDIT <> TST.CT5_CREDIT  )


	UPDATE CT5010 SET CT5_DEBITO = TST.CT5_DEBITO, CT5_CREDIT = TST.CT5_CREDIT  
	FROM  totvs_producao.dbo.CT5010 OFC
		INNER JOIN  totvs_homologacao_rh.dbo.CT5010 TST
		 ON  TST.CT5_FILIAL = OFC.CT5_FILIAL
			AND TST.CT5_LANPAD = OFC.CT5_LANPAD
			AND TST.CT5_SEQUEN = OFC.CT5_SEQUEN
			AND TST.D_E_L_E_T_ = OFC.D_E_L_E_T_
		WHERE OFC.D_E_L_E_T_ <> '*'
			AND OFC.CT5_LANPAD >= '500' AND OFC.CT5_LANPAD <= '599'
			AND ( OFC.CT5_DEBITO <> TST.CT5_DEBITO OR OFC.CT5_CREDIT <> TST.CT5_CREDIT  )


	
