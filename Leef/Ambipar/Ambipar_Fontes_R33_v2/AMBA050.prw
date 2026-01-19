#include 'protheus.ch'
#include 'parmtype.ch'

#define _Visual		"V"
#define _Requis		"R"
#define _Altera		"A"
#define _Exclui		"E"
#define _Imprim		"I"
#define _Devolu		"D"
#define _Baixa		"B"
#define _IniMnt		"M"
#define _FimMnt		"N"
#define _Transf		"T"

/*/{Protheus.doc} AMBA050
Movimentos de Ativos Controlados
@author Fabio S. Assarice	
@since 16/05/2017
@version P11.8
@return N/A
@description - Registra o Movimento de Ativos Controlados para as Contas Ambipar 
/*/


user function AMBA050()
	Local 	aCores 		:= 	{}
	Local	cAlias		:=	"ZF3"
	Local	nI			:=	0
	Local 	cbLegenda	:=	"eval(bLegenda)"
	Local 	cbVisual	:=	"eval(bVisual)"  
	Local 	cbInclui	:=	"eval(bInclui)"
	Local 	cbImprime	:=	"eval(bImprime)"
	
	  	
    Private bLegenda	:= 	{ || fLegenda() }
    Private bVisual		:= 	{ || fAmbA050(_Visual)  }
    Private bInclui		:= 	{ || fSelInc()  }
    Private bImprime	:= 	{ || fImprime()  }   
    Private	aLegenda	:=	{} 
	Private aRotina 	:= 	{}
	Private aLegenda	:=	{}
	Private cCadastro	:=	"Movimentos dos Ativos Controlados"
	Private aChvTipo	:=	{}
	Private aValTipo	:=	{}
	
	aRotina := 	{		{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
						{	"Visualizar"       , cbVisual			, 0 , 2 }     ,;
						{	"Incluir"          , cbInclui			, 0 , 3 }     ,;
						{	"Imprimir"         , cbImprime			, 0 , 1 }     ,;						
						{   "Legenda"    	   , cbLegenda			, 0 , 5 , ,.F.}}
	

	aAdd(aLegenda,{"ZF3_TIPO=='R'" ,"BR_VERDE","Requisição"})
	aAdd(aLegenda,{"ZF3_TIPO=='D'" ,"BR_VERMELHO","Devolução"})
	aAdd(aLegenda,{"ZF3_TIPO=='M'" ,"NG_ICO_BEMVERMELHO","Envio p/ Manutencao"})
	aAdd(aLegenda,{"ZF3_TIPO=='N'" ,"NG_ICO_BEMAMARELO","Retorno da Manutencao"})
	aAdd(aLegenda,{"ZF3_TIPO=='B'" ,"BR_PRETO","Baixa"})
	aAdd(aLegenda,{"ZF3_TIPO=='T'" ,"BR_PINK","Transferencia"})

	For nI := 1 to Len(aLegenda)
		aAdd(aCores,{aLegenda[nI][1],aLegenda[nI][2] })
	Next nI    
							
	dbSelectArea(cAlias)
	dbSetOrder(1)   
	
	fGetTipos()  
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,cAlias /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)
return

