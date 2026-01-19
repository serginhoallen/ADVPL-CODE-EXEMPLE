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

User Function CFFATR01()

FWMsgRun(, {|| CFFAT01A() },"Aguarde","Extraindo Relatório...")

Return

Static Function CFFAT01A()
	Local aArea        := GetArea()
	Local cQuery        := ""
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'CFFATR01.xml'
	Private cPerg	  := "CFFATR01"

	//dbSelectArea("SX1")

	IF (pergunte(cPerg,.T.))

		//Pegando os dados

		cQuery := " SELECT C5_FILIAL, " + STR_PULA
		cQuery += " C5_NUM, " + STR_PULA
        cQuery += " C6_PRODUTO, " + STR_PULA
		cQuery += " C6_DESCRI, " + STR_PULA
		cQuery += " C6_QTDVEN, " + STR_PULA
		cQuery += " C6_PRCVEN, " + STR_PULA
		cQuery += " C6_VALOR, " + STR_PULA
		cQuery += " C6_TES, " + STR_PULA
        cQuery += " C6_CC, " + STR_PULA
        cQuery += " CTT_DESC01, " + STR_PULA
        cQuery += " C6_ITEMCTA, " + STR_PULA
        cQuery += " CTD_DESC01, " + STR_PULA
		cQuery += " C5_CLIENTE, "  + STR_PULA
        cQuery += " C5_LOJACLI, "  + STR_PULA
		cQuery += " A1_NOME, " + STR_PULA
		cQuery += " C5_CONDPAG, " + STR_PULA
		cQuery += " E4_DESCRI, " + STR_PULA
		cQuery += " C5_EMISSAO, " + STR_PULA
        cQuery += " C5_NATUREZ, " + STR_PULA
        cQuery += " C5_PARC1, " + STR_PULA
        cQuery += " C5_DATA1, " + STR_PULA
        cQuery += " C5_ESTPRES, " + STR_PULA
		cQuery += " C5_MUNPRES, " + STR_PULA
        cQuery += " C5_DESCMUN, " + STR_PULA
        cQuery += " C5_XPDVINT, " + STR_PULA
        cQuery += " ISNULL(CAST(CAST(C5_ZZOBS AS VARBINARY(8000)) AS VARCHAR(8000)),'') AS OBS, " + STR_PULA
		cQuery += " C6_XDTIMPV " + STR_PULA
		cQuery += " FROM "+ RetSqlName("SC6") +" SC6 " + STR_PULA
		cQuery += "      LEFT JOIN "+ RetSqlName("SC5") +" SC5 "  + STR_PULA
		cQuery += "                     ON C5_NUM = C6_NUM " + STR_PULA
		cQuery += "                     AND SC5.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += "      LEFT JOIN "+ RetSqlName("SA1") +" SA1 " + STR_PULA
		cQuery += "                     ON A1_COD = C6_CLI " + STR_PULA
		cQuery += "                     AND A1_LOJA  = C6_LOJA "   + STR_PULA
		cQuery += "                     AND SA1.D_E_L_E_T_ <> '*' "  + STR_PULA
		cQuery += "      LEFT JOIN "+ RetSqlName("SE4") +" SE4 " + STR_PULA
		cQuery += "                     ON E4_CODIGO = C5_CONDPAG "  + STR_PULA
		cQuery += "                     AND SE4.D_E_L_E_T_ <> '*' " + STR_PULA
        cQuery += "      LEFT JOIN "+ RetSqlName("CTD") +" CTD " + STR_PULA
		cQuery += "                     ON CTD_ITEM = C6_ITEMCTA "  + STR_PULA
		cQuery += "                     AND CTD.D_E_L_E_T_ <> '*' " + STR_PULA
        cQuery += "      LEFT JOIN "+ RetSqlName("CTT") +" CTT " + STR_PULA
		cQuery += "                     ON CTT_CUSTO = C6_CC "  + STR_PULA
		cQuery += "                     AND CTT.D_E_L_E_T_ <> '*' " + STR_PULA
		cQuery += " WHERE C6_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'  " + STR_PULA
		cQuery += " AND C6_NUM BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'       " + STR_PULA
		cQuery += " AND C6_PRODUTO BETWEEN  '"+MV_PAR05+"' AND '"+MV_PAR06+"'  " + STR_PULA
		cQuery += " AND C6_XDTIMPV BETWEEN '"+DTOS(MV_PAR07)+"' AND '"+DTOS(MV_PAR08)+"'   " + STR_PULA
		cQuery += " AND SC6.D_E_L_E_T_ <> '*' "

		TCQuery cQuery New Alias "QRYPRO"

		//Criando o objeto que irá gerar o conteúdo do Excel
		oFWMsExcel := FWMSExcel():New()

		//Aba 01 - Produtos
		oFWMsExcel:AddworkSheet("Faturamento")
		//Criando a Tabela
		//Numero"," Cod. Produto"," Produto"," Quantidade"," Cod. Operação", " Operação", " Departamento", "Centro de Custo";

		oFWMsExcel:AddTable("Faturamento","Pedidos")
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Filial",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Pedido Portal",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Numero",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Codigo SV",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Servico",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Quantidade",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Vlr Unitario",3,3)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Vlr Total",3,3)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","TES",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Centro de Custo",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Descrição Centro Custo",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Item Contábil",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Descrição Item Ctb",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Cod. Cliente",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Nome Cliente",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Cond. Pagto",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Natureza",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Cod. Municipio",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Municipio",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Estado",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Dt. Emissao",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Vencimento",1)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Vlr Parcela 1",3,3)
        oFWMsExcel:AddColumn("Faturamento","Pedidos","Observação",1)
		oFWMsExcel:AddColumn("Faturamento","Pedidos","Dt. Importacao",1)
		//Criando as Linhas... Enquanto não for fim da query
		While !(QRYPRO->(EoF()))
			oFWMsExcel:AddRow("Faturamento","Pedidos",{;
				QRYPRO->C5_FILIAL,;
                Alltrim(QRYPRO->C5_XPDVINT),;
				QRYPRO->C5_NUM,;
                QRYPRO->C6_PRODUTO,;
				QRYPRO->C6_DESCRI,;
				QRYPRO->C6_QTDVEN,;
				QRYPRO->C6_PRCVEN,;
				QRYPRO->C6_VALOR,;
				QRYPRO->C6_TES,;
                QRYPRO->C6_CC,;
                QRYPRO->CTT_DESC01,;
                QRYPRO->C6_ITEMCTA,;
                QRYPRO->CTD_DESC01,;
				Alltrim(QRYPRO->C5_CLIENTE) + ' - '+ Alltrim(QRYPRO->C5_LOJACLI),;
				QRYPRO->A1_NOME,;
				Alltrim(QRYPRO->C5_CONDPAG) + ' - '+ Alltrim(QRYPRO->E4_DESCRI),;
				QRYPRO->C5_NATUREZ,;
				QRYPRO->C5_MUNPRES,;
				QRYPRO->C5_DESCMUN,;
				QRYPRO->C5_ESTPRES,;
				STOD(QRYPRO->C5_EMISSAO),;
                STOD(QRYPRO->C5_DATA1),;
                QRYPRO->C5_PARC1,;
                QRYPRO->OBS,;
				STOD(QRYPRO->C6_XDTIMPV);
				})

			//Pulando Registro
			QRYPRO->(DbSkip())
		EndDo

		//Ativando o arquivo e gerando o xml
		oFWMsExcel:Activate()
		oFWMsExcel:GetXMLFile(cArquivo)

		//Abrindo o excel e abrindo o arquivo xml
		oExcel := MsExcel():New()             //Abre uma nova conexão com Excel
		oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
		oExcel:SetVisible(.T.)                 //Visualiza a planilha
		oExcel:Destroy()                        //Encerra o processo do gerenciador de tarefas

		QRYPRO->(DbCloseArea())

	EndIf

	RestArea(aArea)

Return
