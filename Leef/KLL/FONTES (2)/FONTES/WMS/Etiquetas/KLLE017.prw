#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"
#INCLUDE "APVT100.CH"

#Define ENTER  Chr(10) + Chr (13) // SALTO DE LINHA (CARRIAGE RETURN + LINE FEED)

/*/{Protheus.doc} KLLE017
//Rotina para geracao e impressao de etiquetas de expedicao
@author Celso Rene
@since 15/07/2019
@version 1.0
@type function
/*/
User Function KLLE017()

Local   _cQuery     := ""
Private cPerg       := "KLLE017"+SPACE(3)

If !Pergunte(cPerg,.T.)
	Return()
EndIf

if (SELECT("TMP") <> 0)
	TMP->(dbCloseArea())
endif

_cQuery  := " SELECT SF2.F2_EMISSAO, SF2.F2_HORA, SF2.F2_PBRUTO, SF2.F2_TRANSP , SF2.F2_DOC, SF2.F2_SERIE , SF2.F2_CLIENTE, SF2.F2_LOJA ,SC5.C5_NUM AS D2_PEDIDO, SC5.C5_TIPO, DCV.DCV_CODPRO AS D2_COD" + ENTER
_cQuery  += " , DCU.*, DCV.*  " + ENTER
_cQuery  += " FROM " + RetSqlName("SF2") + " SF2 " + ENTER
if (AllTrim( TCGetDB() ) == "ORACLE")
 	_cQuery  += " INNER JOIN " + RetSqlName("SC5") + " SC5 ON SC5.C5_NUM = (SELECT SD2.D2_PEDIDO FROM SD2010 SD2 WHERE SD2.D_E_L_E_T_ <> '*' AND SD2.D2_DOC = SF2.F2_DOC AND SD2.D2_SERIE = SF2.F2_SERIE AND ROWNUM = 1  ) " + ENTER
else
	_cQuery  += " INNER JOIN " + RetSqlName("SC5") + " SC5 ON SC5.C5_NUM = (SELECT TOP 1 SD2.D2_PEDIDO FROM SD2010 SD2 WHERE SD2.D_E_L_E_T_ <> '*' AND SD2.D2_DOC = SF2.F2_DOC AND SD2.D2_SERIE = SF2.F2_SERIE  ) " + ENTER
endif
_cQuery  += " INNER JOIN " + RetSqlName("DCV") + " DCV ON DCV.DCV_PEDIDO = SC5.C5_NUM AND DCV.DCV_CODVOL BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND DCV.DCV_FILIAL = '" + xFilial("DCV") + "' " + ENTER
_cQuery  += " INNER JOIN " + RetSqlName("DCU") + " DCU ON DCU.DCU_PEDIDO = SC5.C5_NUM AND DCU.DCU_CODVOL = DCV.DCV_CODVOL AND DCU.DCU_FILIAL = '" + xFilial("DCU") +"' AND DCU.DCU_STCONF = '2' " + ENTER
_cQuery  += " INNER JOIN " + RetSqlName("D00") + " D00 ON D00.D00_PEDIDO = SC5.C5_NUM AND D00.D00_CODVOL = DCU.DCU_CODVOL  AND D00.D00_FILIAL = '" + xFilial("D00") +"' AND D00.D00_DATEMB  = ' ' "
_cQuery  += " WHERE SF2.D_E_L_E_T_<> '*' AND SC5.D_E_L_E_T_ <> '*' AND DCV.D_E_L_E_T_<>'*'  AND DCU.D_E_L_E_T_<>'*' AND D00.D_E_L_E_T_ <> '*' " + ENTER
_cQuery  += "   AND SF2.F2_DOC= '" + mv_par01 + "' AND SF2.F2_SERIE = '" + mv_par02 +"' AND SF2.F2_FILIAL = '" + xFilial("SF2")+ "' " + ENTER
_cQuery  += " ORDER BY DCV.DCV_CODVOL, DCV.DCV_CODMNT, DCV.DCV_ITEM "

TcQuery _cQuery New Alias "TMP"

DbSelectArea("TMP")
TMP->(DbGoTop())

    If !TMP->( EOF() )
		//processo de impressao
		ProcesImp()
    Else
		MsgInfo("Conforme parâmetros informados não foi encontrado nenhum registro!")
    EndIf

