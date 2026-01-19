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

//BOX ACESSORIOS
#DEFINE ACESSORIOS_MARCA 01
#DEFINE ACESSORIOS_LEGEN 02
#DEFINE ACESSORIOS_DESCR 03
#DEFINE ACESSORIOS_QUANT 04 
#DEFINE ACESSORIOS_VALOR 05
#DEFINE ACESSORIOS_CODITEM 06
#DEFINE ACESSORIOS_CODEQP 07

//BOX TOTAIS
#DEFINE TOTAIS_MARCA         01
#DEFINE TOTAIS_LEGEN         02
#DEFINE TOTAIS_CODEQP        03
#DEFINE TOTAIS_DESCEQP       04
#DEFINE TOTAIS_QUANTI        05 
#DEFINE TOTAIS_VLREQP        06
#DEFINE TOTAIS_TOTCON        07
#DEFINE TOTAIS_TOTQUANT      08 
#DEFINE TOTAIS_TOTVLRTIT     09
#DEFINE TOTAIS_VLRACESSO     10
#DEFINE TOTAIS_TOTALGERAL  	 11
#DEFINE TOTAIS_TOTALDESCON   12
#DEFINE TOTAIS_ACESSORIOS    13
#DEFINE TOTAIS_ACESSORIOSBKP 14  
#DEFINE TOTAIS_CODPRODEQP    15
 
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
	
	oPricing:cProposta := cProposta
	oPricing:cRevisao  := cPrevis
	If oPricing:calculo()
		oPricing:carregaCalc(nOpcao == MODEL_OPERATION_UPDATE)
	EndIf

    //INICIO DA CONSTRUÇÃO - TELA PRINCIAL
	//oDlgPrice := MsDialog():New( aSizeMain[1], aSizeMain[2], aSizeMain[3], aSizeMain[4], "SULLAB-PRICING", , , , nOr( WS_VISIBLE, WS_POPUP ), , , , , .T. , , , , .F. )
	oDlgPrice := MSDialog():New(000,000,aSizeMain[03],aSizeMain[04],"SULLAB-PRICING",,,,nOr( WS_VISIBLE, WS_POPUP ),CLR_BLACK,CLR_WHITE,,,.T.) 
    CalcCabec(aSizeMain)
   
   
   /*	@ 002, 000 MSPANEL oPanelTop OF oDlgPrice RAISED SIZE 000,30 COLOR CLR_WHITE, CLR_WHITE   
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
		
	oCheck1 := TCheckBox():New(aLin[02]+7,300,'Equipamento usado',{||lUsado},oPanelTop,100,210,,,oFont,,CLR_HBLUE,,,.T.,,,.F.)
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
	
	//BOX FUNCOES
	//oLayer:AddWindow("Col03","FUNCOES","F U N Ç Õ E S" ,100,.F.,.F.,,"L01") 
	//oAreaBut := oLayer:GetWinPanel("Col03","FUNCOES","L01")
	
	//CRIA OBJETOS BOX/FOLDERS
	oListFam := TWBrowse():New(0,0,100,100,,aColFam,aSizeFam,oBoxFami)
	oListExa := TWBrowse():New(0,0,100,100,,aColExa,aSizeExa,oBoxExam)    
	
	oFolder := TFolder():New(0,0,{'Consumíveis','Totais'},{},oBoxTota,,,,.T.,.F.,100,100) 
	oFolder:Align := CONTROL_ALIGN_ALLCLIENT
	oListCon := TWBrowse():New(0,0,100,100,,aColCon,aSizeCon,oFolder:aDialogs[1])
	oListTot := TWBrowse():New(0,0,100,100,,aColTot,aSizeTot,oFolder:aDialogs[2])
	
	RetFamilias()
	RetExames()
	RetTotais()
	//RetFuncoes(oAreaBut)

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
Static Function RetTotais() 

	If !Empty(oPricing:aConsumiveis) .and.  !Empty(oPricing:aTotais)
		aBrwCon := oPricing:aConsumiveis 
		aBrwTot := oPricing:aTotais 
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
								 TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_TOTAL],PesqPict("SD2","D2_PRCVEN")),;
								 TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_TOTALDES],PesqPict("SD2","D2_PRCVEN"))}}  
								 
	If nOpcao <> MODEL_OPERATION_VIEW
		oListCon:BlDblClick := {|| ViewDesconto(),oListCon:Refresh()}  
	EndIf
		
	oListCon:SetFocus()
	oListCon:nAt   := 1 
	oListCon:Refresh()
	

	//TOTAIS
	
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
	
		U_MarcaUM(aBrwTot,oListTot,TOTAIS_LEGEN)
	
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
	
	aBrwCon   := {{'','','','','','',0,0,0,0,0}}		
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
			aBrwCon   := {{'','','','','','',0,0,0,0,0}}		
			aBrwTot   := {{.F.,oRed,'','',0,0,0,0,0,0,0,0}} 
			
			RetExames()  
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

	cSp			:= Space( aFullSize[04] / 65 )
	cCadastro 	:= "SULLAB-PRICING" + cSp + " - " + cSp + "Versão: 1"+ cSp + " - "+ cSp + "Ambiente: 1"+ cSp + " - "+ cSp + "Pré-Validação: Ativa"
	    
	@ 000, 000 MSPANEL oPanelTop OF oDlgPrice SIZE 000,60 COLOR CLR_RED, CLR_RED
	oPanelTop:Align := CONTROL_ALIGN_TOP
	
	@ 000, 000 MSPANEL oPanelHeader OF oPanelTop SIZE 000,000 COLOR CLR_WHITE, CLR_WHITE
	oPanelHeader:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_header_barra.png" SIZE 000,37 OF oPanelHeader PIXEL NO BORDER
	oImg:lStretch := .T.
	oImg:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_logo_totvs.png" SIZE 100,37 OF oPanelHeader PIXEL NO BORDER
	oImg:Align := CONTROL_ALIGN_LEFT
	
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