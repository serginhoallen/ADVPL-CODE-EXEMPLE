#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH" 
#INCLUDE "FWMVCDEF.CH"     

//BOX FAMILIA
#DEFINE FAMILIA_MARCA 01
#DEFINE FAMILIA_LEGEN 02
#DEFINE FAMILIA_CODIG 03
#DEFINE FAMILIA_DESCR 04

//BOX EXAMES
#DEFINE EXAME_MARCA    01
#DEFINE EXAME_LEGEN    02
#DEFINE EXAME_CODEXAME 03
#DEFINE EXAME_DESEXAME 04
#DEFINE EXAME_ROTINA   05
#DEFINE EXAME_DESFAMIL 06
#DEFINE EXAME_CODFAMIL 07

//BOX CONSUMIVEIS
#DEFINE CONSUMIVEL_CODEQP   01
#DEFINE CONSUMIVEL_DESEQP   02
#DEFINE CONSUMIVEL_TIPO     03
#DEFINE CONSUMIVEL_CODCON   04
#DEFINE CONSUMIVEL_DESCON   05
#DEFINE CONSUMIVEL_EXAME    06
#DEFINE CONSUMIVEL_QTDA     07
#DEFINE CONSUMIVEL_VALUNT   08
#DEFINE CONSUMIVEL_DESCONT  09
#DEFINE CONSUMIVEL_TOTAL    10
#DEFINE CONSUMIVEL_TOTALDES 11
#DEFINE CONSUMIVEL_ACRESCIM 12
#DEFINE CONSUMIVEL_ACRESCIM 12

//BOX ACESSORIOS
#DEFINE ACESSORIOS_MARCA 01
#DEFINE ACESSORIOS_LEGEN 02
#DEFINE ACESSORIOS_DESCR 03
#DEFINE ACESSORIOS_QUANT 04 
#DEFINE ACESSORIOS_VALOR 05
#DEFINE ACESSORIOS_CODITEM 06
#DEFINE ACESSORIOS_CODEQP 07

//BOX TOTAIS
#DEFINE TOTAIS_MARCA          01
#DEFINE TOTAIS_LEGEN          02
#DEFINE TOTAIS_CODEQP         03
#DEFINE TOTAIS_DESCEQP        04
#DEFINE TOTAIS_QUANTI         05 
#DEFINE TOTAIS_VLREQP         06
#DEFINE TOTAIS_TOTCON         07
#DEFINE TOTAIS_TOTQUANT       08 
#DEFINE TOTAIS_TOTVLRTIT      09
#DEFINE TOTAIS_VLRACESSO      10
#DEFINE TOTAIS_TOTALGERAL  	  11
#DEFINE TOTAIS_TOTALDESCON    12
#DEFINE TOTAIS_ACESSORIOS     13
#DEFINE TOTAIS_ACESSORIOSBKP  14  
#DEFINE TOTAIS_CODPRODEQP     15 
#DEFINE TOTAIS_EQUIPAMENTO    16
#DEFINE TOTAIS_EQUIPAMENTOBKP 17 