TMP->(dbCloseArea())

Return()



/*/{Protheus.doc} ProcesImp
//Processamento de impressao de etiquetas - preparando objetos para impressao
//de etiquetas modelo grafico
@author Celso Rene
@since 15/07/2019
@version 1.0
@type function
/*/
Static Function ProcesImp()

	Private cFilePrint		:= "etiqueta_volumedoc"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private cSession		:= GetPrinterSession()
	Private aDevice			:= {}
	Private lOk				:= .F.
	Private lExec			:= .F.

	Private oPrint	  		:= Nil
	Private oSetup  		:= Nil
	Private oFont10N		:= TFont():New('Arial',,10,.T.,.T.)
	Private oFont10			:= TFont():New('Arial',,10,.T.,.F.)
	Private oFont14N		:= TFont():New('Arial',,14,.T.,.T.)
	Private oFont14			:= TFont():New('Arial',,14,.T.,.F.)
	Private oFont16N		:= TFont():New('Arial',,16,.T.,.T.)
	Private oFont20N		:= TFont():New('Arial',,20,.T.,.T.)
	Private oFont22N		:= TFont():New('Arial',,22,.T.,.T.)
	Private oFont25N		:= TFont():New('Arial',,25,.T.,.T.)
	Private oFont30N		:= TFont():New('Arial',,30,.T.,.T.)

	Private nLin    		:= 0
	Private nLinBar 		:= 0
	Private nCol 			:= 0
	Private nColBar 		:= 0

	Private lRefresh 		:= .T.

	aAdd(aDevice,"DISCO") // 1
	aAdd(aDevice,"SPOOL") // 2
	aAdd(aDevice,"EMAIL") // 3
	aAdd(aDevice,"EXCEL") // 4
	aAdd(aDevice,"HTML" ) // 5
	aAdd(aDevice,"PDF"  ) // 6

	nLocal       	:= 2 //If( GetProfString( cSession,"LOCAL"			,"SERVER"		,.T. ) == "SERVER"	,1,2 )
	nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
	cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
	nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )

	oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})

	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.

	oPrint := FWMSPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

    If oSetup:Activate() == PD_OK // PD_OK =1

		// ----------------------------------------------
		// Salva os Parametros no Profile
		// ----------------------------------------------
		WriteProfString( cSession, "LOCAL"      , If(oSetup:GetProperty(PD_DESTINATION) == 1 ,"SERVER"    ,"CLIENT"    ), .T. )
		WriteProfString( cSession, "PRINTTYPE"  , If(oSetup:GetProperty(PD_PRINTTYPE)   == 1 ,"SPOOL"     ,"PDF"       ), .T. )
		WriteProfString( cSession, "ORIENTATION", If(oSetup:GetProperty(PD_ORIENTATION) == 1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )

		// ----------------------------------------------
		// Define saida de impress?o
		// ----------------------------------------------
		oPrint:SetPortrait()
		oPrint:SetMargin( 0,0,0,0 ) //nEsquerda, nSuperior, nDireita, nInferior

        If	oSetup:GetProperty(PD_PRINTTYPE) = IMP_SPOOL

			oPrint:nDevice := IMP_SPOOL
			// ----------------------------------------------
			// Salva impressora selecionada
			// ----------------------------------------------
			fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
			oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE] //"ZDesigner GT800 (EPL)"

        ElseIf oSetup:GetProperty(PD_PRINTTYPE) = IMP_PDF

			//oSetup:SetPropert(PD_PAPERSIZE   , 6)
			oPrint:nDevice := IMP_PDF
			// ----------------------------------------------
			// Define para salvar o PDF
			// ----------------------------------------------
			oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]

        EndIf

		Processa( {|| lExec := xImpEtiq() }, "Imprimindo etiquetas" ,"Aguarde...." )

        If lExec
			oPrint:Preview() // Abre preview
        EndIf

    EndIf

	FreeObj( oPrint )
	FreeObj( oSetup )
	oPrint   := Nil
	oSetup   := Nil

Return()


