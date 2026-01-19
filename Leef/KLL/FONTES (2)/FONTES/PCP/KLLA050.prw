#INCLUDE 'TOTVS.CH'
#INCLUDE "VKEY.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE 'MSEXCEL.ch'

Static P_MARCA     := 1
Static P_SEQ       := 2
Static P_ORDEM     := 3
Static P_RECURSO   := 4
Static P_DATAINI   := 5
Static P_OP        := 6
Static P_CODPROD   := 7
Static P_DESCPROD  := 8
Static P_ROTEIRO   := 9
Static P_OPERAC    := 10
Static P_DESCOPER  := 11
Static P_QUANT     := 12
Static P_SALDO     := 13
Static P_SETUP     := 14
Static P_DATAPROG  := 15
Static P_HORAINI   := 16
Static P_HORAFIM   := 17
Static P_TMPTOT    := 18
Static P_DATAFIM   := 19
Static P_RECSG2    := 20
Static P_RECSC2    := 21
Static P_TPOPER    := 22
Static P_CALEND    := 23
Static P_TEMPAD    := 24
Static P_LOTEPAD   := 25
Static P_CLIENTE   := 26
Static P_OBSERV    := 27
Static P_FERRAM    := 28
Static P_NEST      := 29
Static P_CHAPA     := 30
Static P_LOCAL     := 31


Static P_TAMARRAY  := 31

// Meses para consultar os Apontamentos.
Static nMesesApont := 6

/*/{Protheus.doc} KLLA050
Distribuição de OP's para os Recursos selecionados
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
User Function KLLA050()

    Local oSize
    Local oSizeOpc
    Local oDlg
    Local oGgpTRec
    Local oGgpPrinc
    Local oGgpBotoes
    Local nOpcLinIni := 0
    Local nOpcColIni := 0
    
    Private oListBox
    Private oLBRec
    Private oGetPesq
    Private nLBMarcados := 0
    Private cFilSH6   := xFilial("SH6")
    Private cFilSH8   := xFilial("SH8")
    Private cTitulo   := "Distribuição de O.P."
    Private cPesq     := Space(20)
    Private cItPesq   := "1"
    Private cCodUsr   := RetCodUsr()
    Private nPrecisao := GETMV("MV_PRECISA")
    // Posição das colunas serão as mesmas posições do array aDados, isso facilita no loop da impressão do relatório e a geração do arquivo em excel
    // Private aHeader   := { "Seq", "Prioridade", "Recurso", "Prev. Início", "OP", "Produto", "Descrição", "Roteiro", "Operação", "Desc. Oper", "Saldo OP", "Setup", "Programado", "Hr. Inicio", "Hr. Fim" }
    Private aHeader   := { "Seq", "Cliente", "OP", "Produto", "Descrição", "Operação", "Quant. Orig.", "Saldo OP", "Hr. Inicio", "Hr. Fim", "Tempo Total","Observação", "Prev. Início", "Programado", "Nest", "Chapa" }
    Private aCposHead := { P_SEQ, P_CLIENTE, P_OP, P_CODPROD, P_DESCPROD , P_DESCOPER, P_QUANT       , P_SALDO   , P_HORAINI   , P_HORAFIM, P_TMPTOT     ,P_OBSERV    , P_DATAINI     , P_DATAPROG  , P_NEST, P_CHAPA }
    Private aItPesq   := { "OP", "Cod. Produto", "Ferramenta" }

    DbSelectArea("SB2")
    DbSetOrder(1)

    oSize := FwDefSize():New( .F. )
	oSize:AddObject( "OPCOES", 100, 20, .T., .T. )
	oSize:AddObject( "PRINCIPAL", 100, 80, .T., .T. )
    oSize:lProp := .T.
	oSize:Process()

    // Divide a OPCOES em 2 
    oSizeOpc := FwDefSize():New( .F. )
	oSizeOpc:aWorkArea := oSize:GetNextCallArea( "OPCOES" )
	oSizeOpc:AddObject( "BOTOES"        , 70, 100, .T., .T. )
	oSizeOpc:AddObject( "TOTRECURSOS"   , 30, 100, .T., .T. )
	oSizeOpc:lLateral := .T. //Calculo em Lateral
	oSizeOpc:lProp := .T.
	oSizeOpc:Process()
    
    oDlg := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4], cTitulo,,,,nOr(WS_VISIBLE,WS_POPUP),,,,,.T.)

    nOpcLinIni := oSizeOpc:GetDimension("BOTOES","LININI")
    nOpcColIni := oSizeOpc:GetDimension("BOTOES","COLINI")

    oGgpBotoes := TGroup():New(nOpcLinIni,nOpcColIni,oSizeOpc:GetDimension("BOTOES","LINEND"),oSizeOpc:GetDimension("BOTOES","COLEND"),'',oDlg,,,.T.)

    TButton():New(  nOpcLinIni+10,nOpcColIni+5,;
                    "Sair",oGgpBotoes,{|| oDlg:End() },035,012,,,,.T.,,"",,,,.F. )
    
    TButton():New(  nOpcLinIni+30,nOpcColIni+5,;
                    "Excluir OP",oGgpBotoes,{|u| ExcluiOP( oListBox:aArray ) },035,012,,,,.T.,,"",,,,.F. )
    
    TButton():New(  nOpcLinIni+10,nOpcColIni+80,;
                    "Relatório",oGgpBotoes,{|u| Relatorio() },035,012,,,,.T.,,"",,,,.F. )
    
    TButton():New(  nOpcLinIni+30,nOpcColIni+80,;
                    "Exp. Excel",oGgpBotoes,{|u| ExpExcel() },035,012,,,,.T.,,"",,,,.F. )
    
    TButton():New(  nOpcLinIni+10,nOpcColIni+170,;
                    "Filtrar",oGgpBotoes,{|u| MsgRun( "Consultando as OP's...  Aguarde...", cTitulo, {|| CarregaDados() } ) },035,012,,,,.T.,,"",,,,.F. )

    TButton():New(  nOpcLinIni+30,nOpcColIni+170,;
                    "Recalcular Horas",oGgpBotoes,{|u| MsgRun( "Recalculando hora de início e fim...  Aguarde...", cTitulo, {|| AtuHoras() } ) },055,012,,,,.T.,,"",,,,.F. )

    TComboBox():New(nOpcLinIni+4,nOpcColIni+265,;
                    {|u|if(PCount()>0,cItPesq:=u,cItPesq)},;
                    aItPesq,50,14,oGgpBotoes,,,,,,.T.,,,,,,,,,'cItPesq',"Pesquisa por", 1/*Topo*/)

    oGetPesq := TGet():New( nOpcLinIni+12,nOpcColIni+318,;
                            {|u|If(PCount()>0,cPesq:=u,cPesq)},oGgpBotoes,045,009,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"cPesq",,,, )

    TButton():New( nOpcLinIni+12,nOpcColIni+365,; 
                    "Pesquisar",oGgpBotoes,{|| MsgRun( "Pesquisando...  aguarde...", cTitulo, {|| PesqArray( @oListBox, cItPesq, AllTrim(Replace(cPesq,'.','') ) ) } ) },037,012,,,,.T.,,"",,,,.F. )

    oGgpTRec := TGroup():New(oSizeOpc:GetDimension("TOTRECURSOS","LININI"),;
                             oSizeOpc:GetDimension("TOTRECURSOS","COLINI"),;
                             oSizeOpc:GetDimension("TOTRECURSOS","LINEND"),;
                             oSizeOpc:GetDimension("TOTRECURSOS","COLEND"),'',oDlg,,,.T.)

    // ListBox com os Totais de horas por Recurso !
    @ oSizeOpc:GetDimension("TOTRECURSOS","LININI")+2, oSizeOpc:GetDimension("TOTRECURSOS","COLINI")+2 LISTBOX oLBRec ;
    Fields HEADER "Recurso", "Carga Horária", "Horas Distribuídas","Tempo Selecionado";
    SIZE oSizeOpc:GetDimension("TOTRECURSOS","XSIZE")-4, oSizeOpc:GetDimension("TOTRECURSOS","YSIZE")-2 OF oGgpTRec PIXEL

    oGgpPrinc := TGroup():New(oSize:GetDimension("PRINCIPAL","LININI"),;
                             oSize:GetDimension("PRINCIPAL","COLINI"),;
                             oSize:GetDimension("PRINCIPAL","LINEND"),;
                             oSize:GetDimension("PRINCIPAL","COLEND"),'',oDlg,,,.T.)

    // ATENÇÃO: Qualquer alteração de colunas apresentadas tem que ser revista as regras na função AltLinha()
    @ oSize:GetDimension("PRINCIPAL","LININI")+2, oSize:GetDimension("PRINCIPAL","COLINI")+2 LISTBOX oListBox ;
    Fields HEADER "", "Seq", "Prioridade", "Recurso", "OP", "Operação", "Desc. Oper", "Ferramenta", "Produto", "Descrição", "Prev. Início", "Programado", "Hr. Inicio", "Hr. Fim", "Tempo Total","Quant. Orig.", "Saldo OP", "Setup", "Cliente", "Observação", "Nest", "Chapa";
    SIZE oSize:GetDimension("PRINCIPAL","XSIZE")-4, oSize:GetDimension("PRINCIPAL","YSIZE")-2 ON DBLCLICK AltLinha() OF oGgpPrinc PIXEL

    oListBox:BHEADERCLICK := {|| AltColuna() }

    MsgRun( "Consultando as OP's...  Aguarde...", cTitulo, {|| CarregaDados()} )

    SetKey( VK_F4,{|| ShowF4Det(oListBox) } )

    oDlg:Activate()

Return


/*/{Protheus.doc} PesqArray
Pesquisar no array do ListBox
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 28/07/2021
@param oListBox, object, ListBox
@param cItPesq, character, Opção do Combo de pesquisa
@param cPesq, character, Texto informado no Get de pesquisa
/*/
Static Function PesqArray( oListBox, cItPesq, cPesq )

    Local aDados := oListBox:aArray
    Local nLin   := 0
    Local nTmOP  := Len( cPesq )
    
    If Empty( cPesq )
        Return
    EndIf

    If cItPesq == "OP"
        // Pesquisa conforme o tamanho da OP digitada.... 6, 8 ou 11 caracteres
        nLin := aScan( aDados,{|x| AllTrim(SubStr( x[P_OP], 1, nTmOP ) ) == SubStr( cPesq, 1, nTmOP ) } )
    ElseIf cItPesq == "Cod. Produto"
        nLin := aScan( aDados,{|x| AllTrim(x[P_CODPROD]) == cPesq } )
    ElseIf cItPesq == "Ferramenta"
        nLin := aScan( aDados,{|x| AllTrim(x[P_FERRAM]) == cPesq } )
    Endif

    If nLin > 0
        oListBox:nAt := nLin
        oListBox:Refresh()
        oListBox:SetFocus()
    Else
        MsgInfo( "Não foi localizad" + IIF( cItPesq == "OP", "a a OP", IIF( cItPesq == "Cod. Produto", "o Codigo do Produto", "a a Ferramenta") ) + " na tela !" )
        oGetPesq:SetFocus()
    Endif

Return



