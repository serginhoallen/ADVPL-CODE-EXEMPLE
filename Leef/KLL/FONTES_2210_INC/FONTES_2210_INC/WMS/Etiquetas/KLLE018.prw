#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"


/*/{Protheus.doc} KLLE018
//Rotina para geracao e impressao de etiquetas WMSAKLL - etiqueta req produto
@author Celso Rene
@since 18/07/2019
@version 1.0
@type function
/*/
User Function KLLE018(_lAuto, _aEtiqs )

Private cPerg       := "KLLE018"+SPACE(3)
Private _aEtiq		:= {}
Private _aArea		:= GetArea()
Default _lAuto      := .F. 
Default _aEtiqs     := {}

_aEtiq				:= _aEtiqs

    If (_lAuto == .F.)

        if !Pergunte(cPerg,.T.)
	    	Return()
        Endif

    	_cQrySDB := " SELECT DISTINCT SDB.*, SD4.D4_OP " + chr(13)
    	_cQrySDB += " FROM " + RetSqlName("SD4") + " SD4 " + chr(13)
    	_cQrySDB += " INNER JOIN " + RetSqlName("SDB") + " SDB ON SDB.D_E_L_E_T_ <> '*' AND SDB.DB_TM = '501' AND SDB.DB_ESTORNO <> 'S' AND SDB.DB_ORIGEM = 'SD4' AND SDB.DB_IDDCF = SD4.D4_IDDCF " + chr(13)
    	_cQrySDB += " WHERE SD4.D_E_L_E_T_ <> '*' AND SD4.D4_OP = '" + mv_par01 + "' AND SD4.D4_COD = SDB.DB_PRODUTO "
		TcQuery _cQrySDB New Alias "TSDB"
        If (!TSDB->( Eof()) )
            Do While !TSDB->( Eof() )
		
            aAdd ( _aEtiq , { TSDB->D4_OP , TSDB->DB_PRODUTO , TSDB->DB_QUANT , TSDB->DB_LOTECTL , TSDB->DB_LOCAL , TSDB->DB_ENDDES , TSDB->DB_IDDCF , mv_par02 , Alltrim(TSDB->DB_DOC) } ) 

			TSDB->(dbSkip())
            EndDo

        	dbcloseArea("TSDB")

            If (Len(_aEtiq) > 0)
				ProcesImp()
            EndIf


        else
       		MsgInfo("Conforme parâmetros informados não foi encontrado nenhum registro!")
        endIf

    Else

		ProcesImp()

    Endif

    RestArea(_aArea)

Return()


/*/{Protheus.doc} ProcesImp
//Processamento de impressao de etiquetas - preparando objetos para impressao
//de etiquetas modelo grafico
@author Celso Rene
@since 12/07/2019
@version 1.0
@type function
/*/
Static Function ProcesImp()

	Private cFilePrint		:= "etiqueta_volume_"+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private cSession		:= GetPrinterSession()
	Private aDevice			:= {}
	Private lOk				:= .F.
	Private lExec			:= .F.

	Private oPrint	  		:= Nil
	Private oSetup  		:= Nil
	Private oFont10N		:= TFont():New('Arial',,10,.T.,.T.)
	Private oFont12N		:= TFont():New('Arial',,12,.T.,.T.)
	Private oFont14N		:= TFont():New('Arial',,14,.T.,.T.)
	Private oFont15N		:= TFont():New('Arial',,15,.T.,.T.)
	Private oFont16N		:= TFont():New('Arial',,16,.T.,.T.)
	Private oFont17N		:= TFont():New('Arial',,17,.T.,.T.)
	Private oFont18N		:= TFont():New('Arial',,18,.T.,.T.)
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

	nLocal       	:= 2
	nOrientation	:= If( GetProfString( cSession,"ORIENTATION"	,"PORTRAIT"	,.T. ) == "PORTRAIT"	,1,2 )
	cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )
	nPrintType		:= aScan( aDevice,{|x| x == cDevice } )

	nFlags := PD_ISTOTVSPRINTER + PD_DISABLEPAPERSIZE + PD_DISABLEPREVIEW + PD_DISABLEMARGIN
	oSetup := FWPrintSetup():New( nFlags , cFilePrint )

	oSetup:SetPropert(PD_PRINTTYPE   , IMP_SPOOL)
	oSetup:SetPropert(PD_ORIENTATION , nOrientation)
	oSetup:SetPropert(PD_DESTINATION , nLocal)
	oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
	oSetup:SetPropert(PD_PAPERSIZE   , 6)

	lAdjustToLegacy := .F.
	lDisableSetup   := .T.
	lViewPDF        := .T.
	lPdfAsPng       := .T.

	oPrint := FWMSPrinter():New( cFilePrint ,IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

    If oSetup:Activate() == PD_OK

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
			fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
			oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]

        ElseIf oSetup:GetProperty(PD_PRINTTYPE) = IMP_PDF

			oPrint:nDevice := IMP_PDF
			oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]

        EndIf

		Processa( {|| lExec := xEtiqSDB() }, "Imprimindo etiquetas" ,"Aguarde...." )

        If lExec
			oPrint:Preview() // Abre preview
        EndIf

    EndIf

	FreeObj( oPrint )
	FreeObj( oSetup )
	oPrint   := Nil
	oSetup   := Nil


