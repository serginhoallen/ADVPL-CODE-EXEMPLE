#Include "PROTHEUS.CH"
#INCLUDE "rwmake.ch"


#DEFINE MAXGETDAD 4096
#DEFINE MAXSAVERESULT 4096

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  DV_LIBE ³ Autor ³  Eleandro Casagrande  ³ Data ³ Fev/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Liberacao de indenizacoes                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   Data   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DV_LIBE()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Array contendo as Rotinas a executar do programa      ³
	//³ ----------- Elementos contidos por dimensao ------------     ³
	//³ 1. Nome a aparecer no cabecalho                              ³
	//³ 2. Nome da Rotina associada                                  ³
	//³ 3. Usado pela rotina                                         ³
	//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
	//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
	//³    2 - Simplesmente Mostra os Campos                         ³
	//³    3 - Inclui registros no Bancos de Dados                   ³
	//³    4 - Altera o registro corrente                            ³
	//³    5 - Remove o registro corrente do Banco de Dados          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cPerg :=Padr("DV_LIB",Len(SX1->X1_GRUPO))
	_cUsuario := UPPER(ALLTRIM(Substr(cUsername,1,15)))
	
	//definido que não vai mais abrir tela para usuários... deixei apenas para o administrado
	if __CUSERID = '000000' .OR. "SERGIO.KUHN" $ _cUsuario //20180409 - Se for o usuário do Sérgio também irá abrir os parâmetros
		ValidPerg()
		Pergunte(cPerg,.t.)
	Endif
	
	_aArea     := GetArea()
	_cCondicao := ""
	_aIndSZB   := {}
	Private _bFiltraBrw := {|| Nil}
	
	DbSelectArea("SZB")

	_cCondicao  := 'SZB->ZB_FILIAL=="' + xFilial("SZB") + '"'
	//_cCondicao  += '.And. iif(mv_par01==1, SZB->ZB_STATUS=="1", iif(mv_par01==2, ZB_STATUS=="2", (ZB_STATUS$"12") )) '
	//_cCondicao  += '.And. iif(mv_par01==1, SZB->ZB_SITUA=="4", iif(mv_par01==2, ZB_SITUA=="6", (ZB_SITUA$"46") )) '
	if __CUSERID = '000000'
		If mv_par01 == 1 
			_cCondicao  += '.And. SZB->ZB_SITUA == "'+mv_par02+'" '
		Endif
		If !Empty(mv_par03) //20180409
			_cCondicao 	+= ' .And. SZB->ZB_COORDEN == "' + mv_par03 + '" '
		Endif
	Else
		If "SERGIO.KUHN" $ _cUsuario //20180409 - Se for o usuário do Sérgio também irá abrir os parâmetros 
			If mv_par01 == 1 
				_cCondicao  += '.And. SZB->ZB_SITUA == "'+mv_par02+'" '
			Endif
			If !Empty(mv_par03) //20180409
				_cCondicao 	+= ' .And. SZB->ZB_COORDEN == "' + mv_par03 + '" '
			Endif
		EndIf
		//veriricar quais status o usuário poderá visualizar
		_cUsuario := UPPER(ALLTRIM(Substr(cUsername,1,15)))
		_aPerm := U_PerUserInd(_cUsuario)
		
		if Len(_aPerm) == 0 
			msgAlert("Usuário sem permissão de liberação de indenizações","Liberação")
			Return
		Endif
		
		_cCondicao  += ' .And. ('
		For nx := 1 to len(_aPerm)
			_aTemp:= STRTOKARR(Alltrim(_aPerm[nx][2]) , '/')//separa as situações permitidas
			
			For y := 1 to Len(_aTemp)
				_cCondicao  += ' SZB->ZB_SITUA == "'+_aTemp[y]+'"  .or.' 
			Next
					
		Next
		
		if len(_aPerm)>0
			_cCondicao := substr(_cCondicao, 1,Len(_cCondicao)-4)
		Endif
		_cCondicao  += ' ) '
		
	Endif
	 
	
	_bFiltraBrw := {|| FilBrowse("SZB",@_aIndSZB,@_cCondicao) }
	Eval(_bFiltraBrw)
	
	DbSelectArea("SZB")
	
	Private cCadastro := "Liberacao de Indenizacoes"
	Private aRotina :=    { { OemToAnsi("Pesquisar") ,"AxPesqui"    ,0,1} ,;
		{ OemToAnsi("Visualizar") ,"U_DD_VISU"  ,0,2} ,;
		{ OemToAnsi("Liberar")    ,"U_DD_LIBE"  ,0,3} ,;
		{ OemToAnsi("Legenda")    ,"U_DvLegInd" ,0,3} }
		
	//{ OemToAnsi("Parametros") ,"U_DD_PARA"  ,0,5} ,;
	//		{ OemToAnsi("Estornar")   ,"U_DD_ESTO"  ,0,4} ,;
	aCores    := {}
	
	/*AADD(aCores,{"ZB_SITUA='1'"      ,"BR_BRANCO"})       // Aguardando Impressao
	AADD(aCores,{"ZB_SITUA='2'"      ,"BR_MARROM"})       // Recolhe Confere
	AADD(aCores,{"ZB_SITUA='3'"      ,"BR_AMARELO"})       // Aguardando Laudo
	AADD(aCores,{"ZB_SITUA='4'"      ,"BR_LARANJA"})       // Aguardando Liberacao
	AADD(aCores,{"ZB_SITUA='5'"      ,"BR_PRETO"})  // Indenizacao Nao Liberada
	AADD(aCores,{"ZB_SITUA='6'"      ,"ENABLE"})    // Indenizacao Liberada
	AADD(aCores,{"ZB_SITUA='7'"      ,"BR_AZUL"})       // Indenizacao Paga parcial
	AADD(aCores,{"ZB_SITUA='8'"      ,"DISABLE"})       // Indenizacao Paga parcial*/
	
