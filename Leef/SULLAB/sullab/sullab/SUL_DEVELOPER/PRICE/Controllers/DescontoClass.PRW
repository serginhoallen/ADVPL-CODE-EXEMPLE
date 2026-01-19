#INCLUDE "TOTVS.CH" 
#INCLUDE "PRICING.CH" 
#INCLUDE "FWMVCDEF.CH"

CLASS DESCONTOPRICING

	DATA aBoxItem   AS ARRAY
	DATA aBoxTotal  AS ARRAY
	DATA aRetItem   AS ARRAY
	DATA aRetTotal  AS ARRAY

	DATA cEquipamento as STRING
	
	DATA lRetorno   AS BOOLEAN
	DATA nOpc       AS INTEGER


	METHOD New() CONSTRUCTOR
	METHOD ViewDesconto()
	METHOD BoxDescItem() 
	METHOD BoxGet()    
	METHOD RefreshDesc()     
	METHOD BoxSlider()   
	METHOD BoxTotais() 
	METHOD AtuGrid() 
	METHOD CalcTotais()
	METHOD TrocaCurva()
	METHOD RecriaCombo()
	

ENDCLASS  
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | DESCONTO  | Autor: Samuel Schneider |   | Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | DESCONTO - Mostra tela com slider para desconto'		   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD New() CLASS DESCONTOPRICING
	
	::aBoxItem   := {}
	::aBoxTotal  := {}
	::aRetItem   := {}
	::aRetTotal  := {}
	::lRetorno   := .F.
	::nOpc       := 0

	::cEquipamento := ""                      

RETURN

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | DESCONTO  | Autor: Samuel Schneider |   | Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | DESCONTO - Mostra tela com slider para desconto'		   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD  ViewDesconto() CLASS DESCONTOPRICING
	
	Local  oLayer, oBrowse	:= Nil

	Local oHabilitado   := LoadBitmap( GetResources(), 'br_verde'    )
	Local oNHabilitado  := LoadBitmap( GetResources(), 'br_vermelho' )
	Local oCheck        := LoadBitmap( GetResources(), 'br_amarelo'  )

	Local aSizeMain	:= FWGetDialogSize( oMainWnd )
	Local aButtons  := {}  
	
	Private oDlgDesc
	
	Private oItens
	Private oGetField
	Private oSlider
	Private oTotais 
	
	Private oBrwEqp
	
	Private oFontNeg  := TFont():New( 'Arial', , -12, , .T. )
	Private oFont   	:= TFont():New( 'Arial', , -13, , .F. ) 
	
	Private oSayDesc    := Nil
	Private cSayDesc    := Nil
	Private oSayAcre    := Nil
	Private cSayAcre    := Nil
	
	//BOX FIELD DESCONTO
	
	Private oDGet     := Nil
	Private nDGet     := 0
	
	Private oCrvCombo := Nil
	Private cCrvCombo := ""
	
	Private oAGet     := Nil
	Private nAGet     := 0
	
	//BOX DESCONTOS ITENS
	Private oSayTit1  := Nil
	Private oSayCon1  := Nil
	Private cSayTit1  := ""
	Private cSayCon1  := ""

	Private oSayTit2  := Nil
	Private oSayCon2  := Nil
	Private cSayTit2  := ""
	Private cSayCon2  := ""

	Private oSayTit3  := Nil
	Private oSayCon3  := Nil
	Private cSayTit3  := ""
	Private nSayCon3  := 0		
	
	Private oSayTit4  := Nil
	Private oSayCon4  := Nil
	Private cSayTit4  := ""
	Private nSayCon4  := 0

	Private oSayTit5  := Nil
	Private oSayCon5  := Nil
	Private cSayTit5  := ""
	Private nSayCon5  := 0		
	
	Private oSayTit6  := Nil
	Private oSayCon6  := Nil
	Private cSayTit6  := ""
	Private nSayCon6  := 0
	
	Private oSayTit7  := Nil
	Private oSayCon7  := Nil
	Private cSayTit7  := ""
	Private nSayCon7  := 0
	
	Private oSayTit8  := Nil
	Private oSayCon8  := Nil
	Private cSayTit8  := ""
	Private nSayCon8  := 0
	
	Private oSayTit9  := Nil
	Private oSayCon9  := Nil
	Private cSayTit9  := ""
	Private nSayCon9  := 0
	
	//BOX TOTAIS
	Private oSayTO := Nil
	Private oSayTD := Nil
	Private oSayTA := Nil      
	Private oSayTG := Nil
	Private oGetTO := Nil // TOTAL 
    Private oGetTD := Nil // TOTAL % DESCONTO
    Private oGetTA := Nil // TOTAL % ACRESCIMO
    Private oGetTG := Nil // SUBTOTAL
    
    Private nGetTO := 0
    Private nGetTD := 0
    Private nGetTA := 0
    Private nGetTG := 0
    Private cSayTO := "" 
    Private cSayTD := ""
    Private cSayTA := ""
    Private cSayTG := ""

	//CURVAS 
    Private aCombCrv := {}
	Private cCrvPad  := "" //Nome da curva
	Private nValNew  := 0

	//COMBO E GET	
	Private aLin       := {02,10,35,65,95,125} 
	Private aLinVal    := {45,75,105,135}  

	Private vlPadrao   := 0
 

	oDlgDesc := MsDialog():New( aSizeMain[1], aSizeMain[2], aSizeMain[3], aSizeMain[4], "Controle de Descontos", , , , nOr( WS_VISIBLE, WS_POPUP ), , , , , .T. , , , , .F. )
	oDlgDesc:lEscClose := .F.
	oLayer := FWLayer():New()

	oLayer:Init(oDlgDesc,.T., .T.)

	oLayer:AddLine("L01",100,.T.)
	
	oLayer:AddCollumn( "Col01", 50, .F. , "L01"  )
	oLayer:AddCollumn( "Col02", 50, .F. , "L01"  )
	
	oLayer:AddWindow ( "Col01", "ITENS", "Lista de Consumíveis", 100, .F.,.F., , "L01" )
	oItens := oLayer:GetWinPanel( "Col01", "ITENS", "L01" )

	oLayer:AddWindow ( "Col02", "GET", "Informe o Desconto", 20, .F.,.F., , "L01" )
	oGetField := oLayer:GetWinPanel( "Col02", "GET", "L01" )
	
	oLayer:AddWindow ( "Col02", "SLIDER", "Cálculo dos Descontos", 50, .F.,.F., , "L01" )
	oSlider := oLayer:GetWinPanel( "Col02", "SLIDER", "L01" )
	
	oLayer:AddWindow ( "Col02", "TOTAIS", "Totais", 30, .F.,.F., , "L01" )
	oTotais :=oLayer:GetWinPanel( "Col02", "TOTAIS", "L01" )
	
	SELF:BoxGet(oGetField,oFontNeg,oFont)
	SELF:BoxDescItem(  oItens , { oHabilitado, oNHabilitado, oCheck }, ::aBoxItem, oFont ,@oBrwEqp )   
	
	
	oDlgDesc:Activate()

	Freeobj( oBrowse )   ; Freeobj( oDlgDesc )      ; Freeobj( oLayer )
	Freeobj( oLayer )    ; Freeobj( oFontNeg )  ; Freeobj( oHabilitado ) ; Freeobj( oNHabilitado )
	Freeobj( oCheck )    ; Freeobj( oFont )
	
	aSize( aSizeMain, 0 )
	aSizeMain := Nil  