/*/{Protheus.doc} ShowF4Det
Ao teclar F4 posicionado em uma linha, irá detalhar o Estoque e consumo médio do Produto.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 15/09/2021
@param oListBox, object, ListBox
/*/
Static Function ShowF4Det( oListBox )

    Local oDlgF4Det
    Local oSizeF4
    Local oSizeF4Opc
    Local oSizeF4Prc
    Local oGgpBotF4
    Local oGgpDetOPF4
    Local oGgpSldF4
    Local oGgpCMF4
    Local oGgpAbF4
    Local oBrwSld
    Local oBrwCM
    Local oBrwOPAb
    Local aDados    := oListBox:aArray
    Local aEstoque  := {}
    Local aCM       := {}
    Local aOPAberta := {}

    SetKey( VK_F4, nil )

    oSizeF4 := FwDefSize():New( .F. )
	oSizeF4:AddObject( "TOPO", 100, 20, .T., .T. )
	oSizeF4:AddObject( "PRINCIPAL", 100, 40, .T., .T. )
	oSizeF4:AddObject( "RODAPE", 100, 40, .T., .T. )
    oSizeF4:lProp := .T.
	oSizeF4:Process()

    // Divide a TOPO em 2 
    oSizeF4Opc := FwDefSize():New( .F. )
	oSizeF4Opc:aWorkArea := oSizeF4:GetNextCallArea( "TOPO" )
	oSizeF4Opc:AddObject( "BOTOES" , 20, 100, .T., .T. )
	oSizeF4Opc:AddObject( "DETALOP", 80, 100, .T., .T. )
	oSizeF4Opc:lLateral := .T. //Calculo em Lateral
	oSizeF4Opc:lProp := .T.
	oSizeF4Opc:Process()

    // Divide a PRINCIPAL em 2 
    oSizeF4Prc := FwDefSize():New( .F. )
	oSizeF4Prc:aWorkArea := oSizeF4:GetNextCallArea( "PRINCIPAL" )
	oSizeF4Prc:AddObject( "SALDO" , 30, 100, .T., .T. )
	oSizeF4Prc:AddObject( "CMEDIO", 70, 100, .T., .T. )
	oSizeF4Prc:lLateral := .T. //Calculo em Lateral
	oSizeF4Prc:lProp := .T.
	oSizeF4Prc:Process()

    oDlgF4Det := MSDialog():New(oSizeF4:aWindSize[1],oSizeF4:aWindSize[2],oSizeF4:aWindSize[3],oSizeF4:aWindSize[4], "Detalhes do Produto",,,,,,,,,.T.)

    /*###########################################
        Botões da tela
    ###########################################*/
    oGgpBotF4 := TGroup():New(  oSizeF4Opc:GetDimension("BOTOES","LININI"),;
                                oSizeF4Opc:GetDimension("BOTOES","COLINI"),;
                                oSizeF4Opc:GetDimension("BOTOES","LINEND"),;
                                oSizeF4Opc:GetDimension("BOTOES","COLEND"),'',oDlgF4Det,,,.T.)

    TButton():New(  oSizeF4:GetDimension("BOTOES","LININI")+15,oSizeF4:GetDimension("BOTOES","COLINI")+15,;
                    "Sair",oGgpBotF4,{|| oDlgF4Det:End() },035,012,,,,.T.,,"",,,,.F. )


    /*###########################################
        Detalhamento da OP com vários gets
    ###########################################*/
    oGgpDetOPF4 := TGroup():New(  oSizeF4Opc:GetDimension("DETALOP","LININI"),;
                                oSizeF4Opc:GetDimension("DETALOP","COLINI"),;
                                oSizeF4Opc:GetDimension("DETALOP","LINEND"),;
                                oSizeF4Opc:GetDimension("DETALOP","COLEND"),'Ordem de Produção selecionada',oDlgF4Det,,,.T.)

    TGet():New( oSizeF4Opc:GetDimension("DETALOP","LININI")+10,oSizeF4Opc:GetDimension("DETALOP","COLINI")+10,;
                {||aDados[oListBox:nAt,P_OP]},oGgpDetOPF4,047,009,"@R 999999.99.999",,CLR_BLACK,CLR_WHITE,,,,.T./*lPixel*/,,,,,,,.T./*lReadOnly*/,,,""/*cReadVar*/,,,,,,,"OP", 1/*Topo*/)
    
    TGet():New( oSizeF4Opc:GetDimension("DETALOP","LININI")+10,oSizeF4Opc:GetDimension("DETALOP","COLINI")+70,;
                {|u|aDados[oListBox:nAt,P_CODPROD]},oGgpDetOPF4,070,009,"@!",,CLR_BLACK,CLR_WHITE,,,,.T./*lPixel*/,,,,,,,.T./*lReadOnly*/,,,""/*cReadVar*/,,,,,,,"Produto", 1/*Topo*/)
    
    TGet():New( oSizeF4Opc:GetDimension("DETALOP","LININI")+10,oSizeF4Opc:GetDimension("DETALOP","COLINI")+150,;
                {|u|aDados[oListBox:nAt,P_DESCPROD]},oGgpDetOPF4,300,009,"@!",,CLR_BLACK,CLR_WHITE,,,,.T./*lPixel*/,,,,,,,.T./*lReadOnly*/,,,""/*cReadVar*/,,,,,,,"Descrição", 1/*Topo*/)
    
    TGet():New( oSizeF4Opc:GetDimension("DETALOP","LININI")+32,oSizeF4Opc:GetDimension("DETALOP","COLINI")+10,;
                {|u|aDados[oListBox:nAt,P_QUANT]},oGgpDetOPF4,050,009,"@E 999,999,999.99",,CLR_BLACK,CLR_WHITE,,,,.T./*lPixel*/,,,,,,,.T./*lReadOnly*/,,,""/*cReadVar*/,,,,,,,"Quantidade", 1/*Topo*/)
    
    TGet():New( oSizeF4Opc:GetDimension("DETALOP","LININI")+32,oSizeF4Opc:GetDimension("DETALOP","COLINI")+70,;
                {||aDados[oListBox:nAt,P_SALDO]},oGgpDetOPF4,050,009,"@E 999,999,999.99",,CLR_BLACK,CLR_WHITE,,,,.T./*lPixel*/,,,,,,,.T./*lReadOnly*/,,,""/*cReadVar*/,,,,,,,"Saldo", 1/*Topo*/)

    TGet():New( oSizeF4Opc:GetDimension("DETALOP","LININI")+32,oSizeF4Opc:GetDimension("DETALOP","COLINI")+150,;
                {|u|aDados[oListBox:nAt,P_LOCAL]},oGgpDetOPF4,300,009,"@!",,CLR_BLACK,CLR_WHITE,,,,.T./*lPixel*/,,,,,,,.T./*lReadOnly*/,,,""/*cReadVar*/,,,,,,,"Armazém", 1/*Topo*/)

    /*###########################################
        Browse com os Saldos do Produto da OP
    ###########################################*/
    oGgpSldF4 := TGroup():New(  oSizeF4Prc:GetDimension("SALDO","LININI"),;
                                oSizeF4Prc:GetDimension("SALDO","COLINI"),;
                                oSizeF4Prc:GetDimension("SALDO","LINEND"),;
                                oSizeF4Prc:GetDimension("SALDO","COLEND"),'Saldos do Produto',oDlgF4Det,,,.T.)

    oBrwSld := TWBrowse():New(  oSizeF4Prc:GetDimension("SALDO","LININI")+7,;
                                oSizeF4Prc:GetDimension("SALDO","COLINI")+3,;
                                oSizeF4Prc:GetDimension("SALDO","XSIZE")-6,;
                                oSizeF4Prc:GetDimension("SALDO","YSIZE")-10,;
                                ,,,oGgpSldF4,,,,{||},,,,,,,,,,.T./*lPixel*/ )

    // Carrega os Saldos do Produto da OP
    aEstoque := Saldos( aDados[oListBox:nAt,P_CODPROD] )

    oBrwSld:setArray( aEstoque )
    oBrwSld:aHeaders  := {"Saldo", "Armazém", "Descrição" }
    oBrwSld:bLine := {||{  Transform(aEstoque[oBrwSld:nAt,1], "@E 999,999,999.99" ),;
                            aEstoque[oBrwSld:nAt,2],;
                            aEstoque[oBrwSld:nAt,3];
                            } }
    oBrwSld:nAt := 1
    oBrwSld:Refresh()


    /*####################################################
        Browse com o Consumo Médio do Produto da OP
    ####################################################*/
    oGgpCMF4 := TGroup():New(  oSizeF4Prc:GetDimension("CMEDIO","LININI"),;
                               oSizeF4Prc:GetDimension("CMEDIO","COLINI"),;
                               oSizeF4Prc:GetDimension("CMEDIO","LINEND"),;
                               oSizeF4Prc:GetDimension("CMEDIO","COLEND"),'Consumo Médio do Produto ( Apontamentos nos últimos '+cValToChar(nMesesApont)+' meses )',oDlgF4Det,,,.T.)

    oBrwCM := TWBrowse():New(  oSizeF4Prc:GetDimension("CMEDIO","LININI")+7,;
                                oSizeF4Prc:GetDimension("CMEDIO","COLINI")+3,;
                                oSizeF4Prc:GetDimension("CMEDIO","XSIZE")-6,;
                                oSizeF4Prc:GetDimension("CMEDIO","YSIZE")-10,;
                                ,,,oGgpSldF4,,,,{||},,,,,,,,,,.T./*lPixel*/ )

    // Carrega o Consumo Médio do Produto da OP
    aCM := Consumos( aDados[oListBox:nAt,P_CODPROD] )

    oBrwCM:setArray( aCM )
    oBrwCM:aHeaders  := {"Mês / Ano", "Qtd Produzida", "Apontamentos", "Média" }
    oBrwCM:bLine := {||{  aCM[oBrwCM:nAt,1],;
                          aCM[oBrwCM:nAt,2],;
                          aCM[oBrwCM:nAt,3],;
                          Transform(aCM[oBrwCM:nAt,4], "@E 999999.99" ) } }
    oBrwCM:nAt := 1
    oBrwCM:Refresh()


    /*################################################
        Browse com as OP's abertas para o Produto
    ################################################*/

    oGgpAbF4 := TGroup():New(  oSizeF4:GetDimension("RODAPE","LININI"),;
                               oSizeF4:GetDimension("RODAPE","COLINI"),;
                               oSizeF4:GetDimension("RODAPE","LINEND"),;
                               oSizeF4:GetDimension("RODAPE","COLEND"),"OP's abertas do Produto",oDlgF4Det,,,.T.)

    oBrwOPAb := TWBrowse():New( oSizeF4:GetDimension("RODAPE","LININI")+7,;
                                oSizeF4:GetDimension("RODAPE","COLINI")+3,;
                                oSizeF4:GetDimension("RODAPE","XSIZE")-6,;
                                oSizeF4:GetDimension("RODAPE","YSIZE")-10,;
                                ,,,oGgpAbF4,,,,{||},,,,,,,,,,.T./*lPixel*/ )

    // Carrega as OP's abertas para o Produto
    aOPAberta := OPAberta( aDados[oListBox:nAt,P_CODPROD] )

    oBrwOPAb:setArray( aOPAberta )
    oBrwOPAb:aHeaders  := {"OP", "Dt. Emissão", "Quantidade", "Saldo", "Local", "Cliente", "Obs"}
    oBrwOPAb:bLine := {||{ AllTrim( Transform(aOPAberta[oBrwOPAb:nAt,1], "@R 999999.99.9999" ) ),;
                          aOPAberta[oBrwOPAb:nAt,2],;
                          Transform(aOPAberta[oBrwOPAb:nAt,3], "@E 999,999,999.99" ),;
                          Transform(aOPAberta[oBrwOPAb:nAt,4], "@E 999,999,999.99" ),;
                          aOPAberta[oBrwOPAb:nAt,5],;
                          aOPAberta[oBrwOPAb:nAt,6],;
                          aOPAberta[oBrwOPAb:nAt,7] } }
    oBrwOPAb:nAt := 1
    oBrwOPAb:Refresh()



    /*########################################################
        Ativando a tela de Detalhamento da OP ( via F4 )
    #########################################################*/
    oDlgF4Det:Activate()

    SetKey( VK_F4,{|| ShowF4Det(oListBox) } )
    oListBox:SetFocus()

Return


/*/{Protheus.doc} Saldos
Consultar o Saldo do Produto da OP.
@type function
@version 12.1.25
@author Jorge Alberto - SOlutio
@since 15/09/2021
@param cProd, character, Produto da OP
@return array, Saldos
/*/
Static Function Saldos( cProd )

    Local cQuery   := ""
    Local cAliTmp  := ""
    Local nQtdEst  := 0
    Local aEstoque := {}

    cQuery := "SELECT B2_FILIAL, B2_COD, B2_LOCAL, NNR_DESCRI "
    cQuery += "FROM " + RetSqlName("SB2") + " SB2 "
    cQuery += "INNER JOIN " + RetSqlName("NNR") + " NNR ON ( NNR_FILIAL = '"+xFilial("NNR")+"' AND B2_LOCAL = NNR_CODIGO AND NNR.D_E_L_E_T_ = ' ' ) "
    cQuery += "WHERE SB2.D_E_L_E_T_ = ' ' "
    cQuery += "AND B2_FILIAL = '" + xFilial( "SB2" ) + "' "
    cQuery += "AND B2_COD = '" + cProd + "' "
    cQuery += "ORDER BY B2_COD, B2_LOCAL "
    cAliTmp  := GetNextAlias()
    //Memowrit( "c:\temp\KLLA050_saldo.sql", cQuery )

    DbUseArea(.T.,"TOPCONECT",TcGenQry(,,cQuery),cAliTmp,.F.,.F.)
    TCSetField( cAliTmp, "B2_QATU", "N", 12, 2 )

    While (cAliTmp)->( !EOF() )

        SB2->( DbSeek( (cAliTmp)->B2_FILIAL + (cAliTmp)->B2_COD + (cAliTmp)->B2_LOCAL ) )

        nQtdEst :=  SaldoSB2()

        AADD( aEstoque, { nQtdEst, (cAliTmp)->B2_LOCAL, Left( (cAliTmp)->NNR_DESCRI, 15 ) } )
        (cAliTmp)->( DbSkip() )
    EndDo
    (cAliTmp)->( DbCloseArea() )

    If Len( aEstoque ) <= 0
        AADD( aEstoque, Array( 3 ) )
        aEstoque[1,1] := 0
        aEstoque[1,1] := ""
        aEstoque[1,3] := ""
    EndIf

Return( aEstoque )


