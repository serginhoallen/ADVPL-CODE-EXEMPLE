#INCLUDE "PROTHEUS.ch"
#INCLUDE "TOTVS.ch"
#INCLUDE "TOPCONN.ch"
#INCLUDE "FWCOMMAND.CH"

#DEFINE P_MARK       01
#DEFINE P_NUM        02
#DEFINE P_ITEM       03
#DEFINE P_CODPROD    04
#DEFINE P_DESCPROD   05
#DEFINE P_QUANT      06
#DEFINE P_TABPRECO   07
#DEFINE P_PRECO      08
#DEFINE P_UM         09
#DEFINE P_EMISSAO    10
#DEFINE P_SOLICIT    11
#DEFINE P_CODFORN    12
#DEFINE P_LOJFORN    13
#DEFINE P_NOMEFORN   14
#DEFINE P_EMAILFORN  15
#DEFINE P_GER_PCAE   16
#DEFINE P_TIPOPC     17
#DEFINE P_RESCSC1    18
#DEFINE P_CONDPGTO   19
#DEFINE P_DTNECESS   20
#DEFINE P_ARQUIVOPDF 21

#DEFINE TAM_ADADOS   21 // Sempre deve ser a última posição do array aDados


/*/{Protheus.doc} KLLM100
Listar SC's para que sejam gerados PC/AE
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/03/2021
/*/
User Function KLLM100()

    Local oSize     
    Local nOpcA     := 0
    Local aBotoes   := {;
                        { "", {|| SC1->( DbGoTo( aDados[oBrowse:nAt,P_RESCSC1] )), A110Visual('SC1',aDados[oBrowse:nAt,P_RESCSC1], 2/*Visualizar*/) }, "Visualizar SC", "Visualizar SC" };
                        }
                        // { "", {|| GeraPDF(oBrowse:nAt, .T.) }, "Gerar e Abrir o PDF para visualizar", "Gerar e Abrir o PDF" },;
                        // { "", {|| GeraPDF(oBrowse:nAt, .F.), EnviaEmail(oBrowse:nAt) }, "Gerar e enviar por e-mail o PDF", "Gerar e enviar e-mail" };

    Private oBrowse
    Private aDados      := {}
    Private dHoje       := Date()
    Private cFornDe     := ""
    Private cFornAte    := ""
    Private cCodMRPDe   := ""
    Private cPljMRPDe   := ""
    Private cPljMRPAte  := ""
    Private dEmissaoDe  := CtoD('')
    Private dEmissaoAte := CtoD('')
    Private dNecessDe   := CtoD('')
    Private dNecessAte  := CtoD('')
    Private cCodProdDe  := ""
    Private cCodProdAte := ""
    Private cTpProdDe   := ""
    Private cTpProdAte  := ""
    Private cEmailUsr   := UsrRetMail( RetCodUsr() )
    Private nTipoSC     := 0

    If Empty( cEmailUsr )
        MsgAlert( "Usuário logado não tem e-mail cadastrado no Configurador ! ")
        Return
    EndIf

    SetKey(VK_F12, {|| FiltrarDados(),, oBrowse:nAt := 1, oBrowse:Refresh() } )

    oSize := FwDefSize():New( .T. )
	oSize:AddObject( "GERAL", 100, 100, .T., .T. )
	oSize:Process()
    
    oDlg := MSDialog():New(oSize:aWindSize[1],oSize:aWindSize[2],oSize:aWindSize[3],oSize:aWindSize[4],,,,,nOr(WS_VISIBLE,WS_POPUP),CLR_BLACK,CLR_WHITE,,,.T./*lPixel*/,,,,.T./*lTransparent*/ )

    oBrowse := TWBrowse():New(  oSize:GetDimension("GERAL","LININI"),;
                                oSize:GetDimension("GERAL","COLINI"),;
                                oSize:GetDimension("GERAL","XSIZE"),;
                                oSize:GetDimension("GERAL","YSIZE"),,,,oDlg,,,,,{||},,,,,,,.F.,,.T.,,.F.,,, )
    
    // Chama o Pergunte() e carrega os dados encontrados ou não
    FiltrarDados()
    
    oDlg:Activate(,,,,EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End() },{||oDlg:End() },, aBotoes ))

    If nOpcA == 1
        RptStatus({|| Processa() },"Gerando PDF e enviando e-mail ")
    EndIf
    
    SetKey(VK_F12, {||NIL} )
