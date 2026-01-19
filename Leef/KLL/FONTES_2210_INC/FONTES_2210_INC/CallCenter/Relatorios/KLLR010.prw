#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWCOMMAND.CH"
#INCLUDE "RPTDEF.CH"

// Tamanho máximo de Linhas geradas no relatório.
#DEFINE NLINMAX     790

/*/{Protheus.doc} KLLR010
Impressão do Orçamento/Faturamento do Tele Vendas - Call Center.
A chamada dessa impressão pode vir após o clique na opção "Gravar" ou pelo botão "Impressão" na barra lateral.
@type function
@author Jorge Alberto - Solutio
@since 27/11/2020
@param lFaturamento, logical, .T. a impressão é do Faturamento (PV), .F. será apenas Orçamento
@param lPEBarla, logical, .T. se a chamada foi feita pelo botão na Barra Lateral (TMKBARLA), .F. casa foi pela Confirmação da Inclusão/Alteração
/*/
User Function KLLR010( lFaturamento, lPEBarla )

	Local lAdjustToLegacy := .F.
	Local lDisableSetup   := .T.
	Local dDtEntreg       := CtoD("")
	Local cTransp         := ""
	Local cContato        := ""
	Local cTel            := ""
	Local cTpFrete        := ""
	Local cAprov          := ""
	Local cPrdGen         := SuperGETMV("ES_PRDGETV",,"100")
	Local nQtdItens       := 0
	Local nLinObs         := 0
	Local nTotItem        := 0
    Local cDescCli        := ""

	Private nLinTop       := 0
	Private nLinBottom    := 0
	Private nLinSay1      := 0
	Private nLinSay2      := 0
	Private	oPrn
	Private oFont10  	  := TFont():New( "Arial",,10,,.F.,,,,,.F.)
	Private oFont10N 	  := TFont():New( "Arial",,10,,.T.,,,,,.F.)
	Private oFont12  	  := TFont():New( "Arial",,12,,.F.,,,,,.F.)
	Private oFont12N 	  := TFont():New( "Arial",,12,,.T.,,,,,.F.)
	Private oFont17 	  := TFont():New( "Arial",,17,,.F.,,,,,.F.)
	Private oFont17N 	  := TFont():New( "Arial",,17,,.T.,,,,,.F.)
	Private aEmpKLL       := {}
	Private cCodCli       := ""
	Private cLojCli       := ""
	Private cNomeCli      := ""
	Private cFoneCli      := ""
	Private cPessoa       := ""
	Private cCGCCli       := ""
	Private cEmailCli     := ""
	Private cEndCli       := ""
	Private cBairroCli    := ""
	Private cCidadeCli    := ""
	Private cUFCli        := ""
	Private cPictCGC      := ""
	Private cPictKLL      := ""

	Default lPEBarla := .F.

	If lPEBarla
		If INCLUI
			MsgInfo( "Confirme a inclusão do Atendimento para realizar a impressão ou utilize a opção Visualizar" )
			Return
		EndIf
		If ALTERA
			MsgInfo( "Confirme a alteração do Atendimento para realizar a impressão ou utilize a opção Visualizar" )
			Return
		EndIf
	EndIf

	If SUA->UA_OPER == "3"
		MsgInfo( "O Tipo do Atendimento não permite a impressão" )
		Return
	EndIf

	aEmpKLL  := FWArrFilAtu() // Função padrão
	cPictKLL := X3Picture("A2_CGC")

	If Type( "lFaturamento" ) == NIL
		If SUA->UA_OPER == "1" // Faturamento - (Emissão de Pedidos)
			lFaturamento := .T.
		ElseIf SUA->UA_OPER == "2" // Orçamento - (Cotação, Orçamentos)
			lFaturamento := .F.
		ElseIf SUA->UA_OPER == "3" // Atendimento - (Esse tipo não exige que todos os campos do atendimento sejam preenchidos)
			lFaturamento := .F.
		EndIf
	EndIf

	If SUA->UA_PROSPEC

		DbSelectArea("SUS")
		dbSetOrder(1)
		dbSeek( FWxFilial( "SUS" ) + SUA->UA_CLIENTE + SUA->UA_LOJA )
		cCodCli     := SUS->US_COD
		cLojCli     := SUS->US_LOJA
		cNomeCli    := AllTrim(SUS->US_NOME)
		cFoneCli    := AllTrim(SUS->US_TEL)
		cPessoa     := SUS->US_PESSOA
		cCGCCli     := AllTrim(SUS->US_CGC)
		cEmailCli   := AllTrim(SUS->US_EMAIL)
		cEndCli     := AllTrim(SUS->US_END)
		cBairroCli  := AllTrim(SUS->US_BAIRRO)
		cCidadeCli  := AllTrim(SUS->US_MUN)
		cUFCli      := SUS->US_EST
		cPictCGC    := X3Picture("US_CGC")
	Else

		DbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek( FWxFilial( "SA1" ) + SUA->UA_CLIENTE + SUA->UA_LOJA )
		cCodCli     := SA1->A1_COD
		cLojCli     := SA1->A1_LOJA
		cNomeCli    := AllTrim(SA1->A1_NOME)
		cFoneCli    := AllTrim(SA1->A1_TEL)
		cPessoa     := SA1->A1_PESSOA
		cCGCCli     := AllTrim(SA1->A1_CGC)
		cEmailCli   := AllTrim(SA1->A1_EMAIL)
		cEndCli     := AllTrim(SA1->A1_END)
		cBairroCli  := AllTrim(SA1->A1_BAIRRO)
		cCidadeCli  := AllTrim(SA1->A1_MUN)
		cUFCli      := SA1->A1_EST
		cPictCGC    := X3Picture("A1_CGC")
	EndIf

	oPrn := FWMSPrinter():New( SUA->UA_NUM+".rel", IMP_PDF, lAdjustToLegacy, SuperGetMV('MV_RELT',,"\SPOOL\"), lDisableSetup,,,, .T. /*lServer*/ )
	oPrn:SetPortrait()
	oPrn:SetPaperSize(DMPAPER_A4)
	oPrn:SetMargin(20,20,20,20) // nEsquerda, nSuperior, nDireita, nInferior

    /* #######################################################################
    Impressão do cabeçalho
    ####################################################################### */
    Cabec()

    /* #######################################################################
    Aqui começa a impressão do Cabeçalho e também dos Produtos
    ####################################################################### */
    CabecProd()

    DbSelectArea("SB1")
    DbSetOrder(1)

    DbSelectArea("SUB")
    DbSetOrder(1)
    DbSeek( FWxFilial("SUB") + SUA->UA_NUM )
    While SUB->( !EOF() ) .And. SUB->UB_FILIAL + SUB->UB_NUM == FWxFilial("SUB") + SUA->UA_NUM

        nQtdItens += 1

        If nLinTop >= NLINMAX
            Cabec()
            CabecProd()
        EndIf

        SB1->( DbSeek( FWxFilial( "SB1") + SUB->UB_PRODUTO ) )

        //nTotItem := SUB->UB_VLRITEM + SUB->UB_ST + SUB->UB_VALIPI
        nTotItem := SUB->UB_VLRITEM + MaFisRet(nQtdItens, "IT_VALSOL") + MaFisRet(nqtditens, "IT_VALIPI")


        If !Empty( SUB->UB_TXTPROP )
            nLinBottom := DescMemo( .F., "Descrição Técnica: " + SUB->UB_TXTPROP )
        EndIf
        
        oPrn:Line( nLinTop, 10, nLinTop, 575 )

        oPrn:say( nLinSay1, 15, SUB->UB_ITEM, oFont10 )

        // para Produto Genérico vão ser impressos o Código e a Descrição diferentes !
        If cPrdGen == AllTrim(SUB->UB_PRODUTO)

            oPrn:say( nLinSay1, 33, "PRD GENERICO", oFont10 )

            oPrn:say( nLinSay1, 100, Left(SUB->UB_PRODGEN,25), oFont10 )
            If !Empty( SubStr(SUB->UB_PRODGEN,26,25) )
                oPrn:say( nLinSay2, 100, SubStr(SUB->UB_PRODGEN,26,25), oFont10 )
                nLinSay2 += 11
                nLinBottom += 11
            EndIf
        Else
            
            oPrn:say( nLinSay1, 40, SUB->UB_PRODUTO, oFont10 )
            cDescCli       := Posicione("SA7",1,xFilial("SA7")+SUA->UA_CLIENTE+SUA->UA_LOJA+SUB->UB_PRODUTO,"A7_DESCCLI")
            If !EMPTY(cDescCli)
                oPrn:say( nLinSay1, 100, Left(ALLTRIM(cDescCli),25), oFont10 )
                If !Empty( SubStr(cDescCli,26,25) )
                    oPrn:say( nLinSay2, 100, SubStr(ALLTRIM(cDescCli),26,25), oFont10 )
                    nLinSay2 += 11
                    nLinBottom += 11
                EndIf
            else
                oPrn:say( nLinSay1, 100, Left(SB1->B1_DESC,25), oFont10 )
                If !Empty( SubStr(SB1->B1_DESC,26,25) )
                    oPrn:say( nLinSay2, 100, SubStr(SB1->B1_DESC,26,25), oFont10 )
                    nLinSay2 += 11
                    nLinBottom += 11
                EndIf
            Endif 
        EndIf

        oPrn:say( nLinSay1, 230, SB1->B1_POSIPI, oFont10 )
        
        oPrn:say( nLinSay1, 278, TRANSFORM(SUB->UB_QUANT,  "@E 999,999.99"), oFont10 )
        
        oPrn:say( nLinSay1, 323, TRANSFORM(SUB->UB_VRUNIT,  "@E 999,999.99"), oFont10 )

        oPrn:say( nLinSay1, 367, TRANSFORM( MaFisRet( nQtdItens, "IT_ALIQICM" ),  "@E 999.99"), oFont10 )

        oPrn:say( nLinSay1, 410, TRANSFORM( MaFisRet( nQtdItens, "IT_ALIQIPI" ),  "@E 999.99"), oFont10 )
        
        oPrn:say( nLinSay1, 435, TRANSFORM( SUB->UB_ST,  "@E 999,999.99"), oFont10 )
        
        oPrn:say( nLinSay1, 485, TRANSFORM( SUB->UB_VLRITEM,  "@E 999,999.99"), oFont10 )

        oPrn:say( nLinSay1, 535, TRANSFORM( nTotItem,  "@E 999,999.99"), oFont10 )

        If !Empty( SUB->UB_TXTPROP )
            // Ajusta a linha para imprimir abaixo da segunda linha pois é a Observação
            nLinSay1 := nLinSay2 += 9
            DescMemo( .T., "Descrição Técnica: " + SUB->UB_TXTPROP )
        EndIf

        oPrn:Line( nLinBottom, 10, nLinBottom, 575 )
        oPrn:Line( nLinTop, 10, nLinBottom, 10 )
        oPrn:Line( nLinTop, 575, nLinBottom, 575 )

        dDtEntreg := SUB->UB_DTENTRE
        
        nLinTop    := nLinBottom
        nLinSay1   := nLinTop + 09
        nLinSay2   := nLinTop + 20
        nLinBottom += 25

        SUB->( DbSkip() )
    EndDo

    // Retira os valores do que seria a nova linha
    nLinSay1   := nLinTop - 09
    nLinSay2   := nLinTop - 20
    nLinBottom -= 25

    nLinTop    := nLinBottom + 05
    nLinSay1   := nLinBottom + 18
    nLinSay2   := nLinBottom + 28
    nLinBottom += 20

    If !Empty( SUA->UA_TXTPROP )

        /* #######################################################################
        Faz a simulação da impressão com base no tamanho do texto
        ####################################################################### */
        nLinCom := DescMemo( .F., SUA->UA_TXTPROP )
        
        If nLinCom >= NLINMAX
            Cabec()
            nLinSay1   += 05
            nLinSay2   += 05
        EndIf

        /* #######################################################################
        Impressão do Cabeçalho comercial
        ####################################################################### */
        oPrn:Box( nLinTop, 10/*nLeft*/, nLinBottom, 575/*nRight*/ )
        oPrn:say( nLinSay1, 15, "DESCRIÇÃO COMERCIAL", oFont17 )

        nLinTop    := nLinBottom
        nLinSay1   := nLinTop + 10
        nLinSay2   := nLinTop + 20
        nLinBottom := nLinCom + 05

        /* #######################################################################
        Impressão das Descrições Comerciais
        ####################################################################### */
        oPrn:Box( nLinTop, 10/*nLeft*/, nLinBottom, 575/*nRight*/ )
        nLinS1Bkp := nLinSay1
        nLinS2Bkp := nLinSay2
        DescMemo( .T., SUA->UA_TXTPROP )
        nLinSay1 := nLinS1Bkp
        nLinSay2 := nLinS2Bkp
        
        nLinTop    := nLinBottom + 05
        nLinSay1   := nLinTop + 15
        nLinSay2   := nLinTop + 25
        nLinBottom += 35

    EndIf // If( !Empty( SUA->UA_TXTPROP )

    If nLinBottom + 110 >= NLINMAX
        Cabec()
        nLinSay1 += 05
        nLinSay2 += 05
    EndIf

    /* #######################################################################
    BOX: Valor Total, Aprovação e Transportadora
    ####################################################################### */
    oPrn:Box( nLinTop, 010/*nLeft*/, nLinBottom + 115, 290/*nRight*/ ) // valor total
    oPrn:Box( nLinTop, 295/*nLeft*/, nLinBottom + 115, 575/*nRight*/ ) // transportadora
    oPrn:Line( nLinTop + 50, 295, nLinTop + 50, 575 )// Linha que separa o Aprovador e a Transportadora

    nLinTop    += 115
    nLinBottom += 115

    nLinS1Bkp := nLinSay1
    nLinS2Bkp := nLinSay2

    /* #######################################################################
    Impressões: Valor Total, Moeda, Condição de Pagamento, etc...
    ####################################################################### */
    oPrn:say( nLinSay1, 15, "VALOR TOTAL: " + AllTrim( Transform( SUA->UA_VLRLIQ,  "@E 999,999.99") ), oFont12 )
    nLinSay1 += 25
    oPrn:say( nLinSay1, 15, "MOEDA: " + cValToChar(SUA->UA_MOEDA) + " - " + GetMV("MV_MOEDA"+cValToChar(SUA->UA_MOEDA)), oFont12 )
    nLinSay1 += 25
    oPrn:say( nLinSay1, 15, "COND. PAGTO: " + SUA->UA_CONDPG + " - " + AllTrim( Posicione( "SE4", 1, FWxFilial("SE4") + SUA->UA_CONDPG, "E4_DESCRI") ), oFont12 )
    nLinSay1 += 25
    oPrn:say( nLinSay1, 15, "PRAZO ENTREGA: " + DtoC( dDtEntreg ), oFont12 )
    nLinSay1 += 25
    oPrn:say( nLinSay1, 15, "GARANTIA: ", oFont12 )

    nLinSay1 := nLinS1Bkp
    nLinSay2 := nLinS2Bkp

    /* #######################################################################
    Impressões: Aprovador, Nome, Cargo e Data
    ####################################################################### */
    oPrn:say( nLinSay1, 300, "APROVAÇÃO: ", oFont12 )
    nLinSay1 += 13
    If !Empty( SUA->UA_APROV )
        cAprov := Left( Posicione("SU7",1,FWxFilial("SU7") + SUA->UA_APROV, "U7_NOME") , 17)
    EndIf
    oPrn:say( nLinSay1, 300, "NOME: " + cAprov, oFont12 )
    oPrn:say( nLinSay1, 405, "CARGO: ", oFont12 )
    nLinSay1 += 13
    oPrn:say( nLinSay1, 300, "DATA: " + DtoC( SUA->UA_DTAPROV ) + " - " + SUA->UA_HRAPROV, oFont12 )
    
    nLinSay1   += 25
    nLinSay2   += 35

    /* #######################################################################
    Impressão da Transportadora
    ####################################################################### */
    cTransp := ""
    cContato := ""
    cTel := ""
    If !Empty( SUA->UA_TRANSP )
        cTransp := SUA->UA_TRANSP + " - " + AllTrim(SA4->A4_NREDUZ) + " - " + AllTrim(SA4->A4_MUN) + " / " + SA4->A4_EST
        cContato := SA4->A4_CONTATO
        cTel := "(" + SA4->A4_DDD + ") " + AllTrim(SA4->A4_TEL)
    EndIf

    oPrn:say( nLinSay1, 300, "TRANSPORTADORA:", oFont12 )
    nLinSay1 += 15
    oPrn:say( nLinSay1, 300, Left( cTransp, 63 ), oFont12 )
    nLinSay1 += 15
    
    cTpFrete := ""
    If SUA->UA_TPFRETE == "C"
        cTpFrete := "CIF"
    ElseIf SUA->UA_TPFRETE == "F"
        cTpFrete := "FOB"
    ElseIf SUA->UA_TPFRETE == "T"
        cTpFrete := "Por conta de Terceiros"
    ElseIf SUA->UA_TPFRETE == "S"
        cTpFrete := "Sem Frete"
    EndIf

    oPrn:say( nLinSay1, 300, "FRETE: " + cTpFrete, oFont12 )
    nLinSay1 += 15
    oPrn:say( nLinSay1, 300, "CONTATO: " + cContato, oFont12 )
    nLinSay1 += 15
    oPrn:say( nLinSay1, 300, "FONE: " + cTel, oFont12 )
    nLinSay1 += 10
    
    nLinTop    := nLinBottom + 05
    nLinSay1   := nLinTop + 15
    nLinSay2   := nLinTop + 25
    nLinBottom += 35

    /* #######################################################################
    Faz a simulação da impressão com base no tamanho do campo Observação
    ####################################################################### */
    cObs := AllTrim( MSMM( SUA->UA_CODOBS, TamSx3("UA_OBS")[1] ) )
    nLinObs := 0

    If !Empty( cObs )
        nLinObs := DescMemo( .F., cObs )
        nLinBottom := nLinObs
    Else
        nLinBottom += 15
    EndIf

    If nLinObs >= NLINMAX
        Cabec()
        nLinSay1 += 05
        nLinSay2 += 05
    EndIf

    /* #######################################################################
    Impressão das Observações
    ####################################################################### */
    oPrn:Box( nLinTop, 010/*nLeft*/, nLinBottom, 575/*nRight*/ )
    oPrn:say( nLinSay1, 15, "Observações: ", oFont12 )
    nLinSay1 += 10
    If !Empty( cObs )
        DescMemo( .T., cObs )
    EndIf

    oPrn:EndPage()
    oPrn:Preview()

Return


/*/{Protheus.doc} DescMemo
Função que "quebra" um memo em várias linhas conforme um tamanho passado.
@type function
@author Jorge Alberto - Solutio
@since 03/12/2020
@param lImpressao, logical, .T. informa que será feita a impressão no relatório, .F. é só uma simulação
@param cTexto, character, Texto que será feita a impressão/simulação
@return numeric, Linha final, usada para montar o box
/*/
Static Function DescMemo( lImpressao, cTexto )
    
    Local nLinhaFinal   := nLinBottom
    Local nCaracPL      := 125 // Caracteres por linha
    Local nTxt          := 0
    Local nLin          := 0
    Local cAux          := ""

    cAux := AllTrim( cTexto )
    
    nLin := MLCOUNT( cAux, nCaracPL )
    
    If lImpressao
        For nTxt := 1 To nLin
            oPrn:say( nLinSay1, 15, MEMOLINE(cAux, nCaracPL, nTxt), oFont12 )
            nLinSay1 += 10
        Next
    EndIf
    nLinhaFinal += (nLin * 10)

Return( nLinhaFinal )


/*/{Protheus.doc} Cabec
Cabeçalho do relatório
@type function
@author Jorge Alberto - Solutio
@since 03/12/2020
/*/
Static Function Cabec()

    Local cLogo    := ""
    Local cNome    := ""
    Local cFone    := ""
    Local cEmail   := ""
    Local cEnd     := ""
    Local cMunEst  := ""
    Local oBrush   := TBrush():New(, CLR_LIGHTGRAY)
    Local cCGCKLL  := AllTrim( aEmpKLL[ SM0_CGC ] ) // define SM0_CGC em FWCOMMAND.CH - arquivo padrão na release 25
    Local cNomeKLL := AllTrim( aEmpKLL[ SM0_NOMECOM ] )

    oPrn:EndPage()
    oPrn:StartPage()

    cLogo := "\logos\" + "KLL_NEW.bmp"
   
    oPrn:SayBitmap(40,10,cLogo,290,(290 * 0.2427))

    /* #######################################################################
    Retangulo com os dados do Numero Orçamento, PV, Data e Hora
    ####################################################################### */
    oPrn:Box( 140/*nTop*/, 10/*nLeft*/, 225/*nBottom*/, 575/*nRight*/ )
    oPrn:say( 160, 15, "Nº ORÇAMENTO: " + SUA->UA_NUM, oFont17 )
    oPrn:say( 180, 15, "Nº PEDIDO / PROFORMA: " + SUA->UA_NUMSC5, oFont17 )
    oPrn:say( 200, 15, "DATA: " + DtoC(SUA->UA_EMISSAO), oFont17 )
    oPrn:say( 220, 15, "HORA: " + SUA->UA_INICIO + " hs", oFont17 )
    
    /* #######################################################################
    Retangulo preenchido com cinza e com os dados da KLL
    ####################################################################### */
    oPrn:Box( 230/*nTop*/, 10/*nLeft*/, 255/*nBottom*/, 290/*nRight*/ )
    oPrn:Fillrect( { 231/*nTop*/, 11/*nLeft*/, 254/*nBottom*/, 289/*nRight*/ }, oBrush )
    If AllTrim(SM0->M0_CODIGO) == '02'
        cNomeKLL := 'SAF-HOLLAND DO BRASIL IND E PROD DE EIXOS'
    Endif
    oPrn:say( 240, 15, cNomeKLL, oFont12N )
    oPrn:say( 250, 15, "CNPJ: ", oFont12N )
    oPrn:say( 250, 50, AllTrim(Transform(cCGCKLL,cPictKLL)), oFont12 )

    /* #######################################################################
    Retangulo preenchido com cinza e com os dados do Cliente
    ####################################################################### */
    oPrn:Box( 230/*nTop*/, 295/*nLeft*/, 255/*nBottom*/, 575/*nRight*/ )
    oPrn:Fillrect( { 231/*nTop*/, 296/*nLeft*/, 254/*nBottom*/, 574/*nRight*/ }, oBrush )
    oPrn:say( 240, 300, "Cliente:", oFont12N )
    oPrn:say( 240, 340, cCodCli + " - " + Left( cNomeCli, 32 ), oFont12 )
    oPrn:say( 250, 300, IIF( cPessoa=="J","CNPJ:", "CPF:"), oFont12N )
    oPrn:say( 250, 340, AllTrim(Transform(cCGCCli,cPictCGC)), oFont12 )
    
    /* #######################################################################
    Retangulo com os dados do Vendedor
    ####################################################################### */
    DbSelectArea("SA3")
    DbSetOrder(1)
    DbSeek( FWxFilial("SA3") + SUA->UA_VEND )

    oPrn:Box( 260/*nTop*/, 10/*nLeft*/, 305/*nBottom*/, 290/*nRight*/ )
    oPrn:say( 270, 15, "Vendedor:", oFont12N )
    oPrn:say( 270, 65, SUA->UA_VEND + " - " + AllTrim( SA3->A3_NOME ), oFont12 )
    oPrn:say( 280, 15, "Email:", oFont12N )
    oPrn:say( 280, 45, AllTrim( SA3->A3_EMAIL ), oFont12 )
    oPrn:say( 290, 15, "Endereço:", oFont12N )
    oPrn:say( 290, 65, AllTrim(SA3->A3_END), oFont12 )
    oPrn:say( 300, 15, AllTrim(SA3->A3_MUN) + " / " +AllTrim(SA3->A3_EST) + " - Telefone: (" +AllTrim(SA3->A3_DDDTEL)+ ") " + AllTrim(SA3->A3_TEL), oFont12 )
    
    /* #######################################################################
    Retangulo com os dados do Contato
    ####################################################################### */
    cNome := ""
    cFone := ""
    cEmail := ""
    cEnd := ""
    cMunEst := ""

    DbSelectArea("SU5")
    DbSetOrder(1)
    If DbSeek( FWxFilial("SU5") + SUA->UA_CODCONT )
        cNome := AllTrim( SU5->U5_CONTAT )
        cFone := AllTrim( SU5->U5_DDD ) + " " + AllTrim( IIF( !Empty(SU5->U5_FCOM1), SU5->U5_FCOM1, SU5->U5_FCOM2 ) )
        cEmail := AllTrim( SU5->U5_EMAIL )
        cEnd := AllTrim( SU5->U5_END ) + " - " + AllTrim( SU5->U5_BAIRRO )
        cMunEst := AllTrim( SU5->U5_MUN ) + " / " + AllTrim( SU5->U5_EST )
    EndIf

    oPrn:Box( 260/*nTop*/, 295/*nLeft*/, 305/*nBottom*/, 575/*nRight*/ )
    oPrn:say( 270, 300, "Contato:", oFont12N )
    oPrn:say( 270, 344, cNome, oFont12 )
    oPrn:say( 270, 480, "Fone:", oFont12N )
    oPrn:say( 270, 510, cFone, oFont12 )
    oPrn:say( 280, 300, "Email:", oFont12N )
    oPrn:say( 280, 330, cEmail, oFont12 )
    oPrn:say( 290, 300, "Endereço:", oFont12N )
    oPrn:say( 290, 350, cEnd, oFont12 )
    oPrn:say( 300, 300, cMunEst, oFont12 )

    /* #######################################################################
    As proximas linhas devem ser calculadas automaticamente pois serão dos 
    vários Produtos e das demais informações do Orçamento/Faturamento
    ####################################################################### */
    nLinTop    := 310
    nLinSay1   := 318
    nLinSay2   := 328
    nLinBottom := 335

Return


/*/{Protheus.doc} CabecProd
Cabeçalho dos Produtos
@type function
@author Jorge Alberto - Solutio
@since 03/12/2020
/*/
Static Function CabecProd()

    oPrn:Box( nLinTop, 10, nLinBottom, 31 )
    oPrn:say( nLinSay2, 11, "ITEM", oFont10N )

    oPrn:Box( nLinTop, 31, nLinBottom, 95 )
    oPrn:say( nLinSay2, 40, "CODIGO", oFont10N )

    oPrn:Box( nLinTop, 95, nLinBottom, 220 )
    oPrn:say( nLinSay2, 140, "DESCRIÇÃO", oFont10N )

    oPrn:Box( nLinTop, 220, nLinBottom, 270 )
    oPrn:say( nLinSay2, 235, "NCM", oFont10N )
    
    oPrn:Box( nLinTop, 270, nLinBottom, 310 )
    oPrn:say( nLinSay2, 273, "QUANT.", oFont10N )

    oPrn:Box( nLinTop, 310, nLinBottom, 360 )
    oPrn:say( nLinSay2, 335, "$", oFont10N )

    oPrn:Box( nLinTop, 360, nLinBottom, 400 )
    oPrn:say( nLinSay2, 365, "ICMS %", oFont10N )

    oPrn:Box( nLinTop, 400, nLinBottom, 430 )
    oPrn:say( nLinSay2, 405, "IPI %", oFont10N )

    oPrn:Box( nLinTop, 430, nLinBottom, 480 )
    oPrn:say( nLinSay1, 435, "ST (Subst.", oFont10N )
    oPrn:say( nLinSay2, 435, "Tributaria)", oFont10N )

    oPrn:Box( nLinTop, 480, nLinBottom, 520 )
    oPrn:say( nLinSay1, 490, "Total", oFont10N )
    oPrn:say( nLinSay2, 485, "Unitário", oFont10N )

    oPrn:Box( nLinTop, 520, nLinBottom, 575 )
    oPrn:say( nLinSay1, 535, "Total do", oFont10N )
    oPrn:say( nLinSay2, 545, "Item", oFont10N )

    nLinTop    := nLinBottom
    nLinSay1   := nLinTop + 09
    nLinSay2   := nLinTop + 20
    nLinBottom += 25

Return