Return()	


/*/{Protheus.doc} xEtiqSDB
//Rotina para geracao e impressao de etiquetas WMSAKLL
@author Celso Rene
@since 18/07/2019
@version 1.0
@type function
/*/
Static Function xEtiqSDB()

Local _cFonte   := "Courier" //Fonte padr?o das etiquetas
Local _cDesc    := ""
Local _lRet     := .F.
Local _y
Local _x

    For _x := 1 to Len(_aEtiq)


        For _y:= 1 to _aEtiq[_x][8] //quantidade de impressao por etiqueta
	
		
			_cDesc := Alltrim(POSICIONE("SB1",1,xFilial("SB1") + _aEtiq[_x][2] ,"B1_DESC"))

			//INICIO DA IMPRESSAO = PAGINAS
			oPrint:StartPage()

			_cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

			nLin := 01 
			nCol := 04

			//IMPRESSAO DO LOGO KLL
			nLL1 := 80
			nAL1 := nLL1 * 0.2427 //ALTURA DA IMAGEM EM PROPOCAO
		
			oPrint:SayBitmap(nLin - 2,nCol-2,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

			//OP
			oPrint:Say( 015,085 , _aEtiq[_x][1] ,oFont22N)
			nLin += 28

			//DESCRICAO PRODUTO 1
			oPrint:Say(nLin ,nCol ,SubStr(AllTrim(_cDesc),1,30),oFont12N)
			nLin += 10
		
			//DESCRICAO PRODUTO 2
			oPrint:Say(nLin,nCol ,SubStr(AllTrim(_cDesc),31,30),oFont12N)
			nLin += 16

			//PRODUTO
			oPrint:Say(nLin , nCol ,"PRODUTO: " + _aEtiq[_x][2] ,oFont15N)
			nLin += 32

			nLinBar := 4.85
			nColBar := 1.00
			oPrint:FwMsBar("CODE128", nLinBar  , nColBar  , Alltrim(_aEtiq[_x][2])    ,oPrint,.F.,,, ,0.45, , , , .F. )

			//QUANTIDADE
			oPrint:Say(nLin,nCol,"QTD: " + Alltrim(cValtoChar(_aEtiq[_x][3])),oFont12N)

			//ARMAZEM + ENDERECO
			oPrint:Say(nLin,nCol + 50 ," - END: " + _aEtiq[_x][5] + "/" + Alltrim(_aEtiq[_x][6])  ,oFont12N)
			nLin += 16
	
			//LOTE
			oPrint:Say(nLin,nCol,"LOTE: " +_aEtiq[_x][4] + " - " + _aEtiq[_x][9]   ,oFont15N)
			oPrint:FwMsBar("CODE128", nLinBar + 4.00  , nColBar  , _aEtiq[_x][4]    ,oPrint,.F.,,, ,0.45, , , , .F. )

	
    		_lRet   := .T.

			//FIM DA IMPRESSAO = PAGINA
			oPrint:EndPage()	
		
        Next _y

    Next _x

Return(_lRet)