Return


/*/{Protheus.doc} FiltrarDados
Chamar a tela dos parâmetros e carregar o array com as SC's localizadas
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/03/2021
/*/
Static Function FiltrarDados()

    Local oOk     := LoadBitMap(GetResources(), "LBOK")
	Local oNo     := LoadBitMap(GetResources(), "LBNO")
    Local cAliQry := GetNextAlias()
    Local cQuery  := ""
    Local cTipo   := ""

    If Pergunte("KLLM100",.T.)

        cFornDe     := MV_PAR01
        cFornAte    := MV_PAR02
        cCodMRPDe   := MV_PAR03
        cCodMRPAte  := MV_PAR04
        cPljMRPDe   := MV_PAR05
        cPljMRPAte  := MV_PAR06
        dEmissaoDe  := MV_PAR07
        dEmissaoAte := MV_PAR08
        dNecessDe   := MV_PAR09
        dNecessAte  := MV_PAR10
        cCodProdDe  := MV_PAR11
        cCodProdAte := MV_PAR12
        cTpProdDe   := MV_PAR13
        cTpProdAte  := MV_PAR14
        nTipoSC     := MV_PAR15

        cQuery += "SELECT SC1.C1_NUM, SC1.C1_ITEM, SC1.C1_PRODUTO, SC1.C1_DESCRI, SB1.B1_PLMRP, SC1.C1_QUANT, SC1.C1_UM, SC1.C1_EMISSAO, SC1.C1_SOLICIT "
        cQuery +=      ", SC1.C1_PEDIDO, SC1.C1_FORNECE, SC1.C1_LOJA, SC7.C7_TIPO, SA2.A2_NOME, SA2.A2_EMAILPC, SC1.R_E_C_N_O_ AS RESCSC1, SA2.A2_COND, SC1.C1_DATPRF "
        cQuery += "FROM " + RetSQLName("SC1") + " SC1 "
        cQuery += "INNER JOIN " + RetSQLName("SB1") + " SB1 ON ( SC1.C1_PRODUTO = SB1.B1_COD AND "
        cQuery +=                                               " SB1.B1_PLMRP BETWEEN '" + cPljMRPDe + "' AND '" + cPljMRPAte + "' AND "
        cQuery +=                                               " SB1.B1_TIPO BETWEEN '" + cTpProdDe + "' AND '" + cTpProdAte + "' AND "
        cQuery +=                                               " SB1.B1_FILIAL = '" + xFilial('SB1') + "' AND "
        cQuery +=                                               " SB1.D_E_L_E_T_ = ' ' ) "
        cQuery += "INNER JOIN " + RetSQLName("SA2") + " SA2 ON ( SC1.C1_FORNECE = SA2.A2_COD AND SC1.C1_LOJA = SA2.A2_LOJA AND SA2.A2_MSBLQL <> '1' AND SA2.A2_FILIAL = '" + xFilial('SA2') + "' AND SA2.D_E_L_E_T_ = ' ' ) "
        cQuery += "LEFT OUTER JOIN " + RetSQLName("SC7") + " SC7 ON ( SC1.C1_NUM = SC7.C7_NUMSC AND SC1.C1_ITEM = SC7.C7_ITEMSC AND SC7.C7_FILIAL = '" + xFilial('SC7') + "' AND SC7.D_E_L_E_T_ = ' ' ) "
        cQuery += "WHERE SC1.D_E_L_E_T_ = ' ' AND "
        cQuery += "SC1.C1_FILIAL = '" + xFilial('SC1') + "' AND "
        cQuery += "SC1.C1_SEQMRP BETWEEN '" + cCodMRPDe + "' AND '" + cCodMRPAte + "' AND "
        cQuery += "SC1.C1_FORNECE BETWEEN '" + cFornDe + "' AND '" + cFornAte + "' AND "
        cQuery += "SC1.C1_PRODUTO BETWEEN '" + cCodProdDe + "' AND '" + cCodProdAte + "' AND "
        cQuery += "SC1.C1_EMISSAO BETWEEN '" + DtoS(dEmissaoDe) + "' AND '" + DtoS(dEmissaoAte) + "' AND "
        cQuery += "SC1.C1_DATPRF BETWEEN '" + DtoS(dNecessDe) + "' AND '" + DtoS(dNecessAte) + "' AND "
        
        If nTipoSC <> 3
            cQuery += "SC1.C1_TPOP = '" + IIF( nTipoSC == 1, "F", "P" ) + "' AND "
        EndIf

        cQuery += "SC1.C1_PEDIDO = ' ' AND " // SEM PEDIDO
        cQuery += "SC1.C1_QUJE < SC1.C1_QUANT AND " // COM SALDO
        cQuery += "SC1.C1_RESIDUO = ' ' AND " // SEM ELIMINAÇÃO DE RESIDUO
        //cQuery += "SC1.C1_APROV IN ( ' ', 'L' ) AND " // LIBERADA //comentado por Edson Deluca - 05/11/2021
        cQuery += "SC1.C1_TIPO = '1' AND " // SC
        cQuery += "SC1.C1_TPSC <> '2' " // TPSC COM VALOR 2 É EDITAL
        cQuery += "ORDER BY SC1.C1_NUM, SC1.C1_ITEM "
        //Memowrit( "c:\temp\kllm100.sql", cQuery )

        dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliQry,.F.,.T. )
        TcSetField((cAliQry), "C1_EMISSAO", "D", 8, 0)
        TcSetField((cAliQry), "C1_DATPRF", "D", 8, 0)
        TcSetField((cAliQry), "C1_QUANT", "N", 12, 2)
        aDados := {}

        while (cAliQry)->( !EOF() )

            cTipo := IIF( (cAliQry)->C7_TIPO == 1,'PC', IIF( (cAliQry)->C7_TIPO == 2,'AE','  ') )

            AADD( aDados, { .F.,;
                            (cAliQry)->C1_NUM,;
                            (cAliQry)->C1_ITEM,;
                            (cAliQry)->C1_PRODUTO,;
                            AllTrim( (cAliQry)->C1_DESCRI ),;
                            (cAliQry)->C1_QUANT,;
                            '',;
                            0,;
                            (cAliQry)->C1_UM,;
                            (cAliQry)->C1_EMISSAO,;
                            (cAliQry)->C1_SOLICIT,;
                            (cAliQry)->C1_FORNECE,;
                            (cAliQry)->C1_LOJA,;
                            (cAliQry)->A2_NOME,;
                            (cAliQry)->A2_EMAILPC,;
                            (cAliQry)->C1_PEDIDO,;
                            cTipo,;
                            (cAliQry)->RESCSC1,;
                            (cAliQry)->A2_COND,;
                            (cAliQry)->C1_DATPRF,;
                            '' } )

            (cAliQry)->( DbSkip() )
        enddo
        (cAliQry)->( DbCloseArea() )

        If Len( aDados ) <= 0
            AADD( aDados, Array( TAM_ADADOS ) )
        Endif

        oBrowse:setArray( aDados )
        oBrowse:aHeaders  := {"","Número","Item","Produto","Descrição","Quantidade","Emissão","Necessidade","Solicitante","Fornecedor","Nome" }
        oBrowse:bLine := {||{If(aDados[oBrowse:nAt,P_MARK],oOK,oNO),;
                                    aDados[oBrowse:nAt,P_NUM],;
                                    aDados[oBrowse:nAt,P_ITEM],;
                                    aDados[oBrowse:nAt,P_CODPROD],;
                                    aDados[oBrowse:nAt,P_DESCPROD],;
                                    Transform(aDados[oBrowse:nAt,P_QUANT],"@E 999,999,999.99"),;
                                    aDados[oBrowse:nAt,P_EMISSAO],;
                                    aDados[oBrowse:nAt,P_DTNECESS],;
                                    aDados[oBrowse:nAt,P_SOLICIT],;
                                    aDados[oBrowse:nAt,P_CODFORN],;
                                    aDados[oBrowse:nAt,P_NOMEFORN] } }
        oBrowse:bLDblClick := {|| SelLine( oBrowse:nAt )}
        oBrowse:nAt := 1
    Endif
    
