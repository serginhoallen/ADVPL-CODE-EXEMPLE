#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWCOMMAND.CH"

/*/{Protheus.doc} KLLR002
Quantidade Produzida
- Filtro por data, produto, recurso

@type function
@author Rafael Scheibler
@since 09/01/2021
@version P12.1.25

@return char
/*/

User function KLLR002()

Local cPerg     := PadR("KLLR002",10)

Private nTotalReg := 0
Private aDados      := {}
Private cMailAdd    := ""

If Pergunte(cPerg,.T.)
    Processa({|| xProcApo()}, "Carregando dados ... " )
ENDIF

Return

//Processamento 
Static Function xProcApo()

Local cquery := ""
Local lIncSAPO := IIF(MV_PAR09 == 1,.T.,.F.)
Private cAlias  := GetNextAlias()

cQuery := "SELECT SH6.H6_OP OP,SH6.H6_PRODUTO PRODUTO,RTRIM(LTRIM(SB1.B1_DESC))DESCRICAO,SB1.B1_REVATU REVISAO,SH6.H6_DTAPONT DATA_APONTA,SH6.H6_OPERAC OPERACAO, "
cQuery += "       SH6.H6_QTDPROD QTDE_PROD,SH6.H6_QTDPERD QTDE_PERDA,SH6.H6_QTDPROD+SH6.H6_QTDPERD AS TOTAL, "
cQuery += "       SH6.H6_RECURSO RECURSO,RTRIM(LTRIM(SH1.H1_DESCRI)) NRECURSO,SH1.H1_ENDSER ENDERECO, SH6.H6_ROTOP ROTEIRO, SH6.H6_HORAFIN AS HORAFIN, SH6.H6_HORAINI AS HORAINI "

cQuery += "FROM "+RetSqlName("SH6")+" SH6 INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = SH6.H6_PRODUTO "
cQuery += "                INNER JOIN "+RetSqlName("SH1")+" SH1 ON SH1.H1_FILIAL = SH6.H6_FILIAL AND SH1.H1_CODIGO = SH6.H6_RECURSO "

cQuery += "WHERE SH6.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' AND SH1.D_E_L_E_T_ <> '*' "
cQuery += "AND SH6.H6_QTDPROD > 0"

cQuery += "AND SH6.H6_DTAPONT >= '"+DTOS(MV_PAR01)+"' AND SH6.H6_DTAPONT <= '"+DTOS(MV_PAR02)+"' "
cQuery += "AND SH6.H6_PRODUTO >= '"+MV_PAR03+"' AND SH6.H6_PRODUTO <= '"+MV_PAR04+"' "
cQuery += "AND SH6.H6_OP >= '"+MV_PAR05+"' AND SH6.H6_OP <= '"+MV_PAR06+"' "
cQuery += "AND SH6.H6_RECURSO >= '"+MV_PAR07+"'   AND SH6.H6_RECURSO <= '"+MV_PAR08+"' "
cQuery += "AND SH6.H6_HORAFIN >= '"+MV_PAR10+"'   AND SH6.H6_HORAFIN <= '"+MV_PAR11+"' "


if lIncSAPO
    cQuery += "UNION "

    cQuery += "SELECT SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN OP,SC2.C2_PRODUTO PRODUTO,RTRIM(LTRIM(SB1.B1_DESC))DESCRICAO,SB1.B1_REVATU REVISAO, SC2.C2_DATRF DATA_APONTA, 'XX' OPERACAO, "
    cQuery += "       SC2.C2_QUJE QTDE_PROD,SC2.C2_PERDA QTDE_PERDA,SC2.C2_QUJE+SC2.C2_PERDA AS TOTAL, "
    cQuery += "       'XXX.XX' RECURSO,'N?O CLASSIFICADO' NRECURSO,'N?O CLASSIFICADO' ENDERECO, SC2.C2_ROTEIRO ROTEIRO, ' ' AS HORAFIN, ' ' AS HORAINI "
        
    cQuery += "FROM "+RetSqlName("SC2")+" SC2 INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = SC2.C2_PRODUTO "
    cQuery += "WHERE SC2.D_E_L_E_T_ <> '*' AND SB1.D_E_L_E_T_ <> '*' "
    cQuery += "AND SC2.C2_QUJE > 0 AND SC2.C2_DATRF <> ' ' "
    cQuery += "AND SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN NOT IN (SELECT DISTINCT H6_OP FROM SH6010 WHERE D_E_L_E_T_ <> '*') "
    cQuery += "AND SC2.C2_DATRF >= '"+DTOS(MV_PAR01)+"' AND SC2.C2_DATRF <= '"+DTOS(MV_PAR02)+"' "
    cQuery += "AND SC2.C2_PRODUTO >= '"+MV_PAR03+"' AND SC2.C2_PRODUTO <= '"+MV_PAR04+"' "
    cQuery += "AND SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN >= '"+MV_PAR05+"' AND SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN <= '"+MV_PAR06+"' "
    //NAO HÁ FILTRO POR RECURSO
endif

cQuery += "ORDER BY DATA_APONTA,OPERACAO "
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
Local cEmissao := "De " + dTOC(MV_PAR01) + " ate " + dTOC(MV_PAR02) //DTOC(DATE()) + " - " + TIME()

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
cAba    := "QTDE"
cTabela := "QUANTIDADE PRODUZIDA - " + cEmissao