AADD(aCores,{"ZB_SITUA='01'"      ,"BR_BRANCO"})      // Aguardando Impressao
AADD(aCores,{"ZB_SITUA='02'"      ,"BR_MARROM"})      // Recolhe Confere
AADD(aCores,{"ZB_SITUA='03'"      ,"BR_AMARELO"})     // Conferido Logistica                                    
AADD(aCores,{"ZB_SITUA='04'"      ,"PMSEDT4"})     // Liberado para Setor Fiscal
AADD(aCores,{"ZB_SITUA='05'"      ,"PMSEDT3"})     // Aguardando Laudo
AADD(aCores,{"ZB_SITUA='06'"      ,"BR_PINK"})     	  // Aguard. Carta Correcao                                 
AADD(aCores,{"ZB_SITUA='07'"      ,"BR_VIOLETA"})     // Liberado para Analista de Vendas                               
AADD(aCores,{"ZB_SITUA='08'"      ,"BR_LARANJA"})     // Liberado para Coordenador                             
AADD(aCores,{"ZB_SITUA='09'"      ,"BR_CINZA"})     // Liberado para Gerente Comercial                                  
AADD(aCores,{"ZB_SITUA='10'"      ,"BR_AZUL"})        // Liberado para Gerente Geral                                
AADD(aCores,{"ZB_SITUA='11'"      ,"ENABLE"})         // Liberado para Pagamento  
AADD(aCores,{"ZB_SITUA='12'"      ,"DISABLE"})        // Pagamento Total  
AADD(aCores,{"ZB_SITUA='13'"      ,"BR_PRETO"})       // Nao Autorizada pelo Gerente Comercial   
AADD(aCores,{"ZB_SITUA='14'"      ,"BR_CANCEL"})      // Nao Autorizada pelo Gerente Geral
AADD(aCores,{"ZB_SITUA='15'"      ,"SHORTCUTDEL"})      // Indenização Cancelada(Indevida
AADD(aCores,{"ZB_SITUA='90'"      ,"F5_VERM"})      // Baixa por Inatividade
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Endereca para a funcao MBrowse                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SZB")
	DbSetOrder(1)
	DbSeek(xFilial("SZB"))
	mBrowse(06,01,22,75,"SZB",,,,,,aCores)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a Integridade da Rotina                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SZB")
	DbSetOrder(1)
	DbClearFilter()
Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DD_VISU  ³ Autor ³  Eleandro Casagrande  ³ Data ³  Mar/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao das indenizacoes                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DD_VISU                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DD_VISU( cAlias,nReg,nOpc, xParam, lCopia )
	
	Local aArea     := GetArea()
	Local aPosObj   := {}
	Local aObjects  := {}
	Local aSize     := {}
	Local aInfo     := {}
	Local nUsado    := 0
	Local nX        := 0
	Local nOpcA     := 0
	Local nOper     := 0
	Local cCadastro := "Cadastro de Indenizacoes"
	Local lContinua := .T.
	Local oDlg
	Local oGetD
	
	Private aHeader  := {}
	Private aCols    := {}
	Private aTELA[0][0],aGETS[0]
	
	nOper  := aRotina[ nOpc, 4 ]
	Inclui := ( nOper == 3 .And. !lCopia )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa as variaveis da Enchoice                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Inclui
		RegToMemory( "SZB", .T., .F. )
	EndIf
	
	If !Inclui
		If SoftLock("SZB")
			RegToMemory( "SZB", .F., .F. )
		Else
			lContinua := .F.
		EndIf
	EndIf
	
	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Array aHeader.                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SX3")
		DbSetOrder(1)
		DbSeek("SZC")
		Do While !Eof() .And. SX3->X3_ARQUIVO == "SZC"
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_CONTEXT <> "V"
				If Alltrim(SX3->X3_CAMPO)<>"ZC_CODIGO" .And. Alltrim(SX3->X3_CAMPO)<>"ZC_CLIENTE" .And. ;
						Alltrim(SX3->X3_CAMPO)<>"ZC_LOJA"
					AADD(aHeader, {   AllTrim(X3Titulo()),;
						SX3->X3_CAMPO,;
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID,;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_ARQUIVO,;
						SX3->X3_CONTEXT } )
					nUsado++
				Endif
			EndIf
			DbSelectArea("SX3")
			DbSkip()
		Enddo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Array aCols.                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Inclui
			DbSelectArea("SZC")
			DbSetOrder(1)
			DbSeek(xFilial("SZC")+M->ZB_CODIGO)
			Do While !Eof() .And. SZC->ZC_FILIAL == xFilial("SZC") .And.;
					SZC->ZC_CODIGO == M->ZB_CODIGO
				AADD(aCols,Array(nUsado+1))
				For nX := 1 To nUsado
					If ( aHeader[nX,10] !=  "V" )
						aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX,2]))
					Else
						aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
					EndIf
				Next nX
				aCols[Len(aCols)][nUsado+1] := .F.
				DbSelectArea("SZC")
				DbSkip()
			Enddo
		EndIf
		
		If Empty(aCols)
			AADD(aCols,Array(nUsado+1))
			For nX := 1 To nUsado
				//If AllTrim(aHeader[nX,2]) == "Z6_ITEM"
				//       aCols[Len(aCols)][nX] := StrZero(1,Len(SZ6->Z6_ITEM))
				//Else
				aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
				//EndIf
			Next nX
			aCols[Len(aCols)][nUsado+1] := .F.
		EndIf
		
		If lCopia
			M->ZB_CODIGO := CriaVar("ZB_CODIGO",.T.)
		EndIf
		
		DbSelectArea("SZC")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz o calculo automatico de dimensoes de objetos     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSize   := MsAdvSize()
		AADD( aObjects, { 100, 100, .T., .T. } )
		AADD( aObjects, { 200, 200, .T., .T. } )
		aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
		aPosObj := MsObjSize( aInfo, aObjects,.T.)
		
		DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL
		EnChoice( "SZB", nReg, nOpc,,,,,aPosObj[1], , 3, , , , , ,.F. )
		oGetD := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"U_DVCONCLOK()","U_DVCONCTok()","+ZC_ITEM",(nOper==3 .Or. nOper==4),,1,,MAXGETDAD)
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA := 1,If(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End()),nOpcA := 0)},{||oDlg:End()})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina de Gravacao                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcA == 1 .And. nOpc > 2
			Begin Transaction
				MlconGrv(nOpc-2)
				If __lSx8
					ConfirmSx8()
				EndIf
				EvalTrigger()
			End Transaction
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a entrada da Rotina                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If __lSx8
		RollBackSxE()
	EndIf
	
	MsUnLockAll()
	FreeUsedCode()
	
	RestArea(aArea)
