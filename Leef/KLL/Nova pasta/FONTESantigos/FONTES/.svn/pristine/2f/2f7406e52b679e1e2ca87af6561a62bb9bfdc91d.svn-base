#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} KLLA005
Performance Fornecedor - Exporta Excel 
- Antiga View do Logix que foi excluída em algum momento da história


@type function
@author Rafael Scheibler
@since 05/08/2021
@version P12.1.25

@return char
/*/

User function KLLA005()

Local cPerg     := PadR("KLLA005",10)

Private nTotalReg := 0
Private aDados      := {}
Private cMailAdd    := ""

If Pergunte(cPerg,.T.)
    Processa({|| xProcPed()}, "Carregando dados ... " )
ENDIF

Return

//Rotina busca de dados
Static Function xProcPed()

Local cquery := ""
Private cAlias  := GetNextAlias()

cQuery := "SELECT DISTINCT SD1.D1_FILIAL,SD1.D1_FORNECE,SA2.A2_NREDUZ,SD1.D1_COD,SB1.B1_TIPO,SB1.B1_PLMRP,SD1.D1_PEDIDO,SD1.D1_DOC, "
cQuery += "                SD1.D1_EMISSAO AS EMISSAO_NF, "
cQuery += "                SC7.C7_DATPRF AS PRAZO_PEDIDO,"
cQuery += "                SUM(SD1.D1_QUANT) AS D1_QUANT "
cQuery += "FROM "+RetSqlName("SD1")+" SD1 INNER JOIN "+RetSqlName("SA2")+" SA2 ON SA2.A2_FILIAL = '"+xFilial("SA2")+"' AND SA2.A2_COD = SD1.D1_FORNECE "
cQuery += "                               INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = '"+xFilial("SB1")+"' AND SB1.B1_COD = SD1.D1_COD "
cQuery += "                               INNER JOIN "+RetSqlName("SC7")+" SC7 ON SC7.C7_FILIAL = SD1.D1_FILIAL AND SC7.C7_NUM = SD1.D1_PEDIDO AND C7_PRODUTO = SD1.D1_COD "
                
cQuery += "WHERE SD1.D_E_L_E_T_ <> '*' AND SA2.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' AND SC7.D_E_L_E_T_ <> '*' "

cQuery += "AND SD1.D1_FILIAL = '"+xFilial("SD1")+"' "
cQuery += "AND SD1.D1_PEDIDO <> ' ' "

cQuery += "AND SD1.D1_EMISSAO >= '"+DTOS(MV_PAR01)+"' AND SD1.D1_EMISSAO <= '"+DTOS(MV_PAR02)+"' "
cQuery += "AND SC7.C7_DATPRF  >= '"+DTOS(MV_PAR03)+"' AND SC7.C7_DATPRF  <= '"+DTOS(MV_PAR04)+"' "

cQuery += "AND SB1.B1_TIPO IN ('MC','MP','EM','PA','PI') "

cQuery += "GROUP BY SD1.D1_FILIAL,SD1.D1_FORNECE,SA2.A2_NREDUZ,SD1.D1_COD,SB1.B1_TIPO,SB1.B1_PLMRP,SD1.D1_PEDIDO,SD1.D1_DOC,SD1.D1_SERIE,SD1.D1_EMISSAO,SC7.C7_DATPRF "

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias , .F., .F. )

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
//Local cEmissao := "De " + dTOC(MV_PAR01) + " ate " + dTOC(MV_PAR02) //DTOC(DATE()) + " - " + TIME()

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
cAba    := "CUBO"
cTabela := "PEDIDOS x NOTAS"

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

//FORNECEDOR,NOMEFORNEC,PRODUTO,TIPO,PLMRP,PEDIDO,NOTA,SERIE,EMISSAO,

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"FORNECEDOR"  ,1,1,.F.) 
oExcel:AddColumn(cAba,cTabela,"A2_NREDUZ"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"D1_COD"      ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"B1_TIPO"     ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"B1_PLMRP"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"B1_PEDIDO"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"D1_DOC"      ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"EMISSAO_NF"  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"PRAZO_PEDIDO",1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"STATUS"      ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"D1_QUANT"    ,3,2,.F.) 

oExcel:AddColumn(cAba,cTabela,"CONT"        ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"MES"         ,1,1,.F.)

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

nCount := 0

While (cAlias)->(!eof())

    nCount ++

    IncProc("Processando registro ... " + cvaltochar(nCount) + " de " + cvaltochar(nTotalReg))

    cStatus := IIF( (cAlias)->EMISSAO_NF > (cAlias)->PRAZO_PEDIDO, "ATRASADO" , "NO PRAZO" )
 
    // Criação de Linhas 
    oExcel:AddRow(cAba,cTabela, { (cAlias)->D1_FORNECE,;
                                  (cAlias)->A2_NREDUZ,; 
                                  (cAlias)->D1_COD,; 
                                  (cAlias)->B1_TIPO,; 
                                  (cAlias)->B1_PLMRP,; 
                                  (cAlias)->D1_PEDIDO,; 
                                  (cAlias)->D1_DOC,; 
                                  STOD((cAlias)->EMISSAO_NF),;
                                  STOD((cAlias)->PRAZO_PEDIDO),;
                                  cStatus,;
                                  (cAlias)->D1_QUANT,; 
                                  "1",;
                                  UPPER(MES(STOD((cAlias)->EMISSAO_NF))) })
    (cAlias)->(DBSkip())
Enddo

If !Empty(oExcel:aWorkSheet)

    oExcel:Activate()
    oExcel:GetXMLFile(cArquivo)

    CpyS2T("\SYSTEM\"+cArquivo, cPath)
    
    oExcelApp := MsExcel():New()
    oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
    oExcelApp:SetVisible(.T.)

EndIf

Return