// Criação de nova aba 
oExcel:AddworkSheet(cAba)

// Criação de tabela
oExcel:AddTable (cAba,cTabela)

//OP,PRODUTO,EMISSAO,ENTREGA,QUANTIDADE,SETOR,STATUS,TIPOOP,BASECALC,AUTOR

// Criação de colunas 
oExcel:AddColumn(cAba,cTabela,"OP"         ,1,1,.F.) 
oExcel:AddColumn(cAba,cTabela,"PRODUTO"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DESCRICAO"  ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"REVISAO"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"DATA_APONTA",1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"OPERACAO"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"HORAINI"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"HORAFIN"    ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"QTDE_PROD"  ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"QTDE_PERDA" ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"TOTAL"      ,3,2,.F.) 

oExcel:AddColumn(cAba,cTabela,"RECURSO"    ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"NRECURSO"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"ENDERECO"   ,1,1,.F.)
oExcel:AddColumn(cAba,cTabela,"SETOR"      ,1,1,.F.)

oExcel:AddColumn(cAba,cTabela,"SETUP"      ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"TEMPO_UN"   ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"TEMPO_TOT"  ,3,2,.F.) 
oExcel:AddColumn(cAba,cTabela,"TEMPO_TOT_SETUP"  ,3,2,.F.) 

DBSelectArea(cAlias)
(cAlias)->(DBGotop())

nCount := 0

While (cAlias)->(!eof())

    nCount ++

    IncProc("Atualizando registro ... " + cvaltochar(nCount) + " de " + cvaltochar(nTotalReg))

    _cSetor   := xSetor((cAlias)->RECURSO)
    
    //Preenche dados de Roteiro - Tempos
    DbSelectArea("SG2")
    DbSetOrder(1) //G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
    DBSeek(xFilial("SG2")+(cAlias)->PRODUTO+(cAlias)->ROTEIRO+(cAlias)->OPERACAO)

    //Se o parâmetro MV_TPHR estiver com o valor N, o Sistema identificará a quantidade indicada na estrutura como Normal, e fará a conversão para centesimal ao empenhar.
    //Se o parâmetro MV_TPHR estiver com o valor C, o Sistema identificará a quantidade indicada na estrutura como Centesimal e não fará a conversão.
    _nSetup := SG2->G2_SETUP
    _nTemOr := SG2->G2_TEMORI
    _nTTot  := _nTemOr * (cAlias)->TOTAL
 
    // Criação de Linhas 
    oExcel:AddRow(cAba,cTabela, { (cAlias)->OP,;
                                  (cAlias)->PRODUTO,; 
                                  (cAlias)->DESCRICAO,; 
                                  (cAlias)->REVISAO,; 
                                  STOD((cAlias)->DATA_APONTA),;
                                  (cAlias)->OPERACAO,; 
                                  (cAlias)->HORAINI,;
                                  (cAlias)->HORAFIN,;
                                  (cAlias)->QTDE_PROD,; 
                                  (cAlias)->QTDE_PERDA,; 
                                  (cAlias)->TOTAL,; 
                                  (cAlias)->RECURSO,; 
                                  (cAlias)->NRECURSO,; 
                                  (cAlias)->ENDERECO,;
                                  _cSetor,;
                                  _nSetup,;
                                  _nTemOr,;
                                  _nTTot,;
                                  _nSetup + _nTTot })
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


//Rotina para definir Setor - Qualidade
Static Function xSetor(_cRecurso)

Local cRet := ""

DO CASE

    CASE SubStr(_cRecurso, 1, 1) == "1"
        cRet := "SOLDA"
    CASE SubStr(_cRecurso, 1, 2) == "20" .OR. SubStr(_cRecurso, 1, 2) == "21" .OR. SubStr(_cRecurso, 1, 2) == "28"
        cRet := "CORTE"
    CASE SubStr(_cRecurso, 1, 2) == "24"
        cRet := "USINAGEM"
    CASE SubStr(_cRecurso, 1, 2) == "25"
        cRet := "SOLDA VIGA"
    CASE SubStr(_cRecurso, 1, 2) == "26"
        cRet := "DOBRA"
    CASE SubStr(_cRecurso, 1, 1) == "4"
        cRet := "MONTAGEM"
        CASE SubStr(_cRecurso, 1, 1) == "5"
        cRet := "USINAGEM"
    CASE SubStr(_cRecurso, 1, 2) == "60" .OR. SubStr(_cRecurso, 1, 2) == "61" .OR. SubStr(_cRecurso, 1, 2) == "62" .OR. SubStr(_cRecurso, 1, 1) == "8"
        cRet := "PINTURA"
    CASE SubStr(_cRecurso, 1, 2) == "64" .OR. SubStr(_cRecurso, 1, 1) == "7"
        cRet := "DOBRA"
    CASE SubStr(_cRecurso, 1, 2) == "90"
        cRet := "SERVICO EXTERNO"
    CASE SubStr(_cRecurso, 1, 2) == "93"
        cRet := "EXPEDICAO"
    CASE SubStr(_cRecurso, 1, 2) == "95"
        cRet := "FERRAMENTARIA"
    OTHERWISE
        cRet := "NAO CLASSIFICADO"
ENDCASE

Return cRet