Return(nOpcA)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DD_LIBE  ³ Autor ³  Eleandro Casagrande  ³ Data ³  Mar/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Liberacao da indenizacao                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DD_LIBE                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DD_LIBE()
	
	/*_cUser := UPPER(ALLTRIM(Substr(cUsername,1,15))) //TRIM(substr(UPPER(cUsername),7,15))  //2013
	
	if !_cUser $ "SIGA/EROL/JANINE/CESAR/ADMINISTRADOR"
		// se nao for os usuarios acima nao tem permissao
		msgalert("Usuario sem permissao para liberacao!","AVISO")
		return
	endif
	
	//if ZB_STATUS=="2" .AND. SZB->ZB_SALDO == 0
	if ZB_SITUA$"678" .AND. SZB->ZB_SALDO == 0
		msgalert("Indenizacao totalmente paga!","AVISO")
		return
	endif
	
	//if SZB->ZB_STATUS == "2"
	if SZB->ZB_SITUA == "6"
		msgalert("Indenizacao ja' liberada pelo sistema!","AVISO")
		return
	endif
	
	
	// Mostra tela de entrada de dados
	
	_nTotInde := SZB->ZB_TOTAL
	_nSalInde := SZB->ZB_SALDO
	_nVlrLibe := SZB->ZB_VLRLIBE
	@ 200, 100 TO 300, 400 DIALOG oDlg1 TITLE "Liberacao"
	@ 005, 005 Say "Total Indenizacao : "
	@ 020, 005 Say "Saldo Indenizacao : "
	@ 035, 005 Say "Liberar --------> : "
	@ 005, 056 GET _nTotInde PICTURE "999,999,999.99" SIZE 40,20 WHEN .F.
	@ 020, 056 GET _nSalInde PICTURE "999,999,999.99" SIZE 40,20 WHEN .F.
	@ 035, 056 GET _nVlrLibe PICTURE "999,999,999.99" SIZE 40,20
	@ 017, 110 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
	ACTIVATE DIALOG oDlg1 CENTERED
	
	if _nVLrLibe <= 0 .or. _nVlrLibe > _nTotInde
		msgalert("O valor informado nao e valido !","Aviso!")
		return
	endif
	*/
	
	_cUser := UPPER(ALLTRIM(Substr(cUsername,1,15)))
	
	If !U_UserAlt(_cUser, SZB->ZB_SITUA, ) // função que retorna se o usuário pode alterar a partir do status atual do item
		//msgalert("Usuario sem permissao para alterar situação da indenização!","AVISO")
		return
	Endif
	
	
	//Coloca a situaçaõ original e a nova
	_cNovaSit := "  "
	_cDescSit := Space(30)
	@ 200, 100 TO 300, 400 DIALOG oDlg1 TITLE "Liberacao"
	@ 005, 005 Say "Situção atual:   "+ SZB->ZB_SITUA +"   " +FBuscaCpo("SX5",1,XFILIAL("SX5")+"XV"+SZB->ZB_SITUA, "X5_DESCRI")
	@ 015, 005 Say "Nova: "
	@ 015, 030 GET _cNovaSit SIZE 15,20 F3 "XV" 
	@ 030, 120 BMPBUTTON TYPE 1 ACTION OK_Libe(oDlg1)
	ACTIVATE DIALOG oDlg1 CENTERED
	
	
