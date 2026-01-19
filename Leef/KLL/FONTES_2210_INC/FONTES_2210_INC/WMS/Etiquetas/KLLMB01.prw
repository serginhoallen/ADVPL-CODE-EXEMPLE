/*/{Protheus.doc} KLLE014A
Impressao de etiqueta producao  - 40/30
ORIGEM: KLLE014 - FWMSPrinter
@type function
@author Rafael Scheibler
@since 09/06/2020
@version P12.1.25
@return null
/*/

User Function KLLE019(_cOp , _cProd , _cProdCli , _cOperac , _nQtd,  _cLogo ,  _nQtdImp)

	Local _x
    Local _i
    Local _nCount

	Private cFilePrint		:= "etiq_op_"+alltrim(_cOp)+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private aDevice			:= {}

	Private oPrinter	  	:= Nil
	Private oSetup  		:= Nil

	Private lAdjustToLegacy := .F.
	Private lDisableSetup  	:= .T.

	Private cSession		:= GetPrinterSession()
	Private cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )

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

	oPrinter := FWMSPrinter():New( cFilePrint , IMP_SPOOL , lAdjustToLegacy , cPathInServer , lDisableSetup , , oSetup , , , lPdfAsPng , , lViewPDF )

	fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
	oPrinter:cPrinter := oSetup:aOptions[PD_VALUETYPE]

    oPrinter:SetLandscape()
						
	_cFonte := "Courier" //Fonte padrão das etiquetas

	//Fontes etiqueta de fracionamento
    oFont05N := TFont():New(_cFonte,09,05,,.T.,,,,,.F.,   ,.F.)
    oFont07N := TFont():New(_cFonte,09,07,,.T.,,,,,.F.,   ,.F.)
    oFont10N := TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
    oFont15N := TFont():New(_cFonte,18,15,,.T.,,,,,.F.,   ,.F.)

    //IMPRESSÃO ETIQUETA
    _cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

	//Tratamento para Quant. Etiquetas
    if _nQtdImp == 0
        Alert("Quantidade inválida...")
        RETURN
    endif

    _nCount := 0

    _nQtdImp := _nQtdImp / 3
    _nQtdImp := Ceiling(_nQtdImp)

	For _x:=1 to _nQtdImp

		oPrinter:StartPage()

            nLin := 006 
			nCol := 005

            For _i:=1 to 3

                _nCount ++

                do case

                    case ("agrale" $ _cLogo)

                        //Impressão Logo AGRALE
                        nLL1 := 075
                        nAL1 := nLL1 * 0.1918
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("mercedes" $ _cLogo)

                        //Impressão Logo MERCEDES
                        nLL1 := 080
                        nAL1 := nLL1 * 0.2190
                        nCol2 := 010
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("iveco" $ _cLogo)

                        //Impressão Logo IVECO
                        nLL1 := 070
                        nAL1 := nLL1 * 0.2633
                        nCol2 := 015
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("librelato" $ _cLogo)

                        //Impressão Logo LIBRELATO
                        nLL1 := 075
                        nAL1 := nLL1 * 0.2208
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU
                    
                    case ("scania" $ _cLogo)

                        //Impressão Logo SCANIA
                        nLL1 := 075
                        nAL1 := nLL1 * 0.2933
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("man" $ _cLogo)

                        //Impressão Logo MAN
                        nLL1 := 075
                        nAL1 := nLL1 * 0.3133
                        nCol2 := 016
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    case ("vw" $ _cLogo)

                        //Impressão Logo MAN
                        nLL1 := 020
                        nAL1 := nLL1 //* 0.3133
                        nCol2 := 042
                        oPrinter:SayBitmap(nLin,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU
                        oPrinter:Say(nLin + 28,nCol2,"2KP",oFont10N) //codigo 2KP para VW
                    otherwise

                        //Impressão Logo KLL
                        nLL1 := 070
                        nAL1 := nLL1 * 0.2427
                        nCol2 := 020
                        oPrinter:SayBitmap(nLin,nCol2,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                end case

                nLin := nLin + 38 //salto para informacoes

                if !EMPTY(_cProdCli)
                    oPrinter:Say(nLin,nCol,_cProdCli,oFont10N)
                endif

                nLin := nLin + 14

                oPrinter:Say(nLin,nCol,_cProd ,oFont15N)
                nLin := nLin + 12

                oPrinter:Say(nLin,nCol,"LOTE " + Substr(_cOp,2,10) ,oFont10N)
                nLin := nLin + 8

                oPrinter:Say(nLin,nCol2+5,"INDUSTRIA BRASILEIRA" ,oFont05N)

                if _nCount == MV_PAR02
                    Exit
                endif

                nLin := nLin + 19

            Next

		oPrinter:EndPage()
	
	Next _x

    oPrinter:Print() //Imprime a etiqueta

Return()

/*
^MMT
^PW240
^LL320
^LS0
^XA
^FO7,6^^ABN,12,9^FDLGMB^FS
^FO66,2^ABN,18,12^FDA 960 320 59 35^FS
^FO7,87^ABN,12,9^FDLGKLL^FS
^FO65,86^ABN,18,12^FDPN:0865110401^FS
^FO5,118^BY2,2,27^B3N,27,N,N^FD0865110401^FS
^FO4,152^^AAN,16,14^FDLOTE: 7112201001^FS
^FO5,181^BY2,2,27^B3N,27,N,N^FD7112201001^FS
^FO92,224^GFA,193,224,16,:Z64:eJxjYOBhQAUSDPjAzX1plb+fWcjbydjcsLvPx3Bzc9qZZDMLyc0yaTcMbvYx3N2cdiDZLEdys1kCkD8bxP8A5Msbm1XcsAPyb29Os0l+liO5z0zuhsF9aRCfJzntn+S2erYbBrftGyDmHZPcnAwyb2PDzX02Fclyx+QNH9vc33fjYwNex2EBAPbmPkA=:7CB9
^PQ1,0,1,Y
^XZ


^MMT
^PW240
^LL320
^LS0
^XA
^FO7,6^^ABN,12,9^FDLGMB^FS
^FO66,2^AHN,16,14^FDA 960 320 59 35^FS
^FO7,87^ABN,12,9^FDLGKLL^FS
^FO65,86^AHN,12,14^FDPN:0865110401^FS
^FO5,118^BY2,2,27^B3N,27,N,N^FD0865110401^FS
^FO4,152^^AHN,16,14^FDLOTE: 7112201001^FS
^FO5,181^BY2,2,27^B3N,27,N,N^FD7112201001^FS
^FO92,224^GFA,193,224,16,:Z64:eJxjYOBhQAUSDPjAzX1plb+fWcjbydjcsLvPx3Bzc9qZZDMLyc0yaTcMbvYx3N2cdiDZLEdys1kCkD8bxP8A5Msbm1XcsAPyb29Os0l+liO5z0zuhsF9aRCfJzntn+S2erYbBrftGyDmHZPcnAwyb2PDzX02Fclyx+QNH9vc33fjYwNex2EBAPbmPkA=:7CB9
^PQ1,0,1,Y
^XZ


/// Anterior a  25/07
^XA
^MMT
^PW319
^LL300
^LS0
^FO4,152^GFA,353,840,28,:Z64:eJzV0rFOBCEQANBZKejgBzbwG5iY45e2xMTcrj+w33Ml9yes9heuoyDgDK5KzlhYGaeZkEdgZgDgf4QBHnXVdYE5CTAsSn/AFOSCK9C5M551nBfDkw5ktnyYAiezjdW3pNCeNISRjncHSEo5t/kkRjPh0TBJMgEQj0MaxWS2c7MjGV+aDaEwsnv/2rYUtMB28xd2wox2IrvspisA8+udAQWP/sWQrb21jh7g6kMz8c3csN0Y9cCBVpGdf7Ih8OfO3nvYjXk5dOYkfBlfFF5o1Ogm0c1MkEksFI3mIsBmWwDrXHcrNlVvaNZkOnemy5w+38hmHm9MY7mRe/GHP+538QaJ3aAS:C1CE
^FO65,86^ABN,18,12^FDPN:0865110401^FS
^FO92,224^GFA,193,224,16,:Z64:eJxjYOBhQAUSDPjAzX1plb+fWcjbydjcsLvPx3Bzc9qZZDMLyc0yaTcMbvYx3N2cdiDZLEdys1kCkD8bxP8A5Msbm1XcsAPyb29Os0l+liO5z0zuhsF9aRCfJzntn+S2erYbBrftGyDmHZPcnAwyb2PDzX02Fclyx+QNH9vc33fjYwNex2EBAPbmPkA=:7CB9
^FO66,2^GFA,585,1280,32,:Z64:eJzl0jFy2zAQBdDPQYESNzAuoiGulYIhoVHhkkfwVaBRodJXgCZFSkOTIigw3vwFFNtnSCgNh9gHkMDuAv/49Q6YjBkuAY13U4CtWI5W+NbdVUgMBUYQimvqvmCSSJ8EnDZJ2io9btVzgZRQKSkMD++mu5UoD98aZ3d/A+Zgr7nx46+pthDUlxX2Z6abt4jF20uuC9zzuSyzByrqDMZmDHf2lMsBVv3guj/BDL+q73EqHFj64viM6vXYC0PX9OmOc9V/R3Wbvue//tKdW2vqktR93Er31e1yVOe/ds9NHTyzOzG5fpfzWD+pG54v6Hpp3YPscuseTVG/l03TmtrS3ct+6W6Tzfr+Ww2i+//GEvEwTvbTXd1kl+jchadTZq7lHl/348N9HO5evjjchwcM5+aHB6kf7kxe1U1St8dShs9Onw/wmlHm36a6PMH1NTPfNXsmnvXzz1kHsDeWEe5yZ2xl0wVvf/T6X8+i9Te/ysr69tjCn2f/ZM2l0Nk/HLEzrGR+u/uj/6wcuzP/QbtRY41f+OxfI037V9LoX8a4oS/9T9f+Dxj9r7H//PoD04hEbg==:1C32
^FO7,6^GFA,217,280,8,:Z64:eJxdj7ENwjAQRb/toERCioNEkQYpI1CmQh4lI6SgoLxR6Fkio3iElFQJ3D/TcLL89PV9vn/Afz0Nh7vx9hJyRjJ7GBUOqVN6ya2ywlQpW0zeGmend4Ps9IOu6B4riuarEW/TbuWAa9hM1zv9Pu5CfakXZfPwWekSTuofBVE4H4F5eDQfmCfIN4LWAubFgEyencWMm+1X1vvVB5x2HBQ=:12A7
^FO7,87^GFA,201,216,8,:Z64:eJxjYEAFTKtWMa0A0iwCLIwCQJrHjoOJowHEF2AB8TkMFJgUwCodIPwFfW/AfEYGFhAFVK0B4gNVOzgAaQ0mjhMHwPICAaFAAYVmhQlaC4B8RwGQdoYFDxYsYHgA5DIAJYFIWSFh126gfaECjGBbujiUOxrALMFQMMUhwQDms8AczAHhM7BANDDv3gWiAMTlGKw=:C3A8
^FO3,181^GFA,81,1080,40,:Z64:eJw7bPPZmOfzeYMzn88Y25znOW982PjM4fPGQM4ZoAy/DUiG5/MZhsOj6kbVjaobVQdVBwDjPDAp:073C
^FO5,118^BY2,2,27^B3N,27,N,N^FD0865110401^FS

^PQ1,0,1,Y
^XZ
*/