//+-------------------------------------------
//|Função: fSelInc - Seleciona a opção de inclusão de movimento
//+-------------------------------------------
static function fSelInc()
	Local	oSize			:=	NIL
	Local	oDlgSel			:=	NIL
	Local	nOpcA			:=	0
	Local	cSel			:=	""
	Local	nSel			:=	0

	oSize := FwDefSize():New( .T. /*lEnchoicebar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )             

	oSize:AddObject( "CABECALHO",  100, 90, .T., .T. ) // Totalmente dimensionavel

	oSize:lLateral     := .F. 
	oSize:lProp 	:= .T. // Proporcional             
	//oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSize:Process() 	   // Dispara os calculos 

	DEFINE MSDIALOG oDlgSel FROM 000, 000 TO 120,320 PIXEL TITLE "Selecione o Tipo do Movimento" Of oMainWnd PIXEL 
 
	@ oSize:GetDimension("CABECALHO","LININI")+3    ,oSize:GetDimension("CABECALHO","COLINI")     SAY RetTitle("ZF3_TIPO") Of oDlgSel PIXEL SIZE 56 ,9
	oCombo1 := TComboBox():New(oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+40 ,{|u|if(PCount()>0,cSel:=u,cSel)},;
								aValTipo,100,20,oDlgSel,,{||},,,,.T.,,,,,,,,,'cSel')	

	ACTIVATE MSDIALOG oDlgSel CENTERED ON INIT EnchoiceBar(oDlgSel,{||nOpcA:=1,oDlgSel:End()},{||oDlgSel:End()},,{})

	If nOpcA == 1
		nSel := aScan(aValTipo,{|x| AllTrim(cSel) == x})
		fAmbA050(aChvTipo[nSel])
	EndIf

return

//+-------------------------------------------
//|Função: fAmbA050 - Processa ações do sistema
//+-------------------------------------------
static function fAmbA050(cOpcao)
	Local	oSize			:=	NIL
	Local	oDlgAmb050		:=	NIL
	Local	aAltera			:=	{"ZF3_ATIVO","ZF3_UNIDAD","ZF3_OBS"}                
	Local	aButtons		:=	{}
	Local	nFreeze 		:= 	000
	Local	nMax 			:= 	999
	Local	cFieldOk 		:= 	NIL
	Local 	cSuperDel 		:= 	""            
	Local	cIniCpos 		:= 	""  //"+zf3_item" 
	Local 	cDelOk 			:= 	"AllwaysTrue"
	Local	cTudoOk			:=	"fAm050Tok()"
	Local	cLinOk			:=	"AllwaysTrue"
	Local	cAliasMov		:=	GetNextAlias()
	Local	nOpcA			:=	0
	Local	oComboVei		:=	NIL
	Local	nI				:=	0
	Local	nRecno			:=	0
	Local	lDel 			:=	.F.
	Local	cTitulo			:=	"Movimentação de Ativo - "
	Local	cOperacao		:=	""
	Local	cDTipMov		:=	""
	Local	cCodAtivo		:=	""
	Local	cTipoRetorn		:=	""
	
	Private cOpc			:=	cOpcao
	Private cNumMov			:=	""
	Private dEmiss			:=	Date()
	Private cHora			:=	Time()
	Private cUsuMov			:=	""
	Private cConta			:=	""
	Private cTipMov			:=	""
	Private	oGetDad			:=	NIL
	Private aHeader			:=	{}
	Private	aCols			:=	{}
	
	VISUAL := cOpc == _Visual
	INCLUI := cOpc == _Requis .OR. cOpc == _Baixa .OR. cOpc == _Devolu .OR. cOpc == _IniMnt  .OR. cOpc == _FimMnt .OR. cOpc == _Transf  
	ALTERA := cOpc == _Altera
	EXCLUI := cOpc == _Exclui

	If VISUAL 
		cOperacao := "VISUALIZAR"
	ElseIf INCLUI
	 	cOperacao := "INCLUIR"
	ElseIf ALTERA
	 	cOperacao := "ALTERAR"
	ElseIf EXCLUI
		cOperacao := "EXCLUIR"
	EndIf

	aAdd(aHeader,{'Cod. Ativo'	,'ZF3_ATIVO'	,'',TamSx3("ZF3_ATIVO")[1]	,0,'U_AM50VLD()','','C','','R'})   //01  
	aAdd(aHeader,{'Unidade'		,'ZF3_UNIDAD'	,'',TamSx3("ZF3_UNIDAD")[1]	,0,'U_AM50VLD()','','C','','R'})   //02
	aAdd(aHeader,{'Observacao'	,'ZF3_OBS'		,'',70/*TamSx3("ZF3_OBS")[1]*/	,0,'AllwaysTrue()','','C','','R'})  //03
	aAdd(aHeader,{'Alias'		,'ALIAS'		,'',3						,0,'AllwaysTrue()','','C','','R'})  //04 		
	aAdd(aHeader,{'Recno'		,'RECNO'		,'',10						,0,'AllwaysTrue()','','N','','R'})  //05

	If INCLUI
	 	cNumMov		:=	CriaVar("ZF3_NUMERO", .T.) //GETSX8NUM("ZF3","ZF3_NUMERO")        
	 	dEmiss		:=	CriaVar("ZF3_EMISSA", .T.)
	 	cHora		:=	CriaVar("ZF3_HORA",	.T.)
	 	cUsuMov		:=	RetCodUsr()
	 	cConta		:=	CriaVar("ZF3_CONTA",	.F.)
	 	cTipMov		:=	cOpc
	 	cDTipMov	:=	NGRetSX3Box("ZF3_TIPO",cTipMov) 

	    aAdd(aCols,{ CriaVar("ZF3_ATIVO",	.f.),;  // 01
	    			 CriaVar("ZF3_UNIDAD",	.f.),; 	// 02
	                 CriaVar("ZF3_OBS",	.f.),;    	// 03
	                 'ZF3',;                    	// 04
	                 0 ,;        					// 05
	                 .F.})                      	// 06	
	Else
		cNumMov		:=	ZF3->ZF3_NUMERO
	 	dEmiss		:=	ZF3->ZF3_EMISSA
	 	cHora		:= 	ZF3->ZF3_HORA
	 	cUsuMov		:=	ZF3->ZF3_USUARI
	 	cConta		:=	ZF3->ZF3_CONTA 
	 	cTipMov		:=	ZF3->ZF3_TIPO
	 	cDTipMov	:=	NGRetSX3Box("ZF3_TIPO",ZF3->ZF3_TIPO) 
	 	
		BeginSQL Alias cAliasMov
			SELECT 
				ZF3_ATIVO,
				ZF3_UNIDAD,
				ZF3_OBS,   
				ZF3.R_E_C_N_O_ AS REC
			FROM 
				%TABLE:ZF3% AS ZF3
			WHERE 
				ZF3.ZF3_NUMERO = %Exp:cNumMov% AND 
				ZF3.%NOTDEL%		         
			ORDER BY
				ZF3.R_E_C_N_O_
		EndSQL
	   
		While !(cAliasMov)->(EOF())
		    aAdd(aCols,{ (cAliasMov)->ZF3_ATIVO,;   // 01
		                 (cAliasMov)->ZF3_UNIDAD,;	     // 02
		                 (cAliasMov)->ZF3_OBS,;     // 03
		                 'ZF3',;                    // 04
		                 (cAliasMov)->REC ,;        // 05
		                 .F.})                      // 06   
       
		    
		    (cAliasMov)->(dbSkip())			
		EndDo
	
		(cAliasMov)->(dbCloseArea())
	EndIf
			
	cTitulo := cTitulo + cOperacao
	
	oSize := FwDefSize():New( .T. /*lEnchoicebar*/, /*lAdvanced*/, /*nMinima*/, /*lProporcao*/, /*lLateralmente*/ )             

	oSize:AddObject( "CABECALHO",  100, 6, .T., .T. ) // Totalmente dimensionavel
	oSize:AddObject( "GETDADOS" ,  400, 70, .T., .T. ) // Totalmente dimensionavel 
	
	oSize:lProp 	:= .T. // Proporcional             
	//oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
	
	oSize:Process() 	   // Dispara os calculos 

	DEFINE MSDIALOG oDlgAmb050 FROM 000,000 TO 300,650 TITLE cTitulo Of oMainWnd PIXEL 
 
	@ oSize:GetDimension("CABECALHO","LININI")+3  ,oSize:GetDimension("CABECALHO","COLINI")     SAY RetTitle("ZF3_NUMERO") Of oDlgAmb050 PIXEL SIZE 56 ,9
	@ oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+40 	MsGet oGet1 VAR cNumMov SIZE 040, 010 OF oDlgAmb050 WHEN {|| .F. } VALID {||} COLORS 0, 16777215 PIXEL READONLY
	
	@ oSize:GetDimension("CABECALHO","LININI")+3  ,oSize:GetDimension("CABECALHO","COLINI")+90  SAY RetTitle("ZF3_TIPO") 	Of oDlgAmb050 PIXEL SIZE 29 ,9
	@ oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+130 MsGet oGet2 VAR cDTipMov SIZE 070, 010 OF oDlgAmb050 WHEN {|| .F. } VALID {||} COLORS 0, 16777215 PIXEL READONLY
	
	@ oSize:GetDimension("CABECALHO","LININI")+3  ,oSize:GetDimension("CABECALHO","COLINI")+210 SAY RetTitle("ZF3_EMISSA") Of oDlgAmb050 PIXEL SIZE 29 ,9
	@ oSize:GetDimension("CABECALHO","LININI")    ,oSize:GetDimension("CABECALHO","COLINI")+250 MsGet oGet3 VAR dEmiss SIZE 050, 010 OF oDlgAmb050 WHEN {|| .F. } VALID {||} COLORS 0, 16777215 PIXEL READONLY
	
	@ oSize:GetDimension("CABECALHO","LININI")+15 ,oSize:GetDimension("CABECALHO","COLINI")  	SAY RetTitle("ZF3_CONTA") 	Of oDlgAmb050 PIXEL SIZE 60 ,9
	@ oSize:GetDimension("CABECALHO","LININI")+13 ,oSize:GetDimension("CABECALHO","COLINI")+40 	MsGet oGet4 VAR cConta SIZE 040, 010 OF oDlgAmb050 WHEN {|| INCLUI } F3 "ZF1" VALID {||ExistCpo("ZF1")} COLORS 0, 16777215 PIXEL
	
	@ oSize:GetDimension("CABECALHO","LININI")+15 ,oSize:GetDimension("CABECALHO","COLINI")+90  SAY RetTitle("ZF3_USUARIO")Of oDlgAmb050 PIXEL SIZE 37 ,9
	@ oSize:GetDimension("CABECALHO","LININI")+13 ,oSize:GetDimension("CABECALHO","COLINI")+130 MsGet oGet5 VAR cUsuMov SIZE 040, 010 OF oDlgAmb050 WHEN {|| .F. } F3 "US1" VALID {||} COLORS 0, 16777215 PIXEL READONLY



	oGetDad := MsNewGetDados():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
     							   oSize:GetDimension("GETDADOS","LINEND"),oSize:GetDimension("GETDADOS","COLEND"),;
     							   IIf(VISUAL .OR. EXCLUI, 0, GD_INSERT+GD_DELETE+GD_UPDATE),;
     							   cLinOk, cTudoOk, cIniCpos, aAltera,nFreeze, nMax, cFieldOk, cSuperDel, cDelOk, oDlgAmb050, @aHeader, @aCols)

    Aadd(aButtons, {"", {|| fSelAtivos() }, "Selecionar Ativos<F4>"})    
    Set Key VK_F4 To fSelAtivos()
    
	ACTIVATE MSDIALOG oDlgAmb050 CENTERED ON INIT EnchoiceBar(oDlgAmb050,{||IIF(oGetDad:TudoOk(),(nOpcA:=1,oDlgAmb050:End()),(nOpcA:=0))},{||oDlgAmb050:End()},,aButtons)
	
	Set Key VK_F4 To
	
	If nOpcA == 1
		aCols := oGetDad:aCols
		For nI := 1 to len(aCols)
			nRecno := aCols[nI][Len(aCols[nI])-1]
			lDel := aCols[nI][Len(aCols[nI])]
			cCodAtivo :=  aCols[nI][1]
			If nRecno > 0
				ZF3->(dbGoTo(nRecno))
			EndIf
			If nRecno > 0 .AND. EXCLUI
				RecLock("ZF3",.F.)
					ZF3->(dbDelete())
				MsUnLock()
			Else
				If lDel .and. nRecno > 0
					RecLock("ZF3",.F.)
						ZF3->(dbDelete())
					MsUnLock()		
				ElseIf !Empty(aCols[nI][1]) .and. !lDel
					RecLock("ZF3", INCLUI)
						ZF3->ZF3_FILIAL	:= xFilial("ZF3")
						ZF3->ZF3_NUMERO	:= cNumMov
						ZF3->ZF3_TIPO	:= cTipMov
						ZF3->ZF3_EMISSA	:= dEmiss
						ZF3->ZF3_HORA	:= cHora
						ZF3->ZF3_USUARI	:= cUsuMov
						ZF3->ZF3_CONTA	:= cConta
						ZF3->ZF3_ATIVO 	:= cCodAtivo
						ZF3->ZF3_UNIDAD	:= aCols[nI][2]
						ZF3->ZF3_OBS	:= aCols[nI][3]
					MsUnLock()
				EndIf
			EndIf
			
			ConfirmSX8()

			If !lDel
				fUpdAtivo(cCodAtivo,aCols[nI][2])
				If cTipMov == _Baixa .OR. cTipMov == _Devolu
					cTipoRetorn := _Requis
				ElseIf cTipMov == _FimMnt	
					cTipoRetorn := _IniMnt
				Else
					cTipoRetorn == ""
				EndIf
				
				If !Empty(cTipoRetorn)
					ZF3->(dbSetOrder(2))
					If ZF3->(dbSeek(xFilial("ZF4") + cTipoRetorn + cCodAtivo + cConta))
						RecLock("ZF3", .F.)
							ZF3_RETORN := cNumMov
						MsUnLock()
					EndIf
				EndIf 
			EndIf
		Next nI
	EndIf

