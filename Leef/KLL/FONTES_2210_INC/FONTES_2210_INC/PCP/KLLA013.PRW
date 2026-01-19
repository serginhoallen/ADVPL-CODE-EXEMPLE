#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

#DEFINE  ENTER CHR(13)+CHR(10)

/*/{Protheus.doc} KLLA013
Relatório de Ferramentas - Engenharia de Processos
Exporta para Excel o resultado de Query

@type function
@author Rafael Scheibler
@since 10/09/2020
@version P12.1.25

@return
/*/
User Function KLLA013()

Local cPerg  := PadR("KLLA013",10)

Private nTotalReg := 0

    If !Pergunte(cPerg,.T.)
        Return()
    Endif

    Processa({|| xProcSpe()}, "Carregando dados ... " )

Return


//Processamento 
Static Function xProcSpe()

Local cquery := ""
Private cAlias  := GetNextAlias()

cQuery := "SELECT GRUPO,CODIGO,COD_COMPLETO,DESCRICAO_FERR,ENDERECO_FERR,OP,PRODUTO,OPERACAO,RECURSO,DATA_APONTAMENTO,VIDA_UTIL,USO_INICIAL, " +ENTER
cQuery += "QTD_PROD,QTD_PERDA,(QTD_PROD + QTD_PERDA) AS USO_TOTAL,CLIENTE " +ENTER
cQuery += "FROM ( " +ENTER
cQuery += "SELECT DISTINCT SH4.H4_GRUPO AS GRUPO, SH6.H6_FERRAM AS CODIGO, (SH4.H4_GRUPO+SH4.H4_CODIGO+SH4.H4_SUBGR) AS COD_COMPLETO,SH4.H4_DESCRI AS DESCRICAO_FERR,SH4.H4_ENDFERR AS ENDERECO_FERR, " +ENTER
cQuery += "SH6.H6_OP AS OP,H6_PRODUTO AS PRODUTO,SH6.H6_OPERAC AS OPERACAO,SH6.H6_RECURSO AS RECURSO,SH6.H6_DATAFIN AS DATA_APONTAMENTO,SH4.H4_VIDAUTI AS VIDA_UTIL, SH4.H4_USOINIC AS USO_INICIAL, " +ENTER
cQuery += "SUM(SH6.H6_QTDPROD) AS QTD_PROD,SUM(SH6.H6_QTDPERD) AS QTD_PERDA,SH4.H4_CODCLI AS CLIENTE " +ENTER

cQuery += "FROM "+RetSqlName("SH6")+" SH6 INNER JOIN "+RetSqlName("SH4")+" SH4 ON SH4.H4_FILIAL = SH6.H6_FILIAL AND SH4.H4_CODIGO = SH6.H6_FERRAM "+ENTER

cQuery += "WHERE SH6.D_E_L_E_T_ <> '*' AND SH4.D_E_L_E_T_ <> '*' AND SH6.H6_DATAFIN <> ' ' "+ENTER

cQuery += "GROUP BY SH4.H4_GRUPO, SH4.H4_CODIGO, SH4.H4_SUBGR, SH4.H4_DESCRI, SH4.H4_ENDFERR, SH6.H6_OP, H6_PRODUTO, SH6.H6_OPERAC, SH6.H6_RECURSO, SH6.H6_FERRAM, SH6.H6_DATAFIN, SH4.H4_VIDAUTI,  "+ENTER
cQuery += "SH4.H4_USOINIC, SH4.H4_CODCLI) AS SUBQ "+ENTER

cQuery += "WHERE "
cQuery += " COD_COMPLETO >= '"+MV_PAR01+"' AND COD_COMPLETO <= '"+MV_PAR02+"' "+ENTER
cQuery += " AND OP >= '"+MV_PAR03+"' AND OP <= '"+MV_PAR04+"' "+ENTER
cQuery += " AND OPERACAO >= '"+MV_PAR05+"' AND OPERACAO <= '"+MV_PAR06+"' "+ENTER
cQuery += " AND RECURSO >= '"+MV_PAR07+"' AND RECURSO <= '"+MV_PAR08+"' "+ENTER
cQuery += " AND DATA_APONTAMENTO > '"+DTOS(MV_PAR09)+"' AND DATA_APONTAMENTO < '"+DTOS(MV_PAR10)+"' "+ENTER
cQuery += " AND CLIENTE >= '"+MV_PAR11+"' AND CLIENTE <= '"+MV_PAR12+"' " +ENTER

