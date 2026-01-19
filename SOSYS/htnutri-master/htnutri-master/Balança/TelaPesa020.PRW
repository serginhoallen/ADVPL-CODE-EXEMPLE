#INCLUDE "OGA190.ch"
#Include "Protheus.ch"
#Include "TOTVS.ch"
#include "fwmvcdef.ch"
#INCLUDE "jpeg.ch"    
#INCLUDE "OGX002.ch"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TBICONN.ch"

#DEFINE BUFFER_LEITURA	32
#DEFINE PORTASERIAL  'S'
#DEFINE PORTATCPIP   'T'
#DEFINE MSECONDS_WAIT 		1000
#DEFINE TRIES_TO_CONNECT 	3
#DEFINE TRIES_TO_READ    	3

Static nPsosVale1		:= 2   // Numero de capturas iguais para considerar o Peso (ex. nPesoVld1 := 2 ,
Static lEhTeste			:=  .F.//IIF( IsInCallStack( 'TESTAR' ),.T., .F.)

Class TelaPesagem 

    Method New() CONSTRUCTOR
    Method CarregarPesagem()
    Method UpdatePesagem()
    Method SalvarPesagem()
    Method ExecutaPesagem()
    Method AtualizarTicket()
    Method ImprimirEtiqueta()
    Method EtiquetaTeste()
    Method BuscarCaminhao()
    Method EscolherBusca()
    Method BuscarFornecedor()
    Method BuscarCliente()
    Method BuscarProduto()
    Method BuscarTransportador()
    Method BuscarPedidoCompra()
    Method BuscarPedVenda()
    Method LimparCampos()
    Method SelecionarFilial()
    Method CalculaCorrecoes()
    Method ValidarCampos()
    Method ValidaPeso()
    Method PopulaCorrecoes()
    Method PreencherDados()
    Method SalvarMedicao()