//BOX SELECT EQUIPAMENTOS
#DEFINE SELEQP_MARCA         01
#DEFINE SELEQP_CODIGO        02
#DEFINE SELEQP_DESCRI        03
#DEFINE SELEQP_QUANTI        04
#DEFINE SELEQP_NUMSER        05
#DEFINE SELEQP_ANOFAB        06
#DEFINE SELEQP_VALOR         07
#DEFINE SELEQP_ESTADO        08
#DEFINE SELEQP_CODORI        09
 
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | SULACALC    | Autor: Samuel Schneider|   | Data | 12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | Tela para calulo do orçamento. Usuario podera escolher     |||
|||			  | a modalidade, exame informar ametrica e sistema ira listar |||
|||			  | quais os equipamentos e consumiveis são necessarios        |||
|||			  | como tambem o valor total para tal orçamento               |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|  													       |||
|||-----------+------------------------------------------------------------|||
||| Retorno   |											         		   |||
|||-----------+------------------------------------------------------------|||
|||  Uso      |                                                            |||
|||-----------+------------------------------------------------------------|||
|||                           ULTIMAS ALTERACOES                           |||
|||-------------+--------+-------------------------------------------------|||
||| Programador      | Data     | Motivo da Alteracao                      |||
|||-------------+--------+-------------------------------------------------|||
|||-------------+--------+-------------------------------------------------|||
|============================================================================|
|============================================================================|*/
User Function xTelaNova()
    		
	Local aSizeMain := FWGetDialogSize( oMainWnd ) 
	Local aLin 		:= {02,10,24} 
	
	Private nOpcao     := 3 
	Private lUsado     := .T.
	Private oMOTBX     := Nil
	Private cMOTBX     := Nil
	Private aTiposMod  := {{'1','Comodato'},{'2','Aluguel'},{'3','Leasing'},{'4','Venda'}}
	
	//FONTES
	Private oFont 	:= TFont():New("Tahoma",08,12,,.T.,,,,.T.)
	Private oFont2	:= TFont():New("Verdana",08,12,,.T.,,,,.T.)
	Private oFont3	:= TFont():New("Courier New",09,12,,.T.,,,,.T.)
	Private oFont4	:= TFont():New("Tahoma",10,14,,.T.,,,,.T.)	
   
    //OBJETO CORES/MARK  
    Private oRed	 := LoadBitmap(GetResources(),"BR_VERMELHO")
	Private oGreen	 := LoadBitmap(GetResources(),"BR_VERDE")
	Private oYellow	 := LoadBitmap(GetResources(),"BR_AMARELO")
	Private oBlue    := LoadBitmap(GetResources(),"BR_AZUL")
	Private oBlack	 := LoadBitmap(GetResources(),"BR_PRETO")
	Private oOrange	 := LoadBitmap(GetResources(),"BR_LARANJA")	
	Private oOk		 := LoadBitmap(GetResources(),"LBOK")
	Private oNO	     := LoadBitmap(GetResources(),"LBNO")
	
    Private oDlgCrv   := Nil
    Private oFolder   := Nil 
    
        
    //ISTANCIA CLASSE PRICING   
     
	Private oPricing  := PRICING():new()
	Private oDesconto := DESCONTOPRICING():New()
	Private oEqpAces  := ACESSORIOS():New() 
   	Private oEqpto    := EQUIPAMENTO():New() 
     	 
	//LOAD DO MODELO DE DADOS  FATA600
   
	Private oModel   	 := FWModelActive()
	Private aHeadSrv	 := {}
	Private aAccessory   := {}
	Private aColsSrv 	 := {}
	Private aPrdDetail   := {}  
	Private aAceDetail   := {}
	Private aProduct	 := {}
	Private aRetSimula   := {}
	Private aCposObrig   := { "ADY_TABELA", "ADY_TES", "ADY_CONDPG" }	
	Private oMdlADY	     := oModel:GetModel("ADYMASTER")
	Private oMdlPrd	     := Nil
	Private cProposta	 := oMdlADY:GetValue("ADY_PROPOS")
	Private cPrevis  	 := oMdlADY:GetValue("ADY_PREVIS")
	Private cOportunida  := oMdlADY:GetValue("ADY_OPORTU")
	Private cRevisa		 := oMdlADY:GetValue("ADY_REVISA")
	Private cModalidade  := oMdlADY:GetValue("ADY_MODALI")
	Private cTabPrc	     := oMdlADY:GetValue("ADY_TABELA")
	Private nDcQtdVen	 := GetSX3Cache("ADZ_QTDVEN","X3_DECIMAL")
	Private oMdlPrd      := oModel:GetModel("ADZPRODUTO")
	Private oMdlAce      := oModel:GetModel("ADZACESSOR")
		
	Private nOpcao       := oModel:GetOperation()  
	Private lCalcOK      := .F.      
    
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
    //Private aColCon   := {"Descrição","Tipo","Desc.Cons","Qtda","Valor Unit.","Desconto%","Acréscimo%","Total","Total c/ Desconto"}
    Private aColCon   := {"Descrição","Tipo","Desc.Cons","Qtda","Valor Unit.","Total"}
    Private aSizeCon  := {30,10,30,10,10,10
    Private aBrwCon   := {{'','','',0,0,0,0,0,0}}
    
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
    
    //TOTAIS SELECAO DE EQUIPAMENTOS
	Private oListNovo  := Nil
	Private oListSemi  := Nil             
	Private aListNovo   := {}
	Private aListSemi   := {} 
    
    Private oDlgPrice := Nil
    Private oBoxFami  := Nil
    Private oBoxExam  := Nil
    Private oBoxTota  := Nil
    Private oAreaBut  := Nil
    
    Private nQtdEqpSelTot := 0 //QUANTIDADE DE EQUIPAMENTOS SELECIONADOS
	Private nVlEqpSelTot  := 0 //VALOR TOTAL DOS EQUIPAMENTOS SELECIONADOS
    
    Private aEquiSel  := {}

	Private cSelEqp      := "" //EQUIPAMENTO SELECIONADO
	
	oPricing:cProposta := cProposta
	oPricing:cRevisao  := cPrevis
	If oPricing:calculo()
		oPricing:carregaCalc(nOpcao == MODEL_OPERATION_UPDATE)
	EndIf

    //INICIO DA CONSTRUÇÃO - TELA PRINCIAL
	oDlgPrice := MsDialog():New( aSizeMain[1], aSizeMain[2], aSizeMain[3], aSizeMain[4], "SULLAB-PRICING", , , , nOr( WS_VISIBLE, WS_POPUP ), , , , , .T. , , , , .F. )
	@ 002, 000 MSPANEL oPanelTop OF oDlgPrice RAISED SIZE 000,30 COLOR CLR_WHITE, CLR_WHITE   
	oPanelTop:Align := CONTROL_ALIGN_TOP   
	
	oPropost := Nil
	oOportun := Nil
	oRevPro  := Nil
	oRevOpr  := Nil 

	cPropost := cProposta
	cRevPro  := cPrevis
	cOportun := cOportunida
	cRevOpr  := cRevisa
	
	//Atualiza nome da modalidade de venda
	aEval(aTiposMod,{|x| IIF(x[1]== cModalidade,cMOTBX := x[2],.F.)})
		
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
		
    oCheck1 := TCheckBox():New(aLin[02]+7,300,'Equipamento usado',{|| lUsado },oPanelTop,100,210,,,oFont,,CLR_HBLUE,,,.T.,,,{|| .F.})
	
	oLayer := FWLayer():New()
	oLayer:Init(oDlgPrice,.F., .F.)
	oLayer:AddLine("L01",100,.T.)
	
	oLayer:AddCollumn( "Col01", 20, .F. , "L01"  )
	oLayer:AddCollumn( "Col02", 70, .F. , "L01"  )
	oLayer:AddCollumn( "Col03", 10, .F. , "L01"  )
	
	//BOX DAS FAMILIAS
	oLayer:AddWindow ( "Col01", "FAMILIA", "F A M I L I A S", 100, .F.,.F., , "L01" )
	oBoxFami := oLayer:GetWinPanel( "Col01", "FAMILIA", "L01" )
	
	//BOX DOS CONSUMIVEIS X CURVAS X TOTALIZADORES
	oLayer:AddWindow ( "Col02", "EXAMES", "E X A M E S",50, .F.,.F., , "L01" )
	oBoxExam := oLayer:GetWinPanel( "Col02", "EXAMES", "L01" ) 
	
	oLayer:AddWindow ( "Col02", "ITENS-TOTAIS", "I T E N S & T O T A I S",50, .F.,.F., , "L01" )    
	oBoxTota := oLayer:GetWinPanel( "Col02", "ITENS-TOTAIS", "L01" )
	
	//BOX FUNCOES
	oLayer:AddWindow("Col03","FUNCOES","F U N Ç Õ E S" ,100,.F.,.F.,,"L01") 
	oAreaBut := oLayer:GetWinPanel("Col03","FUNCOES","L01")
	
	//CRIA OBJETOS BOX/FOLDERS
	oListFam := TWBrowse():New(0,0,100,100,,aColFam,aSizeFam,oBoxFami)
	oListExa := TWBrowse():New(0,0,100,100,,aColExa,aSizeExa,oBoxExam)    
	
	oFolder := TFolder():New(0,0,{'Totais','Consumiveis'},{},oBoxTota,,,,.T.,.F.,100,100) 
	oFolder:Align := CONTROL_ALIGN_ALLCLIENT                                     
	oListTot := TWBrowse():New(0,0,100,100,,aColTot,aSizeTot,oFolder:aDialogs[1])
	oListCon := TWBrowse():New(0,0,100,100,,aColCon,aSizeCon,oFolder:aDialogs[2])

	RetFamilias()
	RetExames()
	RetConsumi()
	RetTotais()
	RetFuncoes(oAreaBut)

	oDlgPrice:Activate() 
	 
Return()
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function RetFamilias(oPanel)
	
	If !Empty(oPricing:aFamilias)
		aBrwFam := oPricing:aFamilias 
	EndIf
	
	oListFam:Align := CONTROL_ALIGN_ALLCLIENT
	oListFam:SetArray( aBrwFam )
	oListFam:bLine := {|| {IIF(aBrwFam[oListFam:nAt][FAMILIA_MARCA],oOk,oNo),;
						   aBrwFam[oListFam:nAt][FAMILIA_LEGEN],;
   					   	   aBrwFam[oListFam:nAt][FAMILIA_DESCR]}}
 
   	If nOpcao <> MODEL_OPERATION_VIEW				   	   
	   	oListFam:BlDblClick := {|| iif(SelLinha(),AtuDados(),.F.)}				   	   
	EndIf
	   	
	oListFam:SetFocus()
	oListFam:nAt   := 1

Return 
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function AtuDados()
   
	Local bBlock := {|| U_MarcaUM(aBrwFam,oListFam,FAMILIA_LEGEN),;
	 				    oListFam:DrawSelect(),;
	 				    AtuBoxExam(oListFam),;
	 				    oListFam:Refresh()}
	FWMsgRun(,bBlock,,"Carregando...")  
		
Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function RetExames()
	
	If !Empty(oPricing:aExames)
		aBrwExa := oPricing:aExames 
	EndIf	
	
	oListExa:Align := CONTROL_ALIGN_ALLCLIENT
	oListExa:SetArray( aBrwExa )
	oListExa:bLine := {|| {	IIF( aBrwExa[oListExa:nAt][EXAME_MARCA],oOk,oNo),;
								 aBrwExa[oListExa:nAt][EXAME_LEGEN],;
								 aBrwExa[oListExa:nAt][EXAME_DESEXAME],;
								 aBrwExa[oListExa:nAt][EXAME_DESFAMIL],;
								 TRANSFORM(aBrwExa[oListExa:nAt][EXAME_ROTINA],PesqPict("SUB","UB_QUANT"))}}
	
	If nOpcao <> MODEL_OPERATION_VIEW
		oListExa:BlDblClick := {||  IIF(EditaCol(aBrwExa,oListExa,EXAME_ROTINA),AtuBoxGerais(oListExa),.F.),oListExa:Refresh()}
	EndIf
	
	oListExa:nAt := 1 
	oListExa:Refresh()
	oListExa:SetFocus()
	
	oBoxExam:Refresh() 

Return
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function RetConsumi() 

	If !Empty(oPricing:aConsumiveis)
		aBrwCon := oPricing:aConsumiveis 
	EndIf
	//CONSUMIVEIS 
 	
	oListCon:Align := CONTROL_ALIGN_ALLCLIENT
	oListCon:SetArray( aBrwCon )
	oListCon:bLine := {|| { 	 aBrwCon[oListCon:nAt][CONSUMIVEL_DESEQP],;
								 aBrwCon[oListCon:nAt][CONSUMIVEL_TIPO],;
								 aBrwCon[oListCon:nAt][CONSUMIVEL_DESCON],;
								 TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_QTDA],PesqPict("SUB","UB_QUANT")),;
								 TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_VALUNT],PesqPict("SD2","D2_PRCVEN")),;
								 TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_DESCONT],PesqPict("SD2","D2_PRCVEN")),;
								 TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_ACRESCIM],PesqPict("SD2","D2_PRCVEN")),;
								 TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_TOTAL],PesqPict("SD2","D2_PRCVEN")),;
								 TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_TOTALDES],PesqPict("SD2","D2_PRCVEN"))}}  
								 
	If nOpcao <> MODEL_OPERATION_VIEW
		oListCon:BlDblClick := {|| ViewDesconto(),oListCon:Refresh()}  
	EndIf
		
	oListCon:SetFocus()
	oListCon:nAt   := 1 
	oListCon:Refresh()
	

	//TOTAIS
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function RetTotais()  
	
	If !Empty(oPricing:aTotais)
		aBrwTot := oPricing:aTotais 
	EndIf
	
	oListTot:Align := CONTROL_ALIGN_ALLCLIENT
	oListTot:SetArray( aBrwTot )
	oListTot:bLine := {|| {  IIF(aBrwTot[oListTot:nAt][TOTAIS_MARCA],oOk,oNo),;
	                           		   aBrwTot[oListTot:nAt][TOTAIS_LEGEN],;
			      					   aBrwTot[oListTot:nAt][TOTAIS_DESCEQP],;
			      					   aBrwTot[oListTot:nAt][TOTAIS_QUANTI],; 
			      					   TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_VLREQP],PesqPict("SD2","D2_PRCVEN")),;
				      				   aBrwTot[oListTot:nAt][TOTAIS_TOTCON],;
				      			  	   TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_TOTQUANT],PesqPict("SD2","D2_PRCVEN")),;
				      			  	   TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_TOTVLRTIT],PesqPict("SD2","D2_PRCVEN")),; 
				      			  	   TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_VLRACESSO],PesqPict("SD2","D2_PRCVEN")),;
				      			  	   TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_TOTALGERAL],PesqPict("SD2","D2_PRCVEN")),;
				      			  	   TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_TOTALDESCON],PesqPict("SD2","D2_PRCVEN"))}}    
				      			  	   
	If nOpcao <> MODEL_OPERATION_VIEW			      			  	   
		oListTot:BlDblClick := {|| VldColTotal(),oListTot:Refresh()}							 
	EndIf
		
	oListTot:SetFocus()
	oListTot:nAt   := 1
	oListTot:Refresh()    
	