Return

Static Function OK_libe(oDlg)

	Local _cNota := ""
	Local _cMoti := "" //20180104
	Local _cObs	 := "" //20180409
	if U_UserAlt(_cUser, SZB->ZB_SITUA, _cNovaSit)
		Close(oDlg)	
		dbselectarea("SZB")
		reclock("SZB",.F.)
		
		If _cNovaSit == '01' //20180409
			//20180409 - Quando for tentado altera a indenização o status 01 pela terceira vez deverá exibir tela de para preencher com as observações.
			_cObs := U__Get("Observação:", ;
			"C", ;
			200, ;
			"", ;
			"SZB", ;
			Space(200),;
			"Observação")
			If !Empty(SZB->ZB_OBSINT)
				SZB->ZB_OBSINT += _cObs
			Else
				SZB->ZB_OBSINT := _cObs
			EndIf			
			
			If __CUSERID <> '000000' //20180510
				If !AguardImp(SZB->ZB_CODIGO,_cNovaSit)			
					msunlock()
					Return
				EndIf			 
			EndIf
		EndIf
		
		SZB->ZB_SITUA    := _cNovaSit       
		If _cNovaSit == '11' // se liberado para pagamento
			SZB->ZB_VLRLIBE   :=  SZB->ZB_TOTAL
			SZB->ZB_SALDO     :=  SZB->ZB_TOTAL
			
			/*20180419 - Removido, só aparecerá essa mensagem quando o usuário FISCAL alterar para o status 07
			//20160128
			If MsgYesNo("Indenização possui nota fiscal?", "Indenização")
		
				//20170413 - Criar campo para informar o numero da nota.
				_cNota := U__Get("Nota fiscal:", ;
				"C", ;
				TamSX3("ZB_NOTA")[1], ;
				"@!", ;
				"SZB", ;
				Space(TamSX3("ZB_NOTA")[1])	,;
				"Nota Fiscal")
				SZB->ZB_NOTA = _cNota		
			Endif
			*/
			//20180104
			DbSelectArea("SZC")
			DbSeek(xFilial("SZC")+SZB->ZB_CODIGO)
			_cMoti := FBuscaCpo("SZ4",1,xFilial("SZ4")+SZC->ZC_MOTIND,"Z4_DESCRI") 
			
			
			if !Empty(_cNota)
				If SZB->ZB_VLRLIBE < 50
					SZB->ZB_TIPO = '03'
				Else
					SZB->ZB_TIPO = '05'
				Endif
			Else
				If "ACAO GIRO RAPIDO" $ _cMoti //20180104 - Quando for ação de giro rápido sempre irá assumir o Tipo 01, no caso de não ter nota
					SZB->ZB_TIPO := '01'
				Else
					If SZB->ZB_VLRLIBE < 50
						SZB->ZB_TIPO = '01'
					Else
						SZB->ZB_TIPO = '05'
					Endif
				EndIf
			Endif
		Endif
			
		If _cNovaSit $ "13/14/15" //20151105 - se for negada a indenização, deve informar o motivo
			_MotNega := SZB->ZB_MOTNAO
		
			@000, 000 TO 280, 500 DIALOG oDlg2 TITLE "Motivo"
			@ 005, 010 Say "Motivo Não Autorização"
			TMultiGet():New( 020,010,{|u| If(PCount()>0,_MotNega:=u,_MotNega)},oDlg2,210,80,,.T.,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,, )
			@ 120, 200 BMPBUTTON TYPE 1 ACTION oDlg2:END()
			ACTIVATE DIALOG oDlg2 CENTERED
		
			SZB->ZB_MOTNAO := _MotNega
			
		Endif
		
		If (_cNovaSit == '07' .AND. UPPER(_cUsuario) == 'FISCAL') // 20180222 - Quando o usuário FISCAL altera para situação 07, aparecerá a tela para vínculo de Nota Fiscal
			If MsgYesNo("Indenização possui nota fiscal?", "Indenização")
		
				//20170413 - Criado para informar o numero da nota.
				_cNota := U__Get("Nota fiscal:", ;
				"C", ;
				TamSX3("ZB_NOTA")[1], ;
				"@!", ;
				"SZB", ;
				Space(TamSX3("ZB_NOTA")[1])	,;
				"Nota Fiscal")
				SZB->ZB_NOTA := _cNota		
			Endif
		EndIf

		If (_cNovaSit == '09' .AND. UPPER(_cUsuario) == "SERGIO.KUHN" ) 
			//20180409 - Quando o usuário SERGIO.KUHN voltar para o status 09 deverá exibir tela de para preencher com as observações.
			_cObs := U__Get("Observação:", ;
			"C", ;
			200, ;
			"", ;
			"SZB", ;
			Space(200),;
			"Observação")
			If !Empty(SZB->ZB_OBSINT)
				SZB->ZB_OBSINT += _cObs
			Else
				SZB->ZB_OBSINT := _cObs
			EndIf
		EndIf
		
		msunlock()
		
		U_AltSituaInd(SZB->ZB_CODIGO, SZB->ZB_SITUA )
		
	endif
	
