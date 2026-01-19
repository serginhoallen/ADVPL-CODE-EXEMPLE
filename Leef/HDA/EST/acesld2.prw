#Include "RWMAKE.CH"
#Include "TOTVS.CH"
#include "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"

/*/{Protheus.doc} AceSld2
Fazer a apresentação de informações resumidas dos estoques dos produtos para validação de quantidades e movimentações.
@author Marcelo de Paula Benedito
@since 18/01/2017
@version 1.0
@type function
/*/
User Function AceSld2()
Local aAmb, aAmbSB1

aRotina := menudef()

aAmb := getarea()
aAmbSB1 := SB1->( getarea() )

mbrowse( , , , , "SB1" )

SB1->( restarea( aAmbSB1) ) 
restarea( aAmb )

return Nil


/*/{Protheus.doc} menudef
Relação padrão de opções de menu
@author m.benedito
@since 18/01/2017
@version 1.0
@type function
/*/
Static function menudef()

aRot := { {"Pesquisar","AxPesqui",0,1} ,;
          {"Consultar","U_Consulta",0,2} }
          
return aRot

/*/{Protheus.doc} Consulta
Faz a tela de apresentação das informaões de estoque
@author m.benedito
@since 18/01/2017
@version 1.0
@type function
/*/
User Function Consulta()
Local aAmb
Local oSize
Local aPosEnc, aCamposGet, aCamposAlt
Local aFolders, aPosFold, aPages, lNegrito, lItalico, lUnderline
Local aPosSB2, aCabAlm, aTamAlm
Local aPosSB8, aCabLot, aTamLot
Local aPosSBF, aCabEnd, aTamEnd
Local aPosSD3, aCabSD3, aTamSD3
Local aPosSD5, aCabSD5, aTamSD5
Local aPosSDB, aCabSDB, aTamSDB
Local aNumSeq, aCabSeq, aTamSeq
Local oOK, oNO, nAltBrowse, nLargBrows

// detalhamento de informações
Private aDetSB2, aDetSB8, aDetSBF, aDetSD3, aDetSD5, aDetSDB, aDetSeq

// objetos da consulta
Private oDlg, bOk, bCancel, oEncSB1, oTFolder, oBrAlmox, oBrLotes, oBrEnder, oProcesso, oBrMovD3, oBrMovD5, oBrMovDB, oTFonte, oTSay, oBrNumSeq, lPixel

aAmb := getarea() 

// Calcula as dimensoes dos objetos                                         
oSize := FwDefSize():New( .T. ) // Com enchoicebar
oSize:lLateral     := .F.  // Calculo vertical
// adiciona Enchoice                                                          
oSize:AddObject( "GetSB1", 100, 15, .T., .T. ) // Adiciona enchoice

// adiciona folder                                                           
oSize:AddObject( "Abas",100, 85, .T., .T. ) // Adiciona Folder               

oSize:lProp := .t.

// Dispara o calculo                                                     
oSize:Process()

bOk     := {|| oDlg:End()}
bCancel := {|| oDlg:End()}
lNegrito := .F.
lItalico := .F.
lUnderline := .F.

Crit_Saldo(.F.)

// =======================================================
// DESENHA O FORMULÁRIO DE DIÁLOGO EM TELA
oDlg := MSDIALOG():New(	oSize:aWindSize[1], oSize:aWindSize[2], oSize:aWindSize[3], oSize:aWindSize[4], "Consulta Saldos", ;
						/*Compat*/, /*Compat*/,/*Compat*/,/*Compat*/, /*CorTexto*/, /*CorBG*/, /*Compat*/, /*oMainWnd*/,.T.)
						
oTFonte := TFont():New("Arial", /*Compatib*/, 16, /*Compatib*/, lNegrito, /*Compatib*/, /*Compatib*/, /*Compatib*/, /*Compatib*/, lUnderline, lItalico )


// =======================================================
// GETDADOS DO SB1
aCamposGet := { "B1_COD", "B1_DESC", "B1_RASTRO", "B1_LOCALIZ", "NOUSER" }
aPosEnc := {oSize:GetDimension("GetSB1","LININI"), oSize:GetDimension("GetSB1","COLINI"),;
 			oSize:GetDimension("GetSB1","LINEND"), oSize:GetDimension("GetSB1","COLEND") }
aCamposAlt := {}
aFolder := {}
oEncSB1 := MSMGet():New("SB1", SB1->( recno() ), 2, /*aCRA*/, /*cLetras*/, /*cTexto*/, aCamposGet, aPosEnc, aCamposAlt,;
						1, /*nColMens*/, /*cMensagem*/, /*cTudoOk*/, oDlg, /*lF3*/, /*lMemoria*/, /*lColumn*/,;
						/*caTela*/, /*lNoFolder*/, .T., /*aField*/, aFolder, /*lCreate*/, /*lNoMDIStretch*/, /*cTela*/)
						
						
// =======================================================
// ABAS DE INFORMAÇÃO
aPosFold := {oSize:GetDimension("Abas","LININI"), oSize:GetDimension("Abas","COLINI") ,;
 			 oSize:GetDimension("Abas","LINEND")-55, oSize:GetDimension("Abas","COLEND")-5 }
aFolders := { "Estoques SB2 x SB8 x SBF", "Avalia SD1/2/3 x SD5 x SDB", "NumSeq Movimentos" }
aPages   := { "oDlgEst", "oDlgMov", "oNumSeq" }
lPixel   := .t.
oTFolder := TFolder():New( 	aPosFold[1], aPosFold[2], aFolders, aPages, oDlg, /*nOption*/, /*nColorFG*/, /*nColorBG*/, lPixel,;
							/*Compat*/, aPosFold[4],aPosFold[3], /*cMsg*/, /*uParm14*/)

oOK := LoadBitmap(GetResources(),'br_verde')
oNO := LoadBitmap(GetResources(),'br_vermelho')
nAltBrowse := int( ( oSize:GetDimension("Abas","LINEND") - 40 - oSize:GetDimension("Abas","LININI") ) /3)
nLargBrows := oSize:GetDimension("Abas","COLEND") - 70
aButtons := { { "Relat Criticas", {|| RSaldos() }, "Relat Criticas" },;
			  { "Refaz Consulta", {|| Crit_Saldo(.t.) }, "Refaz Consulta" } }			
							
// =======================================================
// BROWSE DO SB2

aPosSB2  := {3, 3, nAltBrowse, nLargBrows }
aCabAlm  := {"", "Almx", "SB2 Saldo", "SB2 AClass", "SB2 Empen", "SB8 Saldo", "SB8 AClass", "SB8 Empen", "SBF Saldo", "SDA AClass", "CalcEst" }
aTamAlm  := {20, 30, 50, 50, 50, 50, 50, 50, 50, 50, 50}
oBrAlmox := TWBrowse():New( aPosSB2[1], aPosSB2[2], aPosSB2[4], aPosSB2[3], {||}, aCabAlm, aTamAlm, oTFolder:aDialogs[1],;
			/*cFiltro*/, /*cFiltroIni*/, /*cFiltroFim*/, /*bchange*/, {||}, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nColorFG*/,;
			/*nColorBG*/, /*cMsg*/, /*uCompat*/, /*cAlias*/, lPixel, /*bWhen*/, /*uCompat*/, /*bValid*/, /*lScrollHor*/, /*lScrollVer*/ )
oBrAlmox:SetArray(aDetSB2)
oBrAlmox:bLine := {|| {	If(aDetSB2[oBrAlmox:nAt][01],oOK,oNO),;												// OK saldos
 						aDetSB2[oBrAlmox:nAt][02],;										 					// Almoxarifado
 						transform(aDetSB2[oBrAlmox:nAt][03], "@ER 999,999,999,999.99999"),; 					// SB2 Saldo
 						transform(aDetSB2[oBrAlmox:nAt][04], "@ER 999,999,999,999.99999"),; 					// SB2 AClass
 						transform(aDetSB2[oBrAlmox:nAt][05], "@ER 999,999,999,999.99999"),; 					// SB2 Empen
 						transform(aDetSB2[oBrAlmox:nAt][06], "@ER 999,999,999,999.99999"),; 					// SB8 Saldo 
 						transform(aDetSB2[oBrAlmox:nAt][07], "@ER 999,999,999,999.99999"),; 					// SB8 AClass
 						transform(aDetSB2[oBrAlmox:nAt][08], "@ER 999,999,999,999.99999"),; 					// SB8 Empen
 						transform(aDetSB2[oBrAlmox:nAt][09], "@ER 999,999,999,999.99999"),; 					// SBF Saldo
 						transform(aDetSB2[oBrAlmox:nAt][10], "@ER 999,999,999,999.99999"),; 					// SDA Saldo 
 						transform(aDetSB2[oBrAlmox:nAt][11], "@ER 999,999,999,999.99999") } } 				// CalcEst
OBrAlmox:bLDblClick := {|| msgbox(aDetSB2[oBrAlmox:nAt][12], "Almoxarifados", "INFO" ) }
oTSay := TSay():New(aPosSB2[1], nLargBrows+10, {|| "Almoxarifados:"}, oTFolder:aDialogs[1], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSB2[1]+10, nLargBrows+10, {|| "SB2 x SB8 x SBF"}, oTFolder:aDialogs[1], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)


// =======================================================
// BROWSE DO SB8
aPosSB8  := {nAltBrowse + 13, 3, nAltBrowse, nLargBrows }
aCabLot  := {"", "Almx", "LoteCtl", "SB8 Saldo", "SB8 AClass", "SB8 Empen", "SBF Saldo", "SDA AClass", "CalcEstL" }
aTamLot  := {20, 30, 80, 50, 50, 50, 50, 50, 50 }
oBrLotes := TWBrowse():New( aPosSB8[1], aPosSB8[2], aPosSB8[4], aPosSB8[3], {||}, aCabLot, aTamLot, oTFolder:aDialogs[1],;
			/*cFiltro*/, /*cFiltroIni*/, /*cFiltroFim*/, /*bchange*/, {||}, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nColorFG*/,;
			/*nColorBG*/, /*cMsg*/, /*uCompat*/, /*cAlias*/, lPixel, /*bWhen*/, /*uCompat*/, /*bValid*/, /*lScrollHor*/, /*lScrollVer*/ )
oBrLotes:SetArray(aDetSB8)    
oBrLotes:bLine := {|| {	If(aDetSB8[oBrLotes:nAt][01],oOK,oNO),;													// OK Saldos
 						aDetSB8[oBrLotes:nAt][02],;											 					// Almoxarifado
 						aDetSB8[oBrLotes:nAt][03],;											 					// LoteCtl
 						transform(aDetSB8[oBrLotes:nAt][04], "@ER 999,999,999,999.99999"),; 					// SB8 Saldo
 						transform(aDetSB8[oBrLotes:nAt][05], "@ER 999,999,999,999.99999"),; 					// SB8 AClass
 						transform(aDetSB8[oBrLotes:nAt][06], "@ER 999,999,999,999.99999"),; 					// SB8 Empen 
 						transform(aDetSB8[oBrLotes:nAt][07], "@ER 999,999,999,999.99999"),; 					// SBF Saldo
 						transform(aDetSB8[oBrLotes:nAt][08], "@ER 999,999,999,999.99999"),; 					// SDA AClass
 						transform(aDetSB8[oBrLotes:nAt][09], "@ER 999,999,999,999.99999") } }	 				// CalcEstL
oBrLotes:bLDblClick := {|| msgbox(aDetSB8[oBrLotes:nAt][10], "Lotes", "INFO" ) } 
oTSay := TSay():New(aPosSB8[1], nLargBrows+10, {|| "Lotes:"}, oTFolder:aDialogs[1], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSB8[1]+10, nLargBrows+10, {|| "SB8 x SBF"}, oTFolder:aDialogs[1], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)


// =======================================================
// BROWSE DO SBF
aPosSBF  := {( nAltBrowse + 10 )*2, 3, nAltBrowse, nLargBrows }
aCabEnd  := {"", "Almx", "LoteCtl", "Endereço", "SBF Saldo", "CalcEstL" }
aTamEnd  := {20, 30, 80, 80, 50, 50, 50 }
oBrEnder := TWBrowse():New( aPosSBF[1], aPosSBF[2], aPosSBF[4], aPosSBF[3], {||}, aCabEnd, aTamEnd, oTFolder:aDialogs[1],;
			/*cFiltro*/, /*cFiltroIni*/, /*cFiltroFim*/, /*bchange*/, {||}, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nColorFG*/,;
			/*nColorBG*/, /*cMsg*/, /*uCompat*/, /*cAlias*/, lPixel, /*bWhen*/, /*uCompat*/, /*bValid*/, /*lScrollHor*/, /*lScrollVer*/ )
oBrEnder:SetArray(aDetSBF)    
oBrEnder:bLine := {|| {	If(aDetSBF[oBrEnder:nAt][01],oOK,oNO),;												// OK Saldos
 						aDetSBF[oBrEnder:nAt][02],;										 					// Almoxarifado
 						aDetSBF[oBrEnder:nAt][03],;										 					// LoteCtl
 						aDetSBF[oBrEnder:nAt][04],;										 					// Endereço
 						transform(aDetSBF[oBrEnder:nAt][05], "@ER 999,999,999,999.99999"),; 				// SBF Saldo
 						transform(aDetSBF[oBrEnder:nAt][06], "@ER 999,999,999,999.99999") } } 				// CalcEstL     
oBrEnder:bLDblClick := {|| msgbox(aDetSBF[oBrEnder:nAt][07], "Endereços", "INFO" ) } 
oTSay := TSay():New(aPosSBF[1], nLargBrows+10, {|| "Endereços:"}, oTFolder:aDialogs[1], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSBF[1]+10, nLargBrows+10, {|| "SBF"}, oTFolder:aDialogs[1], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)


// =======================================================
// BROWSE DO SD1/SD2/SD3
aPosSD3  := {3, 3, nAltBrowse, nLargBrows }
aCabSD3  := {"", "Almx", "Dt Inicio", "SB9 QIni", "+ NFEnt SD1", "- NFSai SD2", "+ IntDev SD3", "- IntReq SD3", "= Sld Calc", "SldAtu SB2", "CalcEst" }
aTamSD3  := {20, 30, 50, 50, 50, 50, 50, 50, 50, 50, 50}
oBrMovD3 := TWBrowse():New( aPosSD3[1], aPosSD3[2], aPosSD3[4], aPosSD3[3], {||}, aCabSD3, aTamSD3, oTFolder:aDialogs[2],;
			/*cFiltro*/, /*cFiltroIni*/, /*cFiltroFim*/, /*bchange*/, {||}, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nColorFG*/,;
			/*nColorBG*/, /*cMsg*/, /*uCompat*/, /*cAlias*/, lPixel, /*bWhen*/, /*uCompat*/, /*bValid*/, /*lScrollHor*/, /*lScrollVer*/ )
