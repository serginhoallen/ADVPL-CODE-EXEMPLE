#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} PE01NFESEFAZ

    Ponto de Entrada geração XML.
                 1*      3        3      4     5       6*      7      8       9         10        11        12      13        14       15     16      17
	aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque,aNfVincRur,aEspVol,aNfVinc,aDetPag,aObsCont}
	aParam := ExecBlock("PE01NFESEFAZ",.F.,.F.,aParam)


@author DWT Luciano Souza
@since 20221122
@version 1.0

@return Array, Array com os dados de retorno

@type function

/*/
USER FUNCTION PE01NFESEFAZ()
Local aParam        := aClone( PARAMIXB )
Local aArea         := FwGetArea()
Local lPE01NFESEFAZ := SuperGetMV( "DW_PE01NFESEFAZ", .F., .F. )
Local aRetorno      := {}
Local aProdutos     := {}
Local nQtdProdutos  := 0
Local nCntFor       := 0

    If lPE01NFESEFAZ

        aProdutos    := aClone(aParam[1]) 
        nQtdProdutos := Len( aProdutos )
        aRetorno     := OrdenaProdutos( aProdutos )

        For nCntFor = 1 to nQtdProdutos

            aParam[1][nCntFor] := aRetorno[nCntFor]
        Next nCntFor

        aProdutos := {}
        aRetorno  := {}
    EndIf

	FwRestArea(aArea)

Return aParam

/*/{Protheus.doc} NFEPROD

    Tem como objetivo tratar informações do produto na nota fiscal.
	aParam := {aProd,cMensCli,cMensFis,aDest,aNota,aInfoItem,aDupl,aTransp,aEntrega,aRetirada,aVeiculo,aReboque,aNfVincRur,aEspVol,aNfVinc,aDetPag,aObsCont}
	aParam := ExecBlock("PE01NFESEFAZ",.F.,.F.,aParam)    

@author DWT Luciano Souza
@since 20221122
@version 1.0

@return Array, Array com os dados de retorno

@param aProdutos, array, Produtos contidos na nota
@param cTipo, characters, Tipo do Documento.
@param aNota, array, Dados do Cabeçalho da nota
@param aInfoItem, array, Informações do item

@type function
/*/
Static Function OrdenaProdutos( aProdutos )
Local cPrdOrdem := "ZZ"
Local nCntFor   := 0
Local nQtdPrd   := Len( aProdutos )
Local nQtdCmp   := Len( aProdutos[1] ) + 1
Local cTabela   := AllTrim( SuperGetMV( "DW_SB1ZZV", .F., "SB1" ) )

    For nCntFor = 1 to nQtdPrd

        nOldOrdem := aProdutos[nCntFor][1]
        cProduto  := aProdutos[nCntFor][2]

        cSubGrupo := GetAdvFVal( "SB1", "B1_SUBGPO", FwXFilial("SB1") + cProduto , 1, "  " )

        If cTabela == "SB1"

            cPrdOrdem := GetAdvFVal( "SB1", "B1_ORDBAU", FwXFilial("SB1") + cProduto , 1, "  " )            
        Else
        
            cPrdOrdem := GetAdvFVal( "ZZV", "ZZV_ORDEM", FwXFilial("ZZV") + cSubGrupo, 1, "ZZ" )
        EndIf

        aProdutos[nCntFor][2] := cProduto // + " Ordem BAU: " + cPrdOrdem
        aAdd( aProdutos[nCntFor], cPrdOrdem )
    next nCntFor

    aSort( aProdutos, , , { | x,y | x[nQtdCmp] < y[nQtdCmp] } )

Return aProdutos

