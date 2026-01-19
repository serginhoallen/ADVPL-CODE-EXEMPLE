#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³U_CPZA010 ³ Autor ³ Expedito Mendonca Jr  ³ Data ³19/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de movimentacao da Radiografia Industrial           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_CPZA010()   					                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico para o cliente Capaz                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function CPZA010()
Private cCadastro	:= OemToAnsi("Radiografia Industrial")
Private aRotina	:= {	{ OemToAnsi('Pesquisar')  ,'AxPesqui'  ,0,1},;
						{ OemToAnsi("Visualizar") ,'U_C010Mnt',0,2},;
						{ OemToAnsi("Incluir")    ,'U_C010Mnt',0,3},;
						{ OemToAnsi("Alterar")    ,'U_C010Mnt',0,4},;
						{ OemToAnsi("Excluir")    ,'U_C010Mnt',0,5},;
						{ OemToAnsi("Etiqueta")   ,'U_CPZR010',0,6},;
						{ OemToAnsi("Capa")       ,'U_CPZR020',0,7}	,;
						{ OemToAnsi("Relatório")  ,'U_CPZR030',0,8}	 }					
						
								
dbSelectArea("SZ1")
dbSetOrder(1)		// Z1_FILIAL+Z1_NOTE+Z1_NUM
                            
mBrowse( 6,1,22,75,'SZ1')

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³U_C010MNT ³ Autor ³ Expedito Mendonca Jr  ³ Data ³19/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao no cadastro de radiografia industrial           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_C010MNT(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function C010Mnt( cAlias, nReg, nOpcx )
//-- Genericas
Local nCntFor	:= 0
//-- EnchoiceBar
Local aVisual	:= {}
Local aAltera	:= {}
Local aButtons	:= {}
Local nOpca		:= 0
Local oEnch
//-- Dialog
Local oDlgEsp
//-- GetDados
Local aNoFields	:= {}
Local aYesFields:= {}
//-- Controle de dimensoes de objetos
Local aObjects	:= {}
Local aInfo		:= {}

Local nUsado    := 0
Local nRecno

//-- EnchoiceBar
Private aTela[0][0]
Private aGets[0]
//-- GetDados
Private aHeader	:= {}
Private aCols	:= {}
Private oGetD

Private aPosObj:= {}                             
Private lSZ2Autom
                                                                          
// Adiciona botoes
aAdd( aButtons , { "NOTE" , { || C010AP() } , "Adicionar programação" } )

//-- Campos que nao aparecerao na GetDados (Itens)
aAdd( aNoFields, 'Z2_NUM')
aAdd( aNoFields, 'Z2_NOTE')

//-- Configura variaveis da Enchoice (Cabecalho)
RegToMemory( cAlias, nOpcx==3 , .F. )

//-- Configura variaveis da GetDados (Itens)
dbSelectArea("SX3")
dbSetOrder(1)	 // X3_ARQUIVO
dbSeek("SZ2")
Do While ( !Eof() .And. SX3->X3_ARQUIVO == "SZ2" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )	
		If aScan(aNoFields, AllTrim(SX3->X3_CAMPO)) = 0
			nUsado++
			aAdd(aHeader,{ TRIM(X3Titulo()),;
							TRIM(SX3->X3_CAMPO),;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_ARQUIVO,;
							SX3->X3_CONTEXT } )
		EndIf
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo
       
// Carrega os dados para o aCols                 
lSZ2Autom := .F.
n := 0		// Variavel publica que itenfica a linha na qual o usuario esta posicionado na GetDados
dbSelectArea('SZ2')
dbGoTo(Lastrec()+1)

// Preenche primeiro um array com um conteudo padrao vazio
aColsPad := {}
For nCntFor := 1 To nUsado
	If ( aHeader[nCntFor][10] != "V" )
		aAdd( aColsPad , FieldGet(FieldPos(aHeader[nCntFor][2])) )
	Else
		aAdd( aColsPad , "" )
	EndIf
Next nCntFor

// Agora preenche o aCols  
dbSelectArea('SZ2')
dbSetOrder(1)	// Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
dbSeek(xFilial("SZ2")+M->Z1_NOTE+M->Z1_NUM,.F.) 
Do While SZ2->Z2_FILIAL+SZ2->Z2_NOTE+SZ2->Z2_NUM == xFilial("SZ2")+M->Z1_NOTE+M->Z1_NUM .and. !Eof()
	n++
	aAdd(aCols,Array(nUsado+1))
	For nCntFor := 1 To nUsado
		If ( aHeader[nCntFor][10] != "V" )
			aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
		Else
			aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor][2])
		EndIf
	Next nCntFor
	aCols[Len(aCols)][Len(aHeader)+1] := .F.
	dbSkip()
