#INCLUDE "protheus.ch"
#include "totvs.ch"
#INCLUDE 'topconn.ch'
#include "fwmvcdef.ch"
#INCLUDE "jpeg.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"

USER FUNCTION RelatorioBalanca()

    PRIVATE nEmpresa := 1
    PRIVATE nRelatorio := 2
    PRIVATE nOrdem := 1
    PRIVATE nPeriodo := 1
    PRIVATE nArmazem := 1
    PRIVATE lTurno1 := .T.
    PRIVATE lTurno2 := .T.
    PRIVATE lTurno3 := .T.
    PRIVATE lTurno4 := .T.
    PRIVATE lCanceladas := .F.

    PRIVATE aEmpresa := {"01 - HT NUTRI ALIMENTOS LTDA", "21 - HELMUT TESSMAN", "22 - HTO_CTM",  "41 - RECONEX", "45 - HTAGRO-CTE", "61 - FAZ. BUTIA", "62 - PASSO D'AMORA", "90 - BIOMASSA"}
    PRIVATE aRelatorio := {"RECEBIMENTO", "EXPEDIÇÃO", "PÁTIO"}
    PRIVATE aOrdem := {"Prod+Ticket", "Prod+Forn/Clien", "Forn/Clien", "Data + Prod", "Turno"}
    PRIVATE aTurnos := {"01:30->07:30", "07:30->13:30", "13:30->19:30", "19:30->01:30"}
    PRIVATE aPeriodos := {"das 00:00 as 24:00", "das 07:30 as 07:29"}
    PRIVATE aArmazem := {"Todos", "Exped/Moega", "Outros"}

    PRIVATE cCavalo := space(7)
    PRIVATE cCodTransportador := space(10), cNomeTransportador := space(10)
    PRIVATE cCodFornCliente := space(10), cNomeFornCliente := space(30)
    PRIVATE cCodProduto := space(10), cNomeProduto := space(30)

    PRIVATE cNomeEmpresa, cEnderecoEmpresa, cDocumentoEmpresa

    PRIVATE dEntradaData := Date(), dSaidaData := Date()
      
    oDlg = TDialog():New( 0, 0, 700, 900, "Relatórios" ,,,,, CLR_BLACK,CLR_WHITE ,,, .T. )

    oFontPeso := TFont():New('Courier new',,-28,.T.)
    oFontMaior := TFont():New('Courier new',,-18,.T.)
    oFontMenor := TFont():New('Courier new',,-14,.T.)

    oEmpresaGroup := TGroup():New(0,10,280,110,'EMPRESAS',oDlg,,,.T.)
    oEmpresa := TRadMenu():Create(oEmpresaGroup,{|u|If (PCount()==0,nEmpresa,nEmpresa:=u)},10,20,aEmpresa,,{|| AlterarBusca()},,,,,,85,80,,,.T.,.F.)
    oEmpresa:oFont := oFontMenor

    oRelatorioGroup := TGroup():New(0,120,110,200,'RELATÓRIO',oDlg,,,.T.)
    oRelatorio := TRadMenu():Create(oRelatorioGroup,{|u|If (PCount()==0,nRelatorio,nRelatorio:=u)},10,130,aRelatorio,,,,,,,,60,12,,,.T.,.T.)
    oRelatorio:oFont := oFontMenor

    oDataGroup := TGroup():New(130,120,210,200,"Período Data",oDlg,,,.T.)
    TSay():Create(oDataGroup,{||'DE'},140,130,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oEntradaData := TGet():New(150,130, {|u|If( PCount()==0,dEntradaData,dEntradaData:=u ) },oDataGroup,50,10,"@D",,0,16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dEntradaData",,,,.T. )
    oEntradaData:SetContentAlign(0)

    TSay():Create(oDataGroup,{||'ATÉ'},170,130,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oSaidaData := TGet():New(180,130, {|u|If( PCount()==0,dSaidaData,dSaidaData:=u ) },oDataGroup,50,10,"@D",,0,16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dSaidaData",,,,.T. )
    oSaidaData:SetContentAlign(0)

    oHorarioGroup := TGroup():New(220,120,280,200,'Período Hora',oDlg,,,.T.)
    oPeriodo := TRadMenu():Create(oHorarioGroup,{|u|If (PCount()==0,nPeriodo,nPeriodo:=u)},230,130,aPeriodos,,,,,,,,60,12,,,.T.,.T.)

    oHorarioGroup := TGroup():New(0,210,80,300,'Ordem',oDlg,,,.T.)
    oOrdem := TRadMenu():Create(oDlg,{|u|If (PCount()==0,nOrdem,nOrdem:=u)},10,220,aOrdem,,,,,,,,70,12,,,.T.,.T.)
    oOrdem:oFont := oFontMenor

    oVeiculoGroup := TGroup():New(90,210,120,400,'VEÍCULO',oDlg,,,.T.)
    TSay():Create(oDlg,{||'PLACA'},100,220,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCavalo := TGet():Create( oDlg,{|u|If( PCount()==0,cCavalo,cCavalo:=u)},100,250,40,10,"@!@R AAA-9999",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cCavalo,,,, )

    oDadosGroup := TGroup():New(130,210,240,400,'',oDlg,,,.T.)
    TSay():Create(oDlg,{||'TRANSPORTADOR'},140,220,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCodTransportador := TGet():New( 150,220,{|u| If(PCount()>0,cCodTransportador:=u,cCodTransportador)},oDlg,40,10,'@!',{|| BuscarTransportador() },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA4","cCodTransportador",,)
    oNomeTransportador := TGet():Create( oDlg,{|u|If( PCount()==0,cNomeTransportador,cNomeTransportador:=u)},150,260,120,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cNomeTransportador,,,, )
    oNomeTransportador:Disable()

    TSay():Create(oDlg,{||'FORNECEDOR/CLIENTE'},170,220,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCodFornCliente := TGet():New( 180,220,{|u| If(PCount()>0,cCodFornCliente:=u,cCodFornCliente)},oDlg,40,10,'@!',{|| EscolherBusca() },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA1","cCodFornCliente",,)
    oNomeFornCliente := TGet():Create( oDlg,{|u|If( PCount()==0,cNomeFornCliente,cNomeFornCliente:=u)},180,260,120,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cNomeFornCliente,,,, )
    oNomeFornCliente:Disable()

    TSay():Create(oDlg,{||'PRODUTO'},200,220,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCodProduto := TGet():New( 210,220,{|u| If(PCount()>0,cCodProduto:=u,cCodProduto)},oDlg,40,10,'@!',{|| BuscarProduto() },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cCodProduto",,)
    oNomeProduto := TGet():Create( oDlg,{|u|If( PCount()==0,cNomeProduto,cNomeProduto:=u)},210,260,120,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cNomeProduto,,,, )
    oNomeProduto:Disable()

    oArmazemGroup := TGroup():New(240,210,280,400,'ARMAZEM',oDlg,,,.T.)
    oArmazem := TRadMenu():Create(oDlg,{|u|If (PCount()==0,nArmazem,nArmazem:=u)},260,220,aArmazem,,,,,,,,120,12,,,.T.,.T.,.T.,.T.)

    oTurnosGroup := TGroup():New(0,310,80,400,'Turnos',oDlg,,,.T.)
    oTurno1 := TCheckBox():New(10,320,'01:30->07:30',{||lTurno1},oDlg,100,210,,,,,,,,.T.,,,)
    oTurno2 := TCheckBox():New(20,320,'07:30->13:30',{||lTurno2},oDlg,100,210,,,,,,,,.T.,,,)
    oTurno3 := TCheckBox():New(30,320,'13:30->19:30',{||lTurno3},oDlg,100,210,,,,,,,,.T.,,,)
    oTurno4 := TCheckBox():New(40,320,'19:30->01:30',{||lTurno4},oDlg,100,210,,,,,,,,.T.,,,)

    oCancelada := TCheckBox():New(60,320,'Somente Cancelados',{||lCanceladas},oDlg,100,210,,,,,,,,.T.,,,)

    oButtonRelatorio := TButton():New( 290, 260, "GERAR RELATÓRIO", oDlg,{||RelatorioPesagens()}, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. )
    oButtonLimpar := TButton():New( 290, 340, "SAIR", oDlg,{||oDlg:End() }, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. )


    oDlg:Activate( , , , .T. )

Return

Static function RelatorioPesagens(  )
    Local nCont := 0
    PRIVATE aCabecalho := {}
    PRIVATE aDados := {}
    PRIVATE aProdutos := {}
    PRIVATE nLine := 100
    PRIVATE oFont14
    PRIVATE cFile := "relatorio" + DTOS(Date())
    PRIVATE nSomaPesoCr := 0, nSomaPesoLiq := 0, nSomaPesoOrigem := 0
    PRIVATE nCargas := 0

    oFont14   := TFont():New( "Courier New",,14,,.T.,,,,.F.,.F. )
    oFont16   := TFont():New( "Courier New",,16,,.T.,,,,.F.,.F. )
    oPrinter := FWMSPrinter():New(cFile, IMP_PDF, .F.,, .F.,,,, .F.,,,, 1)
    oPrinter:SetPaperSize(9)
    oPrinter:SetLandscape()
    oPrinter:StartPage()

    aCabecalho := {"TICKET", "FILIAL", "ENTRADA", "SAIDA", "TEMPO", "PLACA", "FORNEC/CLIENTE", "NOTA FISCAL", "ORIGEM", "ENTRADA", "SAIDA", "LIQUIDO", "LIQ. CORRI", "STATUS"}

    IF TcCanOpen("ZBB01")
        TCDelFile("ZBB01")
    ENDIF

    cSql := " SELECT ZBB_CDPROD, ZBB_DSPROD, ZBB_LOCAL"
    cSql += " FROM ZBB010"
    cSql += " WHERE ZBB_CDPROD != ''"
    cSql += " AND ZBB_CDPROD != '0'"
    cSql += " AND ZBB_FILIAL = '" + Alltrim(Substr(aEmpresa[nEmpresa], 0, 2)) + "'"
    IF !Empty(cCodProduto)
      cSql += " AND ZBB_CDPROD = '" + Alltrim(cCodProduto) + "'"
    ENDIF
    cSql += " GROUP BY ZBB_CDPROD, ZBB_DSPROD, ZBB_LOCAL"
    cSql += " ORDER BY ZBB_CDPROD"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. )

    WHILE !Eof()
        AADD( aProdutos, { ZBB01->ZBB_CDPROD, ZBB01->ZBB_DSPROD, ZBB01->ZBB_LOCAL } )
        DbSkip()
    ENDDO

    ZBB01->(DBCloseArea())

    ImprimirCabecalho()
    
    FOR nCont := 1 To Len(aProdutos)

        cSql := " SELECT * "
        cSql += " FROM ZBB010 "
        cSql += " WHERE D_E_L_E_T_= '' "

        IF nRelatorio == 3
          cSql += " AND ZBB_DATASA=''"
        ELSE
          IF nPeriodo == 1
            cSql += " AND ZBB_DATASA >= '" + DTOS(dEntradaData) + "'"
            cSql += " AND ZBB_DATASA <= '" + DTOS(dSaidaData) + "'"
          ELSE
            cSql += " AND (ZBB_DATASA+ZBB_HORASA >= '" + DTOS(dEntradaData) + " 07:30')"
            cSql += " AND (ZBB_DATASA+ZBB_HORASA <= '" + DTOS(dSaidaData) + " 07:29')"
          ENDIF
        ENDIF

        cSql += ' AND ZBB_CANCEL<9' 

        //RECEBIMENTO
        IF nRelatorio == 1
          cSql += ' AND ZBB_PESOEN > ZBB_PESOSA AND ZBB_PESOSA > 0'
        ELSEIF nRelatorio == 2
          cSql += ' AND ZBB_PESOEN < ZBB_PESOSA '
        END IF      

        //PLACA
        IF !Empty(cCavalo)
          cSql += " AND ZBB_PLACAV = '" + cCavalo + "'"
        ENDIF

        //PRODUTO
        cSql += " AND ZBB_CDPROD='" + Alltrim(aProdutos[nCont][1]) + "'"
        cSql += " AND ZBB_DSPROD='" + Alltrim(aProdutos[nCont][2]) + "'"
        cSql += " AND ZBB_LOCAL='" + Alltrim(aProdutos[nCont][3]) + "'"

        IF !Empty(cCodTransportador)
          cSql += " AND ZBB_CDTRAN = '" + AllTrim(cCodTransportador) + "'"
        ENDIF

        //FORNECEDOR
        IF !Empty(cCodFornCliente)
          cSql += " AND ZBB_CDFORN = '" + Alltrim(cCodFornCliente) + "'"
        ENDIF

        IF nEmpresa <> 8
          cSql += " AND ZBB_FILIAL = '" + Alltrim(Substr(aEmpresa[nEmpresa], 0, 2)) + "'"
        ENDIF

        IF nOrdem == 1
          cSql += ' ORDER BY ZBB_DSPROD, ZBB_TCK'
        ELSE
          cSql += ' ORDER BY ZBB_DSPROD, ZBB_DSFORN'
        ENDIF

        DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. )

        IF nLine < 600 .AND. nLine > 500
          oPrinter:EndPage()
          oPrinter:StartPage()
          nLine := 100
          ImprimirCabecalho()
        ENDIF

        IF !empty(ZBB_TCK)
            nLine := nLine + 40
            oPrinter:Say(nLine, 10,   aProdutos[nCont][1], oFont16)
            oPrinter:Say(nLine, 110,   aProdutos[nCont][2], oFont16)
            oPrinter:Say(nLine, 350,   aProdutos[nCont][3], oFont16)
        ENDIF

        WHILE !Eof()
          IF nLine > 550
            oPrinter:EndPage()
            oPrinter:StartPage()
            nLine := 100
            ImprimirCabecalho()
          ENDIF
          nLine := nLine + 20
          oPrinter:Say(nLine, 10, Alltrim(Str(ZBB_TCK)), oFont14)
          oPrinter:Say(nLine, 60, ZBB_FILIAL, oFont14)
          oPrinter:Say(nLine, 90, ZBB_DATAEN, oFont14)
          oPrinter:Say(nLine, 150, ZBB_DATASA, oFont14)
          oPrinter:Say(nLine, 220, ZBB_PLACAV, oFont14)
          oPrinter:Say(nLine, 270, ZBB_PLACAR, oFont14)
          oPrinter:Say(nLine, 320, SUBSTR(ZBB_DSFORN, 0, 25), oFont14)
          oPrinter:Say(nLine, 510, ZBB_NOTAFI, oFont14)
          oPrinter:Say(nLine, 590, Alltrim(Str(ZBB_PESONF)), oFont14)
          oPrinter:Say(nLine, 640, Alltrim(Str(ZBB_PESOEN)), oFont14)
          oPrinter:Say(nLine, 690, Alltrim(Str(ZBB_PESOSA)), oFont14)
          oPrinter:Say(nLine, 740, Alltrim(Str(ZBB_PESOLQ)), oFont14)
          oPrinter:Say(nLine, 790, Alltrim(Str(ZBB_PESOCR)), oFont14)
          nSomaPesoCr := nSomaPesoCr + ZBB_PESOCR
          nSomaPesoLiq := nSomaPesoLiq + ZBB_PESOLQ
          nSomaPesoOrigem := nSomaPesoOrigem + ZBB_PESONF
          nCargas := nCargas + 1
          DbSkip()
        ENDDO

        ZBB01->(DBCloseArea())

    NEXT nCont

    oPrinter:Say(nLine + 20, 590, Alltrim(Str(nSomaPesoOrigem)), oFont14)
    oPrinter:Say(nLine + 40, 590, "Média: "+ Alltrim(Str(nSomaPesoOrigem / nCargas)), oFont14)
    oPrinter:Say(nLine + 40, 740, "Média: "+ Alltrim(Str(nSomaPesoLiq / nCargas)), oFont14)
    oPrinter:Say(nLine + 20, 740, Alltrim(Str(nSomaPesoLiq)), oFont14)
    oPrinter:Say(nLine + 20, 790, Alltrim(Str(nSomaPesoCr)), oFont14)
    oPrinter:Say(nLine + 20, 220, "Nº Cargas: " + Alltrim(Str(nCargas)), oFont14)


    oPrinter:EndPage()
    oPrinter:Preview()
    FreeObj(oPrinter)
    oPrinter := Nil
    
Return

Static Function BuscarTransportador( )

  IF !empty(cCodTransportador)
    IF TcCanOpen("SA04")
      TCDelFile("SA04")
    ENDIF

    cSql := " SELECT A4_NOME"
    cSql += " FROM " + RetSqlName("SA4")
    cSql += " WHERE A4_COD = '" + cCodTransportador + "'"
    cSql += " AND D_E_L_E_T_ = ''"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SA04" , .F., .T. ) 

    WHILE SA04->(!Eof())
      cNomeTransportador := SA04->A4_NOME
      DbSkip()
    ENDDO

    SA04->(DBCloseArea())
  ENDIF

Return(.T.)

Static Function AlterarBusca( )
  IF nRelatorio == 2
    oCodFornCliente:CF3 := 'SA1'
  ELSE
    oCodFornCliente:CF3 := 'SA2'
  ENDIF
Return(.T.)

Static Function EscolherBusca( )
  IF nRelatorio == 2
    BuscarCliente()
  ELSE
    BuscarFornecedor()
  ENDIF
Return(.T.)

Static Function BuscarCliente( )

  oCodFornCliente:CF3 := 'SA1'

  IF !Empty(cCodFornCliente)
    IF TcCanOpen("SA01")
      TCDelFile("SA01")
    ENDIF

    cSql := " SELECT A1_NOME "
    cSql += " FROM " + RetSqlName("SA1")
    cSql += " WHERE A1_COD='" + cCodFornCliente + "'" 
    cSql += " AND D_E_L_E_T_=''"
    cSql += " AND A1_MSBLQL<>'1'"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SA01" , .F., .T. ) 

    WHILE SA01->(!Eof())
      cNomeFornCliente := SA01->A1_NOME
      DbSkip()
    ENDDO

    SA01->(DBCloseArea())
  ENDIF

Return(.T.)

Static Function BuscarFornecedor( )

  oCodFornCliente:CF3 := 'SA2'

  IF !Empty(cCodFornCliente)
    IF TcCanOpen("SA02")
      TCDelFile("SA02")
    ENDIF

    cSql := " SELECT A2_NOME "
    cSql += " FROM " + RetSqlName("SA2")
    cSql += " WHERE A2_COD = '" + cCodFornCliente + "' "
    cSql += " AND D_E_L_E_T_ = ''"
    cSql += " AND A2_MSBLQL <> 1"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SA02" , .F., .T. ) 

    WHILE SA02->(!Eof())
      cNomeFornCliente := SA02->A2_NOME
      DbSkip()
    ENDDO

    SA02->(DBCloseArea())
  ENDIF

Return(.T.)

Static Function BuscarProduto( )

  IF !empty(cCodProduto)
    IF TcCanOpen("SB01")
      TCDelFile("SB01")
    Endif

    cSql := " SELECT B1_ESPECIF, B1_LOCPAD"
    cSql += " FROM " + RetSqlName("SB1")
    cSql += " WHERE B1_COD = '" + cCodProduto + "'"
    cSql += " AND B1_FILIAL = '" + Alltrim(SUBSTR(aEmpresa[nEmpresa], 0, 2)) + "'"
    cSql += " AND D_E_L_E_T_ = ''"
    cSql += " AND B1_MSBLQL <> ''"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SB01" , .F., .T. ) 

    WHILE SB01->(!Eof())
      cNomeProduto := SB01->B1_ESPECIF
      DbSkip()
    ENDDO

    SB01->(DBCloseArea())
  END IF

Return(.T.)

Static Function ImprimirCabecalho()
    oPrinter:SayBitmap( 20, 20, 'HTNUTRI25.bmp', 60, 70)
    oPrinter:Say(80, 120,  'MOVIMENTO', oFont14)
    oPrinter:Say(80, 660,  'PESAGENS', oFont14)

    oPrinter:Say(100, 10,  'Ticket', oFont14)
    oPrinter:Say(100, 50,  'Filial', oFont14)
    oPrinter:Say(100, 100,  'Entrada', oFont14)
    oPrinter:Say(100, 150, 'Saída', oFont14)
    oPrinter:Say(100, 250, 'Placa', oFont14)
    oPrinter:Say(100, 340, 'Fornec/Cliente', oFont14)
    oPrinter:Say(100, 500, 'Nota Fiscal', oFont14)
    oPrinter:Say(100, 580, 'Origem', oFont14)
    oPrinter:Say(100, 630, 'Entrada', oFont14)
    oPrinter:Say(100, 690, 'Saída', oFont14)
    oPrinter:Say(100, 730, 'Líquido', oFont14)
    oPrinter:Say(100, 790, 'Corrig.', oFont14)
Return(.T.)