Return
  
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function VldColTotal()
	Local cPic := PesqPict("SUB","UB_QUANT",TamSx3("UB_QUANT")[1],oListTot:nAT)
	Local nQtdOld := aBrwTot[oListTot:nAt,TOTAIS_QUANTI]
	Local nQtdNew := 0 
	
	If oListTot:colpos == 1 //COLUNA [MARCAR/DESMARCAR]
		
		If !Empty(oPricing:aEqps) 
			aEval(oPricing:aEqps,{|x| IIF(x[SELEQP_ESTADO] == '1',aAdd(aListNovo,x),.F.)})
			aEval(oPricing:aEqps,{|x| IIF(x[SELEQP_ESTADO] == '2',aAdd(aListSemi,x),.F.)})
		EndIf
	    
	    If  ShowEqps()
	       
	        //MARCA O REGISTRO
			U_MarcaUM(aBrwTot,oListTot,TOTAIS_LEGEN)
			
			//ATUALIZA
			aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_QUANTI]      := nQtdEqpSelTot,0)})
			aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_VLREQP]      := nVlEqpSelTot ,0)})
		    aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_TOTALGERAL]  := nVlEqpSelTot ,0)})
		    aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_TOTALDESCON] := nVlEqpSelTot ,0)}) 
		    
		EndIf
	
	
	
	
	
	/*
	ElseIf oListTot:colpos == 4  .AND. aBrwTot[oListTot:nAt,TOTAIS_MARCA] //COLUNA [QTD DE EQUIPAMENTO](PODE SER ALTERADO)
		
		nQtdNew := U_selQtdEqp() 
		
		//ATUALIZA QUANTIDADE DO EQUIPAMENTO
		aBrwTot[oListTot:nAt,TOTAIS_QUANTI] := nQtdNew
		
		//RETIRA  O VALOR QUE JA ESTAVA CADASTRADO
		aBrwTot[oListTot:nAt,TOTAIS_TOTALGERAL] -= nQtdOld * aBrwTot[oListTot:nAt,TOTAIS_VLREQP]
	   	If aBrwTot[oListTot:nAt,TOTAIS_TOTALDESCON] > 0 
			aBrwTot[oListTot:nAt,TOTAIS_TOTALDESCON] -= nQtdOld * aBrwTot[oListTot:nAt,TOTAIS_VLREQP]
	   	EndIf
		
		//ATRIBUI NOVO VALOR
		aBrwTot[oListTot:nAt,TOTAIS_TOTALGERAL]     += aBrwTot[oListTot:nAt,TOTAIS_QUANTI] * aBrwTot[oListTot:nAt,TOTAIS_VLREQP] 
		If aBrwTot[oListTot:nAt,TOTAIS_TOTALDESCON] > 0 
			aBrwTot[oListTot:nAt,TOTAIS_TOTALDESCON] += aBrwTot[oListTot:nAt,TOTAIS_QUANTI] * aBrwTot[oListTot:nAt,TOTAIS_VLREQP]
		EndIf
	*/
	EndIf

