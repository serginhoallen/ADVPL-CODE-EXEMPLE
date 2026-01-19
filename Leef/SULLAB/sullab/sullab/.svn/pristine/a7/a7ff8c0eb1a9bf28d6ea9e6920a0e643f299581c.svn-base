#include "rwmake.ch"
#include "topconn.ch"

#DEFINE IMP_SPOOL 2

// ----------------------------------------------------------------------------------------------------------*
// Fonte.....: AUTR002                                                                                       *
// Autor.....: Samuel Schneider                                                                              *
// Data......: 22/01/2011                                                                                    *
// Descrição.: Relatorio grafico de Proposta de venda                                                        *
// Alteração.: 07/11/2011 - Alteração da impressão da descrição dos produtos + B1_DAUX                       *
// ----------------------------------------------------------------------------------------------------------*
// Alteração: Jean Rehermann | JPC                                                                           *
// -------------------------------                                                                           *
// 1 - Adicionado novos elementos ao relatório                                                               *
// 2 - Ajustado as posições de campos numéricos (alinhamento)                                                *
// 3 - Modificado para permitir impressão diretamente da tela de Oportunidades (sem preencher parâmetros)    *
// 4 - Modificado tamanhos de fontes                                                                         *
// ----------------------------------------------------------------------------------------------------------*

