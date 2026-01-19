#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} xCriaZNA
Funcao que fará a criacao de Zonas e Sequencia
- Posicionado na SB1 e SB5 - não alterar esta ordem

@type function
@author Rafael Scheibler
@since 23/03/2021
@version P12.1.25

@return null
/*/
User Function xCriaZNA(lMenu)

Local cPulmao := '2'
Local cWMSEmb := '2'
Local aZonas  := {}

Local i

IF SB1->B1_LOCPAD $ "10/20/40" //Somente produtos do Almox, Producao e Expedicao

    if lMenu
        DBSelectArea("SB5")
        DBSetOrder(1)
        if !DBSeek(xFilial("SB5")+SB1->B1_COD)
            Return
        endif
    endif

    Reclock("SB5",.f.)
        
        SB5->B5_NPULMAO := cPulmao
        SB5->B5_WMSEMB  := cWMSEmb
        SB5->B5_SERVSAI := "907"
        SB5->B5_ENDSAI  := GETMV("ES_ENDSEP")
        SB5->B5_COMPEND := '1'

    MsUnlock()
    
ELSE

    Return //Para nenhum outro armazém crio automaticamente

ENDIF

IF SB1->B1_TIPO $ "MP/PI/PA"
    aZonas := STRTOKARR("000001;000002;100100;200100;400100;400110",";")
ELSEIF SB1->B1_TIPO $ "MC/EM"
    aZonas := STRTOKARR("000001;000002;100100",";")
ENDIF

if len(aZonas) > 0
    
    //Cria as zonas na Ordem
    For i:=1 to len(aZonas)

        _cPODCH := xPrxODCH(SB1->B1_COD) //Prox Ordem DCH

        DBSelectArea("DCH")
        DBSetOrder(1) //DCH_FILIAL+DCH_CODPRO+DCH_CODZON
        IF !DBseek(xFilial("DCH")+SB1->B1_COD+aZonas[i])

            //Grava uma nova Zona x Produto
            Reclock("DCH",.t.)
                DCH->DCH_FILIAL	:= xFilial("DCH")
                DCH->DCH_CODPRO := SB1->B1_COD
                DCH->DCH_CODZON	:= aZonas[i]
                DCH->DCH_ORDEM	:= _cPODCH
            MsUnlock()

        ENDIF

        DO CASE
            CASE aZonas[i] $ "000001,100100"
                _cArmDC3 := "10"
                _cPODC3  := xPrxODC3(SB1->B1_COD,_cArmDC3)
            
            CASE aZonas[i] $ "000002,200100"
                _cArmDC3 := "20"
                _cPODC3  := xPrxODC3(SB1->B1_COD,_cArmDC3)

            CASE aZonas[i] $ "400100,400110"
                _cArmDC3 := "40"
                _cPODC3  := xPrxODC3(SB1->B1_COD,_cArmDC3)

        ENDCASE

        cCodNor := "000001"
        cPriEND := IIF(aZonas[i] $ "100100/200100400100","2","1")

        DBSelectArea("DC3")
        DBsetOrder(2) //DC3_FILIAL+DC3_CODPRO+DC3_LOCAL+DC3_TPESTR
        IF !DBSeek(xFilial("DC3")+SB1->B1_COD+_cArmDC3+aZonas[i])
        
            //Grava uma Seq Abastecimento para o 40
            RecLock("DC3",.t.)
                DC3->DC3_FILIAL := xFilial("DC3")
                DC3->DC3_LOCAL	:= _cArmDC3
                DC3->DC3_CODPRO := SB1->B1_COD
                DC3->DC3_ORDEM	:= _cPODC3
                DC3->DC3_TPESTR := aZonas[i]
                DC3->DC3_CODNOR	:= cCodNor
                DC3->DC3_TIPEND := "4" //Tipo de Endereço - compartilha com outros produtos
                DC3->DC3_TIPSEP := "3"
                DC3->DC3_EMBDES := "1"
                DC3->DC3_PRIEND := cPriEND
            MsUnlock()

        ENDIF
    Next i

ENDIF

Return


//Retorna Proxima Ordem TABELA DCH
Static Function xPrxODCH(cProduto)

Local cRet := ""
Local cQueryDCH := ""

    cQueryDCH := "SELECT MAX(DCH_ORDEM) ORDEM FROM "+RetSqlName("DCH")+" WHERE DCH_CODPRO = '"+cProduto+"' AND D_E_L_E_T_ <> '*' "
    DbUseArea( .T., "TOPCONN", TcGenQry( , , cQueryDCH ), "TMPDCH", .F., .T. )

    TMPDCH->(DBGoTOP())
    cRet := SOMA1(TMPDCH->ORDEM)

    TMPDCH->(DBCloseArea())

Return cRet


//Retorna Proxima Ordem DC3
Static Function xPrxODC3(cProduto,cArmazem)

Local cRet := ""
Local cQueryDC3 := ""

    cQueryDC3 := "SELECT MAX(DC3_ORDEM) ORDEM FROM "+RetSqlName("DC3")+" WHERE DC3_CODPRO = '"+cProduto+"' AND DC3_LOCAL = '"+cArmazem+"' AND D_E_L_E_T_ <> '*' "
    DbUseArea( .T., "TOPCONN", TcGenQry( , , cQueryDC3 ), "TMPDC3", .F., .T. )

    TMPDC3->(DBGoTOP())
    cRet := SOMA1(TMPDC3->ORDEM)

    TMPDC3->(DBCloseArea())

Return cRet