return


//+-------------------------------------------
//|Função: fAm050Tok - Tudo Ok da rotina
//+-------------------------------------------
static function fAm050Tok()
	Local	lRet		:=	.T.
	
	If Empty(cConta)
		lRet := .F.
		Alert("Informe a Conta para este movimento!")
	EndIf
	
	If Len(oGetDad:aCols) == 0 .or. Empty(oGetDad:aCols[1][1])
		lRet := .F.
		Alert("Este movimento precisa ter ao menos um item válido!")
	EndIf
	
	If INCLUI
		ZF3->(dbSetOrder(1))
		If  ZF3->(dbSeek(xFilial("ZF3") + cNumMov))
			lRet := .F.
			Alert("Já existe um movimento com este código!")		
		EndIf
	EndIf
	
return(lRet)


//+-------------------------------------------
//|Função: fLastMov - Ultimo movimento do ativo
//+-------------------------------------------
static function fLastMov(cCodAtivo,cConta,cTipo)
	Local	cAliasQ		:=	GetNextAlias()
	
	BeginSQL Alias cAliasQ
		SELECT TOP 1
			ZF3_CONTA AS CONTA,
			ZF3_TIPO AS TIPO
		FROM 
			%TABLE:ZF3% AS ZF3
		WHERE
			ZF3.%NOTDEL% AND 
			ZF3_ATIVO = %EXP:cCodAtivo%
		ORDER BY
			ZF3_EMISSA+ZF3_HORA DESC
	
	EndSQL
	
	While ( (cAliasQ)->(!Eof()) )
		cTipo := (cAliasQ)->TIPO
		cConta := (cAliasQ)->CONTA
		(cAliasQ)->(dbSkip())
	EndDo

	(cAliasQ)->(dbCloseArea())

