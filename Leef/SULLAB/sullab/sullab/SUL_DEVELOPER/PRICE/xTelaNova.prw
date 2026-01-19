#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PRICING.CH"

/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | SULACALC    | Autor: Samuel Schneider|   | Data | 12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | Tela para calulo do orçamento. Usuario podera escolher     |||
|||			  | a fam.material,exame informar ametrica e sistema ira listar|||
|||			  | quais os equipamentos e consumiveis são necessarios        |||
|||			  | como tambem o valor total para tal proposta                |||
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
	Local lFolder   := .F.

	Private lUsado     := .T.
	Private oMOTBX     := Nil
	Private cMOTBX     := Nil
	Private aTiposMod  := {{'1','Comodato'},{'2','Aluguel'},{'3','Aluguel c/Venda'},{'4','Venda'}}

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


	//INSTANCIA CLASSE PRICING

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
	Private cModali      := cModalidade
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
	Private aColCon   := {"Descrição","Tipo","Codigo","Desc.Cons","Qtda","Valor Unit.","Total"}
	Private aSizeCon  := {30,10,30,10,10,10}
	Private aBrwCon   := {{'','','',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}}

	//ACESSORIOS
	Private oListAce  := Nil
	Private aColAce   := {'Marca','','Descrição','Quantidade','Valor'}
	Private aSizeAce  := {05,05,30,10,10}
	Private aBrwAce   := {{.F.,oRed,'',0,0}}

	//TOTAIS
	Private oListTot  := Nil
	Private aColTot   := {"Marca","","Descr.Maquina","Qtd.Eqp","Vlr.Equipamentos","Qtd.Consumiveis","Vlr.Unit","SubTotal"}
	Private aSizeTot  := {10,10,30,10,10,10,10,10,10,10}
	Private aBrwTot   := {{.F.,oRed,'','',0,0,0,0,,0,0,0,0,{},{},'',{},{},0,0,0}}


	//TOTAIS SELECAO DE EQUIPAMENTOS
	Private oListNovo  := Nil
	Private oListSemi  := Nil
	Private aListNovo  := {}
	Private aListSemi  := {}

	Private oDlgPrice := Nil
	Private oBoxFami  := Nil
	Private oBoxExam  := Nil
	Private oBoxTota  := Nil
	Private oAreaBut  := Nil

	Private oDlgEqp   := Nil //Daiolog Tela de selecao de equipamento
	Private lRetEqp   := .F.  //Retorno ok na selecao de equipamentos

	Private nQtdEqpSelTot := 0 //QUANTIDADE DE EQUIPAMENTOS SELECIONADOS
	Private nVlEqpSelTot  := 0 //VALOR TOTAL DOS EQUIPAMENTOS SELECIONADOS

	Private aEquiSel      := {}

	Private cSelEqp       := "" //EQUIPAMENTO SELECIONADO

	//VALIDAR SE FOI INFORMADO TAB.PRECO / COND.PAGAMENTO E TES.
	If !Empty(oMdlADY:GetValue("ADY_TABELA")) .and. !Empty(oMdlADY:GetValue("ADY_CONDPG")) .and. !Empty(oMdlADY:GetValue("ADY_TES"))

		oPricing:cProposta := cProposta
		oPricing:cRevisao  := cPrevis
		oPricing:cModali   := cModali
		If oPricing:calculo()
			//ALTERAÇÃO - CARREGA ULTIMO CALCULO, PARA PODER GERAR NOVA REVISAO APARTIR DO ULTIMO CALCULO
			oPricing:carregaCalc(nOpcao == MODEL_OPERATION_UPDATE)
			lFolder := .T.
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

		//oCheck1 := TCheckBox():New(aLin[02]+7,300,'Equipamento usado',{|| lUsado },oPanelTop,100,210,,,oFont,,CLR_HBLUE,,,.T.,,,{|| .F.})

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
		If !lFolder //nOpcao <> MODEL_OPERATION_UPDATE
			oFolder:aEnable(2,.F.)
		EndIf
		oListTot := TWBrowse():New(0,0,100,100,,aColTot,aSizeTot,oFolder:aDialogs[1])
		oListCon := TWBrowse():New(0,0,100,100,,aColCon,aSizeCon,oFolder:aDialogs[2])

		RetFamilias() 	     //CARREGA DADOS DAS FAMILIAS
		RetExames()		     //CARREGA DADOS DOS EXAMES
		RetConsumi()	     //CARREGA DADOS DOS CONSUMIVEIS
		RetTotais()		     //CARREGA TOTALIZADORES POR EQUIPAMENTO
		AtuEqp()             //CARREGA VETOR COM OS DADOS DOS EQUIPAMENTOS
		RetFuncoes(oAreaBut,'1') //CARREGA AREA DOS BOTEOS DE FUNCOES - Segundo parametro valida em qual tela esta

		oDlgPrice:Activate() //ATIVA O BROWSE
	Else
		MsgInfo('Informe os campos:'+CRLF+'TAB.PRECO / COND.PGTO / TES','P R I C I N G')
		FreeObj(oPricing)
		FreeObj(oDesconto)
		FreeObj(oEqpAces)
		FreeObj(oEqpto)
	EndIf

	Return()
	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    |   | Autor: Samuel Schneider |   | Data |12/03/19   		   |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao |VALIDA SE O OBJETO-ARRAY JA ESTA CARREGADO COM VALORES      |||
	|||			  |EM CASOS DE ALTERACAO OU EM PROCESSO DE MANUTENCAO DA ROTINA|||
	|||			  |FICA CARREGADO NESTE VETOR E ATUALZIA BROWSE DE FAMILIAS    |||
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

	//CASO NAO SEJA VISUALIZAÇÃO - PERMITE MANIPULACAO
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
	||| Funcao    | AtuDados  | Autor: Samuel Schneider |   | Data |12/03/19   |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao |FUNCAO CHAMADA A PARTIR DA SELECAO DA FAMILIA MATERIAL      |||
	|||			  |SISTEMA CARREGA VETOR DOS EXAMES VINCULADOS A ESTA FAMILIA. |||
	|||			  |A AMARRACAO VINCULA A FAMILIA MATERIAL A UM EXAME.		   |||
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
	||| Descricao |VALIDA SE O OBJETO-ARRAY JA ESTA CARREGADO COM VALORES      |||
	|||			  |EM CASOS DE ALTERACAO OU EM PROCESSO DE MANUTENCAO DA ROTINA|||
	|||			  |FICA CARREGADO NESTE VETOR E ATUALZIA BROWSE DE EXAMES  	   |||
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
							TRANSFORM(aBrwExa[oListExa:nAt][EXAME_ROTINA],PesqPict("SD2","D2_QUANT"))}}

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
	||| Descricao |VALIDA SE O OBJETO-ARRAY JA ESTA CARREGADO COM VALORES      |||
	|||			  |EM CASOS DE ALTERACAO OU EM PROCESSO DE MANUTENCAO DA ROTINA|||
	|||			  |FICA CARREGADO NESTE VETOR E ATUALZIA BROWSE DE CONSUMIVEIS |||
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
	oListCon:bLine := {|| { aBrwCon[oListCon:nAt][CONSUMIVEL_DESEQP],;
							aBrwCon[oListCon:nAt][CONSUMIVEL_TIPO],;
							aBrwCon[oListCon:nAt][CONSUMIVEL_CODCON],;
							aBrwCon[oListCon:nAt][CONSUMIVEL_DESCON],;
							TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_QTDA],PesqPict("SD2","D2_PRCVEN")),;
							TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_UNITALTE],PesqPict("SD2","D2_PRCVEN")),;
							TRANSFORM(aBrwCon[oListCon:nAt][CONSUMIVEL_SUBTOTAL],PesqPict("SD2","D2_PRCVEN"))}}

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
	||| Descricao |VALIDA SE O OBJETO-ARRAY JA ESTA CARREGADO COM VALORES      |||
	|||			  |EM CASOS DE ALTERACAO OU EM PROCESSO DE MANUTENCAO DA ROTINA|||
	|||	 		  |FICA CARREGADO NESTE VETOR E ATUALZIA BROWSE DE TOTAIS 	   |||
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
	oListTot:bLine := {|| { IIF(aBrwTot[oListTot:nAt][TOTAIS_MARCA],oOk,oNo),;
							aBrwTot[oListTot:nAt][TOTAIS_LEGEN],;
							aBrwTot[oListTot:nAt][TOTAIS_DESCEQP],;
							aBrwTot[oListTot:nAt][TOTAIS_QUANTI],;
							TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_VLREQP],PesqPict("SD2","D2_PRCVEN")),;
							TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_TOTQUANT],PesqPict("SD2","D2_PRCVEN")),;
							TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_VLRITENSALTER],PesqPict("SD2","D2_PRCVEN")),;
							TRANSFORM(aBrwTot[oListTot:nAt][TOTAIS_SUBTOTAL],PesqPict("SD2","D2_PRCVEN"))}}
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
	||| Funcao    | AtuEqp  | Autor: Samuel Schneider |   | Data |12/03/19     |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao |FUNCAO CHAMADA PARA VALIDAR SE ALTERACAO CARREGAR OS        |||
	|||			  |DADOS DO EQUIPAMENTO NO VETOR PRINCIPAL					   |||
	|||			  |  											    		   |||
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
	Static Function AtuEqp()

		Local aEqps := {}

		If !Empty(oPricing:aEqps)
			 aEqps := oPricing:aEqps
			 aEval(aEqps,{|x| iif(x[SELEQP_MARCA],aadd(aEquiSel,x),.f.)})
			
			if cModalidade = '2'
				For a := 1 To Len(aEquiSel)	 
					aEval(aBrwTot,{|X| IIF(X[TOTAIS_MARCA]  .and. X[TOTAIS_CODEQP] == aEquiSel[a,SELEQP_CODIGO],;
										X[TOTAIS_TOTALGERAL] += aEquiSel[a,SELEQP_VLRTOTAL] ,.f.)})
				Next a
			ElseIf cModalidade = '1'
				For a := 1 To Len(aEquiSel)	 
					aEval(aBrwTot,{|X| IIF(X[TOTAIS_MARCA]  .and. X[TOTAIS_CODEQP] == aEquiSel[a,SELEQP_CODIGO],;
										X[TOTAIS_TOTALGERAL] += aEquiSel[a,SELEQP_VLRTOTAL]+(aEquiSel[a,SELEQP_QUANTI] * 0.01) ,.f.)})
			//no caso de modalidade comodato.Quando for alterar o registros, faço esse calculo / quantidade do equipamento x 0.01 
			//valor definido pela empresa 
				Next a
			endIf

		EndIf

	Return

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    |  VldColTotal | Autor: Samuel Schneider | | Data |12/03/19  |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | POR REGRA USUARIO SELECIONA O EQUIPAMENTO QUE IRA PARA A   |||
	|||           |  PROPOSTA ESSA FUNCAO FAZ VALIDACOES , CHAMA FUNCAO QUE    |||
	|||			  |	APRESENTA TELA PARA SELECAO DE MAQUINAS NOVAS E SEMI NOVAS |||
	|||			  |	E CONTEM REGRAS PARA O TIPO DE MODALIDADE SELECIONADA      |||
	|||			  |	PARA A PROPOSTA PODENDO SER COMODATO-ALUGUEL-LISING-VENDA  |||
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

	Local cPic         := PesqPict("SC6","C6_QTDVEN ",TamSx3("C6_QTDVEN ")[1],oListTot:nAT)
	Local nQtdOld      := aBrwTot[oListTot:nAt,TOTAIS_QUANTI]
	Local nSubTotOld   := nVlEqpSelTot
	Local nQtdNew      := 0
	Local nQtdReaj     := 0
	Local nvlrSubTotal := 0
	Local nVlrTotal    := 0 //uso para comodato
	Local nVlrUnitTot  := 0 //uso para comodato
	Local cEqp         := ""

	If oListTot:colpos == 1 //COLUNA [MARCAR/DESMARCAR]

		oFolder:aEnable(2, .F.) // BLOQUEIO FOLDER 2

		If !Empty(oPricing:aEqps)
			aEval(oPricing:aEqps,{|x| IIF(x[SELEQP_TIPO] == '1',aAdd(aListNovo,x),.F.)})
			aEval(oPricing:aEqps,{|x| IIF(x[SELEQP_TIPO] == '2',aAdd(aListSemi,x),.F.)})
		EndIf

		If  ShowEqps()

			
			If nQtdEqpSelTot > 0// marcou  equipamento
		
				//MARCA O REGISTRO
				U_MarcaUM(aBrwTot,oListTot,TOTAIS_LEGEN)

				oPricing:aConsumiveis := {} //ZERA ARRAY DOS CONSUMIVEIS
				cEqp  := aBrwTot[oListTot:nAt][TOTAIS_CODEQP]  //CODIGO DO EQUIPAMENTO SELECIONADO
				aExam := oPricing:aExames //ARRAY COM OS EXAMES
				//RETORNA CONSUMIVEIS APENAS DO EQUIPAMENTO SELECIONADO(SEGUNDO PARAMETRO CODIGO DO EQUIPAMENTO)
				oPricing:aConsumiveis  := oPricing:oConsumivel:retFormatCons(oPricing:oConsumivel:getConsumiveis(aExam,cEqp))

				If Len(oPricing:aConsumiveis) > 0   //VALIDA SE RETORNOU DADOS
					oFolder:aEnable(2, .T.)			//DESBLOQUEIO FOLDER 2
					RetConsumi() 			        //ATUALIZA BOX DOS CONSUMIVEIS
					nSubTotOld   := nVlEqpSelTot    //ATRIBUO VALOR DO EQUIPAMENTO PARA TER O ULTIMO VLR INFORMADO
					//ATUALIZA BOX VALILDANDO TIPO DE MODALIDADE
					If cModalidade     == '1' //Comodato - Rateia valor nos consumiveis(REAGENTE)
						aEval(aBrwCon,{|X| IIF(X[CONSUMIVEL_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP] .AND. ;
							X[CONSUMIVEL_TIPO] == 'REAJENTE', nvlrSubTotal+= X[CONSUMIVEL_SUBTOTAL],.F.)})

						aEval(aBrwCon,{|X| IIF(X[CONSUMIVEL_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP] .AND. ;
							X[CONSUMIVEL_TIPO] == 'REAJENTE',X[CONSUMIVEL_UNITALTE] := ;
							X[CONSUMIVEL_UNITALTE] + ((nVlEqpSelTot*X[CONSUMIVEL_SUBTOTAL])/nvlrSubTotal),0)})

						aEval(aBrwCon,{|X| IIF(X[CONSUMIVEL_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP] .AND. ;
							X[CONSUMIVEL_TIPO] == 'REAJENTE',X[30] := ;
							((nVlEqpSelTot*X[CONSUMIVEL_SUBTOTAL])/nvlrSubTotal),0)})

						aEval(aBrwCon,{|X| IIF(X[CONSUMIVEL_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP] .AND. ;
							X[CONSUMIVEL_TIPO] == 'REAJENTE',X[CONSUMIVEL_SUBTOTAL] := ;
							X[CONSUMIVEL_UNITALTE] * X[CONSUMIVEL_QTDA] ,0)})


						aEval(aBrwCon,{|X| IIF(X[CONSUMIVEL_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],  ;
							nVlrUnitTot += X[CONSUMIVEL_UNITALTE],0)})

						aEval(aBrwCon,{|X| IIF(X[CONSUMIVEL_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],  ;
							nVlrTotal += X[CONSUMIVEL_SUBTOTAL],0)})

						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_VLREQP]        := 0.01   ,0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_QUANTI]        := nQtdEqpSelTot ,0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_TOTALGERAL]    := nVlrTotal + X[TOTAIS_VLREQP],0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_TOTVLRTIT]     := nVlrUnitTot   ,0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_TOTALDESCON]   := nVlrTotal + X[TOTAIS_VLREQP],0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_SUBTOTAL]      := nVlrTotal + X[TOTAIS_VLREQP],0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_VLRITENSALTER] := nVlrUnitTot   ,0)})
						

						oPricing:aConsumiveis := {}
						oPricing:aConsumiveis := aBrwCon
						RetConsumi()

						//Volta os dados principais

					Else  //Aluguel/Leasing/Venda

						//SE JA FOI SELECIONADO EQUIPAMENTO E USUARIO IRA SELECIONAR NOVAMENTE- RETIRO O ULTIMO VALOR E DEPOIS ACRESCENTO O NOVO
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP] .AND. aBrwTot[oListTot:nAt][TOTAIS_VLREQP] > 0 ,X[TOTAIS_TOTALGERAL]  -= nSubTotOld ,0)})
						//aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_TOTALDESCON] -= nSubTotOld ,0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP] .AND. aBrwTot[oListTot:nAt][TOTAIS_VLREQP] > 0 ,X[TOTAIS_SUBTOTAL]    -= nSubTotOld ,0)})


						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_QUANTI]      := nQtdEqpSelTot,0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_VLREQP]      := nVlEqpSelTot ,0)})


						//NOVO VALOR
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_TOTALGERAL]  += nVlEqpSelTot ,0)})
						//aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_TOTALDESCON] := X[TOTAIS_TOTVLRTIT]  + nVlEqpSelTot ,0)})
						aEval(aBrwTot,{|X| IIF(X[TOTAIS_CODEQP] == aBrwTot[oListTot:nAt][TOTAIS_CODEQP],X[TOTAIS_SUBTOTAL]    += nVlEqpSelTot ,0)})

						aEval(aBrwTot[oListTot:nAt][TOTAIS_ACESSORIOSBKP],{|X| IIF(X[1],X[ACESSORIOS_QUANT] := X[ACESSORIOS_QTDTOT] * nQtdEqpSelTot,.f. )})

					EndIf
				EndIf
			else
				//nao marcou nenhum equipamento 
				//valido se entrou clicando no equipamento que ja estava marcado
				// ou se selecionou outro equipamento e nao marcou nenhum, neste caso nao preciso
				//desmarcar o que ja estava selecionado.
				if aBrwTot[oListTot:nAt][TOTAIS_MARCA]
				
					oFolder:aEnable(2,.F.)
					FWMsgRun(,{|| AtuBoxGerais(oListExa)},,"Atualizando Registros..."  ) 

				endif

			endIf	
		ElseIf aScan( aBrwTot,{|x| x[TOTAIS_MARCA]}	) > 0
			oFolder:aEnable(2, .T.)
		EndIf
	EndIf

	Return

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    |  RetFuncoes | Autor: Samuel Schneider |  | Data |12/03/19  |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | RetFuncoes	 - Array com as funcoes dos boteos da view     |||
	|||			  |	principal											       |||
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
Static Function RetFuncoes(oPanel,cPag)

	Local bSave     := {|| IIF(PropSave(),oDlgPrice:End(),MsgInfo('Não foi possivel salvar o calculo','Atenção'))}
	Local aButtons  := {}
	default cPag    := ""

	If cPag == "1" //TELA_PRINCIPAL
		AADD(aButtons,{ "&Salvar"		         , bSave ,"Processa o calculo dos eventos marcados no Grid, " +CRLF +"gerando o valor da oportunidade." } )
		//AADD(aButtons,{ "GeoLocalização"              , {|| ViewGeo(),oListCon:Refresh()} ,"Localização no " +CRLF +"Maps"} )
		//AADD(aButtons,{ "Dashboard"              , {|| CalcHis() } ,"Relatório dos Calculos " +CRLF +"ja realizaods." } )
		//AADD(aButtons,{ "Histórico"              , {|| HistCalc()} ,"Visualiza os historicos " +CRLF +"do sistema para esta rotina" } )
		//AADD(aButtons,{ "Acessórios"             , {|| FWMsgRun(,{|| Acessorios()},,"Carregando Registro...") } ,"Visualiza os acessórios " +CRLF +"vinculados ao equipamento" } )
		//AADD(aButtons,{ "Manutenção"             , {|| FWMsgRun(,{|| AViewMan()},,"Carregando Registro..."  ) } ,"Visualiza Manutenção " +CRLF +" por equipamento " } )
		AADD(aButtons,{ "Sair"                   , {|| Sair() } ,"Finalisar sem salvar" +CRLF +" calculo " } )

		//AADD(aButtons,{ "Análise Curva "         , {|| AjuCurva()} ,"Visualiza Curvas " +CRLF +" por consumível " } )
		//AADD(aButtons,{ "Simulação"              , {|| Simulacao() } ,"Visualiza Totais " +CRLF +" por equipamento " } )
	ElseIf cPag = '2' //TELA_EQUIPAMENTO

		AADD(aButtons,{ "&Confirmar"  , {|| ConfEqp(),lRetEqp:= .T.,oDlgEqp:End() } ,"Confirmar"} )
		AADD(aButtons,{ "&Acessórios" , {|| FWMsgRun(,{|| Acessorios()},,"Carregando Registro...") } ,"Visualiza os acessórios " +CRLF +"vinculados ao equipamento" } )
		AADD(aButtons,{ "&Manutenção" , {|| FWMsgRun(,{|| AViewMan()},,"Carregando Registro..."  ) } ,"Visualiza Manutenção " +CRLF +" por equipamento " } )
		AADD(aButtons,{ "&Sair"       , {|| lRetEqp:= .F., oDlgEqp:End() } ,"Sair da Tela de Equipamentos"} )

	EndIf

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
	||| Funcao    | AtuBoxExam  | Autor: Samuel Schneider |  | Data |12/03/19  |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | AtuBoxExam - Atualiza box dos exames					   |||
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
	||| Funcao    | AtuBoxGerais | Autor: Samuel Schneider | | Data |12/03/19  |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao |  -Atualiza box de totais e consumiveis					   |||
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
	||| Funcao    | ClearGridCT  | Autor: Samuel Schneider |  | Data |12/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | ClearGridCT- Caso não tenha nenhum exame selecinado        |||
	|||			  |sistema limpa dados dos box totais e consumiveis		       |||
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

	aBrwCon   := {{'','','',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}}
	aBrwTot   := {{.F.,oRed,'','',0,0,0,0,0,0,0,0,{},{},'',{},{},0,0,0}}
	oFolder:aEnable(2, .F.)

	Return

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    |  SelLinha | Autor: Samuel Schneider |   | Data |12/03/19   |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | SelLinha - Ao tentar escolher outra familia material       |||
	|||			  |	sistema avisa que ira recalcular todos os dados			   |||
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
			aBrwCon   := {{'','','',0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}}
			aBrwTot   := {{.F.,oRed,'','',0,0,0,0,0,0,0,0,{},{},'',{},{},0,0,0}}

			oPricing:aExames       := {}
			oPricing:aConsumiveis  := {}
			oPricing:aTotais       := {}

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
	||| Funcao    | Acessorios  | Autor: Samuel Schneider |   | Data |12/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao |  Acessorios - View para ajustes nos acessorios vinculados  |||
	|||			  |	 ao equipamento											   |||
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

	Local cEqp 		as character
	Local nPos  	as numeric
	Local nValor 	as numeric
	Local nQtdTotal as numeric
	Local nQtdNovo  as numeric
	Local nQtdSemi  as numeric

	nPos   	  := 0
	nValor 	  := 0
	nQtdTotal := 0
	nQtdNovo  := 0
	nQtdSemi  := 0
	cEqp      := oListTot:AARRAY[oListTot:nAt][TOTAIS_CODEQP] //CODIGO DO EQUIPAMENTO POSICIONADO.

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

			//Ajusta valor dos equipamentos
			//por default valor do acessorio ja esta somando no valor do equipamento.
			// aqui se usuario retirar da tela de acessos algum acessorio eu retiro esse valor

			aEval(oEqpAces:aAcess,{|X| IIF(X[1], nValor += X[5],0)})
			If nValor > 0

				aEval(aListNovo,{|x| IIF(x[1],x[SELEQP_VLRTOTAL] := x[SELEQP_QUANTI] * (x[SELEQP_VLRCOMO] + nValor),.F.)})
				aEval(aListSemi,{|x| IIF(x[1],x[SELEQP_VLRTOTAL] := x[SELEQP_VLRCOMO] + nValor,.F.)})

				aEval(aListNovo,{|x| IIF(x[1],x[SELEQP_VLRACES] :=  nValor,.F.)})
				aEval(aListSemi,{|x| IIF(x[1],x[SELEQP_VLRACES] :=  nValor,.F.)})

				nValor := 0
			EndIf
			/*
			aEval(aListNovo,{|x| IIF(x[SELEQP_MARCA], nQtdNovo += x[SELEQP_QUANTI],.F.)})
			aEval(aListSemi,{|x| IIF(x[SELEQP_MARCA], nQtdSemi++,.F.)})
			nQtdTotal := nQtdNovo + nQtdSemi

			aEval(oEqpAces:aAcess,{|X| IIF(X[1],X[ACESSORIOS_QUANT] := X[ACESSORIOS_QUANT] * nQtdTotal,.f. )})

			oListTot:AARRAY[oListTot:nAt][TOTAIS_ACESSORIOSBKP] := aClone(oEqpAces:aAcess)
			*/
			//If(oListTot:AARRAY[oListTot:nAt][TOTAIS_TOTALDESCON]) > 0
			//	 oListTot:AARRAY[oListTot:nAt][TOTAIS_TOTALDESCON] -= oListTot:AARRAY[oListTot:nAt][TOTAIS_SUBTOTAL] - oEqpAces:nTotalEqp
			//EndIf

			//oListTot:AARRAY[oListTot:nAt][TOTAIS_TOTALGERAL] := oEqpAces:nTotalEqp
			//oListTot:AARRAY[oListTot:nAt][TOTAIS_SUBTOTAL]   := oEqpAces:nTotalEqp
			//oListTot:AARRAY[oListTot:nAt][TOTAIS_VLRACESSO]  := 0

			//aEval(oEqpAces:aAcess,{|X| IIF(X[1],oListTot:AARRAY[oListTot:nAt][TOTAIS_VLRACESSO] += X[5],0)})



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

	Local cCodMaq  := oListTot:AARRAY[oListTot:nAt][TOTAIS_CODEQP]
	Local cCliente := oMdlADY:GetValue("ADY_CODIGO")
	Local cLojacli := oMdlADY:GetValue("ADY_LOJA")

	u_ViewMant(cCodMaq,cCliente,cLojacli)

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

	oDesconto:aBoxItem     := aBrwCon
	oDesconto:aBoxTotal    := aBrwTot
	oDesconto:cEquipamento := aBrwTot[aScan(aBrwTot,{|x| x[1]}),TOTAIS_CODEQP]
	oDesconto:nOpc         := nOpcao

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
	||| Funcao    | PropSave  | Autor: Samuel Schneider|| Data |12/03/19       |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | PropSave - Salva Calculo				    		       |||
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

	lRet    := .F.
	cSelEqp := ""

	For a:= 1 To Len(aBrwTot)
		If aBrwTot[a,1]
			cSelEqp := aBrwTot[a,3]
		EndIf
	Next a
	//Valido se foi selecionado o equipamento
	If !Empty(cSelEqp)

		//If É UPDATE SEMPRE GERAR A PROXIMA REVISAO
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
		//If cModalidade <> '1'
			oPricing:aEqps        := aClone(aEquiSel)
		//EndIf

		If oPricing:salvar(oMdlPrd,oMdlAce,cSelEqp,.T.,cModalidade,nOpcao)
			lRet := .T. //GERA PROPOSTA LIBERADA
		Else
			oMdlADY:LoadValue("ADY_BLOPRI","B") //GERA PROPOSTA COM BLOQUEIO
			lRet := .T.
		EndIf
	EndIf

	Return lRet


