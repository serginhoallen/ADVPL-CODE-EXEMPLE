#INCLUDE "Protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "rwmake.ch"

//Legendas
Static oBmpVerde    := LoadBitmap( GetResources(), "BR_VERDE")
Static oBmpVermelho := LoadBitmap( GetResources(), "BR_VERMELHO")
Static oBmpPreto    := LoadBitmap( GetResources(), "BR_PRETO")

/*/{Protheus.doc} xMT120DT
Rotina que faz a alteração de Data CQ e Data Entrega conforme solicitação 
COMPRAS.

@author  Rafael Scheibler
@since   04/10/2021
@version P12.1.25

@return
/*/

User Function xMT120DT()

Local aArea := GetArea()

Private cFilSC7 := SC7->C7_FILIAL 
Private cPedido := SC7->C7_NUM
Private cUserPC := SC7->C7_USER

//Objetos da Janela
Private oDlgPvt
Private oMsGetSC7
Private aHeadSC7 := {}
Private aColsSC7 := {}
Private oBtnSalv
Private oBtnFech
Private oBtnLege

//Tamanho da Janela
Private    nJanLarg    := 1205
Private    nJanAltu    := 500

//Fontes
Private    cFontUti   := "Tahoma"
Private    oFontAno   := TFont():New(cFontUti,,-38)
Private    oFontSub   := TFont():New(cFontUti,,-20)
Private    oFontSubN  := TFont():New(cFontUti,,-20,,.T.)
Private    oFontBtn   := TFont():New(cFontUti,,-14)

    IF RetCodUsr() <> alltrim(cUserPC)
        MsgInfo("Você não tem permissão para executar esta alteração!", "INFORMAÇÃO")
        Return
    ENDIF
     
    //Criando o cabeçalho da Grid
    //              Título               Campo          Máscara     Tamanho                     Decimal Valid   Usado   Tipo    F3      Combo
    aAdd(aHeadSC7, {""                  ,"XX_COR"       , "@BMP"    ,002                        , 0     ,".F."  ,"   "  , "C"   , ""    ,"V",     "",      "",        "", "V"})
    aAdd(aHeadSC7, {"Item"              ,"C7_ITEM"      , "!@"      ,TamSX3("C7_ITEM")[01]      , 0     ,".T."  ,".T."  , "C"   , ""    ,""} )
    aAdd(aHeadSC7, {"Produto"           ,"C7_PRODUTO"   , "!@"      ,TamSX3("C7_PRODUTO")[01]   , 0     ,".T."  ,".T."  , "C"   , ""    ,""} )
    aAdd(aHeadSC7, {"Descricao"         ,"C7_DESCRI"    , "!@"      ,TamSX3("C7_DESCRI")[01]    , 0     ,".T."  ,".T."  , "C"   , ""    ,""} )
    aAdd(aHeadSC7, {"Un. Medida"        ,"C7_UM"        , "!@"      ,TamSX3("C7_UM")[01]        , 0     ,".T."  ,".T."  , "C"   , ""    ,""} )
    
    //CAMPOS QUANTIDADE
    aAdd(aHeadSC7, {"Quantidade"        ,"C7_QUANT"     , PesqPict("SC7","C7_QUANT") , TamSX3("C7_QUANT")[01] , TamSX3("C7_QUANT")[02]  ,".T."  ,".T."  , "N"   , ""    ,""} )

    //CAMPOS DE DATADAS
    aAdd(aHeadSC7, {"Data Entrega"      ,"XX_DATPRF"    , ""        , 008                       , 000   ,"U_xSC7DPRF()"  ,".T."  , "D"   , ""    ,""} )
    aAdd(aHeadSC7, {"Data Ini. CQ"      ,"XX_DINICQ"    , ""        , 008                       , 000   ,"U_xSC7DINC()"  ,".T."  , "D"   , ""    ,""} )

    aAdd(aHeadSC7, {"SC7 Recno"         ,"XX_RECNO"     , ""        ,  010  , 0     ,".T."  ,".T."  , "N"   , ""    ,""} )
 
    Processa({|| fCarAcols(cFilSC7,cPedido)}, "Processando")

    _cTitulo := "ITENS PEDIDO " + cPedido
 
    //Criação da tela com os dados que serão informados
    DEFINE MSDIALOG oDlgPvt TITLE _cTitulo FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL

        //Labels gerais
        @ 004, 003 SAY "KLL"                SIZE 200, 030 FONT oFontAno  OF oDlgPvt COLORS RGB(149,179,215) PIXEL
        @ 004, 050 SAY "Pedido de Vendas"   SIZE 200, 030 FONT oFontSub  OF oDlgPvt COLORS RGB(031,073,125) PIXEL
        @ 014, 050 SAY "Data de Entrega"    SIZE 200, 030 FONT oFontSubN OF oDlgPvt COLORS RGB(031,073,125) PIXEL
         
        //Botões
        @ 006, (nJanLarg/2-001)-(0052*01) BUTTON oBtnFech  PROMPT "Fechar"        SIZE 050, 018 OF oDlgPvt ACTION (oDlgPvt:End())                               FONT oFontBtn PIXEL
        @ 006, (nJanLarg/2-001)-(0052*02) BUTTON oBtnLege  PROMPT "Legenda"       SIZE 050, 018 OF oDlgPvt ACTION (fLegenda())                                  FONT oFontBtn PIXEL
        @ 006, (nJanLarg/2-001)-(0052*03) BUTTON oBtnSalv  PROMPT "Salvar"        SIZE 050, 018 OF oDlgPvt ACTION (fSalvar())                                   FONT oFontBtn PIXEL
         
        //Grid dos grupos
        oMsGetSC7 := MsNewGetDados():New(   029,;                               //nTop      - Linha Inicial
                                            003,;                               //nLeft     - Coluna Inicial
                                            (nJanAltu/2)-3,;                    //nBottom   - Linha  Final
                                            (nJanLarg/2)-3,;                    //nRight    - Coluna Final
                                            GD_UPDATE,; //GD_INSERT + GD_UPDATE + GD_DELETE,; nStyle    - Estilos para edição da Grid (GD_INSERT = Inclusão de Linha; GD_UPDATE = Alteração de Linhas; GD_DELETE = Exclusão de Linhas)
                                            "AllwaysTrue()",;                   //cLinhaOk  - Validação da linha
                                            ,;                                  //cTudoOk   - Validação de todas as linhas
                                            "",;                                //cIniCpos  - Função para inicialização de campos
                                            {"XX_DATPRF","XX_DINICQ"},;                      //aAlter    - Colunas que podem ser alteradas
                                            ,;                                  //nFreeze   - Número da coluna que será congelada
                                            9999,;                              //nMax      - Máximo de Linhas
                                            ,;                                  //cFieldOK  - Validação da coluna
                                            ,;                                  //cSuperDel - Validação ao apertar '+'
                                            ,;                                  //cDelOk    - Validação na exclusão da linha
                                            oDlgPvt,;                           //oWnd      - Janela que é a dona da grid
                                            aHeadSC7,;                          //aHeader   - Cabeçalho da Grid
                                            aColsSC7)                           //aCols     - Dados da Grid
         
    ACTIVATE MSDIALOG oDlgPvt CENTERED
     
    RestArea(aArea)
