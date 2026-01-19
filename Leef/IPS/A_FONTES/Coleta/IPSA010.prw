#Include "Protheus.ch"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ IPSA010  ³ Autor ³ Jeferson Dambros      ³ Data ³ Nov/2013 ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro Disque coleta                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_IPSA010()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico IPS                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function IPSA010()

	Local aCores 		:= {}

	Private cPerg		:= ""
	Private cFiltro		:= ""
	Private cCadastro	:= "Disque coleta"
	Private aRotina		:= MenuDef()
	
	aAdd( aCores, { "ZZL_STATUS = '1'"	, "BR_VERMELHO"	} )
	aAdd( aCores, { "ZZL_STATUS = '2'"	, "BR_AMARELO"		} ) 
	aAdd( aCores, { "ZZL_STATUS = '3'"	, "BR_VERDE" 		} )
	
	CriaSX1()
	
	SetKey(VK_F10,{|x| MsAguarde({|| u_IPSF150()},"Aguarde","Processando...",.F.)})
	
	SetKey(VK_F12,{|x| MudaFiltro() })
	
	Pergunte(cPerg,.F.)                       
	
	If MV_PAR01 = 1
		cFiltro := "ZZL_STATUS <> ''" 	//-- 1 Todas
	ElseIf MV_PAR01 = 2
		cFiltro := "ZZL_STATUS = '1'"	//-- 2 Somente Aberta
	ElseIf MV_PAR01 = 3                   
	 	cFiltro := "ZZL_STATUS = '2'"	//-- 3 Somente Andamento	
	ElseIf MV_PAR01 = 4                  
	 	cFiltro := "ZZL_STATUS = '3'"	//-- 4 Somente Encerrada
	EndIf
	
	If MV_PAR02 == 1
		cFiltro += " AND ZZL_MSBLQL = '2'"
	EndIf 

	dbSelectArea("ZZL")
	dbSetOrder(1)

    mBrowse( 6, 1, 22, 75, "ZZL",,,,,, aCores,,,,,,,, cFiltro ) 

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SA010ROT  ³ Autor ³ Jeferson Dambros      ³ Data ³ Nov/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Botao Incluir, alterar e excluir.                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function SA010ROT(cAlias, nReg, nOpc)

	If nOpc == 3
	
		nOpcOK := AxInclui(cAlias, nReg, nOpc,,,, ".T." )

		If nOpcOK == 1
		    GrvTelFor( ZZL->ZZL_FORNEC , ZZL->ZZL_LOJFOR , ZZL->ZZL_DDD , ZZL->ZZL_TEL )
		EndIf				
		
	ElseIf nOpc == 4
	
		If ZZL->ZZL_STATUS <> "3" .And. ZZL->ZZL_MSBLQL <> "1" //3=Encerrada E 1=Bloqueado
		
			nOpcOk := AxAltera(cAlias, nReg, nOpc,,,,,".T.")

			If nOpcOK == 1
			    GrvTelFor( ZZL->ZZL_FORNEC , ZZL->ZZL_LOJFOR , ZZL->ZZL_DDD , ZZL->ZZL_TEL )
			EndIf				
				
		Else
			Aviso("Atenção","Verifique o Status, ou registro pode estar bloqueado!",{"Ok"})				
		EndIf
	
	ElseIf nOpc == 5	
	
		If AxVisual( cAlias, nReg, 2 ) = 1
			
			dbSelectArea("ZZL")
			dbSetOrder(1)
			RecLock("ZZL",.F.)
				ZZL->ZZL_MSBLQL := "1" //1 = Bloqueado
			MsUnLock()
			
		EndIf
	EndIf



	
Return

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GrvTelFor  ³ Autor ³ Fernando Mazzarolo  ³ Data ³ mai/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Grava Telefone do Fornecedor se diferente                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/ 