EndDo
n:=1            
lSZ2Autom := .T.
    
//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 100, 050, .T., .T. } )
AAdd( aObjects, { 100, 050, .T., .T. } )
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

//-- Monta a tela
DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
	//-- Monta a enchoice.
	oEnch		:= MsMGet():New( cAlias, nReg, nOpcx,,,, aVisual, aPosObj[1],, 3,,,,,,.T. )
	//        MsGetDados(                      nT ,                  nL,                 nB,                  nR,    nOpc,     cLinhaOk,      cTudoOk,cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
	oGetD := MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], nOpcx,'U_C010L','U_C010T',"+Z2_ITEM",(nOpcx==3 .OR. nOpcx==4),       ,       ,      ,    ,       ,         ,       ,     ,    )
ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||nOpca:=1, If( oGetD:TudoOk(),oDlgEsp:End(),nOpca := 0)},{||oDlgEsp:End()},, aButtons ) 

If nOpcx != 2 	// Nao eh visualizacao
	If nOpcA == 1	// Usuario confirmou (clicou em Ok)
		// Grava as amarracoes
		C010Grv( nOpcx )	
		If __lSX8
			ConfirmSX8()
		EndIf	
	Else	
		If __lSX8
			RollbackSX8()
		EndIf		
	Endif	
EndIf

Return(nOpca)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³U_C010L   ³ Autor ³ Expedito Mendonca Jr  ³ Data ³19/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes da linha da GetDados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_C010L()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function C010L()
Local lRet		:= .T.
//-- Nao avalia linhas deletadas.
//If	!GDDeleted( n )
	//-- Analisa se ha itens duplicados na GetDados.
//	lRet := GDCheckKey( { 'Z2_NUMFILM' } , 4 )
//EndIf
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³U_C010T   ³ Autor ³ Expedito Mendonca Jr  ³ Data ³19/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao Geral                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ C010T()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function C010T()
Local lRet, nI
//-- Analisa se os campos obrigatorios da Enchoice foram informados.
lRet := Obrigatorio( aGets, aTela )
//-- Analisa se os campos obrigatorios da GetDados foram informados.
If	lRet
	lRet := oGetD:ChkObrigat( n )
EndIf
//-- Analisa o linha ok.
If lRet
	lRet := U_C010L()   
EndIf
//-- Analisa se todos os itens da GetDados estao deletados.
If lRet .And. Ascan( aCols, { |x| x[ Len( x ) ] == .F. } ) == 0
	Help( ' ', 1, 'OBRIGAT2')
	lRet := .F.
EndIf
// Analisa numero do filme
/*dbSelectArea("SZ2")
dbSetOrder(2)	// Z2_FILIAL+Z2_NUMFILM
For nI := 1 to Len(aCols)
	dbSeek(xFilial("SZ2")+gdFieldGet("Z2_NUMFILM",nI),.F.)
	Do While SZ2->Z2_FILIAL+SZ2->Z2_NUMFILM == xFilial("SZ2")+gdFieldGet("Z2_NUMFILM",nI) .and. !Eof()
		If SZ2->Z2_NOTE+SZ2->Z2_NUM != M->Z1_NOTE+M->Z1_NUM
			Alert("Atencao, o filme numero "+SZ2->Z2_NUMFILM+" ja esta sendo utilizado na programacao numero "+SZ2->Z2_NOTE+"/"+SZ2->Z2_NUM)
			lRet := .F.
			Exit
		Endif
		dbSkip()
	Enddo    
	If !lRet
		Exit
	Endif
Next
// Analisa cliente + relatorio
dbSelectArea("SZ1")
nRecTmp:= Recno()
dbSetOrder(3)		// Z1_FILIAL+Z1_CODCLI+Z1_LOJA+Z1_NUMRELA
dbSeek(xFilial("SZ1")+M->Z1_CODCLI+M->Z1_LOJA+M->Z1_NUMRELA,.F.)
Do While SZ1->Z1_FILIAL+SZ1->Z1_CODCLI+SZ1->Z1_LOJA+SZ1->Z1_NUMRELA == xFilial("SZ1")+M->Z1_CODCLI+M->Z1_LOJA+M->Z1_NUMRELA .and. !Eof()
	If Recno() != nRecTmp
		Alert("Atencao, Cliente+loja+relatorio ja existente!")
		lRet := .F.
		Exit
	Endif
	dbSkip()
Enddo             
dbGoTo(nRecTmp)
dbSetOrder(1)*/