Return
 
/*------------------------------------------------*
 | Func.: fCarAcols                               |
 | Desc.: Função que carrega o aCols              |
 *------------------------------------------------*/
 
Static Function fCarAcols(_cFil,_cPed)

    Local aArea  := GetArea()
    Local cQry   := ""
    Local nAtual := 0
    Local nTotal := 0
    Local oBmpAux
     
    //Seleciona dados do documento de entrada
    cQry := " SELECT C7_NUM,C7_ITEM,C7_PRODUTO,C7_DESCRI,C7_UM,C7_QUANT,C7_QUJE,C7_EMISSAO,C7_DATPRF,C7_DINICQ,C7_RESIDUO,R_E_C_N_O_ "+ CRLF
    cQry += " FROM "+RetSqlName("SC7")+" WHERE D_E_L_E_T_ <> '*' "+ CRLF
    cQry += "  AND C7_FILIAL = '"+_cFil+"' AND C7_NUM = '"+_cPed+"' " + CRLF
    cQry += "ORDER BY C7_NUM,C7_ITEM "

    DbUseArea(.T.,"TOPCONECT",TcGenQry(,,cQry),"QRY_SC7",.F.,.F.)
    TCSetField( "QRY_SC7", "C7_DATPRF" , "D", 8, 0 )
    TCSetField( "QRY_SC7", "C7_DINICQ" , "D", 8, 0 )

    //Setando o tamanho da régua
    Count To nTotal
    ProcRegua(nTotal)
     
    //Enquanto houver dados
    QRY_SC7->(DbGoTop())

    While ! QRY_SC7->(EoF())
     
        //Atualizar régua de processamento
        nAtual++
        IncProc("Adicionando " + Alltrim(QRY_SC7->C7_ITEM) + " (" + cValToChar(nAtual) + " de " + cValToChar(nTotal) + ")...")
         
        //Definindo a legenda padrão como preto
        oBmpAux := oBmpPreto

        DO CASE
            CASE QRY_SC7->C7_RESIDUO == 'S'
                oBmpAux := oBmpVermelho

            CASE QRY_SC7->C7_RESIDUO <> 'S' .AND. QRY_SC7->C7_QUJE >= QRY_SC7->C7_QUANT
                oBmpAux := oBmpVermelho
            /*
            CASE lExpressaoN
                Commandos
            */

            OTHERWISE
                oBmpAux := oBmpVerde

        ENDCASE
         
        //Adiciona o item no aCols
        aAdd(aColsSC7, {oBmpAux,QRY_SC7->C7_ITEM,QRY_SC7->C7_PRODUTO,QRY_SC7->C7_DESCRI,QRY_SC7->C7_UM,QRY_SC7->C7_QUANT,QRY_SC7->C7_DATPRF,QRY_SC7->C7_DINICQ,QRY_SC7->R_E_C_N_O_,.F.})
        
        QRY_SC7->(DbSkip())
    EndDo

    QRY_SC7->(DbCloseArea())
     
    RestArea(aArea)