Return 
 
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function RetFuncoes(oPanel)  

	Local bSave     := {|| IIF(PropSave(),oDlgPrice:End(),MsgInfo('Não foi possivel salvar o calculo','Atenção'))}
	Local aButtons  := {}
		                      
	AADD(aButtons,{ "&Salvar"		         , bSave ,"Processa o calculo dos eventos marcados no Grid, " +CRLF +"gerando o valor da oportunidade." } )
	//AADD(aButtons,{ "Dashboard"              , {|| CalcHis() } ,"Relatório dos Calculos " +CRLF +"ja realizaods." } )
	//AADD(aButtons,{ "Histórico"              , {|| HistCalc()} ,"Visualiza os historicos " +CRLF +"do sistema para esta rotina" } )
	AADD(aButtons,{ "Acessórios"             , {|| FWMsgRun(,{|| Acessorios()},,"Carregando Registro...") } ,"Visualiza os acessórios " +CRLF +"vinculados ao equipamento" } )
	AADD(aButtons,{ "Manutenção"             , {|| FWMsgRun(,{|| AViewMan()},,"Carregando Registro..."  ) } ,"Visualiza Manutenção " +CRLF +" por equipamento " } )
	//AADD(aButtons,{ "Análise Curva "         , {|| AjuCurva()} ,"Visualiza Curvas " +CRLF +" por consumível " } )
	//AADD(aButtons,{ "Simulação"              , {|| Simulacao() } ,"Visualiza Totais " +CRLF +" por equipamento " } )

	nAltBut 	:= 018
	nLinBut 	:= 000
	
	For nButt := 1 To Len( aButtons )
		&("oButt"+StrZero(nButt) ) := tButton():New(nLinBut, 000, aButtons[nButt][01]	,oPanel,aButtons[nButt][02]	,oPanel:nClientWidth/2,nAltBut,,/*oFont*/,,.T.,,,,{|| nOpcao <> MODEL_OPERATION_VIEW}/*bWhen*/)
		&("oButt"+StrZero(nButt) ):cTooltip := aButtons[nButt][03]
		&("oButt"+StrZero(nButt) ):SETCSS( U_MyGetCSS( "STYLE_BTN_COMFIRM" ) )
		nLinBut		+= nAltBut
	Next
	
Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function AtuBoxExam(oObj)
	Local cFamilia as character
	
	cFamilia := oObj:AARRAY[oObj:nAt][FAMILIA_CODIG]  
	
	If !Empty(cFamilia)
			aBrwExa := {}
		    oPricing:aExames:= oPricing:oExame:getExames(cFamilia)
			RetExames()	
	EndIf

