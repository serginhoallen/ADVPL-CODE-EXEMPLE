#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} WMSQ001
Query para ranqueamento de endereços WMS

@type function
@author Jean Rehermann
@since 26/12/2017
@version P12.1.17

@param cProduto - Produto (C)
@param cLocDest - Armazém Destino (C)
@param cEstDest - Estrutura Física Destino (C)
@param cLoteCtl - Lote do Produto (C)
@param cNumLote - Numero do Lote (C)
@param cWmsTpEn - Compatibilidade com outros tipos de Endereço (C)
@param lPriorSA - Prioriza Sequencia de Abastecimento (L)
@param lZonaPrd	- Prioriza Zona de Armazenagem (L)
@param cZonaPrd	- Zona de Armazenagem do Produto (C)
@param lRadioF  - Usa Radio Frequência (L)
@param cEstFis2 - Estrutura Física Destino2 (C)
@param cArmz2 	- Armazém Destino2 (C)

@return cAlias (tabela)
/*/

User Function WMSQ001(cProduto,cLocDest,cEstDest,cLoteCtl,cNumLote,cWmsTpEn,lPriorSA,lZonaPrd,cZonaPrd,lRadioF,cEstFis2,cArmz2)

Local cAliasSBE := "SBE"
Local aTamSX3   := {}
Local nTipoEst  := DLTipoEnd(cEstDest)

cZonaPrd := PadR(cZonaPrd,TamSX3("DCH_CODZON")[1])

If AllTrim( TCGetDB() ) == "ORACLE"
	cQuery := "SELECT "
Else
	cQuery := "SELECT TOP(1)"
Endif

//Se considera primeiro a zona de armazenagem do produto
If lPriorSA
	If lZonaPrd
		cQuery += " '00' ZON_ORDEM,"
	Else
		cQuery += " ZON.ZON_ORDEM,"
	EndIf
Else
cQuery += " ZON.ZON_ORDEM,"
EndIf

//Se foi informado o produto no endereço ele tem prioridade
cQuery += " CASE WHEN SBE.BE_CODPRO = '"+Space(TamSx3("BE_CODPRO")[1])+"' THEN 2 ELSE 1 END PRD_ORDEM,"

//Este campos são para compatibilidade com outros tipos de endereçamento
If cWmsTpEn == "1"
	cQuery += " 99 SLD_ORDEM,"
	cQuery += " 99 MOV_ORDEM,"
	cQuery += " 0 SLD_SALDO,"
	cQuery += " 0 MOV_SALDO,"
Else
	cQuery += " CASE WHEN SLD_ORDEM IS NOT NULL THEN SLD_ORDEM ELSE 99 END SLD_ORDEM,"
	If lRadioF
		cQuery += " CASE WHEN MOV_ENDERE IS NOT NULL THEN 1 ELSE 99 END MOV_ORDEM,"
	Else
		cQuery += " 99 MOV_ORDEM,"
	EndIf

	cQuery += " CASE WHEN SLD.SLD_SALDO IS NULL THEN 0 ELSE SLD.SLD_SALDO END SLD_SALDO,"

	If lRadioF
		cQuery += " CASE WHEN MOV.MOV_SALDO IS NULL THEN 0 ELSE MOV.MOV_SALDO END MOV_SALDO,"
	Else
		cQuery += " 0 MOV_SALDO,"
	EndIf
EndIf

//Carregando as informações de endereço compartilhado via percentual de ocupação
cQuery += " CASE WHEN DCP.DCP_CODPRO IS NULL THEN 0"
cQuery +=      " WHEN DCP.DCP_CODPRO = '"+cProduto+"' THEN 1"
cQuery +=      " WHEN DCP.DCP_CODPRO = '"+Space(TamSx3("DCP_CODPRO")[1])+"' THEN 2"
cQuery +=      " ELSE 3"
cQuery += " END DCP_PEROCP,"


//Pegando as informações do endereço
cQuery += " SBE.BE_LOCALIZ, SBE.BE_CODCFG, SBE.R_E_C_N_O_ RECNOSBE"
cQuery += " FROM "+RetSqlName("SBE")+" SBE"

//Verifica se já considera as zonas de armazenagem na query
If !lPriorSA .Or. (lPriorSA .And. !lZonaPrd)
	cQuery += " INNER JOIN ("

	//Se prioriza a sequencia, vai filtar direto, senão junta na query
	If !lPriorSA
		//Não utiliza do cadastro por que existe um PE que pode alterar, usa a variável
		cQuery += "SELECT '00' ZON_ORDEM, '"+cZonaPrd+"' ZON_CODZON"
		cQuery += "  FROM "+RetSqlName("SB5")
		cQuery += " WHERE B5_FILIAL = '"+xFilial("SB5")+"'"
		cQuery += "   AND B5_COD    = '"+cProduto+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		cQuery += " UNION ALL "
	EndIf

	cQuery += "SELECT DCH_ORDEM ZON_ORDEM, DCH_CODZON ZON_CODZON"
	cQuery += "  FROM "+RetSqlName("DCH")
	cQuery += " WHERE DCH_FILIAL = '"+xFilial("DCH")+"'"
	cQuery += "   AND DCH_CODPRO = '"+cProduto+"'"
	cQuery += "   AND DCH_CODZON <> '"+cZonaPrd+"'"
	cQuery += "   AND D_E_L_E_T_ = ' ') ZON"
	cQuery += " ON ZON.ZON_CODZON = SBE.BE_CODZON"
EndIf

//Carrega as informações se o endereço possui percentual de ocupação
cQuery += " LEFT JOIN "+RetSqlName("DCP")+" DCP"
cQuery +=   " ON DCP.DCP_FILIAL = '"+xFilial("DCP")+"'"
cQuery +=  " AND DCP.DCP_LOCAL  = SBE.BE_LOCAL"
cQuery +=  " AND DCP.DCP_ENDERE = SBE.BE_LOCALIZ"
cQuery +=  " AND DCP.DCP_ESTFIS = SBE.BE_ESTFIS"
cQuery +=  " AND DCP.D_E_L_E_T_ = ' ' "

//Carrega os saldos e movimentações pendentes para este produto para o endereço
If cWmsTpEn $ "2|3|4"
	//Carregando saldo do endereço para o produto e/ou lote
	cQuery += "  LEFT JOIN ("

	//Se compartilha endereço deve considerar o saldo do produto e de outros produtos

	If cWmsTpEn == "4"
		cQuery += "SELECT CASE SUM(SLD_ORDEM) WHEN 1 THEN 1 WHEN 4 THEN 2 ELSE 3 END SLD_ORDEM, SLD_LOCAL, SLD_ENDERE, SUM(SLD_SALDO) SLD_SALDO"
		cQuery += " FROM ("
	EndIf

	cQuery += "SELECT 1 SLD_ORDEM, BF_LOCAL SLD_LOCAL, BF_LOCALIZ SLD_ENDERE, SUM(BF_QUANT) SLD_SALDO"
	cQuery += "  FROM "+RetSqlName("SBF")
	cQuery += " WHERE BF_FILIAL  = '"+xFilial("SBF")+"'"
	cQuery += "   AND BF_PRODUTO = '"+cProduto+"'"

	// Tratamento para os dois armazéns e estruturas de pulmão
	If !Empty( cArmz2 ) .And. !Empty( cEstFis2 )
		cQuery += " AND ( ( BF_LOCAL = '"+cLocDest+"' AND BF_ESTFIS = '"+cEstDest+"' ) OR ( BF_LOCAL = '"+cArmz2+"' AND BF_ESTFIS = '"+cEstFis2+"' ) )"
	Else
		cQuery += " AND BF_LOCAL = '"+cLocDest+"' AND BF_ESTFIS = '"+cEstDest+"'"
	EndIf

	If (cWmsTpEn == "3" .And. nTipoEst != 2)
		cQuery += " AND BF_LOTECTL = '"+cLoteCtl+"'"
		cQuery += " AND BF_NUMLOTE = '"+cNumLote+"'"
	EndIf

	cQuery += "   AND BF_QUANT > 0"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY BF_LOCAL, BF_LOCALIZ"

	//Se compartilha endereço deve considerar o saldo de outros produtos
	If cWmsTpEn == "4"
		cQuery += " UNION ALL "
		cQuery += "SELECT 3 SLD_ORDEM, BF_LOCAL SLD_LOCAL, BF_LOCALIZ SLD_ENDERE, 0 SLD_SALDO"
		cQuery += "  FROM "+RetSqlName("SBF")+" SBF, "+RetSqlName("SBE")+" SBE"
		cQuery += " WHERE BF_FILIAL  = '"+xFilial("SBF")+"'"
		cQuery +=   " AND BF_LOCAL   = '"+cLocDest+"'"
		cQuery +=   " AND BF_PRODUTO <> '"+cProduto+"'"
		cQuery +=   " AND BF_ESTFIS  = '"+cEstDest+"'"
		cQuery +=   " AND BF_QUANT > 0"
		cQuery +=   " AND SBF.D_E_L_E_T_ = ' '"
		cQuery +=   " AND BE_FILIAL  = '"+xFilial("SBF")+"'"
		cQuery +=   " AND BF_LOCAL   = '"+cLocDest+"'"
		cQuery +=   " AND BE_ESTFIS  = '"+cEstDest+"'"
		cQuery +=   " AND BE_LOCALIZ  = BF_LOCALIZ"

		//Deve filtar os outros produtos somente da mesma zona de armazenagem do produto atual
		If lPriorSA .And. lZonaPrd
			cQuery += " AND BE_CODZON = '"+cZonaPrd+"'"
		Else
			cQuery += " AND BE_CODZON IN ("

			//Se prioriza a sequencia, vai filtar direto, senão junta na query
			If !lPriorSA

				//Não utiliza do cadastro por que existe um PE que pode alterar, usa a variável
				cQuery += "SELECT '"+cZonaPrd+"' ZON_CODZON"
				cQuery += "  FROM "+RetSqlName("SB5")
				cQuery += " WHERE B5_FILIAL = '"+xFilial("SB5")+"'"
				cQuery += "   AND B5_COD    = '"+cProduto+"'"
				cQuery += "   AND D_E_L_E_T_ = ' '"
				cQuery += " UNION ALL "

			EndIf

			cQuery += "SELECT DCH_CODZON ZON_CODZON"
			cQuery += "  FROM "+RetSqlName("DCH")
			cQuery += " WHERE DCH_FILIAL = '"+xFilial("DCH")+"'"
			cQuery += "   AND DCH_CODPRO = '"+cProduto+"'"
			cQuery += "   AND DCH_CODZON <> '"+cZonaPrd+"'"
			cQuery += "   AND D_E_L_E_T_ = ' ')"
		EndIf

		cQuery +=   " AND SBE.D_E_L_E_T_ = ' '"
		cQuery += " GROUP BY BF_LOCAL, BF_LOCALIZ"
		cQuery += ") COM "
		cQuery += " GROUP BY SLD_LOCAL, SLD_ENDERE"
	EndIf

	cQuery += ") SLD"
	cQuery += "    ON SLD.SLD_LOCAL  = SBE.BE_LOCAL"
	cQuery += "   AND SLD.SLD_ENDERE = SBE.BE_LOCALIZ"

	//Carregando movimentação para o endereço para o produto e/ou lote
	If lRadioF

		cQuery += "  LEFT JOIN ("
		cQuery += "SELECT DB_LOCAL MOV_LOCAL, DB_ENDDES MOV_ENDERE, SUM(DB_QUANT) MOV_SALDO"
		cQuery += "  FROM "+RetSqlName("SDB")+" SDB"
		cQuery += " WHERE SDB.DB_FILIAL  = '"+xFilial("SDB")+"'"
		cQuery += "   AND SDB.DB_LOCAL   = '"+cLocDest+"'"
		cQuery += "   AND SDB.DB_PRODUTO = '"+cProduto+"'"

		If (cWmsTpEn == "3" .And. nTipoEst != 2)
			cQuery += " AND SDB.DB_LOTECTL = '"+cLoteCtl+"'"
			cQuery += " AND SDB.DB_NUMLOTE = '"+cNumLote+"'"
		EndIf

		cQuery += "   AND SDB.DB_ESTDES  = '"+cEstDest+"'"
		cQuery += "   AND SDB.DB_TM     <= '500'"
		cQuery += "   AND SDB.DB_STATUS IN ('-','2','3','4')"
		cQuery += "   AND SDB.DB_ESTORNO = ' '"
		cQuery += "   AND SDB.DB_ATUEST  = 'N'"
		cQuery += "   AND SDB.D_E_L_E_T_ = ' '"
		cQuery += "   AND SDB.DB_ORDATIV = (SELECT MIN(DB_ORDATIV)" +;
					" FROM "+RetSqlName("SDB")+" SDBM" +;
					" WHERE SDBM.DB_FILIAL  = SDB.DB_FILIAL" +;
					" AND SDBM.DB_PRODUTO = SDB.DB_PRODUTO" +;
					" AND SDBM.DB_DOC     = SDB.DB_DOC" +;
					" AND SDBM.DB_SERIE   = SDB.DB_SERIE" +;
					" AND SDBM.DB_CLIFOR  = SDB.DB_CLIFOR" +;
					" AND SDBM.DB_LOJA    = SDB.DB_LOJA" +;
					" AND SDBM.DB_SERVIC  = SDB.DB_SERVIC" +;
					" AND SDBM.DB_TAREFA  = SDB.DB_TAREFA" +;
					" AND SDBM.DB_IDMOVTO = SDB.DB_IDMOVTO" +;
					" AND SDBM.DB_ESTORNO = ' '" +;
					" AND SDBM.DB_ATUEST  = 'N'" +;
					" AND SDBM.DB_STATUS IN ('4','3','2','-')" +;
					" AND SDBM.D_E_L_E_T_ = ' ' )"

		cQuery += " GROUP BY SDB.DB_LOCAL, SDB.DB_ENDDES) MOV"
		cQuery += "    ON MOV.MOV_LOCAL  = SBE.BE_LOCAL"
		cQuery += "   AND MOV.MOV_ENDERE = SBE.BE_LOCALIZ"

	EndIf

 EndIf

//Filtros em cima da SBE - Endereços
cQuery += " WHERE SBE.BE_FILIAL = '"+xFilial("SBE")+"'"
cQuery +=  " AND (SBE.BE_CODPRO = ' ' OR SBE.BE_CODPRO = '"+cProduto+"')"

// Tratamento para os dois armazéns e estruturas de pulmão
If !Empty( cArmz2 ) .And. !Empty( cEstFis2 )
	cQuery +=  " AND ( ( SBE.BE_ESTFIS = '"+cEstDest+"' AND SBE.BE_LOCAL = '"+cLocDest+"' ) OR "
	cQuery +=  "( SBE.BE_ESTFIS = '"+cEstFis2+"' AND SBE.BE_LOCAL = '"+cArmz2+"' ) )"
Else
	cQuery +=  " AND SBE.BE_ESTFIS = '"+cEstDest+"' AND SBE.BE_LOCAL = '"+cLocDest+"'"
EndIf
cQuery +=  " AND SBE.BE_STATUS <> '3'"
cQuery +=  " AND SBE.D_E_L_E_T_ = ' '"

//Endereços do Arm. 40 que não podem ser usados pela rotina
cQuery +=  " AND SBE.BE_LOCALIZ <> 'ENTRADAEXPED' AND SBE.BE_LOCALIZ <> 'SEPARACAO' "
cQuery +=  " AND SBE.BE_LOCALIZ <> 'BOX EXPEDICAO' AND SBE.BE_LOCALIZ <> 'PULMAOEXPED' "
cQuery +=  " AND SBE.BE_LOCALIZ <> 'SAIDAEXPED' AND SBE.BE_LOCALIZ <> 'DOCAEXPEDICAO' "
cQuery +=  " AND SBE.BE_LOCALIZ <> 'DOCAEXPED' AND SBE.BE_LOCALIZ <> ' ' "

//Se prioriza a sequencia e está usando a zona do produto, filtra direto
If lPriorSA .And. lZonaPrd
	cQuery +=   " AND SBE.BE_CODZON = '"+cZonaPrd+"'"
EndIf

//Se somente endereça em endereços vazios, não considera endereços saldo ou movimentação
If cWmsTpEn == "1"

	//Desconsiderando endereços que possuem saldo
	cQuery += " AND NOT EXISTS ("
	cQuery += " SELECT 1 FROM "+RetSqlName('SBF')+" SBF"
	cQuery +=  " WHERE BF_FILIAL  = '"+xFilial('SBF')+"'"
	cQuery +=    " AND BF_LOCAL   = BE_LOCAL"
	cQuery +=    " AND BF_LOCALIZ = BE_LOCALIZ"
	cQuery +=    " AND BF_ESTFIS  = BE_ESTFIS"
	cQuery +=    " AND BF_QUANT   > 0"
	cQuery +=    " AND SBF.D_E_L_E_T_  = ' ')"

	//Desconsiderando movimentação para o endereço
	If lRadioF
		cQuery += " AND NOT EXISTS ("
		cQuery += " SELECT 2 FROM "+RetSqlName('SDB')+" SDB"
		cQuery +=  " WHERE DB_FILIAL  = '"+xFilial('SDB')+"'"
		cQuery +=    " AND DB_LOCAL   = BE_LOCAL"
		cQuery +=    " AND DB_ENDDES  = BE_LOCALIZ"
		cQuery +=    " AND DB_ESTDES  = BE_ESTFIS"
		cQuery +=    " AND DB_ESTORNO = ' '"
		cQuery +=    " AND DB_ATUEST  = 'N'"
		cQuery +=    " AND DB_STATUS IN ('-','2','3','4')"
		cQuery +=    " AND DB_TM <= '500'"
		cQuery +=    " AND SDB.D_E_L_E_T_  = ' ')"
	EndIf

EndIf

If AllTrim( TCGetDB() ) == "ORACLE"
	cQuery += " AND ROWNUM = 1 "
Endif

//Gerando a ordenação dos endereços
cQuery += " ORDER BY ZON_ORDEM, PRD_ORDEM, SLD_ORDEM, MOV_ORDEM, BE_LOCALIZ"

cAliasSBE := GetNextAlias()
DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSBE,.F.,.T.)
aTamSX3:=TamSx3('BF_QUANT');

//-- Ajustando o tamanho dos campos da query
TcSetField(cAliasSBE,'PRD_ORDEM','N',5,0)
TcSetField(cAliasSBE,'SLD_ORDEM','N',5,0)
TcSetField(cAliasSBE,'MOV_ORDEM','N',5,0)
TcSetField(cAliasSBE,'DCP_PEROCP','N',5,0)
TcSetField(cAliasSBE,'SLD_SALDO','N',aTamSX3[1],aTamSX3[2])
TcSetField(cAliasSBE,'MOV_SALDO','N',aTamSX3[1],aTamSX3[2])

Return cAliasSBE