/*/{Protheus.doc} Consumos
Carrega os Consumos ( apontamentos ) do Produto da OP
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 15/09/2021
@param cProd, character, Produto da OP
@return array, Consumos
/*/
Static Function Consumos( cProd )

    Local cMesAno := ""
    Local cIniApon := ""
    Local cQuery   := ""
    Local cAliTmp  := ""
    Local dData    := dDataBase
    Local aCM      := {}

    cQuery += "SELECT SUBSTR(H6_DTAPONT,1,6) DTAPONT, SUM(H6_QTDPROD) QTDPROD, COUNT(H6_QTDPROD) APONTAMENTOS, ROUND(SUM(H6_QTDPROD)/COUNT(H6_QTDPROD),2) MEDIAPROD "
    cQuery += "FROM " + RetSqlName("SH6") + " "
    cQuery += "WHERE D_E_L_E_T_ = ' '  "
    cQuery += "AND H6_FILIAL = '" + xFilial( "SH6" ) + "' "
    cQuery += "AND H6_PRODUTO = '" + cProd + "' "
    // Últimos 6 meses com base na data atual "
    dData := MonthSub( dDataBase, nMesesApont )
    cIniApon := StrZero( Year( dData ),4) + StrZero( Month( dData ),2) + "01"
    cQuery += "AND H6_DTAPONT BETWEEN '" + cIniApon + "' AND '" + DtoS( dDataBase) + "' "
    cQuery += "AND H6_QTDPROD > 0 "
    cQuery += "GROUP BY SUBSTR(H6_DTAPONT,1,6) "
    cQuery += "ORDER BY SUBSTR(H6_DTAPONT,1,6) "
    cAliTmp  := GetNextAlias()
    //Memowrit( "c:\temp\KLLA050_consumos.sql", cQuery )

    DbUseArea(.T.,"TOPCONECT",TcGenQry(,,cQuery),cAliTmp,.F.,.F.)
    TCSetField( cAliTmp, "MEDIAPROD", "N", 6, 2 )

    While (cAliTmp)->( !EOF() )

        cMesAno := SubStr((cAliTmp)->DTAPONT,5,2) + " / " + Left( (cAliTmp)->DTAPONT,4)
        AADD( aCM, { cMesAno, (cAliTmp)->QTDPROD, (cAliTmp)->APONTAMENTOS, (cAliTmp)->MEDIAPROD } )
        (cAliTmp)->( DbSkip() )
    EndDo
    (cAliTmp)->( DbCloseArea() )

    If Len( aCM ) <= 0
        AADD( aCM, Array( 4 ) )
        aCM[1,1] := ""
        aCM[1,1] := ""
        aCM[1,3] := ""
        aCM[1,4] := 0
    EndIf

Return( aCM )


/*/{Protheus.doc} OPAberta
Listar as OP's que estão em Aberto
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 28/09/2021
@param cProd, character, Código do Produto
@return array, Lista com as Op's
/*/
Static Function OPAberta( cProd )

    Local aOPAberta := {}
    Local cQuery    := ""
    Local cAlias    := ""

    cQuery := "SELECT C2_NUM||C2_ITEM||C2_SEQUEN||SC2.C2_ITEMGRD AS OP, C2_EMISSAO, C2_QUANT, C2_QUANT-C2_QUJE AS SALDOOP "
    cQuery +=      ", SC2.C2_LOCAL, SA1.A1_NOME, C2_OBS "
    cQuery += "FROM " + RetSqlName("SC2") + " SC2 "
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SC5") + " SC5 ON ( SC2.C2_FILIAL = SC5.C5_FILIAL AND SC2.C2_PEDIDO = SC5.C5_NUM AND SC5.D_E_L_E_T_ = ' ' ) "
    cQuery += "LEFT OUTER JOIN " + RetSqlName("SA1") + " SA1 ON ( SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND SC5.C5_CLIENTE = SA1.A1_COD AND SC5.C5_LOJACLI = SA1.A1_LOJA AND SA1.D_E_L_E_T_ = ' ' ) "
    cQuery += "WHERE SC2.D_E_L_E_T_ = ' ' "
    cQuery += "AND SC2.C2_FILIAL = '" + xFilial("SC2") + "' "
    cQuery += "AND SC2.C2_QUANT - SC2.C2_QUJE > 0 "
    cQuery += "AND SC2.C2_TPOP = 'F' "
    cQuery += "AND SC2.C2_DATRF = ' ' "
    cQuery += "AND SC2.C2_PRODUTO = '" + cProd + "' "
    cQuery += "ORDER BY C2_EMISSAO "
    
    //MemoWrit( "c:\temp\KLLA050_OP_Abertas.sql", cQuery )
    cAlias := GetNextAlias()
    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAlias,.F.,.T. )
    TcSetField((cAlias), "C2_EMISSAO", "D",  8, 0)
    TcSetField((cAlias), "C2_QUANT"  , "N", 12, 2)
    TcSetField((cAlias), "SALDOOP"   , "N", 12, 2)

    (cAlias)->( DbGoTop() )
    While (cAlias)->( !EOF() )

        AADD( aOPAberta, { (cAlias)->OP, (cAlias)->C2_EMISSAO, (cAlias)->C2_QUANT, (cAlias)->SALDOOP, (cAlias)->C2_LOCAL,(cAlias)->A1_NOME, (cAlias)->C2_OBS } )

        (cAlias)->( dbSkip() )
    EndDo
    (cAlias)->( DbCloseArea() )

    If Len( aOPAberta ) <= 0
        AADD( aOPAberta, Array(5) )
        aOPAberta[1] := ""
        aOPAberta[2] := ""
        aOPAberta[3] := 0
        aOPAberta[4] := 0
        aOPAberta[5] := ""
        aOPAberta[6] := ""
        aOPAberta[7] := ""
    EndIf

Return( aOPAberta )


