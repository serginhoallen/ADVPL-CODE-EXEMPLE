#INCLUDE "TOTVS.ch"
#INCLUDE "TOPCONN.ch"

STATIC PCAB_CODPROD     := 01
STATIC PCAB_DESCPROD    := 02
STATIC PCAB_UM          := 03
STATIC PCAB_TIPO        := 04
STATIC PCAB_QTDPREV     := 05
STATIC PCAB_QTDNEC      := 06
STATIC PCAB_SLDATU      := 07
STATIC PCAB_NUMMRP      := 08

STATIC PITEM_TIPO       := 01
STATIC PITEM_DOC        := 02
STATIC PITEM_DATA       := 03
STATIC PITEM_DTPRF      := 04
STATIC PITEM_QUANT      := 05
STATIC PITEM_TPOP       := 06
STATIC PITEM_SEQMRP     := 07
STATIC PITEM_ITEM       := 08
STATIC PITEM_CODFOR     := 09
STATIC PITEM_NOMEFOR    := 10

/*/{Protheus.doc} KLLC020
Gerenciamento de Pedidos Firmes Excedentes
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/04/2021
/*/
User Function KLLC020()

    Local oSize
    Local oSizeSup
    Local oSizeInf
    Local oSizePrev
    Local oSizeNece
    Local oDlg

    Private oBrwCab
    Private oBrwPrev
    Private oBrwNece
    Private oGgpOpcoes
    Private oGgpCab
    Private oGgpPrev
    Private oGgpNece
    Private oGetNeceTot
    Private oGetPrvOP
    Private oGetPrvPC
    Private aDados       := {}
    Private aItPrev      := {}
    Private aItNece      := {}
    Private nTotPrvOP    := 0
    Private nTotPrvPC    := 0
    Private nTotNece     := 0
    Private cTitulo      := "Gerenciamento de Pedidos Firmes Excedentes"
    Private cZKQTENTRPct := X3Picture( "CZK_QTENTR" )
    Private cZKQTSAIDPct := X3Picture( "CZK_QTSAID" )
    Private cCodMRPDe    := ""
    Private cPljMRPDe    := ""
    Private cPljMRPAte   := ""
    Private dEntregaDe   := CtoD('')
    Private dEntregaAte  := CtoD('')
    Private cCdPrdDe     := ""
    Private cCdPrdAte    := ""
    Private cTpProdDe    := ""
    Private cTpProdAte   := ""
    Private nTpOPPC      := 0

    // #############################################################
	//    Calcula as 2 dimensões, onde cada uma terá seus objetos
    // #############################################################
	oSize := FwDefSize():New( .F. ) // Não terá barra com os botões
	oSize:AddObject( "SUPERIOR", 100, 40, .T., .T. )
	oSize:AddObject( "INFERIOR", 100, 60, .T., .T. )
	oSize:lProp := .T. // Proporcional
	oSize:Process() // Dispara os calculos

    // #############################################################
	//      Divide a Superior em 2
    // #############################################################
	oSizeSup := FwDefSize():New( .F. )
	oSizeSup:aWorkArea := oSize:GetNextCallArea( "SUPERIOR" )
	oSizeSup:AddObject( "OPCOES", 15, 100, .T., .T. )
	oSizeSup:AddObject( "CAB"   , 85, 100, .T., .T. )
	oSizeSup:lLateral := .T. //Calculo em Lateral
	oSizeSup:lProp := .T.
	oSizeSup:Process()

    // #############################################################
	//      Divide a Inferior em 2
    // #############################################################
	oSizeInf := FwDefSize():New( .F. )
	oSizeInf:aWorkArea := oSize:GetNextCallArea( "INFERIOR" )
	oSizeInf:AddObject( "PREV", 60, 100, .T., .T. )
	oSizeInf:AddObject( "NECE", 40, 100, .T., .T. )
	oSizeInf:lLateral := .T. //Calculo em Lateral
	oSizeInf:lProp := .T.
	oSizeInf:Process()

    // #############################################################
	//      Divide o Previsto em 2
    // #############################################################
	oSizePrev := FwDefSize():New( .F. )
	oSizePrev:aWorkArea := oSizeInf:GetNextCallArea( "PREV" )
	oSizePrev:AddObject( "DADOS" , 100, 90, .T., .T. )
	oSizePrev:AddObject( "TOTAIS", 100, 10, .T., .T. )
    oSizePrev:lLateral := .F.
	oSizePrev:lProp := .T.
	oSizePrev:Process()

    // #############################################################
	//      Divide o Necessário em 2
    // #############################################################
	oSizeNece := FwDefSize():New( .F. )
	oSizeNece:aWorkArea := oSizeInf:GetNextCallArea( "NECE" )
	oSizeNece:AddObject( "DADOS" , 100, 90, .T., .T. )
	oSizeNece:AddObject( "TOTAIS", 100, 10, .T., .T. )
    oSizeNece:lLateral := .F.
	oSizeNece:lProp := .T.
	oSizeNece:Process()

    oDlg := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4], cTitulo,,,,nOr(WS_VISIBLE,WS_POPUP),,,,,.T.)

    oGgpOpcoes := TGroup():New(oSizeSup:GetDimension("OPCOES","LININI"),;
                                oSizeSup:GetDimension("OPCOES","COLINI"),;
                                oSizeSup:GetDimension("OPCOES","LINEND"),;
                                oSizeSup:GetDimension("OPCOES","COLEND"),'Opções',oDlg,,,.T.)

    TButton():New(  oSizeSup:GetDimension("OPCOES","LININI")+20,;
                    oSizeSup:GetDimension("OPCOES","COLINI")+10,;
                    "Sair",oGgpOpcoes,{|| oDlg:End() },;
                    035,012,,,,.T.,,"",,,,.F. )
    
    TButton():New(  oSizeSup:GetDimension("OPCOES","LININI")+40,;
                    oSizeSup:GetDimension("OPCOES","COLINI")+10,;
                    "Filtrar",oGgpOpcoes,{|u| Processa( {|| FiltrarDados() }, "Processando...", "Registros" ) },;
                    035,012,,,,.T.,,"",,,,.F. )

    TButton():New(  oSizeSup:GetDimension("OPCOES","LININI")+60,;
                    oSizeSup:GetDimension("OPCOES","COLINI")+10,;
                    "Relatório",oGgpOpcoes,{|u| Relatorio() },;
                    035,012,,,,.T.,,"",,,,.F. )


    // #############################################################
    //      Cabeçalho com os Produtos e Quantidades
    // #############################################################
    oGgpCab := TGroup():New(oSizeSup:GetDimension("CAB","LININI"),;
                            oSizeSup:GetDimension("CAB","COLINI"),;
                            oSizeSup:GetDimension("CAB","LINEND"),;
                            oSizeSup:GetDimension("CAB","COLEND"),'Produtos e Quantidades do MRP',oDlg,,,.T.)

    oBrwCab := TWBrowse():New(  oSizeSup:GetDimension("CAB","LININI")+10,;
                                oSizeSup:GetDimension("CAB","COLINI")+5,;
                                oSizeSup:GetDimension("CAB","XSIZE")-10,;
                                oSizeSup:GetDimension("CAB","YSIZE")-15,;
                                ,,,oGgpCab,,,,{|| MsgRun( "Carregando detalhes, aguarde...", "Detalhes", {|| MostraDet( oBrwCab:nAt, .T. ) } ) },,,,,,,,,,.T./*lPixel*/ )


    // #############################################################
    //      Itens com os dados Previstos
    // #############################################################
    oGgpPrev := TGroup():New(  oSizeInf:GetDimension("PREV","LININI"),;
                               oSizeInf:GetDimension("PREV","COLINI"),;
                               oSizeInf:GetDimension("PREV","LINEND"),;
                               oSizeInf:GetDimension("PREV","COLEND"),'Previstos do MRP ( P.C. e/ou O.P. )',oDlg,,,.T.)

	oBrwPrev := TcBrowse():New( oSizePrev:GetDimension("DADOS","LININI")+5,;
                                oSizePrev:GetDimension("DADOS","COLINI")+2,;
                                oSizePrev:GetDimension("DADOS","XSIZE")-2,;
                                oSizePrev:GetDimension("DADOS","YSIZE")-5;
                                ,,,,oGgpPrev,,,,,,,,,,,,,,.T./*lPixel*/ )
    
    oGetPrvOP := TGet():New( oSizePrev:GetDimension("TOTAIS","LININI")+2,;
                             oSizePrev:GetDimension("TOTAIS","COLINI")+10,;
                             {|u| If(PCount()>0,nTotPrvOP:=u,nTotPrvOP)},oGgpPrev,050,008,cZKQTENTRPct,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nTotPrvOP",,,,,.T.,,"Qtde total por OP",1)
    oGetPrvOP:Disable()

    oGetPrvPC := TGet():New( oSizePrev:GetDimension("TOTAIS","LININI")+2,;
                             oSizePrev:GetDimension("TOTAIS","COLINI")+90,;
                             {|u| If(PCount()>0,nTotPrvPC:=u,nTotPrvPC)},oGgpPrev,050,008,cZKQTENTRPct,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nTotPrvPC",,,,,.T.,,"Qtde total por PC",1)
    oGetPrvPC:Disable()

    // #############################################################
    //      Itens com os dados Necessário
    // #############################################################
    oGgpNece := TGroup():New(  oSizeInf:GetDimension("NECE","LININI"),;
                               oSizeInf:GetDimension("NECE","COLINI"),;
                               oSizeInf:GetDimension("NECE","LINEND"),;
                               oSizeInf:GetDimension("NECE","COLEND"),'Necessidades do MRP ( Empenhos )',oDlg,,,.T.)

	oBrwNece := TcBrowse():New( oSizeNece:GetDimension("DADOS","LININI")+5,;
                                oSizeNece:GetDimension("DADOS","COLINI")+2,;
                                oSizeNece:GetDimension("DADOS","XSIZE")-2,;
                                oSizeNece:GetDimension("DADOS","YSIZE")-5;
                                ,,,,oGgpNece,,,,,,,,,,,,,,.T./*lPixel*/ )

    oGetNeceTot := TGet():New( oSizeNece:GetDimension("TOTAIS","LININI")+2,;
                               oSizeNece:GetDimension("TOTAIS","COLINI")+10,;
                               {|u| If(PCount()>0,nTotNece:=u,nTotNece)},oGgpPrev,050,008,cZKQTENTRPct,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nTotNece",,,,,.T.,,"Qtde total",1)
    oGetNeceTot:Disable()


    Processa( {|| FiltrarDados() }, "Processando...", "Registros" )

    If Len( aDados ) > 0
        oDlg:Activate()
    Endif

Return


/*/{Protheus.doc} FiltrarDados
Chamar a tela dos parâmetros e carregar o array com os registros localizados ( PC e/ou OP ).
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/04/2021
/*/
Static Function FiltrarDados()

    Local cAliQry := ""
    Local cQuery  := ""
    Local nPos    := 0
    Local nTotReg := 0
    Local nReg    := 0
    Local nQtNece := 0
    Local nQtPrev := 0

    If !Pergunte("KLLC020",.T.)
        Return()
    Endif

    cCodMRPDe   := MV_PAR01
    cCodMRPAte  := MV_PAR02
    cCdPrdDe    := MV_PAR03
    cCdPrdAte   := MV_PAR04
    cTpProdDe   := MV_PAR05
    cTpProdAte  := MV_PAR06
    cPljMRPDe   := MV_PAR07
    cPljMRPAte  := MV_PAR08
    nTpOPPC     := MV_PAR09
    dEntregaDe  := MV_PAR10
    dEntregaAte := MV_PAR11
    aDados      := {}

    if( Empty(cCodMRPDe) .And. Empty(cPljMRPDe) .And. Empty(cCdPrdDe) .And. Empty(cTpProdDe) )
        MsgInfo("É necessário informar pelo menos um dos parâmetros DE...ATE, além das Datas !")
        Return()
    Endif

    // Se colocar o Group By com o SUM() nas colunas de quantidade, fica MUITO lenta a consulta no Banco ! Mesmo com a criação de um índice na CZK
    // cQuery += "SELECT CZK.CZK_NRMRP, CZJ.CZJ_PROD, SB1.B1_DESC, SB1.B1_UM, SB1.B1_TIPO, SUM(CZK.CZK_QTENTR) AS CZK_QTENTR, SUM(CZK.CZK_QTSAID) AS CZK_QTSAID "
    // cQuery += "SELECT DISTINCT CZK.CZK_NRMRP, CZJ.CZJ_PROD, SB1.B1_DESC, SB1.B1_UM, SB1.B1_TIPO, CZK.CZK_QTENTR, CZK.CZK_QTSAID "
    // cQuery += "FROM " + RetSqlName( "CZK" ) + "  CZK "
    // cQuery += "INNER JOIN " + RetSqlName( "CZJ" ) + "  CZJ ON ( CZJ.CZJ_FILIAL = '" + xFilial( "CZJ" ) + "' "
    // cQuery +=                                                   "AND CZJ.R_E_C_N_O_ = CZK.CZK_RGCZJ "
    // cQuery +=                                                   "AND CZJ.CZJ_PROD BETWEEN  '" + cCdPrdDe + "' AND '" + cCdPrdAte + "' "
    // cQuery +=                                                   "AND CZJ.D_E_L_E_T_ = ' ' ) "
    // cQuery += "INNER JOIN " + RetSqlName( "CZI" ) + "  CZI ON ( CZI.CZI_FILIAL = CZJ.CZJ_FILIAL "
    // cQuery +=                                                 "AND CZI.CZI_PROD = CZJ.CZJ_PROD "
    // cQuery +=                                                 "AND CZI.CZI_NRMRP = CZJ.CZJ_NRMRP "
    // cQuery +=                                                 "AND CZI.CZI_DTOG BETWEEN '" + DtoS(dEntregaDe) + "' AND '" + DtoS(dEntregaAte) + "' "
    // cQuery +=                                                 "AND CZI.CZI_TPRG IN ('2', '3') "
    // cQuery +=                                                 "AND CZI.CZI_ALIAS IN ('SC7', 'SC2') "
    // cQuery +=                                                 "AND CZI.D_E_L_E_T_ = ' ' ) "
    // cQuery += "INNER JOIN " + RetSqlName( "SB1" ) + "  SB1 ON ( SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' "
    // cQuery +=                                                  "AND SB1.B1_COD = CZJ.CZJ_PROD "
    // cQuery +=                                                  "AND SB1.B1_PLMRP BETWEEN '" + cPljMRPDe + "' AND '" + cPljMRPAte + "' "
    // cQuery +=                                                  "AND SB1.B1_TIPO BETWEEN '" + cTpProdDe + "' AND '" + cTpProdAte + "' "
    // cQuery +=                                                  "AND SB1.D_E_L_E_T_ = ' ' ) "
    // cQuery += "WHERE CZK.CZK_FILIAL = '" + xFilial( "CZK" ) + "' "
    // cQuery +=   "AND CZK.CZK_NRMRP BETWEEN '" + cCodMRPDe + "' AND '" + cCodMRPAte + "' "
    // cQuery +=   "AND ( CZK.CZK_QTENTR > 0 OR CZK.CZK_QTSAID > 0 ) "
    // cQuery +=   "AND CZK.D_E_L_E_T_ = ' ' "
    // cQuery += "ORDER BY CZJ.CZJ_PROD "

    cQuery += "SELECT DISTINCT CASE CZI.CZI_ALIAS "
    cQuery += "        WHEN 'SC7' THEN 'PC' "
    cQuery += "        WHEN 'SD4' THEN 'EMPENHO' "
    cQuery += "        ELSE 'OP' "
    cQuery += "    END TIPO, "
    cQuery += "    CZI.CZI_NRMRP, "
    cQuery += "    CZI.CZI_PROD, "
    cQuery += "    SB1.B1_DESC, "
    cQuery += "    SB1.B1_UM, "
    cQuery += "    SB1.B1_TIPO, "
    cQuery += "    CZI.CZI_DOC, "
    cQuery += "    CZI.CZI_ITEM, "
    cQuery += "    CZI.CZI_DTOG, "
    cQuery += "    CZI.CZI_QUANT, "
    cQuery += "    ( SELECT SUM(B2_QATU) SLDATU "
    cQuery +=       "FROM " + RetSqlName( "SB2" ) + " SB2 "
    cQuery +=       "WHERE SB2.B2_FILIAL = '" + xFilial( "SB2" ) + "' "
    cQuery +=       "AND SB2.B2_COD = CZI.CZI_PROD "
    cQuery +=       "AND SB2.B2_LOCAL BETWEEN '10' AND '98' "
    cQuery +=       "AND SB2.D_E_L_E_T_ = ' ' ) AS SLDATU "
    cQuery += "FROM " + RetSqlName( "CZI" ) + " CZI "
    cQuery += "INNER JOIN " + RetSqlName( "SB1" ) + " SB1 ON (SB1.B1_FILIAL = '" + xFilial( "SB1" ) + "' "
    cQuery += "                        AND SB1.B1_COD = CZI.CZI_PROD "
    cQuery += "                        AND SB1.B1_PLMRP BETWEEN '" + cPljMRPDe + "' AND '" + cPljMRPAte + "' "
    cQuery += "                        AND SB1.B1_TIPO BETWEEN '" + cTpProdDe + "' AND '" + cTpProdAte + "' "
    cQuery += "                        AND SB1.D_E_L_E_T_ = ' ') "
    cQuery += "WHERE CZI.D_E_L_E_T_ = ' ' "
    cQuery += "AND CZI.CZI_FILIAL = '" + xFilial( "CZI" ) + "' "
    cQuery += "AND CZI.CZI_PROD BETWEEN  '" + cCdPrdDe + "' AND '" + cCdPrdAte + "' "
    cQuery += "AND CZI.CZI_NRMRP BETWEEN '" + cCodMRPDe + "' AND '" + cCodMRPAte + "' "
    cQuery += "AND CZI.CZI_DTOG BETWEEN '" + DtoS(dEntregaDe) + "' AND '" + DtoS(dEntregaAte) + "' "
    cQuery += "AND CZI.CZI_TPRG IN ('2','3') "
    cQuery += "AND CZI.CZI_ALIAS IN ('SC7','SC2','SD4') "
    cQuery += "ORDER BY CZI.CZI_PROD "

    //Memowrit( "c:\temp\kllC020_cab.sql", cQuery )
    
    cAliQry := GetNextAlias()
    DbUseArea(.T.,"TOPCONECT",TcGenQry(,,cQuery),cAliQry,.F.,.F.)
    TCSetField( cAliQry, "CZI_QUANT", "N", 12, 2 )
    TCSetField( cAliQry, "SLDATU"   , "N", 12, 2 )
    TCSetField( cAliQry, "CZI_DTOG" , "D", 8, 0 )

    DbSelectArea( cAliQry)
    Count To nTotReg
    dbGoTop()
    ProcRegua( nTotReg )

    while (cAliQry)->( !EOF() )

        If AllTrim((cAliQry)->TIPO) == "EMPENHO"
            nQtPrev := 0
            nQtNece := (cAliQry)->CZI_QUANT
        Else // PC e/ou OP
            nQtPrev := (cAliQry)->CZI_QUANT
            nQtNece := 0
        Endif

        nReg += 1
        nPos := aScan( aDados,{ |x| x[PCAB_NUMMRP] == (cAliQry)->CZI_NRMRP .And. x[PCAB_CODPROD] == (cAliQry)->CZI_PROD } )

        If nPos > 0
            aDados[ nPos, PCAB_QTDPREV] += nQtPrev
            aDados[ nPos, PCAB_QTDNEC]  += nQtNece
        Else
            AADD( aDados, { (cAliQry)->CZI_PROD,;
                            (cAliQry)->B1_DESC,;
                            (cAliQry)->B1_UM,;
                            (cAliQry)->B1_TIPO,;
                            nQtPrev,;
                            nQtNece,;
                            (cAliQry)->SLDATU,;
                            (cAliQry)->CZI_NRMRP;
                            } )
        Endif

        IncProc( "Registro " + cValToChar( nReg ) + " de " + cValToChar( nTotReg ) )

        (cAliQry)->( DbSkip() )
    enddo
    (cAliQry)->( DbCloseArea() )

    If Len( aDados ) <= 0
        MsgInfo("Não foram localizados registros conforme os parâmetros informados")
        AADD( aDados, Array( 08, '' ) )
    Endif

    oBrwCab:setArray( aDados )
    oBrwCab:aHeaders  := {"Produto","Descrição","Saldo Atual","UM","Tipo","Qtde Prev.","Qtde Necess." }
    oBrwCab:bLine := {||{   aDados[oBrwCab:nAt,PCAB_CODPROD],;
                            aDados[oBrwCab:nAt,PCAB_DESCPROD],;
                            Transform(aDados[oBrwCab:nAt,PCAB_SLDATU], cZKQTSAIDPct ),;
                            aDados[oBrwCab:nAt,PCAB_UM],;
                            aDados[oBrwCab:nAt,PCAB_TIPO],;
                            Transform(aDados[oBrwCab:nAt,PCAB_QTDPREV], cZKQTENTRPct ),;
                            Transform(aDados[oBrwCab:nAt,PCAB_QTDNEC], cZKQTSAIDPct );
                            } }
    oBrwCab:nAt := 1
    oBrwCab:nRowPos := 1
    oBrwCab:ResetLen()
	oBrwCab:Refresh()

    // Atualiza os Itens
    MostraDet( 1, .T. )
    
Return()



/*/{Protheus.doc} MostraDet
Mostrar os Detalhes do Produto gerado no MRP
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 07/05/2021
@param nLin, numeric, Número da linha selecionado
@param lTela, logical, .T. se foi chamado da Tela e .F. caso foi chamado do Relatório
/*/
Static Function MostraDet( nLin, lTela )

    Local cSeqMRP  := ''
    Local cItem    := ''
    Local cCodFor  := ''
    Local cNomeFor := ''
    Local cQuery   := ''
    Local cFilSC2  := ''
    Local cFilSC7  := ''
    Local cFilSA2  := ''
    Local cFilSD4  := ''
    Local cTpOP    := ''
    Local dDatPRF  := CtoD('')
    Local lAdd     := .F.
    Local cAliTmp  := GetNextAlias()

    Default lTela := .F.
    
    aItNece  := {}
    aItPrev  := {}

    nTotPrvOP := 0
    nTotPrvPC := 0
    nTotNece  := 0

    DbSelectArea("SC7")
    DbSetOrder(4) // C7_FILIAL+C7_PRODUTO+C7_NUM+C7_ITEM+C7_SEQUEN
    cFilSC7 := xFilial("SC7")

    DbSelectArea("SC2")
    DbSetOrder(1)
    cFilSC2 := xFilial("SC2")

    DbSelectArea("SA2")
    DbSetOrder(1)
    cFilSA2 := xFilial("SA2")
    
    DbSelectArea("SD4")
    DbSetOrder(1) // D4_FILIAL + D4_COD + D4_OP + D4_TRT + D4_LOTECTL + D4_NUMLOTE
    cFilSD4 := xFilial("SD4")

    // cQuery += "SELECT CASE CZI.CZI_ALIAS "
    // cQuery +=               "WHEN 'SC7' THEN 'PC' "
    // cQuery +=               "WHEN 'SD4' THEN 'EMPENHO' "
    // cQuery +=               "ELSE 'OP' "
    // cQuery +=         "END TIPO, CZI.CZI_DOC, CZI.CZI_ITEM, CZI.CZI_DTOG, CZI.CZI_QUANT "
    // cQuery += "FROM " + RetSqlName( "CZJ" ) + "  CZJ "
    // cQuery += "INNER JOIN " + RetSqlName( "CZI" ) + "  CZI ON ( CZJ.CZJ_FILIAL = CZI.CZI_FILIAL "
    // cQuery +=                                                   "AND CZJ.CZJ_PROD = CZI.CZI_PROD "
    // cQuery +=                                                   "AND CZJ.CZJ_NRMRP = CZI.CZI_NRMRP "
    // cQuery +=                                                   "AND CZI.CZI_DTOG BETWEEN '" + DtoS(dEntregaDe) + "' AND '" + DtoS(dEntregaAte) + "' "
    // cQuery +=                                                   "AND CZI.CZI_TPRG IN ('2','3') "
    // cQuery +=                                                   "AND CZI.CZI_ALIAS IN ('SC7', 'SC2', 'SD4') "
    // cQuery +=                                                   "AND CZI.D_E_L_E_T_ = ' ') "
    // cQuery += "WHERE CZJ.D_E_L_E_T_ = ' ' "
    // cQuery +=   "AND CZJ.CZJ_FILIAL = '" + xFilial( "CZJ" ) + "' "
    // cQuery +=   "AND CZJ.CZJ_PROD = '" + aDados[ nLin, PCAB_CODPROD ] + "' "
    // cQuery +=   "AND CZJ.CZJ_NRMRP = '" + aDados[ nLin, PCAB_NUMMRP ] + "' "
    // cQuery += "ORDER BY TIPO, CZI.CZI_DOC, CZI.CZI_ITEM, CZJ.CZJ_PROD, CZI.CZI_DTOG "

    cQuery += "SELECT CASE CZI_ALIAS "
    cQuery += "        WHEN 'SC7' THEN 'PC' "
    cQuery += "        WHEN 'SD4' THEN 'EMPENHO' "
    cQuery += "        ELSE 'OP' "
    cQuery += "    END TIPO, "
    cQuery += "    CZI_DOC, "
    cQuery += "    CZI_ITEM, "
    cQuery += "    CZI_DTOG, "
    cQuery += "    CZI_QUANT "
    cQuery += "FROM " + RetSqlName( "CZI" ) + " "
    cQuery += "WHERE D_E_L_E_T_ = ' ' "
    cQuery += "AND CZI_FILIAL = '" + xFilial( "CZI" ) + "' "
    cQuery += "AND CZI_PROD = '" + aDados[ nLin, PCAB_CODPROD ] + "' "
    cQuery += "AND CZI_NRMRP = '" + aDados[ nLin, PCAB_NUMMRP ] + "' "
    cQuery += "AND CZI_DTOG BETWEEN '" + DtoS(dEntregaDe) + "' AND '" + DtoS(dEntregaAte) + "' "
    cQuery += "AND CZI_TPRG IN ('2','3') "
    cQuery += "AND CZI_ALIAS IN ('SC7','SC2','SD4') "
    cQuery += "ORDER BY TIPO, CZI_DOC, CZI_ITEM, CZI_PROD, CZI_DTOG "

    //Memowrit( "c:\temp\kllC020_itens.sql", cQuery )

    DbUseArea(.T.,"TOPCONECT",TcGenQry(,,cQuery),cAliTmp,.F.,.F.)
    TCSetField( cAliTmp, "CZI_QUANT", "N", 12, 2 )
    TCSetField( cAliTmp, "CZI_DTOG" , "D", 08, 0 )

    While (cAliTmp)->( !EOF() ) 

        cItem    := ''
        cCodFor  := ''
        cNomeFor := ''
        dDatPRF  := CtoD('')
        cSeqMRP  := ''
        cTpOP    := ''
        lAdd     := .F.
        
        If AllTrim((cAliTmp)->TIPO) == "EMPENHO"
             If SD4->( DbSeek( cFilSD4 + aDados[ nLin, PCAB_CODPROD ] + AllTrim( (cAliTmp)->CZI_DOC) ) ) //D4_FILIAL + D4_COD + D4_OP + D4_TRT + D4_LOTECTL + D4_NUMLOTE
                
                dDatPRF  := SD4->D4_DATA
                nTotNece += (cAliTmp)->CZI_QUANT

                lAdd := .T.
                If SC2->( DbSeek( cFilSC2 + AllTrim( SD4->D4_OP ) ) )
                    cTpOP := IIF( SC2->C2_TPOP == "F", "Firme", IIF(  SC2->C2_TPOP $ " /P", "Prevista", "" ) )
                Endif
            Endif

        ElseIf AllTrim((cAliTmp)->TIPO) == "PC"
            If SC7->( DbSeek( cFilSC7 + aDados[ nLin, PCAB_CODPROD ] + AllTrim( (cAliTmp)->CZI_DOC) + AllTrim( (cAliTmp)->CZI_ITEM) ) )

                If nTpOPPC == 1
                    lAdd := .T.
                Else
                    If nTpOPPC == 2 .And. SC7->C7_TPOP == "F"
                        lAdd := .T.
                    ElseIf nTpOPPC == 3 .And. SC7->C7_TPOP $ " /P"
                        lAdd := .T.
                    Endif
                Endif

                If ( lAdd .And. SC7->C7_DATPRF >= dEntregaDe .And. SC7->C7_DATPRF <= dEntregaAte )
                    lAdd := .T.
                Else
                    lAdd := .F.
                Endif

                If ( lAdd .And. SC7->C7_SEQMRP <> aDados[ nLin, PCAB_NUMMRP ] .And. .NOT. Empty(SC7->C7_SEQMRP) )
                    lAdd := .F.
                Endif

                If lAdd
                    cItem   := SC7->C7_ITEM
                    cCodFor := SC7->C7_FORNECE
                    dDatPRF := SC7->C7_DATPRF
                    cSeqMRP := SC7->C7_SEQMRP
                    cTpOP   := IIF( SC7->C7_TPOP == "F", "Firme", IIF(  SC7->C7_TPOP $ " /P", "Prevista", "" ) )
                    nTotPrvPC += (cAliTmp)->CZI_QUANT

                    If SA2->( DbSeek( cFilSA2 + SC7->C7_FORNECE ) )
                        cNomeFor := AllTrim(SA2->A2_NOME)
                    Endif
                Endif
            Endif
        ElseIf AllTrim((cAliTmp)->TIPO) == "OP"
            If SC2->( DbSeek( cFilSC2 + AllTrim( (cAliTmp)->CZI_DOC ) ) )

                If nTpOPPC == 1
                    lAdd := .T.
                Else
                    If nTpOPPC == 2 .And. SC2->C2_TPOP == "F"
                        lAdd := .T.
                    ElseIf nTpOPPC == 3 .And. SC2->C2_TPOP $ " /P"
                        lAdd := .T.
                    Endif
                Endif

                If ( lAdd .And. SC2->C2_DATPRF >= dEntregaDe .And. SC2->C2_DATPRF <= dEntregaAte )
                    lAdd := .T.
                Else
                    lAdd := .F.
                Endif

                If ( lAdd .And. SC2->C2_SEQMRP <> aDados[ nLin, PCAB_NUMMRP ] .And. .NOT. Empty(SC2->C2_SEQMRP) )
                    lAdd := .F.
                Endif

                 If lAdd
                    dDatPRF := SC2->C2_DATPRF
                    cSeqMRP := SC2->C2_SEQMRP
                    cTpOP   := IIF( SC2->C2_TPOP == "F", "Firme", IIF(  SC2->C2_TPOP $ " /P", "Prevista", "" ) )
                    nTotPrvOP += (cAliTmp)->CZI_QUANT
                Endif
            Endif
        Endif

        If lAdd

            If AllTrim((cAliTmp)->TIPO) == "EMPENHO"
                AADD( aItNece, { AllTrim((cAliTmp)->TIPO),;
                                (cAliTmp)->CZI_DOC,;
                                (cAliTmp)->CZI_DTOG,;
                                dDatPRF,;
                                (cAliTmp)->CZI_QUANT,;
                                cTpOP;
                                } )
            Else // PC e/ou OP
                AADD( aItPrev, { AllTrim((cAliTmp)->TIPO),;
                                (cAliTmp)->CZI_DOC,;
                                (cAliTmp)->CZI_DTOG,;
                                dDatPRF,;
                                (cAliTmp)->CZI_QUANT,;
                                cTpOP,;
                                cSeqMRP,;
                                cItem,;
                                cCodFor,;
                                cNomeFor;
                                } )
            Endif
        Endif

        (cAliTmp)->( DbSkip() ) 
    EndDo 
    (cAliTmp)->( DbCloseArea() )

    If Len( aItPrev ) <= 0
        AADD( aItPrev, Array( 10 ) )
        aItPrev[1,1] := ''
        aItPrev[1,2] := ''
        aItPrev[1,3] := CtoD('')
        aItPrev[1,4] := CtoD('')
        aItPrev[1,5] := 0
        aItPrev[1,6] := ''
        aItPrev[1,7] := ''
        aItPrev[1,8] := ''
        aItPrev[1,9] := ''
        aItPrev[1,10] := ''
    Endif

    If Len( aItNece ) <= 0
        AADD( aItNece, Array( 06 ) )
        aItNece[1,1] := ''
        aItNece[1,2] := ''
        aItNece[1,3] := CtoD('')
        aItNece[1,4] := CtoD('')
        aItNece[1,5] := 0
        aItNece[1,6] := ''
    Endif

    If lTela

        // #############################################################
        //      Itens com os dados Previstos
        // #############################################################
        oBrwPrev:setArray( aItPrev )
        oBrwPrev:aHeaders  := {"Num. Doc. MRP","Data MRP","Qtde MRP","Seq. MRP","Tipo OP/PC","Prev. Entrega","Item", "Nome Fornec.","Cod. Fornec." }
        oBrwPrev:bLine := {||{  Transform(aItPrev[oBrwPrev:nAt,PITEM_DOC], IIF( Len(AllTrim(aItPrev[oBrwPrev:nAt,PITEM_DOC]))>6, "@R 999999.99.9999", "@R 999999" ) ),;
                                DtoC(aItPrev[oBrwPrev:nAt,PITEM_DATA]),;
                                Transform(aItPrev[oBrwPrev:nAt,PITEM_QUANT], cZKQTENTRPct ),;
                                aItPrev[oBrwPrev:nAt,PITEM_SEQMRP],;
                                aItPrev[oBrwPrev:nAt,PITEM_TPOP],;
                                DtoC(aItPrev[oBrwPrev:nAt,PITEM_DTPRF]),;
                                aItPrev[oBrwPrev:nAt,PITEM_ITEM],;
                                aItPrev[oBrwPrev:nAt,PITEM_NOMEFOR],;
                                aItPrev[oBrwPrev:nAt,PITEM_CODFOR];
                                } }
        oBrwPrev:nAt := 1
        oBrwPrev:nRowPos := 1
        oBrwPrev:ResetLen()
        oBrwPrev:Refresh()
        oBrwPrev:bLDblClick := {|| MsgRun( "Abrindo registro ! Aguarde...", cTitulo, {|| VisualReg( aItPrev, oBrwPrev:nAt, aDados[ nLin, PCAB_CODPROD ] ) } ) }

        oGetPrvOP:Refresh()
        oGetPrvPC:Refresh()

        // #############################################################
        //      Itens com os dados Necessário
        // #############################################################
        oBrwNece:setArray( aItNece )
        oBrwNece:aHeaders  := {"Num. Doc. MRP","Data MRP","Qtde MRP","Dt Empenho","Tipo Empenho" }
        oBrwNece:bLine := {||{  Transform(aItNece[oBrwNece:nAt,PITEM_DOC], "@R 999999.99.9999" ),;
                                DtoC(aItNece[oBrwNece:nAt,PITEM_DATA]),;
                                Transform(aItNece[oBrwNece:nAt,PITEM_QUANT], cZKQTSAIDPct ),;
                                DtoC(aItNece[oBrwNece:nAt,PITEM_DTPRF]),;
                                aItNece[oBrwNece:nAt,PITEM_TPOP];
                                } }
        oBrwNece:nAt := 1
        oBrwNece:nRowPos := 1
        oBrwNece:ResetLen()
        oBrwNece:Refresh()
        oBrwNece:bLDblClick := {|| MsgRun( "Abrindo registro ! Aguarde...", cTitulo, {|| VisualReg( aItNece, oBrwNece:nAt, aDados[ nLin, PCAB_CODPROD ] ) } ) }

        oGetNeceTot:Refresh()

    EndIf

Return



/*/{Protheus.doc} VisualReg
Visualizar o registro posicionado
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/04/2021
@param nLin, numeric, Linha posicionada
/*/
Static Function VisualReg( aItens, nLin, cProd )

    Local nOpc := 0
    Private cCadastro := ""
    Private aRotina   := {}

    If Empty( aItens[nLin,PITEM_DOC] )
        Return
    Endif

    If aItens[nLin,PITEM_TIPO] == "OP"
        
        DbSelectArea("SC2")
        DbSetOrder(1)
        If DbSeek( xFilial("SC2") + AllTrim( aItens[nLin,PITEM_DOC] ) )

            cCadastro := "Consulta a Ordem de Produção"
            A650View("SC2",RecNo(),2)
        Else
            MsgInfo( "Não foi localizada a O.P. !" )
        Endif
    
    ElseIf aItens[nLin,PITEM_TIPO] == 'EMPENHO' 
        
        DbSelectArea("SD4")
        DbSetOrder(2)
        If DbSeek( xFilial("SD4") + AllTrim( aItens[nLin,PITEM_DOC] ) )

            nOpc := AVISO("Selecione uma opção", "Como deseja visualizar o Empenho ", { "Simples", "Múltiplo", "Voltar"}, 1)

            If nOpc == 1
                AxVisual(Alias(),Recno(),2)
            ElseIf nOpc  == 2
                Private l381Auto  := .F.
                Private aSDC      := {}
                aRotina   := {}
                cCadastro := "Consulta de Empenho"

                //--Monta o aRotina para compatibilizacao
                AAdd( aRotina, { '' , '' , 0, 1 } )
                AAdd( aRotina, { '' , '' , 0, 2 } )
                AAdd( aRotina, { '' , '' , 0, 3 } )
                AAdd( aRotina, { '' , '' , 0, 4 } )
                AAdd( aRotina, { '' , '' , 0, 5 } )

                A381Manut(Alias(),Recno(),2)
            Endif
        Else
            MsgInfo( "Não foi localizado Empenho !" )
        Endif
    
    Else
        
        DbSelectArea("SC7")
        DbSetOrder(4) // C7_FILIAL+C7_PRODUTO+C7_NUM+C7_ITEM+C7_SEQUEN
        If DbSeek( xFilial("SC7") + cProd + AllTrim( aItens[nLin,PITEM_DOC] ) )

            Private l120Auto  := .F.
            Private nTipoPed  := 1
            aRotina   := {}
            cCadastro := "Consulta ao Pedido de Compra"
            INCLUI    := .F.
            ALTERA    := .F.

            //--Monta o aRotina para compatibilizacao
            AAdd( aRotina, { '' , '' , 0, 1 } )
            AAdd( aRotina, { '' , '' , 0, 2 } )
            AAdd( aRotina, { '' , '' , 0, 3 } )
            AAdd( aRotina, { '' , '' , 0, 4 } )
            AAdd( aRotina, { '' , '' , 0, 5 } )

            A120Pedido(Alias(),RecNo(),2)
        Else
            MsgInfo( "Não foi localizado o P.C. !" )
        Endif
    Endif

Return


/*/{Protheus.doc} Relatorio
Impressão dos dados que estão na tela
@type function
@version 12.1.25
@author Jorge Alberto - Solutio 
@since 23/04/2021
/*/
Static Function Relatorio()
    
    Local aBkpDados  := aClone(aDados)
    Local Cabec1     := " Produto         Descrição                                                             Qtd.Prev.       Qtd.Necess        Diferença"
	Local Cabec2     := ""

    Private cbTxt	 := ""
    Private cbCont	 := ""
    Private nOrdem 	 := 0
    Private Tamanho	 := "M"
    Private Limite	 := 80
    Private cImpri   := ""
    Private nTotal   := 0
    Private Titulo   := cTitulo
    Private cDesc1   := "Listagem do " + cTitulo
    Private cDesc2   := ""
    Private cDesc3   := ""
    Private aReturn	 := { "Zebrado", 1,"Administração", 2/*Retrato*/, 2, 1,"",1 }
    Private NomeProg := "KLLC020"
    Private cPerg	 := ""
    Private nLastKey := 0 
	Private CONTFL   := 01
	Private m_pag    := 01
    Private nTipo    := 18
    Private nLinPrt  := 99
    Private wnrel 	 := "KLLC020"
    Private cString  := ""
    Private lAbortPrint := .F.

    Begin Sequence

        wnrel := SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,,,,,.F.)
        If ( nLastKey == 27 .Or. LastKey() == 27 )
            Break
        Endif

        SetDefault(aReturn,cString)
        If ( nLastKey == 27 .Or. LastKey() == 27 )
            Break
        Endif

        nTipo := If(aReturn[4]==1,15,18)
        RptStatus({|lEnd| RunReport(@lEnd,Cabec1,Cabec2,Titulo,nLinPrt) },Titulo)

    End Sequence

    aDados := aClone(aBkpDados)
    
Return



/*/{Protheus.doc} RunReport
Processamento do array aDados para a impressão no relatório
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/04/2021
@param lEnd, logical, Cancelamento realizado pelo usuário
@param Cabec1, character, Cabeçalho 1
@param Cabec2, character, Cabeçalho 2
@param Titulo, character, Título
@param nLinPrt, numeric, Linha do relatório
/*/
Static Function RunReport(lEnd,Cabec1,Cabec2,Titulo,nLinPrt)

    Local cProd     := "xyz"
    Local nDif      := 0
    Local nLin      := 0
    Local nDet      := 0
    Local nLnPrt    := 999
    Local nTotLin   := Len(aDados)

    aSort( aDados,,,{ |x,y| x[PCAB_CODPROD] + x[PCAB_TIPO] < y[PCAB_CODPROD] + y[PCAB_TIPO] } )

    SetRegua( nTotLin )
    
    For nLin := 1 To nTotLin

        If nLnPrt > 60
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLnPrt := 8

            cProd := "xyz"
        Endif

        If cProd <> aDados[nLin,PCAB_CODPROD]

            If nLin > 1
                nLnPrt := nLnPrt + 2
            Endif

            //          1         2         3         4         5         6         7         8         9         100       110       120       130
            //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
            //Produto          Descrição                                                             Qtd.Prev.       Qtd.Necess        Diferença
            //0000000001       aaaaaaaaaaaaaaaaaaaaaaaaaaassss                                      999,999,999.99   999,999,999.99   999,999,999.99
            //             Doc             Fornecedor                                Data Prev.      Qtd.Prev.
            //             999999.99.999   999999 - bbbbbbbbbbbbbbbbbbbbbbbbbbbbbb   01/10/2021 999,999,999.99

            @nLnPrt,001 psay aDados[nLin,PCAB_CODPROD] + " " + Left(aDados[nLin,PCAB_DESCPROD],90)
            
            @nLnPrt,082 psay Transform( aDados[nLin,PCAB_QTDPREV], cZKQTENTRPct )

            @nLnPrt,099 psay Transform( aDados[nLin,PCAB_QTDNEC], cZKQTENTRPct )

            nDif := aDados[nLin,PCAB_QTDPREV] - aDados[nLin,PCAB_QTDNEC]

            @nLnPrt,116 psay Transform( nDif, cZKQTENTRPct )
            nLnPrt := nLnPrt + 1

            @nLnPrt,001 psay "            Doc             Fornecedor                                Data Prev.      Qtd.Prev."
            nLnPrt := nLnPrt + 1
            
            cProd := aDados[nLin,PCAB_CODPROD]
        Endif

        // Carrega os detalhes nos arrays aItPrev e aItNece
        MostraDet( nLin, .F. )

        // #############################################################
        //      Dados Previstos
        // #############################################################
        For nDet := 1 To Len( aItPrev )

            If !Empty( aItPrev[nDet,PITEM_DOC] )

                @nLnPrt,013 psay aItPrev[nDet,PITEM_TIPO] + " " + aItPrev[nDet,PITEM_DOC]

                If !Empty( aItPrev[nDet,PITEM_CODFOR])
                    @nLnPrt,030 psay aItPrev[nDet,PITEM_CODFOR] + " - " + Left(aItPrev[nDet,PITEM_NOMEFOR],31)
                Endif

                @nLnPrt,071 psay DtoC(aItPrev[nDet,PITEM_DTPRF])

                @nLnPrt,083 psay Transform( aItPrev[nDet,PITEM_QUANT], cZKQTENTRPct )
                nLnPrt := nLnPrt + 1

                If nLnPrt > 60
                    Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                    nLnPrt := 8

                    cProd := "xyz"
                Endif
            Endif
        Next

        // #############################################################
        //      Dados Necessários
        // #############################################################
        For nDet := 1 To Len( aItNece )

            If !Empty( aItNece[nDet,PITEM_DOC] )
                @nLnPrt,013 psay aItNece[nDet,PITEM_TIPO] + " " + aItNece[nDet,PITEM_DOC]

                @nLnPrt,071 psay DtoC(aItNece[nDet,PITEM_DTPRF])

                @nLnPrt,083 psay Transform( aItNece[nDet,PITEM_QUANT], cZKQTSAIDPct )
                nLnPrt := nLnPrt + 1

                If nLnPrt > 60
                    Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                    nLnPrt := 8

                    cProd := "xyz"
                Endif
            Endif
        Next

        If lEnd
            nLnPrt := nLnPrt + 1
            @nLnPrt,001 psay "<<< CANCELADO PELO USUÁRIO >>>"
            Exit
        EndIf

        IncRegua()
    Next

	SET DEVICE TO SCREEN
	If aReturn[5]==1
	   SET PRINTER TO
	   OurSpool(wnrel)
	Endif
	MS_FLUSH()

Return
