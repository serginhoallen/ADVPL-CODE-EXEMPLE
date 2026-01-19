//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"
 
//Legendas
Static oBmpVerde    := LoadBitmap( GetResources(), "BR_VERDE")
Static oBmpVermelho := LoadBitmap( GetResources(), "BR_VERMELHO")
Static oBmpPreto    := LoadBitmap( GetResources(), "BR_PRETO")
 
/*/{Protheus.doc} zMsNew
Função para ver os grupos de produto
@author Atilio
@since 07/04/2019
@version 1.0
@type function
/*/
 
User Function KLLCSLD2()

Local aArea := GetArea()

//Objetos da Janela
Private oDlgPvt
Private oMsGetSBM
Private aHead := {}
Private aColsSBM := {}
Private oBtnFech
Private oBtnLege

//Tamanho da Janela
Private    nJanLarg    := 700
Private    nJanAltu    := 500

//Fontes
Private    cFontUti   := "Tahoma"
Private    oFontAno   := TFont():New(cFontUti,,-38)
Private    oFontSub   := TFont():New(cFontUti,,-20)
Private    oFontSubN  := TFont():New(cFontUti,,-20,,.T.)
Private    oFontBtn   := TFont():New(cFontUti,,-14)
    
//Criando o cabeçalho da Grid
//              Título      Campo       Máscara               Tamanho                   Decimal Valid   Usado   Tipo    F3      Combo
aAdd(aHead, {""          , "XCOR"    , "@BMP"              , 002                     , 0     ,""     ,"   "  , "C"   , ""    ,"V"    ,"" ,"" ,"" , "V"})
aAdd(aHead, {"Produto"   , "PRODUTO" , "@!"                , TamSX3("C6_PRODUTO")[01], 0     ,""     ,".T."  , "C"   , ""    ,""} )
aAdd(aHead, {"Descrição" , "DESCRI"  , "@!"                , TamSX3("B1_DESC")[01]   , 0     ,""     ,".T."  , "C"   , ""    ,""} )
aAdd(aHead, {"Pedido"    , "PEDIDO"  , "@!"                , TamSX3("C6_PEDIDO")[01] , 0     ,""     ,".T."  , "C"   , ""    ,""} )
aAdd(aHead, {"Entrega"   , "ENTREGA" , "@!"                , 008                     , 0     ,""     ,".T."  , "C"   , ""    ,""} )
aAdd(aHead, {"Qtd. Venda", "QTDVEN"  , "@E 999,999,999.99" , 014                     , 0     ,""     ,".T."  , "N"   , ""    ,""} )
aAdd(aHead, {"Saldo"     , "SALDO"   , "@E 999,999,999.99" , 014                     , 0     ,""     ,".T."  , "N"   , ""    ,""} )

Processa({|| fCarAcols()}, "Processando")

//Criação da tela com os dados que serão informados
DEFINE MSDIALOG oDlgPvt TITLE "Grupos de Produto" FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
    //Labels gerais
    @ 004, 003 SAY "TST"                SIZE 200, 030 FONT oFontAno  OF oDlgPvt COLORS RGB(149,179,215) PIXEL
    @ 004, 050 SAY "Listagem de"        SIZE 200, 030 FONT oFontSub  OF oDlgPvt COLORS RGB(031,073,125) PIXEL
    @ 014, 050 SAY "Grupos de Produtos" SIZE 200, 030 FONT oFontSubN OF oDlgPvt COLORS RGB(031,073,125) PIXEL
        
    //Botões
    @ 006, (nJanLarg/2-001)-(0067*01) BUTTON oBtnFech  PROMPT "Fechar"        SIZE 065, 018 OF oDlgPvt ACTION (oDlgPvt:End())                               FONT oFontBtn PIXEL
    @ 006, (nJanLarg/2-001)-(0067*02) BUTTON oBtnLege  PROMPT "Legenda"       SIZE 065, 018 OF oDlgPvt ACTION (fLegenda())                                  FONT oFontBtn PIXEL
        
    //Grid dos grupos
    oMsGetSBM := MsNewGetDados():New(   029,;                //nTop      - Linha Inicial
                                        003,;                //nLeft     - Coluna Inicial
                                        (nJanAltu/2)-3,;     //nBottom   - Linha Final
                                        (nJanLarg/2)-3,;     //nRight    - Coluna Final
                                        ,;                   //nStyle    - Estilos para edição da Grid (GD_INSERT = Inclusão de Linha; GD_UPDATE = Alteração de Linhas; GD_DELETE = Exclusão de Linhas)
                                        "AllwaysTrue()",;    //cLinhaOk  - Validação da linha
                                        ,;                   //cTudoOk   - Validação de todas as linhas
                                        "",;                 //cIniCpos  - Função para inicialização de campos
                                        {},;                 //aAlter    - Colunas que podem ser alteradas
                                        ,;                   //nFreeze   - Número da coluna que será congelada
                                        9999,;               //nMax      - Máximo de Linhas
                                        ,;                   //cFieldOK  - Validação da coluna
                                        ,;                   //cSuperDel - Validação ao apertar '+'
                                        ,;                   //cDelOk    - Validação na exclusão da linha
                                        oDlgPvt,;            //oWnd      - Janela que é a dona da grid
                                        aHead,;           //aHeader   - Cabeçalho da Grid
                                        aColsSBM)            //aCols     - Dados da Grid
    oMsGetSBM:lActive := .F.
        
