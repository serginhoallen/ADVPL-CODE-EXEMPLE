#include 'tbiconn.ch'
#include "rwmake.ch"
#include "protheus.ch"
#include "topconn.ch"
#Define STR_PULA    Chr(13)+Chr(10)
//Função
User Function zTstExc1()

	RpcSetEnv("99","01")
	Local aArea        := GetArea()
	Local cQuery       := ""
	Local oFWMsExcel
	Local oExcel
	Local cArquivo    := GetTempPath()+'teste.xml'

	//Pegando os dados
	cQuery := " SELECT X3_ARQUIVO,X3_CAMPO, X3_TITULO, X3_VLDUSER,X3_INIBRW,X3_PROPRI,X3_TRIGGER, X3_CONDSQL, X3_CHKSQL "   + STR_PULA
	cQuery += " FROM "+RetSQLName('SX3')+" SX3 "        + STR_PULA
	cQuery += " WHERE X3_PROPRI  = 'U' "                                       + STR_PULA
	cQuery += " ORDER BY X3_ARQUIVO "
	TCQuery cQuery New Alias "QRYPRO"
 
	//Criando o objeto que irá gerar o conteúdo do Excel
	oFWMsExcel := FWMSExcel():New()


	//Aba 02 - Produtos
	oFWMsExcel:AddworkSheet("Aba 1 CustomCamp")
	//Criando a Tabela
	oFWMsExcel:AddTable("Aba 1 CustomCamp","CAMPOS")
	oFWMsExcel:AddColumn("Aba 1 CustomCamp","CAMPOS","Tabela",1)
	oFWMsExcel:AddColumn("Aba 1 CustomCamp","CAMPOS","Campo",1)
	oFWMsExcel:AddColumn("Aba 1 CustomCamp","CAMPOS","Valid. Usuario",1)
	oFWMsExcel:AddColumn("Aba 1 CustomCamp","CAMPOS","PROPRI",1)
	oFWMsExcel:AddColumn("Aba 1 CustomCamp","CAMPOS","Inic. do Campo",1)

	//Criando as Linhas... Enquanto não for fim da query
	While !(QRYPRO->(EoF()))
		oFWMsExcel:AddRow("Aba 1 CustomCamp","CAMPOS",{QRYPRO->X3_ARQUIVO,QRYPRO->X3_CAMPO,QRYPRO->X3_VLDUSER,QRYPRO->X3_PROPRI,QRYPRO->X3_INIBRW})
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
	RestArea(aArea)
Return