oBrMovD3:SetArray(aDetSD3)
oBrMovD3:bLine := {|| {	If(aDetSD3[oBrMovD3:nAt][01],oOK,oNO),;												// OK saldos
 						aDetSD3[oBrMovD3:nAt][02],;										 					// Almoxarifado
 						aDetSD3[oBrMovD3:nAt][03],; 																// Dt Inicio
 						transform(aDetSD3[oBrMovD3:nAt][04], "@ER 999,999,999,999.99999"),; 				// Sld Inicial
 						transform(aDetSD3[oBrMovD3:nAt][05], "@ER 999,999,999,999.99999"),; 				// NFE SD1
 						transform(aDetSD3[oBrMovD3:nAt][06], "@ER 999,999,999,999.99999"),; 				// NFS SD2 
 						transform(aDetSD3[oBrMovD3:nAt][07], "@ER 999,999,999,999.99999"),; 				// Dev SD3
 						transform(aDetSD3[oBrMovD3:nAt][08], "@ER 999,999,999,999.99999"),; 				// Req SD3
 						transform(aDetSD3[oBrMovD3:nAt][09], "@ER 999,999,999,999.99999"),; 				// Sld Calc
 						transform(aDetSD3[oBrMovD3:nAt][10], "@ER 999,999,999,999.99999"),; 				// SB2 QAtu 
 						transform(aDetSD3[oBrMovD3:nAt][11], "@ER 999,999,999,999.99999") } } 				// CalcEst
