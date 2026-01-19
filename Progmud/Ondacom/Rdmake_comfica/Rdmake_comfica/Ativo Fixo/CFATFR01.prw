//Bibliotecas
#Include "Protheus.ch"
#INCLUDE "FWCOMMAND.CH"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA    Chr(13)+Chr(10)

/*/{Protheus.doc} CFATFR01
Função que cria Relatorio Ativo Fixo 
@author Henrique Martins - HDthink
@since 04/04/2025
@version 1.0
    @example
    u_CFATFR01()
/*/

User Function CFATFR01()
    Local aArea        := GetArea()
    Local cQuery        := ""
    Local oFWMsExcel
    Local oExcel
    Local cArquivo    := GetTempPath()+'CFATFR01.xml'
    //Private cPerg	   	:= "ALATFR02"

    dbSelectArea("SX1")

	pergunte("CFATFR01",.T.)

    //Pegando os dados

    cQuery := " SELECT                                                      " + STR_PULA
    cQuery += " N1_FILIAL,                                                  " + STR_PULA
    cQuery += " N1_CBASE,                                                   " + STR_PULA
    cQuery += " N1_ITEM,                                                    " + STR_PULA
    cQuery += " N1_CHAPA,                                                   " + STR_PULA
    cQuery += " N1_QUANTD,                                                  " + STR_PULA
    cQuery += " N1_DESCRIC,                                                 " + STR_PULA
    cQuery += " N3_CCONTAB,                                                 " + STR_PULA
    cQuery += " N3_CUSTBEM,                                                 " + STR_PULA
    cQuery += " N3_CDEPREC,                                                 " + STR_PULA
    cQuery += " N3_CCUSTO,                                                  " + STR_PULA
    cQuery += " N3_CCDEPR,                                                  " + STR_PULA
    cQuery += " N3_CCDESP,                                                  " + STR_PULA
    cQuery += " N3_AQUISIC,                                                 " + STR_PULA
    cQuery += " N3_DINDEPR,                                                 " + STR_PULA
    cQuery += " N3_TXDEPR1,                                                 " + STR_PULA
    cQuery += " N3_VORIG1,                                                  " + STR_PULA
    cQuery += " N3_VRDMES1,                                                 " + STR_PULA
    cQuery += " N3_VRDACM1,                                                 " + STR_PULA
    cQuery += " (N3_VORIG1 - N3_VRDACM1) AS RESIDUAL                        " + STR_PULA
    cQuery += " 		FROM SN1010 SN1                                     " + STR_PULA
    cQuery += " INNER JOIN SN3010 SN3                                       " + STR_PULA
    cQuery += " 		ON N3_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' AND           " + STR_PULA
    cQuery += " 		N3_CBASE = N1_CBASE AND                                             " + STR_PULA
    cQuery += " 		N3_ITEM = N1_ITEM AND                                               " + STR_PULA
    cQuery += " 		N3_DTBAIXA = ' ' AND                                                 " + STR_PULA
    cQuery += " 		SN3.D_E_L_E_T_ <> '*'                                                " + STR_PULA
    cQuery += " WHERE N1_FILIAL BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'                    " + STR_PULA
    cQuery += " AND N1_CBASE BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR05+"'                         " + STR_PULA
    cQuery += " AND N3_CCONTAB BETWEEN '"+MV_PAR09+"' AND '"+MV_PAR10+"'                     " + STR_PULA
    cQuery += " AND N1_ITEM BETWEEN  '"+MV_PAR04+"' AND '"+MV_PAR06+"'                       " + STR_PULA 
    cQuery += " AND N1_GRUPO BETWEEN '"+MV_PAR07+"' AND '"+MV_PAR08+"'                    " + STR_PULA
    cQuery += " AND N3_CUSTBEM BETWEEN '"+MV_PAR11+"' AND '"+MV_PAR12+"'    " + STR_PULA
    cQuery += " AND N1_STATUS = '1'                                         " + STR_PULA
    cQuery += " AND N1_BAIXA = ' '                                          " + STR_PULA
    cQuery += " AND SN1.D_E_L_E_T_ = ' '                                    " + STR_PULA

    TCQuery cQuery New Alias "QRYPRO"

    //Criando o objeto que irá gerar o conteúdo do Excel
    oFWMsExcel := FWMSExcel():New()

    //Aba 01 - Produtos
    oFWMsExcel:AddworkSheet("Ativo Fixo")
    //Criando a Tabela
    //Numero"," Cod. Produto"," Produto"," Quantidade"," Cod. Operação", " Operação", " Departamento", "Centro de Custo";

    oFWMsExcel:AddTable("Ativo Fixo","Bens ativo fixo")
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Filial",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Cod. Bem",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Item Bem",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Plaqueta",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Descricao",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Quantidade",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Conta Contabil Bem",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Cc Bem",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Conta Contabil Despesa",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Cc Despesa",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Conta Contabil Depreciacao",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Cc Depreciacao",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Data Aquisição",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Data Inicio Depreciacao",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Taxa Deprecicao M1",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Valor Original M1",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Valor Mes M1",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Valor Acumulado M1",1)
    oFWMsExcel:AddColumn("Ativo Fixo","Bens ativo fixo","Residual M1",1)
    //Criando as Linhas... Enquanto não for fim da query
    While !(QRYPRO->(EoF()))
        oFWMsExcel:AddRow("Ativo Fixo","Bens ativo fixo",{;
            QRYPRO->N1_FILIAL,;
            QRYPRO->N1_CBASE,;
            QRYPRO->N1_ITEM,;
            QRYPRO->N1_CHAPA,;
            QRYPRO->N1_DESCRIC,;
            QRYPRO->N1_QUANTD,;
            QRYPRO->N3_CCONTAB,;
            QRYPRO->N3_CUSTBEM,;
            QRYPRO->N3_CDEPREC,;
            QRYPRO->N3_CCDESP,;
            QRYPRO->N3_CCDEPR,;
            QRYPRO->N3_CCUSTO,;
            STOD(QRYPRO->N3_AQUISIC),;
            STOD(QRYPRO->N3_DINDEPR),;
            QRYPRO->N3_TXDEPR1,;
            QRYPRO->N3_VORIG1,;
            QRYPRO->N3_VRDMES1,;
            QRYPRO->N3_VRDACM1,;
            QRYPRO->RESIDUAL;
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
    RestArea(aArea)
Return
