#include 'protheus.ch'
#Include "Rwmake.ch"
#INCLUDE "tbiconn.ch"
#Include "topconn.ch"
#Include "Totvs.ch"
#Include "RptDef.CH"
#Include "FwPrintSetup.ch"
#INCLUDE "SIGAWIN.CH"

/*/{Protheus.doc} KLLE013A
Impressao de etiqueta producao  - B1_PCPETI == '3' //OUTROS
ORIGEM: KLLE013 - FWMSPrinter
@type function
@author Rafael Scheibler
@since 09/06/2020
@version P12.1.25
@return null
/*/

User Function KLLE013A(_cOp , _cProd , _cProdCli , _lDataM , _nQtd, _cLocal, _cLogo , _lID , _nQtdImp , _lGran, cDestino)

    Local  _x
    Local _cEtiq    := ""
    Local lPedLib   := .f. //Pedido Librelato - Imprimir o Nro do Pedido

	Private cFilePrint		:= "etiq_op_"+alltrim(_cOp)+ DtoS( dDataBase ) + StrTran(Time(),":","")
	Private cPathInServer	:= "\spool\"
	Private aDevice			:= {}

	Private oPrinter	  	:= Nil
	Private oSetup  		:= Nil

	Private lAdjustToLegacy := .F.
	Private lDisableSetup  	:= .T.

	Private cSession		:= GetPrinterSession()
	Private cDevice     	:= GetProfString( cSession,"PRINTTYPE"	,"SPOOL"		,.T. )

    //array para gerar a CB0
    Private _aCB0     := {_cOp,_cProd,_nQtd,_cLocal} 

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
						
	_cFonte := "Courier" //Fonte padrão das etiquetas

	//Fontes etiqueta de fracionamento
    oFont05N := TFont():New(_cFonte,09,05,,.T.,,,,,.F.,   ,.F.)
    oFont07N := TFont():New(_cFonte,09,07,,.T.,,,,,.F.,   ,.F.)
    oFont08N := TFont():New(_cFonte,09,08,,.T.,,,,,.F.,   ,.F.)
    oFont10N := TFont():New(_cFonte,09,10,,.T.,,,,,.F.,   ,.F.)
	

    //IMPRESSÃO ETIQUETA
    _cBMPKLL := "\logos\logo_kllsaf.bmp" //BITMAP EXCLUSIVO KLL

    //Tratamento para Quant. Etiquetas
    if _nQtdImp == 0
        Alert("Quantidade inválida...")
        RETURN
    endif

    for _x:= 1 to _nQtdImp

        oPrinter:StartPage()

            nLin  := 005 
            nLin2 := nLin + 2
            nCol  := 012
            nCol2 := nCol + 100

            do case
                case ("agrale" $ _cLogo)

                    _cEtiq := IIF(_lID,GeraIDE(_lGran,_cOp,_cProd,_nQtd,_cLocal),"")

                    //Impressão Logo KLL
                    nLL1 := 075
                    nAL1 := nLL1 * 0.2427
                    oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    //Impressão Logo AGRALE
                    nLL1 := 075
                    nAL1 := nLL1 * 0.1918
                    oPrinter:SayBitmap(nLin2,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                case ("mercedes" $ _cLogo)

                    _cEtiq := IIF(_lID,GeraIDE(_lGran,_cOp,_cProd,_nQtd,_cLocal),"")

                    //Impressão Logo KLL
                    nLL1 := 075
                    nAL1 := nLL1 * 0.2427
                    oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    //Impressão Logo MERCEDES
                    nLL1 := 075
                    nAL1 := nLL1 * 0.2190
                    oPrinter:SayBitmap(nLin2,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    //Faz impressao do QRCode -- se controla via tipo etiqueta cliente
                    if _lDataM

                        cQRCode := xQRCode(_cOp,_cProdCli,_cEtiq)
                        cETNum  := "E" + SubStr(cQRCode, 37, 3)
                        cQRCode := SubStr(cQRCode, 1, 36)
                        
                        oPrinter:Say(034,nCol2 + 050,alltrim(cETNum),oFont05N)

                        if !empty(cQRCode)
                            n1 := 150
                            n2 := 108
                            n3 := 036
                            oPrinter:DataMatrix(n1,n2,cQRCode,n3)
                        else
                            MsgAlert("Quantidade de impressões excedida! Verifique as impressões e reimprima, caso necessário.", "ALERTA")
                            Return //Se o Cod QRCode tiver em branco, anula tudo
                        endif
                    
                    endif  

                case ("iveco" $ _cLogo)  .or.   ("marcopolo" $ _cLogo)

                    _cEtiq := IIF(_lID,GeraIDE(_lGran,_cOp,_cProd,_nQtd,_cLocal),"")
                    //Impressão Logo KLL
                    nLL1 := 075
                    nAL1 := nLL1 * 0.2427
                    oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    //Impressão Logo IVECO
                    nLL1 := 058
                    nAL1 := nLL1 * 0.2633
                    oPrinter:SayBitmap(nLin2,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                case ("librelato" $ _cLogo)

                    _cEtiq := IIF(_lID,GeraIDE(_lGran,_cOp,_cProd,_nQtd,_cLocal),"")

                    //Impressão Logo KLL
                    nLL1 := 075
                    nAL1 := nLL1 * 0.2427
                    oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    //Impressão Logo LIBRELATO
                    nLL1 := 075
                    nAL1 := nLL1 * 0.2208
                    oPrinter:SayBitmap(nLin2,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                    lPedLib := .t.
                
                case ("scania" $ _cLogo)

                    _cEtiq := IIF(_lID,GeraIDE(_lGran,_cOp,_cProd,_nQtd,_cLocal),"")

                    //Impressão Logo SCANIA
                    nLL1 := 075
                    nAL1 := nLL1 * 0.2933
                    nCol2 := nCol2 - 50
                    oPrinter:SayBitmap(nLin2,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                case ("man" $ _cLogo)
                    
                    _cEtiq := IIF(_lID,GeraIDE(_lGran,_cOp,_cProd,_nQtd,_cLocal),"")

                    //Impressão Logo MAN
                    nLL1 := 075
                    nAL1 := nLL1 * 0.3133
                    nCol2 := nCol2 - 50
                    oPrinter:SayBitmap(nLin2,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                case ("vw" $ _cLogo)

                    _cEtiq := IIF(_lID,GeraIDE(_lGran,_cOp,_cProd,_nQtd,_cLocal),"")
                    
                    //Impressão Logo VOLKSWAGEN + KLL

                         //Impressão Logo KLL
                        nLin := 005 
                        nCol := 012
                        nLL1 := 075
                        nAL1 := nLL1 * 0.2427
                        oPrinter:SayBitmap(nLin,nCol,_cBMPKLL,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU

                        //Impressão Logo VW
                        nLL1 := 020
                        nAL1 := nLL1
                        nCol2 := nCol2 + 40
                        oPrinter:SayBitmap(nLin2,nCol2,_cLogo,nLL1,nAL1)//logo LINHA/COLUNA/ARQUIVO/LARG/ALTU
                        oPrinter:Say(nLin2 + 28,nCol2,"2KP",oFont10N) //codigo 2KP para VW
            end case

            _cDescP := Alltrim(Posicione("SB1",1,xFilial("SB1") + _cProd , "B1_DESC"))

            nLin := 031

            IF !EMPTY(_cProdCli)
                oPrinter:Say(nLin,nCol,"PROD. CLI:" + _cProdCli ,oFont08N)
                nLin := nLin + 5

                // Imprime o codigo de barras
                nWidth		:= 3 //Numero da Largura da barra. Default 0.025
                nHeigth		:= 16 //Numero da Altura  da barra. Default 1.5
                nTotalWidth := 120

                //oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
                oPrinter:Code128( nLin ,nCol , alltrim(_cProdCli) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

                nLin := nLin + 27
            ENDIF

            oPrinter:Say(nLin,nCol,"PRODUTO: " + _cProd ,oFont10N)
            if lPedLib
                nAddCol := 128
                oPrinter:Say(nLin,nCol+nAddCol,"PED" + cPedLib ,oFont10N)
            endif
            nLin := nLin + 8

            oPrinter:Say(nLin,nCol,"DESC.: " + Left(_cDescP,29) ,oFont08N)
            nLin := nLin + 8

            oPrinter:Say(nLin,nCol,ALLTRIM(SubStr(_cDescP,30,len(_cDescP))) ,oFont08N)
            nLin := nLin + 11

            oPrinter:Say(nLin,nCol,"LOTE: " + Substr(_cOp,2,10) ,oFont10N)
            nLin := nLin + 5
            
            //Codigo de barras - CB0 - ID  
            nWidth		:= 3 //Numero da Largura da barra. Default 0.025
            nHeigth		:= 18 //Numero da Altura  da barra. Default 1.5
            nTotalWidth := 120

            //oPrinter:Code128(<nRow>, <nCol>, <cCodeBar>, <nWidth>, <nHeight>, [lSay], [oFont], [nTotalWidth]) 
            oPrinter:Code128( nLin ,nCol , alltrim(_cEtiq) , nWidth, nHeigth ,.F.,oFont10N,nTotalWidth)

            nLin := nLin + 25
            oPrinter:Say(nLin,nCol + 40,alltrim(_cEtiq) ,oFont07N)

            nLin := 119
            nCol := 132

            if !Empty(cDestino)
				oPrinter:Say(nLin - 5,nCol, ">>> " + cDestino ,oFont05N)
			endif

			oPrinter:Say(nLin,nCol,"INDUSTRIA BRASILEIRA" ,oFont05N)

        oPrinter:EndPage()
    
    Next _x

    oPrinter:Print() //Imprime a etiqueta

Return()


//Rotina que busca codigo QRCode disponível para imprimir Mercedes.
Static Function xQRCode(cOPOrig,cCodMB,cEtiqCB0)

Local cRet      := ""
Local cQuery    := ""
Local cAliasZZM := GetNextAlias()
Local aAreaSB1  := SB1->(GetArea())

    cQuery := " SELECT R_E_C_N_O_ " 
	cQuery += " FROM " + RetSqlName("ZZM") + " ZZM "
	cQuery += " WHERE ZZM_FILIAL = '" + xFilial("ZZM") + "' " 
	cQuery += "   AND ZZM_OP = '" + cOPOrig + "' "  // Op da etiqueta
	cQuery += "   AND ZZM_PRINT = 'N' "             // Que não imprimiu ainda
	cQuery += "   AND D_E_L_E_T_ <> '*' AND ROWNUM = 1 " 
                       
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), cAliasZZM, .F., .T.)

    (cAliasZZM)->(DBGotop())

    DBSelectArea("ZZM")
    ZZM->(DBGoto((cAliasZZM)->R_E_C_N_O_))

    _cDataOrig := DTOS(ZZM->ZZM_DATA)

    //Posiciona na Ordem de Produção
    DBSelectArea("SC2")
    DbSetOrder(1)
    DBSeek(xFilial("SC2")+cOPOrig)

    //Posiciona na SB1
    DBSelectArea("SB1")
    DbSetOrder(1)
    DBSeek(xFilial("SB1")+SC2->C2_PRODUTO)

    (cAliasZZM)->(DBCloseArea())

    //Se não tiver o tipo de produto MBB - retorna em branco
    IF EMPTY(SB1->B1_MBBTIPO)
        cRet := " "
        MsgAlert("Erro em cadastro Mercedes-Benz. Favor informar o Tipo Produto MBB!","A T E N Ç Ã O")
        Return cRet
    ENDIF

    //Campo 1 - Blank(0), Finished Part (1), Prototype Part(2) - 1 digito
    cRet := SB1->B1_MBBTIPO //A"

    //Campo 2 = PartNumber Mercedes - 10 digitos
    //cRet += PADR(cCodMB,10,"0")
    IF Len(cCodMB) < 10
        cRet += PADR(cCodMB,10,"0")
    ELSE
        cRet += substr(cCodMB,2,11) //Pega do 2 caractere até o 11
    ENDIF

    //Campo 3 = Ano - 2 digitos
    cRet += SUBSTR(_cDataOrig,3,2)

    //Campo 4 = Dia de Producao = Dia do ano 1 - 365 - 3 digitos
    _d1 := (STOD(Year2Str(ZZM->ZZM_DATA) + '0101')) -1
    _d2 := ZZM->ZZM_DATA
    cRet += STRZERO(DateDiffDay( _d1 , _d2 ),3)

    //Campo 5 = Serial do dia - 5 digitos
    cRet += alltrim(ZZM->ZZM_SERDAY)

    //Campo 6 - Production Line no. - 1 digito
    cRet += "1"

    //Campo 7 - Nro identificacao da planta - 2 digitos
    cRet += "01"

    //Campo 8 - Drawing Geometry Status - 3 digitos
    DbSelectArea("SA7")
    DbSetOrder(1) //A7_FILIAL+A7_CLIENTE+A7_LOJA+A7_PRODUTO
    IF DBSeek(xFilial("SA7")+"000309"+"01"+SC2->C2_PRODUTO)
        cRet += SA7->A7_CODZGS
    ELSE
        cRet += "000"
    ENDIF

    //Campo 9 - Adicional free digits - 9 digitos
    cRet += PADR("",09,"0")

    if len(cRet) <> 36 //somente grava dados se tiver 36 caracteres
        cRet := ""
    else
        RecLock("ZZM",.f.)
            ZZM->ZZM_PRINT  := 'S'
            ZZM->ZZM_PIMPD  := DATE()
            ZZM->ZZM_PIMPH  := SUBSTR(TIME(),1,5)
            ZZM->ZZM_CODCB0 := cEtiqCB0
            ZZM->ZZM_USERPI := RetCodUsr()
        MsUnlock()
        cRet := cRet + ZZM->ZZM_SEQ
    endif

RestArea(aAreaSB1)
Return cRet


//Gera ID Etiqueta Novo - somente dentro do modelo
Static Function GeraIDE(lGranel,_cOp,_cProd,_nQtd,_cLocal)

Local cRet := ""

if (lGranel == .T.)
    _aCB0     := {_cOp,_cProd,_nQtd,_cLocal}
else
    _aCB0     := {_cOp,_cProd,1,_cLocal}
endif
cRet := u_xGeraCB0(_aCB0)

Return cRet