Static Function GrvTelFor( _cFORNEC , _cLOJFOR , _cDDD , _cTEL ) 

	Local aArea := GetArea()
	
	DbSelectArea("SA2")
	DbSetOrder(1)
	If DbSeek( xFilial("SA2") + _cFORNEC + _cLOJFOR )
	
		If !Empty(_cTEL) .And. ( ( SA2->A2_DDD <> _cDDD ) .Or. ( SA2->A2_TEL <> _cTel ) )
		
			RecLock("SA2",.F.)
			SA2->A2_DDD := _cDDD
			SA2->A2_TEL := _cTel
			MsUnLock()          
			
	    EndIf
	EndIf	
    
	RestArea( aArea )
	
Return



/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SA010AND  ³ Autor ³ Jeferson Dambros      ³ Data ³ Nov/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Botao Andamento                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function SA010AND()

	Local oDlg
	Local oGetCol		
	Local oGetPla
	Local oGetDPla
	Local oGetMot
	Local oGetLjMot
	Local oGetDMot
	
	Local cGetPla	:= Space(TamSX3("ZZL_PLACA")[1])
	Local cGetDPla	:= Space(TamSX3("DA3_DESC")[1])
	Local cGetMot	:= Space(TamSX3("ZZL_CODMOT")[1])
	Local cGetLjMot	:= Space(TamSX3("ZZL_LOJMOT")[1])
	Local cGetDMot	:= Space(TamSX3("A2_NOME")[1])
	
	Local lOk		:= .F.
	
	
	If ZZL->ZZL_STATUS <> '1' .Or. ZZL->ZZL_MSBLQL = "1" //1=Aberta ou 1=Bloqueado
		Aviso("Atenção","Verifique o Status, ou registro pode estar bloqueado!",{"Ok"})
		Return
	EndIf
	
	SA2->( dbSetOrder(1) )
	DA3->( dbSetOrder(1) )
	
	dbSelectArea("ZZL")	
	
	oDlg := TDialog():New(000,000,300,425,"Andamento",,,,,CLR_BLACK,CLR_WHITE,,oMainWnd,.T.)
	
		@ 005,005 TO 145,210 LABEL "" PIXEL OF oDlg
		
		@ 015,010 SAY "Coleta" 		SIZE 030,010 PIXEL OF oDlg
		@ 025,010 MSGET oGetCol	VAR ZZL->ZZL_COLETA 	WHEN .F.	SIZE 040,010 PIXEL OF oDlg
		
		@ 055,010 SAY "Placa" 		SIZE 030,010 PIXEL OF oDlg
		
		@ 065,010 MSGET oGetPla 	VAR cGetPla 	F3 "DA3";
									PICTURE "@!";
									VALID( If( !Empty(cGetPla),;
												If( ExistCpo("DA3",cGetPla,3),;
											   		( DA3->(dbSeek(xFilial("DA3")+cGetPla)), cGetDPla := DA3->DA3_DESC, cGetMot := DA3->DA3_MOTORI,.T.),;
											   		.F.),;
											 .T.) );
									WHEN .T.;
									SIZE 050,010 PIXEL OF oDlg
									
		@ 065,070 MSGET oGetDPla	VAR cGetDPla 	WHEN .F.	SIZE 125,010 PIXEL OF oDlg
		
		@ 085,010 SAY "Cd Motorista" 			SIZE 035,010 PIXEL OF oDlg
		
		@ 085,070 SAY "Lj Motorista"			SIZE 035,010 PIXEL OF oDlg
		
		@ 095,010 MSGET oGetMot VAR cGetMot		F3 "FORIPS";
													PICTURE "@!"; 	
													VALID( If( !Empty(cGetMot),;
																If( ExistCpo("SA2",cGetMot,1),;
													           		( SA2->(dbSeek(xFilial("SA2")+cGetMot)), (cGetDMot := SA2->A2_NOME, cGetLjMot := SA2->A2_LOJA), .T.),;
													        		.F.),;
													        .T.) );
													WHEN .T.;
													SIZE 050,010 PIXEL OF oDlg
		
		@ 095,070 MSGET oGetLjMot VAR cGetLjMot		PICTURE "@!"; 	
													WHEN .T.;
													SIZE 020,010 PIXEL OF oDlg
		
		@ 095,100 MSGET oGetDMot VAR cGetDMot 	WHEN .F.	SIZE 095,010 PIXEL OF oDlg
		
		@ 120,020 BUTTON "Ok" 					ACTION ( If( Empty(cGetPla) .Or.;
															 Empty(cGetMot) .Or.;
															 Empty(cGetLjMot) .Or.;
															 !DA3->(dbSeek(xFilial("DA3")+cGetPla)) .Or.;
															 !SA2->(dbSeek(xFilial("SA2")+cGetMot+cGetLjMot)),;
						  										(Alert("Campos obrigatórios não informados!"),.F.),;
						   										(lOk := .T.,oDlg:End())) );
													SIZE 040,015 PIXEL OF oDlg
													
		@ 120,070 BUTTON "Cancelar" 				ACTION( lOk := .F., oDlg:End() ) SIZE 040,015 PIXEL OF oDlg

	oDlg:Activate(,,,.T.,,,)
	
	If lOk
			
		dbSelectArea("ZZL")
		dbSetOrder(1)
		RecLock("ZZL",.F.)
			ZZL->ZZL_STATUS := "2" //2 = Andamento
			ZZL->ZZL_CODMOT := cGetMot
			ZZL->ZZL_LOJMOT := cGetLjMot
			ZZL->ZZL_PLACA  := cGetPla
			ZZL->ZZL_NOMMOT := cGetDMot
		MsUnLock()
					
	EndIf
	
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SA010ENC  ³ Autor ³ Jeferson Dambros      ³ Data ³ Fev/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Botao Encerrar                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function SA010ENC()

	If ZZL->ZZL_STATUS != "2" .Or. ZZL->ZZL_MSBLQL = "1" //2=Andamento ou 1=Bloqueado
        
		Aviso("Atenção","Verifique o Status, ou registro pode estar bloqueado!",{"Ok"})
		Return
		
	EndIf

	If Iw_MsgBox("Confirma o encerramento?"+ CRLF +"Coleta: "+ ZZL->ZZL_COLETA,"Atenção","YESNO")
	
		dbSelectArea("ZZL")
		dbSetOrder(1)	
		
		RecLock("ZZL",.F.)
			ZZL->ZZL_STATUS := "3"//3=Encerrada
		MsUnLock()
	
	EndIf	

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MudaFiltro³ Autor ³ Jeferson Dambros      ³ Data ³ Jan/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Alterar o filtro do browse.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function MudaFiltro()
	
	Local oBrowse

	
	If Pergunte(cPerg,.T.)  

		If MV_PAR01 = 1
			cFiltro := "ZZL_STATUS <> ''"
		ElseIf MV_PAR01 = 2
			cFiltro := "ZZL_STATUS = '1'"
		ElseIf MV_PAR01 = 3                   
		 	cFiltro := "ZZL_STATUS = '2'"	
		ElseIf MV_PAR01 = 4                   
		 	cFiltro := "ZZL_STATUS = '3'"
		EndIf
		
		If MV_PAR02 = 1
			cFiltro += " AND ZZL_MSBLQL = '2'"
		EndIf 
		
		oBrowse := GetObjBrow() //Obtem o ultimo Objeto Browse

		SetMBTopFilter("ZZL", cFiltro, .T.)// Atualiza as informacoes do browse

		oBrowse:ResetLen()
		oBrowse:Gotop()
		oBrowse:Refresh()
		
	EndIf
	
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³CriaSx1   ³ Autor ³ Jeferson Dambros      ³ Data ³ Jan/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criar o grupo de perguntas.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function CriaSx1()

	Local aP		:= {}
	Local nI		:= 0
	Local cSeq	:= ""
	Local cMvCh	:= ""
	Local cMvPar	:= ""
	Local aHelp	:= {}
	
	
	cPerg	:= PadR("IPSA010A",Len(SX1->X1_GRUPO))
	
	/*
	Parametros da funcao padrao
	---------------------------
	PutSX1(cGrupo,;
	       cOrdem,;
	       cPergunt,cPerSpa,cPerEng,;
	       cVar,;
	       cTipo,;
	       nTamanho,;
	       nDecimal,;
	       nPresel,;
	       cGSC,;
	       cValid,;
	       cF3,;
	       cGrpSxg,;
	       cPyme,;
	       cVar01,;
	       cDef01,cDefSpa1,cDefEng1,;
	       cCnt01,;
	       cDef02,cDefSpa2,cDefEng2,;
	       cDef03,cDefSpa3,cDefEng3,;
	       cDef04,cDefSpa4,cDefEng4,;
	       cDef05,cDefSpa5,cDefEng5,;
	       aHelpPor,aHelpEng,aHelpSpa,;
	       cHelp)
	*/
	
	//				Texto Pergunta		Tipo 	Tam 		Dec  	G=get ou C=Choice  	Val   	F3		Def01 	     Def02 	     Def03       Def04 Def05
	aAdd(aP,{	"Exibir Coleta ?",		"N",	01,			0,		"C",					"",		"",		"Todas", "Aberta", "Andamento", "Encerrada", ""})
	aAdd(aP,{	"Exibir Excluidos ?",	"N",	01,			0,		"C",					"",		"",		"Nao", 		 "Sim", 			"", 		  "", ""})
	
    //           012345678912345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890 
    //                    1         2         3         4         5         6         7         8         9        10        11        12   
	aAdd(aHelp,{"Filtra o browse conforme opcao:","Todas","Status(1) = Aberta","Status(2) = Andamento","Status(3) = Encerrada"})
	aAdd(aHelp,{"Permitir visualizar registros excluidos"})
	
	For nI := 1 To Len(aP)
	
		cSeq	:= StrZero(nI,2,0)
		cMvPar	:= "mv_par"+cSeq
		cMvCh	:= "mv_ch"+IIF(nI<=9,Chr(nI+48),Chr(nI+87))
		
		PutSx1(cPerg,;
		cSeq,;
		aP[nI,1],aP[nI,1],aP[nI,1],;
		cMvCh,;
		aP[nI,2],;
		aP[nI,3],;
		aP[nI,4],;
		1,;
		aP[nI,5],;
		aP[nI,6],;
		aP[nI,7],;
		"",;
		"",;
		cMvPar,;
		aP[nI,8],aP[nI,8],aP[nI,8],;
		"",;
		aP[nI,9],aP[nI,9],aP[nI,9],;
		aP[nI,10],aP[nI,10],aP[nI,10],;
		aP[nI,11],aP[nI,11],aP[nI,11],;
		aP[nI,12],aP[nI,12],aP[nI,12],;
		aHelp[nI],;
		{},;
		{},;
		"")
		
	Next nI
      
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Jeferson Dambros      ³ Data ³ Nov/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

	Local aRotina := {}
	
	
	aAdd( aRotina, { OemToAnsi("Pesquisar") 			, "AxPesqui"  		, 0 , 1	} )
	aAdd( aRotina, { OemToAnsi("Visualizar")			, "AxVisual" 		, 0 , 2	} )
	aAdd( aRotina, { OemToAnsi("Incluir")				, "u_SA010ROT"		, 0 , 3	} )
	aAdd( aRotina, { OemToAnsi("Alterar")				, "u_SA010ROT"		, 0 , 4	} )
	aAdd( aRotina, { OemToAnsi("Excluir")				, "u_SA010ROT"		, 0 , 5	} )
	aAdd( aRotina, { OemToAnsi("Andamento")				, "u_SA010AND"		, 0 , 4	} )
	aAdd( aRotina, { OemToAnsi("Encerrar")				, "u_SA010ENC"		, 0 , 4	} )
	aAdd( aRotina, { OemToAnsi("Atual. Status(F10)")	, "MsAguarde({|| u_IPSF150() },'Aguarde','Processando...',.F.)", 0 , 4	} )
	aAdd( aRotina, { OemToAnsi("Legenda")				, "u_SA010LEG"		, 0 , 7	} )

Return(aRotina)


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SA010LEG  ³ Autor ³ Jeferson Dambros      ³ Data ³ Nov/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function SA010LEG()

	Local aLegenda := {}
	
	
	aAdd(aLegenda, { "BR_VERMELHO"	, "1 = Aberta"		}) 	
	aAdd(aLegenda, { "BR_AMARELO"	, "2 = Andamento"	}) 
	aAdd(aLegenda, { "BR_VERDE"		, "3 = Encerrada"	})

	BrwLegenda(cCadastro, "Situação",  aLegenda)
	
Return