return()

//+-------------------------------------------
//|Função: fUpdAtivo - Atualiza status do ativo após gravar o movimento
//+-------------------------------------------
static function fUpdAtivo(cCodAtivo,cUnid)
	Local	cAliasQ		:=	GetNextAlias()
	Local	cTipo		:=	""
	Local	cStatus		:=	""
	Local	cUnidade		:=	""
	
	fLastMov(cCodAtivo,,@cTipo)
	

	ZF2->(dbSetOrder(1))
	If ZF2->(dbSeek(xFilial("ZF2") + cCodAtivo))
		cStatus := ZF2->ZF2_STATUS
		cUnidade := ZF2->ZF2_UNIDAD
		If cTipo $ "D|N|" //Devolução ou Retorno Manutenção
			cUnidade := cUnid
			cStatus := "A" // Ativo / Disponivel
		ElseIf cTipo == _Requis // Requisição
			cUnidade := cUnid
			cStatus := "U" //Uso
		ElseIf cTipo == _Baixa //Baixa
			cStatus := "I" //Inativo
		ElseIf cTipo == _IniMnt //Manutenção
			cStatus := "M" // Em Manutenção			
		ElseIf cTipo == _Transf //Transferencia	
			cUnidade := cUnid
		EndIf

		RecLock("ZF2",.F.)
			ZF2_UNIDAD := cUnidade
			ZF2_STATUS := cStatus
		MsUnLock()
		
		If cTipo == _Baixa
			RecLock("ZF2",.F.)
				ZF2_MSBLQD := Date()
			MsUnLock()
		EndIf
		
	EndIf