Return   .T.

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | BoxDescItem  | Autor: Samuel Schneider |  | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | BoxDescItem - Box com os cosumiveis retornados   		   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/

METHOD BoxDescItem(oPanel,aObjs,aListBox,oFont,oBrowse) CLASS DESCONTOPRICING
	
	Local aList         := aClone(aListBox)
	Local aBrwMA        := {}
	Local aSizeDialog   := {} 
 	
   	For a := 1 To Len(aList)
   		//If !aList[a,CONSUMIVEL_TIPO] $ 'CALIBRADOR|CONTROLE'
   		If ::cEquipamento == aList[a,CONSUMIVEL_CODEQP]
	   		aAdd(aBrwMA,{aList[a,CONSUMIVEL_CODEQP],;   //[1]
	   					 aList[a,CONSUMIVEL_DESEQP],;   //[2]
	   					 aList[a,CONSUMIVEL_TIPO],;     //[3]
	   					 aList[a,CONSUMIVEL_CODCON],;   //[4]
	   					 aList[a,CONSUMIVEL_DESCON],;   //[5]
	   					 aList[a,CONSUMIVEL_EXAME],;    //[6]
	   					 aList[a,CONSUMIVEL_QTDA],;     //[7]
	   					 iif(cModalidade =='1',aList[a,CONSUMIVEL_VALUNT],aList[a,CONSUMIVEL_UNITALTE]),; //[8]
	   					 aList[a,CONSUMIVEL_DESCONT],;  //[9]
	   					 aList[a,CONSUMIVEL_SUBTOTAL],; //[10]
	   					 aList[a,CONSUMIVEL_TOTALDES],; //[11]
	   					 aList[a,CONSUMIVEL_ACRESCIM],; //[12]
	   					 aList[a,CONSUMIVEL_TOTALACR],; //[13]
	   					 aList[a,CONSUMIVEL_UNITDESC],; //[14]
	   					 aList[a,CONSUMIVEL_UNITACRE],; //[15]
 	   					 aList[a,CONSUMIVEL_ACURVAS],;  //[16] //ARRAY DE CURVAS DESTE PRODUTO-CASO NAO SEJA REAGENTE VIRA VAZIO
					     aList[a,CONSUMIVEL_STDCONSC],; //[17] //CUSTO STANDART DO CONSUMIVEL (SEM APLICACAO DE MARGEM)
						 aList[a,CONSUMIVEL_CRVSELEC],;  //[18] //CURVA SELECIONADA
						 aList[a,CONSUMIVEL_VALUNT],;    //[19] // VALOR UNITARIO PADRAO 
						 aList[a,30]}) //[20] // VALOR DO RATEIO, QUANDO FOR COMODATO 
		EndIf
	   					 	   					 
   	   //EndIf
   	
   	Next a 
   	
   
	//oBrowse := TWBrowse():New(0,0,100,100,,{"Maquina","Consumivel","Qtd","Vlr.Unit.","Desc%","Acres%","Total","Total c/ Desc"}, { 20, 20, 10, 10 }, oPanel,,,,,{||},,oFont,,,,,.F.,,.T.,,.F.,,.T.,.F. )
	oBrowse := TWBrowse():New(0,0,100,100,,{"Maquina","Consumivel","Qtd","Vlr.Unit.","Acres%"}, { 20, 20, 10, 10 }, oPanel,,,,,{||},,oFont,,,,,.F.,,.T.,,.F.,,.T.,.F. )
	oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oBrowse:SetArray( aBrwMA )
	oBrowse:bLine := { || {	aBrwMA[oBrowse:nAt][02],;
   					   	    aBrwMA[oBrowse:nAt][05],;
   					   	    TRANSFORM(aBrwMA[oBrowse:nAt][07],PesqPict("SC6","C6_QTDVEN ")),;
   					   	    TRANSFORM(aBrwMA[oBrowse:nAt][08],PesqPict("SD2","D2_PRCVEN")),;
  					   	    TRANSFORM(aBrwMA[oBrowse:nAt][12],"@E 999.9999")}}
   					   	    
	oBrowse:bChange := {|| SELF:RecriaCombo(),;
	                       SELF:RefreshDesc(oSlider,.T.),;
	                       SELF:BoxSlider(oSlider,oFontNeg,oFont,oBrowse),;
						   SELF:BoxTotais(oTotais,oFontNeg,oFont,oBrowse)}
	oBrowse:Refresh() 
	
