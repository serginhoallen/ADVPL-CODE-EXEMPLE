#Include "TOTVS.ch"
//Programas que concentram rotinas comuns para a impressão de etiquetas de Produção - KLL

/*/{Protheus.doc} 

Busca codigo produto cliente
@author Celso Rene
@since 09/07/2019
@version 1.0
@type function
/*/
User Function xProdCli(_cProd,_cPedid)

Local _cCodCli     := ""

dbSelectArea("SC5")
dbSetOrder(1)
dbSeek(xFilial("SC5") + _cPedid)  //busca o cliente conforme pedido de venda
    if ( Found() )
        dbSelectArea("SA7") 
        dbSetOrder(1) //A7_FILIAL+A7_CLIENTE+A7_LOJA+A7_PRODUTO  
        dbSeek(xFilial("SA7") + SC5->C5_CLIENTE + SC5->C5_LOJACLI + _cProd) //busca o codigo do cliente referente ao produto
        if ( Found() )
            _cCodCli := Alltrim(SA7->A7_CODCLI)
        endif

        SA7->(DBCloseArea())

    endif

Return(_cCodCli)



/*/{Protheus.doc} xGranel
Verifica se o produto e granel = B5_TIPUNIT = '0'
@type function
@author Celso Rene
@since 18/07/2019
@version 1.0
@type function
/*/
User Function xGranel(_cProd)

Local _lRetGran := .F.

dbSelectArea("SB5")
dbSetOrder(1)
dbSeek(xFilial("SB5") + _cProd )
If ( Found() .and. SB5->B5_TIPUNIT == "0" )
    _lRetGran := .T.
EndIf

Return(_lRetGran)



/*/{Protheus.doc} xBuscalogo
//Busca logo conforme cadastro do produto
@author Celso Rene
@since 09/07/2019
@version 1.0
@type function
/*/
User Function xBuscalogo(_nLogo)

Local _cRet     := ""

//0=SCANIA;1=MAN;2=MERCEDES;3=AGRALE;4=IVECO
//logos
//001 - KLL
//002 -
//003 - MERCEDEZ
//004 - AGRALE
//005 - IVECO
//006 - MAN
//007 - SCANIA

dbSelectArea("SB1")

    if (_nLogo == 1) //logo impressora 70/45

        do case
        case (SB1->B1_XPCPCLI == "0")
            _cRet := "007"
        case (SB1->B1_XPCPCLI == "1")
            _cRet := "006"
        case (SB1->B1_XPCPCLI == "2")
            _cRet := "003"
        case (SB1->B1_XPCPCLI == "3")
            _cRet := "004"
        case (SB1->B1_XPCPCLI == "4")
            _cRet := "005"
        case (SB1->B1_XPCPCLI == "7")
            _cRet := "003"
        end case

    else //logo imrpressora 30/45

        do case
        case (SB1->B1_XPCPCLI == "0")
            _cRet := "0072"
        case (SB1->B1_XPCPCLI == "1")
            _cRet := "0062"
        case (SB1->B1_XPCPCLI == "2")
            _cRet := "0032"
        case (SB1->B1_XPCPCLI == "3")
            _cRet := "0042"
        case (SB1->B1_XPCPCLI == "4")
            _cRet := "0052"
        otherwise
            _cRet := "0012"
        end case

    endif

Return(_cRet)



/*/{Protheus.doc} xPrdCli2
Identifica cod produto cliente quando OP não tiver pedido
de Venda atrelado

@type function
@author Rafael Scheibler
@since 23/04/2020
@version 1.1
@type function
/*/
User Function xPrdCli2(_cProd,_cXPCPCLI)

Local cquery    := ""
Local cRet      := ""
Local _cAlias	:= GetNextAlias()

cquery := "SELECT DISTINCT A7_CLIENTE,A7_LOJA,A7_PRODUTO,A7_CODCLI "
cquery += "FROM "+RetSqlName("SA7")+" "
cquery += "WHERE D_E_L_E_T_ <> '*' AND A7_PRODUTO = '"+_cProd+"' AND A7_CODCLI <> ' ' "
IF _cXPCPCLI == '0'
    cWhere := "'" + (StrTran(GETMV("ES_CLISCA"),",","','")) + "'"
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_COD IN ("+cWhere+") AND D_E_L_E_T_ <> '*') "
ELSEIF _cXPCPCLI == '1'
    cWhere := "'" + (StrTran(GETMV("ES_CLIMAN"),",","','")) + "'"
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_COD IN ("+cWhere+") AND D_E_L_E_T_ <> '*') "
ELSEIF (_cXPCPCLI == '2' .or. _cXPCPCLI == "7")
    cWhere := "'" + (StrTran(GETMV("ES_CLIMBE"),",","','")) + "'"
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_COD IN ("+cWhere+") AND D_E_L_E_T_ <> '*') "
ELSEIF _cXPCPCLI == '3'
    cWhere := "'" + (StrTran(GETMV("ES_CLIAGR"),",","','")) + "'"
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_COD IN ("+cWhere+") AND D_E_L_E_T_ <> '*') "
ELSEIF _cXPCPCLI == '4'
    cWhere := "'" + (StrTran(GETMV("ES_CLIIVE"),",","','")) + "'"
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_COD IN ("+cWhere+") AND D_E_L_E_T_ <> '*') "
ELSEIF _cXPCPCLI == '5'
    cWhere := "'" + (StrTran(GETMV("ES_CLILIB"),",","','")) + "'"
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_COD IN ("+cWhere+") AND D_E_L_E_T_ <> '*') "
ELSEIF _cXPCPCLI == '6'
    cWhere := "'" + (StrTran(GETMV("ES_CLIVOLK"),",","','")) + "'"
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_COD IN ("+cWhere+") AND D_E_L_E_T_ <> '*') "
ELSEIF _cXPCPCLI == '8'
    cWhere := "'" + (StrTran(GETMV("ES_CLIMARC"),",","','")) + "'"
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_COD IN ("+cWhere+") AND D_E_L_E_T_ <> '*') "
ELSE
    cquery += "AND A7_CLIENTE||A7_LOJA IN (SELECT DISTINCT A1_COD||A1_LOJA FROM "+RetSqlName("SA1")+" WHERE A1_NOME LIKE '%XXXXXX%' AND D_E_L_E_T_ <> '*') "
