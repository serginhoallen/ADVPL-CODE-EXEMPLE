#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE "APVT100.CH"

/*/{Protheus.doc} A680WMSO
Ponto de entrada para ajustar o endereço do empenho quando comandado serviço
no WMS.
Desta forma não consumirá o produto do Picking - apenas do destino (DOCA)

@type function
@author Rafael Scheibler
@since 05/02/2019
@version P12.1.17
@param PARAMIXB [Array:3] [1] Produto [2] OP [3] ID Movimentação

@return _aRet [Array:3] [1] Serviço [2] Endereço [3] Estrutura* (Não documentado no fonte original)
/*/

User Function A680WMSO()

	Local _cProduto  := PARAMIXB[1]
	Local _aRet      := {}
	Local _cAuxEst   := ""
	Local _lSoltaPon := IsInCallStack("MATA103") .And. IsInCallStack("U_MT103FIM")
	Local _cEndOrig	 := SH1->H1_ENDSER

	//Corrige não preenchimento do campo H6_FILIAL
    IF empty(M->H6_FILIAL)
		M->H6_FILIAL := xFilial("SH6")
    ENDIF

	DBSelectArea("SB1")
	DBSetOrder(1)
	DBSeek( xFilial("SB1") + _cProduto )

    If _lSoltaPon
		_cServic  := Iif( SB1->B1_TIPOCQ == "Q", "800", "820" )
		_cEndOrig := PADR("ENTRADAALMOX", TamSX3("B5_ENDENT")[1] )
    Else
		DBSelectArea("SB5")
		DBSetOrder(1)
        If DBSeek( xFilial("SB5") + SB1->B1_COD )
			_cServic := SB5->B5_SERVENT //SERVIÇO DE ENTRADA WMS

			IF !EMPTY(SB5->B5_CODZON)
				_cAuxEst := SB5->B5_CODZON
			ELSE
				_cAuxEst := POSICIONE( "DC3", 1, xFilial("DC3") + SB1->B1_COD + SB1->B1_LOCPAD, "DC3->DC3_TPESTR" )
			ENDIF
        EndIf
    EndIf

    IF EMPTY(_cServic)//Se não tiver serviço, sai sem fazer nada
		_aRet := {"","",""}
		Return( _aRet )
    ENDIF

    IF EMPTY(_cEndOrig)
		Alert("End. Recurso nao configurado!")
		_cEndOrig := U_VTENDER()
    ENDIF

	AAdd( _aRet, PadR( _cServic	,TamSX3('DB_SERVIC' )[1]) ) //-- Servico
	AAdd( _aRet, PadR( _cEndOrig,TamSX3('DB_LOCALIZ')[1]) ) //-- Endereco
	AAdd( _aRet, PadR( _cAuxEst ,TamSX3('DB_ESTFIS' )[1]) ) //-- Estrutura

Return( _aRet )