Return
 
/*--------------------------------------------------------*
 | Func.: fLegenda                                        |
 | Desc.: Função que mostra uma descrição das legendas    |
 *--------------------------------------------------------*/
 
Static Function fLegenda()
    Local aLegenda := {}
     
    aAdd(aLegenda, {"BR_PRETO",    "Sem Classificação"})    

    aAdd(aLegenda, {"BR_VERDE",    "LIVRE ALTERAÇÃO"})
    aAdd(aLegenda, {"BR_VERMELHO", "BLOQ. ALTERAÇÃO"})
     
    BrwLegenda("Grupo de Produtos", "Legenda", aLegenda)
Return
 
/*--------------------------------------------------------*
 | Func.: fSalvar                                         |
 | Desc.: Função que percorre as linhas e faz a gravação  |
 *--------------------------------------------------------*/
 
Static Function fSalvar()

    Local aColsAux := oMsGetSC7:aCols

    Local nPosDPRF  := aScan(aHeadSC7, {|x| Alltrim(x[2]) == "XX_DATPRF"})
    Local nPosINIC  := aScan(aHeadSC7, {|x| Alltrim(x[2]) == "XX_DINICQ"})
    Local nPosRec  := aScan(aHeadSC7, {|x| Alltrim(x[2]) == "XX_RECNO"})

    Local nLinha   := 0
     
    DbSelectArea('SC7')
     
    //Percorrendo todas as linhas
    For nLinha := 1 To Len(aColsAux)
     
        If aColsAux[nLinha][nPosRec] != 0
            
            SC7->(DbGoTo(aColsAux[nLinha][nPosRec]))

            IF aColsAux[nLinha,1] <> oBmpVermelho
                Reclock("SC7",.f.)
                    SC7->C7_DATPRF := aColsAux[nLinha][nPosDPRF]
                    SC7->C7_DINICQ := aColsAux[nLinha][nPosINIC]
                MsUnlock()
            ENDIF

        EndIf
         
    Next
     
    MsgInfo("Alterações finalizadas!", "Atenção")
    oDlgPvt:End()
Return


//Rotina que valida o campo C7_DATPRF
User Function xSC7DPRF()

Local lRet   := .f.
Local nPosRec  := aScan(aHeadSC7, {|x| Alltrim(x[2]) == "XX_RECNO"})

    DBSelectArea("SC7")
    SC7->(DBGoto(aCols[n,nPosRec]))

    IF SC7->C7_RESIDUO == "S"
        MsgAlert("Item eliminado por resíduo. Alteração não permitida!", "ATENÇÃO")
    ELSEIF SC7->C7_RESIDUO <> "S" .AND. SC7->C7_QUJE >= SC7->C7_QUANT
        MsgAlert("Item já atendido!", "ATENÇÃO")
    ELSE
        IF XX_DATPRF >= Date()
            lRet := .t.
        ELSE
            MsgAlert("Data inválida. Verifique!", "ATENÇÃO")
        ENDIF
    ENDIF

Return lRet

//Rotina que valida o campo C7_DINICQ
User Function xSC7DINC()

Local lRet   := .f.
Local nPosRec  := aScan(aHeadSC7, {|x| Alltrim(x[2]) == "XX_RECNO"})

    DBSelectArea("SC7")
    SC7->(DBGoto(aCols[n,nPosRec]))

    IF SC7->C7_RESIDUO == "S"
        MsgAlert("Item eliminado por resíduo. Alteração não permitida!", "ATENÇÃO")
    ELSEIF SC7->C7_RESIDUO <> "S" .AND. SC7->C7_QUJE >= SC7->C7_QUANT
        MsgAlert("Item já atendido!", "ATENÇÃO")
    ELSE
        IF XX_DINICQ >= Date()
            lRet := .t.
        ELSE
            MsgAlert("Data inválida. Verifique!", "ATENÇÃO")
        ENDIF
    ENDIF

Return lRet