Return()


/*/{Protheus.doc} SelLine
Marcar a linha posicionada
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 23/03/2021
@param nLin, numeric, Linha posicionada
/*/
Static Function SelLine( nLin )

    Local cQuery    := ""
    Local cAliQry   := ""
    Local cChave    := ""
    Local cTipo     := ""
    Local cTabela   := ""
    Local cCondPgto := ""
    Local nValFrete := 0
    Local nPreco    := 0

    If Empty( aDados[ nLin, P_CODPROD ] )
        Return
    Endif

    If !Empty( aDados[ nLin, P_GER_PCAE ] )
        MsgAlert( "Já foi gerado " + aDados[nLin, P_TIPOPC] + " número " + aDados[oBrowse:nAt,P_GER_PCAE] + " para a Solicitação." )
        Return
    Endif

    If aDados[nLin,P_MARK]
        aDados[nLin,P_MARK]     := !aDados[nLin,P_MARK]
        aDados[nLin,P_TABPRECO] := cTabela
        aDados[nLin,P_CONDPGTO] := cCondPgto
        aDados[nLin,P_TIPOPC]   := cTipo
        aDados[nLin,P_PRECO]    := nPreco
        oBrowse:Refresh()
        Return
    Endif

    If Empty( aDados[ nLin, P_EMAILFORN ] )
        MsgAlert( "Fornecedor não tem e-mail informado no cadastro ( A2_EMAILPC ), por isso não será possível enviar o e-mail com o arquivo PDF !")
    EndIf

    // Verifica se tem Contrato vigente
    dbSelectArea('SC3')
    dbSetOrder(5) // C3_FILIAL + C3_PRODUTO + C3_FORNECE + C3_LOJA + DTOS(C3_DATPRI)
    If DbSeek( xFilial("SC3") + aDados[nLin,P_CODPROD] + aDados[nLin,P_CODFORN] + aDados[nLin,P_LOJFORN] )

        cChave := SC3->( C3_FILIAL + C3_PRODUTO + C3_FORNECE + C3_LOJA )
        While SC3->( !EOF() ) .And. cChave == SC3->( C3_FILIAL + C3_PRODUTO + C3_FORNECE + C3_LOJA )

            If( SC3->C3_DATPRI <= dHoje .And.;
                dHoje <= SC3->C3_DATPRF .And.;
                SC3->C3_QUJE < SC3->C3_QUANT .And.;
                Empty( SC3->C3_RESIDUO ) .And.;
                SC3->C3_CONAPRO <> 'B' )

                nPreco    := SC3->C3_PRECO
                cCondPgto := SC3->C3_COND
                cTipo     := "AE"
            EndIf

            dbSkip()
        EndDo
    EndIf

    // Se não tem Contrato, vai procurar tabela de preço para gerar PC
    If nPreco <= 0

        cQuery += "SELECT AIA_DATDE, AIA_DATATE, AIA_CODTAB, AIA_CONDPG, AIB_CODFOR, AIB.AIB_CODPRO, AIB_MOEDA "
        cQuery += "FROM " + RetSQLName("AIB") + " AIB "
        cQuery += "INNER JOIN " + RetSQLName("AIA") + " AIA ON ( AIB_CODTAB = AIA_CODTAB "
        cQuery +=                                               "AND AIB_CODFOR = AIA_CODFOR "
        cQuery +=                                               "AND AIB_LOJFOR  = AIA_LOJFOR "
        cQuery +=                                               "AND '" + DtoS(dHoje) + "' >= AIA_DATDE "
        cQuery +=                                               "AND AIA.D_E_L_E_T_ = ' ' ) "
        cQuery += "WHERE AIB.D_E_L_E_T_ = ' ' "
        cQuery += "AND AIB_FILIAL = '" + xFilial("AIB") + "' "
        cQuery += "AND AIB_CODFOR = '" + aDados[nLin,P_CODFORN] + "' "
        cQuery += "AND AIB_CODPRO = '" + aDados[nLin,P_CODPROD] + "' "
        cQuery += "ORDER BY AIA_DATATE DESC "

        //Memowrit( "c:\temp\kllm100-tabela_preco.sql", cQuery )

        cAliQry := GetNextAlias()
        dbUseArea( .T.,"TOPCONN", TcGenQry(,,cQuery),cAliQry,.F.,.T. )
        TcSetField( (cAliQry), "AIA_DATDE" , "D", 8, 0 )
        TcSetField( (cAliQry), "AIA_DATATE", "D", 8, 0 )

        While (cAliQry)->( !EOF() )

            If( Empty( (cAliQry)->AIA_DATATE ) .Or. dHoje <= (cAliQry)->AIA_DATATE )
                
                // Função padrão ( MATA120 - COMA010 ) que retorna o Preço de Compra
                nPreco  := MaTabPrCom((cAliQry)->AIA_CODTAB,(cAliQry)->AIB_CODPRO,aDados[nLin,P_QUANT],aDados[nLin,P_CODFORN],aDados[nLin,P_LOJFORN],(cAliQry)->AIB_MOEDA,dHoje,0/*nTxMoeda*/,nValFrete)
                If nPreco > 0
                    cTabela   := (cAliQry)->AIA_CODTAB
                    cCondPgto := (cAliQry)->AIA_CONDPG
                    cTipo     := "PC"
                    Exit
                EndIf
            EndIf
            (cAliQry)->( DbSkip() )
        EndDo
        (cAliQry)->( dbCloseArea() )

    EndIf

    If nPreco > 0
        aDados[nLin,P_MARK]     := !aDados[nLin,P_MARK]
        aDados[nLin,P_TABPRECO] := cTabela
        aDados[nLin,P_CONDPGTO] := cCondPgto
        aDados[nLin,P_TIPOPC]   := cTipo
        aDados[nLin,P_PRECO]    := nPreco
        oBrowse:Refresh()
    Else
        MsgAlert( 'Não foi localizado "Contrato" ou "Tabela de Preço" para o Produto e Fornecedor !' )
    EndIf