ACTIVATE MSDIALOG oDlgPvt CENTERED
    
RestArea(aArea)

Return
 
/*------------------------------------------------*
 | Func.: fCarAcols                               |
 | Desc.: Função que carrega o aCols              |
 *------------------------------------------------*/
 
Static Function fCarAcols()

Local aArea  := GetArea()
Local cQry   := ""
Local cINQry := xInQry() //Busca o nro dos pedidos para cláusula IN

Local cTmpC6   := GetNextAlias()
Local cProdAnt := ""

Local nAtual := 0
Local nTotal := 0
Local oBmpAux
    
//Seleciona dados do documento de entrada
cQry := " SELECT C6_PRODUTO,C6_NUM,C6_ENTREG,C6_QTDVEN "
cQry += " FROM "+RetSqlName("SC6")+" "
cQry += " WHERE D_E_L_E_T_ <> '*' "
cQry += " AND C6_NUM IN ("+cINQry+")
cQry += " ORDER BY C6_PRODUTO,C6_ENTREG "

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQry ), cTmpC6, .F., .F. )

DBSelectArea(cTmpC6)
(cTmpC6)->(DbGoTop())

While ! (cTmpC6)->(EoF())
    
    //Atualizar régua de processamento
    nAtual++
    IncProc("Adicionando " + Alltrim((cTmpC6)->C6_PRODUTO) + "...")

    IF cProdAnt <> (cTmpC6)->C6_PRODUTO
        cProdAnt := (cTmpC6)->C6_PRODUTO

        //Consulta o saldo do produto no endereço - independente do lote
	    nSaldoSBF := WmsSaldoSBF("40",""/*LOCALIZ*/,(cTmpC6)->C6_PRODUTO,""/*NUMSERI*/,""/*LOTECTL*/,""/*NUMLOTE*/,.F.,.F.,.F.,.F.,'1',.F.)
	    nSaldoRF  := WmsSaldoSBF("40",""/*LOCALIZ*/,(cTmpC6)->C6_PRODUTO,""/*NUMSERI*/,""/*LOTECTL*/,""/*NUMLOTE*/,.F.,.T.,.F.,.T.,'3')
	    nSaldoDISP := nSaldoSBF + nSaldoRF

    ENDIF

    /*
        
    //Definindo a legenda padrão como preto
    oBmpAux := oBmpPreto
        
    //Se for Original será verde
    If (cTmpC6)->BM_PROORI == '1'
        oBmpAux := oBmpVerde
        
    //Senão, se for Não Original, será vermelho
    ElseIf (cTmpC6)->BM_PROORI == '0'
        oBmpAux := oBmpVermelho
    EndIf
        
    //Adiciona o item no aCols
    aAdd(aColsSBM, { ;
        oBmpAux,;
        (cTmpC6)->BM_GRUPO,;
        (cTmpC6)->BM_DESC,;
        (cTmpC6)->BM_STATUS,;
        (cTmpC6)->BM_PROORI,;
        (cTmpC6)->TOT_PROD,;
        (cTmpC6)->SBMREC,;
        .F.;
    })
        */
    (cTmpC6)->(DbSkip())
EndDo
(cTmpC6)->(DbCloseArea())
    
RestArea(aArea)

Return
 
/*--------------------------------------------------------*
 | Func.: fLegenda                                        |
 | Desc.: Função que mostra uma descrição das legendas    |
 *--------------------------------------------------------*/
 
Static Function fLegenda()
    Local aLegenda := {}
     
    aAdd(aLegenda, {"BR_PRETO",    "Sem Classificação"})    
    aAdd(aLegenda, {"BR_VERDE",    "Original"})
    aAdd(aLegenda, {"BR_VERMELHO", "Não Original"})
     
    BrwLegenda("Grupo de Produtos", "Legenda", aLegenda)
Return


//Alimenta Clausula IN
Static Function xInQry()

Local cRet := ""

    DBSelectArea("TRB")
    TRB->(DbGoTop())

    While TRB->(!eof())
        cRet += "'" + TRB->PEDIDO + "'"
        TRB->(DBSkip())
    EndDo

    cRet := STRTRAN(cRet, "''" , "','")

Return cRet