ENDIF

DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), _cAlias, .F., .F. )

(_cAlias)->(DBGoTop())

//Retorna em Branco se não localizar nada
If (_cAlias)->( EOF() )
    Return(cRet)
EndIf

//Pega apenas o primeiro registro
 cRet := ALLTRIM((_cAlias)->A7_CODCLI)

(_cAlias)->(DBCloseArea())

Return(cRet)


/*/{Protheus.doc} xCntCB0
Retorna a soma das quantidades para um determinado 
produto, Op e Lote na CB0
Usado para limitar o nro de etiquetas do produto

@type function
@author Rafael Scheibler
@since 25/05/2020
@version 1.0
@type function
/*/
User Function xCntCB0 (cProduto,cOP,cLote)

Local nRet      := 0
Local cQuery    := ""


    cQuery := "SELECT SUM(CB0_QTDE) QUANTCB0 FROM "+RetSqlName("CB0")+" "
    cQuery += "WHERE CB0_FILIAL = '"+xFilial("CB0")+"' "
    cQuery += "  AND CB0_CODPRO = '"+cProduto+"' "
    cQuery += "  AND CB0_LOTE   = '"+cLote+"' "
    cQuery += "  AND CB0_OP     = '"+cOP+"' "
    cQuery += "  AND D_E_L_E_T_ <> '*' "

    //Produtos que possuem movimentação via convocacao
	if Select("TMPCB0Q") <> 0
		TMPCB0Q->(DbCloseArea())
	endif

    cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TMPCB0Q", .F., .T.)

    TMPCB0Q->(DBGotop())
    nRet := TMPCB0Q->QUANTCB0

Return nRet

/*/{Protheus.doc} xGeraCB0
//Gera etiqueta CB0 - I.D.
@author Celso Rene
@since 06/07/2019
@version 1.0
@type function
/*/
User Function xGeraCB0(_aID)

Local _cRet := ""

_cRet := CBGrvEti('01',{;
    _aID[2]             ,;
    _aID[3]             ,;
    RetCodUsr()         ,;
    ""                  ,;
    ""                  ,;
    ""                  ,;
    ""                  ,;
    ""                  ,;
    ""                  ,;
    _aID[4]             ,;
    _aID[1]             ,;
    ""                  ,;
    NIL                 ,;
    NIL                 ,;
    NIL                 ,;
	Substr(_aID[1],2,10) ,;
    ""                  ,;
    CtoD("")            ,;
    ""                  ,;
    ""                  ,;
    NIL                 ,;
    ""                  ,;
    ""                  ,;
    ""                  ,;
    ""                  })


Return(_cRet)


/*/{Protheus.doc} xLogoC
Nova função que retorna o caminho da logo a ser usada
@author Rafael Scheibler
@since 09/06/2020
@version 1.0
@type function
/*/
User Function xLogoC()

Local _cRet := ""

//0=SCANIA;1=MAN;2=MERCEDES;3=AGRALE;4=IVECO;5=LIBRELATO;6=VOLKSWAGEN

dbSelectArea("SB1")
do case
    case (SB1->B1_XPCPCLI == "0")
        _cRet := "\logos\logo_scania.bmp"
    case (SB1->B1_XPCPCLI == "1")
        _cRet := "\logos\logo_man.bmp"
    case (SB1->B1_XPCPCLI == "2" .OR. SB1->B1_XPCPCLI == "7")
        _cRet := "\logos\logo_mercedes.bmp"
    case (SB1->B1_XPCPCLI == "3")
        _cRet := "\logos\logo_agrale.bmp"
    case (SB1->B1_XPCPCLI == "4")
        _cRet := "\logos\logo_iveco.bmp"
    case (SB1->B1_XPCPCLI == "5")
        _cRet := "\logos\logo_librelato.bmp"
    case (SB1->B1_XPCPCLI == "6")
        _cRet := "\logos\logo_vw.bmp"
    case (SB1->B1_XPCPCLI == "8")
        _cRet := "\logos\logo_marcopolo.bmp"
end case

Return(_cRet)