Return( lRet )    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ C010Grv   ³ Autor ³ Expedito Mendonca Jr ³ Data ³19/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function C010Grv( nOpcx )
Local nCntFor	:= 0
Local nCntFo1	:= 0
Local lMudouNum := .F.

If	nOpcx == 5				//-- Excluir
	Begin Transaction
                  
		// Deleta os itens do pedido (SZ2)
		dbSelectArea("SZ2")
		dbSetOrder(1)	// Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
		dbSeek(xFilial("SZ2")+M->Z1_NOTE+M->Z1_NUM,.F.)
		Do While SZ2->Z2_FILIAL+SZ2->Z2_NOTE+SZ2->Z2_NUM == xFilial("SZ2")+M->Z1_NOTE+M->Z1_NUM .and. !Eof()
			RecLock('SZ2',.F.)
				dbDelete()
			MsUnLock()
			dbSkip()
		EndDo
		// Deleta o cabecalho do pedido (SZ1)
		RecLock('SZ1',.F.)
			SZ1->Z1_ULTATU := DTOS(Date())+Strtran(Time(),":","")		
			dbDelete()
		MsUnLock()						
		
	End Transaction
EndIf

If	nOpcx == 3 .or. nOpcx == 4						//-- Inclusao / Alteracao
	Begin Transaction
	
		// Confere se a mesma numeracao nao foi utilizada por outra estacao
		If nOpcx == 3		// Inclusao
			dbSelectArea("SZ1")
			dbSetOrder(1)		// Z1_FILIAL+Z1_NOTE+Z1_NUM
			If dbSeek( xFilial("SZ1")+M->Z1_NOTE+M->Z1_NUM , .F. )
				M->Z1_NUM := U_ProxZ1NUM()
				lMudouNum := .T.
			Endif
		Endif					
	
		// Grava o cabecalho
		dbSelectArea("SZ1")		
		Reclock("SZ1",nOpcx==3)
			for nCntFor := 1 to fCount()
				Fieldput(nCntFor,M->&(Fieldname(nCntFor)))
			next
			SZ1->Z1_FILIAL	:= xFilial("SZ1")
			SZ1->Z1_ULTATU := DTOS(Date())+Strtran(Time(),":","")
		MsUnlock()		
	             
		// Grava os itens
		dbSelectArea("SZ2")
		dbSetOrder(1)		// Z2_FILIAL+Z2_NOTE+Z2_NUM+Z2_ITEM
		For nCntFor := 1 To Len(aCols)
			If	!GDDeleted( nCntFor )
				If MsSeek(xFilial("SZ2")+M->Z1_NOTE+M->Z1_NUM+gdFieldGet("Z2_ITEM",nCntFor),.F.) .and. nOpcx == 4
					RecLock('SZ2',.F.)
				Else
					RecLock('SZ2',.T.)
					SZ2->Z2_FILIAL	:= xFilial("SZ2")
					SZ2->Z2_NUM	:= M->Z1_NUM
					SZ2->Z2_NOTE := M->Z1_NOTE
					SZ2->Z2_NUMFILM := u_ProxNumFilm(M->Z1_CODEQUI)
				EndIf

				For nCntFo1 := 1 To Len(aHeader)
					If aHeader[nCntFo1,10] != 'V' .and. Alltrim(aHeader[nCntFo1,2]) != "Z2_NUMFILM"
		         		FieldPut( FieldPos(aHeader[nCntFo1,2]) , aCols[nCntFor,nCntFo1])
	    			EndIf
				Next
				MsUnLock()
			Else
				If MsSeek(xFilial("SZ2")+M->Z1_NOTE+M->Z1_NUM+gdFieldGet("Z2_ITEM",nCntFor),.F.)
					RecLock('SZ2',.F.)
						DbDelete()
					MsUnLock()
				EndIf					
			EndIf
		Next            
		        
	End Transaction