/*/{Protheus.doc} CarregaDados
Função responsável por executar a consulta e carregar no array os dados que poderão ser alterados
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
Static Function CarregaDados()

    Local cQuery     := ""
    Local cAlias     := ""
    Local cHoraIni   := ""
    Local cDurTot    := ""
    Local dProgram   := dDatabase
    Local cRecDe     := Space(6)
    Local cRecAte    := "ZZZZZZ"
    Local cOPDe      := Space(14)
    Local cOPAte     := 'ZZZZZZZZZZZZZZ'
    Local cProdDe    := Space(15)
    Local cProdAte   := 'ZZZZZZZZZZZZZZZ'
    Local dData      := CtoD('') //dDataBase
    Local cCalen     := Space(3)
    Local dDataIni   := dDatabase
    Local dDataFim   := dDatabase    
    Local cTime      := Left( Time(), 5 )
    Local lHrAtual   := .T.
    Local lOk        := .T.
    Local oNo        := LoadBitmap( GetResources(), "LBNO" )
    Local oOk        := LoadBitmap( GetResources(), "LBOK" )
    Local aQtdApont  := {}
    Local aDados     := {}
    Local aParamBox  := {}
    Local aRet       := {}

    DbSelectArea("SH7")
    DbSetOrder(1)
    DbGoTop()

    aAdd(aParamBox,{1,"Do Recurso" , cRecDe  ,"999.99"   ,"ExistCPO('SH1')","SH1","",50,.T.           }) // 1
    aAdd(aParamBox,{1,"Até Recurso", cRecAte ,"999.99"   ,"ExistCPO('SH1')","SH1","",50,.T.           }) // 2
    aAdd(aParamBox,{1,"Da OP"      , cOPDe   ,""         ,""               ,"SC2","",50,.F.           }) // 3
    aAdd(aParamBox,{1,"Até OP"     , cOPAte  ,""         ,""               ,"SC2","",50,.F.           }) // 4
    aAdd(aParamBox,{1,"Do Produto" , cProdDe ,""         ,""               ,"SB1","",50,.F.           }) // 5
    aAdd(aParamBox,{1,"Até Produto", cProdAte,""         ,""               ,"SB1","",50,.F.           }) // 6
    aAdd(aParamBox,{1,"Data"       , dData   ,""         ,""               ,""   ,"",50,.F.           }) // 7
    aAdd(aParamBox,{1,"Calendário" , cCalen  ,""         ,"Vazio().Or.ExistCPO('SH7')","SH7","",50,.F.}) // 8
    aAdd(aParamBox,{3,"Hora atual" , 1,{"Maior ou igual" , "Não filtrar"},50,"",.F.                   }) // 9

    If ParamBox( aParamBox, "Filtro", @aRet,,,,,,,"KLLA050"+cCodUsr,.T.,.T. )

        cRecDe   := aRet[1]
        cRecAte  := aRet[2]
        cOPDe    := aRet[3]
        cOPAte   := aRet[4]
        cProdDe  := aRet[5]
        cProdAte := aRet[6]
        dData    := aRet[7]
        cCalen   := aRet[8]
        lHrAtual := aRet[9] == 1

        // Jorge Alberto - Solutio 03/08/2021 - Em conversa com o Daniel na agenda de hoje, não será mais usado o Saldo da OP.
        // C2_QUANT-C2_QUJE AS SALDOOP
        // Jorge Alberto - Solutio 06/08/2021 - Voltando a usar o Saldo da OP.
        // Jorge Alberto - Solutio 16/08/2021 - Incluído o campo H8_RECURSO
        cQuery := "SELECT CASE WHEN TRIM(SH8.H8_RECURSO) IS NULL THEN SG2.G2_RECURSO ELSE SH8.H8_RECURSO END AS RECURSO, C2_DATPRI, C2_DATPRF, C2_PRIOR "
        cQuery +=      ", H8_PRIOR, C2_NUM||C2_ITEM||C2_SEQUEN||SC2.C2_ITEMGRD AS OP, C2_PRODUTO, B1_DESC, C2_ROTEIRO, H1_CALEND, G2_OPERAC "
        cQuery +=      ", G2_DESCRI AS DESCOPER, C2_QUANT, C2_QUANT-C2_QUJE AS SALDOOP, SG2.G2_SETUP, G2_LOTEPAD, SG2.R_E_C_N_O_ AS RECSG2 "
        cQuery +=      ", SC2.R_E_C_N_O_ AS RECSC2, G2_TPOPER, G2_TEMORI, H8_HRINI, H8_HRFIM, C2_OBS, SC2.C2_PEDIDO, SC5.C5_CLIENTE, SA1.A1_NOME, G2_FERRAM "
        cQuery +=      ", CASE WHEN TRIM(SH8.H8_DTINI) IS NULL THEN SC2.C2_DATPRI ELSE SH8.H8_DTINI END PROGRAM, H8_NEST, H8_QTCHAPA, SC2.C2_LOCAL "
        
        cQuery += "FROM " + RetSqlName("SC2") + " SC2 "
        cQuery += "INNER JOIN " + RetSqlName("SB1") + " SB1 ON ( SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND SC2.C2_PRODUTO = SB1.B1_COD AND SB1.D_E_L_E_T_ = ' ' ) "
        cQuery += "INNER JOIN " + RetSqlName("SG2") + " SG2 ON ( SC2.C2_FILIAL = SG2.G2_FILIAL AND SC2.C2_ROTEIRO = SG2.G2_CODIGO AND "
        cQuery +=                                               "SC2.C2_PRODUTO = SG2.G2_PRODUTO AND "
        cQuery +=                                               "SG2.G2_ATIVADO <> '2' AND SG2.D_E_L_E_T_ = ' ' ) "
        cQuery += "LEFT OUTER JOIN " + RetSqlName("SH8") + " SH8 ON ( SC2.C2_FILIAL = SH8.H8_FILIAL AND "
        cQuery +=                                                    "SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD = SH8.H8_OP AND "
        cQuery +=                                                    "SG2.G2_OPERAC = SH8.H8_OPER AND "
        cQuery +=                                                    "SH8.D_E_L_E_T_ = ' ' ) "
        cQuery += "LEFT OUTER JOIN " + RetSqlName("SH1") + " SH1 ON ( SC2.C2_FILIAL = SH1.H1_FILIAL AND CASE WHEN TRIM(SH8.H8_RECURSO) IS NULL THEN SG2.G2_RECURSO ELSE SH8.H8_RECURSO END = SH1.H1_CODIGO AND "
        If !Empty( cCalen )
            cQuery +=                                           "SH1.H1_CALEND = '" + cCalen + "' AND "
        EndIf
        cQuery +=                                               "SH1.D_E_L_E_T_ = ' ' ) "
        cQuery += "LEFT OUTER JOIN " + RetSqlName("SC5") + " SC5 ON ( SC2.C2_FILIAL = SC5.C5_FILIAL AND SC2.C2_PEDIDO = SC5.C5_NUM AND SC5.D_E_L_E_T_ = ' ' ) "
        cQuery += "LEFT OUTER JOIN " + RetSqlName("SA1") + " SA1 ON ( SA1.A1_FILIAL = '" + xFilial("SA1") + "' AND SC5.C5_CLIENTE = SA1.A1_COD AND SC5.C5_LOJACLI = SA1.A1_LOJA AND SA1.D_E_L_E_T_ = ' ' ) "

        cQuery += "WHERE SC2.D_E_L_E_T_ = ' ' "
        cQuery += "AND SC2.C2_FILIAL = '" + xFilial("SC2") + "' "
        cQuery += "AND SC2.C2_QUANT - SC2.C2_QUJE > 0 "
        cQuery += "AND SC2.C2_TPOP = 'F' "
        cQuery += "AND SC2.C2_DATRF = ' ' "
        cQuery += "AND SC2.C2_NUM||SC2.C2_ITEM||SC2.C2_SEQUEN||SC2.C2_ITEMGRD BETWEEN '" + cOPDe + "' AND '" + cOPAte + "' "
        cQuery += "AND SC2.C2_PRODUTO BETWEEN '" + cProdDe + "' AND '" + cProdAte + "' "
        cQuery += "AND CASE WHEN TRIM(SH8.H8_RECURSO) IS NULL THEN SG2.G2_RECURSO ELSE SH8.H8_RECURSO END BETWEEN '" + cRecDe + "' AND '" + cRecAte + "' "

        If !Empty( dData )
            cQuery += "AND CASE WHEN TRIM(SH8.H8_DTINI) IS NULL THEN SC2.C2_DATPRI ELSE SH8.H8_DTINI END = '" + DtoS( dData ) + "' "
        EndIf
        cQuery += "ORDER BY SC2.C2_PRIOR, SG2.G2_OPERAC "
        
        //MemoWrit( "c:\temp\KLLA050.sql", cQuery )
        cAlias := GetNextAlias()
        dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAlias,.F.,.T. )
        TcSetField((cAlias), "C2_DATPRI" , "D",  8, 0)
        TcSetField((cAlias), "C2_DATPRF" , "D",  8, 0)
        TcSetField((cAlias), "PROGRAM"   , "D",  8, 0)
        TcSetField((cAlias), "C2_QUANT"  , "N", 12, 2)
        TcSetField((cAlias), "H8_QTCHAPA", "N", 12, 2)
        TcSetField((cAlias), "SALDOOP"   , "N", 12, 2)
        TcSetField((cAlias), "G2_SETUP"  , "N",  5, 2)
        TcSetField((cAlias), "G2_TEMORI" , "N",  7, 4)
        TcSetField((cAlias), "G2_LOTEPAD", "N",  6, 0)

        (cAlias)->( DbGoTop() )
        While (cAlias)->( !EOF() )
            
            lOk      := .T.
            dDataIni := (cAlias)->C2_DATPRI
            dDataFim := (cAlias)->C2_DATPRF
            dProgram := (cAlias)->PROGRAM
            cPrior   := IIF( Empty( (cAlias)->H8_PRIOR ), (cAlias)->C2_PRIOR,  (cAlias)->H8_PRIOR )
            

            If !Empty( (cAlias)->H8_HRINI )
                cHoraIni := (cAlias)->H8_HRINI
                cDurTot  := (cAlias)->H8_HRFIM
            Else
                aCalc := CalcDuracao( (cAlias)->G2_TPOPER, (cAlias)->SALDOOP, (cAlias)->G2_TEMORI, (cAlias)->G2_LOTEPAD, (cAlias)->H1_CALEND, dProgram, (cAlias)->G2_SETUP )
                cHoraIni := aCalc[2]
                cDurTot  := aCalc[4]
            EndIf

            aQtdApont := QtdApontada( (cAlias)->OP, (cAlias)->C2_PRODUTO, (cAlias)->G2_OPERAC )

            If aQtdApont[1] > 0 .And. aQtdApont[2] > 0
                
                // Quando já tiver sido apontadas TUDO para a OP + Operação, não deve carregar na tela.
                If aQtdApont[1] < aQtdApont[2]
                    lOk := .T.
                Else
                    lOk := .F.
                EndIf
            EndIf
        
            If lHrAtual // Se deverá mostrar os registros pela Hora
                If cHoraIni >= cTime
                    lOk := .T.
                Else
                    lOk := .F.
                EndIf
            EndIf

            If lOk
                AADD( aDados, { .F., "", cPrior, (cAlias)->RECURSO, (cAlias)->C2_DATPRI, (cAlias)->OP, (cAlias)->C2_PRODUTO,(cAlias)->B1_DESC,;
                                (cAlias)->C2_ROTEIRO, (cAlias)->G2_OPERAC, (cAlias)->DESCOPER, (cAlias)->C2_QUANT, (cAlias)->SALDOOP, (cAlias)->G2_SETUP,;
                                dProgram, cHoraIni, cDurTot, ELAPTIME(cHoraIni+":00",cDurTot+":00"), (cAlias)->C2_DATPRF, (cAlias)->RECSG2, (cAlias)->RECSC2, (cAlias)->G2_TPOPER,;
                                (cAlias)->H1_CALEND, (cAlias)->G2_TEMORI, (cAlias)->G2_LOTEPAD, (cAlias)->A1_NOME, (cAlias)->C2_OBS, (cAlias)->G2_FERRAM,;
                                (cAlias)->H8_NEST, (cAlias)->H8_QTCHAPA, (cAlias)->C2_LOCAL } )
            EndIf

            (cAlias)->( dbSkip() )
        EndDo
        (cAlias)->( DbCloseArea() )

    EndIf // Confirmou ParamBox()

    If Len( aDados ) <= 0
        AADD( aDados, Array( P_TAMARRAY ) )
        aDados[1,P_DATAINI] := CtoD('')
        aDados[1,P_DATAFIM] := CtoD('')
        aDados[1,P_DATAPROG]:= CtoD('')
        aDados[1,P_QUANT]   := 0
        aDados[1,P_SALDO]   := 0
        aDados[1,P_SETUP]   := 0
    EndIf

    nLBMarcados := 0
    oListBox:setArray( aDados )
    // "Seq", "Prioridade", "Recurso", "OP", "Operação", "Desc. Oper", "Produto", "Descrição", "Prev. Início", "Programado", "Hr. Inicio", "Hr. Fim"
    // "Quant. Orig.", "Saldo OP", "Setup", "Cliente", "Observação"
    oListBox:bLine := {|| {IIf( aDados[oListBox:nAt,P_MARCA], oOk, oNo ),;
                            aDados[oListBox:nAt,P_SEQ],;
                            aDados[oListBox:nAt,P_ORDEM],;
                            aDados[oListBox:nAt,P_RECURSO],;
                            AllTrim(Transform(aDados[oListBox:nAt,P_OP],"@R 999999.99.9999")),;
                            aDados[oListBox:nAt,P_OPERAC],;
                            aDados[oListBox:nAt,P_DESCOPER],;
                            aDados[oListBox:nAt,P_FERRAM],;
                            aDados[oListBox:nAt,P_CODPROD],;
                            AllTrim(aDados[oListBox:nAt,P_DESCPROD]),;
                            DtoC(aDados[oListBox:nAt,P_DATAINI]),;
                            DtoC(aDados[oListBox:nAt,P_DATAPROG]),;
                            aDados[oListBox:nAt,P_HORAINI],;
                            aDados[oListBox:nAt,P_HORAFIM],;
                            aDados[oListBox:nAt,P_TMPTOT],;
                            Transform(aDados[oListBox:nAt,P_QUANT],"@E 999,999,999.99"),;
                            Transform(aDados[oListBox:nAt,P_SALDO],"@E 999,999,999.99"),;
                            Transform(aDados[oListBox:nAt,P_SETUP],"@E 99.99"),;
                            aDados[oListBox:nAt,P_CLIENTE],;
                            aDados[oListBox:nAt,P_OBSERV],;
                            aDados[oListBox:nAt,P_NEST],;
                            Transform(aDados[oListBox:nAt,P_CHAPA],"@E 999,999,999.99");
                            } }

    OrdenarDados() // Ordenação dos dados do array

    TotalizRecursos( oListBox:aArray ) // Soma as horas por Recurso

Return


/*/{Protheus.doc} QtdApontada
Somar as quantidades Apontadas(SH6) e também as quantidade Alocadas(SH8)
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 08/09/2021
@param cOp, character, OP
@param cProd, character, Produto
@param cOperac, character, Operação
@return array, Totais Apontados e Alocados
/*/
Static Function QtdApontada( cOp, cProd, cOperac )

    Local aQtdApont := {0,0}

    DbSelectArea("SH6")
    DbSetOrder(1) // H6_FILIAL + H6_OP + H6_PRODUTO + H6_OPERAC + H6_SEQ + DTOS(H6_DATAINI) + H6_HORAINI + DTOS(H6_DATAFIN) + H6_HORAFIN
    DbSeek( cFilSH6 + cOp + cProd + cOperac )
    While .NOT. SH6->( EOF() ).And. SH6->H6_FILIAL + SH6->H6_OP + SH6->H6_PRODUTO + SH6->H6_OPERAC  == ;
                                    cFilSH6 + cOp + cProd + cOperac 
    
        aQtdApont[1] += SH6->H6_QTDPROD

        SH6->( dbSkip() )
    EndDo

    DbSelectArea("SH8")
    DbSetOrder(1) // H8_FILIAL + H8_OP + H8_OPER + H8_DESDOBR
    DbSeek( cFilSH8 + cOp + cOperac )
    While .NOT. SH8->( EOF() ).And. SH8->H8_FILIAL + SH8->H8_OP + SH8->H8_OPER  == ;
                                    cFilSH8 + cOp + cOperac 
    
        aQtdApont[2] += SH8->H8_QUANT

        SH8->( dbSkip() )
    EndDo

Return( aQtdApont )


/*/{Protheus.doc} CalcDuracao
Calcula o tempo de duração 
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 16/04/2021
@param cTpOper, character, Tipo de operação
@param nQuant, numeric, Quantidade da OP
@param nTemPad, numeric, Tempo padrão da OP
@param nLotePad, numeric, Lote padrão da OP
@param cCalend, character, Código do Calendário da OP
@param dDataMov, date, Data da movimentação
@param nSetup, numeric, Tempo de Setup
@param cHoraIni, character, Hora inicial
@return array, Array com o as Datas Inicial (aRet[1]) e Final (aRet[3]), também a Hora Inicial (aRet[2]) e Final (aRet[4])
/*/
Static Function CalcDuracao( cTpOper, nQuant, nTemPad, nLotePad, cCalend, dDataMov, nSetup, cHoraIni )

    Local nIntervalo    := 0
    Local nHoraIni      := 0
    Local nDurTot       := 0
    Local nSobra        := 0
    Local nTmp          := 0
    Local nHrCal        := 0
    Local nDias         := 0
    Local nLoop         := 0
    Local cIniTurno     := ""
    Local cFimTurno     := ""
    Local cIniProxTurno := ""
    Local dMovFim       := dDataMov
    Local dMovOrig      := dDataMov
    Local aDiasCalend   := {}
    Local aRet          := Array(4, '' )

    If !Empty( cHoraIni )
        nHoraIni := Min2Hrs( Hrs2Min( cHoraIni ) )
    Else
        nHoraIni := 0
    Endif

    If cTpOper $ " /1"

        nTmp := Round( nQuant * ( IIF( nTemPad == 0, 1, nTemPad) / IIF( nLotePad == 0, 1, nLotePad ) ),5 )

    ElseIf cTpOper $ "2/3"

        nTmp := IIF( nTemPad == 0 , 1 , nTemPad )

    ElseIf cTpOper == "4"
        
        nQtdAloc := nQuant % IIF(nLotePad == 0, 1, nLotePad)

        nQtdAloc := Int( nQuant ) + IIF(nQtdAloc > 0,IIF(nLotePad == 0, 1, nLotePad) - nQtdAloc, 0 )

        nTmp := Round(nQtdAloc * ( IIF( nTemPad == 0, 1, nTemPad) / IIF( nLotePad == 0, 1, nLotePad ) ),5)

    Endif

    If !Empty( cCalend )

        dbSelectArea("SH7")
        dbSetOrder(1)
        aDiasCalend := A690Calend( cCalend ) // Função padrão em MATA690A.prx

        nweek := DOW( dDataMov )

        While .T.

            For nDias := 1 To Len( aDiasCalend )
                If nweek == nDias
                    
                    // Percorre as horas do dia
                    // Posição 1 tem o número do Dia ( 1 ate 7 )
                    For nHrCal := 2 To Len( aDiasCalend[ nDias ] ) Step 2 // Puxa de 2 em 2  pois no array sempre terá pares como sendo a hora de início e fim do turno.

                        If nHoraIni <= 0 .And. !Empty( aDiasCalend[nDias, nHrCal ] )
                            nHoraIni := Min2Hrs( Hrs2Min( aDiasCalend[nDias, nHrCal ] ) )
                        Endif
                        
                        If nHoraIni <= 0 .Or. Empty( aDiasCalend[nDias, nHrCal ] )
                            Loop
                        Endif
                        
                        // Fim do turno está na próxima posição
                        cIniTurno := SubStr( aDiasCalend[ nDias, nHrCal ], 3 )
                        cFimTurno := SubStr( aDiasCalend[ nDias, nHrCal + 1 ], 3 )
                        cIniProxTurno := aDiasCalend[ nDias, Min( nHrCal + 2, Len( aDiasCalend[ nDias ] ) ) ]
                        If .NOT. Empty( cIniProxTurno )
                            cIniProxTurno := SubStr( cIniProxTurno, 3 )
                        EndIf

                        If nDurTot <= 0
                            nDurTot := SomaHoras( u_AjustaHora( nHoraIni ), fHorario( nSetup ) )
                            nDurTot := SomaHoras( u_AjustaHora( nDurTot ), fHorario( nTmp ) )
                        Endif

                        If nSobra > 0
                            nDurTot := SomaHoras( u_AjustaHora( nHoraIni ), fHorario( nSobra ) )
                            nSobra := 0
                        Endif

                        If .NOT. Empty( cIniProxTurno )
                            // Tempo final dentro do intervalo
                            If ( nDurTot > Min2Hrs( Hrs2Min(cFimTurno)) .And. nDurTot < Min2Hrs( Hrs2Min(cIniProxTurno)) )
                                nIntervalo := SubHoras( cIniProxTurno, cFimTurno )
                                nDurTot := SomaHoras( nDurTot, nIntervalo )
                            // Tempo final passou pelo intervalor
                            ElseIf( nHoraIni < Min2Hrs( Hrs2Min(cFimTurno)) .And. nDurTot > Min2Hrs( Hrs2Min(cIniProxTurno)) )
                                nIntervalo := SubHoras( cIniProxTurno, cFimTurno )
                                nDurTot := SomaHoras( nDurTot, nIntervalo )
                            Endif
                        Endif

                        // Dentro do Turno
                        If( nDurTot >= Min2Hrs( Hrs2Min(cIniTurno)) .And. nDurTot <= Min2Hrs( Hrs2Min(cFimTurno)) )

                            If Empty( aRet[1] )
                                aRet[1] := dDataMov
                            EndIf
                            nHrCal  := 999 // Força o fim do loop dos Turnos

                        Else // Duração fora do TURNO

                            // Se a duração for maior que o fim do TURNO !
                            If( nDurTot > Min2Hrs( Hrs2Min(cFimTurno)) .And. Empty( cIniProxTurno ) )

                                If Empty( aRet[1] )
                                    aRet[1] := dDataMov
                                EndIf

                                dDataMov := dDataMov + 1
                                dMovFim  := dMovFim + 1
                                nweek    := DOW( dDataMov ) // Irá seguir no Loop dos dias ( nDias )

                                If Empty( aRet[2] )
                                    aRet[2]  := nHoraIni
                                EndIf

                                // Sobra do Turno 
                                nSobra   := SubHoras( nDurTot, Min2Hrs( Hrs2Min( cFimTurno ) ) )
                                nHoraIni := 0
                            EndIf

                        Endif
                        
                    Next nHrCal

                Endif
            Next nDias

            If nHoraIni <= 0
                dDataMov := dDataMov + 1
                dMovFim  := dMovFim + 1
                nweek    := DOW( dDataMov ) // Irá seguir no Loop dos dias ( nDias )
                nLoop    += 1
            Else
                Exit
            Endif
        
            // Sai do loop quando passar 7 dias sem encontrar hora
            If nLoop >= 8
                Exit
            EndIf
        EndDo

    Endif

    If nLoop >= 8
        aRet[1] := ''
        aRet[2] := ''
        aRet[3] := ''
        aRet[4] := ''
        dDataMov := dMovOrig
        dMovFim  := dMovOrig
        nHoraIni := 0
        nDurTot  := 0
    EndIf

    aRet[1] := IIF( Empty( aRet[1] ), dDataMov, aRet[1] )
    aRet[2] := U_AjustaHora( IIF( Empty( aRet[2] ), nHoraIni, aRet[2] ) )
    aRet[3] := IIF( Empty( aRet[3] ), dMovFim,  aRet[3] )
    aRet[4] := U_AjustaHora( IIF( Empty( aRet[4] ), nDurTot,  aRet[4] ) )

Return( aRet )



/*/{Protheus.doc} AltLinha
Montar uma tela para que o usuário possa escolhar o Recurso e outras opções de alteração. 
Função também irá gravar as alterações nas tabelas envolvidas no processo.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
Static Function AltLinha()
    
    Local oDlgGet
    Local oGet
    Local bSetGet
    Local bValid 
    Local bWhen
    Local xReadVar
    Local xValOld
    Local aDim       := {}
    Local aCalc      := {}
    Local nLin       := oListBox:nAt
    Local nColPos    := oListBox:ColPos
    Local cF3        := ""
    Local cPict      := ""
    Local lOk        := .T.
    Local lFocSel    := .T.
    Local nTeclaEsc  := VK_ESCAPE
    Local nIniLin    := 0
    Local nTotLin    := 0

    // Posição das Colunas editáveis
    Local nPMarca    := 1
    Local nPPrior    := 3
    Local nPRecurso  := 4
    Local nPDtProg   := 12
    Local nPHoraIni  := 13
    Local nPObs      := 20//19
    Local nPNest     := 21//20
    Local nPChapa    := 22//21

    If Empty( oListBox:aArray[nLin, P_RECURSO] )
        Return
    Endif

