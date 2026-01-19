#Include "TOTVS.ch"
#Include "PROTHEUS.CH"
#Include "TBICONN.ch"
#Include "FWBROWSE.CH"
#Include "TBICODE.ch"
#INCLUDE "APVT100.CH"

/*/{Protheus.doc} BRWIMP
Rotina que mostrara na tela os Apontamentos que não foram impressos.
Rotina atualiza automaticamente a cada 10 segundos ou conforme parâmetro.
@author Jorge Alberto - Solutio
@since 25/03/2020
@version 1.0
@type function
/*/
User Function BRWIMP()

	Local cFiltro   := ""
    Local cAlias    := "SD3"
    Local dDtCorte  := dDataBase-1
	Local nInterval := 10 // Minutos
    Local aRet      := {}
	Local aPergs    := {}

    Private oBrowse
    Private cCadastro := "Impressões de Apontamentos"
    Private aRotina := { {"Pesquisar" , "AxPesqui"    , 0, 1 },;
                         {"Visualizar", "AxVisual"    , 0, 2 },;
                         {"Imprimir"  , "U_PrtBrwImp" , 0, 4 } }

    aAdd(aPergs,{1,"Apontamentos a partir de ",dDtCorte ,"",""          ,"","",50,.T.})
    aAdd(aPergs,{1,"Minutos para atualizar"   ,nInterval,"","Positivo()","","",30,.T.})

	If ParamBox( aPergs, "Filtros", @aRet )

		If !Empty( aRet[1] )
			dDtCorte := aRet[1]
		EndIf
		nInterval := aRet[2] * 60000 // o Intervalo sempre deverá ser em milesegundos

	EndIf

    cFiltro := "D3_TM='010' .AND. D3_CF='PR0' .AND. D3_IMPRESS<>'S' .AND. D3_EMISSAO >= '" + DtoS( dDtCorte ) + "'"

    oBrowse := FWmBrowse():New()
	oBrowse:SetAlias( cAlias )
	oBrowse:SetDescription( cCadastro )
	oBrowse:SetFilterDefault( cFiltro )
	oBrowse:SetTimer( {|| AutoRefresh() }, nInterval )
	oBrowse:Activate()

Return



/*/{Protheus.doc} AutoRefresh
Refresh dos dados da tela
@author Jorge Alberto - Solutio
@since 25/03/2020
@version 1.0
@type function
/*/
Static Function AutoRefresh()
	oBrowse:ChangeTopBot(.T.)
	oBrowse:Refresh()
Return


/*/{Protheus.doc} PrtBrwImp
Impressão da Etiqueta, assim como é feito na rotina KLLE015.
@author Jorge Alberto - Solutio
@since 25/03/2020
@version 1.0
@type function
/*/
User Function PrtBrwImp( )

    Local cAliAtu  := Alias()
    Local aAreaSD3 := SD3->( GetArea() )
    Local cPrdCli  := ""

    If ( Empty( SD3->D3_OP ) .Or. Empty( SD3->D3_COD ) )
    	Return
    EndIf

    DbSelectArea("SC2")
    DbSetOrder(1)
    DbSeek( xFilial("SC2") + SD3->D3_OP )

    DbSelectArea("SB1")
    DbSetOrder(1)
    DbSeek(xFilial("SB1") + SD3->D3_COD )

    //0="NORMAL";1=GERENICO,2=GEN.CLIENTE;3=OUTROS;=4=SCANIA/MAN

    //etiqueta 70/45
    if ( Empty(SB1->B1_XPCPTE) .or. SB1->B1_XPCPTE == "0" )

        do case

        case ( Empty( SB1->B1_XPCPETI ) .or. SB1->B1_XPCPETI == "0") //impressao normal

            _lGranel :=  U_xGranel(SC2->C2_PRODUTO)
            u_KLLE010(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, "" , SC2->C2_QUJE , if(_lGranel == .T. , 2 , SC2->C2_QUJE * 1)  , _lGranel )

        case ( SB1->B1_XPCPETI == "1" ) //impressao generico
            if (! Empty(SC2->C2_PEDIDO) )
                cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
            endif

            _lGranel :=  U_xGranel(SC2->C2_PRODUTO)
            u_KLLE011(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE, SC2->C2_LOCAL, .T. , if(_lGranel == .T. , 2 , SC2->C2_QUJE * 1)  , _lGranel)

        case ( SB1->B1_XPCPETI == "2" ) //impressa generico com cliente
            if (! Empty(SC2->C2_PEDIDO) )
                cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
            endif
            _lGranel :=  U_xGranel(SC2->C2_PRODUTO)
            u_KLLE012(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE, SC2->C2_LOCAL, .T. , if(_lGranel == .T. , 2 , SC2->C2_QUJE * 1) , _lGranel)

        case ( SB1->B1_XPCPETI == "3" .or. SB1->B1_XPCPETI == "4" ) //impressao ouros
            if (! Empty(SC2->C2_PEDIDO) )
                cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
            else
                cPrdCli := U_xPrdCli2(SC2->C2_PRODUTO,SB1->B1_XPCPCLI) //OP não tem Pedido
            endif
            cLogo    := U_xBuscalogo(1)
            _lGranel :=  U_xGranel(SC2->C2_PRODUTO)
            u_KLLE013(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE, SC2->C2_LOCAL, cLogo , .T. , if(_lGranel == .T. , 2 , SC2->C2_QUJE * 1) , _lGranel)

        end case

    else //etiqueta 40/30

        if (! Empty(SC2->C2_PEDIDO) )
            cPrdCli := U_xProdCli(SC2->C2_PRODUTO,SC2->C2_PEDIDO)
        endif
        cLogo := U_xBuscalogo(2)
        u_KLLE014(SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN , SC2->C2_PRODUTO, cPrdCli , "" , SC2->C2_QUJE , cLogo , 1  )

    endif

    If !Empty( cAliAtu )
        DbSelectArea( cAliAtu )
    EndIf
    RestArea( aAreaSD3 )

    // Atualiza o registro como Impresso
    RecLock( "SD3", .F. )
        SD3->D3_IMPRESS := 'S'
    MsUnLock()

    AutoRefresh()

Return