Return 

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | BoxGet  | Autor: Samuel Schneider |   | Data |12/03/19     |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | BoxGet - Mostra tela com get de totais para desconto	   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD BoxGet(oPanel,oFontN,oFont) CLASS DESCONTOPRICING

 	Local lHasButton := .T.  
	Local bCalcDes   := {|| SELF:CalcTotais(),oDGet:Refresh()} 
	Local bCalcAcre  := {|| SELF:CalcTotais(),oAGet:Refresh()} 
    	
	cSayDesc := "Curva do Produto"   
	oSayDesc := TSay():New(aLin[01], 002  ,{|| cSayDesc },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //CURVA - COMBOBOX 
	//oDGet    := TGet():New(aLin[2], 002  ,{ | u | If( PCount() == 0, nDGet, nDGet := u ) },oPanel, ;
                        //120, 016, "@E 999.9999",{|| nDGet >= 0 },CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| nAGet == 0},.F.,.F.,bCalcDes,.F.,.F. ,,"nDGet",,,,lHasButton,,,,,,,,)
 	//oDGet:SetCss("QLineEdit{color:#FF0000; background-color:#FEFEFE;}")  
 	
 	oCrvCombo := TComboBox():New(aLin[2], 002,{|u|if(PCount()>0,cCrvCombo:=u,cCrvCombo)},aCombCrv,120,018,oPanel,,{||  Self:TrocaCurva(cCrvCombo)},,,,.T.,,,,,,,,,'cCrvCombo')		
    oCrvCombo:SetHeight( 38 )
  	cSayAcre := "Percentual de Acréscimo"   
	oSayAcre := TSay():New(aLin[01], 140  ,{|| cSayAcre },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //ACRÉCIMO - GET 
	oAGet    := TGet():New(aLin[2], 140  ,{ | u | If( PCount() == 0, nAGet, nAGet := u ) },oPanel, ;
                       120, 016, "@E 999.9999",{|| nAGet >= 0},CLR_BLACK, 123104238,oFont,.F.,,.T.,,.F.,;
					   {|| ::nOpc <> MODEL_OPERATION_VIEW },.F.,.F.,bCalcAcre,.F.,.F. ,,"nAGet",,,,lHasButton,,,,,,,,)
 	oAGet:SetCss("QLineEdit{color:#FF0000; background-color:#FEFEFE;}")

Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | BoxSlider  | Autor: Samuel Schneider |   | Data |12/03/19  |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | BoxSlider - Mostra tela com get de totais para desconto	   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD BoxSlider(oPanel,oFontN,oFont,oListBox) CLASS DESCONTOPRICING
	
	Local aLin    := {02,17,35,55,75,95,110}
	Local aLinVal := {02,66}  
	Local nTotGer := 0 
	Local aList   := aClone(oListBox:AARRAY)
	
	//nDGet := aList[oListBox:nat][9]
	//oDGet:Refresh()
	
	nAGet := aList[oListBox:nat][12]
	oAGet:Refresh() 
	
	cSayTit1 := "Equipamento:"
	cSayCon1 := aList[oListBox:nat][2]  
	
	cSayTit2 := "Consumível:"
	cSayCon2 := aList[oListBox:nat][5]	
	
	cSayTit3 := "Quantidade:"
	nSayCon3 := aList[oListBox:nat][7]
	
	cSayTit4 := "Valor Unitario:"
	nSayCon4 := aList[oListBox:nat][8]		
	
	cSayTit5 := "Total:"
	nSayCon5 := aList[oListBox:nat][10]	
	/*
	cSayTit6 := "Total c/Desconto:"
	nSayCon6 := aList[oListBox:nat][11]
	
	cSayTit7 := "Vlr.Unit c/Desconto:"
	nSayCon7 := aList[oListBox:nat][14]
   */	
	cSayTit8 := "Vlr.Unit c/Acréscimo:"
	nSayCon8 := aList[oListBox:nat][15]
	
	cSayTit9 := "Total c/Acréscimo:"
	nSayCon9 := aList[oListBox:nat][13]
	
	oSayTit1 := TSay():New(aLin[01], aLinVal[01]  ,{|| cSayTit1 },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //EQUIPAMENTO
	oSayCon1 := TGet():New(aLin[01], aLinVal[02]  ,{ | u | If( PCount() == 0, cSayCon1, oSayCon1 := u ) },oPanel, ;
                180, 08, "@!",,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"oSayCon1",,,,,,,,,,,,)
	
	oSayTit2 := TSay():New(aLin[02],aLinVal[01]  ,{|| cSayTit2 },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //CONSUMIVEL
	oSayCon2 := TGet():New(aLin[02],aLinVal[02]  ,{ | u | If( PCount() == 0, cSayCon2, oSayCon2 := u ) },oPanel, ;
                180, 08, "@!",,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"cSayCon2",,,,,,,,,,,,)


	oSayTit3 := TSay():New(aLin[03],aLinVal[01]  ,{|| cSayTit3 },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //QUANTIDADE
	oSayCon3 := TGet():New(aLin[03],aLinVal[02]  ,{ | u | If( PCount() == 0, nSayCon3, nSayCon3 := u ) },oPanel, ;
                68, 08,PesqPict("SD2","D2_QUANT"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon3",,,,,,,,,,,,)

	
	oSayTit4 := TSay():New(aLin[04],aLinVal[01]  ,{|| cSayTit4 },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //VLR UNITARIO
	oSayCon4 := TGet():New(aLin[04],aLinVal[02]  ,{ | u | If( PCount() == 0, nSayCon4, nSayCon4 := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon4",,,,,,,,,,,,)

/*D2_QUANT  
    oSayTit7 := TSay():New(aLin[05],aLinVal[01]  ,{|| cSayTit7 },oPanel, ,oFontN,,,,.T.,CLR_RED,CLR_WHITE,,) //VLR UNITARIO DESCONTO
	oSayCon7 := TGet():New(aLin[05],aLinVal[02]  ,{ | u | If( PCount() == 0, nSayCon7, nSayCon7 := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon7",,,,,,,,,,,,)
                
    oSayTit8 := TSay():New(aLin[05],aLinVal[01]+135  ,{|| cSayTit8 },oPanel, ,oFontN,,,,.T.,CLR_RED,CLR_WHITE,,) //VLR UNITARIO ACRESCIMO
	oSayCon8 := TGet():New(aLin[05],aLinVal[02]+140  ,{ | u | If( PCount() == 0, nSayCon8, nSayCon8 := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon8",,,,,,,,,,,,)
*/
    oSayTit8 := TSay():New(aLin[05],aLinVal[01]  ,{|| cSayTit8 },oPanel, ,oFontN,,,,.T.,CLR_RED,CLR_WHITE,,) //VLR UNITARIO ACRESCIMO
	oSayCon8 := TGet():New(aLin[05],aLinVal[02]  ,{ | u | If( PCount() == 0, nSayCon8, nSayCon8 := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon8",,,,,,,,,,,,)	
	
	oSayTit5 := TSay():New(aLin[06],aLinVal[01]  ,{|| cSayTit5 },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //VLR TOTAL
	oSayCon5 := TGet():New(aLin[06],aLinVal[02]  ,{ | u | If( PCount() == 0, nSayCon5, nSayCon5 := u ) },oPanel, ;
                68, 08, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon5",,,,,,,,,,,,)

/*
	oSayTit6 := TSay():New(aLin[07],aLinVal[01]  ,{|| cSayTit6 },oPanel, ,oFontN,,,,.T.,CLR_RED,CLR_WHITE,,) //VLR TOTAL COM DESCONTO
	oSayCon6 := TGet():New(aLin[07],aLinVal[02]  ,{ | u | If( PCount() == 0, nSayCon6, nSayCon6 := u ) },oPanel, ;
                68, 08, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon6",,,,,,,,,,,,)
              
 	oSayTit9 := TSay():New(aLin[07],aLinVal[01]+135  ,{|| cSayTit9 },oPanel, ,oFontN,,,,.T.,CLR_RED,CLR_WHITE,,) //VLR TOTAL COM ACRESCIMO
	oSayCon9 := TGet():New(aLin[07],aLinVal[02]+140 ,{ | u | If( PCount() == 0, nSayCon9, nSayCon9 := u ) },oPanel, ;
                68, 08, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon9",,,,,,,,,,,,)
*/  
	oSayTit9 := TSay():New(aLin[07],aLinVal[01]  ,{|| cSayTit9 },oPanel, ,oFontN,,,,.T.,CLR_RED,CLR_WHITE,,) //VLR TOTAL COM ACRESCIMO	
	oSayCon9 := TGet():New(aLin[07],aLinVal[02] ,{ | u | If( PCount() == 0, nSayCon9, nSayCon9 := u ) },oPanel, ;
                68, 08, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nSayCon9",,,,,,,,,,,,)

	
Return() 

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | TrocaCurva  | Autor: Samuel Schneider |   | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | TrocaCurva - Recalcula conforme curva selecionado 		   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD TrocaCurva(cCrv) CLASS DESCONTOPRICING
	Local nPerCrv as Numeric

	nPerCrv := 0
	nValNew := 0
	
	//aScan(oBrwEqp:AARRAY[oBrwEqp:nat][16],{|x| alltrim(x[4]) == alltrim(cCrv)}) //
	aEval(oBrwEqp:AARRAY[oBrwEqp:nat][16],{|x| IIF(alltrim(x[4]) == alltrim(cCrv),;
	                                               nPerCrv := x[5],.F.)})
	
	If nPerCrv > 0
		ConOut( 'COMBO CURVA - Encontrou percentual da nova curva - CLASSE DESCONTO')
			
		nValNew :=  oBrwEqp:AARRAY[oBrwEqp:nat][17] / (1-nPerCrv)
		oBrwEqp:AARRAY[oBrwEqp:nat][8] := nValNew
		oBrwEqp:AARRAY[oBrwEqp:nat][10] := oBrwEqp:AARRAY[oBrwEqp:nat][8] * oBrwEqp:AARRAY[oBrwEqp:nat][7]  
		oBrwEqp:AARRAY[oBrwEqp:nat][18] := cCrv
		oBrwEqp:Refresh()

		SELF:RefreshDesc(oSlider,.T.) //Reescreve os objetos
		SELF:BoxSlider(oSlider,oFontNeg,oFont,oBrwEqp) //atualiza unitarios
		SELF:CalcTotais() 
		//SELF:BoxTotais(oTotais,oFontNeg,oFont,oBrwEqp) //atualiza Totais

	Else	
		ConOut( 'COMBO CURVA - Não encontrou percentual da nova curva - CLASSE DESCONTO')
	EndIf
	

RETURN 

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | CalcTotais  | Autor: Samuel Schneider |   | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | CalcTotais - Calcula valores com o desconto informado      |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD CalcTotais() CLASS DESCONTOPRICING


/*
 	If nDGet > 0
 		nSayCon7 := nSayCon4 - (( nSayCon4 * nDGet)/100)
 		nSayCon6 := nSayCon3 * nSayCon7
 	Else
 		nSayCon7 := 0   
 		nSayCon6 := 0
 	EndIf
 */	
	
	If nAGet > 0
 		nSayCon8 := nSayCon4 + (( nSayCon4 * nAGet)/100)   
 		nSayCon9 := nSayCon3 * nSayCon8
 	Else
 	 	nSayCon8 := 0   
 		nSayCon9 := 0
 	EndIf
 
 	//Atualizar Posição da Grid com os valores	
	/* 
 	oBrwEqp:AARRAY[oBrwEqp:nat][9]   := nDGet     // %DESCONTO
 	oBrwEqp:AARRAY[oBrwEqp:nat][14]  := nSayCon7  // VLR UNITARIO COM DESCONTO
 	oBrwEqp:AARRAY[oBrwEqp:nat][11]  := nSayCon6  // VLR TOTAL COM DESCONTO
 	*/
 	oBrwEqp:AARRAY[oBrwEqp:nat][12]  := nAGet     // %ACRESCIMO
 	oBrwEqp:AARRAY[oBrwEqp:nat][15]  := nSayCon8  // VLR UNITARIO COM ACRESCIMO
 	oBrwEqp:AARRAY[oBrwEqp:nat][13]  := nSayCon9  // VLR TOTAL COM ACRESCIMO
 	
 	oBrwEqp:Refresh()
 	
 	//AtuTotais
 	
 		nGetTO := 0
    	nGetTD := 0
    	nGetTA := 0
    	nGetTG := 0   
    	cSayTO := ""
    	cSayTD := ""
    	cSayTA := ""
    	cSayTG := "" 
 		
 		Freeobj(oSayTO)
		Freeobj(oSayTD)
		Freeobj(oSayTA)
		Freeobj(oSayTG)
		Freeobj(oGetTO) 
    	Freeobj(oGetTD)
    	Freeobj(oGetTA)
    	Freeobj(oGetTG)
    	
 		SELF:BoxTotais(oTotais,oFontNeg,oFont,oBrwEqp)
 	//
 	 	
Return  

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | BoxTotais  | Autor: Samuel Schneider |   | Data |12/03/19  |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | BoxTotais - Box com os totais descontados				   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD BoxTotais(oPanel,oFontN,oFont,oListBox) CLASS DESCONTOPRICING
	
	Local aLin     := {02,17,32,47}
	Local aLinVal  := {02,66,200,265}  
	Local aList    := aClone(oListBox:AARRAY)   
	Local bConfirm := {|| SELF:AtuGrid(aList) }

    nGetTO := 0
    nGetTD := 0 
    nGetTA := 0 
    nGetTG := 0
    cSayTO := "GERAL:"
    //cSayTD := "% DESCONTO:" 
    cSayTA := "% ACRÉSCIMO:"
    cSayTG := "SUBTOTAL:"
    
    For a := 1 To Len(aList)
    	nGetTO += aList[a][10]	
    	//nGetTD += aList[a][11]
    	nGetTA += aList[a][13]    		
    Next a

    aEval(aList,{|x| IIF( x[11] > 0,nGetTG +=x[11],IIF(x[13] > 0,nGetTG += x[13], nGetTG += x[10]))})
    
    oSayTO := TSay():New(aLin[01],aLinVal[01]  ,{|| cSayTO },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //TOTAL
	oGetTO := TGet():New(aLin[01],aLinVal[02]  ,{ | u | If( PCount() == 0, nGetTO, nGetTO := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nGetTO",,,,,,,,,,,,)
     /*           
 	oSayTD := TSay():New(aLin[02],aLinVal[01]  ,{|| cSayTD },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //TOTAL % DESCONTO
	oGetTD := TGet():New(aLin[02],aLinVal[02]  ,{ | u | If( PCount() == 0, nGetTD, nGetTD := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nGetTD",,,,,,,,,,,,) 
                
	oSayTA := TSay():New(aLin[03],aLinVal[01]  ,{|| cSayTA },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //TOTAL % ACRÉSCIMO
	oGetTA := TGet():New(aLin[03],aLinVal[02]  ,{ | u | If( PCount() == 0, nGetTA, nGetTA := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nGetTA",,,,,,,,,,,,)
    */
	
	oSayTA := TSay():New(aLin[02],aLinVal[01]  ,{|| cSayTA },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //TOTAL % ACRÉSCIMO
	oGetTA := TGet():New(aLin[02],aLinVal[02]  ,{ | u | If( PCount() == 0, nGetTA, nGetTA := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nGetTA",,,,,,,,,,,,)
                
    oSayTG := TSay():New(aLin[04],aLinVal[01]  ,{|| cSayTG },oPanel, ,oFontN,,,,.T.,CLR_BLACK,CLR_WHITE,,) //SUBTOTAL
	oGetTG := TGet():New(aLin[04],aLinVal[02]  ,{ | u | If( PCount() == 0, nGetTG, nGetTG := u ) },oPanel, ;
                68, 008, PesqPict("SD2","D2_PRCVEN"),,CLR_BLACK, 16777215,oFont,.F.,,.T.,,.F.,{|| .F.},.F.,.F.,,.T.,.F. ,,"nGetTG",,,,,,,,,,,,) 
    
    oBtnSair := TButton():New(aLin[03],aLinVal[04],"Atualizar",oPanel,{|| FWMsgRun(,bConfirm,,"Atualizando Registros..." ),;
	                          ::lRetorno:=.T.,oDlgDesc:End()},60,20,,oFontN,.F.,.T.,.F.,,.F.,{|| ::nOpc <> MODEL_OPERATION_VIEW},,.F. )
    oBtnSair:SetCSS(u_MyGetCSS("STYLE_BTN_COMFIRM"))
           
 	oPanel:Refresh()

Return 

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | AtuGrid  | Autor: Samuel Schneider |   | Data |12/03/19    |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | AtuGrid - Box Atuazia box das maquinas					   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD AtuGrid(aListBox)  CLASS DESCONTOPRICING

		Local cRegra  := 'CALIBRADOR|CONTROLE'
		Local cNomCrv := ""
		Local nVlrAlt := 0

		For a := 1 To Len(aListBox)

			nPos := aScan(::aBoxItem,{|x| x[CONSUMIVEL_CODEQP] == aListBox[a,1]  .and. x[CONSUMIVEL_CODCON] == aListBox[a,4]  .and. x[CONSUMIVEL_EXAME] == aListBox[a,6]  })
	
			If nPos > 0
 				//IF !::aBoxItem[nPos,CONSUMIVEL_TIPO] $ cRegra
					
					::aBoxItem[nPos,CONSUMIVEL_DESCONT]   := aListBox[a,9]
					::aBoxItem[nPos,CONSUMIVEL_TOTALDES]  := aListBox[a,11] 
					::aBoxItem[nPos,CONSUMIVEL_ACRESCIM]  := aListBox[a,12]
					::aBoxItem[nPos,CONSUMIVEL_TOTALACR]  := aListBox[a,13] 
					::aBoxItem[nPos,CONSUMIVEL_UNITDESC]  := aListBox[a,14]
					::aBoxItem[nPos,CONSUMIVEL_UNITACRE]  := aListBox[a,15] 
					::aBoxItem[nPos,CONSUMIVEL_CRVSELEC]  := aListBox[a,18]

					//PERCENTUAL DE DESCONTO CASO TENHA ALTERACAO DA CURVA
					aEval(aListBox[a,16],{|x| iif(x[1],cNomCrv := x[4],.F.)})

					if !Empty(cNomCrv) .and. isLow(cNomCrv,aListBox[a,18])//valida se curva foi alterada para baixo
						nSub := aListBox[a,19]  - ::aBoxItem[nPos,CONSUMIVEL_UNITALTE] 
						nSub := nSub/aListBox[a,19] 
						nSub := nSub * 100
						::aBoxItem[nPos,CONSUMIVEL_DESCONT] := nSub 
					EndIf 
					If cModalidade == '1'
						nVlrAlt := aListBox[a,20] 
					EndIf
					::aBoxItem[nPos,CONSUMIVEL_UNITALTE]  := IIF(aListBox[a,14] > 0 ,aListBox[a,14],IIF(aListBox[a,15] > 0,aListBox[a,15],aListBox[a,8])) + nVlrAlt 
					::aBoxItem[nPos,CONSUMIVEL_SUBTOTAL]  := ::aBoxItem[nPos,CONSUMIVEL_UNITALTE] * aListBox[a,7]
					
					
				 //EndIf
				
				    	 	   					 
			EndIf

		Next a 
		
		//Ajusta Array do BoxTotal 

		For a := 1 To Len(::aBoxTotal) 

				//ZERA VALORES PARA INFORMAR OS NOVOS
			/*	aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] .AND. !X[CONSUMIVEL_TIPO] $ cRegra,::aBoxTotal[a,TOTAIS_TOTALDESCON]     := 0,0)})
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] .AND. !X[CONSUMIVEL_TIPO] $ cRegra,::aBoxTotal[a,TOTAIS_TOTALACRESCIMO]  := 0,0)})
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] .AND. !X[CONSUMIVEL_TIPO] $ cRegra,::aBoxTotal[a,TOTAIS_SUBTOTAL]        := 0,0)})  
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] .AND. !X[CONSUMIVEL_TIPO] $ cRegra,::aBoxTotal[a,TOTAIS_VLRITENSALTER]   := 0,0)})	
				
				//ATUALIZA VALORES
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] .AND. !X[CONSUMIVEL_TIPO] $ cRegra,::aBoxTotal[a,TOTAIS_TOTALDESCON]      += X[CONSUMIVEL_TOTALDES],0)})
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] .AND. !X[CONSUMIVEL_TIPO] $ cRegra,::aBoxTotal[a,TOTAIS_TOTALACRESCIMO]   += X[CONSUMIVEL_TOTALACR],0)})
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] .AND. !X[CONSUMIVEL_TIPO] $ cRegra,::aBoxTotal[a,TOTAIS_SUBTOTAL]         += X[CONSUMIVEL_SUBTOTAL],0)})  
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] .AND. !X[CONSUMIVEL_TIPO] $ cRegra,::aBoxTotal[a,TOTAIS_VLRITENSALTER]    += X[CONSUMIVEL_UNITALTE],0)})
				*/  
				
				//ZERA VALORES PARA INFORMAR OS NOVOS
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] ,::aBoxTotal[a,TOTAIS_TOTALDESCON]     := 0,0)})
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] ,::aBoxTotal[a,TOTAIS_TOTALACRESCIMO]  := 0,0)})
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] ,::aBoxTotal[a,TOTAIS_SUBTOTAL]        := 0,0)})  
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] ,::aBoxTotal[a,TOTAIS_VLRITENSALTER]   := 0,0)})	
				
				
				//ATUALIZA VALORES
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] ,::aBoxTotal[a,TOTAIS_TOTALDESCON]      += X[CONSUMIVEL_TOTALDES],0)})
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] ,::aBoxTotal[a,TOTAIS_TOTALACRESCIMO]   += X[CONSUMIVEL_TOTALACR],0)})
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] ,::aBoxTotal[a,TOTAIS_SUBTOTAL]         += X[CONSUMIVEL_SUBTOTAL],0)})  
				aEval(::aBoxItem,{|X| IIF(X[1] == ::aBoxTotal[a,TOTAIS_CODEQP] ,::aBoxTotal[a,TOTAIS_VLRITENSALTER]    += X[CONSUMIVEL_UNITALTE],0)})
				
				//SOMA VALOR DO EQUIPAMENTO
				::aBoxTotal[a,TOTAIS_SUBTOTAL] += ::aBoxTotal[a,TOTAIS_VLREQP] //+ ::aBoxTotal[a,TOTAIS_VLRACESSO]
			
			
		Next a
		
		::aRetTotal  := ::aBoxTotal
		::aRetItem   := ::aBoxItem