//   1       2           3          4    5            6             7            8           9            10              11            12            13         14              15          16       17         18
// "Seq", "Prioridade", "Recurso", "OP", "Operação", "Desc. Oper", "Ferramenta", "Produto", "Descrição", "Prev. Início", "Programado", "Hr. Inicio", "Hr. Fim", "Quant. Orig.", "Saldo OP", "Setup", "Cliente", "Observação";

    If nColPos == nPMarca

        If PermiteAlterar( oListBox:aArray[nLin,P_OP] )
            oListBox:aArray[nLin,P_MARCA] := .NOT. oListBox:aArray[nLin,P_MARCA]
            oListBox:Refresh()
            // Soma ou diminui a quantidade de registros Marcados
            nLBMarcados := IIF( oListBox:aArray[nLin,P_MARCA], nLBMarcados+1, nLBMarcados-1 )
        EndIf
            TotalizRecursos( oListBox:aArray )
        Return

    ElseIf nColPos == nPPrior

        If nLBMarcados > 0
            MsgAlert( "Não é possível alterar a Prioridade de várias OP's ao mesmo tempo", cTitulo )
            Return
        EndIf

        cSay := "Prioridade"
        xReadVar := oListBox:aArray[nLin,P_ORDEM]
        xValOld := oListBox:aArray[nLin,P_ORDEM]
        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[nLin,P_ORDEM], oListBox:aArray[nLin,P_ORDEM] := u ) }
        bValid := {|| lOk := ValidCpo( nLin, P_ORDEM ), IIF( lOk, NIL, oDlgGet:End(0) ) }
        cF3 := NIL
        cPict := "@E 999"
        lFocSel := .T.
    ElseIf nColPos == nPDtProg

        If nLBMarcados > 0
            MsgAlert( "Não é possível alterar a data Programada de várias OP's ao mesmo tempo", cTitulo )
            Return
        EndIf

        cSay := "Programado"
        xReadVar := DtoC(oListBox:aArray[nLin,P_DATAPROG])
        xValOld := oListBox:aArray[nLin,P_DATAPROG]
        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[nLin,P_DATAPROG], oListBox:aArray[nLin,P_DATAPROG] := u ) }
        bWhen := {|| lOk := PermiteAlterar( oListBox:aArray[nLin,P_OP] ), IIF( lOk, NIL, oDlgGet:End(0) ) }
        bValid := {|| lOk := ValidCpo( nLin, P_DATAPROG ), IIF( lOk, NIL, oDlgGet:End(0) ) }
        cF3 := NIL
        cPict := "@D"
        lFocSel := .F.
    ElseIf nColPos == nPHoraIni

        If nLBMarcados > 0
            MsgAlert( "Não é possível alterar a Hora Inicial de várias OP's ao mesmo tempo", cTitulo )
            Return
        EndIf

        cSay := "Hora Inicial"
        xReadVar := oListBox:aArray[nLin,P_HORAINI]
        xValOld := oListBox:aArray[nLin,P_HORAINI]
        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[nLin,P_HORAINI], oListBox:aArray[nLin,P_HORAINI] := u ) }
        bValid := {|| lOk := ValidCpo( nLin, P_HORAINI ), IIF( lOk, NIL, oDlgGet:End(0) ) }
        cF3 := NIL
        cPict := "99:99"
        lFocSel := .T.
    ElseIf nColPos == nPRecurso
    
        cSay := "Recurso"
        xReadVar := oListBox:aArray[nLin,P_RECURSO]
        xValOld := oListBox:aArray[nLin,P_RECURSO]
        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[nLin,P_RECURSO], oListBox:aArray[nLin,P_RECURSO] := u ) }
        // Jorge Alberto - 08/09/2021 - Conforme conversa por e-mail, foi retirada a validação na alteração do Recurso.
        bWhen := {|| .T. }
        // bWhen := {|| lOk := PermiteAlterar( oListBox:aArray[nLin,P_OP] ), IIF( lOk, NIL, oDlgGet:End(0) ) }
        bValid := {|| lOk := ValidCpo( nLin, P_RECURSO ), IIF( lOk, NIL, oDlgGet:End(0) ) }
        cF3 := "SH1"
        cPict := "999.99"
        lFocSel := .T.
    ElseIf nColPos == nPObs

        If nLBMarcados > 0
            MsgAlert( "Não é possível alterar a Observação de várias OP's ao mesmo tempo", cTitulo )
            Return
        EndIf

        cSay := "Observação"
        xReadVar := oListBox:aArray[nLin,P_OBSERV]
        xValOld := oListBox:aArray[nLin,P_OBSERV]
        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[nLin,P_OBSERV], oListBox:aArray[nLin,P_OBSERV] := u ) }
        bValid := {|| .T. }
        cF3 := NIL
        cPict := "@!"
        lFocSel := .F.
    ElseIf nColPos == nPNest

        If nLBMarcados > 0
            MsgAlert( "Não é possível alterar Nest de várias OP's ao mesmo tempo", cTitulo )
            Return
        EndIf

        cSay := "Nest"
        xReadVar := oListBox:aArray[nLin,P_NEST]
        xValOld := oListBox:aArray[nLin,P_NEST]
        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[nLin,P_NEST], oListBox:aArray[nLin,P_NEST] := u ) }
        bValid := {|| .T. }
        cF3 := NIL
        cPict := ""
        lFocSel := .F.
    ElseIf nColPos == nPChapa

        If nLBMarcados > 0
            MsgAlert( "Não é possível alterar Chapa de várias OP's ao mesmo tempo", cTitulo )
            Return
        EndIf

        cSay := "Chapa"
        xReadVar := cValToChar( oListBox:aArray[nLin,P_CHAPA] )
        xValOld := xReadVar
        bSetGet := { |u| IF( PCount() == 0, oListBox:aArray[nLin,P_CHAPA], oListBox:aArray[nLin,P_CHAPA] := u ) }
        bValid := {|| .T. }
        cF3 := NIL
        cPict := "@E 999,999,999.99"
        lFocSel := .F.
    Else
        Return
    EndIf

    If nLBMarcados > 0
        oDlgGet := MSDialog():New(282,553,398,788, cTitulo,,,,,,,,oListBox:oWnd,.T.)
            TSay():New( 012,012,{||cSay},oDlgGet,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
            oGet := TGet():New( 28/*[nRow]*/, 12/*[nCol]*/, bSetGet, oDlgGet, 45/*nWidth*/, 09/*nHeight*/, cPict, bValid, CLR_BLACK/*[nClrFore]*/, CLR_WHITE/*[nClrBack]*/, NIL/*[oFont]*/, NIL/*[uParam12]*/, NIL/*[uParam13]*/, .T./*[lPixel]*/, NIL/*[uParam15]*/, NIL/*[uParam16]*/, bWhen/*bWhen*/, NIL/*[uParam18]*/, NIL/*[uParam19]*/, NIL/*bChange*/, .F./*[lReadOnly]*/, .F./*[lPassword]*/, cF3/*[uParam23]*/, xReadVar/*[cReadVar]*/, NIL/*[uParam25]*/, NIL/*[uParam26]*/, NIL/*[uParam27]*/, /*lHasButton*/, .F./*[lNoButton]*/, NIL/*[uParam30]*/, ""/*[cLabelText]*/, NIL/*[nLabelPos]*/, NIL/*[oLabelFont]*/, NIL/*[nLabelColor]*/, ""/*[cPlaceHold]*/, .F./*[lPicturePriority]*/, lFocSel )
            //oGet:cF3 := cF3
            @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlgGet
            oBtn:bGotFocus	:= { || oDlgGet:nLastKey := VK_RETURN , nTeclaEsc := oDlgGet:nLastKey, oDlgGet:End(0) }
        oDlgGet:Activate(,,,.T.)
    Else

        GetCellRect( @oListBox , @aDim ) //Obtenho as Coordenadas da Celula
        oDlgGet := MSDialog():New(0,0,0,0,,,,,nOR( WS_VISIBLE , WS_POPUP ),,,,oListBox:oWnd)
            oGet := TGet():New( 0/*[nRow]*/, 0/*[nCol]*/, bSetGet, oDlgGet, 80/*[nWidth]*/, 50/*[nHeight]*/, cPict, bValid, CLR_BLACK/*[nClrFore]*/, CLR_WHITE/*[nClrBack]*/, NIL/*[oFont]*/, NIL/*[uParam12]*/, NIL/*[uParam13]*/, .T./*[lPixel]*/, NIL/*[uParam15]*/, NIL/*[uParam16]*/, bWhen/*bWhen*/, NIL/*[uParam18]*/, NIL/*[uParam19]*/, NIL/*bChange*/, .F./*[lReadOnly]*/, .F./*[lPassword]*/, cF3/*[uParam23]*/, xReadVar/*[cReadVar]*/, NIL/*[uParam25]*/, NIL/*[uParam26]*/, NIL/*[uParam27]*/, /*lHasButton*/, .F./*[lNoButton]*/, NIL/*[uParam30]*/, ""/*[cLabelText]*/, NIL/*[nLabelPos]*/, NIL/*[oLabelFont]*/, NIL/*[nLabelColor]*/, ""/*[cPlaceHold]*/, .F./*[lPicturePriority]*/, lFocSel )
            //oGet:cF3 := cF3
            oGet:Move( -2 , -2 , ( ( aDim[ 4 ] - aDim[ 2 ] ) + 4 ) , ( ( aDim[ 3 ] - aDim[ 1 ] ) + 4 ) )
            oDlgGet:Move( aDim[1] , aDim[2] , ( aDim[4]-aDim[2] ) , ( aDim[3]-aDim[1] ) )
            @ 0, 0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlgGet
            oBtn:bGotFocus	:= { || oDlgGet:nLastKey := VK_RETURN , nTeclaEsc := oDlgGet:nLastKey, oDlgGet:End(0) }
        oDlgGet:Activate()

    EndIf

    If( .NOT. lOk .Or. nTeclaEsc == VK_ESCAPE )

        If nColPos == nPPrior
            oListBox:aArray[nLin,P_ORDEM] := xValOld
        ElseIf nColPos == nPDtProg
            oListBox:aArray[nLin,P_DATAPROG] := xValOld
        ElseIf nColPos == nPHoraIni
            oListBox:aArray[nLin,P_HORAINI] := xValOld
        ElseIf nColPos == nPRecurso
            oListBox:aArray[nLin,P_RECURSO] := xValOld
        ElseIf nColPos == nPObs
            oListBox:aArray[nLin,P_OBSERV] := xValOld
        ElseIf nColPos == nPNest
            oListBox:aArray[nLin,P_NEST] := xValOld
        ElseIf nColPos == nPChapa
            oListBox:aArray[nLin,P_CHAPA] := xValOld
        EndIf
        oListBox:ColPos := nColPos
        oListBox:Refresh()
        oListBox:SetFocus()
        Return
    Endif

    If nColPos == nPHoraIni // Se alterou a coluna Hora Inicial, faz o ajuste do valor digitado
        cHora := U_AjustaHora( oListBox:aArray[nLin,P_HORAINI] )
        oListBox:aArray[nLin,P_HORAINI] := cHora
    EndIf

    // Se marcou mais de uma linha, vai carregar aqui as quantidades
    If nLBMarcados > 0
        nIniLin  := 1
        nTotLin  := Len( oListBox:aArray )
        xReadVar := oListBox:aArray[nLin,P_RECURSO]
    Else
        nIniLin  := nLin
        nTotLin  := nLin
    EndIf

    For nLin := nIniLin To nTotLin

        // Se Marcou as linhas, não pode atualizar os dados do que não foi marcado
        If nIniLin <> nTotLin
            If oListBox:aArray[nLin, P_MARCA]
                // Somente o Recurso pode ser alterado para mais de uma linha !!
                oListBox:aArray[nLin,P_RECURSO] := xReadVar
            Else
                Loop
            EndIf
        EndIf

        // Calculo da Hora Final
        aCalc := CalcDuracao( oListBox:aArray[nLin,P_TPOPER], oListBox:aArray[nLin,P_SALDO], oListBox:aArray[nLin,P_TEMPAD], oListBox:aArray[nLin,P_LOTEPAD], oListBox:aArray[nLin,P_CALEND], oListBox:aArray[nLin,P_DATAPROG], oListBox:aArray[nLin,P_SETUP], oListBox:aArray[nLin,P_HORAINI] )

        oListBox:aArray[nLin, P_DATAPROG] := aCalc[1]
        oListBox:aArray[nLin, P_HORAINI ] := aCalc[2] // Hora inicial
        oListBox:aArray[nLin, P_DATAFIM ] := aCalc[3]
        oListBox:aArray[nLin, P_HORAFIM ] := aCalc[4] // Hora final

        // Atualiza a OP da linha alterada ( SC2 )
        UpdOP( oListBox:aArray[nLin,P_RECSC2], oListBox:aArray[nLin, P_ORDEM], oListBox:aArray[nLin, P_OBSERV] )
        
        // Atualiza as Horas Previstas da linha alterada ( SH8 )
        UpdSH8( oListBox:aArray[ nLin, P_OP ], oListBox:aArray[ nLin, P_OPERAC], nLin, AClone( oListBox:aArray ) )

        oListBox:aArray[ nLin, P_MARCA ] := .F.
    Next

    OrdenarDados( .F., nColPos)

    TotalizRecursos( oListBox:aArray ) // Soma as horas por Recurso

    oListBox:Refresh()
    oListBox:SetFocus()
    nLBMarcados := 0

Return


/*/{Protheus.doc} AltColuna
Inverte a marcação da 1a coluna
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 25/08/2021
/*/
Static Function AltColuna()

    Local nLin := 0
    
    For nLin := 1 To Len( oListBox:aArray )

        If PermiteAlterar( oListBox:aArray[ nLin, P_OP ], .T. /*lHeader*/ )

            oListBox:aArray[ nLin, P_MARCA ] := .NOT. oListBox:aArray[ nLin, P_MARCA ]

            // Soma ou diminui a quantidade de registros Marcados
            nLBMarcados := IIF( oListBox:aArray[nLin,P_MARCA], nLBMarcados+1, nLBMarcados-1 )
        Endif
    Next
    oListBox:Refresh()

Return



/*/{Protheus.doc} PermiteAlterar
Função que irá consultar já teve Movimentação (SD3) ou Apontamento (SH6) realizada para a OP.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/08/2021
@param cOP, character, OP atual
@param lHeader, logical, .T. se clicou no Header do grid, .F. se clicou na Linha
@return logical, .T. se pode alterar ou .F. se não pode alterar o Recurso.
/*/
Static Function PermiteAlterar( cOP, lHeader )

    Local lOk    := .T.
    Local cQuery := ""
    Local cAlias := ""
    Local cMsg   := ""
    Local nReg   := 0

    Default lHeader := .F.

    cQuery := "SELECT COUNT(*) AS REG "
	cQuery += "FROM " + RetSqlName('SD3') + " "
	cQuery += "WHERE D3_FILIAL = '" + xFilial("SD3") + "' "
	cQuery += "AND D3_OP = '" + cOP + "' "
	cQuery += "AND D3_ESTORNO <> 'S' "
	cQuery += "AND D_E_L_E_T_  = ' ' "
    cAlias := GetNextAlias()
    dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAlias,.F.,.T. )
        
	/*If (cAlias)->( .NOT. EOF() )
		nReg := (cAlias)->REG
        cMsg := "Movimentação (SD3)"
    EndIf*/
    (cAlias)->( DbCloseArea() )

    If nReg <= 0
        cQuery := ""
        cQuery := "SELECT COUNT(*) AS REG "
        cQuery += "FROM " + RetSqlName('SH6') + " "
        cQuery += "WHERE H6_FILIAL   = '" + xFilial('SH6')+ "' "
        cQuery += "AND H6_OP = '" + cOP + "' "
        cQuery += "AND D_E_L_E_T_ = ' ' "
        cAlias := GetNextAlias()
        dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAlias,.F.,.T. )

        /*If (cAlias)->( .NOT. EOF() )
            nReg := (cAlias)->REG
            cMsg := "Apontamento (SH6)"
        EndIf*/
        (cAlias)->( DbCloseArea() )
    EndIf

    If nReg > 0
        If .NOT. lHeader
            MsgAlert( "OP já tem " +cMsg+ " no recurso atual e não pode ser alterada !", cTitulo )
        EndIf
        lOk := .F.
    EndIf