EndIf

// Da mensagem, caso teve que mudar o numero
If lMudouNum
	MsgInfo("Numero foi alterado para "+M->Z1_NUM)
Endif	

Return NIL



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ C010AP    ³ Autor ³ Expedito Mendonca Jr ³ Data ³27/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Adicionar programacao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function C010AP()     
Local oQtdPos,nQtdPos,lContinua,nI,nPosBase,nCntFor,nP1,nP2
nQtdPos := 0                   
lContinua := .F.

If VldProg()

	DEFINE MSDIALOG oDlg01 TITLE "Adicionar programação"  FROM 001,001 TO 120,270 PIXEL
	
		@ 015,020 Say OemToAnsi("Qtd. de posições")        				Size 050,008 of oDlg01  Pixel
		@ 015,080 MsGet oQtdPos Var nQtdPos Picture "999"  				Size 030,008 of oDlg01  Pixel
		
		@ 040,030 Button 'Ok'								Size 030,010 of oDlg01 PIXEL Action (oDlg01:End() , lContinua := .T.)
		@ 040,080 Button 'Cancelar'							Size 030,010 of oDlg01 PIXEL Action (oDlg01:End() , lContinua := .F.)
	                                                                                       
	ACTIVATE MSDIALOG oDlg01 CENTERED
	
	If lContinua
	
		nPosBase := Len(aCols)
		
        // Grava apenas o campo posicao da linha que foi digitada
		gdFieldPut( "Z2_POSIC" , "000-001" , Len(aCols) )
	 	cItemTmp := gdFieldGet("Z2_ITEM",Len(aCols))
	            
	    // Insere as demais linhas   
	 	nP1 := 1
	 	nP2 := 2
		For nI := 2 to nQtdPos                      
		
			cItemTmp := Soma1(cItemTmp)
			
			aAdd(aCols,Array(Len(aHeader)+1))
			For nCntFor := 1 To (Len(aHeader))
				If aHeader[nCntFor,2] != "Z2_NUMFILM"
					gdFieldPut( aHeader[nCntFor,2] , gdFieldGet(aHeader[nCntFor,2],nPosBase) , Len(aCols) ) 
				Endif	
			Next nCntFor
			aCols[Len(aCols)][Len(aHeader)+1] := .F.
			
			If nI == nQtdPos
				nP2 := 0
			Endif
			gdFieldPut( "Z2_POSIC" , Alltrim(Strzero(nP1,3))+"-"+Alltrim(Strzero(nP2,3)) , Len(aCols) )
			gdFieldPut( "Z2_NUMFILM" , Space(Len(SZ2->Z2_NUMFILM)) , Len(aCols) )			
			gdFieldPut( "Z2_ITEM" , cItemTmp , Len(aCols) )						
		
			nP1++
			nP2++
	
		Next   
		
		oGetD:Refresh()
			 
	Endif
	
Endif	

Return NIL


// Valida a programacao
Static Function VldProg()
Local lRet := .T.

If !Empty(gdFieldGet("Z2_POSIC",Len(aCols)))
	Alert("Atencao, para gerar a programação com base no último item, favor deixar o campo 'Pos.' em branco")
	lRet := .F.
Endif

Return lRet


// Funcao para retornar o proximo numero do filme
User Function ProxNumFilm(cCodEquip)
Local cQuery,cProxNumFilm
Local cAreaAnt := alias()

// Monta a query
cQuery := "SELECT MAX(Z2_NUMFILM) MAXNUMFILM"
cQuery += " FROM "+RetSqlName("SZ2")+" SZ2, "+RetSqlName("SZ1")+" SZ1"
cQuery += " WHERE Z2_FILIAL = '"+xFilial("SZ2")+"'"
cQuery += " AND SZ2.D_E_L_E_T_ <> '*'"
// Relacionamento com SZ1
cQuery += " AND Z1_FILIAL = Z2_FILIAL"
cQuery += " AND Z1_NOTE = Z2_NOTE"
cQuery += " AND Z1_NUM = Z2_NUM"
cQuery += " AND Z1_CODEQUI = '"+cCodEquip+"'"
cQuery += " AND SZ1.D_E_L_E_T_ <> '*'"
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSZ2",.T.,.T.)

