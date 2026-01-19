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
	
User Function CFFATR02()

	FWMsgRun(, {|| CFATR02A() },"Aguarde","Extraindo Relatório...")

Return

Static Function CFATR02A()
	Local aArea        := GetArea()
	Local cQuery        := ""
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'CFFATR02.xml'
	Local cNomeEmp    := ""
	Local cSheet      := "Faturamento"
	Local nVlrTotal   := 0
	Private cPerg	  := "CFFATR02"

	//dbSelectArea("SX1")

	IF (pergunte(cPerg,.T.))

		//Pegando os dados

		cQuery := " SELECT D2_EMISSAO AS EMISSAO, " + STR_PULA
		cQuery += " F2_NFELETR AS NOTAFISCAL, " + STR_PULA
		cQuery += " F2_DOC AS NOTARPS, " + STR_PULA
		cQuery += " F2_SERIE AS SERIE, " + STR_PULA
		cQuery += " F2_EMINFE AS DTNFE, " + STR_PULA
		cQuery += " F2_HORNFE AS HORANFE, " + STR_PULA
		cQuery += " F2_CODNFE AS CODNFE, " + STR_PULA
		cQuery += " D2_CODISS AS COD_ISS,  " + STR_PULA
		cQuery += " D2_PEDIDO AS PEDIDO, " + STR_PULA
		cQuery += " D2_VALBRUT AS VALORNF, " + STR_PULA
		cQuery += " D2_ALIQISS AS ALIQISS,  " + STR_PULA
		cQuery += " D2_VALISS AS VALISS,  " + STR_PULA
		cQuery += " D2_ALIQINS AS ALIQINS,  " + STR_PULA
		cQuery += " D2_VALINS AS VALINS,  " + STR_PULA
		cQuery += " D2_ALQIRRF AS ALQIRRF,  " + STR_PULA
		cQuery += " D2_VALIRRF AS VALIRRF,  " + STR_PULA
		cQuery += " D2_ALQCSL AS ALQCSLL,  " + STR_PULA
		cQuery += " D2_VALCSL AS VALCSLL,  " + STR_PULA
		cQuery += " D2_ALQCOF AS ALQCOF,  " + STR_PULA
		cQuery += " D2_VALCOF AS VALCOF,  " + STR_PULA
		cQuery += " D2_VALPIS AS VALPIS,  " + STR_PULA
		cQuery += " D2_ALQPIS AS ALQPIS,  " + STR_PULA
		cQuery += " D2_CCUSTO AS CCUSTO,  " + STR_PULA
		cQuery += " D2_ITEMCC AS ITEMCTB,  " + STR_PULA
		cQuery += " A1_COD AS COD_CLI,  " + STR_PULA
		cQuery += " A1_LOJA AS LOJA_CLI, " + STR_PULA
		cQuery += " A1_NOME AS NOME_CLI,  " + STR_PULA
		cQuery += " A1_CGC AS CGC_CLI,  " + STR_PULA
		cQuery += " C5_DESCMUN AS DESC_MUNIC,  " + STR_PULA
		cQuery += " C5_ESTPRES AS EST_MUNIC,  " + STR_PULA
		cQuery += " C5_DATA1 AS VENCIMENTO, " + STR_PULA
		cQuery += " C5_XCONTRA AS CONTRATO,  " + STR_PULA
		cQuery += " C5_XPDVINT AS PEDIDO_PORTAL " + STR_PULA
		cQuery += " FROM "+ RetSqlName("SD2") +" SD2 " + STR_PULA
		cQuery += "LEFT JOIN "+ RetSqlName("SF2") +" SF2 "  + STR_PULA
		cQuery += " 	ON F2_FILIAL = D2_FILIAL " + STR_PULA
		cQuery += " 	AND F2_DOC = D2_DOC  " + STR_PULA
		cQuery += " 	AND F2_SERIE = D2_SERIE  " + STR_PULA
		cQuery += " 	AND D2_CLIENTE = F2_CLIENTE  " + STR_PULA
		cQuery += " 	AND D2_LOJA = F2_LOJA  " + STR_PULA
		cQuery += " 	AND SF2.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += "LEFT JOIN "+ RetSqlName("SC5") +" SC5 "  + STR_PULA
		cQuery += " 	ON C5_FILIAL = D2_FILIAL " + STR_PULA
		cQuery += " 	AND C5_NUM = D2_PEDIDO  " + STR_PULA
		cQuery += " 	AND SC5.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += "LEFT JOIN "+ RetSqlName("SA1") +" SA1 "  + STR_PULA
		cQuery += " 	ON A1_COD = D2_CLIENTE " + STR_PULA
		cQuery += " 	AND A1_LOJA = D2_LOJA  " + STR_PULA
		cQuery += " 	AND SA1.D_E_L_E_T_ <> '*'  " + STR_PULA
		cQuery += "WHERE D2_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
		cQuery += "AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA
		cQuery += "AND SD2.D2_SERIE BETWEEN '"+MV_PAR05+"' AND '"+MV_PAR06+"'  " + STR_PULA
		cQuery += "AND SD2.D_E_L_E_T_ <> '*' " + STR_PULA

		TCQuery cQuery New Alias "QRYSD2"

			cNomeEmp := "Faturamento ONDACOM"

		//Criando o objeto que irá gerar o conteúdo do Excel
		oFWMsExcel := FWMSExcel():New()

		//Aba 01 - Produtos
		oFWMsExcel:AddworkSheet(cSheet)
		//Criando a Tabela
		//Numero"," Cod. Produto"," Produto"," Quantidade"," Cod. Operação", " Operação", " Departamento", "Centro de Custo";

		oFWMsExcel:AddTable(cSheet,cNomeEmp)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Emissao",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Data Nfe",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Hora Nfe",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Cod Nfe",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Nota Fiscal",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"RPS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Serie",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Cod ISS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Aliq ISS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Val ISS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Aliq INSS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Val INSS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Aliq IRRF",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Val IRRF",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Aliq PIS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Val PIS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Aliq COFINS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Val COFINS",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Aliq CSLL",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Val CSLL",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Pedido",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Vlr Total",3,3)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Cod Cliente",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Loja",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Cliente",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"CGC",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Municipio",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Estado",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Vencimento",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Centro de Custo",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Item Contábil",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Contrato",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Pedido Portal",1)

		//Criando as Linhas... Enquanto não for fim da query
		While !(QRYSD2->(EoF()))
			oFWMsExcel:AddRow(cSheet,cNomeEmp,{;
				STOD(QRYSD2->EMISSAO),;
				STOD(QRYSD2->DTNFE),;
				QRYSD2->HORANFE,;
				QRYSD2->CODNFE,;
				QRYSD2->NOTAFISCAL,;
				QRYSD2->NOTARPS,;
				QRYSD2->SERIE,;
				QRYSD2->COD_ISS,;
				QRYSD2->ALIQISS,;
				QRYSD2->VALISS,;
				QRYSD2->ALIQINS,;
				QRYSD2->VALINS,;
				QRYSD2->ALQIRRF,;
				QRYSD2->VALIRRF,;
				QRYSD2->ALQPIS,;
				QRYSD2->VALPIS,;
				QRYSD2->ALQCOF,;
				QRYSD2->VALCOF,;
				QRYSD2->ALQCSLL,;
				QRYSD2->VALCSLL,;
				QRYSD2->PEDIDO,;
				QRYSD2->VALORNF,;
				QRYSD2->COD_CLI,;
				QRYSD2->LOJA_CLI,;
				QRYSD2->NOME_CLI,;
				Alltrim(Transform(QRYSD2->CGC_CLI, "@R 99.999.999/9999-99")),;
				QRYSD2->DESC_MUNIC,;
				QRYSD2->EST_MUNIC,;
				QRYSD2->VENCIMENTO,;
				QRYSD2->CCUSTO,;
				QRYSD2->ITEMCTB,;
				QRYSD2->CONTRATO,;
				QRYSD2->PEDIDO_PORTAL;
				})

			nVlrTotal += QRYSD2->VALORNF

			//Pulando Registro
			QRYSD2->(DbSkip())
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
			'',;
			'',;
			'',;
			'',;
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
			'',;
			'',;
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

		QRYSD2->(DbCloseArea())

	EndIf

	RestArea(aArea)

Return