/*/{Protheus.doc} xImpEtiq
//Impressao de etiquetas - cabec. volumes expedicao
@author Celso Rene
@since 15/07/2019
@version 1.0
@type function
/*/
Static Function xImpEtiq()

	Local   cNomRed  := ""
	Local   cEndere  := ""
	Local   cMunici  := ""
	Local   cEstado  := ""
	Local 	_lRet    := .F.
	Local   _cVolant := ""
	Local   _lCabec  := .F.

	Private _aItens  := {}
	Private _cVol    := "00"
	Private _cVol2   := "00"

	nCol 	+= 4 //35
	nLin 	+= 10
	nLinBar += 0
	nColBar += 0

	nCountVol := 0

	DbSelectArea("TMP")
	TMP->(DBGotop())

	_cVolAnt := ""

	Do While TMP->(!EOF())
		if TMP->DCU_CODVOL <> _cVolAnt
			nCountVol ++
			_cVolAnt := TMP->DCU_CODVOL
		endif
		TMP->(DBSkip())
	EndDo

	//Definição de Variáveis de controle de volumes
	_cVol2 		:= STRZERO(nCountVol,2)
	_cVolAnt 	:= ""

	DbSelectArea("TMP")
	TMP->(DBGotop())

    Do While TMP->(!EOF())

        If (!Empty(_cVolant) .and. _cVolant <> TMP->DCU_CODVOL .and. Len(_aItens) > 0 )
			_lCabec := .F.
			xItemImp( _aItens )
			_aItens		:= {}
        EndIf

        If (_lCabec == .F.) //impressao cabec

			oPrint:StartPage()

			_cVol := Soma1(_cVol)

			nLin := 002
			nCol := 002

            nLL1 := 188
			nAL1 := nLL1 * 0.2427 //ALTURA DA IMAGEM EM PROPORCAO
			oPrint:SayBitmap(nLin,nCol,"\logos\logo_kll2.bmp",nLL1,nAL1) //logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

			oPrint:box( 11  , 190 , 42  , 277 , "-5")
			oPrint:box( 42  , 190 , 72  , 277 , "-5")
			oPrint:box( 72  , 190 , 104 , 277 , "-5")
			oPrint:box( 104 , 190 , 147 , 277 , "-5")

			oPrint:box( 42 , 0.07 , 147 , 190 , "-5")

            oPrint:Say( nLin + 20			, nCol + 190				, "NF"	    	  						, oFont16N)
            oPrint:Say( nLin + 32			, nCol + 195				, TMP->F2_DOC    		  				, oFont14N)

            oPrint:Say( nLin + 50			, nCol + 190				, "PEDIDO"		  						, oFont16N)
            oPrint:Say( nLin + 62		    , nCol + 195				, TMP->D2_PEDIDO       	  				, oFont14N)

            oPrint:Say( nLin + 80			, nCol + 190				, "ITEM VOL."		  					, oFont16N)
            oPrint:Say( nLin + 92		    , nCol + 195				, _cVol + " / " + _cVol2			    , oFont14N) //TMP->DCU_CODVOL + "-" +

            oPrint:Say( nLin + 112			, nCol + 210				, DtoC(StoD(TMP->F2_EMISSAO))	  		, oFont14N)
            oPrint:Say( nLin + 124		    , nCol + 210				, TMP->F2_HORA        	  	    		, oFont14N)

			oPrint:Say( nLin + 50			, nCol - 2					, "TRANSPORTADORA: " + TMP->F2_TRANSP	, oFont14)
            _cTransp := Left(Posicione("SA4",1,xFilial("SA4") + TMP->F2_TRANSP  , "A4_NOME"),25)
			oPrint:Say( nLin + 62		    , nCol - 2					, _cTransp				  				, oFont14)

			If !( TMP->C5_TIPO $ "DB" )
				dbSelectArea("SA1")
				dbSetOrder(1)
				dbSeek( xFilial("SA1") + TMP->F2_CLIENTE + TMP->F2_LOJA )
				cNomRed := SA1->A1_NREDUZ
				cEndere := SA1->A1_END
				cMunici := SA1->A1_MUN
				cEstado := SA1->A1_EST
			Else
				dbSelectArea("SA2")
				dbSetOrder(1)
				dbSeek( xFilial("SA2") + TMP->F2_CLIENTE + TMP->F2_LOJA )
				cNomRed := SA2->A2_NREDUZ
				cEndere := SA2->A2_END
				cMunici := SA2->A2_MUN
				cEstado := SA2->A2_EST
			EndIf

			oPrint:Say( nLin + 77		    , nCol - 2					, Iif( !TMP->C5_TIPO $ "DB", "CLIENTE", "FORNECEDOR" )			  					, oFont14)
			oPrint:Say( nLin + 95		    , nCol - 2					, Left(cNomRed,18)				, oFont22N)

			oPrint:Say( nLin + 108			, nCol - 2					, "END: "  + SubStr(cEndere,1,27)	, oFont14)
			oPrint:Say( nLin + 119			, nCol - 2					, + SubStr(cEndere,28,32)	, oFont14)
            oPrint:Say( nLin + 133		    , nCol - 2					, Alltrim(cMunici) + " / " + Alltrim(cEstado)	, oFont14)

			nLin := nLin + 133 + 15
			nCol := 080

			// Imprime o codigo de barras
			nWidth		:= 3 //Numero da Largura da barra. Default 0.025
			nHeigth		:= 25 //Numero da Altura  da barra. Default 1.5
			nTotalWidth := 125

	  		//oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth])
			oPrint:Code128( nLin ,nCol , TMP->DCU_CODVOL  , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

			nLin := nLin + 40
			nCol := 070

			oPrint:Say( nLin, nCol , "I.D. VOLUME: " + TMP->DCU_CODVOL, oFont16N)

			oPrint:EndPage()

			_lRet 	:= .T.
			_lCabec := .T.

        EndIf

		//guardando itens para impressao
		aAdd( _aItens ,{ TMP->DCU_CODVOL , TMP->DCV_CODMNT , TMP->D2_PEDIDO , TMP->F2_DOC ,  TMP->DCV_CODPRO , TMP->DCV_QUANT , _cVol } )

		_cVolant := TMP->DCU_CODVOL

		TMP->(DBSkip())

    EndDo

    If (Len(_aItens) > 0 )
		xItemImp( _aItens )
		_aItens := {}
    EndIf

Return( _lRet )


/*/{Protheus.doc} xItemImp
//Impressao de etiquetas - itens do volume expedicao
@author Celso Rene
@since 15/07/2019
@version 1.0
@type function
/*/
Static Function xItemImp()

Local nLin2 	:= 12
Local nCol2  	:= 10
Local _lCabProd := .F.
Local _nCont	:= 0
Local _nTCont	:= 0
Local _nPag		:= 0
Local _cDescP	:= ""
Local _x


    For _x:= 1 to Len(_aItens)

        If (_lCabProd == .F. .or. _nCont == 15 )

            If (_nCont == 15 )
				oPrint:EndPage()
            EndIf

			nLin2 	:= 6
			_nCont 	:= 0

			oPrint:StartPage()
			oPrint:Say( nLin2 + 2			, nCol2 + 2				, "VOL.:    " + _aItens[_x][1] + " " + _aItens[_x][7]  		, oFont14N)
     	    _nPag := If (_nTCont == 0,1,Ceiling((_nTCont/15)+1 ) )
			oPrint:Say( nLin2 + 3			, nCol2 + 125			, "DOC.: " + _aItens[_x][4]  + "     PG: "+ STRZERO(_nPag, 3, 0)  , oFont14N) //cValtoChar(_nPag)

	 		oPrint:Say( nLin2 + 17			, nCol2 - 5				,  "PRODUTO"     								, oFont10N)
	 		oPrint:Say( nLin2 + 17			, nCol2 + 60			,  "DESCRICAO PRODUTO"     						, oFont10N)
	 		oPrint:Say( nLin2 + 17			, nCol2 + 238			,  "QTD"			     						, oFont10N)

			nLin2 	:= 25

        EndIf

		_lCabProd := .T.

		nLin2 += 10
		oPrint:Say( nLin2 + 0			, nCol2 - 5				,  Alltrim(_aItens[_x][5])   					, oFont10)
		_cDescP := Posicione("SB1",1,xFilial("SB1") + Alltrim(_aItens[_x][5]), "B1_DESC" )
		oPrint:Say( nLin2 + 0			, nCol2 + 60			,  Left(_cDescP,37)     						, oFont10)
		oPrint:Say( nLin2 + 0			, nCol2 + 240			,  transform(_aItens[_x][6],"@E 99,999.99")		, oFont10,,,,0)

		_nCont 	+= 1
		_nTCont += 1

    Next _x

oPrint:EndPage()

Return( .T. )