Return .T.
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | RecriaCombo  | Autor: Samuel Schneider |   | Data |12/03/19|||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | RecriaCombo - Recria objeto combo atualizado			   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD RecriaCombo()  CLASS DESCONTOPRICING
    
	Local aCrv    := oBrwEqp:AARRAY[oBrwEqp:nat][16]
	Local nPsoCrv := 0 
	
	aCombCrv         := {}
	cCrvCombo        := ""
	aEval(aCrv,{|x| aadd(aCombCrv,x[4])}) 
	
	FreeObj(oCrvCombo)
	oCrvCombo := TComboBox():New(aLin[2], 002,{|u|if(PCount()>0,cCrvCombo:=u,cCrvCombo)},aCombCrv,120,018,oGetField,,{||  Self:TrocaCurva(cCrvCombo)},,,,.T.,,,,,,,,,'cCrvCombo')		
	oCrvCombo:SetHeight( 38 )
	
	If !Empty(aCombCrv) //SE ENCONTRAR CURVA PARA O CONSUMIVEL EM FOCO
		If empty(oBrwEqp:AARRAY[oBrwEqp:nat][18]) //SE AINDA NAO FOI SELECIONADA  OU CARREGADA ALGUMA CURVA
			//oCrvCombo:SetItems(aCombCrv)  //ADICIONA O ARRAY DE CURVAS NO OBJETO  COMBOBOX
			aEval(aCrv,{|x| iif(x[1],cCrvPad := x[4],.F.)}) // PEGA O NOME DA TABELA DE CURVA PADRAO DO CONSUMIVEL EM FOCO
			nPsoCrv := aScan(aCrv,{|x| x[1]})  //RETORNA O INDICE DESTA TABELA PADRAO
			oCrvCombo:Select(nPsoCrv) //SETA A SELECAO DELA NO COMBO
			oBrwEqp:AARRAY[oBrwEqp:nat][18] := cCrvPad //GRAVO NO ARRAY NA POSICAO 18 O NOME DESTA SELECIONADA
		Else
			nPsoCrv := aScan(aCrv,{|x| alltrim(x[4]) == Alltrim(oBrwEqp:AARRAY[oBrwEqp:nat][18]) }) //RETORNA O INDICE DA TABELA JA SELECIONADA
			oCrvCombo:Select(nPsoCrv) //SETA A SELECAO DELA NO COMBO.
		EndIf	
	EndIf
	oCrvCombo:Refresh()

Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | RefreshDesc  | Autor: Samuel Schneider |   | Data |12/03/19|||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | RefreshDesc - Refresh dos objetos Desconto				   |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|
*/
METHOD RefreshDesc(oPanel,lRef)  CLASS DESCONTOPRICING
    
    If Valtype(oSayTit1) == 'O'
	
	   If lRef 
	   
	    cSayTit1 := ""
	    cSayCon1 := ""
	    cSayTit2 := ""
	    cSayCon2 := ""
	    cSayTit3 := ""
	    nSayCon3 := Nil
	    cSayTit4 := ""
	    nSayCon4 := Nil
	    cSayTit5 := ""
	    nSayCon5 := Nil
	    cSayTit6 := ""
	    nSayCon6 := Nil
	   	cSayTit7 := ""
	    nSayCon7 := Nil
	    cSayTit8 := ""
	    nSayCon8 := Nil
	   	cSayTit9 := ""
	    nSayCon9 := Nil
	    
	    nGetTO := 0
    	nGetTD := 0 
    	nGetTD := 0
    	nGetTG := 0
    	cSayTO := ""
    	cSayTD := "" 
    	cSayTA := ""
    	cSayTG := ""	    	    	    	    	    
	   
	   EndIf       
	   
	    Freeobj(oSayTit1)
	    Freeobj(oSayCon1)
	    Freeobj(oSayTit2)
	    Freeobj(oSayCon2)
	    Freeobj(oSayTit3)
	    Freeobj(oSayCon3)
	    Freeobj(oSayTit4)
	    Freeobj(oSayCon4)
	    Freeobj(oSayTit5)
	    Freeobj(oSayCon5)
	    Freeobj(oSayTit6)
	    Freeobj(oSayCon6)
	    Freeobj(oSayTit7)
	    Freeobj(oSayCon7)
	    Freeobj(oSayTit8)
	    Freeobj(oSayCon8)
	    Freeobj(oSayTit9)
	    Freeobj(oSayCon9)
	    
	    Freeobj(oSayTO)
		Freeobj(oSayTD)
		Freeobj(oSayTA)
		Freeobj(oSayTG)
		Freeobj(oGetTO) 
    	Freeobj(oGetTD) 
		Freeobj(oGetTA)
		Freeobj(oGetTG)
		
	   	oPanel:Refresh()
	 	oPanel:SetFocus()
	
	EndIf
	
Return


Static Function isLow(cCrvPad,cCrvAlt)

	Local lRet := .F.
		If cCrvAlt == 'LOWPRICE' .and. ALLTRIM(cCrvPad) $ 'BUDGET|HIGHPRICE' 
			lRet := .T.
		ElseIf cCrvAlt $ 'BUDGET|LOWPRICE' .and. ALLTRIM(cCrvPad) == 'HIGHPRICE' 
			lRet := .T.
		EndIf
			
Return lRet