User Function ImpProposta()
	Local nDiferencial := 0
	Local   lAutoPar     := .F.
	Private Li           := 0
	Private _nLin        := 0
	Private nPosicao     := 0
	Private oPrint
	Private cStrSql      := ""
	Private cConsulta    := ""
	Private nLastKey     := 0
	Private cLoja        := ""
	Private cTaxa        := 0
	Private cNome        := ""
	Private cNumJ        := ""
	Private cNropor	     := ""
	Private cRevisa      := ""
	Private cVend        := ""
	Private cProp        := ""
	Private lInicio      := .T.
	Private cNumPar      := ""
	Private cProp1       := ""
	Private cMoedaDia    := ""
	Private Totger       := ""
	Private cComple      := ""
	Private cData        := ""
	Private _aEntidade   := {}
	Private _cProdNCM    := ""
	Private _cCondPag    := ""
	Private _cValidade   := ""
	Private _aObserv     := {}
	Private cSql         := ""
	Private aDiferenca   := {}
	Private nDifeReal    := 0
	Private nDifeDolar   := 0
	Private lPrimeiraImp := .T.
	Private lMv_Logod     := If(GetNewPar("MV_LOGOD", "N" ) == "S", .T., .F.   )

	Private xRetiR     := 0
	Private xRetiD     := 0

	// Pesquisa a última revisão a ser pesquisada
	If Select("T_REVISAO") > 0
		T_REVISAO->( dbCloseArea() )
	EndIf

	cSql := "SELECT TOP(1) ADZ_REVISA"
	cSql += "  FROM " + RetSqlName("ADZ")
	cSql += " WHERE ADZ_FILIAL  = '" + alltrim(xFilial('ADZ')) + "'"
	cSql += "   AND ADZ_PROPOS >= '" + ADY->ADY_PROPOS + "' "
	cSql += "   AND ADZ_PROPOS <= '" + ADY->ADY_PROPOS + "' "
	cSql += "   AND D_E_L_E_T_ = ''
	cSql += " ORDER BY ADZ_REVISA DESC

	cSql := ChangeQuery( cSql )
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_REVISAO", .T., .T. )

	If T_REVISAO->( EOF() )
		MsgStop("Produtos da proposta comercial não localizados. Entre em contato com o administrador do sistema informando esta mensagem juntamente com o nº da proposta comercial para análise.")
		Return(.T.)
	Else
		cRevisao := T_REVISAO->ADZ_REVISA
	Endif

	// Executa a query e cria a área de trabalho
	cStrSql := " SELECT ADY.*         , "
	cStrSql += "        ADZ.*         ,"
	cStrSql += "        SB1.B1_GRUPO  "
	cStrSql += "    FROM " + RetSqlName("ADZ") + " ADZ , "
	cStrSql += "         " + RetSqlName("ADY") + " ADY , "
	cStrSql += "         " + RetSqlName("SB1") + " SB1  "
	cStrSql += "  WHERE ADY.ADY_OPORTU  >= '" + ADY->ADY_OPORTU + "' "
	cStrSql += "    AND ADY.ADY_OPORTU  <= '" + ADY->ADY_OPORTU + "' "
	cStrSql += "    AND ADY.ADY_PROPOS  >= '" + ADY->ADY_PROPOS + "' "
	cStrSql += "    AND ADY.ADY_PROPOS  <= '" + ADY->ADY_PROPOS + "' "
	cStrSql += "    AND ADY.ADY_PROPOS   = ADZ.ADZ_PROPOS "
	cStrSql += "    AND ADY.D_E_L_E_T_   = ' ' "
	cStrSql += "    AND ADZ.D_E_L_E_T_   = ' ' "
	cStrSql += "    AND ADY.ADY_FILIAL   = '" + xFilial("ADY") + "' "
	cStrSql += "    AND ADZ.ADZ_FILIAL   = '" + xFilial("ADZ") + "' "
	cStrSql += "    AND ADZ.ADZ_REVISA = '" + Alltrim(cRevisao) + "'"
	cStrSql += "    AND ADZ.ADZ_PRODUT   = SB1.B1_COD "
	cStrSql += "    AND SB1.D_E_L_E_T_   = ''"
	cStrSql += "  ORDER BY ADY.ADY_FILIAL, ADZ.ADZ_PROPOS , ADZ.ADZ_ITEM"


	If( Select( "TMPO" ) != 0 )
		TMPO->( DbCloseArea() )
	EndIf

	cStrSql := ChangeQuery( cStrSql )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cStrSql),"TMPO",.T.,.T.)

	oPrint := TMSPrinter():New()

	oPrint:SetPaperSize(9)
	oPrint:SetPortrait()
	oPrint:StartPage()

	oPrint:SaveAllAsJpeg("d:\relatorios\proposta",1180,1600,180)

	// Cria os objetos de fontes que serao utilizadas na impressao do relatorio
	oFont06   := TFont():New( "Arial",,06,,.f.,,,,.f.,.f. )
	oFont08   := TFont():New( "Arial",,08,,.f.,,,,.f.,.f. )
	oFont08b  := TFont():New( "Arial",,08,,.t.,,,,.f.,.f. )
	oFont09   := TFont():New( "Arial",,09,,.f.,,,,.f.,.f. )
	oFont09b  := TFont():New( "Arial",,09,,.t.,,,,.f.,.f. )
	oFont09n  := TFont():New( "Arial",, 9,.T.,.T.,5,.T.,5,.T.,.F.)
	oFont10   := TFont():New( "Arial",,10,,.f.,,,,.f.,.f. )
	oFont10b  := TFont():New( "Arial",,10,,.t.,,,,.f.,.f. )
	oFont11   := TFont():New( "Arial",,11,.T.,.F.,5,.T.,5,.T.,.F.)
	oFont12   := TFont():New( "Arial",,12,,.f.,,,,.f.,.f. )
	oFont12b  := TFont():New( "Arial",,12,,.t.,,,,.f.,.f. )
	oFont12n  := TFont():New( "Arial",,12,.T.,.T.,5,.T.,5,.T.,.F.)
	oFont14b  := TFont():New( "Arial",,14,,.t.,,,,.f.,.f. )
	oFont16b  := TFont():New( "Arial",,16,,.t.,,,,.f.,.f. )
	oFont20b  := TFont():New( "Arial",,20,,.t.,,,,.f.,.f. )
	oFont25   := TFont():New( "Courier New",,09,,.f.,,,,.f.,.f. )
	oFont25b  := TFont():New( "Courier New",,09,,.t.,,,,.f.,.f. )
	oFont30   := TFont():New( "Courier New",,08,,.t.,,,,.f.,.f. )

	DbSelectArea("SM2")
	dbSetOrder(1)
	If dbSeek( DtoS( dDataBase ) )
		cMoedaDia := M2_MOEDA2
	Else
		MsgAlert("Valores cambiais não encontrados para o dia "+ DtoC( dDataBase ) )
		cMoedaDia := 1
	EndIf

	cNumPar      := ADY->ADY_PROPOS
	lPrimeiraImp := .T.

	Do While cNumPar <= ADY->ADY_PROPOS

		//        If Empty(Alltrim(cNumPar))
		//           Exit
		//        Endif

		If lPrimeiraImp == .T.
		Else
			Exit
		Endif

		_cEntidade := {}
		_cProdNCM  := ""
		_cCondPag  := ""
		_cValidade := ""
		_aObserv   := {}

		cEnt := Iif( TMPO->ADY_ENTIDA == "1", "SA1", "SUS" )
		dbSelectArea( cEnt )
		dbSetOrder(1)
		dbSeek( xFilial(cEnt) + TMPO->ADY_CODIGO + TMPO->ADY_LOJA )

		// Jean Rehermann - Guardo entidade + loja e frete, se houver, para enviar para funcao de calculo do icms solidario
		cEntCod := TMPO->ADY_CODIGO
		cLojEnt := TMPO->ADY_LOJA

		If cEnt == "SA1"
			aAdd( _cEntidade, { AllTrim( SA1->A1_NOME ), SA1->A1_COD, AllTrim( SA1->A1_END ), AllTrim( SA1->A1_BAIRRO ), Transform( SA1->A1_CEP, "@R 99999-999" ), AllTrim( SA1->A1_MUN ), SA1->A1_EST, Transform(SA1->A1_TEL, "@R 9999-9999"), AllTrim( SA1->A1_EMAIL ), SA1->A1_CGC, SA1->A1_INSCR, '', '','' } )
		ElseIf cEnt == "SUS"
			aAdd( _cEntidade, { AllTrim( SUS->US_NOME ), SUS->US_COD, AllTrim( SUS->US_END ), AllTrim( SUS->US_BAIRRO ), Transform( SUS->US_CEP, "@R 99999-999" ), AllTrim( SUS->US_MUN ), SUS->US_EST, Transform(SUS->US_TEL, "@R 9999-9999"), AllTrim( SA1->A1_EMAIL ), SA1->A1_CGC, SA1->A1_INSCR, '', '', '' } )
		EndIf

		// Pesquisa a condição de pagamento a ser impressa
		DbSelectArea("TMPO")
		_cCondPag  := TMPO->ADZ_CONDPG

		Cabecalho()

		_nLin := _nLin - 20

		DbSelectArea("TMPO")

		Store 0 to tValorR, tValorU, Totger

		Do while !eof() .And. cProp1 == TMPO->ADZ_PROPOS .AND. cNropor == ADY_OPORTU

			//aAdd( aPrdSol, { TMPO->ADZ_PRODUTO, TMPO->ADZ_TOTIMP, TMPO->ADZ_TES, TMPO->ADZ_MOEDA, TMPO->ADZ_ITEM, TMPO->ADZ_DESCRI } )

			DbSelectArea("TMPO")

			//			oPrint:Say ( _nLin, 0110, TMPO->ADZ_ITEM   , oFont08 )

			oPrint:Say ( _nLin, 0110, TMPO->ADZ_PRODUTO, oFont08 )

			//If Alltrim(TMPO->ADZ_PRODUTO) == "002043"
			cDescricao := Alltrim(TMPO->ADZ_DESCRI)
			//Else
			//   cDescricao := Alltrim(TMPO->B1_DESC) + " " + Alltrim(TMPO->B1_DAUX)
			//Endif

			If Len(cDescricao) > 45
				oPrint:Say ( _nLin, 0400, Substr(cDescricao,01,45), oFont30 )
			Else
				oPrint:Say ( _nLin, 0400, cDescricao, oFont30 )
			Endif

			oPrint:Say ( _nLin, 1215, PadC( Iif( TMPO->ADZ_MOEDA == "1", "R$", "US$" ), 10 ), oFont08 )

			If (TMPO->ADZ_QTDVEN - INT(TMPO->ADZ_QTDVEN)) == 0
				oPrint:Say ( _nLin, 1380, PadL( Transform( TMPO->ADZ_QTDVEN , "@E 99,999,999"), 14 ), oFont08,,,,1 )
			Else
				oPrint:Say ( _nLin, 1380, PadL( Transform( TMPO->ADZ_QTDVEN , "@E 99,999,999.99"), 14 ), oFont08,,,,1 )
			Endif

			//			oPrint:Say ( Li + 0550, 1510, PadL( Transform( TMPO->ADZ_QTDVEN , "@E 99,999,999.99"), 14 ), oFont08,,,,1 )
			oPrint:Say ( _nLin, 1470, PadC( TMPO->ADZ_UM, 02 ), oFont08 )
			oPrint:Say ( _nLin, 1655, PadL( Transform( TMPO->ADZ_VLRIMP , "@E 99,999,999.99"), 14 ), oFont08,,,,1 )

			oPrint:Say ( _nLin, 1805,Alltrim( Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO,"BM_DESC")), oFont08,,,,1 )

			// Calcula o Valor do Diferencial de Aliquota para o Produto selecionado
			//aPSolic := {}
			//aAdd( aPSolic, { TMPO->ADZ_PRODUTO, TMPO->ADZ_TOTIMP, TMPO->ADZ_TES, TMPO->ADZ_MOEDA, TMPO->ADZ_ITEM, TMPO->ADZ_DESCRI } )
			//nDiferencial := U_AUTOM208( aPSolic, TMPO->ADY_CODIGO, TMPO->ADY_LOJA, TMPO->ADY_FRETE, IIF(TMPO->ADZ_MOEDA == "1", 1, 2), "I", cProp1, TMPO->ADZ_TOTIMP )
			//oPrint:Say ( _nLin, 1955, PadL( Transform( nDiferencial  , "@E 999,999.99"), 14 )   , oFont08,,,,1 )

			If TMPO->ADZ_MOEDA == "1"
				oPrint:Say ( _nLin, 2120, PadL( Transform( (TMPO->ADZ_TOTIMP + nDiferencial), "@E 99,999,999.99"), 14 ), oFont08,,,,1 )
			Else
				oPrint:Say ( _nLin, 2120, PadL( Transform( (TMPO->ADZ_TOTIMP + nDiferencial), "@E 99,999,999.99"), 14 ), oFont08,,,,1 )
			Endif

			//oPrint:Say ( _nLin, 2230, Alltrim(''), oFont08 )

			If Len(cDescricao) > 45
				_nLin += 50
				If Len(cDescricao) < 90
					oPrint:Say( _nLin, 0400, Substr(cDescricao,46,45), oFont30)
					_nLin += 50
				Else
					oPrint:Say( _nLin, 0400, Substr(cDescricao,46,45), oFont30)
					_nLin += 50
					oPrint:Say( _nLin, 0400, Substr(cDescricao,91), oFont30)
					_nLin += 50
				Endif
			Endif

			_cProdNCM += AllTrim( TMPO->ADZ_PRODUTO ) +" / "+ Transform( Posicione( "SB1", 1, xFilial("SB1") + TMPO->ADZ_PRODUTO, "B1_POSIPI" ), "@R 9999.99.99" ) +" - "
			_cCondPag  := TMPO->ADZ_CONDPG
			_cValidade := ''//DtoC( StoD( TMPO->ADY_VAL ) )

			If TMPO->ADZ_MOEDA == "2"
				tValorU += TMPO->ADZ_TOTIMP//&&+ nDiferencial
			Else
				tValorR += TMPO->ADZ_TOTIMP// &&+ nDiferencial
			EndIf

			_nLin := _nLin + 50

			DbSelectArea("TMPO")
			TMPO->( dbSkip() )

		EndDo

		// Calcula o Diferencial de ICMS para Valor em Reais
		//nSolRetnSolRet := U_AUTOM208( aPrdSol, cEntCod, cLojEnt, 0, 1, "T", cProp1, TMPO->ADZ_TOTIMP )
		//xRetiR := nSolRet

		// Calcula o Diferencial de ICMS para Valor em Dolar
		//nSolRet := U_AUTOM208( aPrdSol, cEntCod, cLojEnt, 0, 2, "T", cProp1, TMPO->ADZ_TOTIMP )
		//xRetiD := nSolRet

		//     xRetiD := xMoeda( nSolRet, 2, 1, dDataBase, 2 )

		// Desenhas os traços verticais dos produtos
		oPrint:Line(_nLin,0100, _nLin, 2330)
		//		oPrint:Line(nPosicao,0195, _nLin, 0195)
		oPrint:Line(nPosicao,0395, _nLin, 0395)
		oPrint:Line(nPosicao,1195, _nLin, 1195)
		oPrint:Line(nPosicao,1315, _nLin, 1315)
		oPrint:Line(nPosicao,1455, _nLin, 1455)
		oPrint:Line(nPosicao,1520, _nLin, 1520)
		oPrint:Line(nPosicao,1660, _nLin, 1660)
		oPrint:Line(nPosicao,1835, _nLin, 1835)
		oPrint:Line(nPosicao,1970, _nLin, 1970)
		oPrint:Line(nPosicao,2140, _nLin, 2140)

		_nLin := _nLin + 30
		oPrint:Say (_nLin,110 ,"TOTAIS",oFont11)

		//        If tValorR <> 0
		//   		   oPrint:Say (_nLin,1900,"R$",oFont11)
		//		   oPrint:Say (_nLin,2300,transform(tValorR,"@E 9,999,999,999,999.99"),oFont11,,,,1)
		//           _nLin := _nLin + 50
		//        Endif

		//		If tValorU <> 0
		// 		   oPrint:Say (_nLin,1900,"US$",oFont11)
		//		   oPrint:Say (_nLin,2300,transform(tValorU,"@E 9,999,999,999,999.99"),oFont11,,,,1)
		//           _nLin := _nLin + 50
		//        Endif

		//     	oPrint:Line ( _nLin, 0100, _nLin, 2330 )
		//        _nLin := _nLin + 50

		If (tValorR + tValorU) <> 0

			// Imprime o Sub-Total da Proposta Comercial
			//oPrint:Say (_nLin,0800,"SUB-TOTAL EM R$" ,oFont11)
			oPrint:Say (_nLin,1600,"TOTAL R$",oFont11)

			//		   oPrint:Say (_nLin,1400,transform((tValorR - xRetiR),"@E 9,999,999,999,999.99"),oFont11,,,,1)
			//		   oPrint:Say (_nLin,2300,transform((tValorU - xRetiD),"@E 9,999,999,999,999.99"),oFont11,,,,1)

			//oPrint:Say (_nLin,1400,transform((tValorR),"@E 9,999,999,999,999.99"),oFont11,,,,1)
			oPrint:Say (_nLin,2300,transform((tValorR),"@E 9,999,999,999,999.99"),oFont11,,,,1)

			// Imprime o Valor do Frete
			_nLin := _nLin + 50
			oPrint:Say (_nLin,1600,"FRETE R$" ,oFont11)
			oPrint:Say (_nLin,2300,transform(0,"@E 9,999,999,999,999.99"),oFont11,,,,1)

			_nLin := _nLin + 50
			oPrint:Say (_nLin,1600,"DESPESAS",oFont11)
			oPrint:Say (_nLin,2300,transform(0 ,"@E 9,999,999,999,999.99"),oFont11,,,,1)

			_nLin := _nLin + 50
			oPrint:Say (_nLin,1600,"SUB-TOTAL R$",oFont11)
			oPrint:Say (_nLin,2300,transform(tValorR + xRetiR ,"@E 9,999,999,999,999.99"),oFont11,,,,1)
			/*
			// Imprime o Valor do Diferencial do ICMS
			oPrint:Say (_nLin,0800,"DIF. ALIQUOTA EM R$" ,oFont11)
			oPrint:Say (_nLin,1600,"DIF. ALIQUOTA EM US$",oFont11)
			oPrint:Say (_nLin,1400,transform(xRetiR,"@E 9,999,999,999,999.99"),oFont11,,,,1)
			oPrint:Say (_nLin,2300,transform(xRetiD,"@E 9,999,999,999,999.99"),oFont11,,,,1)
			_nLin := _nLin + 50

			// Imprime o Valor Total da Proposta Comercial
			/*
			oPrint:Say (_nLin,0800,"TOTAL EM R$" ,oFont11)
			oPrint:Say (_nLin,1600,"TOTAL EM US$",oFont11)
			oPrint:Say (_nLin,1400,transform(tValorR + xRetiR + 0,"@E 9,999,999,999,999.99"),oFont11,,,,1)
			oPrint:Say (_nLin,2300,transform(tValorU + xRetiD,"@E 9,999,999,999,999.99"),oFont11,,,,1)

			oPrint:Say (_nLin,1600,"TOTAL EM R$",oFont11)
			oPrint:Say (_nLin,2300,transform(tValorR + xRetiR ,"@E 9,999,999,999,999.99"),oFont11,,,,1)
			*/
			//		   oPrint:Say (_nLin,1400,transform(tValorR,"@E 9,999,999,999,999.99"),oFont11,,,,1)
			//		   oPrint:Say (_nLin,2300,transform(tValorU,"@E 9,999,999,999,999.99"),oFont11,,,,1)

			_nLin := _nLin + 50

		Endif

		//		If tValorU <> 0
		// 		   oPrint:Say (_nLin,1900,"US$",oFont11)
		//		   oPrint:Say (_nLin,2300,transform(tValorU,"@E 9,999,999,999,999.99"),oFont11,,,,1)
		//           _nLin := _nLin + 50
		//        Endif


		oPrint:Line(nPosicao,0100, _nLin, 0100)
		oPrint:Line(nPosicao,2330, _nLin, 2330)
		oPrint:Line(_nLin,100,_nLin,2330)
		_nLin := _nLin + 30

		// Gera as linhas para as NCMs
		_aObserv := MemoObs( SubStr( _cProdNCM, 1, Len( _cProdNCM ) - 2 ), 180 )

		If Len( _aObserv ) == 0
			_aObserv := {" " }
		Endif

		oPrint:Say (_nLin,0110 ,"Observações: ",oFont09n)

		_nLin := _nLin + 50
		/*
		oPrint:Say (_nLin,0110,_aObserv[1],oFont08)

		_nLin := _nLin + 50

		For nX := 2 To Len( _aObserv )
			oPrint:Say (_nLin,0110,_aObserv[nX],oFont08)
			_nLin := _nLin + 50
		Next

		*/      _nLin := _nLin + 30

		oPrint:Line(nPosicao,0100, _nLin, 0100)
		oPrint:Line(nPosicao,2330, _nLin, 2330)
		oPrint:Line(_nLin,0100,_nLin,2330)

		// Imprime as Observações do Pedido
		//_nLin := _nLin + 30
		//oPrint:Say (_nLin,0110,"Observações: ",oFont09n)
		//_nLin := _nLin + 50
		/*
		// Gera as linhas para as observações
		Do Case
		Case k___observa == 1

			If Select("T_OBSERVA") > 0
				T_OBSERVA->( dbCloseArea() )
			EndIf

			cSql := ""
			cSql := "SELECT CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), ADY_OBSP)) AS OBSERVA"
			cSql += "  FROM " + RetSqlName("ADY")
			cSql += " WHERE ADY_FILIAL = '" + Alltrim(k___Filial) + "'"
			cSql += "   AND ADY_PROPOS = '" + Alltrim(cProp1)     + "'"
			cSql += "   AND D_E_L_E_T_ = ''"

			cSql := ChangeQuery( cSql )
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_OBSERVA", .T., .T. )

			If T_OBSERVA->( EOF() )
				_cObs := ""
			Else
				_cObs := Strtran(Alltrim(T_OBSERVA->OBSERVA), chr(13), " ")
				_cObs := Strtran(Alltrim(T_OBSERVA->OBSERVA), chr(10), " ")
			Endif

		Case k___observa == 2

			If Select("T_OBSERVA") > 0
				T_OBSERVA->( dbCloseArea() )
			EndIf

			cSql := ""
			cSql := "SELECT CONVERT(VARCHAR(8000),CONVERT(BINARY(8000), ADY_OBSI)) AS OBSERVA"
			cSql += "  FROM " + RetSqlName("ADY")
			cSql += " WHERE ADY_FILIAL = '" + Alltrim(k___Filial) + "'"
			cSql += "   AND ADY_PROPOS = '" + Alltrim(cProp1)     + "'"
			cSql += "   AND D_E_L_E_T_ = ''"

			cSql := ChangeQuery( cSql )
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_OBSERVA", .T., .T. )

			If T_OBSERVA->( EOF() )
				_cObs := ""
			Else
				_cObs := Strtran(Alltrim(T_OBSERVA->OBSERVA), chr(13), " ")
				_cObs := Strtran(Alltrim(T_OBSERVA->OBSERVA), chr(10), " ")
			Endif

		Otherwise
			_cObs := "          "
		EndCase

		_aObserv := MemoObs( _cObs, 100 )

		For nX := 1 To Len( _aObserv )
			oPrint:Say (_nLin,0110,_aObserv[nX],oFont08)
			_nLin := _nLin + 50
		Next

		oPrint:Line(nPosicao,0100, _nLin, 0100)
		oPrint:Line(nPosicao,2330, _nLin, 2330)
		oPrint:Line(_nLin,0100,_nLin,2330)*/

		_nLin := _nLin + 10
		oPrint:Say( _nLin, 0110, "Atenciosamente,", oFont08)
		oPrint:Say( _nLin, 1800, "Aceite da Proposta,", oFont08)
		_nLin := _nLin + 100
		oPrint:Line( _nLin, 0110, _nLin, 500 )
		oPrint:Line( _nLin, 1800, _nLin, 2330 )
		_nLin := _nLin + 30
		oPrint:Say (_nLin,0110, Upper( Posicione( "SA3", 1, xFilial("SA3") + cVend, "A3_NOME" ) ),oFont10b)
		_nLin := _nLin + 50
		oPrint:Say (_nLin,0110,'Comercial',oFont08)
		_nLin := _nLin + 50
		oPrint:Say (_nLin,0110,'Telefone',oFont08)
		oPrint:Say (_nLin,0210,TRANSFORM(Upper( Posicione( "SA3", 1, xFilial("SA3") + cVend, "A3_TEL" ) ),"@R 9999-9999"),oFont08)
		oPrint:Say (_nLin,1800,'Telefone',oFont08)
		oPrint:Say (_nLin,1900,_cEntidade[1,8],oFont08)
		_nLin := _nLin + 50
		oPrint:Say (_nLin,0110,'Email',oFont08)
		oPrint:Say (_nLin,0210,Upper( Posicione( "SA3", 1, xFilial("SA3") + cVend, "A3_EMAIL" ) ),oFont08)
		oPrint:Say (_nLin,1800,'Email',oFont08)
		oPrint:Say (_nLin,1900,_cEntidade[1,9],oFont08)
		_nLin := _nLin + 50
		oPrint:Say (_nLin,0110,'CNPJ',oFont08)
		oPrint:Say (_nLin,0210,SM0->M0_CGC,oFont08)
		oPrint:Say (_nLin,1800,'CNPJ',oFont08)
		oPrint:Say (_nLin,1900,_cEntidade[1,10],oFont08)



		//oPrint:Say( _nLin, 0110, "Os valores cotados em dólar serão convertidos em real de acordo com a taxa do dólar comercial (PTAX venda) do dia do faturamento.", oFont09b)

		// Verifica se existe mensagem parametrizada para impressão
		/*
		If Select("T_PARAMETROS") > 0
			T_PARAMETROS->( dbCloseArea() )
		EndIf

		cSql := ""
		cSql := "SELECT ZZ4_MP01,"
		cSql += "       ZZ4_MP02,"
		cSql += "       ZZ4_MP03 "
		cSql += "  FROM " + RetSqlName("ZZ4")

		cSql := ChangeQuery( cSql )
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cSql), "T_PARAMETROS", .T., .T. )

		IF T_PARAMETROS->( EOF() )
			cMens01 := ""
			cMens02 := ""
			cMens03 := ""
		Else
			cMens01:= Alltrim(T_PARAMETROS->ZZ4_MP01)
			cMens02:= Alltrim(T_PARAMETROS->ZZ4_MP02)
			cMens03:= Alltrim(T_PARAMETROS->ZZ4_MP03)
		Endif

		If Empty(Alltrim(cMens01) + Alltrim(cMens02) + Alltrim(cMens03))
		Else
			_nLin := _nLin + 100
			oPrint:Say( _nLin, 0110, cMens01, oFont09b)
			_nLin := _nLin + 50
			oPrint:Say( _nLin, 0110, cMens02, oFont09b)
			_nLin := _nLin + 50
			oPrint:Say( _nLin, 0110, cMens03, oFont09b)
		Endif

		_nLin := _nLin + 100

		// oPrint:Say( _nLin, 0110, "Sem mais para o momento nos colocamos à disposição para auxiliá-los no que for preciso.", oFont09b)

		_nLin := _nLin + 100
		//oPrint:Say( _nLin, 0110, "Atenciosamente,", oFont09b)

		oPrint:Line( _nLin, 1800, _nLin, 2300 )

		_nLin := _nLin + 50
		oPrint:Say (_nLin,0110, Upper( Posicione( "SA3", 1, xFilial("SA3") + cVend, "A3_NOME" ) ),oFont10b)

		oPrint:Say( _nLin, 1900, "Aceite do Cliente", oFont09b)
		_nLin := _nLin + 100
		*/
		_nLin := _nLin + 100
		oPrint:Line( _nLin, 0100, _nLin, 2330 )
		oPrint:Line( 0060, 0100, _nLin, 0100 )
		oPrint:Line( 0060, 2330, _nLin, 2330 )

		_nLin := _nLin + 050
		lPrimeiraImp := .F.

		If !Eof()
			cNumPar := ADY->ADY_PROPOS
			//			oPrint:EndPage()
			//			oPrint:StartPage()
			//			li:=0
		Else
			Exit
		Endif

	Enddo

	TMPO->( DbCloseArea() )

	// oPrint:Setup()
	oPrint:Preview()

	DbCommitAll()
	MS_FLUSH()

	Return()

	// Monta o cabeçalho da página
