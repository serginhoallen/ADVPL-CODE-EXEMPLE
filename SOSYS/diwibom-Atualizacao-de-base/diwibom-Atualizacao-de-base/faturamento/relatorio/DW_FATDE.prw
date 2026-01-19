//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"
    
//Constantes
#Define STR_PULA        Chr(13)+Chr(10)
    
/*/{Protheus.doc} dw_fatde
Relatório - Faturamento X Regra de Descont
@author zReport

@since 28/01/2020
@version 1.0
    @example
    u_dw_fatde()
    @obs Função gerada pelo zReport()
/*/
    
User Function DW_FATDE()
    Local aArea   := GetArea()
    Local oReport
    Local lEmail  := .F.
    Local cPara   := ""
    Private cPerg := ""
    
    //Definições da pergunta
    cPerg := "DW_FATDE"
    
    //Se a pergunta não existir, zera a variável
    DbSelectArea("SX1")
    SX1->(DbSetOrder(1)) //X1_GRUPO + X1_ORDEM
    If ! SX1->(DbSeek(cPerg))
        cPerg := Nil
    EndIf
    
    //Cria as definições do relatório
    oReport := fReportDef()
    
    //Será enviado por e-Mail?
    If lEmail
        oReport:nRemoteType := NO_REMOTE
        oReport:cEmail := cPara
        oReport:nDevice := 3 //1-Arquivo,2-Impressora,3-email,4-Planilha e 5-Html
        oReport:SetPreview(.F.)
        oReport:Print(.F., "", .T.)
    //Senão, mostra a tela
    Else
        oReport:PrintDialog()
    EndIf
    
    RestArea(aArea)
Return
    
/*-------------------------------------------------------------------------------*
 | Func:  fReportDef                                                             |
 | Desc:  Função que monta a definição do relatório                              |
 *-------------------------------------------------------------------------------*/
    