Return




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DD_ESTO  ³ Autor ³  Eleandro Casagrande  ³ Data ³  Mar/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Estorno da liberacao de indenizacao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DD_ESTO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function DD_ESTO()
	
	_cUser := UPPER(ALLTRIM(Substr(cUsername,1,15)))//TRIM(substr(UPPER(cUsername),7,15))  //2013
	
	if !_cUser $ "SIGA/EROL/GIOVANI"
		// se nao for os usuarios acima nao tem permissao
		msgalert("Usuario sem permissao para estornar liberacao!","AVISO")
		return
	endif
	
	//if SZB->ZB_STATUS == "1"
	if SZB->ZB_SITUA < "5"
		msgalert("Indenizacao nao liberada, impossivel estornar!","AVISO")
		return
	endif
	
	dbselectarea("SZD")
	dbsetorder(1)
	if dbseek(xFilial("SZD")+SZB->ZB_CODIGO)
		msgalert("Existe(m) pagamento(s) para esta indenizacao!","AVISO")
		return
	endif
	dbselectarea("SZB")
	
	
	// Mostra tela de entrada de dados
	_nTotInde := SZB->ZB_TOTAL
	_nSalInde := SZB->ZB_SALDO
	_nVlrLibe := SZB->ZB_VLRLIBE
	@ 200, 100 TO 300, 400 DIALOG oDlg1 TITLE "Estorno da Liberacao"
	@ 005, 005 Say "Total Indenizacao : "
	@ 020, 005 Say "Saldo Indenizacao : "
	@ 035, 005 Say "Valor Original ---> "
	@ 005, 056 GET _nTotInde PICTURE "999,999,999.99" SIZE 40,20 WHEN .F.
	@ 020, 056 GET _nSalInde PICTURE "999,999,999.99" SIZE 40,20 WHEN .F.
	@ 035, 056 GET _nTotInde PICTURE "999,999,999.99" SIZE 40,20 WHEN .F.
	@ 017, 110 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
	ACTIVATE DIALOG oDlg1 CENTERED
	
	if msgbox("Confirma estorno da liberacao ?","Atencao","YESNO")
		dbselectarea("SZB")
		reclock("SZB",.F.)
		//SZB->ZB_STATUS    := "1"
		SZB->ZB_SITUA    := "4"
		SZB->ZB_VLRLIBE   := 0
		SZB->ZB_SALDO     := 0
		SZB->ZB_VLRDESC   := 0
		msunlock()
	endif
	