Return()  

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function AtuBoxGerais(oObj)
    Local aExam as Array
    
    aExam := aClone(oObj:AARRAY)
    
    //LIMPA OS GRIDS   
	aBrwCon := {}
	aBrwTot := {}
    
   If aScan(aExam,{|x| x[1]}) > 0 //SE TEM ALGUM EXAME SELECIONADO
	
	   	   //CONSUMIVEIS
	   	   oPricing:aConsumiveis  := {}
	   	   oPricing:aConsumiveis  := oPricing:oConsumivel:retFormatCons(oPricing:oConsumivel:getConsumiveis(aExam))
	   	   
	   	   //TOTAIS 
	   	   oPricing:aTotais := {}
	   	   oPricing:aTotais := oPricing:oTotais:TotalCalculo(oPricing:oConsumivel:getConsumiveis(aExam))
    Else
    	ClearGridCT()
    EndIf  
    
    //ATUALIZA OS DOIS GRIDS
    RetConsumi()
    RetTotais() 
    
Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function ClearGridCT()
	
	oPricing:aConsumiveis  := {}
	oPricing:aTotais       := {}
	
	aBrwCon   := {{'','','','','','',0,0,0,0,0,0}}		
	aBrwTot   := {{.F.,oRed,'','',0,0,0,0,0,0,0,0}}

Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function SelLinha()
	
	Local lRet as logical
	lRet:= .T.
	
	If !Empty(oPricing:aExames)
		If MsgNoYes('Ao trocar Familia processo será recalculado','Atenção')
			//oPrice:oClearObj() 
			
	   		aBrwExa   := {{.F.,oRed,'','','','',0}}
			aBrwCon   := {{'','','','','','',0,0,0,0,0,0}}		
			aBrwTot   := {{.F.,oRed,'','',0,0,0,0,0,0,0,0}} 
			
			RetExames()
			RetConsumi()  
			RetTotais()  
			
		Else
			lRet := .F.
		EndIf
	EndIf
	
	
Return lRet   
                       
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao |  -														   |||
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
Static Function Acessorios()
	Local cEqp as character
    Local nPos  as numeric
    
    nPos := 0
    cEqp := oListTot:AARRAY[oListTot:nAt][TOTAIS_CODEQP] //CODIGO DO EQUIPAMENTO POSICIONADO.
    
    If(!Empty(oListTot:AARRAY[oListTot:nAt][TOTAIS_ACESSORIOSBKP]))
	   nPos  := TOTAIS_ACESSORIOSBKP
	ElseIf (!Empty(oListTot:AARRAY[oListTot:nAt][TOTAIS_ACESSORIOS]))
	   nPos  := TOTAIS_ACESSORIOS
	EndIf

	If nPos > 0  
	
		oEqpAces:nCol   := oListTot:nAt
		oEqpAces:nLinha := TOTAIS_CODEQP 
		oEqpAces:aAcess := oListTot:AARRAY[oListTot:nAt][nPos]
		oEqpAces:aEQP   := oListTot:AARRAY
		oEqpAces:cEQP   := cEqp
		If oEqpAces:Principal()
		
			oListTot:AARRAY[oListTot:nAt][TOTAIS_ACESSORIOSBKP] := aClone(oEqpAces:aAcess) 
	
			If(oListTot:AARRAY[oListTot:nAt][TOTAIS_TOTALDESCON]) > 0
				 oListTot:AARRAY[oListTot:nAt][TOTAIS_TOTALDESCON] -= oListTot:AARRAY[oListTot:nAt][TOTAIS_TOTALGERAL] - oEqpAces:nTotalEqp
			EndIf
	
			oListTot:AARRAY[oListTot:nAt][TOTAIS_TOTALGERAL] := oEqpAces:nTotalEqp
			oListTot:AARRAY[oListTot:nAt][TOTAIS_VLRACESSO]  := 0
	
			aEval(oEqpAces:aAcess,{|X| IIF(X[1],oListTot:AARRAY[oListTot:nAt][TOTAIS_VLRACESSO] += X[5],0)})
    
		EndIf
		
		oEqpAces:AceFree() //Libera Memoria

	Else

		MsgInfo('Não foram encontrados acessórios para o equipamento','Atenção')

	EndIf	

Return 


/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | AViewMan  | Autor: Samuel Schneider |   | Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | AViewMan - Visualiza  Manutenção da Maquina		           |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
Static Function AViewMan()
	
	Local aZE4 := ZE4->(GetArea())
	Local xCad := "Cadastro de Manutenções" 
	Local cCodMaq := oListTot:AARRAY[oListTot:nAt][TOTAIS_CODEQP]
	

	dbSelectArea("ZE4")
	dbSetOrder(1)  
	If dbSeek(xFilial("ZE4")+cCodMaq) 
		FWExecView(xCad,"VIEWDEF.SULA017",MODEL_OPERATION_VIEW,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/) 
	EndIf