Static Function Sair()

	oDlgPrice:End()
	//FreeObj(oDlgPrice)

	Return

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


	Local cPic     := PesqPict("SC6","C6_QTDVEN ",TamSx3("C6_QTDVEN ")[1],oObj:nAT)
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
				aArr[oObj:nAt,2]    := oGreen
				aArr[oObj:nAt,nPos] := 0
			EndIf
		Else
			If aArr[oObj:nAt,nPos] <= 0
				aArr[oObj:nAt,1] := .F.
				aArr[oObj:nAt,2] := oGreen
				lRet := .T.
			Else
				lRet := .T.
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
	||| Funcao    | ShowEqps  | Autor: Samuel Schneider |   | Data   |12/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | ShowEqps - View para selecao de eqps.(Novos|SemiNovos)     |||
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
	Local oEqpLayer  := Nil
	Local oLNovos    := Nil
	Local oLSemi     := Nil
	Local aColNovo   := {}
	Local aSizeNovo  := {}
	Local aColSemi   := {}
	Local aSizeSemi  := {}
	Local aLin 	     := {10}
	Local oEqpDes    := Nil
	Local cEqpDes    := aBrwTot[oListTot:nAt,TOTAIS_DESCEQP]
	Local cEqp       := aBrwTot[oListTot:nAt,TOTAIS_CODEQP]
	

	Private oTotNovo := Nil
	Private oTotSemi := Nil
	Private nTotNovo := 0
	Private nTotSemi := 0
	Private aEqps    := {}

	do case
	case cModalidade == '1' //COMODATO
		aColNovo  := {"Marca","Codigo","Descrição","Curva","Quantidade","Vlr.Unitario","Vlr.Total"}
		aColSemi  := {"Marca","Codigo","Descrição","Curva","Nº Serie","Ano","Valor","Vlr.Total"}
		aSizeNovo := {05,30,20,20,20,30,30}
		aSizeSemi := {05,30,20,20,20,20,30,30}

	case cModalidade == '2' //ALUGUEL
		aColNovo := {"Marca","Codigo","Descrição","Curva","Quantidade","Vlr.Aluguel","Vlr.Total"}
		aColSemi := {"Marca","Codigo","Descrição","Curva","Nº Serie","Ano","Vlr.Aluguel","Vlr.Total"}
		aSizeNovo := {05,30,20,20,30,30,30,30}
		aSizeSemi := {05,30,20,20,30,30,30}

	case cModalidade == '3' //LEASING
		aColNovo := {"Marca","Codigo","Descrição","Curva","Quantidade","Valor","Valor Final","Vlr.Total"}
		aColSemi := {"Marca","Codigo","Descrição","Curva","Nº Serie","Ano","Valor","Valor Final","Vlr.Total"}
		aSizeNovo := {05,30,20,20,30,30,30,30,30}
		aSizeSemi := {05,30,20,20,30,30,30,30,30,30}

	case cModalidade == '4' //VENDA
		aColNovo :={"Marca","Codigo","Descrição","Curva" ,"Quantidade"    ,"Valor","Vlr.Total"}
		aColSemi := {"Marca","Codigo","Descrição","Curva","Nº Serie","Ano","Valor","Vlr.Total"}
		aSizeNovo := {05,30,20,20,30,30,30,30}
		aSizeSemi := {05,30,20,20,30,30,30}
	End Case

	oEqpto:setCodEqp(cEqp)
	oEqpto:setModali(cModalidade)
	oEqpto:SetAEqp({})

	If oEqpto:GetEquipamentos()

		oDlgEqp := MsDialog():New( aSizeEqp[1], aSizeEqp[2], aSizeEqp[3], aSizeEqp[4], "Equipamentos", , , , nOr( WS_VISIBLE, WS_POPUP ), , , , , .T. , , , , .F. )
		oDlgEqp:lEscClose := .F.

		//T O P
		@ 002, 000 MSPANEL oPanelTop OF oDlgEqp RAISED SIZE 000,30 COLOR CLR_WHITE, CLR_WHITE
		oPanelTop:Align := CONTROL_ALIGN_TOP

		@ aLin[01]+2,002 SAY "Equipamento:" FONT oFont COLOR CLR_BLUE Pixel Of    oPanelTop
		@ aLin[01]-3,047 MSGET oEqpDes VAR cEqpDes SIZE 180,15 WHEN .F.  PIXEL OF   oPanelTop


		//L A Y E R S
		oEqpLayer := FWLayer():New()
		oEqpLayer:Init(oDlgEqp,.F., .F.)

		oEqpLayer:AddLine("L01",100,.T.)
		oEqpLayer:AddCollumn( "Col01", 45, .F. , "L01"  )
		oEqpLayer:AddCollumn( "Col02", 45, .F. , "L01"  )
		oEqpLayer:AddCollumn( "Col03", 10, .F. , "L01"  )


		oEqpLayer:AddWindow( "Col01", "EQP01", "Equipamento Novo", 100, .F.,.F., , "L01" )
		oLNovos := oEqpLayer:GetWinPanel( "Col01", "EQP01", "L01" )

		oEqpLayer:AddWindow( "Col02", "EQP02", "Equipamento Semi-novo", 100, .F.,.F., , "L01" )
		oLSemi := oEqpLayer:GetWinPanel( "Col02", "EQP02", "L01" )

		oEqpLayer:AddWindow( "Col03", "EQP03", "A Ç Õ E S ",100, .F.,.F., , "L01" )
		oLAco  := oEqpLayer:GetWinPanel( "Col03", "EQP03", "L01" )

		//BROWSES
		oListNovo := TWBrowse():New(0,0,100,100,,aColNovo,aSizeNovo,oLNovos)
		oListSemi := TWBrowse():New(0,0,100,100,,aColSemi,aSizeSemi,oLSemi)

		setListNovo()
		setListSemi()
		RetFuncoes(oLAco,'2')


		oDlgEqp:Activate()
	Else
		MsgInfo('Não existem equipamentos cadastrados.Proposta não sera gerada','Atenção')
		lRetEqp := .F.
	EndIf



	Return(lRetEqp)