Static Function Cabecalho()

	_nLin := 0060

	oPrint:Line( _nLin, 0100, _nLin, 2330 )

	_nLin := _nLin + 10

	// Logotipo e identificação do pedido
	//  oPrint:SayBitmap( _nLin, 0110, "logoautoma.bmp", 0700, 0200 )
	oPrint:Say( _nLin, 1000,OemToAnsi(SM0->M0_NOMECOM), oFont12b  )

	If lMv_Logod
		cGrpCompany	:= AllTrim(FWGrpCompany())
		cCodEmpGrp	:= AllTrim(FWCodEmp())
		cUnitGrp	:= AllTrim(FWUnitBusiness())
		cFilGrp		:= AllTrim(FWFilial())

		If !Empty(cUnitGrp)
			cDescLogo	:= cGrpCompany + cCodEmpGrp + cUnitGrp + cFilGrp
		Else
			cDescLogo	:= cEmpAnt + cFilAnt
		EndIf

		cLogoD := GetSrvProfString("Startpath","") + "DANFE" + cDescLogo + ".BMP"
		If !File(cLogoD)
			cLogoD	:= GetSrvProfString("Startpath","") + "DANFE" + cEmpAnt + ".BMP"
			If !File(cLogoD)
				lMv_Logod := .F.
			EndIf
		EndIf
	EndIf

	If lMv_Logod
		oPrint:SayBitmap( _nLin, 0151,cLogoD, 090,090 )
	Else
		oPrint:SayBitmap( _nLin, 0151,FisxLogo("1"), 200,200 )
	EndIF


	_nLin := _nLin + 70
	oPrint:Say( _nLin, 1000, "Matriz:", oFont08  )
	oPrint:Say( _nLin, 1100, Alltrim(SM0->M0_ENDCOB) +"- CEP: "+ALLTRIM(SM0->M0_CEPCOB) +" - "+ ALLTRIM(SM0->M0_CIDCOB) +" - "+ALLTRIM(SM0->M0_ESTCOB) +" - Fone: "+ALLTRIM(SM0->M0_TEL), oFont08  )
	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1100, "CNPJ: "+ALLTRIM(SM0->M0_CGC) +" - Insc. Estadual: "+ALLTRIM(SM0->M0_INSC), oFont08  )
	/*
	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1000, "Filial:", oFont08  )
	oPrint:Say( _nLin, 1100, "RUA JOÃO INÁCIO, 1162 - CEP 90.230-181 - PORTO ALEGRE - RS Fone: (51)30178300", oFont08  )
	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1100, "CNPJ: 03.385.913/0005-95    Insc. Estadual: 096/3531158", oFont08  )

	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1000, "Filial:", oFont08  )
	oPrint:Say( _nLin, 1100, "RUA SÃO JOSÉ, 1767 - CEP: 95.020-270 - CAXIAS DO SUL - RS Fone: (54)32272333", oFont08  )
	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1100, "CNPJ: 03.385.913/0002-42    Insc. Estadual: 029/0448913", oFont08  )

	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1000, "Filial:", oFont08  )
	oPrint:Say( _nLin, 1100, "RUA GENERAL NETO, 618 - CEP: 96.015-250 - PELOTAS - RS Fone: (53)30262802", oFont08  )
	_nLin := _nLin + 30
	oPrint:Say( _nLin, 0110, "www.automatech.com.br", oFont10  )
	oPrint:Say( _nLin, 1100, "CNPJ: 03.385.913/0004-04    Insc. Estadual: 093/0410289", oFont08  )

	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1000, "Filial:", oFont08  )
	oPrint:Say( _nLin, 1100, "TI AUTOMAÇÃO E SERVIÇOS LTDA", oFont08  )
	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1100, "RUA FERNANDO AMARO, 1600 - CEP: 80.050-432 - CURITIBA - PR Fone: (41)30246675", oFont08  )
	_nLin := _nLin + 30
	oPrint:Say( _nLin, 1100, "CNPJ: 12.757.071/0001-12    Insc. Estadual: 9053742146", oFont08  )
	*/
	_nLin := _nLin + 50

	oPrint:Line( _nLin, 0100, _nLin, 2330 )

	_nLin := _nLin + 20

	// Pesquisa Nº da Oprtunidade, Proposta Comercial e Data de Emissão para Impressão
	DbSelectArea("AD1")
	DbSetOrder(1)
	DbSeek( xFilial("AD1") + TMPO->ADY_OPORTU )


	cNropor := AD1->AD1_NROPOR
	cRevisa := AD1->AD1_REVISA
	cVend   := AD1->AD1_VEND
	oPrint:Say( _nLin, 0110, "Nº Oportunidade: " + cNropor + "/" + cRevisa, oFont12b)

	DbSelectArea("ADY")
	DbSetOrder(1)
	DbSeek( xFilial("ADY") + TMPO->ADZ_PROPOS )

	cProp1 := ADY_PROPOS
	oPrint:Say( _nLin, 0750, "Nº Proposta: " + cProp1, oFont12b)
	oPrint:Say( _nLin, 1800, "Emissão: "     + DtoC( StoD( TMPO->ADY_DATA ) ), oFont12b)
	_nLin := _nLin + 70
	//oPrint:Say( _nLin, 1800, "Validade: "   , oFont12b)

	_nLin := _nLin + 70
	oPrint:Line ( _nLin, 0100, _nLin, 2330 )
	_nLin := _nLin + 50

	// Pesquisa dados complementares para impressão
	If( Select( "T_DETALHES" ) != 0 )
		T_DETALHES->( DbCloseArea() )
	EndIf

	cSql := ""
	cSql := "SELECT ADY_FILIAL, "
	cSql += "       ADY_PROPOS, "
	cSql += "  FROM " + RetSqlName("ADY")
	cSql += " WHERE ADY_PROPOS = '" + Alltrim(cProp1) + "'"
	cSql += "   AND ADY_FILIAL = '" + Alltrim(cEnt)   + "'"

	cStrSql := ChangeQuery( cStrSql )
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cStrSql),"T_DETALHES",.T.,.T.)

	oPrint:Say( _nLin, 0110, "Cliente:" , oFont10)
	oPrint:Say( _nLin, 0400, _cEntidade[ 1, 1 ] +" ["+ _cEntidade[ 1, 2 ] +"]", oFont10b )

	oPrint:Say( _nLin, 1500, "Telefone:", oFont10)
	oPrint:Say( _nLin, 1730, _cEntidade[ 1, 8 ], oFont10b)

	_nLin := _nLin + 50

	oPrint:Say( _nLin, 0110, "Endereço:", oFont10)
	oPrint:Say( _nLin, 0400, Alltrim(_cEntidade[ 1, 3 ]), oFont10b)

	oPrint:Say( _nLin, 1500, "Cidade:"  , oFont10)
	oPrint:Say( _nLin, 1730, Alltrim(_cEntidade[ 1, 6 ]) + " - " + AllTrim(_cEntidade[ 1, 5 ]), oFont10b)

	_nLin := _nLin + 50

	oPrint:Say( _nLin, 0110, "Bairro:"  , oFont10)
	oPrint:Say( _nLin, 0400, Alltrim(_cEntidade[ 1, 4 ]), oFont10b)

	oPrint:Say( _nLin, 1500, "Estado:"  , oFont10)
	oPrint:Say( _nLin, 1730, Alltrim(_cEntidade[ 1, 7 ]), oFont10b)

	_nLin := _nLin + 50

	oPrint:Say( _nLin, 0110, "E-mail:"  , oFont10)
	oPrint:Say( _nLin, 0400, Alltrim(_cEntidade[ 1, 9 ]), oFont10b)

	_nLin := _nLin + 50

	oPrint:Say( _nLin, 0110, "CNPJ/CPF:", oFont10)

	If Len(AllTrim(_cEntidade[ 1, 10 ])) == 14
		oPrint:Say( _nLin, 0400, Substr(_cEntidade[ 1, 10 ],01,02) + "." + Substr(_cEntidade[ 1, 10 ],03,03) + "." + Substr(_cEntidade[ 1, 10 ],06,03) + "/" + Substr(_cEntidade[ 1, 10 ],09,04) + "-" + Substr(_cEntidade[ 1, 10 ],13,02), oFont10b)
	Else
		oPrint:Say( _nLin, 0400, Substr(_cEntidade[ 1, 10 ],01,03) + "." + Substr(_cEntidade[ 1, 10 ],04,03) + "." + Substr(_cEntidade[ 1, 10 ],07,03) + "-" + Substr(_cEntidade[ 1, 10 ],10,02), oFont10b)
	Endif

	_nLin := _nLin + 50

	oPrint:Say( _nLin, 0110, "I.E.:"    , oFont10)
	oPrint:Say( _nLin, 0400, AllTrim( _cEntidade[ 1, 11 ] ), oFont10b)

	_nLin := _nLin + 50
	oPrint:Line ( _nLin, 0100, _nLin, 2330 )
	_nLin := _nLin + 50

	oPrint:Say( _nLin - 20, 0110, "Conforme combinado, apresentamos abaixo a proposta para fornecimento de equipamentos e serviços:"    , oFont10b)

	_nLin := _nLin + 50
	oPrint:Line( _nLin, 0100, _nLin, 2330 )
	_nLin := _nLin + 30

	cNomeTranspo := ""

	oPrint:Say( _nLin,0110, "Vendedor:"       , oFont10)
	oPrint:Say (_nLin,0400, Upper( Posicione( "SA3", 1, xFilial("SA3") + cVend, "A3_NOME" ) ),oFont10b)
	_nLin := _nLin + 50

	oPrint:Say( _nLin, 0110, "Condição Pgtº:"  , oFont10)
	oPrint:Say (_nLin,0400, AllTrim( Posicione( "SE4", 1, xFilial("SE4") + _cCondPag, "E4_DESCRI" )),oFont10b)
	_nLin := _nLin + 50


	oPrint:Line( _nLin, 0100, _nLin, 2330 )
	_nLin := _nLin + 50
	oPrint:Say(  _nLin - 20, 1000, "P R O D U T O S"  , oFont12b)

	If( Select( "T_DETALHES" ) != 0 )
		T_DETALHES->( DbCloseArea() )
	EndIf

	_nLin := _nLin + 50
	oPrint:Line ( _nLin, 0100, _nLin, 2330 )

	nPosicao := _nLin

	_nLin := _nLin + 30

	// Cabeçalho dos Produtos
	//	oPrint:Say ( _nLin - 20, 0120, "ITEM"      , oFont08 )
	//	oPrint:Say ( _nLin - 20, 0235, "PRODUTO"   , oFont08 )

	oPrint:Say ( _nLin - 20, 0120, "PRODUTO"   , oFont08 )
	oPrint:Say ( _nLin - 20, 0650, "DESCRICAO" , oFont08 )
	oPrint:Say ( _nLin - 20, 1205, "MOEDA"     , oFont08 )
	oPrint:Say ( _nLin - 20, 1355, "QTD"       , oFont08 )
	oPrint:Say ( _nLin - 20, 1470, "UN"        , oFont08 )
	oPrint:Say ( _nLin - 20, 1530, "UNITÁRIO"  , oFont08 )
	oPrint:Say ( _nLin - 20, 1685, "MARCA"     , oFont08 )
	//oPrint:Say ( _nLin - 20, 1850, "DIF.ICMS"     , oFont08 )
	oPrint:Say ( _nLin - 20, 1990, "VLR. TOTAL"   , oFont08 ) && 2025
	//oPrint:Say ( _nLin - 20, 2153, "Garantia-Dias", oFont08 ) && 2200

	_nLin := _nLin + 30
	oPrint:Line ( _nLin, 0100, _nLin, 2330 )
	_nLin := _nLin + 50

	Return

	// Retorna um array com as linhas de texto do campo memo