OBrMovD3:bLDblClick := {|| msgbox(aDetSD3[oBrMovD3:nAt][12], "Almoxarifados", "INFO" ) }
oTSay := TSay():New(aPosSB2[1], nLargBrows+10, {|| "Almoxarifados:"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSB2[1]+10, nLargBrows+10, {|| "SB9: Saldos Iniciais"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSB2[1]+20, nLargBrows+10, {|| "SD1: NF Entrada"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSB2[1]+30, nLargBrows+10, {|| "SD2: NF Saida"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSB2[1]+40, nLargBrows+10, {|| "SD3: Mov Internos"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
 
 
// =======================================================
// BROWSE DO SD5
aPosSD5  := {nAltBrowse + 13, 3, nAltBrowse, nLargBrows }
aCabSD5  := {"", "Dt Inicio", "Almx", "Lote", "SBJ QIni", "+ NFEnt", "- NFSai", "+ IntDev", "- IntReq", "= Sld Calc", "SldAtu SB8", "CalcEstL" }
aTamSD5  := {20, 50, 30, 40, 50, 50, 50, 50, 50, 50, 50, 50}
oBrMovD5 := TWBrowse():New( aPosSD5[1], aPosSD5[2], aPosSD5[4], aPosSD5[3], {||}, aCabSD5, aTamSD5, oTFolder:aDialogs[2],;
			/*cFiltro*/, /*cFiltroIni*/, /*cFiltroFim*/, /*bchange*/, {||}, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nColorFG*/,;
			/*nColorBG*/, /*cMsg*/, /*uCompat*/, /*cAlias*/, lPixel, /*bWhen*/, /*uCompat*/, /*bValid*/, /*lScrollHor*/, /*lScrollVer*/ )
oBrMovD5:SetArray(aDetSD5)
oBrMovD5:bLine := {|| {	If(aDetSD5[oBrMovD5:nAt][01],oOK,oNO),;												// OK saldos
 						aDetSD5[oBrMovD5:nAt][02],;										 					// Dt Inicio
 						aDetSD5[oBrMovD5:nAt][03],;															// Almoxarifado
 						aDetSD5[oBrMovD5:nAt][04],; 														// Lote 
 						transform(aDetSD5[oBrMovD5:nAt][05], "@ER 999,999,999,999.99999"),; 				// Saldo Inicial
 						transform(aDetSD5[oBrMovD5:nAt][06], "@ER 999,999,999,999.99999"),; 				// NFE SD1
 						transform(aDetSD5[oBrMovD5:nAt][07], "@ER 999,999,999,999.99999"),; 				// NFS SD2 
 						transform(aDetSD5[oBrMovD5:nAt][08], "@ER 999,999,999,999.99999"),; 				// Dev SD3
 						transform(aDetSD5[oBrMovD5:nAt][09], "@ER 999,999,999,999.99999"),; 				// Req SD3
 						transform(aDetSD5[oBrMovD5:nAt][10], "@ER 999,999,999,999.99999"),; 				// Sld Calc
 						transform(aDetSD5[oBrMovD5:nAt][11], "@ER 999,999,999,999.99999"),; 				// SB2 QAtu 
 						transform(aDetSD5[oBrMovD5:nAt][12], "@ER 999,999,999,999.99999") } } 				// CalcEst
OBrMovD3:bLDblClick := {|| msgbox(aDetSD5[oBrMovD5:nAt][13], "Lotes", "INFO" ) }
oTSay := TSay():New(aPosSB8[1], nLargBrows+10, {|| "Lotes:"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSB8[1]+10, nLargBrows+10, {|| "SBJ: Saldos Iniciais"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSB8[1]+20, nLargBrows+10, {|| "SD5: Movimentos"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)


// =======================================================
// BROWSE DO SDB
aPosSDB  := {( nAltBrowse + 10 )*2, 3, nAltBrowse, nLargBrows }
aCabSDB  := {"", "Dt Inicio", "Almx", "Lote", "Endereço", "SBK QIni", "+ NFEnt", "- NFSai", "+ IntDev", "- IntReq", "= Sld Calc", "SldAtu SBF", "CalcEstL" }
aTamSDB  := {20, 50, 30, 40, 50, 50, 50, 50, 50, 50, 50, 50, 50}
oBrMovDB := TWBrowse():New( aPosSDB[1], aPosSDB[2], aPosSDB[4], aPosSDB[3], {||}, aCabSDB, aTamSDB, oTFolder:aDialogs[2],;
			/*cFiltro*/, /*cFiltroIni*/, /*cFiltroFim*/, /*bchange*/, {||}, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nColorFG*/,;
			/*nColorBG*/, /*cMsg*/, /*uCompat*/, /*cAlias*/, lPixel, /*bWhen*/, /*uCompat*/, /*bValid*/, /*lScrollHor*/, /*lScrollVer*/ )
oBrMovDB:SetArray(aDetSDB)
oBrMovDB:bLine := {|| {	If(aDetSDB[oBrMovDB:nAt][01],oOK,oNO),;												// OK saldos
 						aDetSDB[oBrMovDB:nAt][02],;										 					// Dt Inicio
 						aDetSDB[oBrMovDB:nAt][03],;															// Almoxarifado
 						aDetSDB[oBrMovDB:nAt][04],; 														// Lote 
 						aDetSDB[oBrMovDB:nAt][05],; 														// Endereço 
 						transform(aDetSDB[oBrMovDB:nAt][06], "@ER 999,999,999,999.99999"),; 				// Saldo Inicial
 						transform(aDetSDB[oBrMovDB:nAt][07], "@ER 999,999,999,999.99999"),; 				// NFE SD1
 						transform(aDetSDB[oBrMovDB:nAt][08], "@ER 999,999,999,999.99999"),; 				// NFS SD2 
 						transform(aDetSDB[oBrMovDB:nAt][09], "@ER 999,999,999,999.99999"),; 				// Dev SD3
 						transform(aDetSDB[oBrMovDB:nAt][10], "@ER 999,999,999,999.99999"),; 				// Req SD3
 						transform(aDetSDB[oBrMovDB:nAt][11], "@ER 999,999,999,999.99999"),; 				// Sld Calc
 						transform(aDetSDB[oBrMovDB:nAt][12], "@ER 999,999,999,999.99999"),; 				// SB2 QAtu 
 						transform(aDetSDB[oBrMovDB:nAt][13], "@ER 999,999,999,999.99999") } } 				// CalcEst
OBrMovDB:bLDblClick := {|| msgbox(aDetSDB[oBrMovDB:nAt][14], "Endereços", "INFO" ) }
oTSay := TSay():New(aPosSBF[1], nLargBrows+10, {|| "Endereços:"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSBF[1]+10, nLargBrows+10, {|| "SBK: Saldos Iniciais"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSBF[1]+20, nLargBrows+10, {|| "SDB: Movimentos"}, oTFolder:aDialogs[2], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)


// =======================================================
// BROWSE DO NUMSEQ
aPosSeq   := {3, 3, nAltBrowse *3, nLargBrows }
aCabSeq   := {"", "Almox", "NumSeq", "E/S", "SD1", "SD2", "SD3", "SD5", "SDA", "SDB" }
aTamSeq   := {20, 30, 40, 30, 50, 50, 50, 50, 50, 50}
oBrNumSeq := TWBrowse():New( aPosSeq[1], aPosSeq[2], aPosSeq[4], aPosSeq[3], {||}, aCabSeq, aTamSeq, oTFolder:aDialogs[3],;
			/*cFiltro*/, /*cFiltroIni*/, /*cFiltroFim*/, /*bchange*/, {||}, /*bRClick*/, /*oFont*/, /*oCursor*/, /*nColorFG*/,;
			/*nColorBG*/, /*cMsg*/, /*uCompat*/, /*cAlias*/, lPixel, /*bWhen*/, /*uCompat*/, /*bValid*/, /*lScrollHor*/, /*lScrollVer*/ )
oBrNumSeq:SetArray(aDetSeq)
oBrNumSeq:bLine := {|| {If(aDetSeq[oBrNumSeq:nAt][01],oOK,oNO),;											// OK movimentos
 						aDetSeq[oBrNumSeq:nAt][02],;														// Local
 						aDetSeq[oBrNumSeq:nAt][03],;														// NumSeq
 						aDetSeq[oBrNumSeq:nAt][04],; 														// Entrada / Saida
 						transform(aDetSeq[oBrNumSeq:nAt][05], "@ER 999,999,999,999.99999"),; 				// NFE SD1
 						transform(aDetSeq[oBrNumSeq:nAt][06], "@ER 999,999,999,999.99999"),; 				// NFS SD2 
 						transform(aDetSeq[oBrNumSeq:nAt][07], "@ER 999,999,999,999.99999"),; 				// Mov SD3
 						transform(aDetSeq[oBrNumSeq:nAt][08], "@ER 999,999,999,999.99999"),; 				// Mov Lotes
 						transform(aDetSeq[oBrNumSeq:nAt][09], "@ER 999,999,999,999.99999"),; 				// Sdl a Distr
 						transform(aDetSeq[oBrNumSeq:nAt][10], "@ER 999,999,999,999.99999") } }				// Mov Ender
oBrNumSeq:bLDblClick := {|| msgbox(BuscaMov( aDetSeq[oBrNumSeq:nAt]), "Movimentos", "INFO" ) }
oTSay := TSay():New(aPosSeq[1], nLargBrows+10, {|| "Movimentos:"}, oTFolder:aDialogs[3], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSeq[1]+10, nLargBrows+10, {|| "SD1: NF Entrada"}, oTFolder:aDialogs[3], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSeq[1]+20, nLargBrows+10, {|| "SD2: NF Saida"}, oTFolder:aDialogs[3], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSeq[1]+30, nLargBrows+10, {|| "SD3: Mov Internos"}, oTFolder:aDialogs[3], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSeq[1]+40, nLargBrows+10, {|| "SD5: Mov dos Lotes"}, oTFolder:aDialogs[3], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSeq[1]+50, nLargBrows+10, {|| "SDA: Saldos A Distr"}, oTFolder:aDialogs[3], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)
oTSay := TSay():New(aPosSeq[1]+60, nLargBrows+10, {|| "SDB: Mov Endereços"}, oTFolder:aDialogs[3], /*cPicture*/, oTFonte, /*Compatib*/,  /*Compatib*/, /*Compatib*/, lPixel)


activate MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bOk, bCancel, , @aButtons)

restarea( aAmb )
return

/*/{Protheus.doc} Crit_Saldo
Rotina que faz a interface para a chamada da busca de saldos e movimentos
@author m.benedito
@since 27/01/2017
@version 1.0
@param lRedraw, Boolean, Refaz as telas de diálogo
@return Nenhum, Sempre nil
@type function
/*/
Static Function Crit_Saldo( lRedraw)
//========================================================
// FAZ O LEVANTAMENTO DE SALDOS
oProcesso := MsNewProcess():new( { || U_BUSCASLD( ) }, "Pesquisa e Apresentação de Saldos", "Processamentos", .f.)
oProcesso:activate()

if lRedraw
	oBrAlmox:DrawSelect() 
	oBrLotes:DrawSelect() 
	oBrEnder:DrawSelect()
	oBrMovD3:DrawSelect()
	oBrMovD5:DrawSelect()
	oBrMovDB:DrawSelect()
	oBrNumSeq:DrawSelect()
endif

return Nil


/*/{Protheus.doc} BUSCASLD
Faz o preenchimento dos arrays de saldo que serão apresentados nos browses
@author m.benedito
@since 20/01/2017
@version 1.0
@return Nenhum, Sempre nil
@type function
/*/
user Function BUSCASLD()
aDetSB2 := {}
aDetSB8 := {}
aDetSBF := {}
aDetSD3 := {}
aDetSD5 := {}
aDetSDB := {}
aDetSeq := {}

oProcesso:SetRegua1( 14 )

oProcesso:IncRegua1( "Processamentos: 1 / 14")
BuscaSB2() 

oProcesso:IncRegua1( "Processamentos: 2 / 14")
BuscaSB8() 

oProcesso:IncRegua1( "Processamentos: 3 / 14")
BuscaSBF()

oProcesso:IncRegua1( "Processamentos: 4 / 14")
BuscaSDA() 

oProcesso:IncRegua1( "Processamentos: 5 / 14")
BuscaSB9()

oProcesso:IncRegua1( "Processamentos: 6 / 14")
BuscaSD1()

oProcesso:IncRegua1( "Processamentos: 7 / 14")
BuscaSD2()

oProcesso:IncRegua1( "Processamentos: 8 / 14")
BuscaSD3()

oProcesso:IncRegua1( "Processamentos: 9 / 14")
BuscaSBJ()

oProcesso:IncRegua1( "Processamentos: 10 / 14")
BuscaSD5()

oProcesso:IncRegua1( "Processamentos: 11 / 14")
BuscaSBK()

oProcesso:IncRegua1( "Processamentos: 12 / 14")
BuscaSDB()

oProcesso:IncRegua1( "Processamentos: 13 / 14")
BuscaNSeq()

oProcesso:IncRegua1( "Processamentos: 14 / 14")
AvalFinal()

return Nil


/*/{Protheus.doc} BuscaSB2
//Busca as informações de SB2 do produto em que o browse está posicionado para gravar nos arrays de detalhamento
@author Marcelo de Paula Benedito
@since 19/01/2017
@version 1.0
@return Nenhum, Sempre nil
@type function
/*/
Static Function BuscaSB2()
Local aAmb, aAmbSB2, nPos, nTot, nReg

aAmb := getarea() 
aAmbSB2 := SB2->( getarea() )

SB2->( dbsetorder( 1 ) )			// filial + produto + local

nTot := 20
nReg := 0
oProcesso:SetRegua2( nTot )

if SB2->( dbseek( xfilial("SB2") + SB1->B1_COD ) )
	do while !SB2->( eof() ) .and. SB2->B2_FILIAL == xfilial("SB2") .and. SB2->B2_COD == SB1->B1_COD
		
		oProcesso:IncRegua2( "Buscando Locais: " + str(++nReg, 5) + " / " + str(nTot, 5) )
		aadd(aDetSB2, { .T.,;
						SB2->B2_LOCAL,;
						SB2->B2_QATU,;
						SB2->B2_QACLASS,;
						SB2->B2_QEMP,;
						0,;
						0,;
						0,;
						0,;
						0,;
						CalcEst( SB2->B2_COD, SB2->B2_LOCAL, ddatabase+1)[1],;
						""} )
	
		SB2->( dbskip() )
	enddo
else
	aDetSB2 := { { .T., "", 0, 0, 0, 0, 0, 0, 0, 0, 0, "" } }
endif

SB2->( restarea( aAmbSB2) )
restarea( aAmb )

return Nil


/*/{Protheus.doc} BUSCASB8
//Faz a pesquisa e preenchimento do detalhamento por lotes
@author Marcelo de Paula Benedito
@since 19/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASB8()
Local aAmb, aAmbSB8, nPosSB2, cAliasSB8, nTot, nReg

aAmb := getarea() 
aAmbSB8 := SB8->( getarea() )

SB8->( dbsetorder( 3 ) )			// filial + produto + local + lote

if SB1->B1_RASTRO <> 'N'

#ifdef TOP	
	cAliasSB8 := GetNextAlias()
	BeginSql Alias cAliasSB8
				column B8_DATA as date, B8_DTVALID as date
		select *
		from %Table:SB8% SB8
		where SB8.%NotDel% and SB8.B8_FILIAL = %xFilial:SB8% and SB8.B8_PRODUTO = %Exp:SB1->B1_COD% and ( SB8.B8_SALDO <> 0 or SB8.B8_QACLASS <> 0 or SB8.B8_EMPENHO <> 0 )  
		order by %Order:SB8%
	EndSql
	nTot := contar(cAliasSB8, "!eof()")
	(cAliasSB8)->( dbgotop() )
#else
	cAliasSB8 := "SB8"
	(cAliasSB8)->( dbseek( xfilial("SB8") + SB1->B1_COD ) )
	nTot := 2000
#endif

	if !(cAliasSB8)->( eof() )
		nReg := 0
		
		oProcesso:SetRegua2( nTot )
		
		do while !(cAliasSB8)->( eof() ) .and. (cAliasSB8)->B8_FILIAL == xfilial("SB8") .and. (cAliasSB8)->B8_PRODUTO == SB1->B1_COD
			oProcesso:IncRegua2("Buscando Lotes: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
			
			if ( (cAliasSB8)->B8_SALDO <> 0 .or. (cAliasSB8)->B8_QACLASS <> 0 .or. (cAliasSB8)->B8_EMPENHO <> 0 )
				aadd(aDetSB8, {	.T.,; 
								(cAliasSB8)->B8_LOCAL,;
								(cAliasSB8)->B8_LOTECTL,;
								(cAliasSB8)->B8_SALDO,;
								(cAliasSB8)->B8_QACLASS,;
								(cAliasSB8)->B8_EMPENHO,;
								0,;
								0,;
								calcestl( (cAliasSB8)->B8_PRODUTO, (cAliasSB8)->B8_LOCAL, ddatabase+1, (cAliasSB8)->B8_LOTECTL, /*cSubLote*/, /*cEndereco*/, /*cSerie*/, .t. )[1],;
								"" } )
				nPosSB2 := ascan(aDetSB2, {|x| x[2] == (cAliasSB8)->B8_LOCAL } )

				if nPosSB2 == 0
					aadd(aDetSB2, { .T., (cAliasSB8)->B8_LOCAL, 0, 0, 0, (cAliasSB8)->B8_SALDO, (cAliasSB8)->B8_QACLASS, (cAliasSB8)->B8_EMPENHO, 0, 0, 0, "" } )
				else
					aDetSB2[nPosSB2][6] += (cAliasSB8)->B8_SALDO
					aDetSB2[nPosSB2][7] += (cAliasSB8)->B8_QACLASS
					aDetSB2[nPosSB2][8] += (cAliasSB8)->B8_EMPENHO
				endif

			endif
			(cAliasSB8)->( dbskip() )
		enddo
	else
		aadd(aDetSB8, { .T., "", "", 0, 0, 0, 0, 0, 0, ""} )
	endif

#ifdef TOP	
	(cAliasSB8)->( dbclosearea() )
#endif

else
	aadd(aDetSB8, { .T., "", "", 0, 0, 0, 0, 0, 0, ""} )
endif


SB8->( restarea(aAmbSB8) )
restarea(aAmb) 

return Nil

/*/{Protheus.doc} BUSCASBF
//Faz a pesquisa e preenche o detalhamento por endereços
@author Marcelo de Paula Benedito
@since 20/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASBF()
Local aAmb, aAmbSBF, nPosSB2, nPosSB8, cAliasSBF, nTot, nReg
aAmb := getarea() 
aAmbSBF := SBF->( getarea() )

SB8->( dbsetorder( 2 ) )			// filial + produto + local + lote + numlote + prioridade + endereço

if SB1->B1_LOCALIZ <> 'N'

#ifdef TOP	
	cAliasSBF := GetNextAlias()
	BeginSql Alias cAliasSBF
				column BF_DATAVEN as date
		select *
		from %Table:SBF% SBF
		where SBF.%NotDel% and SBF.BF_FILIAL = %xFilial:SBF% and SBF.BF_PRODUTO = %Exp:SB1->B1_COD% and SBF.BF_QUANT <> 0  
		order by %Order:SBF%
	EndSql
	nTot := contar(cAliasSBF, "!eof()")
	(cAliasSBF)->( dbgotop() )
#else
	cAliasSBF := "SBF"
	(cAliasSBF)->( dbseek( xfilial("SBF") + SB1->B1_COD ) )
	nTot := 2000
#endif

	if !(cAliasSBF)->( eof() )
		nReg := 0
		
		oProcesso:SetRegua2( nTot )
		
		do while !(cAliasSBF)->( eof() ) .and. (cAliasSBF)->BF_FILIAL == xfilial("SBF") .and. (cAliasSBF)->BF_PRODUTO == SB1->B1_COD
			oProcesso:IncRegua2("Buscando Endereços: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
			
			if (cAliasSBF)->BF_QUANT <> 0 
				aadd(aDetSBF, {	.T.,; 
								(cAliasSBF)->BF_LOCAL,;
								(cAliasSBF)->BF_LOTECTL,;
								(cAliasSBF)->BF_LOCALIZ,;
								(cAliasSBF)->BF_QUANT,;
								calcestl( (cAliasSBF)->BF_PRODUTO, (cAliasSBF)->BF_LOCAL, ddatabase+1, (cAliasSBF)->BF_LOTECTL, /*cSubLote*/, (cAliasSBF)->BF_LOCALIZ, /*cSerie*/, .t. )[1],;
								"" } )

				nPosSB2 := ascan(aDetSB2, {|x| x[2] == (cAliasSBF)->BF_LOCAL } )
				if nPosSB2 == 0
					aadd(aDetSB2, { .T., (cAliasSBF)->BF_LOCAL, 0, 0, 0, 0, 0, 0, (cAliasSBF)->BF_QUANT, 0, 0, "" } )
				else
					aDetSB2[nPosSB2][9] += (cAliasSBF)->BF_QUANT
				endif

				if SB1->B1_RASTRO <> "N"
					nPosSB8 := ascan(aDetSB8, {|x| x[2] == (cAliasSBF)->BF_LOCAL .and. x[3] == (cAliasSBF)->BF_LOTECTL } )
					if nPosSB8 == 0 
						aadd(aDetSB8, { .T., (cAliasSBF)->BF_LOCAL, (cAliasSBF)->BF_LOTECTL, 0, 0, 0, (cAliasSBF)->BF_QUANT, 0, 0, ""} )
					else
						aDetSB8[nPosSB8][7] += (cAliasSBF)->BF_QUANT
					endif
				endif
			endif
			(cAliasSBF)->( dbskip() )
		enddo
	else
		aadd( aDetSBF, {.T., "", "", "", 0, 0, "" } )
	endif

#ifdef TOP	
	(cAliasSBF)->( dbclosearea() )
#endif
	
else
	aadd( aDetSBF, {.T., "", "", "", 0, 0, "" } )
endif

SBF->( restarea( aAmbSBF ) )
restarea( aAmb )
 
return Nil 


/*/{Protheus.doc} BUSCASDA
//Faz a pesquisa e avaliação dos saldos a distribuir
@author Marcelo de Paula Benedito
@since 20/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASDA()
Local aAmb, aAmbSDA, nPosSB2, nPosSB8, cAliasSBF, nTot, nReg, nPosSeq
aAmb := getarea() 
aAmbSDA := SDA->( getarea() )

SDA->( dbsetorder( 2 ) )			// filial + produto + local + lote + numlote + prioridade + endereço

if SB1->B1_LOCALIZ <> 'N'

#ifdef TOP	
	cAliasSDA := GetNextAlias()
	BeginSql Alias cAliasSDA
				column DA_DATA as date 
		select *
		from %Table:SDA% SDA
		where SDA.%NotDel% and SDA.DA_FILIAL = %xFilial:SDA% and SDA.DA_PRODUTO = %Exp:SB1->B1_COD% and SDA.DA_SALDO <> 0  
		order by %Order:SDA%
	EndSql
	nTot := contar(cAliasSDA, "!eof()")
	(cAliasSDA)->( dbgotop( ) )
#else
	cAliasSDA := "SDA"
	(cAliasSDA)->( dbseek( xfilial("SDA") + SB1->B1_COD ) )
	nTot := 2000
#endif

	if !(cAliasSDA)->( eof() )
		nReg := 0
		
		oProcesso:SetRegua2( nTot )
		
		do while !(cAliasSDA)->( eof() ) .and. (cAliasSDA)->DA_FILIAL == xfilial("SDA") .and. (cAliasSDA)->DA_PRODUTO == SB1->B1_COD
			oProcesso:IncRegua2("Buscando Saldos a Distribuir: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
			
			if (cAliasSDA)->DA_SALDO <> 0
			
				nPosSB2 := ascan(aDetSB2, {|x| x[2] == (cAliasSDA)->DA_LOCAL } )
				if nPosSB2 == 0
					aadd(aDetSB2, { .T., (cAliasSDA)->DA_LOCAL, 0, 0, 0, 0, 0, 0, 0, (cAliasSDA)->DA_SALDO, 0, "" } )
				else
					aDetSB2[nPosSB2][10] += (cAliasSDA)->DA_SALDO
				endif
				
				if SB1->B1_RASTRO <> "N"
					nPosSB8 := ascan(aDetSB8, {|x| x[2] == (cAliasSDA)->DA_LOCAL .and. x[3] == (cAliasSDA)->DA_LOTECTL } )
					if nPosSB8 == 0
						aadd(aDetSB8, { .T., (cAliasSDA)->DA_LOCAL, (cAliasSDA)->DA_LOTECTL, 0, 0, 0, 0, (cAliasSDA)->DA_SALDO, 0, ""} )
					else	
						aDetSB8[nPosSB8][8] += (cAliasSDA)->DA_SALDO
					endif
				endif

			endif

			(cAliasSDA)->( dbskip() )
		enddo
	endif

#ifdef TOP	
	(cAliasSDA)->( dbclosearea() )
#endif
	
endif

SDA->( restarea( aAmbSDA ) )
restarea( aAmb )
 
return Nil 


/*/{Protheus.doc} BUSCASB9
//Faz a pesquisa e avaliação dos saldos iniciais
@author Marcelo de Paula Benedito
@since 20/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASB9()
Local aAmb, aAmbSB9, dIniMov, dFechto, nI, nTot, nReg, nSldoIni

aAmb := getarea()
aAmbSB9 := SB9->( getarea() )

SB9->( dbsetorder( 1 ) )				// filial + produto + local + data

nReg := 0
nTot := len( aDetSB2 )
oProcesso:SetRegua2( nTot )

dFechto := GetMV("MV_ULMES")

for nI := 1 to len( aDetSB2 )
	oProcesso:IncRegua2("Buscando Saldos Inciais: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
	
	dIniMov := dFechto +1

	if SB9->( dbseek( xfilial("SB9") + SB1->B1_COD + aDetSB2[nI][2] + dtos( dFechto ) ) )
		nSldIni := SB9->B9_QINI
	else
		if SB9->( dbseek( xfilial("SB9") + SB1->B1_COD + aDetSB2[nI][2] + dtos( dIniMov ), .t. ) )
			if SB9->B9_COD == SB1->B1_COD .and. SB9->B9_LOCAL == aDetSB2[nI][2]
				dIniMov := SB9->B9_DATA
				nSldIni := SB9->B9_QINI
			else
				dIniMov := dFechto +1
				nSldIni := 0
			endif
		else
			nSldIni := SB9->B9_QINI
		endif
				
	endif	
	
	aadd( aDetSD3, {.T.,;
					aDetSB2[nI][2],;
					dIniMov,;
					nSldIni,;
					0,;
					0,;
					0,;
					0,;
					0,;
					aDetSB2[nI][3],;
					aDetSB2[nI][11],;
					""} )
next nI

SB9->( restarea( aAmbSB9 ) )
restarea( aAmb )

return Nil


/*/{Protheus.doc} BUSCASD1
//Faz a pesquisa e avaliação das notas de entrada
@author Marcelo de Paula Benedito
@since 20/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASD1()
Local aAmb, AmbSD1, aAmbSF4, cAliasSD1, nTot, nReg, nI, nPosSeq
 
aAmb := getarea() 
aAmbSD1 := SD1->( getarea() )
aAmbSF4 := SF4->( getarea() )

SD1->( dbsetorder( 7 ) )			// filial + produto + local + data digit
SF4->( dbsetorder( 1 ) )			// filial + codigo

for nI := 1 to len( aDetSD3 )

#ifdef TOP	
	cAliasSD1 := GetNextAlias()
	BeginSql Alias cAliasSD1
				column D1_DTDIGIT as date 
		select SD1.D1_FILIAL, SD1.D1_COD, SD1.D1_LOCAL, SD1.D1_DTDIGIT, SD1.D1_TES, SD1.D1_QUANT, SD1.D1_NUMSEQ
		from %Table:SD1% SD1
		inner join %Table:SF4% SF4 on SF4.%NotDel% and SF4.F4_FILIAL = %xFilial:SF4% and SF4.F4_CODIGO = SD1.D1_TES and SF4.F4_ESTOQUE = 'S'       
		where SD1.%NotDel% 
		  and SD1.D1_FILIAL = %xFilial:SD1% 
		  and SD1.D1_COD = %Exp:SB1->B1_COD% 
		  and SD1.D1_LOCAL = %Exp:aDetSD3[nI][2]% 
		  and SD1.D1_DTDIGIT >= %Exp:dtos(aDetSD3[nI][3])%
		order by %Order:SD1%
	EndSql
	nTot := contar(cAliasSD1, "!eof()")
	(cAliasSD1)->( dbgotop( ) )
#else
	cAliasSD1 := "SD1"
	(cAliasSD1)->( dbseek( xfilial("SD1") + SB1->B1_COD + aDetSD3[nI][2] + dtos(aDetSD3[nI][3]), .T.) )
	nTot := 2000
#endif

	if !(cAliasSD1)->( eof() )
		nReg := 0
		
		oProcesso:SetRegua2( nTot )
		
		do while !(cAliasSD1)->( eof() ) .and.;
		 		(cAliasSD1)->D1_FILIAL == xfilial("SD1") .and.;
		 		(cAliasSD1)->D1_COD == SB1->B1_COD .and.;
		 		(cAliasSD1)->D1_LOCAL = aDetSD3[nI][2] .and.;
		 		(cAliasSD1)->D1_DTDIGIT >= aDetSD3[nI][3]
		 		
			oProcesso:IncRegua2("Buscando Notas de Entrada: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
			
			if empty((cAliasSD1)->D1_TES)
				(cAliasSD1)->( dbskip() )
				loop
			endif
			
			if SF4->( dbseek( xfilial("SF4") + (cAliasSD1)->D1_TES ) )
				if SF4->F4_ESTOQUE <> "S"
					(cAliasSD1)->( dbskip() )
					loop
				endif
			else
				(cAliasSD1)->( dbskip() )
				loop
			endif
		
			aDetSD3[nI][5] += (cAliasSD1)->D1_QUANT


			// Movimentos NumSeq
			nPosSeq := ascan( aDetSeq, {|x| x[2] == (cAliasSD1)->D1_LOCAL .and. x[3] == (cAliasSD1)->D1_NUMSEQ .and. x[4] == "E" } )
			if nPosSeq == 0
				aadd(aDetSeq, {.T., (cAliasSD1)->D1_LOCAL, (cAliasSD1)->D1_NUMSEQ, "E", (cAliasSD1)->D1_QUANT, 0, 0, 0, 0, 0, ""} )
			else
				aDetSeq[nPosSeq][5] += (cAliasSD1)->D1_QUANT
			endif


			(cAliasSD1)->( dbskip() )
		enddo
	endif		
			 
#ifdef TOP	
	(cAliasSD1)->( dbclosearea() )
#endif
			 
next nI			

SF4->( restarea( aAmbSF4 ) )
SD1->( restarea( aAmbSD1 ) )
restarea( aAmb )
 
return Nil

 
/*/{Protheus.doc} BUSCASD2
//Faz a pesquisa e avaliação das notas de saida
@author Marcelo de Paula Benedito
@since 20/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASD2()
Local aAmb, aAmbSD2, aAmbSF4, cAliasSD2, nTot, nReg, nI
 
aAmb := getarea() 
aAmbSD2 := SD2->( getarea() )
aAmbSF4 := SF4->( getarea() )

SD2->( dbsetorder( 6 ) )			// filial + produto + local + data digit
SF4->( dbsetorder( 1 ) )			// filial + codigo

for nI := 1 to len( aDetSD3 )

#ifdef TOP	
	cAliasSD2 := GetNextAlias()
	BeginSql Alias cAliasSD2
				column D2_EMISSAO as date 
		select SD2.D2_FILIAL, SD2.D2_COD, SD2.D2_LOCAL, SD2.D2_EMISSAO, SD2.D2_TES, SD2.D2_QUANT, SD2.D2_NUMSEQ
		from %Table:SD2% SD2
		inner join %Table:SF4% SF4 on SF4.%NotDel% and SF4.F4_FILIAL = %xFilial:SF4% and SF4.F4_CODIGO = SD2.D2_TES and SF4.F4_ESTOQUE = 'S'       
		where SD2.%NotDel% 
		  and SD2.D2_FILIAL = %xFilial:SD2% 
		  and SD2.D2_COD = %Exp:SB1->B1_COD% 
		  and SD2.D2_LOCAL = %Exp:aDetSD3[nI][2]% 
		  and SD2.D2_EMISSAO >= %Exp:dtos(aDetSD3[nI][3])%
		order by %Order:SD2%
	EndSql
	nTot := contar(cAliasSD2, "!eof()")
	(cAliasSD2)->( dbgotop( ) )
#else
	cAliasSD2 := "SD2"
	(cAliasSD2)->( dbseek( xfilial("SD2") + SB1->B1_COD + aDetSD3[nI][2] + dtos(aDetSD3[nI][3]), .T.) )
	nTot := 2000
#endif

	if !(cAliasSD2)->( eof() )
		nReg := 0
		
		oProcesso:SetRegua2( nTot )
		
		do while !(cAliasSD2)->( eof() ) .and.;
		 		(cAliasSD2)->D2_FILIAL == xfilial("SD2") .and.;
		 		(cAliasSD2)->D2_COD == SB1->B1_COD .and.;
		 		(cAliasSD2)->D2_LOCAL = aDetSD3[nI][2] .and.;
		 		(cAliasSD2)->D2_EMISSAO >= aDetSD3[nI][3]
		 		
			oProcesso:IncRegua2("Buscando Notas de Saida: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
			
			if empty((cAliasSD2)->D2_TES)
				(cAliasSD2)->( dbskip() )
				loop
			endif
			
			if SF4->( dbseek( xfilial("SF4") + (cAliasSD2)->D2_TES ) )
				if SF4->F4_ESTOQUE <> "S"
					(cAliasSD2)->( dbskip() )
					loop
				endif
			else
				(cAliasSD2)->( dbskip() )
				loop
			endif
			
			aDetSD3[nI][6] += (cAliasSD2)->D2_QUANT

			// Movimentos NumSeq
			nPosSeq := ascan( aDetSeq, {|x| x[2] == (cAliasSD2)->D2_LOCAL .and. x[3] == (cAliasSD2)->D2_NUMSEQ .and. x[4] == "S" } )
			if nPosSeq == 0
				aadd(aDetSeq, {.T., (cAliasSD2)->D2_LOCAL, (cAliasSD2)->D2_NUMSEQ, "S", 0, (cAliasSD2)->D2_QUANT, 0, 0, 0, 0, ""} )
			else
				aDetSeq[nPosSeq][6] += (cAliasSD2)->D2_QUANT
			endif


			(cAliasSD2)->( dbskip() )
		enddo
	endif		
			 
#ifdef TOP	
	(cAliasSD2)->( dbclosearea() )
#endif
			 
next nI			

SF4->( restarea( aAmbSF4 ) )
SD2->( restarea( aAmbSD2 ) )
restarea( aAmb )
 
return Nil


/*/{Protheus.doc} BUSCASD3
//Faz a pesquisa e avaliação dos movimentos internos
@author Marcelo de Paula Benedito
@since 20/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASD3()
Local aAmb, aAmbSD3, cAliasSD3, nTot, nReg, nI
 
aAmb := getarea() 
aAmbSD3 := SD3->( getarea() )

SD3->( dbsetorder( 7 ) )			// filial + produto + local + data digit

for nI := 1 to len( aDetSD3 )

#ifdef TOP	
	cAliasSD3 := GetNextAlias()
	BeginSql Alias cAliasSD3
				column D3_EMISSAO as date 
		select SD3.D3_FILIAL, SD3.D3_COD, SD3.D3_LOCAL, SD3.D3_EMISSAO, SD3.D3_TM, SD3.D3_QUANT, SD3.D3_ESTORNO, SD3.D3_NUMSEQ
		from %Table:SD3% SD3
		where SD3.%NotDel% 
		  and SD3.D3_FILIAL = %xFilial:SD3% 
		  and SD3.D3_COD = %Exp:SB1->B1_COD% 
		  and SD3.D3_LOCAL = %Exp:aDetSD3[nI][2]% 
		  and SD3.D3_EMISSAO >= %Exp:dtos(aDetSD3[nI][3])%
		  and SD3.D3_ESTORNO = ' '
		order by %Order:SD3%
	EndSql
	nTot := contar(cAliasSD3, "!eof()")
	(cAliasSD3)->( dbgotop( ) )
#else
	cAliasSD3 := "SD3"
	(cAliasSD3)->( dbseek( xfilial("SD3") + SB1->B1_COD + aDetSD3[nI][2] + dtos(aDetSD3[nI][3]), .T.) )
	nTot := 2000
#endif

	if !(cAliasSD3)->( eof() )
		nReg := 0
		
		oProcesso:SetRegua2( nTot )
		
		do while !(cAliasSD3)->( eof() ) .and.;
		 		(cAliasSD3)->D3_FILIAL == xfilial("SD3") .and.;
		 		(cAliasSD3)->D3_COD == SB1->B1_COD .and.;
		 		(cAliasSD3)->D3_LOCAL = aDetSD3[nI][2] .and.;
		 		(cAliasSD3)->D3_EMISSAO >= aDetSD3[nI][3]
		 		
			oProcesso:IncRegua2("Buscando Movtos Internos: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
			
			if empty((cAliasSD3)->D3_TM)
				(cAliasSD3)->( dbskip() )
				loop
			endif
			
			if !empty((cAliasSD3)->D3_ESTORNO)
				(cAliasSD3)->( dbskip() )
				loop
			endif

			if (cAliasSD3)->D3_TM < "500"
				aDetSD3[nI][7] += (cAliasSD3)->D3_QUANT
			else
				aDetSD3[nI][8] += (cAliasSD3)->D3_QUANT
			endif

// Movimento NumSeq			
			nPosSeq := ascan( aDetSeq, {|x| x[2] == (cAliasSD3)->D3_LOCAL .and. x[3] == (cAliasSD3)->D3_NUMSEQ .and. x[4] == if( (cAliasSD3)->D3_TM < "500", "E", "S" ) } )
			if nPosSeq == 0
				aadd(aDetSeq, {.T., (cAliasSD3)->D3_LOCAL, (cAliasSD3)->D3_NUMSEQ, if( (cAliasSD3)->D3_TM < "500", "E", "S" ), 0, 0, (cAliasSD3)->D3_QUANT, 0, 0, 0, ""} )
			else
				aDetSeq[nPosSeq][6] += (cAliasSD3)->D3_QUANT
			endif

			(cAliasSD3)->( dbskip() )
		enddo
	endif
	
	aDetSD3[nI][9] := aDetSD3[nI][4] + aDetSD3[nI][5] - aDetSD3[nI][6] + aDetSD3[nI][7] - aDetSD3[nI][8] 		
			 
#ifdef TOP	
	(cAliasSD3)->( dbclosearea() )
#endif
			 
next nI			

SD3->( restarea( aAmbSD3 ) )
restarea( aAmb )
 
return Nil


/*/{Protheus.doc} BUSCASBJ
//Faz a pesquisa e avaliação dos saldos iniciais por lote
@author Marcelo de Paula Benedito
@since 23/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASBJ()
Local aAmb, aAmbSBJ, dIniMov, dFechto, nI, nTot, nReg, nSldoIni

aAmb := getarea()
aAmbSBJ := SBJ->( getarea() )

if SB1->B1_RASTRO <> "N"
	SBJ->( dbsetorder( 2 ) )				// filial + produto + local + lote + data

	nReg := 0
	nTot := len( aDetSB8 )
	oProcesso:SetRegua2( nTot )

	dFechto := GetMV("MV_ULMES")

	for nI := 1 to len( aDetSB8 )
		oProcesso:IncRegua2("Buscando Saldos Inciais: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
	
		dIniMov := dFechto +1

		if SBJ->( dbseek( xfilial("SBJ") + SB1->B1_COD + aDetSB8[nI][2] + aDetSB8[nI][3] + dtos( dFechto ) ) )
			nSldIni := SBJ->BJ_QINI
		else
			if SBJ->( dbseek( xfilial("SBJ") + SB1->B1_COD + aDetSB8[nI][2] + aDetSB8[nI][3] + dtos( dIniMov ), .t. ) )
				if SBJ->BJ_COD == SB1->B1_COD .and. SBJ->BJ_LOCAL == aDetSB8[nI][2] .and. SBJ->BJ_LOTECTL == aDetSB8[nI][3]
					dIniMov := SBJ->BJ_DATA
					nSldIni := SBJ->BJ_QINI
				else
					dIniMov := dFechto +1
					nSldIni := 0
				endif
			else
				nSldIni := 0
			endif
				
		endif	
	
		aadd( aDetSD5, {.T.,;
						dIniMov,;
						aDetSB8[nI][2],;
						aDetSB8[nI][3],;
						nSldIni,;
						0,;
						0,;
						0,;
						0,;
						0,;
						aDetSB8[nI][4],;
						aDetSB8[nI][9],;
						""} )
	next nI
else
	aadd( aDetSD5, {.T.,;
					"",;
					"",;
					"",;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					""} )
endif

SBJ->( restarea( aAmbSBJ ) )
restarea( aAmb )

return Nil


/*/{Protheus.doc} BUSCASD5
//Faz a pesquisa e avaliação dos movimentos internos por lote
@author Marcelo de Paula Benedito
@since 23/01/2017
@version 1.0
@return Nenhum, Semper nil                                          
@type function
/*/
Static Function BUSCASD5()
Local aAmb, aAmbSD5, cAliasSD5, nTot, nReg, nI
 
aAmb := getarea() 
aAmbSD5 := SD5->( getarea() )

if SB1->B1_RASTRO <> "N"

	SD5->( dbsetorder( 2 ) )			// filial + produto + local + lote

	for nI := 1 to len( aDetSD5 )

#ifdef TOP	
		cAliasSD5 := GetNextAlias()
		BeginSql Alias cAliasSD5
				column D5_DATA as date 
				select SD5.D5_FILIAL, SD5.D5_PRODUTO, SD5.D5_LOCAL, SD5.D5_LOTECTL, SD5.D5_DATA, SD5.D5_ORIGLAN, SD5.D5_QUANT, SD5.D5_ESTORNO, SD5.D5_DOC, SD5.D5_SERIE, SD5.D5_CLIFOR, SD5.D5_LOJA, SD5.D5_NUMSEQ
				from %Table:SD5% SD5
				where SD5.%NotDel% 
				and SD5.D5_FILIAL = %xFilial:SD5% 
				and SD5.D5_PRODUTO = %Exp:SB1->B1_COD% 
				and SD5.D5_LOCAL = %Exp:aDetSD5[nI][3]% 
				and SD5.D5_LOTECTL = %Exp:aDetSD5[nI][4]% 
				and SD5.D5_DATA >= %Exp:dtos(aDetSD5[nI][2])%
				and SD5.D5_ESTORNO = ' '
				order by %Order:SD5%
		EndSql
		nTot := contar(cAliasSD5, "!eof()")
		(cAliasSD5)->( dbgotop( ) )
#else
		cAliasSD5 := "SD5"
		(cAliasSD5)->( dbseek( xfilial("SD5") + SB1->B1_COD + aDetSD5[nI][2] + aDetSD5[nI][3], .T.) )
		nTot := 2000
#endif

		if !(cAliasSD5)->( eof() )
			nReg := 0
		
			oProcesso:SetRegua2( nTot )
		
			do while !(cAliasSD5)->( eof() ) .and.;
		 			(cAliasSD5)->D5_FILIAL == xfilial("SD5") .and.;
		 			(cAliasSD5)->D5_PRODUTO == SB1->B1_COD .and.;
		 			(cAliasSD5)->D5_LOCAL = aDetSD5[nI][3] .and.;
		 			(cAliasSD5)->D5_LOTECTL = aDetSD5[nI][4]
		 		
		 		oProcesso:IncRegua2("Buscando Movtos Internos: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
			
				if (cAliasSD5)->D5_DATA < aDetSD5[nI][2]
					(cAliasSD5)->( dbskip() )
					loop
				endif
			
				if !empty( (cAliasSD5)->D5_ESTORNO )
					(cAliasSD5)->( dbskip() )
					loop
				endif
			
				if !empty( (cAliasSD5)->D5_CLIFOR ) 
					if (cAliasSD5)->D5_ORIGLAN < "500"
						aDetSD5[nI][6] += (cAliasSD5)->D5_QUANT
					else
						aDetSD5[nI][7] += (cAliasSD5)->D5_QUANT
					endif
				else
					if (cAliasSD5)->D5_ORIGLAN < "500"
						aDetSD5[nI][8] += (cAliasSD5)->D5_QUANT
					else
						aDetSD5[nI][9] += (cAliasSD5)->D5_QUANT
					endif
				endif


				(cAliasSD5)->( dbskip() )
			enddo
		endif
	
		aDetSD5[nI][10] := aDetSD5[nI][5] + aDetSD5[nI][6] - aDetSD5[nI][7] + aDetSD5[nI][8] - aDetSD5[nI][9] 		
			 
#ifdef TOP	
		(cAliasSD5)->( dbclosearea() )
#endif
			 
	next nI			
endif

SD5->( restarea( aAmbSD5 ) )
restarea( aAmb )
 
return Nil


/*/{Protheus.doc} BUSCASBK
//Faz a pesquisa e avaliação dos saldos iniciais por endereço
@author Marcelo de Paula Benedito
@since 23/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASBK()
Local aAmb, aAmbSBK, dIniMov, dFechto, nI, nTot, nReg, nSldoIni

aAmb := getarea()
aAmbSBK := SBK->( getarea() )

if SB1->B1_LOCALIZ = "S"
	SBK->( dbsetorder( 2 ) )				// filial + produto + local + lote + localiz + num serie + data

	nReg := 0
	nTot := len( aDetSBF )
	oProcesso:SetRegua2( nTot )

	dFechto := GetMV("MV_ULMES")

	for nI := 1 to len( aDetSBF )
		oProcesso:IncRegua2("Buscando Saldos Inciais: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )
	
		dIniMov := dFechto +1

		if SBK->( dbseek( xfilial("SBK") + SB1->B1_COD + aDetSBF[nI][2] + aDetSBF[nI][3] + aDetSBF[nI][4] + space( len( SBK->BK_NUMSERI ) ) + dtos( dFechto ) ) )
			nSldIni := SBK->BK_QINI
		else
			if SBK->( dbseek( xfilial("SBK") + SB1->B1_COD + aDetSBF[nI][2] + aDetSBF[nI][3] + aDetSBF[nI][4] + space( len( SBK->BK_NUMSERI ) ) + dtos( dIniMov ), .t. ) )
				if SBK->BJ_COD == SB1->B1_COD .and. SBK->BJ_LOCAL == aDetSBF[nI][2] .and. SBJ->BJ_LOTECTL == aDetSBF[nI][3] .and. SBJ->BJ_LOCALIZ == aDetSBF[nI][4] 
					dIniMov := SBK->BK_DATA
					nSldIni := SBK->BK_QINI
				else
					dIniMov := dFechto +1
					nSldIni := 0
				endif
			else
				nSldIni := 0
			endif
		endif	
	
		aadd( aDetSDB, {.T.,;
						dIniMov,;
						aDetSBF[nI][2],;
						aDetSBF[nI][3],;
						aDetSBF[nI][4],;
						nSldIni,;
						0,;
						0,;
						0,;
						0,;
						0,;
						aDetSBF[nI][5],;
						aDetSBF[nI][6],;
						""} )
	next nI
else
	aadd( aDetSDB, {.T.,;
					"",;
					"",;
					"",;
					"",;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					0,;
					""} )
endif


SBK->( restarea( aAmbSBK ) )
restarea( aAmb )

return Nil


/*/{Protheus.doc} BUSCASDB
//Faz a pesquisa e avaliação dos movimentos internos por endereço
@author Marcelo de Paula Benedito
@since 23/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function BUSCASDB()
Local aAmb, aAmbSDb, cAliasSDB, nTot, nReg, nI
 
aAmb := getarea() 
aAmbSDB := SDB->( getarea() )

if SB1->B1_LOCALIZ <> "N"

	SDB->( dbsetorder( 2 ) )			// filial + produto + local + lote + sublote + num serie + endereço

	for nI := 1 to len( aDetSDB )

#ifdef TOP	
		cAliasSDB := GetNextAlias()
		BeginSql Alias cAliasSDB
				column DB_DATA as date 
				select SDB.DB_FILIAL, SDB.DB_PRODUTO, SDB.DB_LOCAL, SDB.DB_LOTECTL, SDB.DB_LOCALIZ, SDB.DB_DATA, SDB.DB_TM, SDB.DB_QUANT, SDB.DB_ESTORNO, SDB.DB_DOC, SDB.DB_SERIE, SDB.DB_CLIFOR, SDB.DB_LOJA, SDB.DB_NUMSEQ
				from %Table:SDB% SDB
				where SDB.%NotDel% 
				and SDB.DB_FILIAL = %xFilial:SDB% 
				and SDB.DB_PRODUTO = %Exp:SB1->B1_COD% 
				and SDB.DB_LOCAL = %Exp:aDetSDB[nI][3]% 
				and SDB.DB_LOTECTL = %Exp:aDetSDB[nI][4]% 
				and SDB.DB_LOCALIZ = %Exp:aDetSDB[nI][5]% 
				and SDB.DB_DATA >= %Exp:dtos(aDetSDB[nI][2])%
				and SDB.DB_ESTORNO = ' '
				order by %Order:SDB%
		EndSql
		nTot := contar(cAliasSDB, "!eof()")
		(cAliasSDB)->( dbgotop( ) )
#else
		cAliasSDB := "SDB"
		(cAliasSDB)->( dbseek( xfilial("SDB") + SB1->B1_COD + aDetSDB[nI][3] + aDetSDB[nI][4] + space( len( SDB->DB_NULOTE ) ) + space( len( SDB->DB_NUSERI ) ) + aDetSDB[nI][5], .T.) )
		nTot := 2000
#endif

		if !(cAliasSDB)->( eof() )
			nReg := 0
		
			oProcesso:SetRegua2( nTot )
		
			do while !(cAliasSDB)->( eof() ) .and.;
		 			(cAliasSDB)->DB_FILIAL == xfilial("SDB") .and.;
		 			(cAliasSDB)->DB_PRODUTO == SB1->B1_COD .and.;
		 			(cAliasSDB)->DB_LOCAL = aDetSDB[nI][3] .and.;
		 			(cAliasSDB)->DB_LOTECTL = aDetSDB[nI][4] .and.;
		 			(cAliasSDB)->DB_LOCALIZ = aDetSDB[nI][5]

				if (cAliasSDB)->DB_DATA < aDetSDB[nI][2]
					(cAliasSDB)->( dbskip() )
					loop
				endif
				
				if !empty( (cAliasSDB)->DB_ESTORNO )
					(cAliasSDB)->( dbskip() )
					loop
				endif
			
				if !empty( (cAliasSDB)->DB_CLIFOR ) 
					if (cAliasSDB)->DB_TM < "500"
						aDetSDB[nI][7] += (cAliasSDB)->DB_QUANT
					else
						aDetSDB[nI][8] += (cAliasSDB)->DB_QUANT
					endif
				else
					if (cAliasSDB)->DB_TM < "500"
						aDetSDB[nI][9] += (cAliasSDB)->DB_QUANT
					else
						aDetSDB[nI][10] += (cAliasSDB)->DB_QUANT
					endif
				endif


				(cAliasSDB)->( dbskip() )
			enddo
		endif
	
		aDetSDB[nI][11] := aDetSDB[nI][6] + aDetSDB[nI][7] - aDetSDB[nI][8] + aDetSDB[nI][9] - aDetSDB[nI][10] 		
			 
#ifdef TOP	
		(cAliasSDB)->( dbclosearea() )
#endif
			 
	next nI			
endif
SDB->( restarea( aAmbSDB ) )
restarea( aAmb )
 
return Nil


/*/{Protheus.doc} BuscaNSeq
Faz a avaliação dos movimentos de numseq para verificar a integridade das tabelas de movimento
@author m.benedito
@version 1.0
@return Nenhum, Sempre nil
@type function
@since 31/01/2017
/*/
Static Function BuscaNSeq()
Local aAmb, aAmbSD5, aAmbSDA, aAmbSDB, cAliasSD5, cAliasSDA, cAliasSDB, nTot, nReg, nI, cLocaisQry, cLocais, dFechto, lQuery
 
aAmb := getarea() 
aAmbSD5 := SD5->( getarea() )
aAmbSDA := SDA->( getarea() )
aAmbSDB := SDB->( getarea() )

SD5->( dbsetorder( 2 ) )			// filial + produto + local + lote
SDA->( dbsetorder( 2 ) )			// filial + produto + local + lote + numlote + prioridade + endereço
SDB->( dbsetorder( 2 ) )			// filial + produto + local + lote + sublote + num serie + endereço

dFechto := GetMV("MV_ULMES")
#ifdef TOP	
	lQuery := .t.
#else
	lQuery := .f.
#endif
cLocaisQry := ""
cLocais := ""

if SB1->B1_RASTRO <> "N" .or. SB1->B1_LOCALIZ <> "N"
	for nI := 1 to len( aDetSB2 )
		cLocaisQry += aDetSB2[nI][2] + "', '"  
		cLocais += aDetSB2[nI][2] + "/"  
	next nI
	
	if lQuery
		cAliasSD5 := GetNextAlias()
		BeginSql Alias cAliasSD5
				column D5_DATA as date 
			select SD5.D5_FILIAL, SD5.D5_PRODUTO, SD5.D5_LOCAL, SD5.D5_LOTECTL, SD5.D5_DATA, SD5.D5_ORIGLAN, SD5.D5_QUANT, SD5.D5_ESTORNO, SD5.D5_DOC, SD5.D5_SERIE, SD5.D5_CLIFOR, SD5.D5_LOJA, SD5.D5_NUMSEQ
			from %Table:SD5% SD5
			where SD5.%NotDel% 
			and SD5.D5_FILIAL = %xFilial:SD5% 
			and SD5.D5_PRODUTO = %Exp:SB1->B1_COD% 
			and SD5.D5_LOCAL in ( %Exp:cLocaisQry% ) 
			and SD5.D5_DATA >= %Exp:dtos(dFechto)%
			and SD5.D5_ESTORNO = ' '
			order by %Order:SD5%
		EndSql
		nTot := contar(cAliasSD5, "!eof()")
		(cAliasSD5)->( dbgotop( ) )
		

		cAliasSDA := GetNextAlias()
		BeginSql Alias cAliasSDA
				column DA_DATA as date 
			select *
			from %Table:SDA% SDA
			where SDA.%NotDel% 
			and SDA.DA_FILIAL = %xFilial:SDA% 
			and SDA.DA_PRODUTO = %Exp:SB1->B1_COD% 
			and SDA.DA_SALDO <> 0 
			and SDA.DA_LOCAL in ( %Exp:cLocaisQry% )   
			and SDA.DA_DATA >= %Exp:dtos(dFechto)%
			order by %Order:SDA%
		EndSql
		nTot += contar(cAliasSDA, "!eof()")
		(cAliasSDA)->( dbgotop( ) )
		

		cAliasSDB := GetNextAlias()
		BeginSql Alias cAliasSDB
				column DB_DATA as date 
			select SDB.DB_FILIAL, SDB.DB_PRODUTO, SDB.DB_LOCAL, SDB.DB_LOTECTL, SDB.DB_LOCALIZ, SDB.DB_DATA, SDB.DB_TM, SDB.DB_QUANT, SDB.DB_ESTORNO, SDB.DB_DOC, SDB.DB_SERIE, SDB.DB_CLIFOR, SDB.DB_LOJA, SDB.DB_NUMSEQ
			from %Table:SDB% SDB
			where SDB.%NotDel% 
			and SDB.DB_FILIAL = %xFilial:SDB% 
			and SDB.DB_PRODUTO = %Exp:SB1->B1_COD% 
			and SDB.DB_LOCAL in ( %Exp:cLocaisQry% ) 
			and SDB.DB_DATA >= %Exp:dtos(dFechto)%
			and SDB.DB_ESTORNO = ' '
			order by %Order:SDB%
		EndSql
		nTot += contar(cAliasSDB, "!eof()")
		(cAliasSDB)->( dbgotop( ) )

	else
		cAliasSD5 := "SD5"
		(cAliasSD5)->( dbseek( xfilial("SD5") + SB1->B1_COD, .T.) )

		cAliasSDA := "SDA"
		(cAliasSDA)->( dbseek( xfilial("SDA") + SB1->B1_COD, .T.) )

		cAliasSDB := "SDB"
		(cAliasSDB)->( dbseek( xfilial("SDB") + SB1->B1_COD, .T.) )
		nTot := 6000

	endif

	nReg := 0
	if !(cAliasSD5)->( eof() )
		oProcesso:SetRegua2( nTot )
		do while !(cAliasSD5)->( eof() ) .and. (cAliasSD5)->D5_FILIAL == xfilial("SD5") .and. (cAliasSD5)->D5_PRODUTO == SB1->B1_COD
	 		oProcesso:IncRegua2("Avaliando NumSeq: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )

			if !( (cAliasSD5)->D5_LOCAL $ cLocais )
				(cAliasSD5)->( dbskip() )
				loop
			endif
			
			if ( (cAliasSD5)->D5_DATA <= dFechto )
				(cAliasSD5)->( dbskip() )
				loop
			endif
				
			if !( (cAliasSD5)->D5_ESTORNO == ' ' )
				(cAliasSD5)->( dbskip() )
				loop
			endif
		
// Movimento NumSeq			
			nPosSeq := ascan( aDetSeq, {|x| x[2] == (cAliasSD5)->D5_LOCAL .and. x[3] == (cAliasSD5)->D5_NUMSEQ .and. x[4] == if( (cAliasSD5)->D5_ORIGLAN < "500", "E", "S" ) } )
			if nPosSeq == 0
				aadd(aDetSeq, {.T., (cAliasSD5)->D5_LOCAL, (cAliasSD5)->D5_NUMSEQ, if( (cAliasSD5)->D5_ORIGLAN < "500", "E", "S" ), 0, 0, 0, (cAliasSD5)->D5_QUANT, 0, 0, ""} )
			else
				aDetSeq[nPosSeq][8] += (cAliasSD5)->D5_QUANT
			endif

			(cAliasSD5)->( dbskip() )
		enddo
	endif 		

	if !(cAliasSDA)->( eof() )
		do while !(cAliasSDA)->( eof() ) .and. (cAliasSDA)->DA_FILIAL == xfilial("SDA") .and. (cAliasSDA)->DA_PRODUTO == SB1->B1_COD
	 		oProcesso:IncRegua2("Avaliando NumSeq: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )

			if !( (cAliasSDA)->DA_LOCAL $ cLocais )
				(cAliasSDA)->( dbskip() )
				loop
			endif
			
			if ( (cAliasSDA)->DA_DATA <= dFechto )
				(cAliasSDA)->( dbskip() )
				loop
			endif
				
			if !( (cAliasSDA)->DA_ESTORNO == ' ' )
				(cAliasSDA)->( dbskip() )
				loop
			endif
		
// Movimentos NumSeq
			nPosSeq := ascan( aDetSeq, {|x| x[2] == (cAliasSDA)->DA_LOCAL .and. x[3] == (cAliasSDA)->DA_NUMSEQ .and. x[4] == "E" } )
			if nPosSeq == 0
				aadd(aDetSeq, {.T., (cAliasSDA)->DA_LOCAL, (cAliasSDA)->DA_NUMSEQ, "E", 0, 0, 0, 0, (cAliasSDA)->DA_SALDO, 0, ""} )
			else
				aDetSeq[nPosSeq][9] += (cAliasSDA)->DA_SALDO
			endif

			(cAliasSDA)->( dbskip() )
		enddo
	endif 		

	if !(cAliasSDB)->( eof() )
		do while !(cAliasSDB)->( eof() ) .and. (cAliasSDB)->DB_FILIAL == xfilial("SDB") .and. (cAliasSDB)->DB_PRODUTO == SB1->B1_COD
	 		oProcesso:IncRegua2("Avaliando NumSeq: " + str(++nReg, 5) + " / " + str( nTot, 5 ) )

			if !( (cAliasSDB)->DB_LOCAL $ cLocais )
				(cAliasSDB)->( dbskip() )
				loop
			endif
			
			if ( (cAliasSDB)->DB_DATA <= dFechto )
				(cAliasSDB)->( dbskip() )
				loop
			endif
				
			if !( (cAliasSDB)->DB_ESTORNO == ' ' )
				(cAliasSDB)->( dbskip() )
				loop
			endif
		
// Movimento NumSeq			
			nPosSeq := ascan( aDetSeq, {|x| x[2] == (cAliasSDB)->DB_LOCAL .and. x[3] == (cAliasSDB)->DB_NUMSEQ .and. x[4] == if( (cAliasSDB)->DB_TM < "500", "E", "S" ) } )
			if nPosSeq == 0
				aadd(aDetSeq, {.T., (cAliasSDB)->DB_LOCAL, (cAliasSDB)->DB_NUMSEQ, if( (cAliasSDB)->DB_TM < "500", "E", "S" ), 0, 0, 0, 0, 0, (cAliasSDB)->DB_QUANT, ""} )
			else
				aDetSeq[nPosSeq][10] += (cAliasSDB)->DB_QUANT
			endif

			(cAliasSDB)->( dbskip() )
		enddo
	endif 		

	if lQuery	
		(cAliasSD5)->( dbclosearea() )
		(cAliasSDA)->( dbclosearea() )
		(cAliasSDB)->( dbclosearea() )
	endif

endif

SDB->( restarea( aAmbSDB ) )
SDA->( restarea( aAmbSDA ) )
SD5->( restarea( aAmbSD5 ) )
restarea( aAmb ) 

return Nil


/*/{Protheus.doc} AVALFINAL
//Faz a avaliação dos arrays encontrados com estoques
@author Marcelo de Paula Benedito
@since 20/01/2017
@version 1.0
@return Nenhum, Semper nil
@type function
/*/
Static Function AVALFINAL()
Local nTot, nReg, nI, lPrimVez 

nTot := len( aDetSB2 ) + len( aDetSB8 ) + len( aDetSBF ) + len( aDetSD3 ) + len( aDetSD5 ) + len( aDetSDB ) + len( aDetSeq )
oProcesso:SetRegua2( nTot )

aDetSB2 := asort(aDetSB2, , , {|x, y| x[2] < y[2] } )
aDetSB8 := asort(aDetSB8, , , {|x, y| x[2] + x[3] < y[2] + y[3] } )
aDetSBF := asort(aDetSBF, , , {|x, y| x[2] + x[3] + x[4] < y[2] + y[3] + y[4] } )

aDetSD3 := asort(aDetSD3, , , {|x, y| x[2] < y[2] } )
aDetSD5 := asort(aDetSD5, , , {|x, y| x[3] + x[4] < y[3] + y[4] } )
aDetSDB := asort(aDetSDB, , , {|x, y| x[3] + x[4] + x[5] < y[3] + y[4] + y[5] } )

aDetSeq := asort(aDetSeq, , , {|x, y| x[2] + x[3] + x[4] < y[2] + y[3] + y[4] } )

//              1  2       3            4             5            6            7             8            9            10            11
//aCabAlm  := {"", "Almx", "SB2 Saldo", "SB2 AClass", "SB2 Empen", "SB8 Saldo", "SB8 AClass", "SB8 Empen", "SBF Saldo", "SDA AClass", "CalcEst" }
for nI := 1 to len( aDetSB2 )
	lPrimVez := .t.
	
	oProcesso:IncRegua2( "Avaliando Saldos")

// B2_QATU x B8_SALDO
	if SB1->B1_RASTRO <> 'N'
		if aDetSB2[nI][3] <> aDetSB2[nI][6] 
			aDetSB2[nI][1] := .F.
			if lPrimVez 
			aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB2[nI][12] += "   SB2 x SB8" 
		endif
	endif

// B2_QATU - B2_QACLASS X BF_QUANT	
	if SB1->B1_LOCALIZ <> "N"
		if ( aDetSB2[nI][3] - aDetSB2[nI][4] ) <> aDetSB2[nI][9]	 
			aDetSB2[nI][1] := .F.
			if lPrimVez 
				aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB2[nI][12] += "   SB2 x SBF" 
		endif
	endif
	
// B2_QACLASS x SDA	
	if aDetSB2[nI][4] <> aDetSB2[nI][10]					 
		aDetSB2[nI][1] := .F.
		if lPrimVez 
			aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
			lPrimvez := .f.
		endif 
		aDetSB2[nI][12] += "   B2_QACLASS x SDA"
	endif

// B2_QACLASS x B8_QACLASS
	if SB1->B1_RASTRO <> 'N'
		if aDetSB2[nI][4] <> aDetSB2[nI][7] 
			aDetSB2[nI][1] := .F.
			if lPrimVez 
			aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB2[nI][12] += "   B2_QACLASS x B8_QACLASS"
		endif
	endif

// B8_QACLASS x SDA
	if SB1->B1_RASTRO <> 'N'
		if aDetSB2[nI][7] <> aDetSB2[nI][10] 
			aDetSB2[nI][1] := .F.
			if lPrimVez 
				aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB2[nI][12] += "   B8_QACLASS x SDA"
		endif
	endif
	
// B2_QATU x CalcEst
	if aDetSB2[nI][3] <> aDetSB2[nI][11] 
		aDetSB2[nI][1] := .F.
		if lPrimVez 
			aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
			lPrimvez := .f.
		endif 
		aDetSB2[nI][12] += "   SB2 x CalcEst"
	endif

// B8_SALDO x CalcEst
	if SB1->B1_RASTRO <> 'N'
		if aDetSB2[nI][6] <> aDetSB2[nI][11]
			aDetSB2[nI][1] := .F.
			if lPrimVez 
				aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB2[nI][12] += "   SB8 x CalcEst"
		endif
	endif

// B2 NEGATIVO
	if aDetSB2[nI][3] < 0
		aDetSB2[nI][1] := .F.
		if lPrimVez 
			aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
			lPrimvez := .f.
		endif 
		aDetSB2[nI][12] += "   *SB2 NEGATIVO*"
	endif
		
// B8_NEGATIVO
	if SB1->B1_RASTRO <> 'N'
		if aDetSB2[nI][6] < 0
			aDetSB2[nI][1] := .F.
			if lPrimVez 
				aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB2[nI][12] += "   *SB8 NEGATIVO*"
		endif
	endif
	 
// BF_NEGATIVO
	if SB1->B1_LOCALIZ <> 'N'
		if aDetSB2[nI][9] < 0
			aDetSB2[nI][1] := .F.
			if lPrimVez 
				aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB2[nI][12] += "   *SBF NEGATIVO*"
		endif
	endif
	
	if aDetSB2[nI][10] < 0
		aDetSB2[nI][1] := .F.
		if lPrimVez 
			aDetSB2[nI][12] := "Diferenças Alm " + aDetSb2[nI][2] + ":" 
			lPrimvez := .f.
		endif 
		aDetSB2[nI][12] += "   *SDA NEGATIVO*"
	endif

	if aDetSB2[nI][1]
		aDetSB2[nI][12] += "Almoxarifado Ok!"
	endif
next nI

//              1  2       3          4            5             6            7            8             9
//aCabLot  := {"", "Almx", "LoteCtl", "SB8 Saldo", "SB8 AClass", "SB8 Empen", "SBF Saldo", "SDA AClass", "CalcEstL" }
for nI := 1 to len( aDetSB8 )
	if SB1->B1_RASTRO <> "N"
		lPrimVez := .t.
		oProcesso:IncRegua2( "Avaliando Saldos")

// B8_SALDO x BF_QUANT		
		if SB1->B1_LOCALIZ <> "N"
			if aDetSB8[nI][4] - aDetSB8[nI][5] <> aDetSB8[nI][7]
				aDetSB8[nI][1] := .F.
				if lPrimVez 
					aDetSB8[nI][10] := "Diferenças Alm " + aDetSb8[nI][2] + "/Lote " + aDetSb8[nI][3] + ":" 
					lPrimvez := .f.
				endif 
				aDetSB8[nI][10] += "   SB8 x SBF"
			endif
		endif
		   
// B8_SALDO x CalcEst		
		if aDetSB8[nI][4] <> aDetSB8[nI][9]
			aDetSB8[nI][1] := .F.
			if lPrimVez 
				aDetSB8[nI][10] := "Diferenças Alm " + aDetSb8[nI][2] + "/Lote " + aDetSb8[nI][3] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB8[nI][10] += "   SB8 x CalcEstL"
		endif

// B8_QACLASS x SDA		
		if aDetSB8[nI][5] <> aDetSB8[nI][8]
			aDetSB8[nI][1] := .F.
			if lPrimVez 
				aDetSB8[nI][10] := "Diferenças Alm " + aDetSb8[nI][2] + "/Lote " + aDetSb8[nI][3] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB8[nI][10] += "   B8_QACLASS x SDA"
		endif
		
// B8 NEGATIVO	
		if aDetSB8[nI][4] < 0
			aDetSB8[nI][1] := .F.
			if lPrimVez 
				aDetSB8[nI][10] := "Diferenças Alm " + aDetSb8[nI][2] + "/Lote " + aDetSb8[nI][3] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB8[nI][10] += "   *SB8 NEGATIVO*"
		endif
			
// BF NEGATIVO	
		if SB1->B1_LOCALIZ <> "N"
			if aDetSB8[nI][7] < 0
				aDetSB8[nI][1] := .F.
				if lPrimVez 
					aDetSB8[nI][10] := "Diferenças Alm " + aDetSb8[nI][2] + "/Lote " + aDetSb8[nI][3] + ":" 
					lPrimvez := .f.
				endif 
				aDetSB8[nI][10] += "   *SBF NEGATIVO*"
			endif
		endif

// DA NEGATIVO	
		if aDetSB8[nI][8] < 0
			aDetSB8[nI][1] := .F.
			if lPrimVez 
				aDetSB8[nI][10] := "Diferenças Alm " + aDetSb8[nI][2] + "/Lote " + aDetSb8[nI][3] + ":" 
				lPrimvez := .f.
			endif 
			aDetSB8[nI][10] += "   *SDA NEGATIVO*"
		endif
		
		if aDetSB8[nI][1]
			aDetSB8[nI][10] += "Lote Ok!"
		endif
	else
		aDetSB8[1][10] := "Controle de Rastreabilidade não habilitado para este prdouto!"
	endif
next nI
	

//              1  2       3          4           5            6
//aCabEnd  := {"", "Almx", "LoteCtl", "Endereço", "SBF Saldo", "CalcEstL" }
for nI := 1 to len( aDetSBF )
	lPrimVez := .t.
	oProcesso:IncRegua2( "Avaliando Saldos")

	if SB1->B1_LOCALIZ <> "N"
// BF x CalcEstL
		if aDetSBF[nI][5] <> aDetSBF[nI][6]
			aDetSBF[nI][1] := .F.
			if lPrimVez 
				aDetSB8[nI][10] := "Diferenças Alm " + aDetSbF[nI][2] + "/Lote " + aDetSbF[nI][3] + " /Endereço " + alltrim(aDetSbF[nI][4]) + ":"   
				lPrimvez := .f.
			endif 
			aDetSB8[nI][7] += "   SBF x CalcEstL"
		endif

// BF NEGATIVO
		if aDetSBF[nI][5] < 0
			aDetSBF[nI][1] := .F.
			if lPrimVez 
				aDetSB8[nI][10] := "Diferenças Alm " + aDetSbF[nI][2] + "/Lote " + aDetSbF[nI][3] + " /Endereço " + alltrim(aDetSbF[nI][4]) + ":"   
				lPrimvez := .f.
			endif 
			aDetSB8[nI][7] += "   *SBF NEGATIVO*"
		endif
		
		if aDetSBF[nI][1]
			aDetSBF[nI][7] += "Endereço Ok!"
		endif
	else
		aDetSBF[1][7] := "Controle de Endereçamento não habilitado para este prdouto!"
	endif
next nI


//aCabSD3  := {"", "Almx", "Dt Inicio", "SB9 QIni", "+ NFEnt SD1", "- NFSai SD2", "+ IntDev SD3", "- IntReq SD3", "= Sld Calc", "SldAtu SB2", "CalcEst" }
for nI := 1 to len( aDetSD3 )
	lPrimVez := .t.
	oProcesso:IncRegua2( "Avaliando Saldos")

// kardex x B2_QATU
	if ( aDetSD3[nI][9] <> aDetSD3[nI][10] )
		aDetSD3[nI][1] := .F.
		if lPrimVez 
			aDetSD3[nI][12] := "Kardex Alm " + aDetSD3[nI][2] + ":"   
			lPrimvez := .f.
		endif 
		aDetSD3[nI][12] += "   Kardex x SB2"
	endif
	
// B2_QATU x CalcEst
	if ( aDetSD3[nI][10] <> aDetSD3[nI][11] )
		aDetSD3[nI][1] := .F.
		if lPrimVez 
			aDetSD3[nI][12] := "Kardex Alm " + aDetSD3[nI][2] + ":"   
			lPrimvez := .f.
		endif 
		aDetSD3[nI][12] += "   SB2 x CalcEst"
	endif 
	
	if ( aDetSD3[nI][9] <> aDetSD3[nI][11] )
		aDetSD3[nI][1] := .F.
		if lPrimVez 
			aDetSD3[nI][12] := "Kardex Alm " + aDetSD3[nI][2] + ":"   
			lPrimvez := .f.
		endif 
		aDetSD3[nI][12] += "   Kardex x CalcEst"
	endif

	if aDetSD3[nI][1]
		aDetSD3[nI][12] += "Kardex por Almoxarifado Ok!"
	endif
next nI


//aCabSD5  := {"", "Dt Inicio", "Almx", "Lote", "SBJ QIni", "+ NFEnt", "- NFSai", "+ IntDev", "- IntReq", "= Sld Calc", "SldAtu SB8", "CalcEstL" }
for nI := 1 to len( aDetSD5 )
	lPrimVez := .t.
	oProcesso:IncRegua2( "Avaliando Saldos")

	if SB1->B1_RASTRO <> "N"
		if ( aDetSD5[nI][10] <> aDetSD5[nI][11] )
			aDetSD5[nI][1] := .F.
			if lPrimVez 
				aDetSD5[nI][13] := "Kardex Alm " + aDetSD5[nI][3] + " /Lote " + aDetSD5[nI][4] + ":"   
				lPrimvez := .f.
			endif 
			aDetSD5[nI][13] += "   Kardex x SB8"
		endif
		
		if ( aDetSD5[nI][11] <> aDetSD5[nI][12] )
			aDetSD5[nI][1] := .F.
			if lPrimVez 
				aDetSD5[nI][13] := "Kardex Alm " + aDetSD5[nI][3] + " /Lote " + aDetSD5[nI][4] + ":"   
				lPrimvez := .f.
			endif 
			aDetSD5[nI][13] += "   SB8 x CalcEstL"
		endif
	
		if ( aDetSD5[nI][10] <> aDetSD5[nI][12] )
			aDetSD5[nI][1] := .F.
			if lPrimVez 
				aDetSD5[nI][13] := "Kardex Alm " + aDetSD5[nI][3] + " /Lote " + aDetSD5[nI][4] + ":"   
				lPrimvez := .f.
			endif 
			aDetSD5[nI][13] += "   Kardex x CalcEstL"
		endif

		if aDetSD5[nI][1]
			aDetSD5[nI][13] += "Kardex por Lotes Ok!"
		endif
	else
		aDetSD5[1][13] := "Controle de Rastreabilidade não habilitado para este prdouto!"
	endif
next nI

//aCabSDB  := {"", "Dt Inicio", "Almx", "Lote", "Endereço", "SBK QIni", "+ NFEnt", "- NFSai", "+ IntDev", "- IntReq", "= Sld Calc", "SldAtu SBF", "CalcEstL" }
for nI := 1 to len( aDetSDB )
	lPrimVez := .t.
	oProcesso:IncRegua2( "Avaliando Saldos")

	if SB1->B1_LOCALIZ <> "N"
		if ( aDetSDB[nI][11] <> aDetSDB[nI][12] )
			aDetSDB[nI][1] := .F.
			if lPrimVez 
				aDetSDB[nI][14] := "Kardex Alm " + aDetSDB[nI][3] + " /Lote " + aDetSDB[nI][4] + " /Endereço " + aDetSDB[nI][5] + ":"   
				lPrimvez := .f.
			endif 
			aDetSDB[nI][14] += "   Kardex x SBF"
		endif

		if ( aDetSDB[nI][12] <> aDetSDB[nI][13] )
			aDetSDB[nI][1] := .F.
			if lPrimVez 
				aDetSDB[nI][14] := "Kardex Alm " + aDetSDB[nI][3] + " /Lote " + aDetSDB[nI][4] + " /Endereço " + aDetSDB[nI][5] + ":"   
				lPrimvez := .f.
			endif 
			aDetSDB[nI][14] += "   SBF x CalcEstL"
		endif

		if ( aDetSDB[nI][11] <> aDetSDB[nI][13] )
			aDetSDB[nI][1] := .F.
			if lPrimVez 
				aDetSDB[nI][14] := "Kardex Alm " + aDetSDB[nI][3] + " /Lote " + aDetSDB[nI][4] + " /Endereço " + aDetSDB[nI][5] + ":"   
				lPrimvez := .f.
			endif 
			aDetSDB[nI][14] += "   Kardex x CalcEstL"
		endif

		if aDetSDB[nI][1]
			aDetSDB[nI][14] += "Kardex por Endereços Ok!"
		endif
	else
		aDetSDB[1][14] := "Controle de Endereçamento não habilitado para este prdouto!"
	endif

next nI


//aCabSeq   := {"", "Almox", "NumSeq", "E/S", "SD1", "SD2", "SD3", "SD5", "SDA", "SDB" }
if len( aDetSeq ) == 0
	aDetSeq := { { .T., "", "", "", 0, 0, 0, 0, 0, 0, "Não existem movimentos" } }
else 
	for nI := 1 to len( aDetSeq)
		lPrimVez := .t.
		oProcesso:IncRegua2( "Avaliando Saldos")

		if SB1->B1_RASTRO <> "N"
			if ( aDetSeq[nI][5] + aDetSeq[nI][6] + aDetSeq[nI][7] ) <> aDetSeq[nI][8]
				aDetSeq[Ni][1] := .F.
				if lPrimVez 
					aDetSeq[nI][11] := "Erro Encontrado: "    
					lPrimvez := .f.
				endif 
				aDetSeq[nI][11] += "   ( SD1+SD2+SD3 )  <> SD5"
			endif
		endif

		if SB1->B1_LOCALIZ <> "N"
			if ( aDetSeq[nI][5] + aDetSeq[nI][6] + aDetSeq[nI][7] ) <> ( aDetSeq[nI][9] + aDetSeq[nI][10] ) 
				aDetSeq[Ni][1] := .F.
				if lPrimVez 
					aDetSeq[nI][11] := "Erro Encontrado: "    
					lPrimvez := .f.
				endif 
				aDetSeq[nI][11] += "   ( SD1+SD2+SD3 ) <> ( SDA+SDB )" 
			endif  
		endif

		if SB1->B1_LOCALIZ <> "N" .and. SB1->B1_RASTRO <> "N"
			if aDetSeq[nI][8] <> ( aDetSeq[nI][9] + aDetSeq[nI][10] )
				aDetSeq[Ni][1] := .F.
				if lPrimVez 
					aDetSeq[nI][11] := "Erro Encontrado: "    
					lPrimvez := .f.
				endif 
				aDetSeq[nI][11] += "   SD5 <> ( SDA+SDB )"
			endif
		endif

		if SB1->B1_LOCALIZ <> "N"
			if ( aDetSeq[nI][5] + aDetSeq[nI][6] + aDetSeq[nI][7] ) <> aDetSeq[nI][9] + aDetSeq[nI][10] 
				aDetSeq[Ni][1] := .F.
				if lPrimVez 
					aDetSeq[nI][11] := "Erro Encontrado: "    
					lPrimvez := .f.
				endif 
				aDetSeq[nI][11] += "   ( SD1+SD2+SD3 ) <> ( SDA+SDB )" 
			endif  
		endif

	next nI
endif
return Nil

/*/{Protheus.doc} BuscaMov
//Busca informações dos documentos relacionados ao movimento.
@author m.benedito
@since 25/01/2017
@version 1.0
@param aNumSeq, array, elemento do array aDetSeq que será pesquisado.
@return String com informações dos documentos relacionados ao movimento
@type function
/*/
Static Function BuscaMov( aNumSeq )
Local aAmb, aAmbSA1, aAmbSA2, aAmbSD1, aAmbSD2, aAmbSD3, aAmbSD5, aAmbSDA, aAmbSDB, cRetorno := ""

aAmb := getarea()
aAmbSA1 := SA1->( getarea() )
aAmbSA2 := SA2->( getarea() )
aAmbSD1 := SD1->( getarea() )
aAmbSD2 := SD2->( getarea() )
aAmbSD3 := SD3->( getarea() )
aAmbSD5 := SD5->( getarea() )
aAmbSDA := SDA->( getarea() )
aAmbSDB := SDB->( getarea() )

SA1->( dbsetorder( 1 ) )		// filial + codigo + loja
SA2->( dbsetorder( 1 ) )		// filial + codigo + loja
SD1->( dbsetorder( 5 ) )		// filial + produto + local + numseq
SD2->( dbsetorder( 1 ) )		// filial + produto + local + numseq
SD3->( dbsetorder( 3 ) )		// filial + produto + local + numseq
SD5->( dbsetorder( 3 ) )		// filial + numseq + produto + local
SDA->( dbsetorder( 1 ) )		// filial + produto + local + numseq
SDB->( dbsetorder( 1 ) )		// filial + produto + local + numseq

if ( aNumSeq[5] + aNumSeq[6] + aNumSeq[7] ) <> 0
	if aNumSeq[5] <> 0
		if SD1->( dbseek( xfilial("SD1") + SB1->B1_COD + aNumSeq[2] + aNumSeq[3] ) )
			cRetorno := "NFE: " + SD1->D1_DOC + " / " + SD1->D1_SERIE + chr(13) + chr(10)
			if SD1->D1_TIPO $ "DB"
				SA1->( dbseek( xfilial("SA1") + SD1->D1_FORNECE + SD1->D1_LOJA ) )
				cRetorno += "Cliente: " + SD1->D1_FORNECE + "/" + SD1->D1_LOJA + " - "
				cRetorno += SA1->A1_NOME + chr(13) + chr(10)
			else
				SA2->( dbseek( xfilial("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA ) )
				cRetorno += "Fornecedor: " + SD1->D1_FORNECE + "/" + SD1->D1_LOJA + " - "
				cRetorno += SA2->A2_NOME + chr(13) + chr(10)
			endif
			cRetorno += "Dt Digit: " + dtoc(SD1->D1_DTDIGIT) + chr(13) + chr(10)
		endif
			
	elseif aNumSeq[6] <> 0//
		if SD2->( dbseek( xfilial("SD2") + SB1->B1_COD + aNumSeq[2] + aNumSeq[3] ) )
			cRetorno := "NFS: " + SD2->D2_DOC + " / " + SD2->D2_SERIE + chr(13) + chr(10)
			if SD2->D2_TIPO $ "DB"
				SA2->( dbseek( xfilial("SA2") + SD2->D2_CLIENTE + SD2->D2_LOJA ) )
				cRetorno += "Fornecedor: " + SD2->D2_CLIENTE + "/" + SD2->D2_LOJA + " - "
				cRetorno += SA2->A2_NOME + chr(13) + chr(10)
			else
				SA1->( dbseek( xfilial("SA1") + SD2->D2_CLIENTE + SD2->D2_LOJA ) )
				cRetorno += "Cliente: " + SD2->D2_CLIENTE + "/" + SD2->D2_LOJA + " - "
				cRetorno += SA1->A1_NOME + chr(13) + chr(10)
			endif
			cRetorno += "Dt Digit: " + dtoc(SD2->D2_EMISSAO) + chr(13) + chr(10)
		endif

	elseif aNumSeq[7] <> 0
		if SD3->( dbseek( xfilial("SD3") + SB1->B1_COD + aNumSeq[2] + aNumSeq[3] ) )
			cRetorno := "Mov Int: " + chr(13) + chr(10)
			cRetorno += "Documento: " + SD3->D3_DOC + chr(13) + chr(10)
			cRetorno += "Dt Emissao: " + dtoc(SD3->D3_EMISSAO) + chr(13) + chr(10)
			cRetorno += "OP: " + SD3->D3_OP
		endif
	endif
else
	if aNumSeq[8] <> 0
		if SD5->( dbseek( xfilial("SD5") +aNumSeq[3] + SB1->B1_COD + aNumSeq[2] ) )
			cRetorno := "Mov Lote: " + SD5->D5_DOC + chr(13) + chr(10)
			cRetorno += "Dt Mov: " + dtoc(SD5->D5_DATA) + chr(13) + chr(10)
			cRetorno += "Lote: " + SD5->D5_LOTECTL + chr(13) + chr(10) + chr(13) + chr(10)
			cRetorno += "Movimento de lote sem contrapartida no almoxarifado."
		endif
		
	elseif aNumSeq[9] <> 0
		if SDA->( dbseek( xfilial("SDA") + SB1->B1_COD + aNumSeq[2] + aNumSeq[3] ) )
			cRetorno := "Mov Lote: " + SDA->DA_DOC + chr(13) + chr(10)
			cRetorno += "Dt Mov: " + dtoc(SDA->DA_DATA) + chr(13) + chr(10)
			cRetorno += "Lote: " + SDA->DA_LOTECTL + chr(13) + chr(10) + chr(13) + chr(10)
			cRetorno += "Movimento de lote sem contrapartida no almoxarifado."
		endif

	elseif aNumSeq[10] <> 0
		if SDB->( dbseek( xfilial("SDB") + SB1->B1_COD + aNumSeq[2] + aNumSeq[3] ) )
			cRetorno := "Mov Lote: " + SDB->DB_DOC + chr(13) + chr(10)
			cRetorno += "Dt Mov: " + dtoc(SDB->DB_DATA) + chr(13) + chr(10)
			cRetorno += "Lote: " + SDB->DB_LOTECTL + chr(13) + chr(10)
			cRetorno += "Endereço: " + SDB->DB_LOCALIZ + chr(13) + chr(10)
			cRetorno += "Movimento de endereço sem contrapartida no almoxarifado."
		endif
	
	endif
endif
	
SDB->( restarea( aAmbSDB ) )
SDA->( restarea( aAmbSDA ) )
SD5->( restarea( aAmbSD5 ) )
SD3->( restarea( aAmbSD3 ) )
SD2->( restarea( aAmbSD2 ) )
SD1->( restarea( aAmbSD1 ) )
SA2->( restarea( aAmbSA2 ) )
SA1->( restarea( aAmbSA1 ) )
restarea( aAmb )

return cRetorno	

/*/{Protheus.doc} RSaldos
Faz a chamada das funções do relatório de saldos
@author Marcelo de Paula Benedito
@since 25/01/2017
@version 1.0
@return Nenhum, Sempre nil.
@type function
/*/
Static Function RSaldos()
Local oSaldos

oSaldos := DefRSaldos()
oSaldos:PrintDialog()

return Nil


/*/{Protheus.doc} DefRSaldos
Definição do relatório de saldos 
@author Marcelo de Paula Benedito
@since 25/01/2017
@version 1.0
@return Objeto do reltatorio 
@type function
/*/
Static Function DefRSaldos()
Local cNome, cDescri, lPaisagem, oRelat, oSecaoCab, oSecaoAlm

cNome := "ACESLD2"
cDescri := "Relação dos saldos e movimentos de estoque do produto. Serve para fazer a verificação da integridade entre as tabelas de saldo SB2 x SB8 x SBF."
lPaisagem := .T.


oRelat := TReport():New( cNome,"Comparativo dos Saldos por Almoxarifado", /*cPerg*/, {|oRelat| RepSaldos(oRelat)}, cDescri, lPaisagem, /*cTotalText*/,;
 			/*lTotalLine*/, /*cTotalPage*/, /*lTotPage*/, /*lPageBreak*/, /*nSpaceCol*/ )

// CABEÇALHO DO RELATÓRIO CONTEM INFORMAÇÕES DO PRODUTO APRESENTADO
oSecaoCab := TrSection():New( oRelat, "Produto", "SB1", /*aOrder*/, /*lLoadCells*/, /*lLoadOrder*/, /*cTotalText*/, /*lTotalLine*/, /*lHeaderPage*/,;
								/*lHeadBreak*/, /*lPageBreak*/, /*lLineBreak*/, /*nLeftMarg*/, /*lLineStyle*/, /*nColSpace*/, .T., /*cCharSep*/,;
								/*nLineBefore*/, /*nCols*/, /*nColorBG*/, /*nColorFG*/, /*nPercentual*/ )
TrCell():New(oSecaoCab, "B1_COD",	 	"SB1",	"Cod Produto",	PesqPict("SB1", "B1_COD"),		TamSX3("B1_COD")[1],  	 lPixel, /*bCodeBlock*/, "LEFT", /*lLineBreak*/, /*cHeadAlign*/, /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoCab, "B1_DESC",	 	"SB1",	"Descricao",	PesqPict("SB1", "B1_DESC"),		TamSX3("B1_DESC")[1],  	 lPixel, /*bCodeBlock*/, "LEFT", /*lLineBreak*/, /*cHeadAlign*/, /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoCab, "B1_RASTRO", 	"SB1",	"Contr Rastro",	PesqPict("SB1", "B1_RASTRO"),	TamSX3("B1_RASTRO")[1],  lPixel, /*bCodeBlock*/, "LEFT", /*lLineBreak*/, /*cHeadAlign*/, /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoCab, "B1_LOCALIZ",	"SB1",	"Contr Local",	PesqPict("SB1", "B1_LOCALIZ"),	TamSX3("B1_LOCALIZ")[1], lPixel, /*bCodeBlock*/, "LEFT", /*lLineBreak*/, /*cHeadAlign*/, /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )

// INFORMACOES PARA ALMOXARIFADO
oSecaoAlm := TrSection():New( oRelat, "Saldos por Almoxarifado", /*cTabela*/, /*aOrder*/, /*lLoadCells*/, /*lLoadOrder*/, /*cTotalText*/, /*lTotalLine*/, /*lHeaderPage*/,;
								/*lHeadBreak*/, /*lPageBreak*/, /*lLineBreak*/, /*nLeftMarg*/, /*lLineStyle*/, /*nColSpace*/, .T., /*cCharSep*/,;
								2, /*nCols*/, /*nColorBG*/, /*nColorFG*/, /*nPercentual*/ )
TrCell():New(oSecaoAlm,"ALMOX",		"",	"Almox",		PesqPict("SB2", "B2_LOCAL"),TamSX3("B2_LOCAL")[1],	lPixel,	/*bCodeBlock*/, "CENTER", /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"B2SALD",	"",	"SB2 Saldo",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/,	"RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"B2CLAS",	"",	"SB2 A Class",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"B8SALDO",	"",	"SB8 Saldo",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"B8CLAS",	"",	"SB8 A Class",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"BFSALDO",	"",	"SBF Saldo",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"DASALDO",	"",	"SDA A Class",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"CALCEST",	"",	"CalcEst",		PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"SB9SLD",	"",	"Sld Ini SB9",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"SD1QTD",	"",	"+ SD1 Entr",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"SD2QTD",	"",	"- SD2 Said",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"SD3DEV",	"",	"+ SD3 Dev",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"SD3REQ",	"",	"- SD3 Req",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"SLDCALC",	"",	"= Sald Calc",	PesqPict("SB2", "B2_QATU"),	TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoAlm,"CRITICA",	"",	"Crítica",		PesqPict("SA1", "A1_NOME"),	TamSX3("A1_NOME")[1], 	lPixel,	/*bCodeBlock*/, "LEFT"  , /*lLineBreak*/, "LEFT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )

// INFORMACOES POR LOTE
oSecaoLot := TrSection():New( oRelat, "Saldos por Lote", /*cTabela*/, /*aOrder*/, /*lLoadCells*/, /*lLoadOrder*/, /*cTotalText*/, /*lTotalLine*/, /*lHeaderPage*/,;
								/*lHeadBreak*/, /*lPageBreak*/, /*lLineBreak*/, /*nLeftMarg*/, /*lLineStyle*/, /*nColSpace*/, .T., /*cCharSep*/,;
								3, /*nCols*/, /*nColorBG*/, /*nColorFG*/, /*nPercentual*/ )
TrCell():New(oSecaoLot,"ALMOX",		"",	"Almox",		PesqPict("SB2", "B8_LOCAL"),	TamSX3("B8_LOCAL")[1],	lPixel,	/*bCodeBlock*/, "CENTER", /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"LOTE",		"",	"Lote",			PesqPict("SB2", "B8_LOTECTL"),	TamSX3("B8_LOTECTL")[1],lPixel,	/*bCodeBlock*/, "LEFT",   /*lLineBreak*/, "LEFT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"B8SALDO",	"",	"SB8 Saldo",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"B8CLAS",	"",	"SB8 A Class",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"BFSALDO",	"",	"SBF Saldo",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"DASALDO",	"",	"SDA A Class",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"CALCEST",	"",	"CalcEstL",		PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"SBJSLD",	"",	"	Sld Ini SBJ",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"SD1QTD",	"",	"+ SD1 Entr",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"SD2QTD",	"",	"- SD2 Said",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"SD3DEV",	"",	"+ SD5 Dev",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"SD3REQ",	"",	"- SD5 Req",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"SLDCALC",	"",	"= Sald Calc",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoLot,"CRITICA",	"",	"Crítica",		PesqPict("SA1", "A1_NOME"),		TamSX3("A1_NOME")[1], 	lPixel,	/*bCodeBlock*/, "LEFT"  , /*lLineBreak*/, "LEFT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )

// INFORMACOES POR ENDEREÇO
oSecaoEnd := TrSection():New( oRelat, "Saldos por Endereço", /*cTabela*/, /*aOrder*/, /*lLoadCells*/, /*lLoadOrder*/, /*cTotalText*/, /*lTotalLine*/, /*lHeaderPage*/,;
								/*lHeadBreak*/, /*lPageBreak*/, /*lLineBreak*/, /*nLeftMarg*/, /*lLineStyle*/, /*nColSpace*/, .T., /*cCharSep*/,;
								3, /*nCols*/, /*nColorBG*/, /*nColorFG*/, /*nPercentual*/ )
TrCell():New(oSecaoEnd,"ALMOX",		"",	"Almox",		PesqPict("SB2", "BF_LOCAL"),	TamSX3("BF_LOCAL")[1],	lPixel,	/*bCodeBlock*/, "CENTER", /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"LOTE",		"",	"Lote",			PesqPict("SB2", "BF_LOTECTL"),	TamSX3("BF_LOTECTL")[1],lPixel,	/*bCodeBlock*/, "LEFT",	  /*lLineBreak*/, "LEFT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"ENDERECO",	"",	"Endereço",		PesqPict("SB2", "BF_LOCALIZ"),	TamSX3("BF_LOCALIZ")[1],lPixel,	/*bCodeBlock*/, "LEFT",	  /*lLineBreak*/, "LEFT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"BFSALDO",	"",	"SBF Saldo",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"CALCEST",	"",	"CalcEstL",		PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"SBKSLD",	"",	"Sld Ini SBK",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"SD1QTD",	"",	"+ SD1 Entr",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"SD2QTD",	"",	"- SD2 Said",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"SD3DEV",	"",	"+ SD5 Dev",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"SD3REQ",	"",	"- SD5 Req",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"SLDCALC",	"",	"= Sald Calc",	PesqPict("SB2", "B2_QATU"),		TamSX3("B2_QATU")[1], 	lPixel,	/*bCodeBlock*/, "RIGHT" , /*lLineBreak*/, "RIGHT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )
TrCell():New(oSecaoEnd,"CRITICA",	"",	"Crítica",		PesqPict("SA1", "A1_NOME"),		TamSX3("A1_NOME")[1], 	lPixel,	/*bCodeBlock*/, "LEFT"  , /*lLineBreak*/, "LEFT", /*uCompat*/, /*nColSpace*/, /*lAutoSize*/, /*nColorBG*/, /*nColorFG*/, /*lNegrito*/ )

return oRelat


/*/{Protheus.doc} RepSaldos
Objeto de controle de impressão do relatorio
@author Marcelo de Paula Benedito
@since 25/01/2017
@version 1.0
@param oRelat, object, objeto de TReport
@type function
/*/
Static Function RepSaldos( oRelat )
Local oSecaoCab, oSecaoAlm, oSecaoLot, oSecaoEnd

oSecaoCab := oRelat:Section(1)
oSecaoAlm := oRelat:Section(2)
oSecaoLot := oRelat:Section(3)
oSecaoEnd := oRelat:Section(4)

oRelat:SetMeter( len( aDetSB2 ) + len( aDetSB8 )  + len( aDetSBF )+ 1)
oRelat:IncMeter()

oSecaoCab:Init()
oSecaoCab:Cell("B1_COD"):SetValue(SB1->B1_COD)
oSecaoCab:Cell("B1_DESC"):SetValue(SB1->B1_DESC)
oSecaoCab:Cell("B1_RASTRO"):SetValue(SB1->B1_RASTRO)
oSecaoCab:Cell("B1_LOCALIZ"):SetValue(SB1->B1_LOCALIZ)
oSecaoCab:PrintLine()
oSecaoCab:Finish()

//oRelat:ThinLine()
oSecaoAlm:Init()
for nI := 1 to len( aDetSB2 )
	oRelat:IncMeter()

	oSecaoAlm:Cell("ALMOX"):SetValue( aDetSB2[nI][2] )
	oSecaoAlm:Cell("B2SALD"):SetValue( aDetSB2[nI][3] )
	oSecaoAlm:Cell("B2CLAS"):SetValue( aDetSB2[nI][4] )
	oSecaoAlm:Cell("B8SALDO"):SetValue( aDetSB2[nI][6] )
	oSecaoAlm:Cell("B8CLAS"):SetValue( aDetSB2[nI][7] )
	oSecaoAlm:Cell("BFSALDO"):SetValue( aDetSB2[nI][9] )
	oSecaoAlm:Cell("DASALDO"):SetValue( aDetSB2[nI][10] )
	oSecaoAlm:Cell("CALCEST"):SetValue( aDetSB2[nI][11] )
	oSecaoAlm:Cell("SB9SLD"):SetValue( aDetSD3[nI][4] )
	oSecaoAlm:Cell("SD1QTD"):SetValue( aDetSD3[nI][5] )
	oSecaoAlm:Cell("SD2QTD"):SetValue( aDetSD3[nI][6] )
	oSecaoAlm:Cell("SD3DEV"):SetValue( aDetSD3[nI][7] )
	oSecaoAlm:Cell("SD3REQ"):SetValue( aDetSD3[nI][8] )
	oSecaoAlm:Cell("SLDCALC"):SetValue( aDetSD3[nI][9] )
	oSecaoAlm:Cell("CRITICA"):SetValue( if( aDetSB2[nI][1], "", alltrim(aDetSb2[nI][12]) + chr(13) + chr(10) ) + if( aDetSD3[nI][1], "", alltrim(aDetSD3[nI][12]) ) )
	oSecaoAlm:PrintLine()
next nI
oSecaoAlm:Finish()


oSecaoLot:Init()
for nI := 1 to len( aDetSB8 )
	oRelat:IncMeter()

	oSecaoLot:Cell("ALMOX"):SetValue( aDetSB8[nI][2] )
	oSecaoLot:Cell("LOTE"):SetValue( aDetSB8[nI][3] )
	oSecaoLot:Cell("B8SALDO"):SetValue( aDetSB8[nI][4] )
	oSecaoLot:Cell("B8CLAS"):SetValue( aDetSB8[nI][5] )
	oSecaoLot:Cell("BFSALDO"):SetValue( aDetSB8[nI][7] )
	oSecaoLot:Cell("DASALDO"):SetValue( aDetSB8[nI][8] )
	oSecaoLot:Cell("CALCEST"):SetValue( aDetSB8[nI][9] )
	oSecaoLot:Cell("SBJSLD"):SetValue( aDetSD5[nI][5] )
	oSecaoLot:Cell("SD1QTD"):SetValue( aDetSD5[nI][6] )
	oSecaoLot:Cell("SD2QTD"):SetValue( aDetSD5[nI][7] )
	oSecaoLot:Cell("SD3DEV"):SetValue( aDetSD5[nI][8] )
	oSecaoLot:Cell("SD3REQ"):SetValue( aDetSD5[nI][9] )
	oSecaoLot:Cell("SLDCALC"):SetValue( aDetSD5[nI][10] )
	oSecaoLot:Cell("CRITICA"):SetValue( if( aDetSB8[nI][1], "", alltrim(aDetSB8[nI][10]) + chr(13) + chr(10) ) + if( aDetSD5[nI][1], "", alltrim(aDetSD5[nI][13]) ) )
	oSecaoLot:PrintLine()
next nI
oSecaoLot:Finish()


oSecaoEnd:Init()
for nI := 1 to len( aDetSBF )
	oRelat:IncMeter()

	oSecaoEnd:Cell("ALMOX"):SetValue( aDetSBf[nI][2] )
	oSecaoEnd:Cell("LOTE"):SetValue( aDetSBf[nI][3] )
	oSecaoEnd:Cell("ENDERECO"):SetValue( aDetSBf[nI][4] )
	oSecaoEnd:Cell("BFSALDO"):SetValue( aDetSBF[nI][5] )
	oSecaoEnd:Cell("CALCEST"):SetValue( aDetSBF[nI][6] )
	oSecaoEnd:Cell("SBKSLD"):SetValue( aDetSDB[nI][6] )
	oSecaoEnd:Cell("SD1QTD"):SetValue( aDetSDB[nI][7] )
	oSecaoEnd:Cell("SD2QTD"):SetValue( aDetSDB[nI][8] )
	oSecaoEnd:Cell("SD3DEV"):SetValue( aDetSDB[nI][9] )
	oSecaoEnd:Cell("SD3REQ"):SetValue( aDetSDB[nI][10] )
	oSecaoEnd:Cell("SLDCALC"):SetValue( aDetSDB[nI][11] )
	oSecaoEnd:Cell("CRITICA"):SetValue( if( aDetSBF[nI][1], "", alltrim(aDetSBF[nI][7]) + chr(13) + chr(10) ) + if( aDetSDB[nI][1], "", alltrim(aDetSDB[nI][14]) ) )
	oSecaoEnd:PrintLine()
next nI
oSecaoEnd:Finish()

return Nil