If Empty(TRBSZ2->MAXNUMFILM)
	dbSelectArea("SZE")
	dbSetOrder(1)		// ZE_FILIAL+ZE_CODEQUI
	dbSeek(xFilial("SZE")+cCodEquip,.F.)
	cProxNumFilm := Soma1(SZE->ZE_NUMFIL)
Else
	cProxNumFilm := Soma1(TRBSZ2->MAXNUMFILM)
Endif	

TRBSZ2->(dbCloseArea())
dbSelectArea(cAreaAnt)

Return cProxNumFilm


// Retorna o proximo numero sequencial da estacao
User Function ProxZ1NUM()
Local cAreaAnt := alias()
Local aAreaSZ1 := SZ1->(Getarea())
Local cRet

dbSelectArea("SZ1")
dbSetOrder(1)		// Z1_FILIAL+Z1_NOTE+Z1_NUM
dbSeek( xFilial("SZ1")+Soma1(M->Z1_NOTE) , .T. )
dbSkip(-1)
If SZ1->Z1_FILIAL+SZ1->Z1_NOTE == xFilial("SZ1")+M->Z1_NOTE .and. !Bof()
	cRet := Soma1(SZ1->Z1_NUM)
Else
	cRet := Strzero( 1 , Len(SZ1->Z1_NUM) )
Endif

// Restaura o ambiente
Restarea(aAreaSZ1)
dbSelectArea(cAreaAnt)

Return cRet                     
           

// Inicializador padrao Z1_NUM
User Function IPProxZ1Num()
M->Z1_NOTE := Criavar("Z1_NOTE")
Return U_ProxZ1NUM()


// Funcao para retornar o proximo numero do relatorio
User Function ProxNumRel(cCodEquip)
Local cQuery,cProxNumRel,nAno
Local cAreaAnt := alias()

// Posiciona tabela SZE
dbSelectArea("SZE")
dbSetOrder(1)		// ZE_FILIAL+ZE_CODEQUI
dbSeek(xFilial("SZE")+cCodEquip,.F.)

// Monta a query      
If SZE->ZE_PADREL == "1"		// NNNN/AAAA
	cQuery := "SELECT MAX(NUMRELA) MAXNUMRELA FROM (
	cQuery += "SELECT SUBSTRING(Z1_NUMRELA,6,4)  || SUBSTRING(Z1_NUMRELA,1,4) NUMRELA"
	cQuery += " FROM "+RetSqlName("SZ1")+" SZ1"
	cQuery += " WHERE Z1_FILIAL = '"+xFilial("SZ1")+"'"
	cQuery += " AND Z1_CODEQUI = '"+cCodEquip+"'"
	cQuery += " AND SZ1.D_E_L_E_T_ <> '*' ) TMP"    
Else   							// NNNNNNNNN
	cQuery := "SELECT MAX(Z1_NUMRELA) MAXNUMRELA"
	cQuery += " FROM "+RetSqlName("SZ1")+" SZ1"
	cQuery += " WHERE Z1_FILIAL = '"+xFilial("SZ1")+"'"
	cQuery += " AND Z1_CODEQUI = '"+cCodEquip+"'"
	cQuery += " AND SZ1.D_E_L_E_T_ <> '*'"    	
Endif	
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSZ1",.T.,.T.)  

If Empty(TRBSZ1->MAXNUMRELA)
	If SZE->ZE_PADREL == "1"		// NNNN/AAAA
		cProxNumRel := Soma1( Substr(SZE->ZE_NUMRELA,1,4) ) + Substr(SZE->ZE_NUMRELA,5)
	Else 							// NNNNNNNNN
		cProxNumRel := Soma1( SZE->ZE_NUMRELA )
	Endif		
Else
	If SZE->ZE_PADREL == "1"		// NNNN/AAAA
		nAno := Val(Substr(TRBSZ1->MAXNUMRELA,1,4))
		If Year(M->Z1_DATA) == nAno
			cProxNumRel := Soma1( Substr(TRBSZ1->MAXNUMRELA,5,4) ) + "/" + Strzero(nAno,4)
		Elseif Year(M->Z1_DATA) > nAno
			cProxNumRel := "0001/" + Strzero(Year(M->Z1_DATA),4)
		Else
			cProxNumRel := Space(Len(SZ1->Z1_NUMRELA))
		Endif                                          
	Else
		cProxNumRel := Soma1( TRBSZ1->MAXNUMRELA )
	Endif	