Static Function MemoObs( cTexto, nTam )

	Local aObserv := {}
	Local nPos := 1
	Local nLinhas := nResto := 0

	nLinhas := MlCount( cTexto, nTam )

	For nX := 1 To nLinhas
		aAdd( aObserv, MemoLine( cTexto, nTam, nX ) )
	Next

	Return( aObserv )

	// Imprime uma régua horizontal numerada de 100 em 100 e uma régua vertical numerada de 50 em 50
Static Function PrtRegua()

	For xxx = 100 to 2400 step 100
		oPrint:Line( 0010, xxx, 0030, xxx )
		oPrint:Say( 0010, xxx + 10, AllTrim( Str(xxx) ), oFont08 )
		If xxx > 2400
			Exit
		EndIf
	Next

	For xxx = 50 to 3600 step 50
		oPrint:Line( xxx, 0020, xxx, 0040 )
		oPrint:Say( xxx - 20, 0050, AllTrim( Str( xxx ) ), oFont08 )
		If xxx > 3600
			Exit
		EndIf
	Next

	Return

	// Função que mostra o total da proposta comercial quando existir diferencial de alíquota
	/* // Jean Rehermann | Solutio IT | Desabilitei esta função pois será substituída pela AUTOM208
Static Function XDIFE_ICMS(_mv_par01, _mv_par02, _mv_par03, _mv_par04, _mv_par05, _mv_par06)

	Local aRetDif := {}

	aRetDif := U_MaVerImpos( 2, .F. )

	xRetiR := aRetDif[08]
	xRetiD := aRetDif[09]

	Return(.T.)
	*/