Return

User Function DD_PARA()

	cPerg :=Padr("DV_LIB",Len(SX1->X1_GRUPO))
	ValidPerg()
	Pergunte(cPerg,.t.)
	
	_aIndSZB   := {}
	Private _bFiltraBrw := {|| Nil}
	
	DbSelectArea("SZB")

	_cCondicao  := 'SZB->ZB_FILIAL=="' + xFilial("SZB") + '"'
	If mv_par01 == 1
		_cCondicao  += '.And. SZB->ZB_SITUA == "'+mv_par02+'" '
	Endif
	
	
	_bFiltraBrw := {|| FilBrowse("SZB",@_aIndSZB,@_cCondicao) }
	Eval(_bFiltraBrw)
	
	
	oObjBrow := GetObjBrow() //Obtém o ultimo Objeto Browse
	oObjBrow:ResetLen()
	oObjBrow:GoTop() 
	oObjBrow:Refresh()



Return


User function UserAlt(_cUsuario, _cSituaAnt, _cNovaSitua)
	
	Local _lDe := .F.
	Local _lRet := .F.
	Local _aPerm := {}
	
	/*Local DW_LIBE01 := Alltrim(GetMV("DW_LIBE01")) //Diogo	Sergio	jessica	Faturamento
	Local DW_LIBE02 := Alltrim(GetMV("DW_LIBE02")) //Rudi	
	Local DW_LIBE03 := Alltrim(GetMV("DW_LIBE03")) //Claudiomiro
	Local DW_LIBE04 := Alltrim(GetMV("DW_LIBE04")) //Elano
	Local DW_LIBE05 := Alltrim(GetMV("DW_LIBE05")) //Alexandre Cavinato	Josmar	Antonio	Leonardo	ageu
	Local DW_LIBE06 := Alltrim(GetMV("DW_LIBE06")) //Ageu
	Local DW_LIBE07 := Alltrim(GetMV("DW_LIBE07")) //Sergio*/
	
	if UPPER(_cUsuario) == 'ADMINISTRADOR' // administrador, pode alterar para todas 
		return .T. 
	Endif
	
	_aPerm := U_PerUserInd(_cUsuario)
	
	//If Len(_aPerm) >0
	//	MsgAlert("Seu usuário não tem permissão para alterar a situação atual da indenização","Permissão")
		//return _lRet
	//Endif
	
	If _cNovaSitua == Nil
		_lDe := .T.
	Endif	

	For nx := 1 to Len(_aPerm)
		if _cSituaAnt $ _aPerm[nx][2]
			if _lDe
				_lRet := .T.
			Else
				if _cNovaSitua $ _aPerm[nx][3] 
					_lRet := .T.
				Endif
			Endif
		Endif
	Next
	
	
	If !_lRet
		MsgAlert("Seu usuário não tem permissão para alterar a situação atual da indenização","Permissão")
	Endif
	
	