cQuery += "ORDER BY DATA_APONTAMENTO "

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias , .F., .F. )
TcSetField((cAlias), "DATA_APONTAMENTO", "D", 8, 0)

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

nTotalReg := Contar(cAlias, "!EOF()")
(cAlias)->(DBGoTop())
ProcRegua(nTotalReg)

IF !(cAlias)->(eof()) .and. nTotalReg <= 1048576
    ExpExcel()
elseif !(cAlias)->(eof()) .and. nTotalReg > 1048576
    MsgAlert("Consulta excede o número máximo de linhas do Excel!","PROCESSO ABORTADO")
elseif (cAlias)->(eof())
    MsgAlert("Não há dados para exibir.","A T E N Ç Ã O")
ENDIF

(cAlias)->(DBCloseArea())

Return


//Rotina para exportar para Excel
Static Function ExpExcel()

Local cArquivo  := CriaTrab(NIL,.F.)+".xml"
Local cPath     := GetTempPath()

Local oExcel
Local oExcelApp

Private cArqAnexo := ""

aColunas := {}
aLocais := {} 
oBrush1 := TBrush():New(, RGB(193,205,205))
 
// Verifica se o Excel está instalado na máquina
If !ApOleClient("MSExcel")
    MsgAlert("Microsoft Excel não instalado!")
    Return
EndIf

oExcel  := FWMSExcel():New()
cAba    := "FERRAMENTAS"
cTabela := "FERRAMENTAS"

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

//GRUPO,CODIGO,COD_COMPLETO,DESCRICAO_FERR,ENDERECO_FERR,OP,PRODUTO,OPERACAO,RECURSO,DATA_APONTAMENTO,VIDA_UTIL,USO_INICIAL,QTD_PROD,QTD_PERDA,USO_TOTAL

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"GRUPO"           ,1,1,.F.) 
oExcel:AddColumn(cAba,cTabela,"CODIGO"          ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"COD_COMPLETO"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DESCRICAO_FERR"  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ENDERECO_FERR"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"OP"              ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"PRODUTO"         ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"OPERACAO"        ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"RECURSO"         ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DATA_APONTAMENTO",1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"VIDA_UTIL"       ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"USO_INICIAL"     ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"QTD_PROD"        ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"QTD_PERDA"       ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"USO_TOTAL"       ,3,2,.F.) 

oExcel:AddColumn(cAba,cTabela,"CLIENTE"         ,1,1,.F.)

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

nCount := 0

While (cAlias)->(!eof())

    nCount ++

    IncProc("Atualizando registro ... " + cvaltochar(nCount) + " de " + cvaltochar(nTotalReg))

    IF EMPTY((cAlias)->USO_INICIAL)
        _CUSO_INICIAL := 0
    ELSE
        _CUSO_INICIAL := CValToChar((cAlias)->USO_INICIAL)
    ENDIF

    // Criação de Linhas 
    oExcel:AddRow(cAba,cTabela, { (cAlias)->GRUPO,;
                                  (cAlias)->CODIGO,; 
                                  (cAlias)->COD_COMPLETO,; 
                                  (cAlias)->DESCRICAO_FERR,; 
                                  (cAlias)->ENDERECO_FERR,; 
                                  (cAlias)->OP,; 
                                  (cAlias)->PRODUTO,; 
                                  (cAlias)->OPERACAO,; 
                                  (cAlias)->RECURSO,; 
                                  (cAlias)->DATA_APONTAMENTO,; 
                                  (cAlias)->VIDA_UTIL,; 
                                  _CUSO_INICIAL,;
                                  (cAlias)->QTD_PROD,;
                                  (cAlias)->QTD_PERDA,;  
                                  (cAlias)->USO_TOTAL,;
                                  (cAlias)->CLIENTE})
    (cAlias)->(DBSkip())
Enddo

IncProc("Aguarde geração do arquivo...")

If !Empty(oExcel:aWorkSheet)

    oExcel:Activate()
    oExcel:GetXMLFile(cArquivo)

    CpyS2T("\SYSTEM\"+cArquivo, cPath)
    
    oExcelApp := MsExcel():New()
    oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
    oExcelApp:SetVisible(.T.)

EndIf

Return
