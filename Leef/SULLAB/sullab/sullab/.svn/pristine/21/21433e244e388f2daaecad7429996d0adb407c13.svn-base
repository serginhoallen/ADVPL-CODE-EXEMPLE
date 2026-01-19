#INCLUDE "TOTVS.CH" 
#INCLUDE "FWMVCDEF.CH"   

User Function TestTela2()

	Local aSizeMain := FWGetDialogSize( oMainWnd )
   	Local aLin  := {02,10,24} 
	Local oFont := TFont():New("Tahoma",08,12,,.T.,,,,.T.) 

	
    Private oRed	 := LoadBitmap(GetResources(),"BR_VERMELHO")
    
	//FAMILIAS
    Private oListFam  := Nil
    Private aColFam  := {"Marca"," ","Descrição"}
    Private aSizeFam  := {05,05,30}
    Private aBrwFam  := {{.F.,oRed,'',''}} 
    
    //EXAMES
    Private oListExa  := Nil
    Private aColExa   := {"Marca"," ","Exame","Familia","Rotina/Mes"}
    Private aSizeExa  := {05,05,30,30,10}
    Private aBrwExa   := {{.F.,oRed,'','','','',0}}
                                                    
    //CONSUMIVEIS
    Private oListCon  := Nil
    Private aColCon   := {"Descrição","Tipo","Desc.Cons","Qtda","Vlr","Desconto%","Total","Total c/ Desconto"}
    Private aSizeCon  := {30,10,30,10,10,10,10,10}
    Private aBrwCon   := {{'','','','','','',0,0,0,0,0}}
    
     //ACESSORIOS
    Private oListAce  := Nil
    Private aColAce   := {'Marca','','Descrição','Quantidade','Valor'}
    Private aSizeAce  := {05,05,30,10,10}
    Private aBrwAce   := {{.F.,oRed,'',0,0}}
    
     //TOTAIS
    Private oListTot  := Nil
    Private aColTot   := {"Marca","","Descr.Maquina" ,"Qtd.Eqp","Vlr.Eqp","Total Cons.","Total Qtd","Total Vlr Item","Vlr.Acessórios","Total","Total c/ Desconto"}
    Private aSizeTot  := {10,10,30,10,10,10,10,10,10,10,10}
    Private aBrwTot   := {{.F.,oRed,'','',0,0,0,0,0,0,0,0}}   
    
    Private oDlgPrice := Nil
    Private oBoxFami  := Nil
    Private oBoxExam  := Nil
    Private oBoxTota  := Nil
    Private oAreaBut  := Nil

	Private cSelEqp   := "" //EQUIPAMENTO SELECIONADO 
	
	Private bClose	  := {|| MsgYesNo( "Deseja sair ?" ) }  


	Private oPropost := Nil
	Private oOportun := Nil
	Private oRevPro  := Nil
	Private oRevOpr  := Nil  
	Private oMOTBX   := Nil
	Private oCheck1  := Nil

	Private cPropost := '000045'
	Private cRevPro  := '01'
	Private cOportun := '000052'
	Private cRevOpr  := '01' 
	Private cMOTBX   := "Comodato" 
	
	Private lUsado   := .T.
	
	oDlgPrice := MSDialog():New(000,000,aSizeMain[03],aSizeMain[04],"SULLAB-PRICING",,,,nOr( WS_VISIBLE, WS_POPUP ),CLR_BLACK,CLR_WHITE,,,.T.) 
    //CalcCabec(aSizeMain)
 
	@ 000, 000 MSPANEL oPanelTop OF oDlgPrice SIZE 000,60 COLOR CLR_WHITE, CLR_WHITE
	oPanelTop:Align := CONTROL_ALIGN_TOP
	
	@ aLin[01]+2,002 SAY "Proposta:" FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[01],047 MSGET oPropost VAR cPropost SIZE 140,08 WHEN .F.  PIXEL OF   oPanelTop
	
	@ aLin[02]+7,002 SAY "Oportunidade:" FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[02]+5,047 MSGET oOportun VAR cOportun SIZE 140,08 WHEN .F. PIXEL OF  oPanelTop
	
	
	@ aLin[01]+2,190 SAY "Rev.Proposta:" FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[01],250 MSGET oRevPro VAR cRevPro SIZE 40,08 WHEN .F.  PIXEL OF   oPanelTop
	
	@ aLin[02]+7,190 SAY "Rev.Oportunidade:" FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[02]+5,250 MSGET oRevOpr VAR cRevOpr SIZE 40,08 WHEN .F. PIXEL OF  oPanelTop
		
	@ aLin[01]+2,300  SAY "Modalidade:"  FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	//@ aLin[01],230    MSCOMBOBOX oMOTBX VAR cMOTBX ITEMS aTiposMod WHEN .F. SIZE 140, 08 OF oPanelTop PIXEL 
	@ aLin[01],340  MSGET oMOTBX VAR cMOTBX SIZE 140,08 WHEN .F. PIXEL OF oPanelTop 
		
	oCheck1 := TCheckBox():New(aLin[02]+7,300,'Equipamento usado',{||lUsado},oPanelTop,100,210,,,oFont,,CLR_HBLUE,,,.T.,,,.F.)
	/*
	@ 000, 000 MSPANEL oPanelMenu OF oPanelTop SIZE 000,022 COLOR CLR_BLACK, CLR_BLACK
	oPanelMenu:Align := CONTROL_ALIGN_BOTTOM
	
	@ 000, 000 MSPANEL oPanelButton OF oPanelMenu SIZE 000,000
	oPanelButton:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bg_menu.png" SIZE 000,22 OF oPanelButton PIXEL NO BORDER
	oImg:lStretch := .T.
	oImg:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_space.png" SIZE 3,22 OF oPanelButton PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_LEFT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_menu_esq.png" SIZE 6.5,22 OF oPanelButton PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_LEFT
	
	@ 000, 000 MSPANEL oPanelClose OF oPanelMenu SIZE 040,000
	oPanelClose:Align := CONTROL_ALIGN_RIGHT
	
	oClose := TButton():New( 000, 000,"Sair",oPanelClose,{|| IIf(eval( bClose ),(oDlgPrice:End()),) }, 035, 010,,,, .T.,,,, {|| .T.}, {|| .T.})
	oClose:Align := CONTROL_ALIGN_LEFT
	oClose:SETCSS( u_MyGetCSS( "STYLE_BTN_CLOSE" ) )
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_menu_dir.png" SIZE 13,22 OF oPanelClose PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_RIGHT
	
	@ 000, 000 MSPANEL oPanelCenter OF oDlgPrice SIZE 000,030 COLOR CLR_BLUE, CLR_WHITE
	oPanelCenter:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000, 000 MSPANEL oPanelSpace OF oPanelCenter SIZE 000,006
	oPanelSpace:Align := CONTROL_ALIGN_TOP
	
	@ 000, 000 MSPANEL oPanelBottom OF oDlgPrice SIZE 000,028.5
	oPanelBottom:Align := CONTROL_ALIGN_BOTTOM
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bottom_bg.png" SIZE 000,28.5 OF oPanelBottom PIXEL NO BORDER
	oImg:lStretch := .T.
	oImg:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bottom_img.png" SIZE 147,28.5 OF oPanelBottom PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_LEFT
	
	
	@ 000, 000 MSPANEL oDlgPar OF oPanelCenter SIZE 000,300 
	
	oDlgPar:Align := CONTROL_ALIGN_ALLCLIENT
    */
    oLayer := FWLayer():New()
	oLayer:Init(oDlgPrice,.F., .F.)
	oLayer:AddLine("L01",100,.T.) 
	
	oLayer:AddCollumn( "Col01", 30, .F. , "L01"  )
	oLayer:AddCollumn( "Col02", 70, .F. , "L01"  )
	//oLayer:AddCollumn( "Col03", 10, .F. , "L01"  )
	
	//BOX DAS FAMILIAS
	oLayer:AddWindow ( "Col01", "FAMILIA", "F A M I L I A S", 100, .F.,.F., , "L01" )
	oBoxFami := oLayer:GetWinPanel( "Col01", "FAMILIA", "L01" )
	
	//BOX DOS CONSUMIVEIS X CURVAS X TOTALIZADORES
	oLayer:AddWindow ( "Col02", "EXAMES", "E X A M E S",50, .F.,.F., , "L01" )
	oBoxExam := oLayer:GetWinPanel( "Col02", "EXAMES", "L01" ) 
	
	oLayer:AddWindow ( "Col02", "ITENS-TOTAIS", "I T E N S & T O T A I S",50, .F.,.F., , "L01" )    
	oBoxTota := oLayer:GetWinPanel( "Col02", "ITENS-TOTAIS", "L01" )
	
	//CRIA OBJETOS BOX/FOLDERS
	oListFam := TWBrowse():New(0,0,100,100,,aColFam,aSizeFam,oBoxFami)
	oListExa := TWBrowse():New(0,0,100,100,,aColExa,aSizeExa,oBoxExam)    
	
	oFolder := TFolder():New(0,0,{'Consumíveis','Totais'},{},oBoxTota,,,,.T.,.F.,100,100) 
	oFolder:Align := CONTROL_ALIGN_ALLCLIENT
	oListCon := TWBrowse():New(0,0,100,100,,aColCon,aSizeCon,oFolder:aDialogs[1])
	oListTot := TWBrowse():New(0,0,100,100,,aColTot,aSizeTot,oFolder:aDialogs[2])
	
	oDlgPrice:Activate() 
    