Return( lOk )



/*/{Protheus.doc} AtuHoras
Calcular a hora de início e fim.
@type function
@version 12.1.27
@author Jorge Alberto - Solutio
@since 14/07/2021
/*/
Static Function AtuHoras()

    Local nPos := 1
    Local nHoraFim := 0
    Local aCalc := {}
    Local dProgram

    If( Len( oListBox:aArray ) > 0 .And. .NOT. Empty( oListBox:aArray[ 1, P_RECURSO ] ) )

        // Primeiro registro de cada campo
        nHoraFim := oListBox:aArray[nPos, P_HORAINI ]
        dProgram := oListBox:aArray[nPos ,P_DATAPROG]

        // Fica dentro do Loop ajustando a HORA INICIAL e FINAL conforme a Ordem 
        For nPos := 1 To Len( oListBox:aArray )

            aCalc := CalcDuracao( oListBox:aArray[nPos,P_TPOPER], oListBox:aArray[nPos,P_SALDO], oListBox:aArray[nPos,P_TEMPAD], oListBox:aArray[nPos,P_LOTEPAD], oListBox:aArray[nPos,P_CALEND], dProgram, oListBox:aArray[nPos,P_SETUP], nHoraFim )

            oListBox:aArray[nPos, P_DATAPROG] := aCalc[1]
            oListBox:aArray[nPos, P_HORAINI ] := aCalc[2] // Hora inicial
            oListBox:aArray[nPos, P_DATAFIM ] := aCalc[3]
            oListBox:aArray[nPos, P_HORAFIM ] := aCalc[4] // Hora final
            dProgram := aCalc[3] // Data final será o início da próxima OP
            
            nHoraFim := oListBox:aArray[nPos, P_HORAFIM]
            
            // Atualiza a OP da linha alterada ( SC2 )
            UpdOP( oListBox:aArray[nPos, P_RECSC2], oListBox:aArray[nPos, P_ORDEM], oListBox:aArray[nPos, P_OBSERV] )

            // Atualiza as Horas Previstas da linha alterada ( SH8 )
            UpdSH8( oListBox:aArray[nPos, P_OP ], oListBox:aArray[nPos, P_OPERAC], nPos, AClone( oListBox:aArray ) )

        Next

    EndIf

    TotalizRecursos( oListBox:aArray ) // Soma as horas por Recurso

Return


/*/{Protheus.doc} ValidCpo
Validação do campo que será alterado
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 22/04/2021
@param nLin, numeric, Linha atual
@param nPosCampo, numeric, Coluna atual
@return logical, .T. se passou pelas validações ou .F. se tem algum problema
/*/
Static Function ValidCpo( nLin, nPosCampo )

    Local lOk := .T.
    Local cHora := ""

    If nPosCampo == P_ORDEM

        If Empty( oListBox:aArray[nLin,nPosCampo] ) .Or. Val( oListBox:aArray[nLin,nPosCampo] ) <= 0
            MsgAlert( "Prioridade deverá ser igual ou superior a 1" )
            lOk := .F.
        Endif

    ElseIf nPosCampo == P_RECURSO

        DbSelectArea("SH1")
        DbSetOrder(1)
        If !DbSeek( xFilial("SH1") + oListBox:aArray[nLin,nPosCampo] )
            MsgAlert( "Recurso informado não foi localizado" )
            lOk := .F.
        Endif
    
    ElseIf nPosCampo == P_DATAPROG

        If Empty( oListBox:aArray[nLin,nPosCampo] ) .Or. oListBox:aArray[nLin,nPosCampo] < dDataBase
            MsgAlert( "Data informada deverá ser igual ou superior ao dia de hoje" )
            lOk := .F.
        Endif

    ElseIf nPosCampo == P_HORAINI

        cHora := AllTrim( oListBox:aArray[nLin,nPosCampo] )

        If( Val( Left( cHora, 2 ) ) < 0 .Or. Val( Left( cHora, 2 ) ) > 23 )
            MsgAlert( "Hora informada inválida" )
            lOk := .F.
        Endif

        If lOk
            If( Val( Right( cHora, 2 ) ) < 0 .Or. Val( Right( cHora, 2 ) ) > 59 )
                MsgAlert( "Minuto informado inválido" )
                lOk := .F.
            Endif
        Endif

    EndIf

Return( lOk )


/*/{Protheus.doc} OrdenarDados
Ordenar os dados na tela por Recurso, Prev. Inicio, Roteiro, Operação, Hora Inicio e Ordem
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 19/04/2021
@param lRecurso, logical, .T. se deve ordenar inicialmente por Recurso, ou .F. se deve ordenar pela coluna Ordem
/*/
Static Function OrdenarDados( lRecurso, nColPos )

    Local nLin := 0
    Default lRecurso := .F.
    Default nColPos := 0
    // #32110 Conforme solicitado pelo usuario Fernando, nao deve ser reordenado pelo nest. Mauro - Solutio. 26/05/2022.
    // If lRecurso
        aSort( oListBox:aArray,,, { |x,y| x[P_RECURSO] + x[P_ORDEM] + x[P_OP] + x[P_OPERAC] <;
                                          y[P_RECURSO] + y[P_ORDEM] + y[P_OP] + y[P_OPERAC] } )
    /*
    Else
        aSort( oListBox:aArray,,, { |x,y| y[P_NEST] + x[P_ORDEM] + x[P_OP] + x[P_OPERAC] <;
                                          x[P_NEST] + y[P_ORDEM] + y[P_OP] + y[P_OPERAC] } )
    Endif
    */
    For nLin := 1 To Len( oListBox:aArray )
        oListBox:aArray[ nLin, P_SEQ ] := cValToChar( nLin )
    Next

    // Quando for alterado algum campo, não atualiza a posição do cursor
    If nColPos <= 0
        oListBox:nAt := 1
        oListBox:ColPos := 1
    Endif
    oListBox:Refresh()
    oListBox:SetFocus()

