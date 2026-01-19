#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLR003
Busca Estrutura e filhos ...

@type function
@author Rafael Scheibler
@since 08/10/2021
@version P12.1.25

@return nil
/*/
User Function KLLR003

Local aParamBox  := {}
Local cCodigo := Space(TamSx3("B1_COD")[ 1 ])

Private cAlias  := GetNextAlias()
Private aDados  := {}
Private nTotalReg

    aAdd(aParamBox,{1,"Produto PAI" , cCodigo  ,"@!"   ,"ExistCPO('SB1')","SB1","",50,.T.})

    If !ParamBox(aParamBox, "Informe os parâmetros")
        Return
    ENDIF

    cQuery := "SELECT LEVEL,RPAD(' ', LEVEL*5 - 5) || SG1.G1_COMP||RTRIM(SB1.B1_DESC) AS PATH,SG1.G1_REVFIM AS REVFIM,SB1.B1_COD,SG1.G1_COD,SB1X.B1_DESC, "
    cQuery += " NVL((SELECT SUM(SG2.G2_TEMORI) G2_TEMORI  "
    cQuery += "FROM "+RetSqlName("SG2")+" SG2 INNER JOIN "+RetSqlName("SB1")+" SB1A ON SB1A.B1_COD = SG2.G2_PRODUTO AND SB1A.B1_OPERPAD = SG2.G2_CODIGO  "
    cQuery += "WHERE SG2.G2_FILIAL = SG1.G1_FILIAL "
    cQuery += "AND SG2.G2_PRODUTO = SG1.G1_COMP "
    cQuery += "AND SG2.D_E_L_E_T_ <> '*'  AND SB1A.D_E_L_E_T_ <> '*'),0) AS TEMPO "
    
    cQuery += "FROM "+RetSqlName("SG1")+" SG1 INNER JOIN "+RetSqlName("SB1")+" SB1 ON SG1.G1_COMP = SB1.B1_COD  "
    cQuery += "                INNER JOIN "+RetSqlName("SB1")+" SB1X ON SG1.G1_COD = SB1X.B1_COD "
                
    cQuery += "WHERE SG1.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' AND SB1X.D_E_L_E_T_ <> '*' "
    cQuery += "AND SG1.G1_REVFIM = SB1X.B1_REVATU "
    cQuery += "AND SG1.G1_FIM >= '"+DTOS(dDataBase)+"' "

    cQuery += "CONNECT BY PRIOR SG1.G1_COMP = SG1.G1_COD "
    cQuery += "START WITH SG1.G1_COD = '"+MV_PAR01+"' "

    DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), cAlias, .F., .F. )
    (cAlias)->(DbGoTop())

    nTotalReg := Contar(cAlias, "!EOF()")
    (cAlias)->(DbGoTop())

    While (cAlias)->(!eof())

        cNivel   := CVALTOCHAR((cAlias)->LEVEL)
        cPath    := REPLICATE( '- ', (cAlias)->LEVEL - 1 ) + ALLTRIM(((cAlias)->PATH))
        cRevisao := (cAlias)->REVFIM
        cCompon  := (cAlias)->B1_COD
        cPai     := (cAlias)->G1_COD
        cDescri  := (cAlias)->B1_DESC
        nTempo   := (cAlias)->TEMPO

        aadd(adados,{cNivel,cPath,cRevisao,cCompon,cPai,cDescri,nTempo})
        (cAlias)->(dbskip())
    ENDDO
    
    nTotalReg := len(aDados)
    ProcRegua(nTotalReg)

    IF len(adados) > 0 .and. nTotalReg <= 1048576
        ExpExcel()
    elseif len(aDados) > 0 .and. nTotalReg > 1048576
        MsgAlert("Consulta excede o número máximo de linhas do Excel!","PROCESSO ABORTADO")
    elseif len(aDados) == 0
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

Local i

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
cAba    := "TEMPOS"
cTabela := "TEMPOS - " + MV_PAR01

// Criação de nova aba 
oExcel:AddworkSheet(cAba)
oExcel:SetFont("Courier")

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

//OP,PRODUTO,EMISSAO,ENTREGA,QUANTIDADE,SETOR,STATUS,TIPOOP,BASECALC,AUTOR

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"NIVEL"       ,1,1,.F.) 
oExcel:AddColumn(cAba,cTabela,"COMPONTEN"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"REVISAO"     ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"COD.PAI"     ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DESCR PAI"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"D1_FORNECE"  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"TEMPO"       ,3,2,.F.)

for i:=1 to len(aDados)
    IncProc("Atualizando registro ... " + cvaltochar(i) + " de " + cvaltochar(nTotalReg))
    oExcel:AddRow(cAba,cTabela,{ adados[i,1],adados[i,2],adados[i,3],adados[i,4],adados[i,5],adados[i,6],adados[i,7]})
Next i

IncProc()

If !Empty(oExcel:aWorkSheet)

    oExcel:Activate()
    oExcel:GetXMLFile(cArquivo)

    CpyS2T("\SYSTEM\"+cArquivo, cPath)
    
    oExcelApp := MsExcel():New()
    oExcelApp:WorkBooks:Open(cPath+cArquivo) // Abre a planilha
    oExcelApp:SetVisible(.T.)

EndIf

Return