EndClass
Method New( cUpdate, cPTicket ) Class TelaPesagem

  PRIVATE cUpdPesagem := cUpdate
  PRIVATE oDlg
  PRIVATE oButtonPesar, oButtonSair, oButtonConsulta
  PRIVATE oCavalo, oCarreta, oReboque, oComboEmpresa
  PRIVATE oPedCompra, oPedVenda
  PRIVATE oNota, oPesoNf, oComboUf, oComboLocal
  PRIVATE oCodTransportador, oNomeTransportador, oCodFornCliente, oNomeFornCliente, oCodProduto, oNomeProduto
  PRIVATE oMotorista, oObservacao
  PRIVATE oEntradaPeso, oEntradaData, oEntradaHora
  PRIVATE oSaidaPeso, oSaidaData, oSaidaHora
  PRIVATE oPesoLiq, oPesoDif, oPesoCor, oFrete
  PRIVATE oLabelTicket
  PRIVATE oOperador
  PRIVATE oCorrecoes
  PRIVATE oTimer
  PRIVATE oErroPeso

  PRIVATE nMilissegundos := 2100

  PRIVATE nCaptura := 0, nOperacao := 0 // 3 - Alteração; 2 - Saída ; 1 - Entrada

  PRIVATE aEmpresa := {"01 - HT NUTRI ALIMENTOS", "21 - HELMUT TESSMAN", "41 - RECONEX", "61 - WALTER SZORTIKA", "62 - WALTER E LUCIANE", "63 - WALTER S.T", "90 - BIOMASSA"}
  PRIVATE aUf := {"RS", "SC", "PR", "SP", "AC", "AL", "AP", "AM", "BA", "CE", "ES", "GO", "MA", "MT", "MS", "MG", "PA", "PB", "PE", "PI", "RJ", "RN", "RO", "RR", "SE", "TO", "DF"}
  PRIVATE aLocal := {"EXPED/MOEGA", "OUTRO"}
  PRIVATE cEmpresa := aEmpresa[2] 
  PRIVATE cUf := aUf[1]
  PRIVATE cTicket := ""
  PRIVATE aVetorCorrecoes := {}
  PRIVATE cLocal := aLocal[1]

  nFrete := 2
  aFrete := {'Sim','Não'}

  PRIVATE cCavalo := space(7), cCarreta := space(7), cReboque := space(7)
  PRIVATE cPedCompra := space(10), cPedVenda := space(10)
  PRIVATE cNota := space(10), cPesoNf := space(10)
  PRIVATE cCodTransportador := space(30), cNomeTransportador := space(30), cCodFornCliente := space(30), cNomeFornCliente := space(30), cCodProduto := space(30), cNomeProduto := space(30)
  PRIVATE cMotorista := space(30), cObservacao := space(60)
  PRIVATE cEntradaPeso := space(10)
  PRIVATE cSaidaPeso := space(10)
  Private cDataEnt, cDataSai, cHoraSai, cHoraEnt := ''
  PRIVATE cPesoLiq := space(10), cPesoDif := space(10), cPesoCor := space(10)
  PRIVATE cCorrecoes := space(10)
  PRIVATE cOperador := space(10)

  PRIVATE cNomeEmpresa, cEnderecoEmpresa, cDocumentoEmpresa, cCepEmpresa

  PRIVATE dEntradaData := Date(), dSaidaData := Date()
  PRIVATE cEntradaHora := Time(), cSaidaHora := Time()

    //TCLink()

    oDlg = TDialog():New( 0, 0, 600, 1000, "Tela de Pesagem" ,,,,, CLR_BLACK,CLR_WHITE ,,, .T. )
    oDlg:lEscClose := .F.
    oTimer := TTimer():New(nMilissegundos, {|| ::ExecutaPesagem() }, oDlg )

    oFontPeso := TFont():New('Courier new',,-28,.T.)
    oFontMaior := TFont():New('Courier new',,-18,.T.)
    oFontMenor := TFont():New('Courier new',,-14,.T.)

    TSay():Create(oDlg,{||'Cavalo'},10,10,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCavalo := TGet():Create( oDlg,{|u|If( PCount()==0,cCavalo,cCavalo:=u)},20,10,40,10,"@!@R AAA-NNNN",{|| IIF( !Empty(cCavalo), ::BuscarCaminhao(),) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cCavalo,,,, )
    oCavalo:SetContentAlign(0)
    TSay():Create(oDlg,{||'UF'},10,60,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oComboUf := TComboBox():New(20,60,{|u|if(PCount()>0,cUf:=u,cUf)},aUf,40,10,oDlg,,,,,,.T.,,,,,,,,,'cUf')
    TSay():Create(oDlg,{||'Carreta'},10,110,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCarreta := TGet():Create( oDlg,{|u|If( PCount()==0,cCarreta,cCarreta:=u)},20,110,40,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cCarreta,,,, )
    oCarreta:SetContentAlign(0)
    TSay():Create(oDlg,{||'Reboque'},10,160,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oReboque := TGet():Create( oDlg,{|u|If( PCount()==0,cReboque,cReboque:=u)},20,160,40,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cReboque,,,, )
    oReboque:SetContentAlign(0)

    TSay():Create(oDlg,{||'EMPRESA'},10,220,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oComboEmpresa := TComboBox():New(20,220,{|u|if(PCount()>0,cEmpresa:=u,cEmpresa)},aEmpresa,100,10,oDlg,,,,,,.T.,,,,,,,,,'cEmpresa')

    TSay():Create(oDlg,{||'TICKET'},10,350,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oLabelTicket := TSay():Create(oDlg,{||cTicket},20,350,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)

    TSay():Create(oDlg,{||'CONTRATOS'},40,10,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    TSay():Create(oDlg,{||'Ped. Compra'},50,10,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oPedCompra := TGet():New( 60,10,{|u| If(PCount()>0,cPedCompra:=u,cPedCompra)},oDlg,40,10,'@!',{||IIF( !Empty(cPedCompra), ::BuscarPedidoCompra(),)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SC3","cPedCompra",,)
    TSay():Create(oDlg,{||'Ped. Venda'},50,60,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oPedVenda := TGet():New( 60,60,{|u| If(PCount()>0,cPedVenda:=u,cPedVenda)},oDlg,40,10,'@!',{||IIF( !Empty(cPedVenda), ::BuscarPedVenda(),)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SC5","cPedVenda",,)

    TSay():Create(oDlg,{||'NOTAS'},40,110,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    TSay():Create(oDlg,{||'Nota'},50,110,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oNota := TGet():Create( oDlg,{|u|If( PCount()==0,cNota,cNota:=u)},60,110,40,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cNota,,,, )
    TSay():Create(oDlg,{||'Peso NFs'},50,160,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oPesoNf := TGet():Create( oDlg,{|u|If( PCount()==0,cPesoNf,cPesoNf:=u)},60,160,40,10,"@E",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPesoNf,,,, )

    TSay():Create(oDlg,{||'ENTRADA'},40,220,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    TSay():Create(oDlg,{||'Peso'},50,220,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oEntradaPeso := TGet():Create( oDlg,{|u|If( PCount()==0,cEntradaPeso,cEntradaPeso:=u)},60,220,40,10,"@E",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cEntradaPeso,,,, )
    oEntradaPeso:Disable()
    TSay():Create(oDlg,{||'Data'},50,260,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oEntradaData := TGet():New(60,260, {|u|If( PCount()==0,dEntradaData,dEntradaData:=u ) },oDlg,50,10,"@D",,0,16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dEntradaData",,,,.T. )
    oEntradaData:SetContentAlign(0)
    oEntradaData:Disable()
    TSay():Create(oDlg,{||'Hora'},50,310,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oEntradaHora := TGet():Create( oDlg,{|u|If( PCount()==0,cEntradaHora,cEntradaHora:=u)},60,310,40,10,"@E 99:99",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cEntradaHora,,,, )
    oEntradaHora:SetContentAlign(0)
    oEntradaHora:Disable()

    TSay():Create(oDlg,{||'SAIDA'},40,350,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    TSay():Create(oDlg,{||'Peso'},50,350,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oSaidaPeso := TGet():Create( oDlg,{|u|If( PCount()==0,cSaidaPeso,cSaidaPeso:=u)},60,350,40,10,"@E",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cSaidaPeso,,,, )
    oSaidaPeso:Disable()
    TSay():Create(oDlg,{||'Data'},50,390,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oSaidaData := TGet():New(60,390, {|u|If( PCount()==0,dSaidaData,dSaidaData:=u ) },oDlg,50,10,"@D",,0,16777215,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F. ,,"dSaidaData",,,,.T. )
    oSaidaData:SetContentAlign(0)
    oSaidaData:Disable()
    TSay():Create(oDlg,{||'Hora'},50,440,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oSaidaHora := TGet():Create( oDlg,{|u|If( PCount()==0,cSaidaHora,cSaidaHora:=u)},60,440,40,10,"@E 99:99",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cSaidaHora,,,, )
    oSaidaHora:SetContentAlign(0)
    oSaidaHora:Disable()

    TSay():Create(oDlg,{||'TRANSPORTADOR'},80,10,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCodTransportador := TGet():New( 90,10,{|u| If(PCount()>0,cCodTransportador:=u,cCodTransportador)},oDlg,40,10,'@!',{|| IIF( !Empty(cCodTransportador), ::BuscarTransportador(),)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA4","cCodTransportador",,)
    oNomeTransportador := TGet():Create( oDlg,{|u|If( PCount()==0,cNomeTransportador,cNomeTransportador:=u)},90,50,80,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cNomeTransportador,,,, )
    oNomeTransportador:Disable()

    TSay():Create(oDlg,{||'Pagar Frete?'},80,140,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oFrete := TRadMenu():Create(oDlg,{|u|If (PCount()==0,nFrete,nFrete:=u)},90,140,aFrete,,,,,,,,60,12,,,.T.,.T.)

    TSay():Create(oDlg,{||'PESO'},80,220,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    TSay():Create(oDlg,{||'Liquido'},90,220,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oPesoLiq := TGet():Create( oDlg,{|u|If( PCount()==0,cPesoLiq,cPesoLiq:=u)},100,220,40,10,"@E",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPesoLiq,,,, )
    oPesoLiq:Disable()
    TSay():Create(oDlg,{||'Diferenca'},90,270,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oPesoDif := TGet():Create( oDlg,{|u|If( PCount()==0,cPesoDif,cPesoDif:=u)},100,270,40,10,"@E",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPesoDif,,,, )
    oPesoDif:Disable()
    TSay():Create(oDlg,{||'Correcao'},90,320,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oPesoCor := TGet():Create( oDlg,{|u|If( PCount()==0,cPesoCor,cPesoCor:=u)},100,320,40,10,"@E",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cPesoCor,,,, )
    oPesoCor:Disable()

    TSay():Create(oDlg,{||'FORNECEDOR/CLIENTE'},110,10,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCodFornCliente := TGet():New( 120,10,{|u| If(PCount()>0,cCodFornCliente:=u,cCodFornCliente)},oDlg,40,10,'@!',{||IIF( !Empty(cCodFornCliente), ::EscolherBusca(),)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA2","cCodFornCliente",,)
    oNomeFornCliente := TGet():Create( oDlg,{|u|If( PCount()==0,cNomeFornCliente,cNomeFornCliente:=u)},120,50,80,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cNomeFornCliente,,,, )
    oNomeFornCliente:Disable()

    TSay():Create(oDlg,{||'PRODUTO'},140,10,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oCodProduto := TGet():New( 150,10,{|u| If(PCount()>0,cCodProduto:=u,cCodProduto)},oDlg,40,10,'@!',{||IIF( !Empty(cCodProduto), ::BuscarProduto(),)},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cCodProduto",,)
    oNomeProduto := TGet():Create( oDlg,{|u|If( PCount()==0,cNomeProduto,cNomeProduto:=u)},150,50,120,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cNomeProduto,,,, )
    oNomeProduto:Disable()

    TSay():Create(oDlg,{||'ARMAZEM:'},170,100,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oComboLocal := TComboBox():New(170,130,{|u|if(PCount()>0,cLocal:=u,cLocal)},aLocal,60,10,oDlg,,,,,,.T.,,,,,,,,,'cLocal')

    TSay():Create(oDlg,{||'MOTORISTA'},180,10,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oMotorista := TGet():Create( oDlg,{|u|If( PCount()==0,cMotorista,cMotorista:=u)},190,10,80,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cMotorista,,,, )

    TSay():Create(oDlg,{||'OBSERVACAO'},210,10,,oFontMaior,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oObservacao := TGet():Create( oDlg,{|u|If( PCount()==0,cObservacao,cObservacao:=u)},220,10,100,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cObservacao,,,, )

    TSay():Create(oDlg,{||'Operador'},240,10,,oFontMenor,,,,.T.,CLR_BLACK,CLR_WHITE,200,20)
    oOperador := TGet():Create( oDlg,{|u|If( PCount()==0,cOperador,cOperador:=u)},250,10,80,10,"@!",,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,cOperador,,,, )

    oErroPeso := TSay():Create(oDlg,{||''},270,10,,oFontMenor,,,,.T.,CLR_RED,,200,20)
    oErroPeso:lTransparent = .T.

    IF cUpdate
      oButtonAlterar  := TButton():New( 270, 220, "ALTERAR", oDlg,{||::UpdatePesagem()}, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. )
      oButtonAlterar:SetColor(CLR_BLACK)
      oButtonImprimir := TButton():New( 270, 280, "IMPRIME", oDlg,{||::ImprimirEtiqueta()}, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. )
      oButtonImprimir:SetColor(CLR_BLACK)
      oButtonSair := TButton():New( 270, 400, "SAIR", oDlg,{||oDlg:End(), U_GridConsultaPesagem() }, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. )
      oButtonSair:SetColor(CLR_BLACK)
      oCavalo:Disable()
      ::CarregarPesagem( oGrid:oData:aArray[oGrid:nAt][2] )
    ELSE
      oButtonPesar := TButton():New( 270, 240, "PESAR", oDlg,{||::SalvarPesagem( ), oDlg:End()}, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. ) // Finalização da rotina a cada pesagem
      oButtonPesar:SetColor(CLR_BLACK)
      oButtonLimpar := TButton():New( 270, 320, "LIMPAR", oDlg,{|| ::LimparCampos() }, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. )
      oButtonLimpar:SetColor(CLR_BLACK)
      oButtonSair := TButton():New( 270, 400, "SAIR", oDlg,{||oDlg:End() }, 050,017,,,.F.,.T.,.F.,,.F.,,,.F. )
      oButtonSair:SetColor(CLR_BLACK)
    ENDIF

    oPanel := tPanel():New(120,220,,oDlg,,.T.,,,CLR_WHITE,250,140)
    oCorrecoes := FWBrowse():New()

    oCorrecoes:setDataArray(.T.)
    oCorrecoes:setArray( aVetorCorrecoes )
    oCorrecoes:disableConfig()
    oCorrecoes:disableReport()
    oCorrecoes:setOwner( oPanel )

    oCorrecoes:AddColumn({"TITULO",{||aVetorCorrecoes[oCorrecoes:At(), 1]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oCorrecoes:addColumn({"MEDICAO", {||aVetorCorrecoes[oCorrecoes:nAt,2]}, "C","@!", 1,10,,.T.,,.F.,,"aVetorCorrecoes[oCorrecoes:nAt,2]",,.F.,.T.,,"medicao"})
    oCorrecoes:AddColumn({"INDICE",{||aVetorCorrecoes[oCorrecoes:At(), 3]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})
    oCorrecoes:AddColumn({"DESCONTO",{||aVetorCorrecoes[oCorrecoes:At(), 4]},'C',,1,10,,.F.,,.F.,,,,.F.,.T.,,,})

    oCorrecoes:SetEditCell(.T., {|| ::SalvarMedicao()})

    oCorrecoes:Activate(.T.)

    oDlg:Activate( , , , .T. )

    //TCUnlink()

Return

Method CarregarPesagem( pTicket ) Class TelaPesagem

  IF TcCanOpen("ZBB01")
        TCDelFile("ZBB01")
    Endif

    cSql := " SELECT * "
    cSql += " FROM ZBB010"
    cSql += " WHERE ZBB_TCK = '" + pTicket + "'"

  DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. )

  WHILE ZBB01->(!Eof())
    nOperacao:=3 //ALTERAÇÃO

    ::PreencherDados( ZBB01->ZBB_PLACAR, ZBB01->ZBB_PLAREB, ZBB01->ZBB_CDFORN, ZBB01->ZBB_DSFORN, ZBB01->ZBB_CDPROD, ZBB01->ZBB_DSPROD, ZBB01->ZBB_CDTRAN, ZBB01->ZBB_DSTRAN, ZBB01->ZBB_MOTORI, ZBB01->ZBB_TCK, ZBB01->ZBB_CONTRA, ZBB01->ZBB_NOTAFI, ZBB01->ZBB_PESONF, ZBB01->ZBB_DATAEN, ZBB01->ZBB_HORAEN, ZBB01->ZBB_PESOEN, ZBB01->ZBB_OBS, ZBB01->ZBB_OPEENT, ZBB01->ZBB_DATASA, ZBB01->ZBB_HORASA, ZBB01->ZBB_PESOSA, ZBB01->ZBB_PLACAV, ZBB01->ZBB_PESOLQ, ZBB01->ZBB_PESOCR, (ZBB01->ZBB_PESOEN - ZBB01->ZBB_PESOSA), ZBB01->ZBB_INCOT, ZBB01->ZBB_UF, ZBB01->ZBB_LOCAL, ZBB01->ZBB_FILIAL, ZBB01->ZBB_ORDVEN)
    
    DbSkip()
  ENDDO

  ZBB01->(DBCloseArea())

Return

Method UpdatePesagem() Class TelaPesagem
    
    ::CalculaCorrecoes()
    ::PopulaCorrecoes()

    IF TcCanOpen("ZBB01")
        TCDelFile("ZBB01")
    Endif

    cSql := " SELECT R_E_C_N_O_"
    cSql += " FROM ZBB010"
    cSql += " WHERE ZBB_TCK = '" + cTicket + "'"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. )

	  IF !ZBB01->(eof())
      DbSelectArea("ZBB")
      ZBB->(dbGoto(ZBB01->R_E_C_N_O_))
      BEGIN SEQUENCE 
      RecLock("ZBB",.F.)
        ZBB->ZBB_FILIAL := SUBSTR(cEmpresa, 0, 2)
        ZBB->ZBB_UF     := ALLTRIM(cUf)
        ZBB->ZBB_NOTAFI := cNota
        ZBB->ZBB_CDTRAN := cCodTransportador
        ZBB->ZBB_DSTRAN := cNomeTransportador
        ZBB->ZBB_CDFORN := cCodFornCliente
        ZBB->ZBB_DSFORN := cNomeFornCliente
        ZBB->ZBB_CDPROD := cCodProduto
        ZBB->ZBB_DSPROD := cNomeProduto
        ZBB->ZBB_MOTORI := cMotorista
        ZBB->ZBB_PLACAV := cCavalo
        ZBB->ZBB_PLACAR := cCarreta
        ZBB->ZBB_PLAREB := cReboque
        ZBB->ZBB_OBS    := cObservacao
        ZBB->ZBB_PESOCR := Round(CastToInteger(cPesoCor), 0)
        ZBB->ZBB_LOCAL  := "0" + CastToString(ASCAN(aLocal, cLocal))
        IF nFrete == 1
          ZBB->ZBB_INCOT := 'F'
        ELSE
          ZBB->ZBB_INCOT := 'C'
        ENDIF
      MsUnLock()	
      ZBB->(DBCloseArea())
      END SEQUENCE 
    ENDIF
    ZBB01->(DBCloseArea())

    MSGINFO( 'Pesagem atualizada!', 'Sucesso' )

Return

Method SalvarPesagem( ) Class TelaPesagem
  LOCAL cTurno := '1'
  Local cValidaTkt := AllTrim(cTicket)
  Local oArea

  oTimer:DeActivate()

  IF !::ValidaPeso()
    Return
  ENDIF

  oErroPeso:SetText( "" )

  IF !::ValidarCampos()
    Return
  ENDIF
  IF cTicket == ''
    cTime := TIME()
    IF cTime >= '01:30:00' .AND. cTime < '07:30:00'
      cTurno := '1'
    ELSEIF cTime >= '07:30:00' .AND. cTime < '13:30:00'
      cTurno := '2'
    ELSEIF cTime >= '13:30:00' .AND. cTime < '19:30:00'
      cTurno := '3'
    ELSE
      cTurno := '4'
    ENDIF

    IF TcCanOpen("ZBB01")
        TCDelFile("ZBB01")
    ENDIF

    cSql := " SELECT (MAX(ZBB_TCK) + 1) AS ZBB_TCK"
    cSql += " FROM ZBB010"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. ) 

    WHILE ZBB01->(!Eof())
      cTicket := ZBB01->ZBB_TCK
      cValidaTkt := AllTrim(Str(cTicket))
      oLabelTicket:Refresh()
      
      DbSkip()
    ENDDO
    
    ZBB01->(DBCloseArea())
 
    /*
    Impressão dos dados no console para acompanhar casos de peso zerado.
    Adicionando validação extra do peso no conout e inserção do dado.
    */
    Begin Transaction
    ConOut('Inicio - SalvarPesagem() cTicket == "" ' + cValToChar(cEntradaPeso) + ' Tipo da variavel: ' + ValType(cEntradaPeso))
    if !(ValType(cEntradaPeso) <> 'N' .OR. cEntradaPeso <= 20)
      ConOut('cTicket' + AllTrim(Str(cTicket)))
      ConOut('cEmpresa' + SUBSTR(cEmpresa, 0, 2))
      ConOut('cCavalo' + ALLTRIM(cCavalo))
      ConOut('cCarreta' + ALLTRIM(cCarreta))
      ConOut('cReboque' + ALLTRIM(cReboque))
      ConOut('cNota' + cNota)
      ConOut('cPedCompra' + cPedCompra)
      ConOut('cPedVenda' + cPedVenda)
      ConOut('cPesoNf' + AllTrim(Str(Round(CastToInteger(cPesoNf), 0))))
      ConOut('cEntradaPeso' + AllTrim(Str(Round(CastToInteger(cEntradaPeso), 0))))
      ConOut('Date()' + DtoC(Date()))
      ConOut('TIME()' + ALLTRIM(SUBSTR(TIME(), 0, 5)))
      ConOut('cCodTransportador' + ALLTRIM(cCodTransportador))
      ConOut('cNomeTransportador' + ALLTRIM(cNomeTransportador))
      ConOut('cCodFornCliente' + ALLTRIM(cCodFornCliente))
      ConOut('cNomeFornCliente' + ALLTRIM(cNomeFornCliente))
      ConOut('cCodProduto' + ALLTRIM(cCodProduto))
      ConOut('cNomeProduto' + ALLTRIM(cNomeProduto))
      ConOut('cUf' + ALLTRIM(cUf))
      ConOut('cObservacao' + ALLTRIM(cObservacao))
      ConOut('cMotorista' + ALLTRIM(cMotorista))
      ConOut('Date()' + DtoC(Date()))
      ConOut('cOperador' + ALLTRIM(cOperador))
      ConOut('cTurno' + cTurno)
      ConOut('cLocal' + "0" + CastToString(ASCAN(aLocal, cLocal)))

      DbSelectArea("ZBB")
      DbSetOrder(1)	

      ConOut('Segunda validacao pos conout - SalvarPesagem() ' + cValToChar(cEntradaPeso) + ' Tipo da variavel: ' + ValType(cEntradaPeso))
      if !(ValType(cEntradaPeso) <> 'N' .OR. cEntradaPeso <= 20)
        RecLock("ZBB",.T.)
          ZBB->ZBB_TCK    := cTicket
          ZBB->ZBB_FILIAL := SUBSTR(cEmpresa, 0, 2)
          ZBB->ZBB_PLACAV := ALLTRIM(cCavalo)
          ZBB->ZBB_PLACAR := ALLTRIM(cCarreta)
          ZBB->ZBB_PLAREB := ALLTRIM(cReboque)
          ZBB->ZBB_NOTAFI := cNota
          ZBB->ZBB_CONTRA := cPedCompra
          ZBB->ZBB_ORDVEN := cPedVenda
          ZBB->ZBB_PESONF := Round(CastToInteger(cPesoNf), 0)
          ZBB->ZBB_PESOEN := Round(CastToInteger(cEntradaPeso), 0)
          ZBB->ZBB_DATAEN := DATE()
          ZBB->ZBB_HORAEN := ALLTRIM(SUBSTR(TIME(), 0, 5))
          ZBB->ZBB_CDTRAN := ALLTRIM(cCodTransportador)
          ZBB->ZBB_DSTRAN := ALLTRIM(cNomeTransportador)
          ZBB->ZBB_CDFORN := ALLTRIM(cCodFornCliente)
          ZBB->ZBB_DSFORN := ALLTRIM(cNomeFornCliente)
          ZBB->ZBB_CDPROD := ALLTRIM(cCodProduto)
          ZBB->ZBB_DSPROD := ALLTRIM(cNomeProduto)
          ZBB->ZBB_UF     := ALLTRIM(cUf)
          ZBB->ZBB_OBS    := ALLTRIM(cObservacao)
          ZBB->ZBB_MOTORI := ALLTRIM(cMotorista)
          ZBB->ZBB_DAMBAL := Date()
          ZBB->ZBB_OPEENT := ALLTRIM(cOperador)
          ZBB->ZBB_TS     := cTurno
          ZBB->ZBB_LOCAL  := "0" + CastToString(ASCAN(aLocal, cLocal))
        MsUnLock()
        
        ConOut('Registro gravado com: ' + cValToChar(Round(CastToInteger(cEntradaPeso), 0)))

        cDataEnt := ZBB->ZBB_DATAEN
        cHoraEnt := ZBB->ZBB_HORAEN

        ZBB->(DBCloseArea())

        IF !empty(ALLTRIM(cPedCompra)) .AND. ALLTRIM(cPedCompra) <> ''

          IF TcCanOpen("SZ90")
              TCDelFile("SZ90")
          ENDIF

          cSql := " SELECT (MAX(R_E_C_N_O_) + 1) AS VALOR"
          cSql += " FROM " + RetSqlName("SZ9")

          DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ90" , .F., .T. ) 

          WHILE SZ90->(!Eof())
            nContadorZ9 := SZ90->VALOR
            DbSkip()
          ENDDO

          SZ90->(DBCloseArea())

          cSql := " SELECT * "
          cSql += " FROM " + RetSqlName("SZ8")
          cSql += " WHERE Z8_FILIAL='" + SUBSTR(cEmpresa, 0, 2) + "'"
          cSql += " AND Z8_CONTRAT='" + ALLTRIM( cPedCompra ) + "'"
          cSql += " AND D_E_L_E_T_=''"

          DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ80" , .F., .T. ) 

          WHILE SZ80->(!Eof())

            oArea := getArea()

            DbSelectArea("SZ9")
            SZ9->(dbGoto(nContadorZ9))

            RecLock("SZ9",.T.)
              SZ9->Z9_FILIAL  := SUBSTR(cEmpresa, 0, 2)
              SZ9->Z9_TCK     := AllTrim(Str(cTicket))
              SZ9->Z9_ITEM    := SZ80->Z8_ITEM
              SZ9->Z9_TITULO  := SZ80->Z8_TITULO
            MsUnLock()

            SZ9->(DBCloseArea())

            RESTAREA(oArea)

            DbSkip()
          ENDDO

          SZ80->(DBCloseArea())

        ENDIF

        ::PopulaCorrecoes()
      else 
        MsgAlert('Pesagem com defeito, refaça a pesagem, mas lembre-se de avisar o administrador do sistema depois.', 'Atenção, erro de peso zero')
        DisarmTransaction()
        ::LimparCampos()
        Return
      endif 
    else 
      MsgAlert('Pesagem com defeito, refaça a pesagem, mas lembre-se de avisar o administrador do sistema depois.', 'Atenção, erro de peso zero')
      DisarmTransaction()
      ::LimparCampos()
      Return
    endif 
    End Transaction 
  ELSE
    ::CalculaCorrecoes()

    IF TcCanOpen("ZBB01")
        TCDelFile("ZBB01")
    Endif

    cSql := " SELECT R_E_C_N_O_"
    cSql += " FROM ZBB010"
    cSql += " WHERE ZBB_TCK = '" + cTicket + "'"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. )

    Begin Transaction 
	  IF !ZBB01->(eof())
      ConOut('Carga de saida - SalvarPesagem() else cTicket == "" ' + cValToChar(cSaidaPeso) + ' Tipo da variavel: ' + ValType(cSaidaPeso))
      ConOut('Como esta no campo: ' + cValtochar(Round(CastToInteger(cSaidaPeso), 0)))
      if !(ValType(cSaidaPeso) <> 'N' .OR. cSaidaPeso <= 20)
        DbSelectArea("ZBB")
        ZBB->(dbGoto(ZBB01->R_E_C_N_O_))
        RecLock("ZBB",.F.)
          ZBB->ZBB_FILIAL := SUBSTR(cEmpresa, 0, 2)
          ZBB->ZBB_PESOSA := Round(CastToInteger(cSaidaPeso), 0)
          ZBB->ZBB_DATASA := DATE()
          ZBB->ZBB_HORASA := ALLTRIM(SUBSTR(TIME(), 0, 5))
          ZBB->ZBB_NOTAFI := cNota
          ZBB->ZBB_CONTRA := cPedCompra
          ZBB->ZBB_ORDVEN := cPedVenda
          ZBB->ZBB_PESONF := Round(CastToInteger(cPesoNf), 0)
          ZBB->ZBB_PESOLQ := cPesoLiq
          ZBB->ZBB_PESOCR := Round(CastToInteger(cPesoCor), 0)
          ZBB->ZBB_DAMBAL := Date()
          ZBB->ZBB_OPESAI := cOperador
          ZBB->ZBB_CDTRAN := ALLTRIM(cCodTransportador)
          ZBB->ZBB_DSTRAN := ALLTRIM(cNomeTransportador)
          ZBB->ZBB_CDFORN := ALLTRIM(cCodFornCliente)
          ZBB->ZBB_DSFORN := ALLTRIM(cNomeFornCliente)
          ZBB->ZBB_CDPROD := ALLTRIM(cCodProduto)
          ZBB->ZBB_DSPROD := ALLTRIM(cNomeProduto)
          ZBB->ZBB_LOCAL  := "0" + CastToString(ASCAN(aLocal, cLocal))
          IF nFrete == 1
            ZBB->ZBB_INCOT := 'F'
          ELSE
            ZBB->ZBB_INCOT := 'C'
          ENDIF
        MsUnLock()	

        cDataSai := ZBB->ZBB_DATASA
        cHoraSai := ZBB->ZBB_HORASA
        cDataEnt := ZBB->ZBB_DATAEN
        cHoraEnt := ZBB->ZBB_HORAEN
        ZBB->(DBCloseArea())
      else 
        MsgAlert('Pesagem com defeito, refaça a pesagem, mas lembre-se de avisar o administrador do sistema depois.', 'Atenção, erro de peso zero')
        DisarmTransaction()
        ::LimparCampos()
        Return
      endif 
    ENDIF
    End Transaction

    ZBB01->(DBCloseArea())
    ConOut('Fim - SalvarPesagem() - Peso de saida: ' + cValToChar(Round(CastToInteger(cSaidaPeso), 0)))
    
    // Validação se o peso de saída não foi salvo com outro valor
    if Empty(cValidaTkt)
      ConOut('cValidaTkt vazio')
    else 
      conout('cValidaTkt = ' + cValidaTkt)
    endif  
  ENDIF  


  ::ImprimirEtiqueta(cValidaTkt)
  ::LimparCampos()

Return

Method ImprimirEtiqueta(cValidaTkt) Class TelaPesagem
    Local oFont08   := TFont():New( "Courier New",,08,,.T.,,,,.F.,.F. )
    Local oFont14   := TFont():New( "Courier New",,14,,.T.,,,,.F.,.F. )
    Local oFont20   := TFont():New( "Courier New",,20,,.T.,,,,.F.,.F. )
    Local cPath     := "htnutri_ticket.bmp"
    Local cPrinter
    Local nCorr
    Local cArquivo := ''
    Local aFiles := {}
    Local nFiles
    Local cIPBalanca := AllTrim(SuperGetMV("HT_IPBAL",.F.,'10.0.0.97'))
    Local cIPServidor := AllTrim(SuperGetMV("HT_IPSER",.F.,'10.0.0.153'))
    Local cIPAlex := AllTrim(SuperGetMV("HT_IPALE",.F.,'10.0.0.162'))
    Local cIPPortaria := AllTrim(SuperGetMV("HT_IPPOR",.F.,'10.0.0.51'))

    ConOut(cValidaTkt)
    cTicket := CastToString(cTicket)
    IF Len(GetImpWindows( .F. )) > 0
      conout(Alltrim(GetClientIP()))
      conout(GetImpWindows( .F. )[1])
      conout(Alltrim(cTicket))
    ENDIF

    IF GetClientIP() == cIPBalanca
      cPrinter  := GetImpWindows( .F. )[1] // Balança
      cArquivo := Alltrim(cTicket) + "_tck20_balanca" + SUBSTR(TIME(), 1, 2) + "-" + SUBSTR(TIME(), 4, 2)
    elseif GetClientIP() == cIPServidor
      cPrinter  := GetImpWindows( .F. )[1] // Servidor
      cArquivo := Alltrim(cTicket) + "_tck20_balanca_SRV" + SUBSTR(TIME(), 1, 2) + "-" + SUBSTR(TIME(), 4, 2)
    elseif GetClientIP() == cIPAlex
      cPrinter  := GetImpWindows( .F. )[1] // Alexandro
      cArquivo := Alltrim(cTicket) + "_tck20_balanca_Alexandro" + SUBSTR(TIME(), 1, 2) + "-" + SUBSTR(TIME(), 4, 2)
    ELSEIF GetClientIP() == cIPPortaria
      cPrinter  := GetImpWindows( .F. )[1] // Portaria
      cArquivo := Alltrim(cTicket) + "_tck20_Portaria" + SUBSTR(TIME(), 1, 2) + "-" + SUBSTR(TIME(), 4, 2)
    ENDIF

    If Ping() <= 500
      Sleep(1000)
    else 
      Sleep(3000)
    EndIf 

      oPrinter := FWMSPrinter():New(cArquivo ,IMP_SPOOL,.F.,,.T.,,,cPrinter,.F.,.F.,,,2)
      oPrinter:IsPrinterActive()
      ::SelecionarFilial()

      IF cUpdPesagem .OR. nOperacao == 2
        ::PopulaCorrecoes()
      ENDIF

      cTicket := CastToString(cTicket)
      cPesoLiq := Round(CastToInteger(cPesoLiq), 0)
      cPesoNf := Round(CastToInteger(cPesoNf), 0)
      cPesoCor := Round(CastToInteger(cPesoCor), 0)

      cPesoDif := cPesoLiq - cPesoNf

      IF cPesoNf == 0
        cPesoDif := 0
      END IF

      cEntradaPeso := CastToString(cEntradaPeso)
      cPesoNf := CastToString(cPesoNf)
      cSaidaPeso := CastToString(cSaidaPeso)
      cPesoLiq := CastToString(cPesoLiq)
      cPesoCor := CastToString(cPesoCor)
      cPesoDif := CastToString(cPesoDif)

      oPrinter:SetParm("-RFS")
      oPrinter:StartPage()
      oPrinter:SetPortrait()
      oPrinter:SetPaperSize(0, 300, 80)
      oPrinter:SayBitmap( 10, 20, cPath, 60, 70)

      oPrinter:SetFont(oFont20, .T. )
      oPrinter:Say( 50,90,"BALANÇA",oFont20)

      oPrinter:Say(90, 0,   cNomeEmpresa, oFont08)
      oPrinter:Say(100, 0,  cEnderecoEmpresa, oFont08)
      oPrinter:Say(110, 0,  cCepEmpresa, oFont08)
      oPrinter:Say(120, 0,  cDocumentoEmpresa, oFont08)
      oPrinter:Say(130, 120, "TICKET: " + cTicket, oFont08)
      oPrinter:Say(140, 0,  "ENT: " + cOperador, oFont08)
      IF Empty(cSaidaPeso)
        oPrinter:Say(140, 90, "SAI: ", oFont08)
      ELSE
        oPrinter:Say(140, 90, "SAI: " + cOperador, oFont08)
      ENDIF 
      oPrinter:Say(140, 160, "ANO: " + AllTrim(Str(year(dDatabase))), oFont08)
      oPrinter:Say(150, 0,  "=================================================", oFont08)
      oPrinter:Say(160, 0,  "CAVALO", oFont08)
      oPrinter:Say(170, 0,  cCavalo, oFont08)
      oPrinter:Say(160, 40,  "CARRETA", oFont08)
      oPrinter:Say(170, 40,  cCarreta, oFont08)
      oPrinter:Say(160, 80, "REBOQUE", oFont08)
      oPrinter:Say(170, 80, cReboque, oFont08)
      oPrinter:Say(160, 120, "NOTAFIS", oFont08)
      oPrinter:Say(170, 120, cNota, oFont08)
      oPrinter:Say(160, 160, "PESO NF", oFont08)
      oPrinter:Say(170, 180, cPesoNf, oFont08)
      oPrinter:Say(180, 0,   "CONTRA", oFont08)
      oPrinter:Say(190, 0,   cPedCompra, oFont08)
      oPrinter:Say(180, 60,  "ORDEMV", oFont08)
      oPrinter:Say(190, 60,  cPedVenda, oFont08)
      oPrinter:Say(180, 120, "MOTORISTA", oFont08)
      oPrinter:Say(190, 120, cMotorista, oFont08)
      oPrinter:Say(200, 0,  "TRANSPORTADOR", oFont08)
      oPrinter:Say(210, 0,  cNomeTransportador, oFont08)
      oPrinter:Say(220, 0,  "FORNECEDOR/CLIENTE", oFont08)
      IF AllTrim(cCodFornCliente) == AllTrim(cNomeFornCliente) //FORNECEDOR NOVO
        oPrinter:Say(230, 0,  cNomeFornCliente, oFont08)
      ELSE
        oPrinter:Say(230, 0,  cCodFornCliente + " - " + cNomeFornCliente, oFont08)
      ENDIF
      oPrinter:Say(240, 0,  "PRODUTO - LOCAL:  " + cLocal, oFont08)
      oPrinter:Say(250, 0,  cCodProduto, oFont08)

      oPrinter:SetFont(oFont14, .T. )
      oPrinter:Say(270, 0,  cNomeProduto, oFont14)

      oPrinter:Say(280, 0,  "=================================================", oFont08)
      oPrinter:Say(290, 0,  "ENTRAD", oFont08)
      oPrinter:Say(300, 0,  cEntradaPeso, oFont08)
      oPrinter:Say(290, 40,  "DATA", oFont08)
      oPrinter:Say(290, 80,  "HORA", oFont08)
      IF nOperacao == 2 .OR. nOperacao == 1
        oPrinter:Say(300, 40, SUBSTR(CastToDate(cDataEnt), 0, 5), oFont08)
        oPrinter:Say(300, 80, cHoraEnt, oFont08)
      ELSEif nOperacao == 3
        oPrinter:Say(300, 40, SUBSTR(CastToDate(StoD(cDataEnt)), 0, 5), oFont08)
        oPrinter:Say(300, 80, cHoraEnt, oFont08)
      ENDIF
      oPrinter:Say(290, 110, "|", oFont08)
      oPrinter:Say(300, 110, "|", oFont08)
      oPrinter:Say(290, 120, "SAIDA", oFont08)
      oPrinter:Say(300, 120, cSaidaPeso, oFont08)
      oPrinter:Say(290, 150, "DATA", oFont08)
      oPrinter:Say(290, 180, "HORA", oFont08)
      IF nOperacao == 2 // Saída ou alteração
        oPrinter:Say(300, 150, SUBSTR(CastToDate(cDataSai), 0, 5), oFont08)
        oPrinter:Say(300, 180, cHoraSai, oFont08)
      ElseIf nOperacao == 3
        oPrinter:Say(300, 150, SUBSTR(CastToDate(StoD(cDataSai)), 0, 5), oFont08)
        oPrinter:Say(300, 180, cSaidaHora, oFont08)
      ENDIF
      oPrinter:Say(310, 0,  "-------------------------------------------------------", oFont08)
      oPrinter:Say(320, 0,  "LIQ: ", oFont08)
      IF nOperacao == 2
        oPrinter:Say(320, 20,  cPesoLiq, oFont08)
      ELSE
        oPrinter:Say(320, 20,  "0", oFont08)
      ENDIF
      oPrinter:Say(320, 80, "CORR: ", oFont08)
      oPrinter:Say(320, 110, cPesoCor, oFont08)
      oPrinter:Say(320, 160, "DIF: ", oFont08)
      oPrinter:Say(320, 180, cPesoDif, oFont08)
      oPrinter:Say(330, 0,  "-------------------------------------------------------", oFont08)
      oPrinter:Say(340, 0,  "OBS: " + cObservacao, oFont08)
      oPrinter:Say(370, 0,  "-------------------------------------------------------", oFont08)
      oPrinter:Say(380, 0,  "CORRECOES: ", oFont08)
      nLine := 460

      IF !Empty(aVetorCorrecoes)
        nLine := 390
        FOR nCorr := 1 TO LEN( aVetorCorrecoes )
          oPrinter:Say(nLine, 0,  aVetorCorrecoes[nCorr][1], oFont08) //TITULO
          oPrinter:Say(nLine, 50,  "=", oFont08)
          oPrinter:Say(nLine, 70,  aVetorCorrecoes[nCorr][4] + "KG|", oFont08) //DESCONTO
          oPrinter:Say(nLine, 140,  Alltrim(aVetorCorrecoes[nCorr][2]) + "%", oFont08) //MEDICAO
          nLine := nLine + 20
        NEXT nCorr
      ENDIF

      oPrinter:Say(nLine, 0,  "====================[ " + cTicket + " ]====================", oFont08)
      oPrinter:EndPage()
      oPrinter:IsPrinterActive() // teste impressora
      MS_FLUSH()
      oPrinter:Print()

      //FreeObj(oPrinter)
      oPrinter := Nil

    // Apagando arquivo após o uso
    aFiles := Directory('D:\TOTVS\PRODUCAO\Protheus_Data\spool\' + cArquivo + '.rel',,1,.F.)
    FOR nFiles := 1 TO Len(aFiles)
      Ferase('D:\TOTVS\PRODUCAO\Protheus_Data\spool\' + aFiles[nFiles][1], 1)
      Sleep(1000)
    NEXT nFiles
    MS_FLUSH()
Return(.T.)

Method BuscarCaminhao() Class TelaPesagem

    IIF( Select('ZBB01')  !=0, ZBB01->(DbCLoseArea()  ), )

    cSql := " SELECT TOP 1 * "
    cSql += " FROM ZBB010"
    cSql += " WHERE ZBB_DATASA=''"
    cSql += " AND ZBB_CANCEL<9"
    cSql += " AND ZBB_PLACAV='" + cCavalo + "'"
    cSql += " AND D_E_L_E_T_ = ' '"
    cSql += " ORDER BY ZBB_TCK DESC"
    //cSql += " OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY "

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. ) 

    If ZBB01->(!Eof())
      nOperacao:=2 // SAIDA

      ::PreencherDados( ZBB01->ZBB_PLACAR, ZBB01->ZBB_PLAREB, ZBB01->ZBB_CDFORN, ZBB01->ZBB_DSFORN, ZBB01->ZBB_CDPROD, ZBB01->ZBB_DSPROD, ZBB01->ZBB_CDTRAN, ZBB01->ZBB_DSTRAN, ZBB01->ZBB_MOTORI, ZBB01->ZBB_TCK, ZBB01->ZBB_CONTRA, ZBB01->ZBB_NOTAFI, ZBB01->ZBB_PESONF, ZBB01->ZBB_DATAEN, ZBB01->ZBB_HORAEN, ZBB01->ZBB_PESOEN, ZBB01->ZBB_OBS, ZBB01->ZBB_OPEENT, ZBB01->ZBB_DATASA, ZBB01->ZBB_HORASA, ZBB01->ZBB_PESOSA, ZBB01->ZBB_PLACAV, ZBB01->ZBB_PESOLQ, ZBB01->ZBB_PESOCR, (ZBB01->ZBB_PESOEN - ZBB01->ZBB_PESOSA), ZBB01->ZBB_INCOT, ZBB01->ZBB_UF, ZBB01->ZBB_LOCAL, ZBB01->ZBB_FILIAL, ZBB01->ZBB_ORDVEN)

      //DbSkip()
    EndIf

    ZBB01->(DBCloseArea())

    IF nOperacao == 0
      cSql := " SELECT TOP 1 * "
      cSql += " FROM ZBB010"
      cSql += " WHERE ZBB_CANCEL < 9"
      cSql += " AND ZBB_PLACAV='" + cCavalo + "'"
      cSql += " AND D_E_L_E_T_ = ' '"
      cSql += " ORDER BY ZBB_TCK DESC"
      //cSql += " OFFSET 0 ROWS FETCH NEXT 1 ROWS ONLY"

      DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "ZBB01" , .F., .T. ) 

      nOperacao:=1 // ENTRADA
      WHILE ZBB01->(!Eof())

          ::PreencherDados( ZBB01->ZBB_PLACAR, ZBB01->ZBB_PLAREB, ZBB01->ZBB_CDFORN, ZBB01->ZBB_DSFORN, ZBB01->ZBB_CDPROD, ZBB01->ZBB_DSPROD, ZBB01->ZBB_CDTRAN, ZBB01->ZBB_DSTRAN, ZBB01->ZBB_MOTORI, ZBB01->ZBB_TCK, ZBB01->ZBB_CONTRA, ZBB01->ZBB_NOTAFI, ZBB01->ZBB_PESONF, ZBB01->ZBB_DATAEN, ZBB01->ZBB_HORAEN, ZBB01->ZBB_PESOEN, ZBB01->ZBB_OBS, ZBB01->ZBB_OPEENT, ZBB01->ZBB_DATASA, ZBB01->ZBB_HORASA, ZBB01->ZBB_PESOSA, ZBB01->ZBB_PLACAV, ZBB01->ZBB_PESOLQ, ZBB01->ZBB_PESOCR, (ZBB01->ZBB_PESOEN - ZBB01->ZBB_PESOSA), ZBB01->ZBB_INCOT, ZBB01->ZBB_UF, ZBB01->ZBB_LOCAL, ZBB01->ZBB_FILIAL, ZBB01->ZBB_ORDVEN)

          DbSkip()
      ENDDO

      ZBB01->(DBCloseArea())
    END IF

    oTimer:Activate()

Return(.T.)

Method BuscarProduto( ) Class TelaPesagem

  LOCAL nBdLocal

  IF !empty(cCodProduto)
    IF TcCanOpen("SB01")
      TCDelFile("SB01")
    Endif

    cSql := " SELECT B1_ESPECIF, B1_LOCPAD"
    cSql += " FROM " + RetSqlName("SB1")
    cSql += " WHERE B1_COD = '" + cCodProduto + "'"
    cSql += " AND B1_FILIAL = '" + SUBSTR(cEmpresa, 0, 2) + "'"
    cSql += " AND D_E_L_E_T_ = ''"
    cSql += " AND B1_MSBLQL <> ''"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SB01" , .F., .T. ) 

    WHILE SB01->(!Eof())
      cNomeProduto := SB01->B1_ESPECIF
      nBdLocal := Val(SB01->B1_LOCPAD)

      if AllTrim(SB01->B1_LOCPAD) == 'A1' .OR. nBdLocal == 0
        nBdLocal := 2
      endif

      IF nBdLocal > LEN(aLocal)
        nBdLocal := 2
      ENDIF
      cLocal := aLocal[nBdLocal]
      DbSkip()
    ENDDO

    SB01->(DBCloseArea())
  END IF

  oMotorista:setFocus()

Return(.T.)

Method EscolherBusca( ) Class TelaPesagem
  IF !Empty(cPedVenda)
    ::BuscarCliente()
  ELSE
    ::BuscarFornecedor()
  ENDIF
Return(.T.)

Method BuscarCliente( ) Class TelaPesagem

  oCodFornCliente:CF3 := 'SA1'

  IF !Empty(cCodFornCliente)
    IF TcCanOpen("SA01")
      TCDelFile("SA01")
    ENDIF

    cSql := " SELECT A1_COD, A1_NOME "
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

  oCodProduto:setFocus()

Return(.T.)

Method BuscarFornecedor( ) Class TelaPesagem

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

  oCodProduto:setFocus()

Return(.T.)

Method BuscarTransportador( ) Class TelaPesagem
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

  oCodFornCliente:setFocus()

Return(.T.)

Method BuscarPedidoCompra( ) Class TelaPesagem

  LOCAL cEmpresaSubs := SUBSTR(cEmpresa, 0, 2)

  IF Empty(cPedCompra) .OR. CastToInteger(cPedCompra) == 0
    Return
  ENDIF

  oCavalo:bValid := {||}
  cPedVenda := space(10)  

  // IF !Empty(cCodFornCliente) .AND. !Empty(cCodProduto)
  //   Return
  // ENDIF

  oCodFornCliente:CF3 := 'SA2'
  
  IF TcCanOpen("SC30")
    TCDelFile("SC30")
  ENDIF

  cSql := " SELECT C3_NUM, C3_FORNECE, A2_NOME, A2_CGC, C3_PRODUTO, B1_ESPECIF"
  cSql += " FROM " + RetSqlName("SC3")
  cSql += " INNER JOIN " + RetSqlName("SA2") + " ON (C3_FORNECE=A2_COD)"
  cSql += " INNER JOIN " + RetSqlName("SB1") + " ON (C3_PRODUTO=B1_COD AND C3_FILIAL=B1_FILIAL)"
  cSql += " WHERE C3_FILIAL='" + cEmpresaSubs + "'"
  cSql += " AND C3_NUM='" + cPedCompra + "'"
  cSql += " AND SC3010.D_E_L_E_T_=''"
  cSql += " AND SB1010.D_E_L_E_T_=''"
  cSql += " AND SA2010.D_E_L_E_T_=''"

  DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SC30" , .F., .T. ) 

  WHILE SC30->(!Eof())
    cCodFornCliente := SC30->C3_FORNECE
    cNomeFornCliente := SC30->A2_NOME
    cCodProduto := SC30->C3_PRODUTO
    cNomeProduto := SC30->B1_ESPECIF
    DbSkip()
  ENDDO

  SC30->(DBCloseArea())

Return(.T.)

Method BuscarPedVenda( ) Class TelaPesagem
  LOCAL cEmpresaSubs := SUBSTR(cEmpresa, 0, 2)

  IF Empty(cPedVenda) .OR. CastToInteger(cPedVenda) == 0
    Return
  ENDIF

  oCavalo:bValid := {||}
  cPedCompra := space(10)  

  // IF !Empty(cCodFornCliente) .AND. !Empty(cCodProduto)
  //   Return
  // ENDIF

  oCodFornCliente:CF3 := 'SA1'
  
  IF TcCanOpen("SC50")
    TCDelFile("SC50")
  ENDIF

  cSql := " SELECT C5_FILIAL, C5_NUM, C5_CLIENTE, A1_COD, A1_NOME,A1_NOME, A1_CGC,B1_ESPECIF ,C6_NUM, C6_PRODUTO, B1_COD"
  cSql += " FROM " + RetSqlName("SC5") + "," + RetSqlName("SA1") + "," + RetSqlName("SC6") + "," + RetSqlName("SB1")
  cSql += " WHERE C5_FILIAL=C6_FILIAL  AND C5_NUM=C6_NUM  AND C5_CLIENTE=A1_COD "
  cSql += " AND (C6_PRODUTO=B1_COD AND C6_FILIAL=B1_FILIAL)"
  cSql += " AND C5_FILIAL='" + cEmpresaSubs + "'"
  cSql += " AND SC5010.D_E_L_E_T_='' "
  cSql += " AND SA1010.D_E_L_E_T_='' "
  cSql += " AND SC6010.D_E_L_E_T_='' "
  cSql += " AND SB1010.D_E_L_E_T_=''"
  cSql += " AND C5_NUM='" + cPedVenda + "'"
  cSql += " AND C6_QTDVEN > C6_QTDENT"
  cSql += " AND C6_BLQ=''"
  cSql += " ORDER BY C5_NUM"

  DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SC50" , .F., .T. ) 

  WHILE SC50->(!Eof())
    cCodFornCliente := SC50->C5_CLIENTE
    cNomeFornCliente := SC50->A1_NOME
    cCodProduto := SC50->C6_PRODUTO
    cNomeProduto := SC50->B1_ESPECIF
    DbSkip()
  ENDDO

  SC50->(DBCloseArea())

Return(.T.)

Method LimparCampos( ) Class TelaPesagem
  nCaptura           := 0
  nOperacao          := 0
  cEmpresa           := aEmpresa[2]
  cLocal             := aLocal[1]
  cUf                := aUf[1]
  cTicket            := ""
  nFrete             := 2
  cCavalo            := space(7)
  cCarreta           := space(7)
  cReboque           := space(7)
  cPedCompra         := space(10)
  cPedVenda          := space(10)
  cNota              := space(10)
  cPesoNf            := space(10)
  cCodTransportador  := space(30)
  cNomeTransportador := space(30)
  cCodFornCliente    := space(30)
  cNomeFornCliente   := space(30)
  cCodProduto        := space(30)
  cNomeProduto       := space(30)
  cMotorista         := space(20)
  cObservacao        := space(60)
  cEntradaPeso       := space(10)
  cSaidaPeso         := space(10)
  cPesoLiq           := space(10)
  cPesoDif           := space(10)
  cPesoCor           := space(10)
  cCorrecoes         := space(10)
  cOperador          := space(10)
  dEntradaData       := Date()
  dSaidaData         := Date()
  cEntradaHora       := Time()
  cSaidaHora         := Time()
  aVetorCorrecoes    := {}

  oErroPeso:SetText("")
  oButtonPesar:Refresh()
  oButtonSair:Refresh()
  oCavalo:bValid := {|| ::BuscarCaminhao() }
  oCarreta:Refresh()
  oReboque:Refresh()
  oComboEmpresa:Refresh()
  oComboLocal:Refresh()
  oPedCompra:Refresh()
  oPedVenda:Refresh()
  oNota:Refresh()
  oPesoNf:Refresh()
  oComboUf:Refresh()
  oCodTransportador:Refresh()
  oNomeTransportador:Refresh()
  oCodFornCliente:Refresh()
  oNomeFornCliente:Refresh()
  oCodProduto:Refresh()
  oNomeProduto:Refresh()
  oMotorista:Refresh()
  oObservacao:Refresh()
  oEntradaPeso:Refresh()
  oEntradaData:Refresh()
  oEntradaHora:Refresh()
  oSaidaPeso:Refresh()
  oSaidaData:Refresh()
  oSaidaHora:Refresh()
  oPesoLiq:Refresh()
  oPesoDif:Refresh()
  oPesoCor:Refresh()
  oFrete:Refresh()
  oLabelTicket:Refresh()
  oOperador:Refresh()

  oCorrecoes:setArray( aVetorCorrecoes )
  oCorrecoes:Refresh()

Return(.T.)

Method SelecionarFilial() Class TelaPesagem
  Local cEmpresaSubs := SUBSTR(cEmpresa, 0, 2)

  DO CASE
    CASE cEmpresaSubs == "01"
      cNomeEmpresa := "HT NUTRI ALIMENTOS LTDA"
      cEnderecoEmpresa := "RUA SAO CARLOS, S/N" 
      cCepEmpresa := "CAMAQUA - RS - CEP 96.180-000"
      cDocumentoEmpresa := "CNPJ: 05.252.578/0001-59  IE: 017/0102840"
    CASE cEmpresaSubs == "21"
      cNomeEmpresa := "HELMUT TESSMANN INDUSTRIA DE OLEOS LTDA"
      cEnderecoEmpresa := "RODOVIA BR 116 A 300m DO KM 388" 
      cCepEmpresa := "VILA SAO CARLOS - CAMAQUA - RS"
      cDocumentoEmpresa := "CNPJ: 91.597.617/0001-91  IE: 017/0056791"
    CASE cEmpresaSubs == "41"
      cNomeEmpresa := "RECONEX TABACOS RECONSTITUIDOS LTDA"
      cEnderecoEmpresa := "RUA SAO CARLOS, 88  BAIRRO SAO CARLOS" 
      cCepEmpresa := "CAMAQUA - RS"
      cDocumentoEmpresa := "CNPJ: 09.297.534/0001-04  IE: 017/0114236"
    CASE cEmpresaSubs == "61"
      cNomeEmpresa := "WALTER SZORTIKA TESSMANN E OUTROS"
      cEnderecoEmpresa := "FAZENDA DO BUTIA, S/N - PACHECA"
      cCepEmpresa := "CAMAQUA - RS"
      cDocumentoEmpresa := "CNPJ: 731.360.420-34      IE: 017/110224-0"
    CASE cEmpresaSubs == "62"
      cNomeEmpresa := "WALTER E LUCIANE"
      cEnderecoEmpresa := "ESTRADA BONITO, S/N - PACHECA"
      cCepEmpresa := "CAMAQUA - RS"
      cDocumentoEmpresa := "CNPJ: 731.360.420-34      IE: 017/112124-4"
    CASE cEmpresaSubs == "63"
      cNomeEmpresa := "WALTER S.T.,CRISTIANE S.T., LUCIANE S.T."
      cEnderecoEmpresa := "FAZENDA DO BUTIA, S/N - PACHECA"
      cCepEmpresa := "CAMAQUA - RS"
      cDocumentoEmpresa := "CNPJ: 731.360.420-34      IE: 017/110224-0"
    OTHERWISE
      cNomeEmpresa := "----------------------------------------"
      cEnderecoEmpresa := "           B I O M A S S A"
      cCepEmpresa := ""
      cDocumentoEmpresa := "----------------------------------------"
  END CASE

Return()

Method CalculaCorrecoes() Class TelaPesagem

  LOCAL cEmpresaSub := SUBSTR(cEmpresa, 0, 2)
  LOCAL nTotalDesconto, nDsc := {}
  LOCAL oArea
  LOCAL nCont := 1
  LOCAL nBase, nIndice

  nQtdeOrig := cPesoLiq

  IF nQtdeOrig < 0
    nQtdeOrig := nQtdeOrig * -1
  ENDIF

  cPesoCor := nQtdeOrig
  nTotalDesconto := 0

  IF TcCanOpen("SZ90")
    TCDelFile("SZ90")
  ENDIF

  cSql := " SELECT Z8_CONTRAT AS CONTRATO,Z6_PRODUTO AS PRODUTO,Z9_FILIAL AS FILIAL,Z9_TCK AS TICKET,Z9_TITULO AS TITULO,"
  cSql += " Z9_MEDICAO AS MEDICAO,Z9_INDAPLI AS INDICEAPLI,Z9_DESCONT AS DESCONTO,Z8_TOLERAN AS TOLERANCIA,Z8_MODO AS MODO,"
  cSql += " Z6_FORMULA AS FORMULA,Z6_FBASE AS BASE,Z6_FATOR AS FATOR "
  cSql += " FROM " + RetSqlName("SZ9") + "," + RetSqlName("SZ8") + "," + RetSqlName("SZ6")
  cSql += " WHERE Z9_FILIAL='" + cEmpresaSub + "'"
  cSql += " AND Z9_TCK='" + Alltrim(cTicket) + "'"
  cSql += " AND Z8_CONTRAT='" + cPedCompra + "'"
  cSql += " AND Z6_PRODUTO='" + Alltrim(cCodProduto) + "'"
  cSql += " AND Z9_FILIAL=Z8_FILIAL AND Z9_FILIAL=Z6_FILIAL AND Z9_TITULO=Z8_TITULO AND Z9_TITULO=Z6_TITULO "
  cSql += " AND SZ9010.D_E_L_E_T_=''"
  cSql += " AND SZ8010.D_E_L_E_T_=''"
  cSql += " AND SZ6010.D_E_L_E_T_=''"

  DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ90" , .F., .T. ) 

  WHILE SZ90->(!Eof())
      nIndice := 0
      nBase := cPesoLiq
      oArea := GetArea()

      //Indice é Igual ao informado
      IF SZ90->MODO == '1'
        nIndice := SZ90->MEDICAO
      ENDIF
      //Maior que a tolerancia
      IF SZ90->MODO == '2'
        IF SZ90->MEDICAO > SZ90->TOLERANCIA
          nIndice := SZ90->MEDICAO - SZ90->TOLERANCIA
        ENDIF
      ENDIF
      //Tolerancia ou maior
      IF SZ90->MODO == '3'
        IF SZ90->MEDICAO > SZ90->TOLERANCIA
          nIndice := SZ90->MEDICAO
        ELSE
          nIndice := SZ90->TOLERANCIA
        ENDIF
      ENDIF

      //MODO = 4 BUSCA NA TABELA
      IF SZ90->MODO == '4'

        IF TcCanOpen("SZ70")
          TCDelFile("SZ70")
        ENDIF

        cSql += " SELECT Z7_DESCONT "
        cSql += " FROM " + RetSqlName("SZ7")
        cSql += " WHERE Z7_PRODUTO='" + cCodProduto + "' "
        cSql += " AND Z7_FILIAL='" + cEmpresaSub + "'"
        cSql += " AND D_E_L_E_T_=''"
        cSql += " AND '" + SZ90->MEDICAO + "'>=Z7_DAMED"
        cSql += " AND '" + SZ90->MEDICAO + "'<=Z7_ATEMED "

        DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ70" , .F., .T. ) 

        nIndice := SZ70->Z7_DESCONT

        SZ70->(DBCloseArea())

      ENDIF

      nIndice  := nIndice * SZ90->FATOR
      nBase    := &(CastDesconto(SZ90->BASE))
      AADD(nDsc, &(CastDesconto(SZ90->FORMULA)))
      nTotalDesconto := nTotalDesconto + nDsc[nCont]
      cPesoCor := Round(CastToInteger(cPesoCor), 0)
      cPesoCor := CastToString(cPesoCor - nDsc[nCont])

      // Atualizar índice e desconto na tabela SZ9010
      IF TcCanOpen("SZ90A")
          TCDelFile("SZ90A")
      Endif

      cSql := " SELECT R_E_C_N_O_"
      cSql += " FROM " + RetSqlName("SZ9")
      cSql += " WHERE Z9_TITULO = '" + SZ90->TITULO + "'"
      cSql += " AND Z9_TCK = '" + Alltrim(cTicket) + "'"

      DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ90A" , .F., .T. )

      IF  !SZ90A->(eof())
        DbSelectArea("SZ9")
        SZ9->(dbGoto(SZ90A->R_E_C_N_O_))
        RecLock("SZ9",.F.)
          SZ9->Z9_INDAPLI := nIndice
          SZ9->Z9_DESCONT := Round(CastToInteger(nDsc[nCont]), 0)
        MsUnLock()	
        DbSkip()
        SZ9->(DBCloseArea())
      ENDIF

      SZ90A->(DBCloseArea())

      RESTAREA(oArea)

    nCont := nCont + 1

    DbSkip()
  ENDDO

  SZ90->(DBCloseArea())

Return()

Method ValidaPeso() Class TelaPesagem
  
  Private nPesoValidado := cEntradaPeso

  // Adicionado validações de tipo e conout para acompanhamento do erro de peso zerado
  ConOut('Inicio - ValidaPeso() Operacao: ' + cValToChar(nOperacao) + ' Peso: ' + cValToChar(cEntradaPeso))

  IF nOperacao == 1
    IF Valtype(cEntradaPeso) <> 'N'
      oErroPeso:SetText( "Peso nulo, refaça a pesagem" )
      Return(.F.)
    ELSEIF cEntradaPeso > 0 .AND. cEntradaPeso <= 20
      oErroPeso:SetText( "Peso estranho, refaça a pesagem" )
      Return(.F.)
    ELSEIF cEntradaPeso == 0 
      oErroPeso:SetText( "Peso não pode ser 0, refaça a pesagem" )
      Return(.F.)
    ENDIF
    ConOut('Fim - Aprovado-  ValidaPeso() Operacao: ' + cValToChar(nOperacao) + ' Peso: ' + cValToChar(cEntradaPeso))
  ELSEIF nOperacao == 2
    IF Valtype(cSaidaPeso) <> 'N'
      oErroPeso:SetText( "Peso nulo, refaça a pesagem" )
      Return(.F.)
    ELSEIF cSaidaPeso > 0 .AND. cSaidaPeso <= 20
      oErroPeso:SetText( "Peso estranho, refaça a pesagem" )
      Return(.F.)
    ELSEIF cSaidaPeso == 0
      oErroPeso:SetText( "Peso não pode ser 0, refaça a pesagem" )
      Return(.F.)
    ENDIF
    ConOut('Fim - Aprovado-  ValidaPeso() Operacao: ' + cValToChar(cSaidaPeso) + ' Peso: ' + cValToChar(cSaidaPeso))
  ENDIF
  
Return(.T.)

Method ValidarCampos() Class TelaPesagem
  IF ValidateEmpty(cCodTransportador, "Transportador")
    Return(.F.)
  ELSE
    IF Empty(cNomeTransportador)
      cNomeTransportador := Alltrim(cCodTransportador)
    ENDIF
  ENDIF
  
  IF ValidateEmpty(cCodFornCliente, "Fornecedor")
    Return(.F.)
  ELSE
    IF Empty(cNomeFornCliente)
      cNomeFornCliente := Alltrim(cCodFornCliente)
    ELSEIF Alltrim(cNomeFornCliente) == '01'
      oErroPeso:SetText( "Nome de fornecedor/cliente inválido" )
      Return(.F.)
    ENDIF
  ENDIF

  IF ValidateEmpty(cMotorista, "Motorista")
    Return(.F.)
  ENDIF

Return(.T.)

Method PreencherDados( pCarreta, pReboque, pCodFornCliente, pNomeFornCliente, pCodProduto, pNomeProduto, pCodTransportador, pNomeTransportador, pMotorista, pTicket, pCompra, pNota, pPesoNf, pEntradaData , pEntradaHora, pEntradaPeso, pObservacao, pOperador, pSaidaData , pSaidaHora, pSaidaPeso, pCavalo, pPesoLiq, pPesoCor, pPesoDif, pFrete, pUf, pLocal, pFilial, pVenda ) Class TelaPesagem

  LOCAL oArea := GetArea()
  Local cQuery := ''

  IF !empty(cCavalo) .Or. nOperacao == 3
    cNota   := space(10)
    cPesoNf := space(10)

    cCarreta           := pCarreta
    cReboque           := pReboque
    cCodFornCliente    := pCodFornCliente
    cNomeFornCliente   := pNomeFornCliente
    cCodProduto        := pCodProduto
    cNomeProduto       := pNomeProduto
    cCodTransportador  := pCodTransportador
    cNomeTransportador := pNomeTransportador
    cMotorista         := pMotorista
    cOperador          := pOperador
    cLocal             := aLocal[val(pLocal)]
    cUf                := pUf
    cEmpresa           := aEmpresa[ASCAN(aEmpresa, pFilial)]

    IF nOperacao == 2 .Or. nOperacao == 3
      cTicket      := Str(pTicket)      
      cPedCompra   := pCompra
      cPedVenda    := pVenda
      cNota        := pNota
      IF pPesoNf == 0
        cPesoNf      := space(10)
      ELSE
        cPesoNf      := cValToChar(pPesoNf) + Space(10 - Len(cValToChar(pPesoNf)))
      END IF
      //dEntradaData := STOD(pEntradaData)
      //cEntradaHora := pEntradaHora
      cEntradaPeso := Alltrim(Str(pEntradaPeso))
      cObservacao  := pObservacao
      
      IF pFrete == 'F'
        nFrete := 2
      ELSE
        nFrete := 1
      ENDIF

      IF !EMPTY(aVetorCorrecoes)
        oCorrecoes:setArray( aVetorCorrecoes )
        oCorrecoes:Refresh()
      ENDIF

      IF nOperacao == 3
        cCavalo    := pCavalo
        cPesoLiq   := pPesoLiq
        cPesoCor   := pPesoCor
        cPesoDif   := pPesoDif
        //dSaidaData := StoD(pSaidaData)
        //cSaidaHora := pSaidaHora
        cSaidaPeso := pSaidaPeso

        // Busca o ticket original para pegar as datas corretas
        IF TcCanOpen("ZBB03")
            TCDelFile("ZBB03")
        Endif

        cQuery := " SELECT * "
        cQuery += " FROM ZBB010"
        cQuery += " WHERE ZBB_TCK = '" + AllTrim(cTicket) + "'"
        DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cQuery), "ZBB03" , .F., .T. )

        if ZBB03->(!Eof())
          cDataSai := ZBB03->ZBB_DATASA
          cHoraSai := ZBB03->ZBB_HORASA
          cDataEnt := ZBB03->ZBB_DATAEN
          cHoraEnt := ZBB03->ZBB_HORAEN
        endif 

        ZBB03->(DBCloseArea())
      ENDIF 
    ENDIF
  ENDIF

  ::PopulaCorrecoes()

  IF nOperacao == 2
    oCorrecoes:setArray( aVetorCorrecoes )
    oCorrecoes:Refresh()
  ENDIF

  RESTAREA(oArea)

Return(.T.)

Method PopulaCorrecoes() Class TelaPesagem
    aVetorCorrecoes := {}
    IF TcCanOpen("SZ90")
        TCDelFile("SZ90")
    ENDIF

    If !Empty(cTicket)
      cSql := " SELECT Z9_TITULO, Z9_MEDICAO, Z9_INDAPLI, Z9_DESCONT"
      cSql += " FROM " + RetSqlName("SZ9")
      cSql += " WHERE Z9_TCK='" + AllTrim(CastToString(cTicket)) + "'"
      cSql += " AND D_E_L_E_T_=''"
      cSql += " ORDER BY CASE Z9_TITULO"
      cSql += " WHEN 'IMPUREZA' THEN 0"
      cSql += " WHEN 'UMIDADE' THEN 1"
      cSql += " WHEN 'AVARIADO' THEN 2"
      cSql += " WHEN 'ARDIDO' THEN 3"
      cSql += " WHEN 'VERDE' THEN 4"
      cSql += " WHEN 'QUEBRADO' THEN 5"
      cSql += " ELSE 999 END"

      DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ90" , .F., .T. )

      WHILE SZ90->(!Eof())
        aCorrecoes := {}
        AADD( aCorrecoes, PADR(Alltrim(SZ90->Z9_TITULO), 10))
        IF cUpdPesagem .OR. nOperacao == 2
          AADD( aCorrecoes, PADR(CastToString(SZ90->Z9_MEDICAO), 10) )
        ELSE
          AADD( aCorrecoes, space(10) )
        ENDIF
        AADD( aCorrecoes, PADR(CastToString(SZ90->Z9_INDAPLI), 10) )
        AADD( aCorrecoes, PADR(CastToString(SZ90->Z9_DESCONT), 10) )

        AADD( aVetorCorrecoes, aCorrecoes )

        DbSkip()
      ENDDO
      SZ90->(DBCloseArea())
    else 
      aCorrecoes := {}
      AADD( aCorrecoes,"")
      AADD( aCorrecoes,"")
      AADD( aCorrecoes,"")
      AADD( aCorrecoes,"")
      AADD( aVetorCorrecoes, aCorrecoes )
    EndIf 

    IF cUpdPesagem .AND. VALTYPE(oCorrecoes) == 'O'
      oCorrecoes:setArray( aVetorCorrecoes )
      oCorrecoes:Refresh()
    ENDIF

Return

Method ExecutaPesagem() Class TelaPesagem

  Local nCaptura   := 0
  Local nTmp := 0

    DbSelectArea('DX5')
    DbSetOrder(1)
    //dbSeek(xFilial('DX5') + '000001') // Filial + Código
    dbSeek(xFilial('DX5') + '000001')
    //nTmp := AGRX003D(DX5->DX5_TIPPOR, DX5->DX5_TIPVEL, DX5->DX5_TIPPAR, DX5->DX5_NBITDA, DX5->DX5_NBITPA, DX5->DX5_TIMOUT, DX5->DX5_SCRIPT,DX5->DX5_TIPLEI,DX5->DX5_IPSERV,DX5->DX5_PORSER, DX5->DX5_INTLEI)
    nTmp := PesoPadrao(DX5->DX5_TIPPOR, DX5->DX5_TIPVEL, DX5->DX5_TIPPAR, DX5->DX5_NBITDA, DX5->DX5_NBITPA, DX5->DX5_TIMOUT, DX5->DX5_SCRIPT,DX5->DX5_TIPLEI,DX5->DX5_IPSERV,DX5->DX5_PORSER, DX5->DX5_INTLEI)
    //nTmp := Random(100,200) // Teste sem conectar a balança 
    
    ConOut('Peso: ' + cValToChar(nTmp) + ' ' + Time())

    if !Empty(nTmp)
      nCaptura := nTmp
      ConOut('Peso: ' + cValToChar(nCaptura) + ' ' + Time())
    endif 

    IF nOperacao == 1
      cEntradaPeso := nCaptura
      oEntradaPeso:Refresh()
    ELSEIF nOperacao == 2
      cSaidaPeso := nCaptura
      oSaidaPeso:Refresh()
    ENDIF 

    cPesoLiq := ABS(CastToInteger(cSaidaPeso) - CastToInteger(cEntradaPeso))
    oPesoLiq:Refresh()
    cPesoDif := cPesoLiq
    oPesoDif:Refresh()

Return(0)

Method SalvarMedicao() Class TelaPesagem
    IF TcCanOpen("SZ90")
        TCDelFile("SZ90")
    Endif

    cSql := " SELECT R_E_C_N_O_"
    cSql += " FROM " + RetSqlName("SZ9")
    cSql += " WHERE Z9_TCK = '" + Alltrim(cTicket) + "'"
    cSql += " AND Z9_TITULO = '" + aVetorCorrecoes[oCorrecoes:nAt,1] + "'"

    DBUseArea(.T., "TOPCONN", TCGenQry(NIL,NIL,cSql), "SZ90" , .F., .T. )

	  IF !SZ90->(eof())
      DbSelectArea("SZ9")
      SZ9->(dbGoto(SZ90->R_E_C_N_O_))
      RecLock("SZ9",.F.)
        SZ9->Z9_MEDICAO := VAL(StrTran( aVetorCorrecoes[oCorrecoes:nAt,2], ",", "."))
      MsUnLock()	
      SZ9->(DBCloseArea())
    ENDIF
    SZ90->(DBCloseArea())
Return(.T.)

Static function CastToString( cString )

  Local cVariable

  IF ValType(cString) == "C"
    cVariable := AllTrim(cString)
  ELSE
    cVariable := AllTrim(Str(cString))
  ENDIF

Return( cVariable )

Static function CastToDate( dVariable )

  Local cVariable

  IF ValType(dVariable) == "C"
    cVariable := AllTrim(dVariable)
  ELSE
    cVariable := SUBSTR(dtoc(dVariable), 0, 5)
  ENDIF

Return( cVariable )

Static function CastToInteger( cNumber )

  Local cVariable

  IF ValType(cNumber) == "C"
    cVariable := ABS(VAL(cNumber))
  ELSE
    cVariable := ABS(cNumber)
  ENDIF

Return( cVariable )

Static function CastDesconto( dVariable )

  Local cVariable
  
  IF At( 'nDsc01', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc01' , 'nDsc[1]')
  ELSEIF At( 'nDsc02', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc02' , 'nDsc[2]')
  ELSEIF At( 'nDsc03', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc03' , 'nDsc[3]')
  ELSEIF At( 'nDsc04', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc04' , 'nDsc[4]')
  ELSEIF At( 'nDsc05', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc05' , 'nDsc[5]')
  ELSEIF At( 'nDsc06', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc06' , 'nDsc[6]')
  ELSEIF At( 'nDsc07', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc07' , 'nDsc[7]')
  ELSEIF At( 'nDsc08', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc08' , 'nDsc[8]')
  ELSEIF At( 'nDsc09', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc09' , 'nDsc[9]')
  ELSEIF At( 'nDsc10', dVariable ) > 0
    cVariable := StrTran( dVariable, 'nDsc10' , 'nDsc[10]')
  ELSE
    cVariable := dVariable
  ENDIF

Return( cVariable )

Static function ValidateEmpty( cVariable, cText )
  IF Empty(cVariable)
    Alert("Preencha o campo de " + cText)
    oErroPeso:SetText( "Preencha o campo de " + cText )
    Return(.T.)
  ENDIF
Return(.F.)

/** {Protheus.doc} AGRX003D
Integra com a balança e captura o peso 
@author: 	Ricardo Tomasi
@since: 	12/07/2010
@Uso: 		Generico Agro
*/
// Manter essa classe para exibir em console o dado bruto recebido pela balança.
Static Function PesoPadrao(cPorta, cBaudRate, cParity, cData, cStop, cTimeOut, cScript, cTpRead, cIpServer, cPrtaIPSer,nWait4Read )
	// Vars de Conexao com Serial
	Local cParte		:= Space( 1 )
	Local cSettings		:= AllTrim( cBaudRate )+','+AllTrim( cParity )+','+AllTrim( cData )+','+AllTrim( cStop )+','+AllTrim( cTimeOut )
	Local nHdlePorta
	Local nBytes		:= 0
	//--End VArs de Comunicacao Serial--
	// Vars de Conexao com Tsokect ( TCPIP)
	Local oSocket
	Local nSockResp  := 0
	Local nSockRead  := 0
	Local cBuffer	 := ''
	///		Local atSocketC	:= ClassMethArray( oSocket ) // Encontrando os Methodos da classe
	//--End Vars de Comunicação TCPIP


	Local nFor01		:= 0
	Local nFor02		:= 0
	Local nRetorno		:= 0
	Local cConteudo		:= ""
	Local nHdll  	:= 0
	Local nCont  	:= 0
	Local cPortaMs := AllTrim(cPorta) + ':' + AllTrim(cSettings)

	Do Case
		Case cTpRead == PORTASERIAL  		 //Comunicação Serial

		nHdlePorta	:= fOpenPort( cPorta, cSettings, 2 ) // Tentando conectar

		IF nHdlePorta == -1 //caso não conecte com o fOpenPort, irá tentar com o MsOpenPort

			FClose( nHdlePorta )

			MsOpenPort(nHdll, cPortaMs)

			cConteudo := space(100)

			While (Empty(cConteudo) .AND. nCont < 50)
				MsRead(nHdll, @cConteudo)
				nCont++
			EndDo

			MsClosePort(nHdll)

			If Empty(cConteudo)
				Help(,,STR0010,,STR0021 + Chr(10) + Chr(13) +  "[ " + cPorta + " ]" , 1, 0 )  //"Ajuda"####não foi possivel conectar com a balança na Porta#
				Return 0
			EndIf    
		Else 
			For nFor01 := 1 to TRIES_TO_READ  		// tenta conectar N vezes
				cConteudo := ''
				For nFor02 := 1 to BUFFER_LEITURA   //32
					cParte := Space( 1 )
					nBytes := FRead( nHdlePorta, @cParte, 1 )
					If Empty( nBytes )
						Exit
					EndIf
					cConteudo += cParte
				Next nFor02
				IF ! Empty( cConTeudo )
					Exit
				EndIF
			Next nFor01
			FClose( nHdlePorta )	
		EndIf

		Case cTpRead == PORTATCPIP // Para conectar Utilizar Endereco do Servidor (padraoIP), Porta do servidor IP, timeout


		//IF nWait4Read < MSECONDS_WAIT    // Ajustando o Tempo de Espera para Pelo menos 2000 milessegundos
		//	nWait4Red := MSECONDS_WAIT
		//EndIF

		oSocket 	:= tSocketClient():New()   	//Criando a Clase
		For nFor01 := 1 to TRIES_TO_CONNECT   	// tenta conectar N vezes
			nSockResp := oSocket:Connect( val(cPrtaIPSer),Alltrim(cIpServer),Val( cTimeOut ) )
			//Verificamos se a conexao foi efetuada com sucesso
			IF !( oSocket:IsConnected() )  //ntSocketConnected == 0 OK
				Help(,,STR0010,,STR0020 + Chr(10) + Chr(13) +  "[ " + StrZero( nFor01,3 ) + " ]" , 1, 0 )  //"Ajuda"####não foi possivel conectar com a balança na Porta#
			ElseIF nSockResp == 0   // Conexão Ok
				Exit
			EndIF
		Next

		IF nSockResp == 0 // Indica que Está conectado // Enviando um Get Para Capturar o Peso
			Sleep ( nWait4Read )
			For nFor01 := 1 To TRIES_TO_READ
				cBuffer := ""
				nSockRead = oSocket:Receive( @cBuffer,  Val( cTimeout ) )
				ConOut(cBuffer)
        ConOut(Time())
        IF( nSockRead > 0 )
					cConteudo := cBuffer
					Exit
				Else
					cConteudo := ''
				Endif
			Next nFor01
			///oSocket:CloseConnection()   //Fechando a Conexão
		Else
			Help(,,STR0010,,STR0027 + Chr(10) + Chr(13) +  "[ "  + cIpServer + "/" + cPrtaIPSer + " ]" , 1, 0 )  //"Ajuda"####não foi possivel conectar com a balança. Tentavia:# ###"Balança: "
		EndIF
		oSocket:CloseConnection()   //Fechando a Conexão
	EndCase



	//	IF IsInCallStack( 'TESTAR' ) /*.and. lShowCFG */ .and. len(alltrim(cconteudo)) > 0 //Indica que está testando a comunicação e que devemos mostrar esta mensagem
	IF lEhTeste
		AGRXFUNCFG( cConteudo ) // Mostra tela Explicativa de Config da Balança;
	EndIF


	If .Not. Empty( AllTrim( cScript ) )   			// Irá Aplicar o Script no cConteudo
		cScript := "{||" +  Alltrim(cScript) + "}"  //Transformando o Script em bloco de codigo
		cConteudo := Eval( &( cScript ) )
		nRetorno := Val( cConteudo )
	Else
		nRetorno := 0
	EndIf

Return( nRetorno )
