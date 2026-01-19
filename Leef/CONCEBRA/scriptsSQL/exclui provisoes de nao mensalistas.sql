
SELECT RV_COD, RV_DESC, RV_CODFOL, RV_LCTOP,

	CASE WHEN RV_CODFOL = '0130' THEN 'VERBA DE PROVISAO: Provisão de férias'  
	 WHEN RV_CODFOL = '0254' THEN 'VERBA DE PROVISAO: Adicional de provisão de férias'
	 WHEN RV_CODFOL = '0255' THEN 'VERBA DE PROVISAO: 1/3 provisão de férias'
	 WHEN RV_CODFOL = '0131' THEN 'VERBA DE PROVISAO: INSS provisão de férias'
	 WHEN RV_CODFOL = '0132' THEN 'VERBA DE PROVISAO: FGTS provisão de férias'
	 WHEN RV_CODFOL = '0136' THEN 'VERBA DE PROVISAO: Provisão 13o.'
	 WHEN RV_CODFOL = '0267' THEN 'VERBA DE PROVISAO: Adicional de provisão de 13o.'
	 WHEN RV_CODFOL = '0268' THEN 'VERBA DE PROVISAO: Adiantamento primeira parcela 13o salário.'
	 WHEN RV_CODFOL = '0137' THEN 'VERBA DE PROVISAO: INSS provisão de 13o.'
	 WHEN RV_CODFOL = '0138' THEN 'VERBA DE PROVISAO: FGTS provisão de 13o.'

	WHEN RV_CODFOL = '0233' THEN 'VERBA DE BAIXA DE PROVISAO: Baixa provisão de férias.'
	WHEN RV_CODFOL = '0258' THEN 'VERBA DE BAIXA DE PROVISAO: Baixa adicional provisão de férias (média)'
	WHEN RV_CODFOL = '0259' THEN 'VERBA DE BAIXA DE PROVISAO:Baixa 1/3 provisão de férias.'
	WHEN RV_CODFOL = '0234' THEN 'VERBA DE BAIXA DE PROVISAO:Baixa INSS provisão de férias.'
	WHEN RV_CODFOL = '0235' THEN 'VERBA DE BAIXA DE PROVISAO:Baixa FGTS provisão de férias.'
	WHEN RV_CODFOL = '0332' THEN 'VERBA DE BAIXA DE PROVISAO:Baixa Valor do 13o salário'
	WHEN RV_CODFOL = '0333' THEN 'VERBA DE BAIXA DE PROVISAO:Baixa Adicional de 13o salário'
	WHEN RV_CODFOL = '0334' THEN 'VERBA DE BAIXA DE PROVISAO:Baixa Antecipação da 1a parcela do 13o salário'
	WHEN RV_CODFOL = '0335' THEN 'VERBA DE BAIXA DE PROVISAO:Baixa INSS do 13o salário'
	WHEN RV_CODFOL = '0336' THEN 'VERBA DE BAIXA DE PROVISAO:Baixa FGTS do 13o salário'

	WHEN RV_CODFOL = '0133' THEN 'VERBA DE CORRECAO: Correção provisão de férias.'
	WHEN RV_CODFOL = '0256' THEN 'VERBA DE CORRECAO: Correção adicional provisão de férias.'
	WHEN RV_CODFOL = '0257' THEN 'VERBA DE CORRECAO: Correção 1/3 provisão férias.'
	WHEN RV_CODFOL = '0134' THEN 'VERBA DE CORRECAO: Correção INSS provisão de férias.'
	WHEN RV_CODFOL = '0135' THEN 'VERBA DE CORRECAO: Correção FGTS provisão de férias.'
	WHEN RV_CODFOL = '0139' THEN 'VERBA DE CORRECAO: Correção provisão 13o salário.'
	WHEN RV_CODFOL = '0269' THEN 'VERBA DE CORRECAO: Correção adicional 13o salário.'
	WHEN RV_CODFOL = '0140' THEN 'VERBA DE CORRECAO: Correção INSS provisão de 13o salário.'
	WHEN RV_CODFOL = '0141' THEN 'VERBA DE CORRECAO: Correção FGTS correção de 13o salário.'

	WHEN RV_CODFOL = '0239' THEN 'VERBA DE BAIXA DE TRANSFERENCIA: Baixa provisão férias transferência.'
	WHEN RV_CODFOL = '0260' THEN 'VERBA DE BAIXA DE TRANSFERENCIA:  Baixa adicional provisão de férias transferência.'
	WHEN RV_CODFOL = '0261' THEN 'VERBA DE BAIXA DE TRANSFERENCIA:  Baixa 1/3 provisão de férias transferência.'
	WHEN RV_CODFOL = '0240' THEN 'VERBA DE BAIXA DE TRANSFERENCIA:  Baixa INSS provisão férias transferência.'
	WHEN RV_CODFOL = '0241' THEN 'VERBA DE BAIXA DE TRANSFERENCIA:  Baixa FGTS provisão de férias transferência.'
	WHEN RV_CODFOL = '0270' THEN 'VERBA DE BAIXA DE TRANSFERENCIA:  Baixa 13o salário transferidos.'
	WHEN RV_CODFOL = '0271' THEN 'VERBA DE BAIXA DE TRANSFERENCIA:  Baixa adicional provisão de 13o transferência.'
	WHEN RV_CODFOL = '0272' THEN 'VERBA DE BAIXA DE TRANSFERENCIA:  Baixa INSS provisão 13o transferência.'
	WHEN RV_CODFOL = '0273' THEN 'VERBA DE BAIXA DE TRANSFERENCIA:  Baixa FGTS provisão 13o transferência.'

	WHEN RV_CODFOL = '0262' THEN 'VERBA DE BAIXA DE RESCISAO: Baixa Provisão Férias Demitido'
	WHEN RV_CODFOL = '0263' THEN 'VERBA DE BAIXA DE RESCISAO:  Baixa Adicional Provisão de Férias Demitido'
	WHEN RV_CODFOL = '0264' THEN 'VERBA DE BAIXA DE RESCISAO:  Baixa 1/3 Provisão de Férias Demitido'
	WHEN RV_CODFOL = '0265' THEN 'VERBA DE BAIXA DE RESCISAO:  Baixa INSS Provisão Férias Demitido'
	WHEN RV_CODFOL = '0266' THEN 'VERBA DE BAIXA DE RESCISAO:  Baixa FGTS Provisão Férias Demitido'
	WHEN RV_CODFOL = '0274' THEN 'VERBA DE BAIXA DE RESCISAO:  Baixa 13o demitido.'
	WHEN RV_CODFOL = '0275' THEN 'VERBA DE BAIXA DE RESCISAO:  Baixa adicional provisão de 13o demitido.'
	WHEN RV_CODFOL = '0276' THEN 'VERBA DE BAIXA DE RESCISAO:  Baixa INSS provisão 13o demitido.'
	WHEN RV_CODFOL = '0277' THEN 'VERBA DE BAIXA DE RESCISAO:  Baixa FGTS provisão 13o demitido.'

	WHEN RV_CODFOL = '0416' THEN 'VERBA DE PROVISAO DE PIS: Provisão de Férias'
	WHEN RV_CODFOL = '0417' THEN 'VERBA DE PROVISAO DE PIS: Correção PIS Provisão de Ferias'
	WHEN RV_CODFOL = '0418' THEN 'VERBA DE PROVISAO DE PIS: Baixa PIS Provisão Férias'
	WHEN RV_CODFOL = '0419' THEN 'VERBA DE PROVISAO DE PIS: Baixa PIS Provisão Férias Transferidos'
	WHEN RV_CODFOL = '0420' THEN 'VERBA DE PROVISAO DE PIS: Baixa PIS Provisão Férias Rescisão'
	WHEN RV_CODFOL = '0421' THEN 'VERBA DE PROVISAO DE PIS: PIS Provisão 13o Salário'
	WHEN RV_CODFOL = '0422' THEN 'VERBA DE PROVISAO DE PIS: Correção PIS Provisão 13o Salário'
	WHEN RV_CODFOL = '0423' THEN 'VERBA DE PROVISAO DE PIS: Baixa PIS Provisão 13o Salário'
	WHEN RV_CODFOL = '0424' THEN 'VERBA DE PROVISAO DE PIS: Baixa PIS Provisão 13o Salário Transferido'
	WHEN RV_CODFOL = '0425' THEN 'VERBA DE PROVISAO DE PIS: Baixa PIS Provisão 13o Salário Rescisão'
	WHEN RV_CODFOL = '0426' THEN 'VERBA DE PROVISAO DE PIS: PIS Provisão 14o Salário'
	WHEN RV_CODFOL = '0427' THEN 'VERBA DE PROVISAO DE PIS: Correção PIS Provisão 14o Salário'
	WHEN RV_CODFOL = '0428' THEN 'VERBA DE PROVISAO DE PIS: Baixa PIS Provisão 14o Salário Transferido'
	WHEN RV_CODFOL = '0429' THEN 'VERBA DE PROVISAO DE PIS: Baixa PIS Provisão 14o Salário Rescisão'

	WHEN RV_CODFOL = '0142' THEN 'VERBA DE PROVISAO DE 14: Provisão de 14o salário.'
	WHEN RV_CODFOL = '0278' THEN 'VERBA DE PROVISAO DE 14: Adicional de provisão de 14o salário.'
	WHEN RV_CODFOL = '0143' THEN 'VERBA DE PROVISAO DE 14: INSS provisão de 14o salário.'
	WHEN RV_CODFOL = '0144' THEN 'VERBA DE PROVISAO DE 14: FGTS provisão de 14o salário.'

	WHEN RV_CODFOL = '0145' THEN 'VERBA DE CORRECAO DE 14: Correção provisão do 14o salário.'
	WHEN RV_CODFOL = '0279' THEN 'VERBA DE CORRECAO DE 14:  Correção adicional provisão 14o salário.'
	WHEN RV_CODFOL = '0146' THEN 'VERBA DE CORRECAO DE 14:  Correção INSS provisão 14o salário.'
	WHEN RV_CODFOL = '0147' THEN 'VERBA DE CORRECAO DE 14:  Correção FGTS provisão de 14o salário.'

	WHEN RV_CODFOL = '0280' THEN 'VERBA DE BAIXA DE TRANSF. 14: Baixa 14o salário transferência.'
	WHEN RV_CODFOL = '0281' THEN 'VERBA DE BAIXA DE TRANSF. 14: Baixa adicional provisão de14o transferência.'
	WHEN RV_CODFOL = '0282' THEN 'VERBA DE BAIXA DE TRANSF. 14: Baixa INSS provisão de 14o transferência.'
	WHEN RV_CODFOL = '0283' THEN 'VERBA DE BAIXA DE TRANSF. 14: Baixa FGTS provisão 14o transferência.'

	WHEN RV_CODFOL = '0284' THEN 'VERBA DE BAIXA DE RESC. 14: Baixa provisão 14o salário demitido.'
	WHEN RV_CODFOL = '0285' THEN 'VERBA DE BAIXA DE RESC. 14: Baixa adicional provisão de 14o demitido.'
	WHEN RV_CODFOL = '0286' THEN 'VERBA DE BAIXA DE RESC. 14: Baixa INSS provisão de 14o demitido.'
	WHEN RV_CODFOL = '0287' THEN 'VERBA DE BAIXA DE RESC. 14: Baixa FGTS provisão 14o demitido.'

	 ELSE ' ' END AS TIPO_DA_VERBA

 FROM SRV010 WHERE D_E_L_E_T_ <> '*'
 ORDER BY RV_COD






						
		SELECT RA_FILIAL, RT_MAT, RA_NOME FROM SRT010 SRT
		INNER JOIN SRA010 SRA ON RA_FILIAL = RT_FILIAL
			AND RA_MAT = RT_MAT AND SRT.D_E_L_E_T_ = SRA.D_E_L_E_T_		 		 
		 WHERE SRT.D_E_L_E_T_ <> '*' 
		      AND RT_DATACAL >= '20160401'
			--AND RA_CATFUNC <> 'M'
		
			

		---UPDATE SRT010 SET SRT010.D_E_L_E_T_ = '*', SRT010.R_E_C_D_E_L_ = SRT010.R_E_C_N_O_
		FROM SRT010 
		INNER JOIN SRA010 SRA ON RA_FILIAL = RT_FILIAL
			AND RA_MAT = RT_MAT AND SRT010.D_E_L_E_T_ = SRA.D_E_L_E_T_		 		 
		 WHERE SRT010.D_E_L_E_T_ <> '*' 
			AND RA_CATFUNC <> 'M'


