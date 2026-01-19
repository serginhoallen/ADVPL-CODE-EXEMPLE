#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLA007
OPS FIRMES

@type function
@author Rafael Scheibler
@since 09/08/2021
@version P12.1.25

@return char
/*/

User function KLLA007()

Local aParamBox := {}
Local dData     := CtoD('')

Private nTotalReg := 0
Private aDados      := {}
Private cMailAdd    := ""

    //Adiciona a pergunta da Data Final
    aAdd(aParamBox,{1,"Data Limite:"       , dData   ,"",""                          ,""   ,"",50,.F.}) // 7

If ParamBox(aParamBox, "Informe os parâmetros")
    Processa({|| xProcOP()}, "Carregando dados ... " )
ENDIF

Return

//Processamento 
Static Function xProcOP()

Local cquery := ""
Private cAlias  := GetNextAlias()

cQuery := "SELECT TAB2.*, (TAB2.REQ-TAB2.DEV-TAB2.PRO) SALDO FROM ( "
cQuery += "SELECT TAB.* , "
cQuery += "(SELECT B1_DESC  FROM "+RetSqlName("SB1")+"  " 
cQuery += "        WHERE B1_COD = TAB.C2_PRODUTO AND D_E_L_E_T_ = ' ' ) AS DESCRI, "
cQuery += "(SELECT NVL(SUM(D3_CUSTO1),0)  FROM "+RetSqlName("SD3")+"  "
cQuery += "        WHERE D3_FILIAL = TAB.C2_FILIAL AND D3_OP = TAB.C2_NUM||TAB.C2_ITEM||TAB.C2_SEQUEN||TAB.C2_GRADE  "
cQuery += "              AND D3_CF LIKE 'RE%' AND D_E_L_E_T_ = ' ' AND D3_ESTORNO = ' ' ) AS REQ, "
cQuery += "(SELECT NVL(SUM(D3_CUSTO1),0)  FROM "+RetSqlName("SD3")+"  "
cQuery += "        WHERE D3_FILIAL = TAB.C2_FILIAL AND D3_OP = TAB.C2_NUM||TAB.C2_ITEM||TAB.C2_SEQUEN||TAB.C2_GRADE  "
cQuery += "              AND D3_CF LIKE 'DE%' AND D_E_L_E_T_ = ' ' AND D3_ESTORNO = ' ' ) AS DEV, "
cQuery += "(SELECT NVL(SUM(D3_CUSTO1),0)  FROM "+RetSqlName("SD3")+"  "
cQuery += "        WHERE D3_FILIAL = TAB.C2_FILIAL AND D3_OP = TAB.C2_NUM||TAB.C2_ITEM||TAB.C2_SEQUEN||TAB.C2_GRADE  "
cQuery += "              AND D3_CF LIKE 'PR%' AND D_E_L_E_T_ = ' ' AND D3_ESTORNO = ' ' ) AS PRO, "
cQuery += "nvl((SELECT tab.lastapont FROM ( "
cQuery += "SELECT 'OPER '||H6_OPERAC||' RECURSO '||H6_RECURSO||' DTFIM '||H6_DATAFIN LASTAPONT , H6_DATAFIN "
cQuery += "FROM SH6010 WHERE H6_FILIAL = TAB.C2_FILIAL AND H6_OP = TAB.C2_NUM||TAB.C2_ITEM||TAB.C2_SEQUEN||TAB.C2_GRADE ORDER BY h6_datafin DESC ) TAB "
cQuery += "WHERE ROWNUM = 1),' ') AS ULTIMOAPONTAMENTO  "
cQuery += "FROM ( " "
cQuery += "SELECT C2_FILIAL, C2_NUM,C2_ITEM,C2_SEQUEN, C2_GRADE, C2_BATUSR, C2_PRODUTO, C2_LOCAL, C2_QUANT, C2_QUJE, C2_OBS, C2_VINI1, C2_EMISSAO, C2_DATPRF "
cQuery += "FROM "+RetSqlName("SC2")+" WHERE C2_DATRF = '       ' AND D_E_L_E_T_ = ' ' AND C2_ITEM <> 'OS' AND C2_DATPRF < '"+DTOS(MV_PAR01)+"')  TAB ) TAB2 "
cQuery += "ORDER BY C2_EMISSAO "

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
cAba    := "OPS"
cTabela := "OPS ABERTAS - " + dtoc(MV_PAR01 - 1)

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

//OP,PRODUTO,EMISSAO,ENTREGA,QUANTIDADE,SETOR,STATUS,TIPOOP,BASECALC,AUTOR

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"FILIAL"      ,1,1,.F.) 
oExcel:AddColumn(cAba,cTabela,"NUMERO"      ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ITEM"        ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"SEQUENCIA"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"GRADE"       ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"USUARIO"     ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"PRODUTO"     ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DESCRICAO"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"LOCAL"       ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"QUANT"       ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"Q ENTREGUE"  ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"OBSERVACAO"  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"VALOR"       ,3,2,.F.)
oExcel:AddColumn(cAba,cTabela,"EMISSAO"     ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"PREVISAO"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"REQUISICAO"  ,3,2,.F.)
oExcel:AddColumn(cAba,cTabela,"DEV"         ,3,2,.F.)
oExcel:AddColumn(cAba,cTabela,"PRO"         ,3,2,.F.)
oExcel:AddColumn(cAba,cTabela,"ULT_APONT"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"SALDO"       ,3,2,.F.)

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

nCount := 0

While (cAlias)->(!eof())

    nCount ++

    IncProc("Atualizando registro ... " + cvaltochar(nCount) + " de " + cvaltochar(nTotalReg))
 
    // Criação de Linhas 
    oExcel:AddRow(cAba,cTabela, { (cAlias)->C2_FILIAL,;
                                  (cAlias)->C2_NUM,; 
                                  (cAlias)->C2_ITEM,; 
                                  (cAlias)->C2_SEQUEN,;
                                  (cAlias)->C2_GRADE,;
                                  USRRETNAME((cAlias)->C2_BATUSR),;
                                  (cAlias)->C2_PRODUTO,;
                                  (cAlias)->DESCRI,;
                                  (cAlias)->C2_LOCAL,;
                                  (cAlias)->C2_QUANT,;
                                  (cAlias)->C2_QUJE,;
                                  (cAlias)->C2_OBS,;
                                  (cAlias)->C2_VINI1,;
                                  STOD((cAlias)->C2_EMISSAO),;
                                  STOD((cAlias)->C2_DATPRF),;
                                  (cAlias)->REQ,;
                                  (cAlias)->DEV,;
                                  (cAlias)->PRO,;
                                  (cAlias)->ULTIMOAPONTAMENTO,;
                                  (cAlias)->SALDO })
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
