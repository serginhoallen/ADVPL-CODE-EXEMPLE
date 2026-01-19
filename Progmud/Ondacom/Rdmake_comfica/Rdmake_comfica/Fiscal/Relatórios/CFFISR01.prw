//Bibliotecas
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} CFFATR01
Função que cria Relatorio Faturamento
@author Henrique Martins - HDThink Consultoria
@since 26/04/2024
@version 1.0
    @example
    u_CFFATR01()
/*/

User Function CFFISR01()

	FWMsgRun(, {|| CFFIS01A() },"Aguarde","Extraindo Relatório...")

Return

Static Function CFFIS01A()
	Local aArea      := GetArea()
	Local cQuery     := ""
	Local oFWMsExcel
	Local oExcel
	Local cSheet    := "Fiscal"
	Local cArquivo  := GetTempPath()+'CFFISR01.xml'
    Local nVlrTotal := 0
    Local nVlrBaseP := 0
    Local nVlrPis   := 0
    Local nVlrCof   := 0
    Local nVlrBaseC := 0
	Private cPerg	  := "CFFISR01"
    

	//dbSelectArea("SX1")

	IF (pergunte(cPerg,.T.))

		//Pegando os dados

		cQuery := " SELECT FT_FILIAL,                                   " + STR_PULA
		cQuery += " FT_TIPOMOV AS TPMOV,                                " + STR_PULA
		cQuery += " FT_ESPECIE,                                         " + STR_PULA
		cQuery += " FT_NFELETR,                                         " + STR_PULA
		cQuery += " FT_EMISSAO,                                         " + STR_PULA
		cQuery += " FT_ENTRADA,                                         " + STR_PULA
		cQuery += " FT_ITEM,                                            " + STR_PULA
		cQuery += " FT_PRODUTO,                                         " + STR_PULA
		cQuery += " B1_DESC,                                            " + STR_PULA
		cQuery += " FT_CLIEFOR,                                         " + STR_PULA
		cQuery += " FT_LOJA,                                            " + STR_PULA
		cQuery += " A1_NOME AS NOME,                                    " + STR_PULA
		cQuery += " FT_TES,                                             " + STR_PULA
		cQuery += " FT_CLASFIS,                                         " + STR_PULA
		cQuery += " FT_CFOP,                                            " + STR_PULA
		cQuery += " FT_CODBCC,                                          " + STR_PULA
		cQuery += " FT_VALCONT,                                         " + STR_PULA
		cQuery += " FT_CSTPIS,                                          " + STR_PULA
		cQuery += " FT_BASEPIS,                                         " + STR_PULA
		cQuery += " FT_ALIQPIS,                                         " + STR_PULA
		cQuery += " FT_VALPIS,                                          " + STR_PULA
		cQuery += " FT_CSTCOF,                                          " + STR_PULA
		cQuery += " FT_BASECOF,                                         " + STR_PULA
		cQuery += " FT_ALIQCOF,                                         " + STR_PULA
		cQuery += " FT_VALCOF,                                          " + STR_PULA
		cQuery += " FT_DTCANC,                                          " + STR_PULA
		cQuery += " FT_OBSERV                                           " + STR_PULA
		cQuery += " FROM "+ RetSqlName("SFT") +" SFT                    " + STR_PULA
		cQuery += "     LEFT JOIN "+ RetSqlName("SA1") +" SA1           " + STR_PULA
		cQuery += "     ON A1_COD = FT_CLIEFOR AND                      " + STR_PULA
		cQuery += "         A1_LOJA = FT_LOJA AND                       " + STR_PULA
		cQuery += "         SA1.D_E_L_E_T_ <> '*'                       " + STR_PULA
		cQuery += "     LEFT JOIN "+ RetSqlName("SB1") +" SB1           " + STR_PULA
		cQuery += "     ON B1_COD = FT_PRODUTO AND                      " + STR_PULA
		cQuery += "         SB1.D_E_L_E_T_ <> '*'                       " + STR_PULA
		cQuery += " WHERE SFT.D_E_L_E_T_ <> '*' AND                     " + STR_PULA
        cQuery += " FT_FILIAL  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND    " + STR_PULA
		cQuery += " FT_ENTRADA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' AND    " + STR_PULA
		cQuery += " FT_TIPOMOV = 'S' AND                                " + STR_PULA
		cQuery += " FT_SERIE = 'E'                                      " + STR_PULA

		cQuery += " UNION ALL                                           " + STR_PULA

		cQuery += " SELECT FT_FILIAL,                                   " + STR_PULA
		cQuery += " FT_TIPOMOV AS TPMOV,                                " + STR_PULA
		cQuery += " FT_ESPECIE,                                         " + STR_PULA
		cQuery += " FT_NFELETR,                                         " + STR_PULA
		cQuery += " FT_EMISSAO,                                         " + STR_PULA
		cQuery += " FT_ENTRADA,                                         " + STR_PULA
		cQuery += " FT_ITEM,                                            " + STR_PULA
		cQuery += " FT_PRODUTO,                                         " + STR_PULA
		cQuery += " B1_DESC,                                            " + STR_PULA
		cQuery += " FT_CLIEFOR,                                         " + STR_PULA
		cQuery += " FT_LOJA,                                            " + STR_PULA
		cQuery += " A2_NOME AS NOME,                                    " + STR_PULA
		cQuery += " FT_TES,                                             " + STR_PULA
		cQuery += " FT_CLASFIS,                                         " + STR_PULA
		cQuery += " FT_CFOP,                                            " + STR_PULA
		cQuery += " FT_CODBCC,                                          " + STR_PULA
		cQuery += " FT_VALCONT,                                         " + STR_PULA
		cQuery += " FT_CSTPIS,                                          " + STR_PULA
		cQuery += " FT_BASEPIS,                                         " + STR_PULA
		cQuery += " FT_ALIQPIS,                                         " + STR_PULA
		cQuery += " FT_VALPIS,                                          " + STR_PULA
		cQuery += " FT_CSTCOF,                                          " + STR_PULA
		cQuery += " FT_BASECOF,                                         " + STR_PULA
		cQuery += " FT_ALIQCOF,                                         " + STR_PULA
		cQuery += " FT_VALCOF,                                          " + STR_PULA
		cQuery += " FT_DTCANC,                                          " + STR_PULA
		cQuery += " FT_OBSERV                                           " + STR_PULA
		cQuery += " FROM "+ RetSqlName("SFT") +" SFT                    " + STR_PULA
		cQuery += "     LEFT JOIN "+ RetSqlName("SA2") +" SA2           " + STR_PULA
		cQuery += "     ON A2_COD = FT_CLIEFOR AND                      " + STR_PULA
		cQuery += "         A2_LOJA = FT_LOJA AND                       " + STR_PULA
		cQuery += "         SA2.D_E_L_E_T_ <> '*'                       " + STR_PULA
		cQuery += "     LEFT JOIN "+ RetSqlName("SB1") +" SB1           " + STR_PULA
		cQuery += "     ON B1_COD = FT_PRODUTO AND                      " + STR_PULA
		cQuery += "         SB1.D_E_L_E_T_ <> '*'                       " + STR_PULA
		cQuery += " WHERE SFT.D_E_L_E_T_ <> '*' AND                     " + STR_PULA
        cQuery += " FT_FILIAL  BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND    " + STR_PULA
		cQuery += " FT_ENTRADA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' AND    " + STR_PULA
		cQuery += " FT_TIPOMOV = 'E'                                    " + STR_PULA
		cQuery += " ORDER BY FT_ENTRADA, FT_TIPOMOV                     " + STR_PULA

		TCQuery cQuery New Alias "QRYFIS"

		//Criando o objeto que irá gerar o conteúdo do Excel
		oFWMsExcel := FWMSExcel():New()

		//Aba 01 - Produtos
		oFWMsExcel:AddworkSheet(cSheet)
		//Criando a Tabela
		//Numero"," Cod. Produto"," Produto"," Quantidade"," Cod. Operação", " Operação", " Departamento", "Centro de Custo";

		oFWMsExcel:AddTable(cSheet,"Conferência Notas Fiscais")
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Filial",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","TP Mov",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Especie",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Nota Fiscal",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Data Emissao",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Data Entrada",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Item",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Cod. Produto",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Descricao Produto",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Cod. Cliente/Fornecedor",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Nome Cliente/Fornecedor",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","TES",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","CST",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","CFOP",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","CODBCC",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Vlr. Contabil",3,3)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","CST PIS",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Base PIS",3,3)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Aliq PIS",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Vlr. PIS",3,3)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","CST COFINS",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Base COFINS",3,3)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Aliq COFINS",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Vlr. COFINS",3,3)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Data Cancelamento",1)
		oFWMsExcel:AddColumn(cSheet,"Conferência Notas Fiscais","Observacao",1)
		//Criando as Linhas... Enquanto não for fim da query
		While !(QRYFIS->(EoF()))
			oFWMsExcel:AddRow(cSheet,"Conferência Notas Fiscais",{;
				QRYFIS->FT_FILIAL,;
				IIF(Alltrim(QRYFIS->TPMOV)=="S","SAIDA","ENTRADA"),;
				QRYFIS->FT_ESPECIE,;
				QRYFIS->FT_NFELETR,;
				STOD(QRYFIS->FT_EMISSAO),;
				STOD(QRYFIS->FT_ENTRADA),;
				QRYFIS->FT_ITEM,;
				QRYFIS->FT_PRODUTO,;
				QRYFIS->B1_DESC,;
				Alltrim(QRYFIS->FT_CLIEFOR) + '-' + QRYFIS->FT_LOJA,;
				Alltrim(QRYFIS->NOME),;
				QRYFIS->FT_TES,;
				QRYFIS->FT_CLASFIS,;
				QRYFIS->FT_CFOP,;
				QRYFIS->FT_CODBCC,;
				QRYFIS->FT_VALCONT,;
				QRYFIS->FT_CSTPIS,;
				QRYFIS->FT_BASEPIS,;
				QRYFIS->FT_ALIQPIS,;
				QRYFIS->FT_VALPIS,;
				QRYFIS->FT_CSTCOF,;
				QRYFIS->FT_BASECOF,;
				QRYFIS->FT_ALIQCOF,;
				QRYFIS->FT_VALCOF,;
				STOD(QRYFIS->FT_DTCANC),;
				Alltrim(QRYFIS->FT_OBSERV);
				})

                nVlrTotal += QRYFIS->FT_VALCONT
                nVlrBaseP += QRYFIS->FT_BASEPIS
                nVlrPis   += QRYFIS->FT_VALPIS
                nVlrCof   += QRYFIS->FT_VALCOF
                nVlrBaseC += QRYFIS->FT_BASECOF

			//Pulando Registro
			QRYFIS->(DbSkip())
		EndDo

		oFWMsExcel:AddRow(cSheet,"Conferência Notas Fiscais",{;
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
			nVlrTotal,;
			'',;
			nVlrBaseP,;
            '',;
            nVlrPis,;
            '',;
            nVlrBaseC,;
            '',;
            nVlrCof,;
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

		QRYFIS->(DbCloseArea())

	EndIf

	RestArea(aArea)

Return