Endif	

TRBSZ1->(dbCloseArea())
dbSelectArea(cAreaAnt)

Return cProxNumRel


// Validacao do campo codigo do equipamento
User Function VldCodEqui()
Local lRet 
Local cAreaAnt := alias()
Local aAreaSZE := SZE->(Getarea())

If Empty(M->Z1_DATA)
	Alert("Favor preencher primeiro o campo Data!")
	lRet := .F.
Else

	dbSelectArea("SZE")
	dbSetOrder(1)		// ZE_FILIAL+ZE_CODEQUI
	If dbSeek(xFilial("SZE")+M->Z1_CODEQUI,.F.)
		If SZE->ZE_CC == M->Z1_CC
			lRet := .T.
		Else           
			Alert("Equipamento nao pertence a este centro de custo")
			lRet := .F.                                            
		Endif
	Else 
		Alert("Equipamento nao cadastrado")
		lRet := .F.
	Endif	
	
Endif	
	
// Restaura o ambiente
Restarea(aAreaSZE)
dbSelectArea(cAreaAnt)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³U_POEZERO ³ Autor ³ Expedito Mendonca Jr  ³ Data ³29/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Coloca zeros a esquerda em campo digitado                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_POEZERO() 				   			           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum				                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function PoeZero()
    Local nTamCpo := Len(&(Readvar()))
    Local cZeros := Replicate("0",nTamCpo)
    
    If !Empty(&(Readvar()))
        &(Readvar()) := Right( cZeros+Alltrim(&(Readvar())) , nTamCpo )
    Endif
Return .T.


// Valida a alteracao do campo ZE_PADREL
User Function VldPadRel(cCodEquip)
Local lRet := .T.

// Monta a query
cQuery := "SELECT COUNT(*) QTD"
cQuery += " FROM "+RetSqlName("SZ1")+" SZ1"
cQuery += " WHERE Z1_FILIAL = '"+xFilial("SZ1")+"'"
cQuery += " AND Z1_CODEQUI = '"+cCodEquip+"'"
cQuery += " AND SZ1.D_E_L_E_T_ <> '*'"
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBSZ1",.T.,.T.)
If TRBSZ1->QTD > 0
	Alert("Este equipamento ja possui movimentacao!")
	lRet := .F.                                     
Endif
dbCloseArea()
dbSelectArea("SZE")

If lRet
	M->ZE_NUMRELA := Space(Len(SZE->ZE_NUMRELA))
Endif

Return lRet


// Validacao do campo ZE_NUMRELA
User Function VldNUMRELA()
Local lRet := .F.

If M->ZE_PADREL == "1"		// NNNN/AAAA
	If Len(Alltrim(M->ZE_NUMRELA)) != Len(SZE->ZE_NUMRELA)
		lRet := .F.
		Alert("O campo deve ter todos os digitos preenchidos")	
	Else	
		If Substr(M->ZE_NUMRELA,5,1) == "/"
			lRet := .T.
		Else
			Alert("Favor digitar o campo no padrao NNNN/AAAA")
			lRet := .F.
		Endif
	Endif	
Else						// NNNNNNNNN
	If "/" $ M->ZE_NUMRELA
		Alert("Favor digitar o campo no padrao NNNNNNNNN")
		lRet := .F.
	Else 
		u_Poezero()
		lRet := .T.
	Endif
Endif
		
Return lRet


// Inicializador padrao dos campos da tabela SZ2
User Function IPSZ2(cCampo,cFormula)
Local cRet  
Local nCol := aScan( aHeader, { |x| x[2] == cCampo } )          
DEFAULT cFormula := ""
                   
If lSZ2Autom
	                   
	If n > 1        		// Pega os dados da linha de cima
		cRet := gdFieldGet( cCampo , n-1 )
	Else                                          
		If Empty(cFormula)  		// Pega um conteudo vazio padrao      
			cRet := aColsPad[nCol]
		Else                        // Pega o resultado da formula do inicializador padrao
			cRet := &cFormula
		Endif	
	Endif  

Else
	cRet := &cFormula
Endif	

Return cRet 