/*
|============================================================================|
|============================================================================|
|||-----------+---------+-------+------------------------+------+----------|||
||| Funcao    | setListNovo  | Autor: Samuel Schneider |  | Data |12/03/19 |||
|||-----------+---------+-------+------------------------+------+----------|||
||| Descricao | setListNovo - Carrega grid com dados de eqps novos         |||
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

			If aScan(aEqps,{|X| X[SELEQP_CODIGO] == aListNovo[a,SELEQP_CODIGO] .AND.;
					        X[SELEQP_TIPO] == aListNovo[a,SELEQP_TIPO] .AND.;
					        aListNovo[a,SELEQP_MARCA] .AND.;
					        ALLTRIM(X[SELEQP_DESCCURVA]) == ALLTRIM(aListNovo[a,SELEQP_DESCCURVA])}) > 0

				nPos := aScan(aEqps,{|X| X[SELEQP_CODIGO] == aListNovo[a,SELEQP_CODIGO] .AND.;
					                     X[SELEQP_TIPO]   == aListNovo[a,SELEQP_TIPO]   .AND.;
					                     aListNovo[a,SELEQP_MARCA] .AND.;
					                     ALLTRIM(X[SELEQP_DESCCURVA]) == ALLTRIM(aListNovo[a,SELEQP_DESCCURVA])})

				//SETA REGISTROS PRE-SELECIONADOS
				aEqps[nPos,SELEQP_MARCA]    := .T.
				aEqps[nPos,SELEQP_QUANTI]   := aListNovo[a,SELEQP_QUANTI]
				aEqps[nPos,SELEQP_VLRTOTAL] := aListNovo[a,SELEQP_VLRTOTAL]

			EndIf

		Next a

		aListNovo := {}
		aEval(aEqps,{|x| IIF(X[SELEQP_TIPO] == '1',aadd(aListNovo,X),.f.)})

	Else

		aEval(oEqpto:getAEqp(),{|x| IIF(X[SELEQP_TIPO] == '1',aadd(aListNovo,X),.f.)})

	EndIf

	If !Empty(aListNovo)

		oListNovo:Align := CONTROL_ALIGN_ALLCLIENT
		oListNovo:SetArray( aListNovo )
		oListNovo:bLine := oEqpto:GetAtuNovoGrid(cModalidade)

		If nOpcao <> MODEL_OPERATION_VIEW
			oListNovo:BlDblClick := {|| IIF(CheckNovo() > 0 ,;
				aListNovo[oListNovo:nAt][SELEQP_MARCA] :=.T.,;
				aListNovo[oListNovo:nAt][SELEQP_MARCA] :=.F.),oListNovo:Refresh()}
		EndIf

		oListNovo:SetFocus()
		oListNovo:nAt   := 1

	EndIf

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
	aListNovo[oListNovo:nAt][SELEQP_QUANTI]       :=  nQtd

	If nQtd > 0
		If !cModalidade $ '12'
			aListNovo[oListNovo:nAt][SELEQP_VLRTOTAL] :=  nQtd * (aListNovo[oListNovo:nAt][SELEQP_VLRCOMO] + ; //VALOR DO EQUIPAMENTO
			aListNovo[oListNovo:nAt][SELEQP_VLRACES] + ; //VALOR DO ACESSORIO
			aListNovo[oListNovo:nAt][SELEQP_VLRMANUT])    //VALOR DE MANUTENCAO
		Else
			aListNovo[oListNovo:nAt][SELEQP_VLRTOTAL] :=  ;
				nQtd * ;
				((((aListNovo[oListNovo:nAt][SELEQP_VLRCOMO] + ;
				aListNovo[oListNovo:nAt][SELEQP_VLRACES])/5)/12) + ; ////((VALOR DO EQUIPAMENTO + VALOR DO ACESSORIO)/5)/12
			aListNovo[oListNovo:nAt][SELEQP_VLRMANUT])    //VALOR DE MANUTENCAO
		EndIf
	EndIf

	Return nQtd

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | setListSemi  | Autor: Samuel Schneider |  | Data |12/03/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | setListSemi - Carrega vetor com os eqp. semi novos         |||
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
				If aScan(aEqps,{|X|   X[SELEQP_CODIGO]  == aListSemi[a,SELEQP_CODIGO]    .AND.;
						X[SELEQP_TIPO]    == aListSemi[a,SELEQP_TIPO]      .AND.;
						X[SELEQP_NUMSERI] == aListSemi[a,SELEQP_NUMSERI]}) > 0
					nPos := aScan(aEqps,{|X| X[SELEQP_CODIGO]  == aListSemi[a,SELEQP_CODIGO] .AND.;
						X[SELEQP_TIPO]    == aListSemi[a,SELEQP_TIPO]   .AND.;
						X[SELEQP_NUMSERI] == aListSemi[a,SELEQP_NUMSERI]})
					aEqps[nPos,SELEQP_MARCA]    := .T.
					aEqps[nPos,SELEQP_VLRTOTAL] := aListSemi[a,SELEQP_VLRTOTAL]
				EndIf
			EndIf
		Next a

		aListSemi := {}
		aEval(aEqps,{|x| IIF(X[SELEQP_TIPO] == '2',aadd(aListSemi,X),.f.)})
	Else
		aEval(oEqpto:getAEqp(),{|x| IIF(X[SELEQP_TIPO] == '2',aadd(aListSemi,X),.f.)})
	EndIf

	If !Empty(aListSemi)
		aSort(aListSemi, , , { | x,y | val(x[5]) > val(y[5]) } )

		oListSemi:Align := CONTROL_ALIGN_ALLCLIENT
		oListSemi:SetArray( aListSemi )
		oListSemi:bLine := oEqpto:GetAtuSemiGrid(cModalidade)

		If nOpcao <> MODEL_OPERATION_VIEW
			oListSemi:BlDblClick := {|| CheckSemi(),;
				oListSemi:Refresh()}
		EndIf

		oListSemi:SetFocus()
		oListSemi:nAt   := 1
	EndIf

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

	If aListSemi[oListSemi:nAt][SELEQP_MARCA]
		If !cModalidade $ '12'
			aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL] :=  aListSemi[oListSemi:nAt][SELEQP_VLRCOMO] + ;
				aListSemi[oListSemi:nAt][SELEQP_VLRACES] + ;
				aListSemi[oListSemi:nAt][SELEQP_VLRMANUT]
		Else
			aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL] :=  ;
				(((aListSemi[oListSemi:nAt][SELEQP_VLRCOMO] + aListSemi[oListSemi:nAt][SELEQP_VLRACES])/5)/12)+;
				aListSemi[oListSemi:nAt][SELEQP_VLRMANUT]
		EndIf
	ElseIf aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL] > 0
		If !cModalidade $ '12'
			aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL] -=  aListSemi[oListSemi:nAt][SELEQP_VLRCOMO] + ;
				aListSemi[oListSemi:nAt][SELEQP_VLRACES] + ;
				aListSemi[oListSemi:nAt][SELEQP_VLRMANUT]
		Else
			aListSemi[oListSemi:nAt][SELEQP_VLRTOTAL] -=  ;
				(((aListSemi[oListSemi:nAt][SELEQP_VLRCOMO] + aListSemi[oListSemi:nAt][SELEQP_VLRACES])/5)/12)+;
				aListSemi[oListSemi:nAt][SELEQP_VLRMANUT]
		EndIf
	EndIf

	Return

	/*
	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | ConfEqp  | Autor: Samuel Schneider |  | Data |12/03/19     |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | ConfEqp - Validar Editar Coluna do Grid  	               |||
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
	/*aEval(aNovo,{|X| nVlNovEqp += IIF(cModalidade == '1',;
		x[SELEQP_VLRCOMO],IIF(cModalidade == '3',x[SELEQP_VALOR]+x[SELEQP_VLRFINA],;
		x[SELEQP_VALOR]))})*/

	aEval(aNovo,{|X| nVlNovEqp += x[SELEQP_VLRTOTAL]})
	aEval(aSemi,{|X| nVlSemEqp += X[SELEQP_VLRTOTAL]})

	//nVlEqpSelTot := (nVlNovEqp * nQtdNovo) + nVlSemEqp
	nVlEqpSelTot := nVlNovEqp + nVlSemEqp

	For a := 1 To Len(aNovo)
		aadd(aEquiSel,{ aNovo[a,SELEQP_MARCA ],;
						aNovo[a,SELEQP_CODIGO],;
						aNovo[a,SELEQP_DESCRI],;
						aNovo[a,SELEQP_MODALI],;
						aNovo[a,SELEQP_ANOFAB],;
						aNovo[a,SELEQP_VALOR ],;
						nQtdNovo,;
						aNovo[a,SELEQP_CURVA ],;
						aNovo[a,SELEQP_DESCCURVA],;
						aNovo[a,SELEQP_VLRFINA],;
						aNovo[a,SELEQP_NUMSERI],;
						aNovo[a,SELEQP_TIPO],;
						aNovo[a,SELEQP_CODORI],;
						aNovo[a,SELEQP_VLRCOMO],;
						aNovo[a,SELEQP_VLRACES],;
						aNovo[a,SELEQP_VLRTOTAL],;
						aNovo[a,SELEQP_VLRMANUT]})
	Next a

	nQtd:= 0

	For a := 1 To Len(aSemi)

		aadd(aEquiSel,{ aSemi[a,SELEQP_MARCA ],;
			aSemi[a,SELEQP_CODIGO],;
			aSemi[a,SELEQP_DESCRI],;
			aSemi[a,SELEQP_MODALI],;
			aSemi[a,SELEQP_ANOFAB],;
			aSemi[a,SELEQP_VALOR ],;
			nQtdSemi,;
			aSemi[a,SELEQP_CURVA ],;
			aSemi[a,SELEQP_DESCCURVA],;
			aSemi[a,SELEQP_VLRFINA],;
			aSemi[a,SELEQP_NUMSERI],;
			aSemi[a,SELEQP_TIPO],;
			aSemi[a,SELEQP_CODORI],;
			aSemi[a,SELEQP_VLRCOMO],;
			aSemi[a,SELEQP_VLRACES],;
			aSemi[a,SELEQP_VLRTOTAL],;
			aSemi[a,SELEQP_VLRMANUT]})
	Next a

	Return()

	//-------------------------------------------------------------------
	/*/{Protheus.doc} ViewGeo
	Visualizar cliente no Maps
	@author  Samuel Schneider
	@since   date
	@version version
	/*/
	//-------------------------------------------------------------------
Static Function ViewGeo()

	Local oGeo as Object

	oGeo := ClienteGeo():new(oMdlADY:GetValue("ADY_CODIGO"),oMdlADY:GetValue("ADY_LOJA"))
	If oGeo:getCords()
		oGeo:ShowMaps()
	EndIf


	Return

Static Function Dummy()
	Return