Return


/*/{Protheus.doc} UpdOP
Atualizar os dados da OP
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 19/04/2021
@param nRecno, numeric, Recno da tabela
@param nOrdem, numeric, Número da Ordem
@param cObs, character, Observação 
/*/
Static Function UpdOP( nRecno, nOrdem, cObs )

    DbSelectArea("SC2")
    DbGoTo( nRecno )
    RecLock( "SC2", .F. )
        SC2->C2_PRIOR   := nOrdem
        SC2->C2_OBS     := cObs
    MsUnLock()

Return


/*/{Protheus.doc} UpdSH8
Atualizar os dados da SH8 - Operações previstas
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 19/04/2021
@param cOP, character, Número da OP
@param cOperac, character, Operação
@param nLin, numeric, Linha origem dos dados
@param aArrayDados, array, Array com os dados de origem
/*/
Static Function UpdSH8( cOP, cOperac, nLin, aArrayDados )

    Local lAltEmpenho := .F.
    Local cFilSD4     := xFilial("SD4")
    // Local nX          := 0
    // Local aAutoCab    := {}
    // Local aAutoItens  := {}

    dbSelectArea("SH8")
    DbSetOrder(1) // H8_FILIAL + H8_OP + H8_OPER + H8_DESDOBR
    If DbSeek( xFilial("SH8") + cOP + cOperac )

        If SH8->H8_DTINI <> aArrayDados[ nLin, P_DATAPROG ]
            lAltEmpenho := .T.
        Endif

        RecLock("SH8", .F. )
		    SH8->H8_RECURSO := aArrayDados[ nLin, P_RECURSO ]
		    SH8->H8_DTINI   := aArrayDados[ nLin, P_DATAPROG ]
		    SH8->H8_HRINI   := aArrayDados[ nLin, P_HORAINI ]
		    SH8->H8_DTFIM   := aArrayDados[ nLin, P_DATAPROG ]
		    SH8->H8_HRFIM   := aArrayDados[ nLin, P_HORAFIM ]
		    SH8->H8_PRIOR   := aArrayDados[ nLin, P_ORDEM ]
            SH8->H8_NEST    := aArrayDados[ nLin, P_NEST ]
            SH8->H8_QTCHAPA := aArrayDados[ nLin, P_CHAPA ]
        MsUnLock()
    Else

        If SH8->H8_DTINI <> aArrayDados[ nLin, P_DATAPROG ]
            lAltEmpenho := .T.
        Endif

        RecLock("SH8", .T. )
            SH8->H8_FILIAL  := xFilial("SH8")
		    SH8->H8_OP      := aArrayDados[ nLin, P_OP ]
		    SH8->H8_OPER    := aArrayDados[ nLin, P_OPERAC ]
		    SH8->H8_RECURSO := aArrayDados[ nLin, P_RECURSO ]
		    SH8->H8_DTINI   := aArrayDados[ nLin, P_DATAPROG ]
		    SH8->H8_HRINI   := aArrayDados[ nLin, P_HORAINI ]
		    SH8->H8_DTFIM   := aArrayDados[ nLin, P_DATAPROG ]
		    SH8->H8_HRFIM   := aArrayDados[ nLin, P_HORAFIM ]
		    SH8->H8_QUANT   := aArrayDados[ nLin, P_SALDO ]
		    SH8->H8_ROTEIRO := aArrayDados[ nLin, P_ROTEIRO ]
		    SH8->H8_SETUP   := aArrayDados[ nLin, P_SETUP ]
            SH8->H8_PRIOR   := aArrayDados[ nLin, P_ORDEM ]
            SH8->H8_NEST    := aArrayDados[ nLin, P_NEST ]
            SH8->H8_QTCHAPA := aArrayDados[ nLin, P_CHAPA ]
		    SH8->H8_FERRAM  := ""
		    SH8->H8_CTRAB   := ""
        MsUnLock()
    Endif


    If lAltEmpenho

        DbSelectArea("SD4")
        DbSetOrder(2) // D4_FILIAL + D4_OP
        DbSeek( cFilSD4 + cOP )
        While SD4->( !EOF() ) .And. SD4->D4_FILIAL + SD4->D4_OP == cFilSD4 + cOP
            RecLock("SD4", .F. )
                SD4->D4_DATA := aArrayDados[ nLin, P_DATAPROG ]
            MsUnLock()
            SD4->( dbSkip() )
        EndDo
        // aAutoCab := { { "D4_OP", cOP, NIL },;
        //               { "INDEX", 2  , NIL } }

        // //Seta o índice da SDC
        // SDC->(dbSetOrder(2))
        
        // DbSelectArea("SD4")
        // DbSetOrder(2) // D4_FILIAL + D4_OP
        // DbSeek( cFilSD4 + cOP )
        // While SD4->( !EOF() ) .And. SD4->D4_FILIAL + SD4->D4_OP == cFilSD4 + cOP

        //     aLine := {}

        //     For nX := 1 To SD4->( FCount() )
                
        //         cField := SD4->(Field(nX))

        //         If AllTrim( cField ) == "D4_DATA"
        //             aAdd( aLine, { cField, aArrayDados[ nLin, P_DATAPROG ], NIL } )
        //         Else
        //             aAdd( aLine, { cField, SD4->(FieldGet(nX)), NIL } )
        //         EndIf
        //     Next nX

        //     aAdd(aLine,{"LINPOS","D4_COD+D4_TRT+D4_LOTECTL+D4_NUMLOTE+D4_LOCAL+D4_OPORIG+D4_SEQ",;
        //                 SD4->D4_COD,;
        //                 SD4->D4_TRT,;
        //                 SD4->D4_LOTECTL,;
        //                 SD4->D4_NUMLOTE,;
        //                 SD4->D4_LOCAL,;
        //                 SD4->D4_OPORIG,;
        //                 SD4->D4_SEQ})

        //     //Adiciona a linha do empenho no array de itens.
        //     aAdd( aAutoItens, aLine )

        //     SD4->( dbSkip() )
        // EndDo
    
        // // Chamar o MATA381 para atualizar o Empenho 
        // lMsErroAuto := .F.
        // MSExecAuto({|x,y,z|MATA381(x,y,z)}, aAutoCab, aAutoItens, 4 /*Alteracao*/)

        // If lMsErroAuto
        //     MsgAlert( "Erro na atualização dos Empenhos da OP " + SC2->C2_OP )
        //     Mostraerro()
        // EndIf          
    Endif
    
Return


/*/{Protheus.doc} AjustaHora
Ajustar a hora para que fique como Caracter com 4 números separados por :
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 27/04/2021
@param cHora, character, Hora em formato caracter
@return character, Hora em formato caracter
/*/
User Function AjustaHora( cHora )
    
    Local cRet    := ""
    Local nSep    := At( '.', cValToChar(cHora) )
    Local nTmHora := 2

    If nSep > 0
        cRet := Alltrim( Transform( cHora, "@E 999999.99" ) )

        //Se o tamanho da hora for menor que 5, adiciona zeros a esquerda
        If Len(cRet) < 5
            cRet := Replicate('0', 5-Len(cRet)) + cRet
        EndIf
        cRet := StrTran(cRet, ',', ':')
    Else
        nSep := At( ':', cValToChar(cHora) )
        nTmHora := Max( nTmHora, Len(cValToChar(cHora)) )

        If nSep  > 0
            cRet := PadL( AllTrim(SubStr( cHora, 1, nSep-1)), nTmHora, '0' ) + ":" + PadL( AllTrim(SubStr( cHora, nSep+1, 2)), 2, '0' )
        Else
            cRet := PadL( cValToChar( cHora ), nTmHora, '0' ) + ':00'
        EndIf
    Endif

Return( cRet )


/*/{Protheus.doc} fHorario
Converte a hora no formato numérico para caracter.
@type function
@version  12.1.25
@author Jorge Alberto - Solutio
@since 16/07/2021
@param nVal, numeric, Hora e minuto
@return variant, Hora formatada e convertida
/*/
Static Function fHorario( nVal )
	
    Local nTmHora := 2
    Local nHor    := 0
    Local nDec    := 0
    Local nMin    := 0
    Local nSeg    := 0
    Local cTime   := ''

    nHor    := INT(nVal)
    nTmHora := Max( nTmHora, Len(cValToChar(nHor)) )

	nDec  := nVal-nHor
	nMin  := nDec*60
	nDec  := nMin-Int(nMin)
	nMin  := Int(nMin)
	nSeg  := nDec*60
	cTime := alltrim(Str(nHor,nTmHora))+":"+Strzero(nMin,2)+":"+Strzero(nSeg,2)

Return( cTime )


/*/{Protheus.doc} TotalizRecursos(
Soma as horas por Recurso
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 18/08/2021
@param aDados, array, Array com os dados do listbox principal
/*/
Static Function TotalizRecursos( aDados )

    Local nLin    := 0
    Local nPos    := 0
    Local cHoras  := ""
    Local nHours  := nMinuts := nSeconds := 0
    Local aTotRec := {}

    If Len( aDados ) >= 1 .And. .NOT. Empty( aDados[ 1, P_RECURSO ] )
        For nLin := 1 To Len( aDados )

            nPos := aScan( aTotRec, {|x| x[1] == aDados[ nLin, P_RECURSO ] } )

            If nPos <= 0
                AADD( aTotRec, Array(4) )
//                AADD( aTotRec, Array(3) )   Assis e Douglas 13/12/22 1433
                nPos := Len( aTotRec )
                
                aTotRec[ nPos, 1 ] := aDados[ nLin, P_RECURSO ]
                aTotRec[ nPos, 2 ] := HorasCalend( aDados[nLin,P_CALEND] )
                aTotRec[ nPos, 3 ] := "00:00:00" 
                aTotRec[ nPos, 4 ] := "00:00:00" 
            EndIf
            
            // Converte para HH:MM:SS
            cHoras := fHorario(aDados[ nLin, P_SETUP ] + ( aDados[ nLin, P_TEMPAD ] * aDados[ nLin, P_SALDO ] ))

            // Extrai as Horas, Minutos e Segundos do tempo convertido
            ExtractTime( cHoras, @nHours , @nMinuts , @nSeconds )
            
            // Soma o tempo (HH:MM:SS) conforme os valores extraídos anteriormente
            aTotRec[ nPos, 3 ] := IncTime( aTotRec[ nPos, 3 ], nHours , nMinuts , nSeconds )
            if aDados[ nLin, P_MARCA ]
                aTotRec[ nPos, 4 ] := IncTime( aTotRec[ nPos, 4 ], nHours , nMinuts , nSeconds )
            endif

        Next
    EndIf

    If Len( aTotRec ) <= 0
        AADD( aTotRec, Array(4) )
    EndIf

    // Ordena por Recurso
    aTotRec := aSort( aTotRec,,, {|x,y| x[1] < y[1] } )

    oLBRec:setArray( aTotRec )
    oLBRec:bLine :={|| { aTotRec[oLBRec:nAt,1], aTotRec[oLBRec:nAt,2], aTotRec[oLBRec:nAt,3] ,aTotRec[oLBRec:nAt,4]} }
    oLBRec:nAt := 1
    oLBRec:Refresh()

Return


/*/{Protheus.doc} HorasCalend
Retorna a menor das Horas cadastradas conforme o calendário para o recurso.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 20/08/2021
@param cCalend, character, Código do Calendário
@return character, Horas alocadas
/*/
Static Function HorasCalend( cCalend )

    Local nTamDia := 1440/(60/nPrecisao)
    Local nInicio := 1
    Local nDias   := 0
    Local cHoras  := ''
    Local cAloc   := ''

    SH7->( DbSeek( xFilial("SH7") + cCalend ) )

    For nDias := 1 to 7
        
        cAloc := Substr( SH7->H7_ALOC, nInicio, nTamDia )
        nInicio += nTamDia

        // Pega o primeiro dia alocado
        If .NOT. Empty( cAloc )
            cHoras := a640Time( cAloc )
            Exit
        EndIf
    Next nDias

Return( cHoras )