Return

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | ViewDesconto  | Autor: Samuel Schneider|| Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | ViewDesconto - Tela para infomar % de desconto		       |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
Static Function ViewDesconto() 
	
	oDesconto:aBoxItem  := aBrwCon
	oDesconto:aBoxTotal := aBrwTot
   
	oDesconto:ViewDesconto()
	
	If oDesconto:lRetorno	
		aBrwCon := oDesconto:aRetItem
		aBrwTot := oDesconto:aRetTotal
		RetConsumi()
		RetTotais()		
	EndIf	

Return  

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | Salvar  | Autor: Samuel Schneider|| Data |12/03/19         |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | Salvar - Salva Calculo					    		       |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
Static Function PropSave() 

    Local lRet as Logical
    
    lRet := .F.    
	 
	aEval(aBrwTot,{|x| IIF(X[1],cSelEqp:=X[3],cSelEqp:= "")}) //Valido se foi selecionado o equipamento
	If !Empty(cSelEqp)  

		//If É UPADATE SEMPRE GERAR A PROXIMA REVISAO
		// SE O MODELO DE DADOS ESTA NA REVISAO 01 , JA VAI SALVAR AQUI A 02,
		//ENQUANTO UPDATE 
		//EndIf
		
		If nOpcao == 4
			oPricing:cRevisao := Soma1(cPrevis) 
		EndIf
		
		oPricing:aFamilias    := aClone(aBrwFam)
	    oPricing:aExames      := aClone(aBrwExa)
	    oPricing:aConsumiveis := aClone(aBrwCon) 
	    oPricing:aTotais      := aClone(aBrwTot)
	    oPricing:aEqps        := aClone(aEquiSel)	
    	
    	If oPricing:salvar(oMdlPrd,oMdlAce,cSelEqp,.T.)
			lRet := .T.
		EndIf
	EndIf	

Return lRet

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | EditaCol  | Autor: Samuel Schneider |   | Data   |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | EditaCol - Validar Editar Coluna do Grid      	           |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/
Static Function EditaCol(aArr,oObj,nPos)

	
	Local cPic     := PesqPict("SUB","UB_QUANT",TamSx3("UB_QUANT")[1],oObj:nAT)
	Local bViewMaq := {|| AViewMaq(aArr[oObj:nAt,1],aArr[oObj:nAt,6])}  
	Local lRet     := .F.
	
	If oObj:aheaders[oObj:nColpos]  == 'Rotina/Mes' 
		lEditCell(@aArr,oObj,cPic,nPos)
		If !aArr[oObj:nAt,1]   
			If aArr[oObj:nAt,nPos] > 0 
				aArr[oObj:nAt,1] := .T. //oOk,oNo 
				aArr[oObj:nAt,2] := oBlue
				lRet := .T.
			Else
				aArr[oObj:nAt,2] := oGreen
			EndIf
		Else
			If aArr[oObj:nAt,nPos] <= 0 
				aArr[oObj:nAt,1] := .F.
				aArr[oObj:nAt,2] := oGreen
			EndIf
			
		EndIf
	ElseIf oObj:aheaders[oObj:nColpos]  == 'Marca'
			If aArr[oObj:nAt,nPos]  > 0
	   			aArr[oObj:nAt,1] := !aArr[oObj:nAt,1]
	   			IIF(aArr[oObj:nAt,2] == oGreen,aArr[oObj:nAt,2]:= oBlue,aArr[oObj:nAt,2]:= oGreen)
	   			lRet := .T. 
	  		Else	
	  			MsgInfo("Registro não pode ser selecionado."+CRLF+"Quantidade não foi informada.","MARCAR REGISTRO")
	  		EndIf
	  		
	ElseIf oObj:aheaders[oObj:nColpos]  == 'Desconto%'
		ADescSlide()
		lRet := .t.
	ElseIf oObj:aheaders[oObj:nColpos]  == 'Maquina'
		FWMsgRun(,bViewMaq,,"Carregando Cadastro de Maquinas x Exames x Consumíveis..." )     
		lRet := .T.
	EndIf
    
	oObj:Refresh()
	oObj:SetFocus()	

	
RETURN lRet

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | EditaCol  | Autor: Samuel Schneider |   | Data   |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | EditaCol - Validar Editar Coluna do Grid      	           |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/

