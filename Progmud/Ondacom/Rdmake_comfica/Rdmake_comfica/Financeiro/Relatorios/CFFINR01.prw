//Bibliotecas
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} CFFATR02
Função Relatório de faturamento x Pedidos Ondacom
@author Henrique Martins - HDThink Consultoria
@since 01/06/2024
@version 1.0
    @example
    u_CFFATR02()
/*/

User Function CFFINR01()

	FWMsgRun(, {|| CFINR01A() },"Aguarde","Extraindo Relatório...")

Return

Static Function CFINR01A()
	Local aArea        := GetArea()
	Local cQuery        := ""
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'CFFINR01.xml'
	Local cNomeEmp    := ""
	Local cSheet      := "Prestação de Contas - Viagens"
	Local nVlrTotal   := 0
	Local nVlrPrest   := 0
	Private cPerg	  := "CFFINR01"

	//dbSelectArea("SX1")

	IF (pergunte(cPerg,.T.))

		cNomeEmp  := "Solicitações ONDACOM"

		//Pegando os dados

cQuery := " SELECT  "  + STR_PULA
cQuery += " FLF_FILIAL AS FILIAL, "  + STR_PULA
cQuery += " 'VIAGEM' AS TIPO, "  + STR_PULA
cQuery += " FL5_DESORI AS ORIGEM, "  + STR_PULA
cQuery += " FL5_DESDES AS DESTINO, "  + STR_PULA
cQuery += " FLF_VIAGEM AS VIAGEM, "  + STR_PULA
cQuery += " FLF_EMISSA AS DTEMISSA, "  + STR_PULA
cQuery += " CASE "  + STR_PULA
cQuery += " WHEN FW3_XFORPG = '2' THEN 'DINHEIRO' "  + STR_PULA
cQuery += " WHEN FW3_XFORPG = '1' THEN 'CARTÃO' "  + STR_PULA
cQuery += " ELSE ' ' END AS TIPOADV, "  + STR_PULA
cQuery += " FLF_PARTIC AS PARTIC, "  + STR_PULA
cQuery += " (SELECT RD0_NOME FROM RD0010 RD0A WHERE RD0A.RD0_CODIGO = FLF.FLF_PARTIC AND RD0A.D_E_L_E_T_ <> '*') NOMEPART, "  + STR_PULA
cQuery += " FLD_VALOR AS VALOR, "  + STR_PULA
cQuery += " FLF_CC AS CC, "  + STR_PULA
cQuery += " FLF_ITECTA AS ITMCTA, "  + STR_PULA
cQuery += " FLJ_PARTIC AS APROV_VI, "  + STR_PULA
cQuery += " FLJ_NOME AS NOME_APRVI, "  + STR_PULA
cQuery += " FLN_APROV AS APROVPRES, "  + STR_PULA
cQuery += " FLN_DTAPRO AS DTAPROV, "  + STR_PULA
cQuery += " CASE "  + STR_PULA
cQuery += " WHEN FLD_STATUS = '0' THEN 'RECUSADO' "  + STR_PULA
cQuery += " WHEN FLD_STATUS = '1' AND FL5_STATUS <> '5' THEN 'SOLICITADO' "  + STR_PULA
cQuery += " WHEN FLD_STATUS = '2' AND FL5_STATUS <> '5' THEN 'AGUARDANDO APROVACAO PRESTACAO' "  + STR_PULA
cQuery += " WHEN FLD_STATUS = '2' THEN 'AGUARDANDO APROVACAO' "  + STR_PULA
cQuery += " WHEN FLD_STATUS = '3' THEN 'AGUARDANDO PAGAMENTO' "  + STR_PULA
cQuery += " WHEN FLD_STATUS = '4' THEN 'FINALIZADO' "  + STR_PULA
cQuery += " WHEN FL5_STATUS = '5' AND FLD_STATUS = '1' THEN 'AGUARDANDO APROVACAO VIAGEM' "  + STR_PULA
cQuery += " END AS STATUS, "  + STR_PULA
cQuery += " FLD_DTPREV AS DTPREV, "  + STR_PULA
cQuery += " FLF_TDESP1 AS VLR_PREST, "  + STR_PULA
cQuery += " FLF_DTFECH AS DT_PREST, "  + STR_PULA
cQuery += " CASE "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '1' THEN 'EM ABERTO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '2' THEN 'AGUARDANDO APROVACAO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '3' THEN 'AGUARDANDO PAGAMENTO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '4' THEN 'AGUARDANDO APROVACAO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '5' THEN 'REPROVADA' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '6' THEN 'APROVADA' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '7' THEN 'EM ANALISE FINANCEIRO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '8' THEN 'FINALIZADO' "  + STR_PULA
cQuery += " END AS STATUS_PREST "  + STR_PULA
cQuery += " FROM "+ RetSqlName("FLF") +" FLF " + STR_PULA
cQuery += " LEFT JOIN "+ RetSqlName("FW3") +" FW3 "  + STR_PULA
cQuery += " 				   ON FW3_FILIAL = FLF_FILIAL  "  + STR_PULA
cQuery += " 				   AND FLF_VIAGEM = FW3_SOLICI  "  + STR_PULA
cQuery += " 				   AND FW3.D_E_L_E_T_ <> '*' "  + STR_PULA
cQuery += " LEFT JOIN "+ RetSqlName("FLD") +" FLD "  + STR_PULA
cQuery += " 					ON FLD_FILIAL = FLF_FILIAL  "  + STR_PULA
cQuery += " 					AND FLD_VIAGEM = FLF_VIAGEM "  + STR_PULA
cQuery += " 					AND FLD.D_E_L_E_T_ <> '*' "  + STR_PULA
cQuery += " LEFT JOIN "+ RetSqlName("FL5") +" FL5 "  + STR_PULA
cQuery += " 					ON FL5_FILIAL = FLF_FILIAL "  + STR_PULA
cQuery += " 					AND FL5_VIAGEM = FLF_VIAGEM "  + STR_PULA
cQuery += " 					AND FL5.D_E_L_E_T_ <> '*' "  + STR_PULA
cQuery += " LEFT JOIN "+ RetSqlName("FLJ") +" FLJ "  + STR_PULA
cQuery += " 					ON FLJ_FILIAL = FLF_FILIAL "  + STR_PULA
cQuery += " 					AND FLJ_VIAGEM = FLF_VIAGEM "  + STR_PULA
cQuery += " 					AND FLJ.D_E_L_E_T_ <> '*' "  + STR_PULA
cQuery += " LEFT JOIN "+ RetSqlName("FLN") +" FLN "  + STR_PULA
cQuery += " 					ON FLN_FILIAL = FLF_FILIAL "  + STR_PULA
cQuery += " 					AND FLN_TIPO = '1' "  + STR_PULA
cQuery += " 					AND FLN_PRESTA = FLF_PRESTA "  + STR_PULA
cQuery += " 					AND FLN.D_E_L_E_T_ <> '*' "  + STR_PULA
cQuery += " WHERE FLF_TIPO = '1' "  + STR_PULA 
cQuery += " AND FLF.D_E_L_E_T_ <> '*' "  + STR_PULA
cQuery += " AND FLF.FLF_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
cQuery += " AND FLF.FLF_EMISSA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA

cQuery += " UNION ALL  "  + STR_PULA

cQuery += " SELECT "  + STR_PULA
cQuery += " FLF_FILIAL AS FILIAL, "  + STR_PULA
cQuery += " 'AVULSA' AS TIPO, "  + STR_PULA
cQuery += " '' AS ORIGEM, "  + STR_PULA
cQuery += " '' AS DESTINO, "  + STR_PULA
cQuery += " FLF_VIAGEM AS VIAGEM, "  + STR_PULA
cQuery += " FLF_EMISSA AS DTEMISSA, "  + STR_PULA
cQuery += " ' ' AS TIPOADV, "  + STR_PULA
cQuery += " FLF_PARTIC AS PARTIC, "  + STR_PULA
cQuery += " (SELECT RD0_NOME FROM RD0010 RD0A WHERE RD0A.RD0_CODIGO = FLF.FLF_PARTIC AND RD0A.D_E_L_E_T_ <> '*') NOMEPART, "  + STR_PULA
cQuery += " FLF_TDESP1 AS VALOR, "  + STR_PULA
cQuery += " FLF_CC AS CC, "  + STR_PULA
cQuery += " FLF_ITECTA AS ITMCTA, "  + STR_PULA
cQuery += " '' AS APROV_VI, "  + STR_PULA
cQuery += " (SELECT RD0_NOME FROM RD0010 RD0B WHERE RD0B.RD0_CODIGO = FLN.FLN_APROV AND RD0B.D_E_L_E_T_ <> '*') AS NOME_APRVI, "  + STR_PULA
cQuery += " FLN_APROV AS APROVPRES, "  + STR_PULA
cQuery += " FLN_DTAPRO AS DTAPROV, "  + STR_PULA
cQuery += " ' ' AS STATUS, "  + STR_PULA
cQuery += " FLF_DTFIM AS DTPREV, "  + STR_PULA
cQuery += " FLF_TDESP1 AS VLR_PREST, "  + STR_PULA
cQuery += " FLF_DTFECH AS DT_PREST, "  + STR_PULA
cQuery += " CASE "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '1' THEN 'EM ABERTO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '2' THEN 'AGUARDANDO APROVACAO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '3' THEN 'AGUARDANDO PAGAMENTO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '4' THEN 'AGUARDANDO APROVACAO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '5' THEN 'REPROVADA' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '6' THEN 'APROVADA' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '7' THEN 'EM ANALISE FINANCEIRO' "  + STR_PULA
cQuery += " WHEN FLF_STATUS = '8' THEN 'FINALIZADO' "  + STR_PULA
cQuery += " END AS STATUS_PREST "  + STR_PULA
cQuery += " FROM "+ RetSqlName("FLF") +" FLF " + STR_PULA
cQuery += " LEFT JOIN "+ RetSqlName("FLN") +" FLN "  + STR_PULA
cQuery += " 					ON FLN_FILIAL = FLF_FILIAL
cQuery += " 					AND FLN_TIPO = '2'
cQuery += " 					AND FLN_PRESTA = FLF_PRESTA
cQuery += " 					AND FLN.D_E_L_E_T_ <> '*'
cQuery += " WHERE FLF_TIPO = '2' 
cQuery += " AND FLF.D_E_L_E_T_ <> '*'
cQuery += " AND FLF.FLF_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
cQuery += " AND FLF.FLF_EMISSA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA


		TCQuery cQuery New Alias "QRYFLF"

//Criando o objeto que irá gerar o conteúdo do Excel
		oFWMsExcel := FWMSExcel():New()

//Aba 01 - Produtos
		oFWMsExcel:AddworkSheet(cSheet)
//Criando a Tabela
//Numero"," Cod. Produto"," Produto"," Quantidade"," Cod. Operação", " Operação", " Departamento", "Centro de Custo";

		oFWMsExcel:AddTable(cSheet,cNomeEmp)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Filial",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Tipo",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Origem",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Destino",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Numero",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Data Pedido",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Tipo Adiantamento",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Cod. Solicitante",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Solicitante",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Valor Adiantamento",3,3)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Centro de Custo",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Item Contabil",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Cod. Aprovador",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Aprovador",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Data da Aprovação",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Status Aprovação",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Data Prevista Pgto",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Valor Prestação de Contas",3,3)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Data Prestação de Contas",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Status Prestação de Contas",1)

//Criando as Linhas... Enquanto não for fim da query
		While !(QRYFLF->(EoF()))
			oFWMsExcel:AddRow(cSheet,cNomeEmp,{;
				QRYFLF->FILIAL,;
				QRYFLF->TIPO,;
				QRYFLF->ORIGEM,;
				QRYFLF->DESTINO,;
				QRYFLF->VIAGEM,;
				STOD(QRYFLF->DTEMISSA),;
				QRYFLF->TIPOADV,;
				QRYFLF->PARTIC,;
				QRYFLF->NOMEPART,;
				QRYFLF->VALOR,;
				QRYFLF->CC,;
				QRYFLF->ITMCTA,;
				IIF(EMPTY(QRYFLF->APROV_VI),QRYFLF->APROVPRES,QRYFLF->APROV_VI),;
				QRYFLF->NOME_APRVI,;
				STOD(QRYFLF->DTAPROV),;
				QRYFLF->STATUS,;
				STOD(QRYFLF->DTPREV),;
				QRYFLF->VLR_PREST,;
				STOD(QRYFLF->DT_PREST),;
				QRYFLF->STATUS_PREST;
				})

			nVlrTotal += QRYFLF->VALOR
			nVlrPrest += QRYFLF->VLR_PREST

			//Pulando Registro
			QRYFLF->(DbSkip())
		EndDo

		oFWMsExcel:AddRow(cSheet,cNomeEmp,{;
			'Total: ',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			nVlrTotal,;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			nVlrPrest,;
			'',;
			'';
			})

//Ativando o arquivo e gerando o xml
		oFWMsExcel:Activate()
		oFWMsExcel:GetXMLFile(cArquivo)

//Abrindo o excel e abrindo o arquivo xml
		oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
		oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
		oExcel:SetVisible(.T.)                 //Visualiza a planilha
		oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas

		QRYFLF->(DbCloseArea())

	EndIf

	RestArea(aArea)

Return