/*/{Protheus.doc} ExcluiOP
Aguarda a confirmação para o Processamento da exclusão da OP.
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 20/08/2021
@param aDados, array, Array com os dados no grid principal
/*/
Static Function ExcluiOP( aDados )

    Local nTotLin  := Len(aDados)
    Local nLin     := 0
    Local aOPExc   := {}
    Local lMsg     := .T.

    If nLBMarcados <= 0
        MsgInfo( "Marque um ou mais linhas para realiza a Exclusão." )
        Return
    EndIf

    If MsgNoYes( "Confirma a Exclusão da(s) OP(s) marcadas com todas as suas Operações ?", cTitulo )

        For nLin := 1 To nTotLin

            // Se a OP foi marcada e se ela ainda não foi excluída, pois na tela pode ter a mesma OP com várias Operações diferentes.
            If( aDados[nLin, P_MARCA] .And. aScan( aOPExc,{ |x| x[1] == aDados[ nLin, P_OP ] } ) <= 0 )

                DbSelectArea("SC2")
                DbGoTo( aDados[ nLin, P_RECSC2 ] )

                // Mesma regra do PE_MTA650E.prw
                If( SC2->C2_BATUSR == cCodUsr .Or. cCodUsr $ GETMV("ES_USREOP") )

                    MsgRun( "Excluindo OP " + AllTrim(Transform(aDados[ nLin, P_OP ],"@R 999999.99.9999")) + " aguarde...", cTitulo, {|| FExcluiOP() } )
                    AADD( aOPExc, { aDados[ nLin, P_OP ] } )

                Else
                    If lMsg
                        MsgAlert("Você não possui permissão para excluir Ops de outro usuário.","A T E N Ç Ã O")
                        lMsg := .F.
                    EndIf
                EndIf
            EndIf
        Next

        MsgRun( "Atualizando os dados...  Aguarde...", cTitulo, {|| CarregaDados()} )

    EndIf
Return


/*/{Protheus.doc} FExcluiOP
Chamar o MATA650 para exclusão da OP
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 20/08/2021
/*/
Static Function FExcluiOP()

    Local aMTA650 := {{ "C2_FILIAL" , SC2->C2_FILIAL , NIL,;
                        "C2_NUM"    , SC2->C2_NUM    , NIL,;
                        "C2_ITEM"   , SC2->C2_ITEM   , NIL,;
                        "C2_SEQUEN" , SC2->C2_SEQUEN , NIL,;
                        "C2_ITEMGRD", SC2->C2_ITEMGRD, NIL }}

    lMsErroAuto := .F.
    MSExecAuto( {|x,y| MATA650(x,y) }, aMTA650, 5 /*Exclusão de OP*/ )

    If lMsErroAuto
        Mostraerro()
    EndIf
Return

/*/{Protheus.doc} ExpExcel
Montar uma tela para que o usuário informe o Diretório onde o arquivo será salvo
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
Static Function ExpExcel()

    Local cDir := Space(100)
    Local cArq := "KLLA050.xls"
    Local aRet := {}
    Local aParamBox := {}

    aAdd(aParamBox,{6,"Diretório",cDir,"","","",100,.F.,"Todos os arquivos (*.xls) |*.xls"})

    // Grava a pergunta conforme cada usuário
    If !ParamBox( aParamBox, "Exportar para Excel", @aRet,,,,,,,"KLLA050EE"+cCodUsr,.T.,.T. )
        Return
    EndIf

    cDir  := aRet[1]
    MsgRun( "Gerando e Abrindo arquivo excel...  Aguarde...", cTitulo, {|| GeraXLS( cDir + cArq ) } )
    
Return


/*/{Protheus.doc} GeraXLS
Gerar o arquivo XLS no diretório selecionado pelo usuário
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
@param cDirArq, character, Diretório informado pelo usuário para salvar o arquivo.
/*/
Static Function GeraXLS( cDirArq )

    Local oXls
    Local oExcel     := FWMSEXCEL():New()
    Local nLin       := 0
    Local nCol       := 0
    Local nLenHeader := 0
    Local nHead      := 0
    Local nAlign     := 0
    Local nFormat    := 0
    Local cRecOld    := ""
    Local cAba       := ""
    Local cTabela    := ""
    Local aLinha     := {}

    // aHeader   := { "Seq", "Cliente", "OP", "Produto", "Descrição", "Desc. Oper", "Quant. Orig.", "Saldo OP", "Hr. Inicio", "Hr. Fim", "Observação", "Prev. Início", "Programado" }
    // aCposHead := { P_SEQ, P_CLIENTE, P_OP, P_CODPROD, P_DESCPROD , P_DESCOPER  , P_QUANT       , P_SALDO   , P_HORAINI   , P_HORAFIM, P_OBSERV    , P_DATAINI     , P_DATAPROG   }

    OrdenarDados( .T. /*lRecurso*/ )

    nLenHeader := Len( aHeader )

    For nLin := 1 To Len( oListBox:aArray )

        If cRecOld <> oListBox:aArray[ nLin, P_RECURSO ]

            cAba := "Recurso " + AllTrim( oListBox:aArray[ nLin, P_RECURSO ] )
            cTabela := "Ordens de Produção do " + cAba
            oExcel:AddworkSheet( cAba )
            
            oExcel:AddTable( cAba, cTabela )

            For nHead := 1 To nLenHeader

                If ( aCposHead[nHead] == P_DATAINI .Or. aCposHead[nHead] == P_DATAFIM )
                    nAlign  := 2
                    nFormat := 4
                ElseIf ( aCposHead[nHead] == P_QUANT .Or. aCposHead[nHead] == P_SALDO .Or. aCposHead[nHead] == P_SETUP )
                    nAlign  := 3
                    nFormat := 2
                Else
                    nAlign  := 2
                    nFormat := 1
                EndIf

                // nAlign -> Alinhamento da coluna ( 1-Left,2-Center,3-Right )
                // nFormat -> Codigo de formatação ( 1-General,2-Number,3-Monetário,4-DateTime )
                oExcel:AddColumn( cAba, cTabela, aHeader[nHead], nAlign, nFormat )
            Next

            cRecOld := oListBox:aArray[ nLin, P_RECURSO ]
        Endif

        aLinha := {}
        aLinha := Array( nLenHeader )

        For nCol := 1 To nLenHeader

            If aCposHead[nCol] == P_OP
                aLinha[ nCol ] := Transform( oListBox:aArray[ nLin, aCposHead[nCol] ],"@R 999999.99.9999" )
            ElseIf ( aCposHead[nCol] == P_QUANT .Or. aCposHead[nCol] == P_SALDO .Or. aCposHead[nCol] == P_CHAPA )
                aLinha[ nCol ] := Transform( oListBox:aArray[ nLin, aCposHead[nCol] ],"@E 999,999,999.99" )
            ElseIf aCposHead[nCol] == P_SETUP
                aLinha[ nCol ] := Transform( oListBox:aArray[ nLin, aCposHead[nCol] ], "@E 99.99" )
            Else
                aLinha[ nCol ] := oListBox:aArray[ nLin, aCposHead[nCol] ]
            EndIf
        Next

        oExcel:AddRow( cAba, cTabela, aLinha )

    Next

    // Volta a ordenação original
    OrdenarDados( .F. /*lRecurso*/ )
    
    oExcel:SetLineHeight( 20 ) // Tamanho das Linhas
    oExcel:SetLineVAlign( 2 ) // Alinhamento vertical das linhas será centralizado
    oExcel:Activate()
    oExcel:GetXMLFile( cDirArq )

    oXls := MsExcel():New()
    oXls:WorkBooks:Open( cDirArq  )
    oXls:SetVisible(.T.)
    oXls:Destroy()

Return


/*/{Protheus.doc} Relatorio
Geração do relatório padrão Protheus
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
/*/
Static Function Relatorio()

    Local Cabec1    := ""
	Local Cabec2    := ""
    Private cbTxt	:= ""
    Private cbCont	:= ""
    Private nOrdem 	:= 0
    Private Tamanho	:= "M"
    Private Limite	:= 132
    Private cImpri  := ""
    Private nTotal  := 0
    Private Titulo  := "Distribuição de OP's do Recurso "
    Private cDesc1  := "Esse relatório irá listar as Ordens de Produção "
    Private cDesc2  := "separadas por Recursos."
    Private cDesc3  := ""
    Private aReturn	:= { "Zebrado", 1,"Administração", 2, 1, 1,"",1 }
    Private NomeProg := "KLLA050" 
    Private cPerg	 := ""
    Private nLastKey := 0 
	Private CONTFL   := 01
	Private m_pag    := 01
    Private nTipo    := 18
    Private nLinPrt  := 99
    Private wnrel 	 := "KLLA050"
    Private cString  := ""
    Private lAbortPrint := .F.

    wnrel:=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,,,,,.F.)
    If ( nLastKey == 27 .Or. LastKey() == 27 )
        Return
    Endif

    SetDefault(aReturn,cString,,.F./*lNoAsk*/,Tamanho,2/*Paisagem*/)
    If ( nLastKey == 27 .Or. LastKey() == 27 )
        Return
    Endif

    nTipo := If(aReturn[4]==1,15,18)
    RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLinPrt) },Titulo)

Return


/*/{Protheus.doc} RunReport
Processamento do array aDados para a impressão no relatório
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 09/04/2021
@param Cabec1, character, Cabeçalho 1
@param Cabec2, character, Cabeçalho 2
@param Titulo, character, Título
@param nLinPrt, numeric, Linha do relatório
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLinPrt)

    Local nLBpos := 0
    Local nSeq   := 1
    Local nLenAdados := Len( oListBox:aArray )
    Local cRecOld  := "x.y.z."
    Local cSeparador := Replicate("_",Limite)

    SetRegua( nLenAdados )

    OrdenarDados( .T. ) // Ordenar inicialmente por Recurso
    
    For nLBpos := 1 To nLenAdados

        If lAbortPrint
            @nLinPrt,00 PSAY "*** CANCELADO PELO OPERADOR ***"
            Exit
        Endif

        If( nLinPrt > 60 .Or. cRecOld <> oListBox:aArray[ nLBpos, P_RECURSO ] )
            
            Cabec( Titulo + oListBox:aArray[ nLBpos, P_RECURSO ],Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLinPrt := 6
            
            If cRecOld <> oListBox:aArray[ nLBpos, P_RECURSO ]
                nSeq := 1
            EndIf

            // aHeader   := { "Seq", "Cliente", "OP", "Produto", "Descrição", "Desc. Oper", "Quant. Orig.", "Saldo OP", "Hr. Inicio", "Hr. Fim", "Observação", "Prev. Início", "Programado" }
            // aCposHead := { P_SEQ, P_CLIENTE, P_OP, P_CODPROD, P_DESCPROD , P_DESCOPER  , P_QUANT       , P_SALDO   , P_HORAINI   , P_HORAFIM, P_OBSERV    , P_DATAINI     , P_DATAPROG   }
            @nLinPrt,001 psay aHeader[01]
            @nLinPrt,005 psay Left(aHeader[02],15)
            @nLinPrt,021 psay aHeader[03]
            @nLinPrt,036 psay aHeader[06]
            @nLinPrt,057 psay aHeader[07]
            @nLinPrt,071 psay aHeader[08]
            @nLinPrt,081 psay aHeader[12]
            @nLinPrt,095 psay aHeader[13]
            @nLinPrt,107 psay Left(aHeader[09],7)
            @nLinPrt,116 psay aHeader[10]
            @nLinPrt,125 psay aHeader[11]
            nLinPrt := nLinPrt + 2

            cRecOld := oListBox:aArray[ nLBpos, P_RECURSO ]
        EndIf

        IncRegua()

        //          1         2         3         4         5         6         7         8         9         100       1         2         3         4
        // 12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
        // Seq Cliente         OP             Operação             Quant. Orig.  Saldo OP  Prev. Início  Programado  Hr. Ini  Hr. Fim  Observação
        // 999 123456789012345 123456.99.9999 12345678901234567890  999,999.99 999,999.99   99/99/9999   99/99/9999   99:99    99:99
        //             Produto 1234567890 1234567890123456789012345678901234567890123456789012345678901234567890

        @nLinPrt,001 psay cValToChar( nSeq )
        @nLinPrt,005 psay Left(oListBox:aArray[ nLBpos, aCposHead[2] ],15 )
        @nLinPrt,021 psay Transform( oListBox:aArray[ nLBpos, aCposHead[3] ], "@R 999999.99.9999" )
        @nLinPrt,036 psay Left( oListBox:aArray[ nLBpos, aCposHead[6] ], 20 )
        @nLinPrt,058 psay Transform( oListBox:aArray[ nLBpos, aCposHead[7] ], "@E 999,999.99" )
        @nLinPrt,069 psay Transform( oListBox:aArray[ nLBpos, aCposHead[8] ], "@E 999,999.99" )
        @nLinPrt,082 psay DtoC(oListBox:aArray[ nLBpos, aCposHead[12] ])
        @nLinPrt,095 psay DtoC(oListBox:aArray[ nLBpos, aCposHead[13] ])
        @nLinPrt,108 psay AllTrim(oListBox:aArray[ nLBpos, aCposHead[9] ])
        @nLinPrt,117 psay AllTrim(oListBox:aArray[ nLBpos, aCposHead[10] ])
        
        nLinPrt := nLinPrt + 1

        // Descrição do Produto pode ter até 70 caracteres
        @nLinPrt,013 psay "Produto " + AllTrim(oListBox:aArray[ nLBpos, aCposHead[4] ]) + " " + AllTrim( oListBox:aArray[ nLBpos, aCposHead[5] ] )
        nLinPrt := nLinPrt + 1

        @nLinPrt,001 psay cSeparador
        nLinPrt := nLinPrt + 1
        
        nSeq += 1
	Next

	SET DEVICE TO SCREEN
	If aReturn[5]==1
	   SET PRINTER TO
	   OurSpool(wnrel)
	Endif
	MS_FLUSH()

    OrdenarDados() // Volta a ordenação original

Return