Static Function ShowEqps()

	Local aSizeEqp	 := FWGetDialogSize( oMainWnd )	 
	Local oDlgEqp    := Nil
	Local oEqpLayer  := Nil  
	Local oLNovos    := Nil
	Local oLSemi     := Nil
    Local aColNovo   := {"Marca","Codigo","Descrição","Quantidade"}
    Local aSizeNovo  := {05,30,20}
    Local aColSemi   := {"Marca","Nº Serie","Ano","Valor"}
    Local aSizeSemi  := {05,30,20}   
   	Local aLin 	     := {05,10,24}   
   	Local oEqpDes    := Nil
   	Local cEqpDes    := aBrwTot[oListTot:nAt,TOTAIS_DESCEQP] 
   	Local cEqp       := aBrwTot[oListTot:nAt,TOTAIS_CODEQP] 
   	Local lRet       := .F.
   	
   	Private oTotNovo := Nil
	Private oTotSemi := Nil
	Private nTotNovo := 0
	Private nTotSemi := 0
	Private aEqps    := {}

	oEqpto:setCodEqp(cEqp) 
	oEqpto:SetAEqp({})

	If oEqpto:GetEquipamentos()
	
		oDlgEqp := MsDialog():New( aSizeEqp[1], aSizeEqp[2], aSizeEqp[3], aSizeEqp[4], "Equipamentos", , , , nOr( WS_VISIBLE, WS_POPUP ), , , , , .T. , , , , .F. )
		oDlgEqp:lEscClose := .F.     
	
		//T O P
		@ 002, 000 MSPANEL oPanelTop OF oDlgEqp RAISED SIZE 000,30 COLOR CLR_WHITE, CLR_WHITE   
		oPanelTop:Align := CONTROL_ALIGN_TOP 
		
		@ aLin[01]+2,002 SAY "Equipamento:" FONT oFont COLOR CLR_BLUE Pixel Of    oPanelTop
		@ aLin[01],047 MSGET oEqpDes VAR cEqpDes SIZE 140,15 WHEN .F.  PIXEL OF   oPanelTop
		
	
		//L A Y E R S
		oEqpLayer := FWLayer():New() 
		oEqpLayer:Init(oDlgEqp,.F., .F.)
	
		oEqpLayer:AddLine("L01",100,.T.)
		oEqpLayer:AddCollumn( "Col01", 50, .F. , "L01"  )
		oEqpLayer:AddCollumn( "Col02", 50, .F. , "L01"  )
		
			
		oEqpLayer:AddWindow( "Col01", "EQP01", "Novo", 100, .F.,.F., , "L01" )
		oLNovos := oEqpLayer:GetWinPanel( "Col01", "EQP01", "L01" )
	
		oEqpLayer:AddWindow( "Col02", "EQP02", "Semi-novo", 70, .F.,.F., , "L01" )
		oLSemi := oEqpLayer:GetWinPanel( "Col02", "EQP02", "L01" )
		
		oEqpLayer:AddWindow( "Col02", "EQP03", "A Ç Õ E S ",30, .F.,.F., , "L01" )
		oLAco  := oEqpLayer:GetWinPanel( "Col02", "EQP03", "L01" )
		
		//BROWSES       
		oListNovo := TWBrowse():New(0,0,100,100,,aColNovo,aSizeNovo,oLNovos)
		oListSemi := TWBrowse():New(0,0,100,100,,aColSemi,aSizeSemi,oLSemi) 
		
		setListNovo()
		setListSemi()
		
        //AÇÕES
        oConfirm := TButton():New( 000, 000,"Confirmar",oLAco,{|| ConfEqp(),lRet:= .T.,oDlgEqp:End() }, 060, 30,,,, .T.,,,, {|| .T.}, {|| .T.})
		//oConfirm:Align := CONTROL_ALIGN_ALLCLIENT
		oConfirm:SETCSS( u_MyGetCSS( "STYLE_BTN_COMFIRM" ) )
		
		oClose := TButton():New( 000, 100,"Sair",oLAco,{|| oDlgEqp:End()}, 060, 30,,,, .T.,,,, {|| .T.}, {|| .T.})
		//oClose:Align := CONTROL_ALIGN_ALLCLIENT
		oClose:SETCSS( u_MyGetCSS( "STYLE_BTN_COMFIRM" ) )
	
		oDlgEqp:Activate() 
	Else 
		MsgInfo('Não existem equipamentos cadastrados.Proposta não sera gerada','Atenção')
	EndIf		
	


Return(lRet)
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setListNovo  | Autor: Samuel Schneider |  | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setListNovo - Validar Editar Coluna do Grid  	           |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/         
Static Function setListNovo()
    
    If !Empty(aListNovo)

	 	aEqps := {}
	 	aEqps := oEqpto:getAEqp()

	 	For a := 1 To len(aListNovo)    
	 		If aScan(aEqps,{|X| X[SELEQP_CODIGO] == aListNovo[a,SELEQP_CODIGO] .AND. X[SELEQP_ESTADO] == aListNovo[a,SELEQP_ESTADO]}) > 0
	 			nPos := aScan(aEqps,{|X| X[SELEQP_CODIGO] == aListNovo[a,SELEQP_CODIGO] .AND. X[SELEQP_ESTADO] == aListNovo[a,SELEQP_ESTADO]})
	 			aEqps[nPos,SELEQP_MARCA] := .T. 
	 			aEqps[nPos,SELEQP_QUANTI] := aListNovo[a,SELEQP_QUANTI]
	 		EndIf
	 	Next a 
	 	aListNovo := {}
	 	aEval(aEqps,{|x| IIF(X[SELEQP_ESTADO] == '1',aadd(aListNovo,X),.f.)}) 
	Else
	
		aEval(oEqpto:getAEqp(),{|x| IIF(X[SELEQP_ESTADO] == '1',aadd(aListNovo,X),.f.)}) 	  
 	
 	EndIf
	
	oListNovo:Align := CONTROL_ALIGN_ALLCLIENT
	oListNovo:SetArray( aListNovo )
	oListNovo:bLine := {|| {IIF(aListNovo[oListNovo:nAt][SELEQP_MARCA],oOk,oNo),;
						    aListNovo[oListNovo:nAt][SELEQP_CODIGO],;
						    aListNovo[oListNovo:nAt][SELEQP_DESCRI],;
   					   	    TRANSFORM(aListNovo[oListNovo:nAt][SELEQP_QUANTI],PesqPict("SUB","UB_QUANT"))}}
 
   	If nOpcao <> MODEL_OPERATION_VIEW				   	   
	   	oListNovo:BlDblClick := {|| IIF(CheckNovo() > 0 ,;
	   								aListNovo[oListNovo:nAt][SELEQP_MARCA] :=.T.,;
	   								aListNovo[oListNovo:nAt][SELEQP_MARCA] :=.F.),oListNovo:Refresh()}				   	   
	EndIf
	   	
	oListNovo:SetFocus()
	oListNovo:nAt   := 1    

Return    

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | CheckNovo  | Autor: Samuel Schneider |  | Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | CheckNovo - Marca equipamento Novo apenas se informado qtd |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/ 
Static Function CheckNovo() 

	Local nQtd as Numeric
	nQtd := 0
	nQtd := U_selQtdEqp() 
	aListNovo[oListNovo:nAt][SELEQP_QUANTI] :=  nQtd	