Return 


/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | CalcCabec  | Autor: Samuel Schneider |  | Data   |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | CalcCabec - Cabeçalho do calculo Pricing	   	           |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/

Static Function CalcCabec(aFullSize)
    
 	Local aLin  := {02,10,24} 
	Local oFont := TFont():New("Tahoma",08,12,,.T.,,,,.T.) 
 
	@ 000, 000 MSPANEL oPanelTop OF oDlgPrice SIZE 000,60 COLOR CLR_WHITE, CLR_WHITE
	oPanelTop:Align := CONTROL_ALIGN_TOP
	
	@ aLin[01]+2,002 SAY "Proposta:" FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[01],047 MSGET oPropost VAR cPropost SIZE 140,08 WHEN .F.  PIXEL OF   oPanelTop
	
	@ aLin[02]+7,002 SAY "Oportunidade:" FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[02]+5,047 MSGET oOportun VAR cOportun SIZE 140,08 WHEN .F. PIXEL OF  oPanelTop

	@ aLin[01]+2,190 SAY "Rev.Proposta:" FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[01],250 MSGET oRevPro VAR cRevPro SIZE 40,08 WHEN .F.  PIXEL OF   oPanelTop
	
	@ aLin[02]+7,190 SAY "Rev.Oportunidade:" FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[02]+5,250 MSGET oRevOpr VAR cRevOpr SIZE 40,08 WHEN .F. PIXEL OF  oPanelTop
		
	@ aLin[01]+2,300  SAY "Modalidade:"  FONT oFont COLOR CLR_BLUE Pixel Of oPanelTop
	@ aLin[01],340  MSGET oMOTBX VAR cMOTBX SIZE 140,08 WHEN .F. PIXEL OF oPanelTop 
	
	oCheck1 := TCheckBox():New(aLin[02]+7,300,'Equipamento usado',{|| lUsado},oPanelTop,100,210,,,oFont,,CLR_HBLUE,,,.T.,,,.F.)
	
	@ 000, 000 MSPANEL oPanelMenu OF oPanelTop SIZE 000,022 COLOR CLR_BLACK, CLR_BLACK
	oPanelMenu:Align := CONTROL_ALIGN_BOTTOM
	
	@ 000, 000 MSPANEL oPanelButton OF oPanelMenu SIZE 000,000
	oPanelButton:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bg_menu.png" SIZE 000,22 OF oPanelButton PIXEL NO BORDER
	oImg:lStretch := .T.
	oImg:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_space.png" SIZE 3,22 OF oPanelButton PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_LEFT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_menu_esq.png" SIZE 6.5,22 OF oPanelButton PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_LEFT
	
	@ 000, 000 MSPANEL oPanelClose OF oPanelMenu SIZE 040,000
	oPanelClose:Align := CONTROL_ALIGN_RIGHT
	
	oClose := TButton():New( 000, 000,"Sair",oPanelClose,{|| IIf(eval( bClose ),(oDlgPrice:End()),) }, 035, 010,,,, .T.,,,, {|| .T.}, {|| .T.})
	oClose:Align := CONTROL_ALIGN_LEFT
	oClose:SETCSS( u_MyGetCSS( "STYLE_BTN_CLOSE" ) )
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_menu_dir.png" SIZE 13,22 OF oPanelClose PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_RIGHT
	
	@ 000, 000 MSPANEL oPanelCenter OF oDlgPrice SIZE 000,030 COLOR CLR_BLUE, CLR_WHITE
	oPanelCenter:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000, 000 MSPANEL oPanelSpace OF oPanelCenter SIZE 000,006
	oPanelSpace:Align := CONTROL_ALIGN_TOP
	
	@ 000, 000 MSPANEL oPanelBottom OF oDlgPrice SIZE 000,028.5
	oPanelBottom:Align := CONTROL_ALIGN_BOTTOM
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bottom_bg.png" SIZE 000,28.5 OF oPanelBottom PIXEL NO BORDER
	oImg:lStretch := .T.
	oImg:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bottom_img.png" SIZE 147,28.5 OF oPanelBottom PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_LEFT
	
	
	@ 000, 000 MSPANEL oDlgPar OF oPanelCenter SIZE 000,300 
	
	oDlgPar:Align := CONTROL_ALIGN_ALLCLIENT

Return