	#Include 'Protheus.ch' 
	#Include 'FWMVCDef.ch'

	/*
 	|============================================================================|
	|============================================================================|
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Funcao    | SULA020    | Autor: Samuel Schneider|    | Data | 14/05/19 |||
	|||-----------+---------+-------+------------------------+------+----------|||
	||| Descricao | Tela de aprovação de Propostas Comerciais    			   |||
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
	User Function SULA020() 

		Local oBrowse  
		Local cFiltraZP7 := ""
		Local cUserZP7   := RetCodUsr()
		Local lFiltroUs1 := .T.
		Local aGruposUsr := u_RetGrpUsr(cUserZP7) //TABELA SAL
		LOCAL xFiltroUs	
		LOCAL nx         := 0
		LOCAL aLegenda   := {}
		LOCAL aSUL20LEG  := {}
		Local _cHelp     := "Usuário não esta cadastrado como aprovador. "+;
							"O acesso  e  a utilizacao desta rotina e destinada apenas aos usuários envolvidos no processo de aprovação "+;
							"das oportunidades de venda definido pelos grupos de aprovação. " 
		Local cMsgBlq1 := "Documento Bloqueado"
		Local cMsgBlq2 := "Bloqueado (aguardando outros niveis)"	
		Local cMsgBlq3 := "Documento Liberado"
		Local cMsgBlq4 := "Documento Rejeitado"
		
		Local cRegra1  := '!EMPTY(ZP7_APROV1) .OR. (!EMPTY(ZP7_APROV1) .AND.'+;
						'!EMPTY(ZP7_APROV2)) .OR. (!EMPTY(ZP7_APROV1) .AND. '+;
						'!EMPTY(ZP7_APROV2) .AND. !EMPTY(ZP7_APROV3))' //"Documento Bloqueado"
		
		Local cRegra2 := ' EMPTY(ZP7_APROV1) .AND. (!EMPTY(ZP7_APROV2) .OR.'+;
						'!EMPTY(ZP7_APROV3)) .OR. (EMPTY(ZP7_APROV1) .AND. '+;
						'EMPTY(ZP7_APROV2) .AND. !EMPTY(ZP7_APROV3) )' //"Bloqueado (aguardando outros niveis)"	
	
		Local cRegra3 := 'EMPTY(ZP7_APROV1) .AND. EMPTY(ZP7_APROV2) .AND. EMPTY(ZP7_APROV2)' //"Documento Liberado"
		
		Local cRegra4 := 'ZP7_STATUS == "R" '//"Documento Rejeitado"		
		
		Private cGrupoUsr  := ""
		
		If Empty(aGruposUsr) 
			Help(Nil,Nil,"SEM ACESSO",Nil, _cHelp, 1, 0) 
		Else     
			aEval(aGruposUsr,{|x| cGrupoUsr += x[1] +'|'})
			cGrupoUsr := SubStr(cGrupoUsr,1,Len(cGrupoUsr)-1)
			dbSelectArea("ZP7")
			dbSetOrder(1)
			cFiltraZP7  := 'ZP7_FILIAL== "'+xFilial("ZP7")+'"' +;
						' .And. ((ZP7_APROV1 $ "'+cGrupoUsr+'" .OR. ZP7_APROV2 $ "'+cGrupoUsr+'" .OR. ZP7_APROV3 $ "'+cGrupoUsr+'" )'+;
						' .or.(!Empty(ZP7_APROV1) .and. !Empty(ZP7_APROV2) .and. !Empty(ZP7_APROV3))) .AND. ZP7_STATUS <> "R" '
			
			oBrowse := FWMBrowse():New()
			oBrowse:SetAlias('ZP7') 
			
			aAdd(aLegenda, { cRegra1, "BR_PRETO", cMsgBlq1 }) //"Documento Bloqueado pelo usuario"
			aAdd(aLegenda, { cRegra2, "BR_AZUL" , cMsgBlq2 }) //"Blqueado (aguardando outros niveis)"
			aAdd(aLegenda, { cRegra3, "ENABLE"  , cMsgBlq3 }) //"Documento Liberado pelo usuario"
			aAdd(aLegenda, { cRegra4, "BR_CANCEL",cMsgBlq4 }) //"Documento Rejeitado pelo usuário"
																											
			FOR nx := 1 TO LEN(aLegenda)
				oBrowse:AddLegend(aLegenda[nx][1], aLegenda[nx][2], aLegenda[nx][3])
			NEXT nx
			
			oBrowse:SetCacheView(.F.)
			oBrowse:DisableDetails()
			oBrowse:SetDescription("Aprovação de Proposta Comercial")  
			oBrowse:SetFilterDefault(cFiltraZP7)
			obrowse:SetChgAll(.F.)
			obrowse:SetSeeAll(.F.)
			
			oBrowse:Activate()
			
		EndIf
	Return Nil


	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | MenuDef  | Autor | Samuel Schneider    | Data 14/05/2019    ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Criação do Modelo MVC                                      ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | U_SULA020()                                                 || 
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
	Static Function MenuDef() 

		Local aRotina := {} 
		Local aOpcVis := {}

		ADD OPTION aOpcVis Title "Proposta Comercial"	Action 'U_AZP7Visual' 	OPERATION 2 ACCESS 0 	
		
		ADD OPTION aRotina Title 'Aprovar'    	Action 'u_Aprovar()'		OPERATION 4 ACCESS 0 
		ADD OPTION aRotina Title 'Rejeitar'	    Action 'u_Rejeitar()'	    OPERATION 4 ACCESS 0    
		ADD OPTION aRotina Title "Visualizar"	Action  aOpcVis				OPERATION 2 ACCESS 0 	


	Return aRotina


	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | Aprovar  | Autor | Samuel Schneider    | Data 14/05/2019    ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Rotina aprova prospota comercial para o nivel em tempo     ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | Aprovar()                                                   || 
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/

	User Function Aprovar()

		/*Local oProposta := AprovarProposta():New()
		Local aProposta := {}

		oProposta:cProposta := ZP7_PROPOS
		oProposta:cRevisao  := ZP7_PREVIS
		
		aProposta:= oProposta:retProposta()

		If !Empty(aProposta)
			
		EndIf
*/
	
		Local lRet        := .T.
		Local cAliasZP7   := ''
		Local cGrupo      := ''
		Local cRegra      := ''
		Local nStatus     := 0
		
		//AddObsLib()
		
		If MsgNoYes('Confirma a Aprovação da Proposta?', 'Atenção')
	//	Begin Transaction
			If !Empty(ZP7_APROV1)
				If ZP7_APROV1 $ cGrupoUsr 
					cRegra := "SET ZP7_APROV1 = '' "
				EndIf
			ElseIf !Empty(ZP7_APROV2)
				If ZP7_APROV2 $ cGrupoUsr 
					cRegra := "SET ZP7_APROV2 = '' "
				EndIf
			ElseIf !Empty(ZP7_APROV3)
				If ZP7_APROV3 $ cGrupoUsr 
					cRegra := "SET ZP7_APROV3 = '' "
				EndIf
			EndIf
				
			cQuery := "UPDATE "+RetSqlname("ZP7")+" "
			cQuery += cRegra
			cQuery += " WHERE ZP7_FILIAL ='"+xFilial("ZP7")+"' AND "
			cQuery += " ZP7_PROPOS = '"+ZP7_PROPOS+"'  AND "
			cQuery += " ZP7_PREVIS  = '"+ZP7_PREVIS+"' AND "
			cQuery += " D_E_L_E_T_ <> '*' "
			
			nStatus := TcSqlExec(cQuery)
			
			If (nStatus < 0)
			conout("TCSQLError() " + TCSQLError())
			Else
				ValidaPC() //valida proposta comercial
			Endif
			
	EndIf	
	//	End Transaction
	Return lRet  


	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | ValidaPC  | Autor | Samuel Schneider    | Data 18/02/2019   ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Libera proposta comercial - Bloqueio Tabela ADY            ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | ValidaPC()                                                  || 
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
	Static Function ValidaPC()

		Local aZP7       := ZP7->(GetArea()) 
		Local aADY       := ADY->(GetArea())
		Local lLiber     := .F. 
		Local lEmail     := .F.
		Local cPropos    := ZP7_PROPOS 
		Local cPrevis    := ZP7_PREVIS
		//Local oClassMail := EMAIL():New()
		dbSelectArea('ZP7')
		ZP7->(dbSetOrder(1))
		If dbSeek(xFilial('ZP7')+cPropos+cPrevis)
			If Empty(ZP7->ZP7_APROV1) .and. Empty(ZP7->ZP7_APROV2) .and. Empty(ZP7->ZP7_APROV3)  
					lLiber := .T.
			EndIf
		EndIf
		
		If lLiber
			dbSelectArea('ADY')
			dbSetOrder(1)
			If dbSeek(xFilial("ADY")+ZP7->ZP7_PROPOS+ZP7->ZP7_PREVIS)
				ADY->(RecLock('ADY',.F.))
					ADY->ADY_BLOPRI = ''
				ADY->(MsUnlock())
				lEmail := .T.
				MsgInfo('Proposta liberada','Atenção')
				//If !oClassMail:AvisaVend(M->ZP7_PROPOS,M->ZP7_PREVIS)
				//    MsgInfo('Erro ao enviar email para o vendedor')
				//EndIf    
			EndIf
		else
			MsgInfo('Proposta liberada , aguardando próximo nivel para aprovação.','Atenção')
		EndIf 
		
		RestArea(aZP7) 
		RestArea(aADY)
		
	Return                

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | AddObsLib  | Autor | Samuel Schneider    | Data 14/05/2019  ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Informar motivo da liberação e observação                  ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | AddObsLib()                                                 || 
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
	Static Function AddObsLib()
		
		Local oDlg    := Nil 
		Local cOpcSel := ""
		Local oCbxLoc := Nil
		
		PRIVATE cMEMO := "" 
		
		DEFINE MSDIALOG oDlg FROM  0,0 TO 290,600 TITLE 'Motivo da Liberação'  PIXEL 
		@01,03 TO 125,310 LABEL "" OF oDlg  PIXEL
				
		aCbxItens := {'MOTIVO1','MOTIVO2','MOTIVO3','MOTIVO4','MOTIVO5'}
				
		@07,005 SAY 'Motivo' OF oDlg PIXEL 
		@05,035 COMBOBOX oCbxLoc Var cOpcSel ITEMS aCbxItens SIZE 100,11 OF oDlg PIXEL
		@20,005 SAY 'Observação' OF oDlg PIXEL
		@30,005 GET OMEMO VAR CMEMO MEMO SIZE 280,080 PIXEL OF oDlg 

		DEFINE SBUTTON FROM 130,350 TYPE 02 ENABLE ONSTOP 'Confirma' OF oDlg ACTION (oDlg:End()) 
				
		ACTIVATE MSDIALOG oDlg CENTERED


	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | AZP7Visual  | Autor | Samuel Schneider    | Data 14/05/2019 ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Visualiza Proposta comercial a ser liberada                ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | AZP7Visual()                                                || 
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
	User Function AZP7Visual()

		Local aZP7 := ZP7->(GetArea())
		Local aADY := ADY->(GetArea())
		Local xCad := "Proposta Comercial" 


		dbSelectArea("ADY")
		dbSetOrder(1)  
		If dbSeek(xFilial("ADY")+ZP7->ZP7_PROPOS+ZP7->ZP7_PREVIS) 
			FWExecView(xCad,"VIEWDEF.FATA600",MODEL_OPERATION_VIEW,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/) 
		EndIf

		RestArea(aADY)
		RestArea(aZP7)

	Return

	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | Rejeitar  | Autor | Samuel Schneider      | Data 14/05/2019 ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Visualiza Proposta comercial a ser liberada                ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | AZP7Visual()                                                || 
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/

	User function Rejeitar()

		Local oDlgSide	 := Nil
		Local oDlg		 := Nil
		Local oPanel	 := Nil
		Local oFWLayer 	 := Nil
		Local oColDown 	 := Nil
		Local oLayDown 	 := Nil
		Local oMemo	 	 := Nil
		Local oMotiv	 := Nil 
		Local oMotDesc	 := Nil 
		Local cMemo	 	 := ""
		Local lRet       := .T.
		Local cReason	 := Space(2)
		Local cReasonDsc := Space(50)
		Local aZP7		 := ZP7->(GetArea())
		
		oDlg := FWDialogModal():New()
		oDlg:SetBackground( .T. )
		oDlg:SetEscClose( .T. )
		oDlg:SetSize( 230, 350 )
		oDlg:EnableFormBar( .T. )
			
		oDlg:CreateDialog()
			
		oDlg:AddButton( 'Reprovar',{|| lRet := setRejeita(ZP7->ZP7_PROPOS,ZP7->ZP7_PREVIS,cReason, cMemo) , IIF( lRet, oDlg:DeActivate(),NIL ) },'Reprovar',,.T.,.F.,.T., {|| .T.}) 
		oDlg:AddButton('Cancelar',{|| oDlg:DeActivate()},'Cancelar',,.T.,.F.,.T.)	
		
		oPanel := oDlg:GetPanelMain()
				
		//-------------------------------------------------
		// Cria o painel superior do motivo
		//-------------------------------------------------
		oFWLayer := FWLayer():New()
		oFWLayer:Init( oPanel, .F. )
		oFWLayer:AddLine( "DOWN_BOX", 90, .T.  )
		oFWLayer:AddCollumn( "COLLDOWN_BOX", 100, .T., "DOWN_BOX" )
				
		oColDown := oFWLayer:GetColPanel( "COLLDOWN_BOX", "DOWN_BOX" )
		oLayDown := FWLayer():New()
		oLayDown:Init( oColDown, .F. )
		oLayDown:AddCollumn( "COLL1", 100, .T., "LINE1" )
		oLayDown:AddWindow( "COLL1", "WIN1", 'Motivo da Reprovação', 25, .F., .F.,,"LINE1" ) //Motivo da Reprovação
		oLayDown:AddWindow( "COLL1", "WIN2", "Obs. da Reprovação", 75, .F., .F.,,"LINE1" ) //"Obs. da Reprovação"
			
		oDlgDown := oLayDown:GetWinPanel( "COLL1", "WIN2", "LINE1" )
		oDlgSide := oLayDown:GetWinPanel( "COLL1", "WIN1", "LINE1" )
		//Motivo
		@ 000,000 MSGET oMotiv VAR cReason  OF oDlgSide SIZE 0,0 PIXEL F3 "RZ" VALID A600FReson(cReason, @cReasonDsc) WHEN .T.
		@ 000,025 MSGET oMotDesc VAR cReasonDsc OF oDlgSide SIZE 0,0 PIXEL WHEN .F.
				
		//-------------------------------------------------
		// Adiciona campo memo
		//-------------------------------------------------
		@ 000,000 GET oMemo VAR cMemo  OF oDlgDown MEMO SIZE 0,0 PIXEL WHEN .T.
		oMemo:Align := CONTROL_ALIGN_ALLCLIENT 

		oDlg:Activate()

		RestArea(aZP7)

	Return
	/*---------------------------------------------------------------------------
	-----------------------------------------------------------------------------
	|| Programa  | setRejeita  | Autor | Samuel Schneider     | Data 14/05/2019 ||
	||-------------------------------------------------------------------------||
	|| Descricao |  Atualiza tabela ADY como rejeitada			               ||
	||-------------------------------------------------------------------------||
	|| Sintaxe   | setRejeita()                                                || 
	||-------------------------------------------------------------------------||
	|| Parametros|                                                             ||
	||-------------------------------------------------------------------------||
	|| Retorno   | Nenhum                                                      ||
	-----------------------------------------------------------------------------
	---------------------------------------------------------------------------*/
	Static Function setRejeita( cProposta,cRevisao, cReason, cMemo)		
	Local aArea 	:= {}
	Local aAreaADY	:= {}
	Local lRet		:= .F. 
	Default	cProposta	:= ''
	Default	cRevisao	:= ''
	Default cReason := ' '
	Default cMemo	:= ' '
	
	If !Empty(cProposta)
		If !A600FReson(cReason)
			MsgAlert('Caso informe um motivo, seu código deve ser válido') //"Caso informe um motivo, seu código deve ser válido"
		Else
			If MsgNoYes('Confirma a Reprovação da Proposta?', 'Atenção') //"Confirma a Reprovação da Proposta?" #Atenção

				//ADY 
				aArea 		:= GetArea()
				aAreaADY	:= ADY->( GetArea() )
				Dbselectarea("ADY")
				ADY->( Dbsetorder(1) ) //ADY_FILIAL+ADY_PROPOS
				IF MsSeek(xFilial("ADY")+ cProposta )
					//Não é possivel fazer o update via MVC por causa da validação do modelo que impede ADY_STATUS = Y de ser alterado. 
					ADY->(Reclock( "ADY",.F.) )
						ADY->ADY_STATUS := 'D'
						ADY->ADY_HRREPR := Time()
						ADY->ADY_DTREPR := dDataBase
						ADY->ADY_USREPR := RetCodUsr()
						ADY->ADY_OBSREP := cMemo
						ADY->ADY_MTREPR := cReason
					ADY->(MsUnlock())
					lRet := .T.
					MsgInfo( 'Proposta comercial reprovada com sucesso' ) // #Proposta comercial reprovada com sucesso
								
				EndIf
				RestArea(aAreaADY)
				RestArea(aArea)
								
				aSize(aArea, 0)
				aSize(aAreaADY,0)

				//ZP7
				aArea 		:= GetArea()
				aAreaZP7	:= ZP7->( GetArea() )
				Dbselectarea("ADY")
				ZP7->( Dbsetorder(1) ) //ADY_FILIAL+ADY_PROPOS
				IF MsSeek(xFilial("ADY")+ cProposta+cRevisao )
					//Não é possivel fazer o update via MVC por causa da validação do modelo que impede ADY_STATUS = Y de ser alterado. 
					ZP7->(Reclock( "ZP7",.F.) )
						ZP7->ZP7_STATUS := 'R'
					ZP7->(MsUnlock())
					lRet := .T.
				EndIf
				RestArea(aAreaZP7)
				RestArea(aArea)

								
				aSize(aArea, 0)
				aSize(aAreaZP7,0)

			EndIf
		EndIf
	EndIf

 Return lRet

 Static Function A600FReson( cReason, cReasonDsc)
	Local lRet 			:= .T.
	Local cX5Branch		:= ''
	Default cReason 	:= ''
	Default cReasonDsc	:= ''

	If !Empty(cReason)
		cX5Branch := xFilial("SX5")
		If	!SX5->(MsSeek(cX5Branch+"RZ"+ cReason))
			cReasonDsc := ' '
			lRet := .F.
			MsgAlert('Motivo Não encontrado!') //'Motivo Não encontrado!'
		Else
			cReasonDsc :=  Alltrim ( X5Descri() )
		EndIf
	Else
		cReasonDsc := ' '
	EndIf
 Return lRet