return()

//+-------------------------------------------
//|Função: AM50VLD - Valida Campos
//+-------------------------------------------
user function AM50VLD(cCampo)
	Local	lRet		:=	.T.
	Local	cCtaAnt		:=	""
	Local	cMovAnt		:=	""
	
	Default	cCampo		:=	ReadVar()
	
	
	If ! ("ZF3_CONTA" $ cCampo)
		If Empty(cConta)
			lRet := .F.
			Alert("Informe a Conta antes de continuar!")
			return(lRet)
		EndIf
	EndIf
	
	If "ZF3_ATIVO" $ cCampo
		ZF2->(dbSetOrder(1))
		If ZF2->(dbSeek(xFilial("ZF2") + M->ZF3_ATIVO))
			fLastMov(ZF2->ZF2_CODIGO,@cCtaAnt,@cMovAnt)
			If cTipMov == _Requis .and. ZF2->ZF2_STATUS != "A"   
				 lRet := .F.
			ElseIf cTipMov == _Devolu .and. ZF2->ZF2_STATUS != "U"
				lRet := .F.
			ElseIf cTipMov == _IniMnt .and. ! (ZF2->ZF2_STATUS $ "A|U")
				lRet := .F.
			ElseIf cTipMov == _FimMnt .and. ZF2->ZF2_STATUS != "M"
				lRet := .F.
			ElseIf cTipMov == _Baixa .and. ZF2->ZF2_STATUS != "A"
				lRet := .F.
			EndIf	 
				
			If ! lRet
				 Alert("Você não pode movimentar este Ativo neste tipo de movimento!" + "Status: " + NGRetSX3Box("ZF2_STATUS",ZF2->ZF2_STATUS) )
			EndIf
						 
			If ZF2->ZF2_STATUS == "I" .OR. ZF2->ZF2_MSBLQD >= Date()
				lRet := .F.
				Alert("Não é permitido movimento para Ativo baixado / inativo!")
			EndIf
			
			If cTipMov $ "D|M|N|T|" .and. cConta != cCtaAnt
				lRet := .F.
				Alert("Este tipo de movimento só é permitido para a Conta atual do Ativo !")
			EndIf
			
			//não pode estar em outra linha
			nPos := aScan(oGetDad:aCols,{|x| x[1] == M->ZF3_ATIVO})
			If nPos > 0 .and. nPos <> oGetDad:nAt
				lRet := .F.
				Alert("Este Ativo já foi informado neste movimento!")
			EndIf 				
			
		EndIf		
	
	Else
	
	EndIf