Static Function fReportDef()
    Local oReport
    Local oSectDad := Nil
    Local oBreak := Nil
    Local oFunTot1 := Nil
    Local oFunTot2 := Nil
    
    //Criação do componente de impressão
    oReport := TReport():New(    "dw_fatde",;        //Nome do Relatório
                                "Faturamento X Regra de Descont",;        //Título
                                cPerg,;        //Pergunte ... Se eu defino a pergunta aqui, será impresso uma página com os parâmetros, conforme privilégio 101
                                {|oReport| fRepPrint(oReport)},;        //Bloco de código que será executado na confirmação da impressão
                                )        //Descrição
    oReport:SetTotalInLine(.F.)
    oReport:lParamPage := .F.
    oReport:oPage:SetPaperSize(12) //Folha A4
    oReport:SetPortrait()
    
    //Criando a seção de dados
    oSectDad := TRSection():New(    oReport,;        //Objeto TReport que a seção pertence
                                    "Dados",;        //Descrição da seção
                                    {"QRY_AUX"})        //Tabelas utilizadas, a primeira será considerada como principal da seção
    oSectDad:SetTotalInLine(.F.)  //Define se os totalizadores serão impressos em linha ou coluna. .F.=Coluna; .T.=Linha
    
    //Colunas do relatório
    TRCell():New(oSectDad, "COD", "QRY_AUX", "Desc.Modalid", /*Picture*/, 6, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    TRCell():New(oSectDad, "CLIENTE", "QRY_AUX", "Cliente", /*Picture*/, 40, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    TRCell():New(oSectDad, "CIDADE", "QRY_AUX", "Cidade", /*Picture*/, 29, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    TRCell():New(oSectDad, "ROTA", "QRY_AUX", "Rota", /*Picture*/, 6, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    TRCell():New(oSectDad, "NF", "QRY_AUX", "N.Fiscal", /*Picture*/, 9, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    TRCell():New(oSectDad, "EMISSA", "QRY_AUX", "Emissao", /*Picture*/, 12, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    TRCell():New(oSectDad, "TOTAL_NF", "QRY_AUX", "Total_Liq_Nf", /*Picture*/, 12, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    TRCell():New(oSectDad, "DESCONTO", "QRY_AUX", "Total Desconto", /*Picture*/, 12, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    TRCell():New(oSectDad, "PERC_DESC", "QRY_AUX", "Perc_desc", /*Picture*/, 8, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
    
    //Totalizadores
    oFunTot1 := TRFunction():New(oSectDad:Cell("TOTAL_NF"),,"SUM",,,/*cPicture*/)
    oFunTot1:SetEndReport(.F.)
    oFunTot2 := TRFunction():New(oSectDad:Cell("DESCONTO"),,"SUM",,,/*cPicture*/)
    oFunTot2:SetEndReport(.F.)
Return oReport
    
/*-------------------------------------------------------------------------------*
 | Func:  fRepPrint                                                              |
 | Desc:  Função que imprime o relatório                                         |
 *-------------------------------------------------------------------------------*/
    
Static Function fRepPrint(oReport)
    Local aArea    := GetArea()
    Local cQryAux  := ""
    Local oSectDad := Nil
    Local nAtual   := 0
    Local nTotal   := 0
    
    //Pegando as seções do relatório
    oSectDad := oReport:Section(1)
    
    //Montando consulta de dados
    cQryAux := ""
    cQryAux += "SELECT MAX(A1_COD) COD, MAX(A1_NOME) CLIENTE, MAX(A1_MUN) CIDADE, MAX(A1_VEND) ROTA, MAX(D2_DOC) NF,"        + STR_PULA
    cQryAux += "	   MAX(CONVERT(DATE,D2_EMISSAO)) EMISSA, SUM(D2_TOTAL) TOTAL_NF, SUM(D2_DESCON) DESCONTO, MAX(C5_DESC4) PERC_DESC"        + STR_PULA
    cQryAux += "  FROM SD2010 SD2"        + STR_PULA
    cQryAux += "  INNER JOIN SC5010 SC5 ON SC5.D_E_L_E_T_ ='' AND C5_NUM = D2_PEDIDO"        + STR_PULA
    cQryAux += "  INNER JOIN SA1010 SA1 ON SA1.D_E_L_E_T_ ='' AND A1_COD = D2_CLIENTE"        + STR_PULA
    cQryAux += "  WHERE SD2.D_E_L_E_T_ = ''"        + STR_PULA
    cQryAux += "	AND D2_EMISSAO BETWEEN '"+DTOS(MV_PAR01)+"' and '"+DTOS(MV_PAR02)+"'"  + STR_PULA
    cQryAux += "	AND A1_COD BETWEEN '"+MV_PAR03+"' and '"+MV_PAR04+"'"  + STR_PULA
    cQryAux += "	AND A1_VEND BETWEEN '"+MV_PAR05+"' and '"+MV_PAR06+"'"  + STR_PULA
    cQryAux += "    AND D2_DESCON > 0 "        + STR_PULA
    cQryAux += "    AND C5_DESC4 > 0"        + STR_PULA
    cQryAux += " GROUP BY D2_EMISSAO, A1_VEND, A1_NOME, D2_DOC "        + STR_PULA
    cQryAux += " ORDER BY D2_EMISSAO, A1_VEND, A1_NOME, D2_DOC "        + STR_PULA
    cQryAux := ChangeQuery(cQryAux)

    //Executando consulta e setando o total da régua
    TCQuery cQryAux New Alias "QRY_AUX"
    Count to nTotal
    oReport:SetMeter(nTotal)
    
    //Enquanto houver dados
    oSectDad:Init()
    QRY_AUX->(DbGoTop())
    While ! QRY_AUX->(Eof())
        //Incrementando a régua
        nAtual++
        oReport:SetMsgPrint("Imprimindo registro "+cValToChar(nAtual)+" de "+cValToChar(nTotal)+"...")
        oReport:IncMeter()
        
        //Imprimindo a linha atual
        oSectDad:PrintLine()
        
        QRY_AUX->(DbSkip())
    EndDo
    oSectDad:Finish()
    QRY_AUX->(DbCloseArea())
    
    RestArea(aArea)
Return