Return


/*/{Protheus.doc} Processa
Realizar a inclusão de PC/AE, gerar o PDF e enviar por e-mail.
@type function
@version 12.1.25
@author Jorge Alberto
@since 23/03/2021
/*/
Static Function Processa()

    Local nLin    := 0
    Local nDemais := 0
    Local nTotal  := 0
    Local nTipoPC := 0
    Local aCabec  := {}
    Local aLinha  := {}
    Local aItens  := {}
    Local aTC7Tot := TAMSX3("C7_TOTAL")
    Local cDoc    := ""
    Local cFor    := ""
    Local cArqPDF := ""

    aEval( aDados, {|x| nLin += IIF(x[P_MARK],1,0) } )

    If nLin <= 0
        MsgInfo( "Marque uma ou mais Solicitações para o processamento !" )
        Return
    EndIf

    For nLin := 1 To Len( aDados )
        If aDados[ nLin, P_MARK ]
            AADD( aItens, aClone( aDados[ nLin ] ) )
        EndIf
    Next

    // Carrega somente o que foi selecionado
    aDados := {}
    aDados := aClone( aItens )
    aItens := {}

    DbSelectArea("SC7")
    DbSetOrder(1)

    SetRegua( Len( aDados ) )

    For nLin := 1 To Len( aDados )

        If( aDados[ nLin, P_MARK ] .And. Empty( aDados[ nLin, P_GER_PCAE ] ) )

            cDoc := GetSXENum("SC7","C7_NUM")
		
            SC7->( dbGoTop() )
            SC7->( dbSetOrder(1) )
            
            While SC7->( dbSeek(xFilial("SC7")+cDoc) )
                ConfirmSX8()
                cDoc := GetSXENum("SC7","C7_NUM")
            EndDo

            aAdd(aCabec,{"C7_NUM"     , cDoc                      , NIL })
            aAdd(aCabec,{"C7_EMISSAO" , dDataBase                 , NIL })
            aAdd(aCabec,{"C7_FORNECE" , aDados[ nLin, P_CODFORN ] , NIL })
            aAdd(aCabec,{"C7_LOJA"    , aDados[ nLin, P_LOJFORN ] , NIL })
            aAdd(aCabec,{"C7_COND"    , aDados[ nLin, P_CONDPGTO] , NIL })
            aAdd(aCabec,{"C7_FILENT"  , cFilAnt                   , NIL })
            cFor := aDados[ nLin, P_CODFORN ]

            // Faz a leitura dos demais itens Marcados para o Mesmo Fornecedor
            For nDemais := 1 To Len( aDados )

                If( aDados[ nDemais, P_MARK ] .And.;
                     Empty( aDados[ nDemais, P_GER_PCAE ] ) .And.;
                     cFor == aDados[ nDemais, P_CODFORN ] )

                    nTotal  := Round(aDados[ nDemais, P_QUANT ] * aDados[ nDemais, P_PRECO], aTC7Tot[2] )
                    nTipoPC := IIF( aDados[ nDemais, P_TIPOPC ] == "PC", 1, 2 )

                    aLinha := {}
                    aAdd(aLinha,{"C7_PRODUTO", aDados[ nDemais, P_CODPROD ], Nil })
                    aAdd(aLinha,{"C7_CODTAB" , aDados[ nDemais, P_TABPRECO], Nil })
                    aAdd(aLinha,{"C7_QUANT"  , aDados[ nDemais, P_QUANT ]  , Nil })
                    aAdd(aLinha,{"C7_DATPRF" , aDados[ nDemais, P_DTNECESS], Nil })
                    aAdd(aLinha,{"C7_NUMSC"  , aDados[ nDemais, P_NUM]     , Nil })
                    aAdd(aLinha,{"C7_ITEMSC" , aDados[ nDemais, P_ITEM]    , Nil })
                    aAdd(aLinha,{"C7_TIPO"   , nTipoPC                     , Nil })
                    
                    aAdd(aItens,aLinha)
                    // Marca a posição com o número do PC/AE que 
                    // será gerado, mesmo se der erro deixa marcado
                    aDados[ nDemais, P_GER_PCAE ] := cDoc

                EndIf
            Next nDemais

            lMsErroAuto := .F.

            Begin Transaction

                MSExecAuto({|v,x,y,z| MATA120(v,x,y,z)}, 1, aCabec, aItens, 3 )

                If  lMsErroAuto
                    MostraErro()
                    RollBackSX8()
                    DisarmTransaction()
                Else
                    ConfirmSX8() 
                EndIf
            End Transaction

            aCabec  := {}
            aLinha  := {}
            aItens  := {}
            cArqPDF := ""

            If !lMsErroAuto

                // Se gerou PC então deverá gerar um PDF e salvar no diretório do parametro ES_DIRPC
                GeraPDF( nLin, .F. )

                If !Empty( aDados[ nLin, P_ARQUIVOPDF ] )

                    // Se o Fornecedor tem e-mail, deverá enviar um e-mail com o PDF em anexo
                    If Empty( aDados[ nLin, P_EMAILFORN ] )
                        MsgAlert( "Fornecedor não tem e-mail informado no cadastro, por isso não foi enviado o e-mail com o arquivo PDF !")
                    Else
                        EnviaEmail( nLin )
                    EndIf
                EndIf
            EndIf
        EndIf
        IncRegua()

    Next nLin
    