Return _lRet



User function PerUserInd(_cUsuario)
	
	Local _aPerm := {}
	Local _aRegra := {}
	
	//parametros
	DbSelectArea("SX6")
	If DbSeek(xFilial("SX6")+"DW_LIBE")
		While !Eof() .and. LEFT(SX6->X6_VAR,7) == "DW_LIBE" 
			If _cUsuario $ SX6->X6_CONTEUD
				AADD(_aPerm,{Substr(SX6->X6_VAR, 8,2), "", ""}) 	
			Endif
			DbSkip()
		ENddo
	Endif	
	
	If Len(_aPerm) == 0
		Return _aPerm
	Endif
	
	//pesquisa regras 
	DbSelectArea("SX5")
   	DbSetOrder(1)
   	If DbSeek(xFilial("SX5")+"XZ")
   		While !Eof() .and. SX5->X5_TABELA = "XZ"
   			_aTmp := STRTOKARR(Alltrim(SX5->X5_DESCRI) , '-')
   			 
   			AADD(_aRegra , {  alltrim(SX5->X5_CHAVE), _aTmp[1], _aTmp[2]  })// todas as regras em array
			 		  		
   			DbSkip()
   		Enddo
   	Endif
   	
   	
   	//compara usuários
   	For nx=1 to len(_aPerm) 
   		//busca quais são as regras para o usuário
   		For ny := 1 to Len(_aRegra)
   			
   			If _aPerm[nx][1] == _aRegra[ny][1]
	   			_aPerm[nx][2] := _aRegra[ny][2]
	   			_aPerm[nx][3] := _aRegra[ny][3]
	   			
	   		Endif
	   		
   		Next
   	Next	
   	
   	
Return _aPerm

Static Function AguardImp(cInde,cStatus)
	Local _Ret := .T.
	
	cQuery	:= " SELECT ZZK_STATUS FROM " + RetSQLName("ZZK")
	cQuery	+= " WHERE D_E_L_E_T_ = '' "
	cQuery	+= "   AND ZZK_STATUS = '" + cStatus + "' "
  	cQuery	+= "   AND ZZK_CODIGO = '" + cInde + "' "
  	
	_aRetQry:= U_Qry2Array (cQuery)
	
	If Len(_aRetQry) > 3
		MsgAlert("Não é possível voltar o status da indenização " + cInde + " para Aguardando Impressão novamente!","Aviso") 
		_Ret := .F.
	EndIf

Return _Ret


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Perguntas no SX1                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
***************************
static Function ValidPerg
	***************************
	cAlias := Alias()
	aRegs  :={}
	
	// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
	//AADD(aRegs,{cPerg,"01","Considera Indeniz. ?","Considera indeniz. ?","Considera indeniz. ?","mv_ch1","N",01,0,0,"C","","mv_par01","Aguard. Liber.","","","","","Liberadas","","","","","Todas","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"01","Considera Indeniz. ?","Considera indeniz. ?","Considera indeniz. ?","mv_ch1","N",01,0,0,"C","","mv_par01","Especifica","","","","","Todas","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Indenizacao        ?","Indenizacao        ?","Indenizacao        ?","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","XV",""})
	//AADD(aRegs,{cPerg,"03","Coordernador       ?","Coordernador       ?","Coordernador       ?","mv_ch3","C",03,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA3IND",""}) //20180409
	
	DbSelectArea("SX1")
	DbSetOrder(1)
	For i:=1 to Len(aRegs)
		If !DbSeek(cPerg+aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j<=Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			MsUnlock()
		Endif
	Next
	DbSelectArea(cAlias)
	
Return
