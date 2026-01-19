//Bibliotecas
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} CFFINR02
Função Relatório de dda Ondacom
@author Henrique Martins - HDThink Consultoria
@since 21/08/2024
@version 1.0
    @example
    u_CFFINR02()
/*/

User Function CFFINR02()

	FWMsgRun(, {|| CFINR02A() },"Aguarde","Extraindo Relatório...")

Return

Static Function CFINR02A()
	Local aArea        := GetArea()
	Local cQuery        := ""
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'CFFINR02.xml'
	Local cNomeEmp    := ""
	Local cSheet      := "DDA NAO CONCILIADO"
	Local nVlrTotal   := 0
	Private cPerg	  := "CFFINR02"

	//dbSelectArea("SX1")

	IF (pergunte(cPerg,.T.))

		//Pegando os dados

		cQuery := " SELECT DISTINCT * " + STR_PULA
        cQuery += " FROM "+ RetSqlName("FIG") +" FIG " + STR_PULA
		cQuery += " WHERE FIG.FIG_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' " + STR_PULA
        cQuery += " AND FIG_DATA BETWEEN '"+DTOS(MV_PAR03)+"' AND '"+DTOS(MV_PAR04)+"' " + STR_PULA
        cQuery += " AND FIG_VENCTO BETWEEN '"+DTOS(MV_PAR05)+"' AND '"+DTOS(MV_PAR06)+"' " + STR_PULA
        cQuery += " AND FIG.FIG_CONCIL = '2' " + STR_PULA
        cQuery += " AND FIG.D_E_L_E_T_ <> '*'  " + STR_PULA

		TCQuery cQuery New Alias "QRYFIG"

		cNomeEmp := "DDA ONDACOM"

		//Criando o objeto que irá gerar o conteúdo do Excel
		oFWMsExcel := FWMSExcel():New()

		//Aba 01 - Produtos
		oFWMsExcel:AddworkSheet(cSheet)
		//Criando a Tabela
		//Numero"," Cod. Produto"," Produto"," Quantidade"," Cod. Operação", " Operação", " Departamento", "Centro de Custo";

		oFWMsExcel:AddTable(cSheet,cNomeEmp)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Filial",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Data Processamento",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Fornecedor",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Loja",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Nome Fornecedor",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Titulo",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Tipo",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Vencimento",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Valor",3,3)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"CNPJ",1)
		oFWMsExcel:AddColumn(cSheet,cNomeEmp,"Codigo de Barra",1)

		//Criando as Linhas... Enquanto não for fim da query
		While !(QRYFIG->(EoF()))
			oFWMsExcel:AddRow(cSheet,cNomeEmp,{;
				QRYFIG->FIG_FILIAL,;
                STOD(QRYFIG->FIG_DATA),;
				QRYFIG->FIG_FORNEC,;
				QRYFIG->FIG_LOJA,;
				QRYFIG->FIG_NOMFOR,;
				QRYFIG->FIG_TITULO,;
				QRYFIG->FIG_TIPO,;
                STOD(QRYFIG->FIG_VENCTO),;
				QRYFIG->FIG_VALOR,;
				Alltrim(Transform(QRYFIG->FIG_CNPJ, "@R 99.999.999/9999-99")),;
				QRYFIG->FIG_CODBAR;
				})

			nVlrTotal += QRYFIG->FIG_VALOR

			//Pulando Registro
			QRYFIG->(DbSkip())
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
			nVlrTotal,;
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

		QRYFIG->(DbCloseArea())

	EndIf

	RestArea(aArea)

Return