Return


/*/{Protheus.doc} GeraPDF
Funcção para chamar a função que irá gerar o arquivo PDF do PC/AE gerado
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 24/03/2021
@param nLinDados, numeric, Linha do aDados
@param lAbre, logical, .T. irá abrir o arquivo ou .F. para que não seja aberto
/*/
Static Function GeraPDF( nLinDados, lAbrePDF )

    If Empty( aDados[ nLinDados, P_GER_PCAE ] )
        MsgAlert( "Não foi gerado PC/AE" )
        Return
    EndIf

    DbSelectArea("SC7")
    DbSetOrder( 1 )
    If DbSeek( xFilial("SC7") + aDados[ nLinDados, P_GER_PCAE ] )
        aDados[ nLinDados, P_ARQUIVOPDF ] := U_KLLR020( "SC7", SC7->(Recno()), 0, lAbrePDF )
    Endif

Return


/*/{Protheus.doc} EnviaEmail
Função para enviar o e-mail para o Fornecedor com cópia para o usuário que está logado
@type function
@version 12.1.25
@author Jorge Alberto - Solutio
@since 24/03/2021
@param nLin, numeric, Linha do aDados
/*/
Static Function EnviaEmail( nLin )

	Local oServer
	Local oMessage
    Local nErr      := 0
   
	Local cPopAddr  := GetMv( "ES_POP3")      // "outlook.office365.com"
	Local cSMTPAddr := GetMv( "ES_SMTP")      // GetMv( "MV_RELSERV")       // Endereco do servidor SMTP
	Local cPOPPort  := GetMv( "MV_PORPOP3")   // Porta do servidor POP
	Local cSMTPPort := GetMv( "MV_PORSMTP")   // Porta do servidor SMTP
	Local cUser     := GetMv( "MV_RELACNT")   // Usuario da conta
	Local cPass     := GetMv( "MV_RELPSW")	  // Senha do usuario
    Local lSSL      := GetMv( "MV_RELSSL")    // Usa SSL
    Local lTLS      := GetMv( "MV_RELTLS")    // Usa TLS
    Local lAuth     := GetMv( "MV_RELAUTH")   // Precisa Autenticacao
	Local nSMTPTime := GetMv( "MV_RELTIME")   // TimeOut do envio
	Local cRemetente:= cEmailUsr              // GetMv( "MV_RELFROM")    // Remetente
	Local cCopia	:= cEmailUsr
	Local cAssunto	:= "Pedido Compra nr " + aDados[ nLin, P_GER_PCAE ] + " - KLL-SAF Holland"
	Local cDestin	:= aDados[ nLin, P_EMAILFORN ]
	Local cBcc		:= ""
    Local cMsg      := ""

    // Remetente sempre deve ser da conta da KLL SafHolland
    If ! ("@safholland.com.br" $ cRemetente)
        cRemetente := GetMv( "MV_RELFROM")
    EndIf

    cMsg += '<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"> '
    cMsg += '<html> '
    cMsg += '<head> '
    cMsg += '  <meta content="text/html; charset=ISO-8859-1" http-equiv="content-type"> '
    cMsg += '  <title>' + cAssunto + '</title> '
    cMsg += '</head> '
    cMsg += '<body> '
    cMsg += '<br> '
    cMsg += 'Email com o PDF em anexo sobre ' + IIF( aDados[ nLin, P_TIPOPC ] == 'PC',  'o Pedido de Compra', 'a Autorização de Entrega' ) + ' nr ' + aDados[ nLin, P_GER_PCAE ] + ' da KLL-SAF Holland.'
    cMsg += '<br> '
    cMsg += '<br> '
    cMsg += '<br> '
   	cMsg += 'E-mail enviado automaticamente, favor não responder. <br> '
    cMsg += '<br> '
    cMsg += 'Processado em ' + DtoC( dHoje ) + ' às ' + Time() + ' hr '
    cMsg += '<br> '
    cMsg += '</body> '
    cMsg += '</html> '

	oServer := TMailManager():New()
    oServer:setUseSSL(lSSL)
	oServer:SetUseTLS(lTLS)
    oServer:init(cPopAddr, cSMTPAddr, cUser, cPass, cPOPPort, cSMTPPort)

    Begin Sequence

        // Define o Timeout SMTP
        If oServer:SetSMTPTimeout(nSMTPTime) != 0
            Alert( "Não foi possível setar o timeout" )
            Break
        EndIf

        // Conecta ao servidor
        nErr := oServer:smtpConnect()
        If nErr <> 0
            Alert( "Erro na conexão no servidor" )
            Break
        EndIf

        // Realiza autenticacao no servidor
        If lAuth
            nErr := oServer:smtpAuth(cUser, cPass)
            If nErr <> 0
                Alert( "Erro na Autenticação SMTP no servidor" )
                Break
            EndIf
        EndIf

        // Cria uma nova mensagem (TMailMessage)
        oMessage := tMailMessage():new()
        oMessage:clear()
        oMessage:cFrom    := cRemetente
        oMessage:cTo      := cDestin
        oMessage:cCC      := cCopia
        oMessage:cBCC     := cBcc
        oMessage:cSubject := cAssunto
        oMessage:cBody    := cMsg
        
        nErr := oMessage:AttachFile( aDados[ nLin, P_ARQUIVOPDF ] )
        If nErr <> 0
            Alert( "Não foi possível anexar o arquivo " + aDados[ nLin, P_ARQUIVOPDF ] )
            Break
        EndIf

        // Envia a mensagem
        nErr := oMessage:send(oServer)
        If nErr <> 0
            Alert( "Não foi possível enviar o e-mail." + CRLF + oServer:getErrorString( nErr ) )
            Break
        EndIf

    End Sequence

	// Disconecta do Servidor
	oServer:smtpDisconnect()
Return
