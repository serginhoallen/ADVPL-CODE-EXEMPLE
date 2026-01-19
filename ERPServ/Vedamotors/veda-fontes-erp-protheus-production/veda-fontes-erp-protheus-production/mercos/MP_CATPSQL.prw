#INCLUDE "rwmake.ch"

/*/
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
�������������������������������������������������������������������������ͻ��
���Programa  �NOVO4     � Autor � Lucas Pereira      � Data �  18/09/20   ���
�������������������������������������������������������������������������͹��
���Descricao � ponto de entrada MERCOS filtro consulta sql Produtos       ���
���          �                                                            ���
�������������������������������������������������������������������������͹��
���Uso       � AP6 IDE                                                    ���
�������������������������������������������������������������������������ͼ��
�����������������������������������������������������������������������������
�����������������������������������������������������������������������������
/*/


User Function MP_CATPSQL
	LOCAL aCtaMps := PARAMIXB[1]
	local cFilMp  := PARAMIXB[2]	// FILIAL DA CONTA MEUS PEDIDOS
	local cCtaMp  := PARAMIXB[3]	// CODIGO DA CONTA MEUS PEDIDOS
	local nz      := PARAMIXB[4]	// POSICAO DO ARRAY ACONTAS
	local cEmp    := cEmpAnt
	local aSegs   := {}

	// Executa somente para Sportech
	IF cEmp == "02"
	
		BEGINSQL alias "TMP"
			SELECT 
				ZCU_COD,
				ZCU_DESC,
				ZCU_CODPAI,
				D_E_L_E_T_  AS del,
				R_E_C_N_O_ AS REC
			FROM %table:ZCU%
			WHERE D_E_L_E_T_ + ZCU_XMPTRA <> '* 'AND
				ZCU_FILIAL = %exp:cFilMp% AND 
				(ZCU_XMPTRA <> 'I' OR
					NOT EXISTS(SELECT * FROM %TABLE:MP1% MP1 WHERE 
								MP1.MP1_FILIAL = %EXP:cFilMp% AND
								MP1.MP1_CTAMP = %EXP:cCtaMp%  AND
								MP1.MP1_IDPROT = ZCU_COD AND 
								MP1.MP1_TPREG = 'CATEGORIA' AND 
								MP1.D_E_L_E_T_ <> '*'))		
			ORDER BY R_E_C_N_O_	
			%exp:cPaginac%
		ENDSQL

		while TMP->(!eof())
			aadd(aSegs,{  	TMP->ZCU_COD ,;
							substr(alltrim(TMP->ZCU_DESC),1,50),;
							TMP->ZCU_CODPAI,;
							iif(!empty(TMP->del),"true","false") ,;
							TMP->REC })
			TMP->(DBSKIP())
		ENDDO
		TMP->(DBCLOSEAREA())

	ELSE

		BEGINSQL alias "TMP"
			SELECT 
				ACU_COD,
				ACU_DESC,
				ACU_CODPAI,
				D_E_L_E_T_  AS del,
				R_E_C_N_O_ AS REC
			FROM %table:ACU%
			WHERE D_E_L_E_T_ + ACU_XMPTRA <> '* 'AND
				 ACU_FILIAL = %exp:cFilMp% AND 
				(ACU_XMPTRA <> 'I' OR
					NOT EXISTS(SELECT * FROM %TABLE:MP1% MP1 WHERE 
								MP1.MP1_FILIAL = %EXP:cFilMp% AND
								MP1.MP1_CTAMP = %EXP:cCtaMp%  AND
								MP1.MP1_IDPROT = ACU_COD AND 
								MP1.MP1_TPREG = 'CATEGORIA' AND 
								MP1.D_E_L_E_T_ <> '*'))		
			ORDER BY R_E_C_N_O_	
			%exp:cPaginac%
		ENDSQL

		while TMP->(!eof())
			aadd(aSegs,{  	TMP->ACU_COD ,;
							substr(alltrim(TMP->ACU_DESC),1,50),;
							TMP->ACU_CODPAI,;
							iif(!empty(TMP->del),"true","false") ,;
							TMP->REC })
			TMP->(DBSKIP())
		ENDDO
		TMP->(DBCLOSEAREA())

	ENDIF

Return(aSegs)