Return nQtd

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setListNovo  | Autor: Samuel Schneider |  | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setListNovo - Validar Editar Coluna do Grid  	           |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/         
Static Function setListSemi()
	
	If !Empty(aListSemi)

	    aEqps := {}
		aEqps := oEqpto:getAEqp()

	 	For a := 1 To len(aListSemi) 
	 		If aListSemi[a,SELEQP_MARCA]   
	 			If aScan(aEqps,{|X|  X[SELEQP_CODIGO] == aListSemi[a,SELEQP_CODIGO]  .AND. X[SELEQP_ESTADO] == aListSemi[a,SELEQP_ESTADO];
	 		                    .AND. X[SELEQP_NUMSER] == aListSemi[a,SELEQP_NUMSER]}) > 0
	 		 		nPos := aScan(aEqps,{|X| X[SELEQP_CODIGO] == aListSemi[a,SELEQP_CODIGO] .AND. X[SELEQP_ESTADO] == aListSemi[a,SELEQP_ESTADO] ;
	 			                         .AND. X[SELEQP_NUMSER] == aListSemi[a,SELEQP_NUMSER]})
	 		  		aEqps[nPos,SELEQP_MARCA] := .T.
	 	   		EndIf
	 	   	EndIf
	 	Next a 
	 	aListSemi := {}
	 	aEval(aEqps,{|x| IIF(X[SELEQP_ESTADO] == '2',aadd(aListSemi,X),.f.)})
	Else
		aEval(oEqpto:getAEqp(),{|x| IIF(X[SELEQP_ESTADO] == '2',aadd(aListSemi,X),.f.)})  
	EndIf
	
	aSort(aListSemi, , , { | x,y | val(x[3]) < val(y[3]) } )
	
	oListSemi:Align := CONTROL_ALIGN_ALLCLIENT
	oListSemi:SetArray( aListSemi )
	oListSemi:bLine := {|| {IIF(aListSemi[oListSemi:nAt][SELEQP_MARCA],oOk,oNo),;
						   aListSemi[oListSemi:nAt][SELEQP_NUMSER],;
   					   	   aListSemi[oListSemi:nAt][SELEQP_ANOFAB],;
   					   	   TRANSFORM(aListSemi[oListSemi:nAt][SELEQP_VALOR],PesqPict("SD2","D2_PRCVEN"))}}
 
   	If nOpcao <> MODEL_OPERATION_VIEW				   	   
	   	oListSemi:BlDblClick := {|| CheckSemi(),;
	   	                            oListSemi:Refresh()}				   	   
	EndIf
	   	
	oListSemi:SetFocus()
	oListSemi:nAt   := 1       
	
Return   

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | CheckSemi  | Autor: Samuel Schneider |  | Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | CheckSemi - Marca equipamento Semi apenas se informado qtd |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/ 
Static Function CheckSemi() 

	aListSemi[oListSemi:nAt][SELEQP_MARCA] := !aListSemi[oListSemi:nAt][SELEQP_MARCA]	

Return 

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | AtuFooter  | Autor: Samuel Schneider |  | Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | AtuFooter - Validar Editar Coluna do Grid  	               |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/ 
Static Function AtuFooter()

	oTotNovo  := Nil
	oTotSemi  := Nil
	nTotNovo  := 0
	nTotSemi  := 0

Return() 
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | AtuFooter  | Autor: Samuel Schneider |  | Data |12/03/19   |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | AtuFooter - Validar Editar Coluna do Grid  	               |||
|||-----------+------------------------------------------------------------|||
||| Sintaxe   |                                                            |||
|||-----------+------------------------------------------------------------|||
||| Parametros|															   |||
|||-----------+------------------------------------------------------------|||
||| Retorno   | 											 			   |||
|||-----------+------------------------------------------------------------|||
|============================================================================|
|============================================================================|*/ 
Static Function ConfEqp()           

	Local nQtdEqp as Numeric
	Local aNovo   as Array
	Local aSemi   as Array
	
	Local nQtdSemi      := 0
	Local nQtdNovo  	:= 0 
	Local nVlSemEqp 	:= 0
	Local nVlNovEqp 	:= 0
	Local nQtd          := 0
	Local aNovo     	:= {}
	Local aSemi     	:= {}
	
	aEquiSel := {}
	
	//ARRAYS DOS SELECIONADOS
	aEval(oListNovo:AARRAY,{|X| IIF(X[1],aadd(aNovo,X),.f.)})
	aEval(oListSemi:AARRAY,{|X| IIF(X[1],aadd(aSemi,X),.f.)}) 
	
	//QUANTIDADES	 
	aEval(aNovo,{|X| nQtdNovo += X[SELEQP_QUANTI]})
	nQtdSemi := Len(aSemi)
	
	nQtdEqpSelTot := nQtdNovo+nQtdSemi  
	
	//VALORES  
	aEval(aNovo,{|X| nVlNovEqp += u_PrecStd(X[SELEQP_CODORI])})
	aEval(aSemi,{|X| nVlSemEqp += X[SELEQP_VALOR]})
	
	nVlEqpSelTot := nVlNovEqp + nVlSemEqp
	
	For a := 1 To Len(aNovo)
		aadd(aEquiSel,{aNovo[a,SELEQP_MARCA],;
				       aNovo[a,SELEQP_CODIGO],;
				       aNovo[a,SELEQP_DESCRI],; 
				       nQtdNovo,;
				       "",;
				       "",;
				       u_PrecStd(aNovo[a,SELEQP_CODORI]),;
				       aNovo[a,SELEQP_ESTADO],;
				       aNovo[a,SELEQP_CODORI]})
	Next a 
	
	nQtd:= 0
	For a := 1 To Len(aSemi)
	    
   		aadd(aEquiSel,{aSemi[a,SELEQP_MARCA],;
				       aSemi[a,SELEQP_CODIGO],;
				       aSemi[a,SELEQP_DESCRI],; 
				       1,;
				       aSemi[a,SELEQP_NUMSER],;
				       aSemi[a,SELEQP_ANOFAB],;
				       aSemi[a,SELEQP_VALOR],;
				       aSemi[a,SELEQP_ESTADO],;
				       aSemi[a,SELEQP_CODORI]})
	Next a
	
Return()