#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "MsObject.ch"  

/**
 * Rotina		:	FiliaisBol
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	02/01/11
 * Descricao	:	Amarracao Filiais x Configuracoes de Boletos
 */
User Function FiliaisBol()
	
	Local 	cTabBrw 	:= "ZB5"	   
	Local 	oBol		:= BoletosProtheus():New()
	Private cCadastro 	:= "Filiais x Configuracoes de Boletos"
	Private cDelFunc 	:= ".T."   
	Private bVldGrv 	:= {|| VldGrv() }	
	Private aRotina 	:= MenuDef()              			   	                                   
   	
   	If !oBol:chkLicenca()
		Return	
	EndIf	

	dbSelectArea(cTabBrw)
	dbSetOrder(1)
	mBrowse(6, 1, 22, 75, cTabBrw)
		
Return           

/**
 * Funcao		:	MenuDef
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Montagem do Array com as Opcoes do Browse
 */   
Static Function MenuDef()

	Local cAxInclui := "AxInclui('ZB5',,,,,,'Eval(bVldGrv)')"
	Local cAxAltera := "AxAltera('ZB5',,4,,,,,'Eval(bVldGrv)')"		 
	 
	Local aOpcoes 	:= {{"Pesquisar","AxPesqui",0,1},;
             			{"Visualizar","AxVisual",0,2},;
             			{"Incluir",cAxInclui,0,3},;
             			{"Alterar",cAxAltera,0,4},;
             			{"Excluir","AxDeleta",0,5}}
             
Return aOpcoes 	

/**
 * Funcao		:	VldGrv
 * Autor		:	Victor Hugo - Totvs Campinas
 * Data			:	28/06/10
 * Descricao	:	Valida a Gravacao da Amarracao 
 */   
Static Function VldGrv()
	
	Local lOk	   := .T.	       
	Local aAreaZB5 := ZB5->(GetArea())
	
	If INCLUI .AND. ZB5->(dbSeek(xFilial("ZB5")))
		lOk := .F.                                    
		AdvplFun():ShowHelp("Registro já Existente", "Já existe uma Configuração de Boletos cadastrada para essa Filial", ;
													 "Altere ou Exclua a Configuração existente" )													 
	EndIf
	
	RestArea(aAreaZB5)
			
Return lOk