return(lRet)


//+-------------------------------------------
//|Função: fImprime - Imprime relatório
//+-------------------------------------------
static function fImprime()
	U_AMBR051()
return()

//+-------------------------------------------
//|Função: fGetTipos - Auxilia a montagem do combo da inclusão de movimento
//+-------------------------------------------
static function fGetTipos()
	Local	cCombo		:=	""
	Local	aCombo		:= 	{}
	Local	aChave		:=	{}
	Local	aValor		:=	{}
	Local	aTemp		:=	{}
	Local	nI			:=	0
	
	cCombo := POSICIONE("SX3",2,"ZF3_TIPO","X3_CBOX")
	If Empty(cCombo)
		Alert("Não foi possível identificar os tipos de movimento, verifique o campo ZF3_TIPO, no dicionário de dados!")
		return
	EndIf     
	
	aCombo := StrToKarr(cCombo,";")
	
	For nI := 1 to Len(aCombo)
		aTemp := StrToKarr(aCombo[nI],"=")
		aAdd(aChave,AllTrim(aTemp[1]))
		aAdd(aValor,AllTrim(aTemp[2]))
	Next nI

	aChvTipo	:=	aChave
	aValTipo	:=	aValor
	
return


//+-------------------------------------------
//|Função: fSelAtivos - Seleciona Ativos relativos a operação para facilitar o preenchimento.
//+-------------------------------------------
static function fSelAtivos()
	Local 	cTitulo		:=	"Selecione Ativos Controlados para esta Operação"
	Local 	cRet		:=	""
	Local 	cOpcoes		:=	""
	Local	nTamKey		:=	0
	Local	nElemRet	:=	20 //Filtrar um grupo por vez
	Local	cAliasQ		:=	GetNextAlias()
	Local	cFiltro		:=	""
	Local	nAtivo		:=	0
	Local	nPos		:=	0
	
	Private aOpcoes		:=	{}
	
	If cTipMov == _Requis 
		cFiltro := " ZF2_STATUS = 'A' "		
	ElseIf cTipMov == _Devolu 
		cFiltro := " ZF2_STATUS = 'U' "
	ElseIf cTipMov == _IniMnt 
		cFiltro := " ZF2_STATUS IN ('U','A') "
	ElseIf cTipMov == _FimMnt
		cFiltro := " ZF2_STATUS = 'M' "
	ElseIf cTipMov == _Baixa 
		cFiltro := " ZF2_STATUS IN ('U','A')  "		
	EndIf	

	If cTipMov $ "D|M|N|T|"
		cFiltro += " AND ZF1_CODIGO =  " + cConta
	EndIf

	cFiltro += " AND ZF2.D_E_L_E_T_ =' ' "				
	cFiltro += " AND ZF2_STATUS NOT IN ('I') "
		
	cFiltro := '%'+cFiltro+'%'
	
	BeginSQL Alias cAliasQ
		SELECT 
			ZF2_CODIGO,
			RTRIM(ZF2_DPROD) + '-' +
			RTRIM(ZF2_DESCOM) + '-' +
			RTRIM(ZF2_SERIE) + '-' +
			RTRIM(ZF2_LINHA) AS PRODUTO
		FROM 
			ZF2000 AS ZF2 
			LEFT JOIN ZF4000 AS ZF4 ON ZF4.D_E_L_E_T_ =' '	 AND ZF4_FILIAL = '   ' AND ZF4_UNIDAD = ZF2_UNIDAD
			LEFT JOIN ZF3000 AS ZF3  ON ZF3.D_E_L_E_T_ =' '	 AND ZF3_FILIAL = '   ' AND ZF3_ATIVO = ZF2_CODIGO AND  ZF3_TIPO = 'R' AND ZF3_RETORN = ' '
			LEFT JOIN ZF1000 AS ZF1 ON ZF1.D_E_L_E_T_ =' '	 AND ZF1_FILIAL = '   ' AND ZF1_CODIGO = ZF3_CONTA
		WHERE	
			%Exp:cFiltro% 
		ORDER BY ZF2_DPROD
	EndSQL

	CursorWait()
	While ( (cAliasQ)->(!Eof()) )
		Aadd(aOpcoes,(cAliasQ)->ZF2_CODIGO + " - " + Alltrim((cAliasQ)->PRODUTO))
		cOpcoes += (cAliasQ)->ZF2_CODIGO
		nTamKey := Len((cAliasQ)->ZF2_CODIGO)
		(cAliasQ)->(dbSkip())
	EndDo
	CursorArrow()

	(cAliasQ)->(dbCloseArea())	

	//If f_Opcoes(@cRet,cTitulo,aOpcoes,cMvParDef,12,49,.T.)  
	// Chama funcao f_Opcoes
	//------------------------------------------------------------------------------------------------
	// Executa f_Opcoes para Selecionar ou Mostrar os Registros Selecionados
	If f_Opcoes(@cRet    ,;    //Variavel de Retorno
				cTitulo     ,;    //Titulo da Coluna com as opcoes
				@aOpcoes    ,;    //Opcoes de Escolha (Array de Opcoes)
				@cOpcoes    ,;    //String de Opcoes para Retorno
				NIL         ,;    //Nao Utilizado
				NIL         ,;    //Nao Utilizado
				.F.         ,;    //Se a Selecao sera de apenas 1 Elemento por vez
				nTamKey     ,;    //Tamanho da Chave
				nElemRet    ,;    //No maximo de elementos na variavel de retorno
				.F.         ,;    //Inclui Botoes para Selecao de Multiplos Itens
				.F.         ,;    //Se as opcoes serao montadas a partir de ComboBox de Campo ( X3_CBOX )
				NIL         ,;    //Qual o Campo para a Montagem do aOpcoes
				.T.         ,;    //Nao Permite a Ordenacao
				.T.         ,;    //Nao Permite a Pesquisa    
				.T.         ,;    //Forca o Retorno Como Array
				""          ;    //Consulta F3    
				)

	EndIf

	aCols := oGetDad:aCols
	
	//Para que não fique uma linha em branco quando subir os novos itens
	If Empty(aCols[1][1]) .and. Len(cRet) > 0
		aCols := {}
	EndIf
	
	For nAtivo := 1 to Len(cRet)
		nPos := aScan(aCols,{|x| x[1] == cRet[nAtivo]})
		If nPos == 0 
		    aAdd(aCols,{ cRet[nAtivo],;   // 01
		                 Space(3),;	     // 02
		                 Space(100),;     // 03
		                 'ZF3',;                    // 04
		                 0 ,;        // 05
		                 .F.})                      // 06   
		EndIf 	
	Next nAtivo

	oGetDad:SetArray(aCols)
	oGetDad:Refresh()
	
return()


//+-------------------------------------------
//|Função: fLegenda - Rotina de Legenda
//+-------------------------------------------
static function fLegenda()
	Local 	aLegend 	:= 	{}  
	Local	nI			:=	0
	
	For nI := 1 to Len(aLegenda)
		aAdd(aLegend,{aLegenda[nI][2],aLegenda[nI][3]})       
	Next nI

	BrwLegenda(cCadastro, "Legenda", aLegend)
return()