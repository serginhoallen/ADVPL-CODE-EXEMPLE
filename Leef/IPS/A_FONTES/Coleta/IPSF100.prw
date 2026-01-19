#Include "Protheus.Ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ IPSF100  ³ Autor ³ Fabio Briddi          ³ Data ³22/07/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ MANUTENCAO REGISTRO DE COLETAS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SEM PARAMETROS                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PETROQUIMICA DO SUL                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Denis      ³27/07/09³      ³ rotina de compensacao                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function IPSF100()

Local aCores		:= {	 { "EMPTY(ZF5_CODPRO) .AND. EMPTY(ZF5_DPESAG)"                           ,"ENABLE"     },;	//'LANÇADO = SEM PRODUTO LANÇADO E SEM DATA DE PESAGEM'
							 { "EMPTY(ZF5_CODPRO) .AND. !EMPTY(ZF5_DPESAG)"                          ,"BR_AMARELO" },;//'PESADO = SEM PRODUTO LANÇADO E COM DATA DE PESAGEM'
							 { "!EMPTY(ZF5_CODPRO) .AND. !EMPTY(ZF5_DPESAG) .AND. ZF5_STATUS <> 'S'" ,"BR_AZUL"    },;//'ANALISE = COM PRODUTO LANÇADO E COM DATA DE PESAGEM
							 { "!EMPTY(ZF5_CODPRO) .AND. !EMPTY(ZF5_DPESAG) .AND. ZF5_STATUS =  'S'" ,"DISABLE"    }}    //'ENCERRADO = ENCERRADO E FEITO O PEDIDO DE COMPRA'

Private cCadastro	:= "Registro de Coletas"
Private aRotina		:= { { "Pesquisar"      ,"AxPesqui"   ,0,1},;
						 { "Visualizar"     ,"U_PSF100Mnt",0,2},;
						 { "Inclui"         ,"U_PSF100Mnt",0,3},;
						 { "Alterar"        ,"U_PSF100Mnt",0,4},;
						 { "Excluir"        ,"U_PSF100Mnt",0,5},;
						 { "Gera Ped Compra","U_PSF100Mnt",0,6},;
						 { "Imprimir"       ,"U_IPSF210(ZF5->ZF5_COLETA)",0,6},;
						 { "Legenda"        ,"U_LegPSF100"  ,0,7} ,; //}  
						 { "Compensar"      ,"U_PSF100CMP()",0,7} }

Private aUPDCert := {}


ZF5->( DbSetOrder( 1 ) )                 


mBrowse( 6,1,22,75,"ZF5",,,,,, aCores)

RetIndex("ZF5")

Return Nil

/*
--------------------------------------------------------------------------------------------
*/

User Function PSF100Mnt( cAlias, nReg, nOpcx )

//-- Genericas
Local nCntFor		:= 0
//-- Enchoice
Local aVisual		:= {} 
Local aAltera		:= {}
Local aButtons		:= {}
Local nOpca			:= 0
Local oEnch
//-- Dialog
Local oDlgEsp
//-- GetDados
Local aNoFields	    := {}
Local nUsado        := 0
//-- Controle de dimensoes de objetos
Local aObjects		:= {}
Local aInfo			:= {}
//-- Enchoice 
Private aTela[0][0]
Private aGets[0]
//-- GetDados
Private aHeader := {}
Private aCols	 := {}
Private aPosObj := {}
Private oGetD

//-- Configura variaveis da Enchoice
RegToMemory( cAlias, nOpcx==3 ) // pega todos os dados que está nesse registro.

// Campos que irao aparecer na GetDados
// aAdd( aVisual, 'XXX_XXXX')
 

//Incluindo Botoes na Enchoice
//aADD(aButtons, {"PENDENTE", { || U_TRACKCER( oGetD , oDlgEsp ) } , "Certificados" })
aADD(aButtons, {"PENDENTE", { || U_F100WEB( oGetD , oDlgEsp ) } , "Certificados Web" })


//-- Campos que nao irao aparecer na GetDados
aAdd( aNoFields, 'ZF6_COLETA')
aAdd( aNoFields, 'ZF6_CODPRO')
aAdd( aNoFields, 'ZF6_DESPRO')
aAdd( aNoFields, 'ZF6_UM')
//aAdd( aNoFields, 'ZF6_DATA')
aAdd( aNoFields, 'ZF6_STATUS')

//-- Configura variaveis do aHeader do aCols
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("ZF5")
Do While ( !Eof() .And. SX3->X3_ARQUIVO == "ZF5" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		aAdd( aVisual , { TRIM(SX3->X3_CAMPO) } )
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo       

DbSeek("ZF6")
Do While ( !Eof() .And. SX3->X3_ARQUIVO == "ZF6" )
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		If aScan(aNoFields, AllTrim(SX3->X3_CAMPO)) = 0
			nUsado++
			aAdd(aHeader,{	TRIM(X3Titulo())		,;
							TRIM(SX3->X3_CAMPO)		,;
								 SX3->X3_PICTURE	,;
								 SX3->X3_TAMANHO	,;
								 SX3->X3_DECIMAL	,;
								 SX3->X3_VALID		,;
								 SX3->X3_USADO		,;
								 SX3->X3_TIPO		,;
								 SX3->X3_ARQUIVO	,;
								 SX3->X3_CONTEXT } )
		EndIf
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo       


//TESTE JOAO MATTOS
//U_PSF100CMP()

If M->ZF5_STATUS = "S" .And. nOpcx <> 2
	Iw_MsgBox("Coleta Finalizada.","Registro de Coleta","INFO")
	Return()
EndIf


If nOpcx == 6 //Geracao do Pedido de Compras 

	//Verifica se esta tudo ok para fazer a gravacao
	//Iw_MsgBox("Coleta Finalizada.","Registro de Coleta","INFO")
	//Return()
    
	
	lOk := RetGeraPed()

	If !lOk 
	    Iw_MsgBox("Coleta nao esta pronta para gerar o pedido de compras!","Registro de Coleta","INFO")
	    Return()
	EndIf	
EndIf


// carrega os dados para o aCols
n := 0
DbSelectArea('ZF6')
DbSetOrder(1) // Filial + Cod + Item
DbSeek(xFilial("ZF6")+M->ZF5_COLETA,.F.)
Do While !Eof() .And. ZF6->ZF6_FILIAL + ZF6->ZF6_COLETA == xFilial("ZF5") + M->ZF5_COLETA
	n++
	aAdd(aCols,Array(nUsado+1)) // Carrego a posicao do aCols como NIL
	For nCntFor := 1 To nUsado
		If ( aHeader[nCntFor][10] != "V" ) // Pego campo somente que eh REAL
			aCols[Len(aCols)][nCntFor] := FieldGet(FieldPos(aHeader[nCntFor][2]))
		Else // Se for campo virtual inicializa com conteudo do campo
			aCols[Len(aCols)][nCntFor] := CriaVar(aHeader[nCntFor][2])
		EndIf
	Next
	aCols[Len(aCols)][Len(aHeader)+1] := .F. // Marco a linha como NAO deletado
	DbSkip()
EndDo

n:=1
//-- Inicializa o item da getdados se a linha estiver em branco.
If Len( aCols ) == 1 .And. Empty( GDFieldGet( 'ZF6_QTDE', 1 ) ) // Retorna o conteudo do campo
  	GDFieldPut( 'ZF6_ITEM'  , StrZero(1,Len(ZF6->ZF6_ITEM)), 1 ) // Coloca no campo o seu conteudo
EndIf

//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 100, 045, .T., .T. } ) // -- Coordenadas do Caecalho (enchoice)
AAdd( aObjects, { 100, 055, .T., .T. } ) // -- Coordenadas do GetDados
aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects,.T.)

nOpcMenu := If(nOpcx=6,2,nOpcx)
cFieldOk := IIF(nOpcx==3 .or. nOpcx == 4,"U_PSF100CpoOK()","")

Define MsDialog oDlgEsp Title cCadastro From aSize[7],00 To aSize[6],aSize[5] Pixel // -- Monta a Janela maior onde montara o Enchoice e o GetDados

	//-- Monta a enchoice.
	oEnch     := MsMGet():New("ZF5"  ,nReg      ,nOpcMenu    , , , , ,aPosObj[1]    ,,3,,,,,,.T.)
    //-- Parametros MsMGet(): 1-Alias, 2-Recno(),3-Opcao Menu,4,5,6,7

//	oGetD := MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], nOpcMenu,'U_PSF100LinOk','U_PSF100TudOk','+ZF6_ITEM',    .T.,      ,       ,      ,    ,        ,         ,       ,      ,    ) 
	oGetD := MSGetDados():New(aPosObj[ 2, 1 ], aPosObj[ 2, 2 ],aPosObj[ 2, 3 ], aPosObj[ 2, 4 ], nOpcMenu,'U_PSF100LinOk','U_PSF100TudOk','+ZF6_ITEM',    .T.,      ,       ,      ,9999,cFieldOk,         ,       ,      ,    )
	//-- Parametros MsGetDados(            nT,              nL,             nB,              nR,     nOpc,       cLinhaOk,        cTudoOk,   cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)

Activate MsDialog oDlgEsp On Init EnchoiceBar(oDlgEsp                     ,{||nOpca:=1, If( oGetD:TudoOk(),oDlgEsp:End(),nOpca := 0)},{||oDlgEsp:End()},,aButtons )
                               // EnchoiceBar(1-Objeto da Janela Principal,2-Sera executado se pressionado Ok                           ,3-Botao Cancela  ,,5-Para acrescentar botoes na barra

If nOpcx != 2
	If nOpcA == 1
		
		If __lSX8  // RETORNA .T. SE ALGUM CAMPO TEM NUMERACAO AUTOMATICA
			ConfirmSX8() // CONFIRMA O INCREMENTO +1 NO NUMERADOR AUTOMATICO
		EndIf
		PSF100Grv( nOpcx )
		                 
	
		//Selecao para Compensacao dos adiantamentos
		//////////////////////////////
		// Joao Mattos - 09/04/2010 //
		//DESATIVADO DAQUI E COLOCADO DENTRO DA FUNCAO PSF100GRV, FERNANDO MAZZAROLO 22/04/10
		//////////////////////////////
		//lOk := U_PSF100CMP()	
		//////////////////////////////
		// Joao Mattos - 09/04/2010 //
		//////////////////////////////
	
	Else
		If __lSX8
			RollbackSX8() // CANCELA O INCREMENTO +1 NO NUMERADOR AUTOMATICO
		EndIf
	Endif
EndIf

Return(nOpca)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³RetGeraPedºAutor  ³Fernando Mazzarolo  º Data ³  11/28/08   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ Verifica se esta pronto para gerar o Pedido de Compras     º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RetGeraPed()

	Local lRet := .t.
	
	DbSelectArea("ZF5")
	
	lRet := !Empty( ZF5->ZF5_CODPRO )
	
	If lRet 
		lRet := ( ZF5->ZF5_QTOTAL > 0 )
	EndIf
    
	If lRet 
		lRet := !Empty( ZF5->ZF5_RPESAG )
	EndIf
             
	If lRet 
		lRet := ( ZF5->ZF5_DIFFRT <> 0  .And. ZF5->ZF5_Valcer == ZF5->ZF5_VlrTot )
		Iw_MsgBox( "Valor do Frete deve ser Zerado!")
	EndIf
    
	 If lRet 
		lRet := !Empty( ZF5->ZF5_NOMCOL )
	EndIf
    
 
	DbSelectArea("ZF6")
	DbSetOrder(1)
	DbSeek( xFilial("ZF6") + ZF5->ZF5_COLETA )
	While !Eof() .And. ZF6->ZF6_COLETA == ZF5->ZF5_COLETA
	
		lRet := !Empty( ZF6->Zf6_CNPJ )
		If !lRet            
			Exit
		EndIf	
		
		lRet := ( ZF6->Zf6_QTDE > 0 )
		If !lRet            
			Exit
		EndIf	
		
		lRet := !Empty( ZF6->Zf6_data )
		If !lRet            
			Exit
		EndIf	
		
		lRet := !Empty( ZF6->Zf6_CODMUN )
		If !lRet            
			Exit
		EndIf	
		
		lRet := !Empty( ZF6->Zf6_UF )
		If !lRet            
			Exit
		EndIf	

		DbSkip()
    EndDo
	DbSelectArea("ZF5")
	
Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³PSF100Lin ³ Autor ³ FABIO BRIDDI          ³ Data ³05/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes da linha da GetDados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PSF100LINOK()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function PSF100LinOk()

Local lRet := .T.
LOCAL cCODMOT := M->ZF5_CODMOT
LOCAL cLOJMOT := M->ZF5_LOJMOT
LOCAL nPCODMUN:= AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_CODMUN"}) //PEGO A POSIÇÃO DO MUNICIPIO NO ACOLS
LOCAL cMUNCOL := aCOLS[n,nPCODMUN] //PASSO O COD. MUNICIPIO PARA VALIDAÇÃO

//ESTA MATRIZ IRÝ GRAVAR TODAS AS REGIOES DO
//MOTORISTA PARA POSTERIOR BUSCA POR MUNICIPIOS
LOCAL aREGIAO := {} 

//-- Nao avalia linhas deletadas.
If	!GDDeleted( n ) // Retorna se a Linha esta deletada, (n) Linha da posicao do GetDados
	//-- Analisa se ha itens duplicados na GetDados.
	lRet := GDCheckKey( { 'ZF6_CERTIF' }, 4 ) // Vereifica se nao ha chave duplicada, 4 -> Mensagem padrao

    //VERIFICO SE NA LINHA A REGIAO DO MOTORISTA
    //ESTA HABILITADA PARA A COLETA CO CLIENTE
    //SENAO ESTIVER NÃO GRAVO!
    IF !EMPTY(cMUNCOL)
	   	DBSELECTAREA("ZF3")
	   	DBSETORDER(1)
	    //FACO UMA PESQUISA NO CADASTRO DE MUNICIPIO PARA SABER A REGIAO
	   	IF DBSEEK(xFILIAL("ZF3")+cMUNCOL,.F.)
	   		//SE EU ACHEI PEGO A REGIAO DO MUNICIPIO
			//PRIMEIRO TESTO SE EXISTE A REGIAO
			IF !EMPTY(ZF3->ZF3_CODREG)
				cREGIAO := ZF3->ZF3_CODREG	   	
				//DE POSSE DA REGIAO VOU NO CADASTRO DE
				//MOTORISTAxREGIAO E VEJO SE ELE PERTENCE A REGIAO DA COLETA
				DBSELECTAREA("ZF2")
				DBSETORDER(1)
				IF DBSEEK(xFILIAL("ZF2")+cCODMOT+cLOJMOT+cREGIAO,.F.)
					lRET := .T.
				ELSE
					//If MsgYesNo("Este motorista não faz parte desta região. Deseja continuar?" ,"Motorista X Região!")
						lRET := .T.
					//ELSE
					//	lRET := .F.
					//ENDIF
				ENDIF
			ELSE
				//IW_MsgBOX("Municipio sem região cadastrada. Favor cadastra-la.","Sem Região!","INFO")
				lRET := .T.
				RETURN(lRET) 
			ENDIF
		ELSE //NAO ENCONTREI O MUNICIPIO
			//IW_MsgBOX("Este município não está cadastrado. Favor cadastrá-lo!","Sem Municipio!","INFO")
				lRET := .T.
				RETURN(lRET)
		ENDIF
	//SE O MUNICIPIO ESTIVER VAZIO. nAO FAZ NADA!
	ENDIF                                       
ENDIF
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³PSF100TudOk³ Autor ³ FABIO BRIDDI         ³ Data ³05/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao Geral                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PSF100TUDoK()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

User Function PSF100TudOk()

	Local lRet := .T.
	Local nPosQtd := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZF6_QTDE"  } )
	Local nPosArm := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZF6_ARMAZ" } )

	/////////////////////////////
	//Joao Mattos - 05/04/2010 //
	/////////////////////////////
	Local nPosDeletado := Len(aHeader)+1
	Local cUpDate      := ""
	Local nPosItem     := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_ITEM" })
	Local nScan        := 0
	/////////////////////////////
	//Joao Mattos - 05/04/2010 //
	/////////////////////////////
	local nx
	//-- Analisa se os campos obrigatorios da Enchoice foram informados.
	lRet := Obrigatorio( aGets, aTela )
	//-- Analisa se os campos obrigatorios da GetDados foram informados.
	
	//BLOCO DESABILITADO A PEDIDO DO ULISSES
	//POIS PODE HAVER APENAS O CABEÇALHO PREENCHIDO
	//SEM LINHAS NA GETDATA
	/*
	If	lRet
		lRet := oGetD:ChkObrigat( n )
	EndIf
	*/
	//-- Analisa o linha ok.
	If lRet
		lRet := U_PSF100LinOk()
	EndIf
	//-- Analisa se todas os itens da GetDados estao deletados.
	If lRet .And.;
	   Ascan( aCols, { |x| x[ Len( x ) ] == .F. } ) == 0 // ASCAN: LOCALIZA UM CONTEUDO DNTRO DE UM ARRAY, RETORNA A POSICAO DA LOCALIZACAO
		Help( ' ', 1, 'OBRIGAT2')
		lRet := .F.
	EndIf
	

	***********************************************
	**** Somatorio da Qtd dos Certificados
	***********************************************	
  	nQtdCertif := 0   
	//Retorna na Variavel , a Soma de todas as Quantidades 
	aEval( aCols,{ |X| nQtdCertif += Iif( aTail(X), 0 , X[ nPosQtd ] ) } )	 


	If nQtdCertif > 0 .And. nQtdCertif <> M->ZF5_QBRUTA
		MsgAlert( "Quantidade Bruta: "+ cValtochar( M->ZF5_QBRUTA ) + " diferente da Quantidade de Certificados Coletados: " + cValtochar(nQtdCertif) )
		lRet := .f.
	EndIf


	****************************************************
	**** Valida o Armazem  *Fernando Mazzarolo 24/09/09
	****************************************************	

	If !Empty(M->ZF5_CODPRO) 

		lArmVazio := .f.
	  	
		For nX := 1 To Len( aCols )
			If Empty(aCols[nX,nPosArm])
				lArmVazio := .t.
			EndIf
		Next
			
		If lArmVazio 
			MsgAlert( "Armazem nao foi preenchido!" )
			lRet := .f.
		EndIf
			
	EndIf


    M->ZF5_ValCer := U_PSF100ValCol()
	
	// Faz um update na tabela de autotrack relativo aos certificados confirmados na tela de coleta
	// Joao Mattos - 05/04/2010
	If lRet == .t.

		For nX := 1 to Len(aCols)
		
			If aCols[nX][nPosDeletado] == .f. // se nao esta deletado
			
				//procura pelo item dos certificados da tela de coleta
				If (nScan := Ascan (aUPDCert, { |X| X[4] == aCols[nX][nPosItem] } )) > 0

					//Update na tabela
					cUpDate := " UPDATE ReturnMessage_IIRTN "
					cUpDate += " SET	IIRTN_IMPSIGA	=	'S' "
					cUpDate += " WHERE IIRTN_AccountNumber = " + Trim(Str(aUPDCert[nScan][1]))
					cUpDate += "   AND IIRTN_MctAddres     = " + Trim(Str(aUPDCert[nScan][2]))
					cUpDate += "   AND IIRTN_GRMN          = " + Trim(Str(aUPDCert[nScan][3]))
					TcSqlExec(cUpDate)   
        		EndIf
			EndIf
		Next nX
	EndIf    

Return( lRet )



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³PSF100QtdColºAutor³ Fernando Mazzarolo º Data ³  02/05/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ valor Total no Acols                                  º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function PSF100ValCol()

  	Local nValCertif := 0   
	Local nPosVal    := aScan( aHeader, { |Y| AllTrim( Y[2] ) == "ZF6_TOTAL" } )

	***********************************************
	**** Somatorio do Valor dos Certificados
	***********************************************	
	//Retorna na Variavel , a Soma de todas as Quantidades 
	aEval( aCols,{ |X| nValCertif += Iif( aTail(X), 0 , X[ nPosVal ] ) } )	 

Return( noround(nValCertif,2) )
// Return( nValCertif )  - Assis em 06/02/2020 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³PSF100CpoOK³ Autor ³ DENIS TSUCHIYA       ³ Data ³09/09/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao DE CAMPO NA GETDADOS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PSF100CpoOK()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

USER FUNCTION PSF100CpoOK()
LOCAL lRET := .T.   
LOCAL cCAMPO := READVAR()	//PEGO O CAMPO QUE ESTA SENDO LIDO NO ACOLS (M->ZF6_CAMPO)
LOCAL cVALCPO:= ""			//VALOR DO CAMPO EM MEMORIA QUE ESTOU POSICIONADO 

	
/*//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VALIDO O CAMPO CERTIFICADO PARA VER    ³
//³SE O MESMO ESTÝ CANCELADO OU ENCERRADO!³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF "ZF6_CERTIF" $cCAMPO
	//PASSO O VALOR DO CAMPO QUE ESTOU VALIDANDO
	cVALCPO := M->ZF6_CERTIF        
	nPosCGC := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_CNPJ"})
    cTIPOFOR:= Posicione("SA2",3,xfilial("SA2")+ acols[n, NPOSCGC] , "A2_IDFOR" ) 

	If cTipoFor <> "3" //Se nao For Tipo de Fornecedor 
		
		IF !EMPTY(cVALCPO) //NAO ESTA VAZIO!!!
			
			DBSELECTAREA("ZF7")
			DBSETORDER(1)
			IF DBSEEK(xFILIAL("ZF7")+cVALCPO,.T.) //PESQUISO NO ZF7 PELO NUMERO DO CERTIFICADO
				//VERIFICO SE O MESMO ESTÝ CANCELO OU ENCERRADO
				//ESTANDO CANCELADO OU ENCERRADO AVISO AO USER!!!
				IF ZF7->ZF7_STATUS == 'C'
					IW_MsgBOX("Certificado cancelado! Escolha outro.","Certificado","INFO")
					lRET := .F.
					RETURN(lRET)
				ENDIF
				
				cQuery := "SELECT 	*   "
				cQuery += "FROM " + RetSQLName("ZF6") + " ZF6 " 
				cQuery += "	WHERE 	ZF6_CERTIF = '" + cVALCPO + "' AND "
				cQuery += " 		ZF6_FILIAL = '"+xFILIAL("ZF6")+ "' AND " 
				cQuery += " 		ZF6.D_E_L_E_T_ <> '*' " 
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB1",.F.,.T.)                       
				DbGoTop()
				
				IF !EOF()
					IW_MsgBOX("Este certificado já foi utilizado na coleta: "+TB1->ZF6_COLETA+". Escolha outro.","Certificado Utilizado!","INFO")
					lRET := .F.
					DBSELECTAREA("TB1")
					TB1->(DBCLOSEAREA())
					RETURN(lRET)
				ENDIF
					DBSELECTAREA("TB1")
					TB1->(DBCLOSEAREA())	
				//SE EU NAO ENCONTREI O CERTIFICADO CADASTRADO,
				//AVISO AO USER!!! 
			ELSE
				IW_MsgBOX("Certificado não existe! Escolha outro.","Certificado","INFO")
				lRET := .F.
				RETURN(lRET)
			ENDIF
    	Else
    		MsgAlert( "Certificado nao foi preenchido!!!" )
    		lRET := .F.
			RETURN(lRET)
    	EndIf
    	
    ELSE
    	IF !EMPTY(cVALCPO) //NAO ESTA VAZIO!!! 
			MsgAlert( "Fornecedor Autorizado , nao necessita de Certificado!" )
			M->ZF6_CERTIF := SPACE(LEN(M->ZF6_CERTIF)) 
    		lRET := .T.
			RETURN(lRET)                                             
	    Endif

	ENDIF
	DBSELECTAREA("ZF7")

ENDIF
	
/*//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄI8¿
//³VALIDO O CAMPO CNPJ DO FORNECEDOR DE OLEO COM 
// O CODIGO DO MUNICIPIO ZF6_MUNCOL E DEPOIS COM 
/³ O CODIGO DO MOTORISTA ZF5_MOT PARA SABER SE
// PERTENCE A REGIÃO DA COLETA.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄI8Ù*/
IF "ZF6_CNPJ" $cCAMPO
	//PASSO O VALOR DO CAMPO QUE ESTOU VALIDANDO
	cVALCPO := M->ZF6_CNPJ
	 /*
	IF !EMPTY(cVALCPO) //SE NAO ESTA VAZIO!!!
		DBSELECTAREA("SA2")
		DBSETORDER(3)//FILIAL+CNPJ/CPF
		DBSEEK(xFILIAL("SA2")+cVALCPO)
		//PEGO CODIGO E LOJA DO MOTORA!
		cCODMOT := SA2->A2_COD
		cLOJMOT	:= SA2->A2_LOJA 

        IF EMPTY(SA2->A2_MUNCOL)
			IW_MsgBOX("Fornecedor sem Município de Coleta cadastrado. Favor cadastrar ou informar.","Sem Município!","INFO")
			lRET := .F.
			RETURN(lRET)
        ENDIF
	ENDIF
	*/
ENDIF	

RETURN(lRET)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PSF100Grv ³ Autor ³ FABIO BRIDDI         ³ Data ³05/04/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ OPCAO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function PSF100Grv( nOpcx )

Local bCampo	:= { |nCpo| Field(nCpo) }
Local nCntFor	:= 0
Local nCntFo1	:= 0
local ni
*********************************************************************
//Estas variaveis serão usadas na Compensação entre a Coleta as PAs!!
*********************************************************************
PRIVATE	_aTitulos 	:= {}
PRIVATE	_aRecNo		:= {}
PRIVATE	_cPrefixo 	:= ""
PRIVATE	_cNumero	:= ""
PRIVATE	_cTipoTit 	:= ""
PRIVATE	_cFornece 	:= ""
PRIVATE	_cLoja 		:= ""
PRIVATE	_cSaldo		:= 0
PRIVATE	_nValor		:= 0
PRIVATE	_cParcela 	:= ""
PRIVATE	_nMoeda		:= 1
PRIVATE	_dBaixa		:= dDataBase
PRIVATE	nValTot		:= 0, nPosSaldo:=0, nPosValor:=0
PRIVATE	_cBanco		:= ""
PRIVATE _nHdlPrv	:=0
PRIVATE _nQtdeZf6   :=0
PRIVATE _nValZf5    :=0
PRIVATE nPrcUnit    :=0
PRIVATE nCntDocNF   :=0
PRIVATE cDocNFaux   := ""
PRIVATE dDtAux      := dDatabase 

If	nOpcx == 5				//-- Excluir
	//Begin Transaction   - andre luis - 08/10/2014
        DbSelectArea('ZF6')
		DbSetOrder( 1 ) //-- AD2_FILIAL+AD2_COD+AD2_ITEM
		DbSeek( xFilial( 'ZF6' ) + M->ZF5_COLETA, .F. ) // DBSEEK(FILIAL,CHAVE,.F.->EXATAMENTE)
		Do While ZF6_FILIAL + ZF6_COleta == xFilial( 'ZF5' ) + M->ZF5_COLETA .AND. !EOF()
	 		  RecLock('ZF6',.F.) // .F. ALTERANDO, .T. INCLUINDO UM REGISTRO
			  DbDelete()
			  MsUnLock()
			  DbSkip()
		EndDo
        DbSelectArea('ZF5')
	    RecLock('ZF5',.F.)
	    DbDelete()
        MsUnLock()
	//End Transaction  - andre luis - 08/10/2014
EndIf

If	nOpcx == 3 .Or. nOpcx == 4 //-- Incluir ou Alterar
	          
	//
	//----------------------------------------------------------------------------------------
	// Verifica se a coleta ja esta gravado no banco de dados
	//----------------------------------------------------------------------------------------
	//
	
	If	nOpcx == 3
		
		cQuery := ""
		cQuery += " SELECT ZF5_COLETA "
		cQuery += " FROM " + RetSQLName( "ZF5")
		cQuery += " WHERE ZF5_FILIAL = '" + xFILIAL( "ZF5") + "' AND " 
		cQuery += "		  ZF5_COLETA = '" + M->ZF5_COLETA   + "' AND "
		cQuery += " 	  D_E_L_E_T_ <> '*' " 
		
		cQuery := ChangeQuery( cQuery)
		DbUseArea( .T., "TOPCONN", TCGENQRY( ,,cQuery), "TRB01", .F., .T.)
		DbGoTop()
				
		IF !Eof()

			M->ZF5_COLETA := GetSxeNum( "ZF5", "ZF5_COLETA")
            
			IW_MSGBOX( "N° da coleta foi alterada para " + M->ZF5_COLETA + " ", "Atenção", "Info")
			
		Endif
		Dbselectarea( "TRB01")
		TRB01->( DbCloseArea())	

	Endif
	
	//----------------------------------------------------------------------------------------
	//----------------------------------------------------------------------------------------
	//


	
	//Begin Transaction  //andre luis 08/10/2014
	    
	    If nOpcx == 4	//
	                       
	 		DbSelectArea("ZF5")
			For nCntFor := 1 to fCount() //-- fCount() RETORNA QTDE DE CAMPOS DE UMA TABELA
				If ZF5->&(Fieldname(nCntFor)) <> M->&(Fieldname(nCntFor)) 
										  //ENTAO ALTEROU --
										  
					GravaLogCmp( Fieldname(nCntFor) , ZF5->&(Fieldname(nCntFor)) , M->&(Fieldname(nCntFor)) ) 
				
				EndIf	
			Next
		EndIf
		
		
		// grava o cabecalho
		DbSelectArea("ZF5")
		Reclock("ZF5",nOpcx==3)
		For nCntFor := 1 to fCount() //-- fCount() RETORNA QTDE DE CAMPOS DE UMA TABELA
			Fieldput(nCntFor,M->&(Fieldname(nCntFor)))  //-- GRAVA O CONTEUDO NO CAMPO
								  //-- FiledName() - RETORNA O NOME DO CAMPO
		Next
		ZF5->ZF5_FILIAL	:= xFilial("ZF5")
	    ZF5->ZF5_SALDO  := M->ZF5_VLRTOT
		MsUnlock()
		
		
        DbSelectArea('ZF6')
		DbSetOrder( 1 )
		For nCntFor := 1 To Len( aCols )
			If	!GDDeleted( nCntFor )		// SE LINHA NAO ESTA DELETADA PODE SER GRAVADA
				If	ZF6->( DbSeek( xFilial('ZF6') + M->ZF5_COLETA + GDFieldGet( 'ZF6_ITEM', nCntFor ), .F. ) )
					RecLock('ZF6',.F.) // .F. ALTERANDO
				Else
					RecLock('ZF6',.T.) // .T. INCLUINDO UM REGISTRO
				EndIf
				For nCntFo1 := 1 To Len(aHeader)
					If	aHeader[nCntFo1,10] != 'V' //-- SE NAO E CAMPO VIRTUAL
   		         		FieldPut(FieldPos(aHeader[nCntFo1,2]), aCols[nCntFor,nCntFo1]) //-- GRAVA UM CAMPO NUMA TABELA
	    			EndIf
				Next
				ZF6->ZF6_FILIAL	:= xFilial('ZF6')
				ZF6->ZF6_COLETA := M->ZF5_COLETA
				ZF6->ZF6_CODPRO := M->ZF5_CODPRO
				ZF6->ZF6_DESPRO := M->ZF5_DESPRO
				ZF6->ZF6_UM     := POSICIONE("SB1",1,xFilial("SB1")+M->ZF5_CODPRO,"B1_UM")
				ZF6->ZF6_STATUS := M->ZF5_STATUS
				ZF6->ZF6_SALDO  := ZF6->ZF6_QTDE
				MsUnLock()
			Else
				If	ZF6->( MsSeek( xFilial('ZF6') + M->ZF5_COLETA + GDFieldGet( 'ZF6_ITEM', nCntFor ), .F. ) )
					RecLock('ZF6',.F.)
					ZF6->(DbDelete())
					MsUnLock()
				EndIf
			EndIf
		Next
		
		IF !Empty( ZF5->ZF5_PLVeic )
			
			DbSelectArea("DA3")
			DbSetOrder(1)
			If DbSeek( xFilial("DA3") + ZF5->ZF5_PLVeic ) 
				If ZF5->ZF5_KmRet > 0 
					RecLock("DA3",.f.)
					DA3->DA3_KM := ZF5->ZF5_KmRet
					MsUnLock()
				EndIf				
		    EndIf 
		    
		EndIf


		//bAIXA OS AUTO TRACK
		cUltVeic :=	ZF5->ZF5_PLVEIC
		aTRack   := {}

	 	// Valida o Veículo , para pegar o Nr ID Auto track
		DA3->( DbSetOrder(3) ) // DA3_FILIAL + DA3_PLACA
		DA3->( DbSeek(xFilial("DA3") + cUltVeic ) )
		
		cQuery := " SELECT XYZ.*, CONVERT( CHAR(10), CONVERT( DATETIME, XYZ.IIRTN_PositionTime, 103), 103)    as DataCertificado "
		cQuery += " FROM ReturnMessage_IIRTN XYZ "
		cQuery += "	WHERE IIRTN_MCTADDRES = '" + Trim(DA3->DA3_IDAUTR) + "'"  
		cQuery += "  And Substring(IIRTN_TEXT,1,1) = '_' "     
		cQuery += "  And IIRTN_IMPSIGA Is Null "     
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.)                       
		DbGoTop()
		While !Eof()
		
			aTexto := U_DesmText( TRABA->IIRTN_Text, "_" )	// Desmembra o texto do registro do autotrack
			// aTexto :=  U_DesmText ( "_243618_92647023000291_400_0_20" , "_" ) 
			// 1) NRO CERTIFICADO
			// 2) CNPJ ou CPF DO FORNECEDOR
			// 3) QUANTIDADE DE LITROS (INTEIRO)
			// 4  VALOR INTEIRO
			// 5) VALOR DECIMAL
			
			If Len( aTexto ) >= 5  	

				cNrCertif := aTexto[1][1]
				
				nPosCerti   := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_CERTIF"}) //PEGO A POSIÇÃO Do CERTIFICADO
	    		
		    	nPos := aScan( aCols ,   {|x| x[nPosCerti] == cNrCertif }) 
		    
		    	If nPos > 0 //CErtificado esta lancado no Mapa

 						//           1         2	        3        4        5      									6 					7 
					aAdd( aTRack, { .f. , CtoD("") ,   cNrCertif,   0    ,TRABA->IIRTN_AccountNumber, TRABA->IIRTN_MctAddres, 	TRABA->IIRTN_GRMN  } )        

				EndIf	    	
	    	EndIf
	    	
	    	             
			DbSelectArea("TRABA")
			DbSkip()   
	    EndDo                    
	    TRABA->( DbCloseArea() )
	    *****************
	    
		
	  	//Verifica os selecionados	
	  	For nI := 1 To Len( aTRack)
	  	
			//Update na tabela
			cUpDate := " UPDATE ReturnMessage_IIRTN "
			cUpDate += " SET	IIRTN_IMPSIGA	=	'S' "
			cUpDate += " WHERE IIRTN_AccountNumber = " + Trim(Str(aTrack[nI][5]))
			cUpDate += "   AND IIRTN_MctAddres     = " + Trim(Str(aTrack[nI][6]))
			cUpDate += "   AND IIRTN_GRMN          = " + Trim(Str(aTrack[nI][7]))
			TcSqlExec(cUpDate)   

	  	Next





		
	//End Transaction  //andre Luis 08/10/2014
EndIf


If	nOpcx == 6 //-- Gerar Pedido de Compra
    
    
    lGerouSC7 := .f.
	_nValZf5  := ZF5->ZF5_VALCER	                                              
	
	//pagamento no ato em branco ou não pago.
	
	//cQuery := "SELECT ZF5_VALCER, SUM(ZF6_QTDE) AS 'QTDE'  FROM " + RetSQLName("ZF5") + " ZF5 "
	//cQuery += " INNER JOIN " + RetSqlName("ZF6") + " ZF6 ON ZF6_COLETA = ZF5_COLETA "
	//cQuery += " WHERE ZF6_FILIAL  = '" + xFilial("ZF6")  + "'" 
	//cQuery += "   AND ZF5_FILIAL  = '" + xFilial("ZF5")  + "'"
	//cQuery += "   AND ZF6_COLETA  = '" + ZF5->ZF5_COLETA + "'"
	//cQuery += "   AND ZF6_PGTATO  <> 'N'" //cQuery += "   AND ZF6_PGTATO  = 'S'"
	//cQuery += "   AND ZF5.D_E_L_E_T_ <> '*' " 
	//cQuery += "   AND ZF6.D_E_L_E_T_ <> '*' " 
	//cQuery += " GROUP BY ZF5_VALCER"
	
	cQuery := "SELECT ZF6_COLETA, SUM(ZF6_QTDE) AS 'QTDE' , SUM(ZF6_TOTAL) AS 'VLRTOT' FROM " + RetSqlName("ZF6") + " ZF6 " 
	cQuery += " WHERE ZF6_FILIAL  = '" + xFilial("ZF6")  + "'" 
	cQuery += "   AND ZF6_COLETA  = '" + ZF5->ZF5_COLETA + "'"
	cQuery += "   AND ZF6_PGTATO  <> 'N'" //cQuery += "   AND ZF6_PGTATO  = 'S'"
	cQuery += "   AND ZF6.D_E_L_E_T_ <> '*' " 
	cQuery += " GROUP BY ZF6_COLETA"
	//MemoWrite("D:\TOTVS\ERP_TESTE\Protheus10\Protheus_Data\cprova\Sql\ZF6_a.SQL", cQuery)
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TRB01", .F., .T.)
	DbSelectArea('TRB01')
	DbGoTop()
	While !Eof()
	
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pedido de Compra de Fornecedor que pagou no ato.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/

		nPosItem    := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_ITEM"	})
		nPosQtde    := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_QTDE"	})
		nPosPrUnit  := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_PRUNIT"	})
		nPosValor   := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_TOTAL"	})
		nPosTes     := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_TES"	})
		nPosArm     := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_ARMAZ"	})
		nPosCCusto  := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_CCUSTO"	})
		aCabec := {}
		aItens := {}
		
		***
	    //cCodPC := GetSxeNum("SC7","C7_NUM")
		
		
		cCodPC := ""
		                                                            
		cQuery := ""
		cQuery := cQuery + " SELECT MAX(C7_NUM) AS NPED "
		cQuery := cQuery + " FROM "+ RETSQLNAME("SC7") +" SC7 "
		cQuery := cQuery + " WHERE SC7.C7_NUM > '102833' "
		cQuery := cQuery + " AND SC7.C7_NUM < 'C00000' "

		If Select("TMP1") <>  0
			TMP1->(DbCloseArea())
		EndIf

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP1",.T.,.T.)

	    DbSelectArea('TMP1')

	    cCodPC 	:= Val(TMP1->NPED)
	    DbSelectArea('TMP1')
	    DbCloseArea()
	    
	    cCodPC 	:= StrZero( (cCodPC + 1),6)
	 	
	 	 
		cSolicit := Substr(Alltrim(UsrFullName()),1,30) // Modificado devido a erro na gravação do pedido. Mauro - Solutio. 25/01/2018. // UsrRetName( RetCodUsr() )

		
        **********

   	 	_cFornec  := ZF5->ZF5_CODMOT
    	_cLoja    := ZF5->ZF5_LOJMOT
    	_cNomeFor := ""

	    IF ZF5->ZF5_CODTRA <> '000028' //PETROQUIMICA
	    
		    DbSelectarea("SA4")
			DbSetOrder(1)
			DbSeek( xFilial("SA4") + ZF5->ZF5_CODTRA )
			If !Empty( SA4->A4_FORNECE ) .And. !Empty( SA4->A4_LOJA )
				_cFornec := SA4->A4_FORNECE
				_cLoja   := SA4->A4_LOJA
				
		    EndIf
		 EndIf
	    
	    _cNomeFor := Posicione("SA2",1, xFilial("SA2") + _cFornec +	_cLoja  , "A2_NREDUZ" )
	    dDtAux := dDataBase
	    dDataBase := ZF5->Zf5_DtSaid

	    //Cabecalho Pedido de Compras
		aadd( aCabec, {"C7_FILIAL"	, xFilial("SC7")	,Nil})
		aadd( aCabec, {"C7_NUM"		, cCodPC            ,Nil})
		aadd( aCabec, {"C7_EMISSAO"	, dDataBase		    ,Nil})
		aadd( aCabec, {"C7_FORNECE"	, _cFornec          ,Nil})
		aadd( aCabec, {"C7_LOJA"	, _cLoja            ,Nil})
		aadd( aCabec, {"C7_COND"	, "001"			    ,Nil})
		aadd( aCabec, {"C7_CONTATO"	, ""				,Nil})
		aadd( aCabec, {"C7_FILENT"	, ""				,Nil})
		aadd( aCabec, {"C7_CONTATO"	, ""				,Nil})
		aadd( aCabec, {"C7_PLACA"	, ZF5->ZF5_PLVEIC   ,NIL}) 
		aadd( aCabec, {"C7_FILENT"	, ""				,Nil})
		aadd( aCabec, {"C7_COLETA"	, ZF5->ZF5_COLETA   ,Nil})
		aadd( aCabec, {"C7_SOLICIT"	, alltrim(cSolicit)   , Nil})
                                               
	    cLocPad := Posicione("SB1",1,xFilial("SB1")+ZF5->ZF5_CODPROD,"B1_LOCPAD")
	    cTes    := Posicione("ZF6",1,xFilial("ZF6")+ZF5->ZF5_COLETA ,"ZF6_TES"  )        

		//_nValZf5  := TRB01->ZF5_VALCER
		_nValZf5  := TRB01->VLRTOT
		_nQtdeZf6 := TRB01->QTDE

  		DbSelectArea('TRB01')
		DbSkip()
	
	EndDo
	TRB01->(DbCloseArea())
   
   
   
	nPrcUnit := ( _nValZf5 / _nQtdeZf6 )
	
	if _nQtdeZf6 > 0
	
		aLinha	:= {{"C7_NUM"	    , cCodPC         	               , NIL},;
				   {"C7_EMISSAO"	, dDataBase			               , NIL},;
				   {"C7_FORNECE"	, _cFornec 			               , NIL},;
				   {"C7_LOJA"		, _cLoja			               , NIL},; 
				   {"C7_PLACA"		, ZF5->ZF5_PLVEIC	               , NIL},; 
				   {"C7_COND"		, "001"				               , NIL},;
				   {"C7_CONTATO"	, ""					           , NIL},;
			  	   {"C7_FILENT"	    , ""					           , NIL},;
				   {"C7_MOEDA"		, 1					               , NIL},;
				   {"C7_TXMOEDA"	, 0				                   , NIL},;
				   {"C7_ITEM"		, "0001"     		               , NIL},;
				   {"C7_PRODUTO"	, ZF5->ZF5_CODPROD 	               , Nil},;
				   {"C7_QUANT"		, _nQtdeZf6	                       , NIL},;       // COLOCA QUANTIODADE DA QUERY 		//{"C7_QUANT"		,ZF5->ZF5_QBRUTA	,NIL},;                  //COLOCA QUANTIODADE DA QUERY
				   {"C7_PRECO"		, nPrcUnit                         , NIL},;       // COLOCA QUANTIODADE DA QUERY 		//{"C7_PRECO"		,(ZF5->ZF5_VALCER/ZF5->ZF5_QBRUTA),NIL},;    //COLOCA QUANTIODADE DA QUERY
				   {"C7_TOTAL"		, (_nQtdeZf6 * nPrcUnit )          , NIL},;       // {"C7_TOTAL"		, ZF5->ZF5_VALCER                  , NIL},
				   {"C7_TES"		, cTes        		               , NIL},;
				   {"C7_LOCAL"		, cLocPad    		               , NIL},;
				   {"C7_NATUREZ"	, "0000000001"  		           , NIL},;
				   {"C7_CC"		    , "99"				               , NIL},;   
				   {"C7_MODALID"	, "C"				               , NIL},;
				   {"C7_COLETA"	    , ZF5->ZF5_COLETA	               , NIL}}
				
	    aAdd(aItens,aLinha)

		lMsErroAuto := .F.
		//Begin Transaction
		
		Mata120(1,aCabec,aItens,3)
		
		If !lMsErroAuto
           
			/*
		    //Colocado em 27/05/09 - verifica se tem diferenca no arrendondamento                                    
		    DbSelectArea("SC7")
		    If cCodPC <> SC7->C7_Num
		    	DbSetOrder(1)
		    	DbSeek( xFilial("SC7") + cCodPC )
		    EndIf
			
			 //Verifico o Valor
			 If SC7->C7_Total <> ZF5->ZF5_VALCER
				RecLock("SC7",.f.)
				SC7->C7_Total := ZF5->ZF5_VALCER
				MsUnLock()
		    EndIf
		    */
		    
		    /*
		    DbSelectArea("ZF5")
		    RecLock("ZF5",.F.)
		    ZF5->ZF5_STATUS := "S"
            MsUnLock()                  
            */
        
            
            
        	ConfirmSX8()                  
            
            lGerouSC7 := .t.
        	
			cUpDate := "UPDATE "	+ RetSqlName("ZF6")	+ "  " 	+ CHR(13) + CHR(10)
			cUpDate += "SET	ZF6_STATUS	=	'S',"							+ CHR(13) + CHR(10)
			cUpDate += "    	ZF6_PCOMPR	=	'"	+ cCodPC        	+ "' "	+ CHR(13) + CHR(10)
			cUpDate += "WHERE	ZF6_FILIAL	=	'"	+ xFilial("SF6")	+ "' " 	+ CHR(13) + CHR(10)
			cUpDate += "AND		ZF6_COLETA	=	'"	+ ZF5->ZF5_COLETA	+ "' " 	+ CHR(13) + CHR(10)
			cUpDate += "AND		D_E_L_E_T_	<>	'*' " 							+ CHR(13) + CHR(10)
			TcSqlExec(cUpDate)   
			Iw_MsgBox("Pedido de Compra: " + cCodPC + ", Incluido com sucesso! ","Inclusão de Pedido","INFO")
		
			
			
			*******************************************************************************************************
			** Fernando Mazza -> 16/2/16 -> U_F680Lanc( Tipo , Fornec, Loja, Data, Valor , Histor )
			** Chamada da funcao q grava o Extrato On Line, Grava Saida Saldo p/Motorista, mais Frete e Despesas.
			******************************************************************************************************     
			If ZF5->ZF5_CODTRA == '000028' //PETROQUIMICA 
			
				cNumZK3 := U_F680Lanc( "N", ZF5->ZF5_CODMOT, ZF5->ZF5_LOJMOT , ZF5->ZF5_DTSAID , ZF5->ZF5_VALCER , "REGISTRO COLETA:" + ZF5->ZF5_COLETA  )  
				RecLock("ZF5",.f.)
				ZF5->ZF5_NUMZK3 := cNumZK3
				MsUnLock()
				
	            If ZF5->ZF5_DIFFRT > 0 //Frete Lancado na Coleta
					cNumZK3 := U_F680Lanc( "F", ZF5->ZF5_CODMOT, ZF5->ZF5_LOJMOT , ZF5->ZF5_DTSAID , ZF5->ZF5_DIFFRT , "FRETE/DESPESA REG.COL.: " + ZF5->ZF5_COLETA  )  			                                                                              
					RecLock("ZF5",.f.)
					ZF5->ZF5_ZK3FRE := cNumZK3
					MsUnLock()
				EndIf		
			
			EndIf
			
	        ********************************************************************************************         


			*************************************************************************************************
			*****AGORA VAMOS GRAVAR O DOCUMENTO NAO FISCAL, SÓ PARA FAZER A COMPENSACAO DOS ADIANTAMENTOS
			*************************************************************************************************
			
	        aAutoCab   := {}
   		    aAutoItens := {} 
   		 	 
       	    cSerNF  := GetMv("MV_SERCOLE")
       	   
       	    lTemNF  := .f.
       	    cDocAux :=  ""                                
		    cQuery := "SELECT DISTINCT ZF6_NF FROM " + RetSQLName("ZF6") 
		    cQuery += " WHERE ZF6_FILIAL  = '" + xFilial("ZF6")  + "'"
		    cQuery += "   AND ZF6_COLETA  = '" + ZF5->ZF5_COLETA + "'" 
			cQuery += "   AND ZF6_PGTATO  <> 'N'" //cQuery += "   AND ZF6_PGTATO  = 'S'"		    
		    cQuery += "   AND D_E_L_E_T_ <> '*' " 
		    cQuery := ChangeQuery(cQuery)
		    dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TJ1", .F., .T.)
		    
		    If !EoF() .And. !Empty( Trim( TJ1->ZF6_NF ) )       
      	    	lTemNF  := .t.	       	 
          		cDocAux :=  TJ1->ZF6_NF
       		EndIf               
       		TJ1->( DbCloseArea() )
       	
	       	cDocNF := ZF5->ZF5_COLETA
	       	lLanca := .t.
       	                  	
       		If lTemNF 
       	     
       			If MsgYesNo( "Neste Registro de Coleta, existe uma NF: " + cDocAux + " . Deseja incluir a NF com esta numeracao ? " )
       				
       				MATA103()    
       			
       				lLanca := .f.	
					       					       			
       			EndIf
       	          
       		EndIf
       	
			If lLanca	       	
			
		       	DbSelectArea("SF1") 
				aAutoCab :={{ "F1_TIPO"		, "N"			  , Nil }, ;
				 		    { "F1_FORMUL" 	, "N"             , Nil }, ;
				            { "F1_DOC"		, cDocNF          , Nil }, ;
							{ "F1_SERIE"	, cSerNF     	  , Nil }, ;
							{ "F1_EMISSAO"	, dDataBase       , Nil }, ;
							{ "F1_FORNECE"	, _cFornec		  , Nil }, ;
							{ "F1_LOJA"		, _cLoja		  , Nil }, ;
							{ "F1_ESPECIE"	, "NFE"           , Nil }, ;
							{ "F1_COND"		, "001"     	  , Nil },;              
							{ "E2_NATUREZ"	, "50000"     	  , Nil }}              
						    
			    nVlrSe2 := 0
				cQuery := "SELECT R_E_C_N_O_ RECSC7 "
				cQuery += " FROM " + RetSQLName("SC7") 
				cQuery += " WHERE C7_FILIAL  = '" + xFilial("SC7")  + "'"
				cQuery += "   AND C7_COLETA  = '" + ZF5->ZF5_COLETA + "'"
				cQuery += "   AND C7_FORNECE = '" + _cFornec		 + "'"
				cQuery += "   AND C7_LOJA    = '" + _cLoja			 + "'"
				cQuery += "   AND D_E_L_E_T_ <> '*' " 
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.)
				While !EoF()        
	
				  	DbSelectArea("SC7")
		    	 	DbGoto( TW1->RECSC7 )                  
		    	 	
		    	 	cCfop := Posicione("SF4",1,xFilial("SF4")+SC7->C7_TES,"F4_CF")
		    	 
					aItem  := { { 'D1_ITEM'   , SC7->C7_ITEM				, Nil }, ;
								{ 'D1_DOC'    , cDocNF      				, Nil }, ;
								{ 'D1_SERIE'  , cSerNF      				, Nil }, ;
								{ 'D1_FORNECE', SC7->C7_FORNECE				, Nil }, ;
								{ 'D1_LOJA'   , SC7->C7_LOJA				, Nil }, ;
								{ 'D1_COD'    , SC7->C7_PRODUTO				, Nil }, ;
								{ 'D1_QUANT'  , SC7->C7_QUANT				, Nil }, ;
								{ 'D1_VUNIT'  , SC7->C7_PRECO				, Nil }, ;
								{ 'D1_TOTAL'  , SC7->C7_TOTAL				, Nil }, ;
								{ 'D1_TES'    , SC7->C7_TES    				, Nil }, ;
								{ 'D1_CF'     , cCfop        				, Nil }, ;
								{ 'D1_PEDIDO' , SC7->C7_NUM					, Nil }, ;
								{ 'D1_ITEMPC' , SC7->C7_ITEM				, Nil }, ;
								{ 'D1_CONTA'  , SC7->C7_CONTA  				, Nil }, ;
								{ 'D1_CC'     , SC7->C7_CC					, Nil }}
                                            

					nVlrSe2 += SC7->C7_TOTAL
					aAdd( aAutoItens, aItem )
	
		            DbSelectArea("SF4")
		            DbSetOrder(1)
				    DbSeek(xFilial('SF4')+SC7->C7_TES  )  
					
					DbSelectArea("TW1")
		 			DbSkip()
		 		
		 		EndDo    
				TW1->( DbCloseArea() )
				
				If Len( aAutoItens ) > 0
				
					lMsErroAuto := .f.
			 		MSExecAuto( {|w,x,y,z| Mata103( w, x, y, z ) }, aAutoCab, aAutoItens, 3, NIL )
					
					If lMsErroAuto
						MostraErro()
					Else
						Iw_MsgBox("NF Entrada: " + cSerNF +  " | " + cDocNF + ", Incluido com sucesso! ","Inclusão de NFE","INFO")
						
						//ATUALIZA O CONTAS A PAGAR
					    cQuery := "SELECT R_E_C_N_O_ RECSE2 "
						cQuery += "FROM " + RetSQLName("SE2") 
						cQuery += "     WHERE E2_PREFIXO = '" + cSerNF          + "'"
						cQuery += "       AND E2_NUM     = '" + cDocNF          + "'"
						cQuery += "       AND E2_FORNECE = '" + _cFornec        + "'"
						cQuery += "       AND E2_LOJA    = '" + _cLoja          + "'"
						cQuery += "       AND D_E_L_E_T_ <> '*' " 
						cQuery := ChangeQuery(cQuery)
						DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB4",.F.,.T.)                       
						If !EOF() .And. !empty( RECSE2 )
						         
							While !Eof() 
						
								DbSelectArea("SE2")
								DbGoto( TB4->RECSE2 )   
							
								RECLOCK("SE2",.F.)                
								SE2->E2_MOTORIS := ZF5->ZF5_CODMOT						
								SE2->E2_MOTLOJA := ZF5->ZF5_LOJMOT
								SE2->E2_DESCMOT := ZF5->ZF5_NOMMOT
								SE2->E2_OBSFIN  := ZF5->ZF5_OBSFIN						
								MSUNLOCK()
								          
								_aRecNo		:= TB4->RECSE2		//Registro recém gravado no SE2 pelo Autoexec!!!
															
								DbSelectArea("TB4")
						    	DbSkip()
							
							EndDo
							TB4->( DbCloseArea() )
				  
			            Else
				
							TB4->( DbCloseArea() )
				  
							//Bug no sistema - 24/05/17 - Fernando Mazza -> Nao esta criando SE2 via rotina auotmatica mesmo com TES gera Dup=S
							
					       	DbSelectArea("SF1") 
							DbSelectArea("SE2")  							    
						
							RecLock("SE2",.T.)   
							SE2->E2_FILIAL  := xFilial("SE2")
							SE2->E2_PREFIXO := cSerNF
							SE2->E2_NUM     := cDocNf
							SE2->E2_TIPO    := "NF "
							SE2->E2_NATUREZ := "50000"
							SE2->E2_FORNECE := _cFornec
							SE2->E2_LOJA    := _cLoja
							SE2->E2_NOMFOR  := Posicione("SA2",1,xFilial("SA2")+_cFornec+_cLoja ,"A2_NREDUZ" )
							SE2->E2_VENCREA := dDataBase
							SE2->E2_VENCTO  := dDataBase
							SE2->E2_VLCRUZ  := nVlrSe2
							SE2->E2_VALOR   := nVlrSe2
							SE2->E2_SALDO   := nVlrSe2
							
							SE2->E2_EMISSAO := dDataBase
							SE2->E2_EMIS1   := dDataBase
							SE2->E2_ORIGEM  := "MATA100"
							SE2->E2_FILORIG := "01"
							SE2->E2_MOEDA   := 1
							SE2->E2_LA      := "N"
							
							SE2->E2_MOTORIS := ZF5->ZF5_CODMOT						
							SE2->E2_MOTLOJA := ZF5->ZF5_LOJMOT
							SE2->E2_DESCMOT := ZF5->ZF5_NOMMOT
							SE2->E2_OBSFIN  := ZF5->ZF5_OBSFIN						
							
							MSUNLOCK()
													
							_aRecNo		:= Recno()
							
						EndIf
						
			  
						  	//Atualização das varieis que serão usadas 
							//na compensação das PAS
							_cPrefixo 	:= SE2->E2_PREFIXO
							_cNumero  	:= SE2->E2_NUM
							_cTipoTit 	:= SE2->E2_TIPO
							_cFornece 	:= SE2->E2_FORNECE
							_cLoja 		:= SE2->E2_LOJA
							_cSaldo		:= SE2->E2_SALDO
							_nValor		:= SE2->E2_VALOR
							_cParcela 	:= SE2->E2_PARCELA
							_dBaixa		:= dDataBase
							_cNaturez	:= SE2->E2_NATUREZ
											                
						
			  
					  	//Selecao para Compensacao dos adiantamentos
						//////////////////////////////
						// Joao Mattos - 09/04/2010 //
						//COLOCADO AQUI , FERNANDO MAZZAROLO 22/04/10
						//////////////////////////////
				  //		lOk := U_PSF100CMP()	
						//////////////////////////////
						// Joao Mattos - 09/04/2010 //
						//////////////////////////////
					
			  
					EndIf
			
				EndIf
			
			EndIf
				
		Else
			
			MostraErro()
			Rollbacksx8() 
		
		EndIf
	
		//	End Transaction
	
	EndIf
	
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÿ>¿
		//³Query para pegar a quan tidade de óleo ZF6 do fornecedor que não pagou no Ato = Não³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÿ>Ù
		*/                                               
		
		cQuery := "SELECT ZF5_VALCER, ZF6_QTDE, ZF6_DATA, ZF6_TOTAL,ZF6_NF , ZF6_TES , A2_COD, A2_LOJA, A2_NOME, A2_TRANSP FROM  " + RetSQLName("ZF5") + " ZF5 " 
		cQuery += " INNER JOIN " + RetSqlName("ZF6") + " ZF6 ON ZF6_COLETA = ZF5_COLETA "
		cQuery += " INNER JOIN " + RetSqlName("SA2") + " SA2 ON A2_COD = ZF6_CODFOR "
		cQuery += " WHERE ZF6_FILIAL  = '" + xFilial("ZF6")  + "'"
		cQuery += "   AND ZF5_FILIAL  = '" + xFilial("ZF5")  + "'"
		cQuery += "   AND A2_FILIAL  = '"  + xFilial("SA2")  + "'"
		cQuery += "   AND ZF6_COLETA  = '" + ZF5->ZF5_COLETA + "'"
	   	cQuery += "   AND ZF6_PGTATO  = 'N'" //cQuery += "   AND ZF6_PGTATO  <> 'S'"
		cQuery += "   AND ZF5.D_E_L_E_T_ <> '*' " 
		cQuery += "   AND ZF6.D_E_L_E_T_ <> '*' " 
		cQuery += "   AND SA2.D_E_L_E_T_ <> '*' " 
		MemoWrite("D:\TOTVS\ERP_TESTE\Protheus10\Protheus_Data\cprova\Sql\ZF6_b.SQL", cQuery)
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TRB02", .F., .T.)
		
		DbSelectArea('TRB02')
		DbGoTop()
		While !Eof()        

		
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pedido de Compra de Fornecedor que pagou não no ato.        ³
			//³Lança o pedido de compra do fornecedor que não pagou no ato.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
		
			nPosItem    := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_ITEM"	})
			nPosQtde    := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_QTDE"	})
			nPosPrUnit  := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_PRUNIT"	})
			nPosValor   := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_TOTAL"	})
			nPosTes     := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_TES"	})
			nPosArm     := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_ARMAZ"	})
			nPosCCusto  := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_CCUSTO"	})
			aCabec := {}
			aItens := {}
		    
		    //cCodPC := GetSxeNum("SC7","C7_NUM")                              
			
			cCodPC := ""


			cQuery := ""
			cQuery := cQuery + " SELECT MAX(C7_NUM) AS NPED "
			cQuery := cQuery + " FROM "+ RETSQLNAME("SC7") +" SC7 "
			cQuery := cQuery + " WHERE SC7.C7_NUM > '102833' "
			cQuery := cQuery + " AND SC7.C7_NUM < 'C00000' "
	
			If Select("TMP1") <>  0
				TMP1->(DbCloseArea())
			EndIf
	
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP1",.T.,.T.)
	
		    DbSelectArea('TMP1')

		    cCodPC 	:= Val(TMP1->NPED)
		    DbSelectArea('TMP1')
		    DbCloseArea()
		    
		    cCodPC 	:= StrZero( (cCodPC + 1),6)
		    
		 	
			cSolicit := Substr(Alltrim(UsrFullName()),1,30)



	    	_cFornec  := TRB02->A2_COD
	    	_cLoja    := TRB02->A2_LOJA
	    	_cNomeFor := TRB02->A2_NOME  
	    	
	    	              
	    	_cTransp  := TRB02->A2_TRANSP                
	        
	        If !empty(_cTransp )
	        
	            DbSelectarea("SA4")
				DbSetOrder(1)
				DbSeek( xFilial("SA4") + _cTransp )
				If !Empty( SA4->A4_FORNECE ) .And. !Empty( SA4->A4_LOJA )
					_cFornec := SA4->A4_FORNECE
					_cLoja   := SA4->A4_LOJA
			    EndIf
			EndIf
		    
		    //_cNomeFor := Posicione("SA2",1, xFilial("SA2") + _cFornec +	_cLoja  , "A2_NREDUZ" )
		    dDtAux := dDataBase
		    dDataBase := ZF5->Zf5_DtSaid
	
		    //Cabecalho Pedido de Compras
			aadd( aCabec, {"C7_FILIAL"	, xFilial("SC7")	, Nil})
			aadd( aCabec, {"C7_NUM"		, cCodPC            , Nil})
			aadd( aCabec, {"C7_EMISSAO"	, dDataBase		    , Nil})
			aadd( aCabec, {"C7_FORNECE"	, _cFornec          , Nil})
			aadd( aCabec, {"C7_LOJA"	, _cLoja            , Nil})
			aadd( aCabec, {"C7_COND"	, "001"			    , Nil})
			aadd( aCabec, {"C7_CONTATO"	, ""				, Nil})
			aadd( aCabec, {"C7_FILENT"	, ""				, Nil})
			aadd( aCabec, {"C7_CONTATO"	, ""				, Nil})
			aadd( aCabec, {"C7_PLACA"	, ZF5->ZF5_PLVEIC   , NIL}) 
			aadd( aCabec, {"C7_FILENT"	, ""                , Nil})
			aadd( aCabec, {"C7_COLETA"	, ZF5->ZF5_COLETA   , Nil})
			aadd( aCabec, {"C7_SOLICIT"	, alltrim(cSolicit)   , Nil})
		                                               
		    cLocPad := Posicione("SB1",1,xFilial("SB1")+ZF5->ZF5_CODPROD,"B1_LOCPAD")
		    cTes    := TRB02->ZF6_TES //Posicione("ZF6",1,xFilial("ZF6")+ZF5->ZF5_COLETA ,"ZF6_TES"  )

			//nPrcUnit := (TRB02->ZF6_TOTAL / TRB02->ZF6_QTDE)
			
			if TRB02->ZF6_QTDE > 0
	
				aLinha	:= {{"C7_NUM"	    , cCodPC         	               , NIL},;
						   {"C7_EMISSAO"	, dDataBase			               , NIL},;
						   {"C7_FORNECE"	, _cFornec 			               , NIL},;
						   {"C7_LOJA"		, _cLoja			               , NIL},; 
						   {"C7_PLACA"		, ZF5->ZF5_PLVEIC	               , NIL},; 
						   {"C7_COND"		, "001"				               , NIL},;
						   {"C7_CONTATO"	, ""					           , NIL},;
					  	   {"C7_FILENT"	    , ""					           , NIL},;
						   {"C7_MOEDA"		, 1					               , NIL},;
						   {"C7_TXMOEDA"	, 0				                   , NIL},;
						   {"C7_ITEM"		, "0001"     		               , NIL},;
						   {"C7_PRODUTO"	, ZF5->ZF5_CODPROD 	               , Nil},;
						   {"C7_QUANT"		, TRB02->ZF6_QTDE                  , NIL},;       // COLOCA QUANTIODADE DA QUERY 		//{"C7_QUANT"		,ZF5->ZF5_QBRUTA	,NIL},;                  //COLOCA QUANTIODADE DA QUERY
						   {"C7_PRECO"		, (TRB02->ZF6_TOTAL/TRB02->ZF6_QTDE), NIL},;       // COLOCA QUANTIODADE DA QUERY 		//{"C7_PRECO"		,(ZF5->ZF5_VALCER/ZF5->ZF5_QBRUTA),NIL},;    //COLOCA QUANTIODADE DA QUERY
						   {"C7_TOTAL"		, TRB02->ZF6_TOTAL                 , NIL},;       // {"C7_TOTAL"		, ZF5->ZF5_VALCER                  , NIL},
						   {"C7_TES"		, cTes        		               , NIL},;
						   {"C7_LOCAL"		, cLocPad    		               , NIL},;
						   {"C7_NATUREZ"	, "0000000001"  		           , NIL},;
						   {"C7_CC"		    , "99"				               , NIL},;   
						   {"C7_MODALID"	, "C"				               , NIL},;
						   {"C7_COLETA"	    , ZF5->ZF5_COLETA	               , NIL}}
					
		    	aAdd(aItens,aLinha)

				lMsErroAuto := .F.
				//Begin Transaction
			
				Mata120(1,aCabec,aItens,3)
		
				If !lMsErroAuto
	                        
					ConfirmSX8()              
		            lGerouSC7 := .t.
		            
				    //Colocado em 27/05/09 - verifica se tem diferenca no arrendondamento                                    
				    DbSelectArea("SC7")
				    If cCodPC <> SC7->C7_Num
				    	DbSetOrder(1)
				    	DbSeek( xFilial("SC7") + cCodPC )
				    EndIf
				 	
				 	//Verifico o Valor
					 /*
					 If SC7->C7_Total <> ZF5->ZF5_VALCER
						RecLock("SC7",.f.)
						SC7->C7_Total := ZF5->ZF5_VALCER
						MsUnLock()
				    EndIf
				    */
			    
				    /*
				    DbSelectArea("ZF5")
				    RecLock("ZF5",.F.)
				    ZF5->ZF5_STATUS := "S"
		      		MsUnLock()                  
		      		*/
	        	
					cUpDate := "UPDATE "	+ RetSqlName("ZF6")	+ "  " 	+ CHR(13) + CHR(10)
					cUpDate += "SET	ZF6_STATUS	=	'S',"							+ CHR(13) + CHR(10)
					cUpDate += "    	ZF6_PCOMPR	=	'"	+ cCodPC        	+ "' "	+ CHR(13) + CHR(10)
					cUpDate += "WHERE	ZF6_FILIAL	=	'"	+ xFilial("SF6")	+ "' " 	+ CHR(13) + CHR(10)
					cUpDate += "AND		ZF6_COLETA	=	'"	+ ZF5->ZF5_COLETA	+ "' " 	+ CHR(13) + CHR(10)
					cUpDate += "AND		D_E_L_E_T_	<>	'*' " 							+ CHR(13) + CHR(10)
					TcSqlExec(cUpDate)   
					Iw_MsgBox("Pedido de Compra: " + cCodPC + ", Incluido com sucesso! ","Inclusão de Pedido","INFO")
			
			                                                                                                                  
			 
				
					*******************************************************************************************************
					** Fernando Mazza -> 16/2/16 -> U_F680Lanc( Tipo , Fornec, Loja, Data, Valor , Histor )
					** Chamada da funcao q grava o Extrato On Line, Grava Saida Saldo p/Motorista, mais Frete e Despesas.
					******************************************************************************************************     
					If ZF5->ZF5_CODTRA == '000028' //PETROQUIMICA 
					
						cNumZK3 := U_F680Lanc( "N", ZF5->ZF5_CODMOT, ZF5->ZF5_LOJMOT , ZF5->ZF5_DTSAID , ZF5->ZF5_VALCER , "REGISTRO COLETA:" + ZF5->ZF5_COLETA  )  
						RecLock("ZF5",.f.)
						ZF5->ZF5_NUMZK3 := cNumZK3
						MsUnLock()
						
			            If ZF5->ZF5_DIFFRT > 0 //Frete Lancado na Coleta
							cNumZK3 := U_F680Lanc( "F", ZF5->ZF5_CODMOT, ZF5->ZF5_LOJMOT , ZF5->ZF5_DTSAID , ZF5->ZF5_DIFFRT , "FRETE/DESPESA REG.COL.: " + ZF5->ZF5_COLETA  )  			                                                                              
							RecLock("ZF5",.f.)
							ZF5->ZF5_ZK3FRE := cNumZK3
							MsUnLock()
						EndIf		
					
					EndIf
					
			        ********************************************************************************************         				
						
				
					
					*************************************************************************************************
					*****AGORA VAMOS GRAVAR O DOCUMENTO NAO FISCAL, SÓ PARA FAZER A COMPENSACAO DOS ADIANTAMENTOS
					*************************************************************************************************
					
			        aAutoCab   := {}
		   		    aAutoItens := {} 
	   		 	 
		       	    cSerNF  := GetMv("MV_SERCOLE")
		       	   
		       	    lTemNF  := .f.
		       	    cDocAux :=  ""                     
		       	               
				    //cQuery := "SELECT DISTINCT ZF6_NF FROM " + RetSQLName("ZF6") 
				    //cQuery += " WHERE ZF6_FILIAL  = '" + xFilial("ZF6")  + "'"
				    //cQuery += "   AND ZF6_COLETA  = '" + ZF5->ZF5_COLETA + "'"
				    //cQuery += "   AND D_E_L_E_T_ <> '*' " 
				    //cQuery := ChangeQuery(cQuery)
				    //dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TJ1", .F., .T.)
			    
				    //If !EoF() .And. !Empty( Trim( TJ1->ZF6_NF ) )       
		      	    //	lTemNF  := .t.	       	 
		          	//	cDocAux :=  TJ1->ZF6_NF
		       		//EndIf               
	       			//TJ1->( DbCloseArea() )
	       	        If !Empty( TRB02->ZF6_NF  )       
		       	        lTemNF  := .t.	       	 
		          		cDocAux :=  TRB02->ZF6_NF
					EndIf
	       	
		       		cDocNF := ZF5->ZF5_COLETA
		       		
		       		nCntDocNF++
		       		cDocNFaux := Right("000" + cValToChar(nCntDocNF),3)
		       		
		       		lLanca := .t.    
	       			cNumNFE := cDocNF + cDocNFaux
	       			
		  	   		If lTemNF 
		       	     
		       			If MsgYesNo( "Neste Registro de Coleta, existe uma NF: " + cDocAux + " . Deseja incluir a NF com esta numeracao ? " )
		       			
		       				lLanca := .f.
		       					
		       				MATA103()    
							cNumNFE := cDocAux 	       					       			
		       			EndIf
		       	         
		       	         
		       	         
		       		EndIf
	       	
					If lLanca	       	
				
				       	DbSelectArea("SF1") 
						aAutoCab :={{ "F1_TIPO"		, "N"			     , Nil }, ;
						 		    { "F1_FORMUL" 	, "N"                , Nil }, ;
						            { "F1_DOC"		, cNumNFE            , Nil }, ;
									{ "F1_SERIE"	, cSerNF     	     , Nil }, ;
									{ "F1_EMISSAO"	, dDataBase          , Nil }, ;
									{ "F1_FORNECE"	, _cFornec		     , Nil }, ;
									{ "F1_LOJA"		, _cLoja		     , Nil }, ;
									{ "F1_ESPECIE"	, "NFE"              , Nil }, ;
									{ "F1_COND"		, "000"     	     , Nil } }
				
						
						cQuery := "SELECT R_E_C_N_O_ RECSC7 "
						cQuery += " FROM " + RetSQLName("SC7") 
						cQuery += " WHERE C7_FILIAL  = '" + xFilial("SC7")   + "'"
						cQuery += "   AND C7_NUM     = '" + cCodPC           + "'"
						cQuery += "   AND C7_FORNECE = '" + _cFornec		 + "'"
						cQuery += "   AND C7_LOJA    = '" + _cLoja			 + "'"
						cQuery += "   AND D_E_L_E_T_ <> '*' " 
						cQuery := ChangeQuery(cQuery)
						dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW1", .F., .T.)
						While !EoF()        
		
						  	DbSelectArea("SC7")
				    	 	DbGoto( TW1->RECSC7 )                  
			    	 	
			    	 		cCfop := Posicione("SF4",1,xFilial("SF4")+SC7->C7_TES,"F4_CF")
			    	 
							aItem  := { { 'D1_ITEM'   , SC7->C7_ITEM				, Nil }, ;
										{ 'D1_DOC'    , cNumNFE             		, Nil }, ;
										{ 'D1_SERIE'  , cSerNF      				, Nil }, ;
										{ 'D1_FORNECE', SC7->C7_FORNECE				, Nil }, ;
										{ 'D1_LOJA'   , SC7->C7_LOJA				, Nil }, ;
										{ 'D1_COD'    , SC7->C7_PRODUTO				, Nil }, ;
										{ 'D1_QUANT'  , SC7->C7_QUANT				, Nil }, ;
										{ 'D1_VUNIT'  , SC7->C7_PRECO				, Nil }, ;
										{ 'D1_TOTAL'  , SC7->C7_TOTAL				, Nil }, ;
										{ 'D1_TES'    , SC7->C7_TES    				, Nil }, ;
										{ 'D1_CF'     , cCfop        				, Nil }, ;
										{ 'D1_PEDIDO' , SC7->C7_NUM					, Nil }, ;
										{ 'D1_ITEMPC' , SC7->C7_ITEM				, Nil }}
			
							aAdd( aAutoItens, aItem )
			
				            DbSelectArea("SF4")
				            DbSetOrder(1)
						    DbSeek(xFilial('SF4')+SD1->D1_TES )  
						
							DbSelectArea("TW1")
				 			DbSkip()
			 		
				 		EndDo    
						TW1->( DbCloseArea() )
					
						If Len( aAutoItens ) > 0
					
							lMsErroAuto := .f.
				 			MSExecAuto( {|w,x,y,z| Mata103( w, x, y, z ) }, aAutoCab, aAutoItens, 3, NIL )
						
							If lMsErroAuto
								MostraErro()
							Else
								Iw_MsgBox("NF Entrada: " + cSerNF +  " | " + cNumNFE  + ", Incluido com sucesso! ","Inclusão de NFE","INFO")//cDocNF + cDocNFaux
							
								//ATUALIZA O CONTAS A PAGAR
							    cQuery := "SELECT R_E_C_N_O_ RECSE2 "
								cQuery += "FROM " + RetSQLName("SE2") 
								cQuery += "     WHERE E2_PREFIXO = '" + cSerNF                + "'"
								cQuery += "       AND E2_NUM     = '" + cNumNFE    + "'" //cDocNF + cDocNFaux
								cQuery += "       AND E2_FORNECE = '" + _cFornec              + "'"
								cQuery += "       AND E2_LOJA    = '" + _cLoja                + "'"
								cQuery += "       AND D_E_L_E_T_ <> '*' " 
								cQuery := ChangeQuery(cQuery)
								DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TB4",.F.,.T.)                       
	
								WHILE !EOF()
							
									DbSelectArea("SE2")
									DbGoto( TB4->RECSE2 )   
									
									RECLOCK("SE2",.F.)                
									SE2->E2_MOTORIS := ZF5->ZF5_CODMOT						
									SE2->E2_MOTLOJA := ZF5->ZF5_LOJMOT
									SE2->E2_DESCMOT := ZF5->ZF5_NOMMOT
									SE2->E2_OBSFIN  := ZF5->ZF5_OBSFIN						
									MSUNLOCK()
									
									//Atualização das varieis que serão usadas 
									//na compensação das PAS
									_aRecNo		:= TB4->RECSE2		//Registro recém gravado no SE2 pelo Autoexec!!!
									_cPrefixo 	:= SE2->E2_PREFIXO
									_cNumero  	:= SE2->E2_NUM
									_cTipoTit 	:= SE2->E2_TIPO
									_cFornece 	:= SE2->E2_FORNECE
									_cLoja 		:= SE2->E2_LOJA
									_cSaldo		:= SE2->E2_SALDO
									_nValor		:= SE2->E2_VALOR
									_cParcela 	:= SE2->E2_PARCELA
									_dBaixa		:= dDataBase
									_cNaturez	:= SE2->E2_NATUREZ
													                
									DbSelectArea("TB4")
							    	DbSkip()
								
								EndDo
								TB4->( DbCloseArea() )
				  
				  
							  	//Selecao para Compensacao dos adiantamentos
								//////////////////////////////
								// Joao Mattos - 09/04/2010 //
								//COLOCADO AQUI , FERNANDO MAZZAROLO 22/04/10
								//////////////////////////////
			 
				//					lOk := U_PSF100CMP()	
			
			
								//////////////////////////////
								// Joao Mattos - 09/04/2010 //
								//////////////////////////////
						
				  
							EndIf
				
						EndIf
				
					EndIf
					
				Else
				
					MostraErro()
					Rollbacksx8() 
			
				EndIf
		
				//	End Transaction
	
			EndIf

	  		DbSelectArea('TRB02')
			DbSkip()
	
		EndDo
		TRB02->(DbCloseArea())

	    If lGerouSC7 
				
			DbSelectArea("ZF5")
			RecLock("ZF5",.F.)
			ZF5->ZF5_STATUS := "S"
	  		MsUnLock()                  
	  		
	    EndIf
	                        
	    DbSelectArea("ZF5")                        
		//COmpensacao Coleta
		lOk := U_PSF100CMP()	
	
		//EndIf	

	dDataBase  :=   dDtAux 

EndIf

Return(Nil)

/*
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
*/

User Function LegPSF100(cP_ALIAS,nP_REG,nP_OPC)

BrwLegenda(cCadastro, 'Situação', {{"ENABLE"    ,'Lançada'},;
                                   {"BR_AMARELO",'Pesada'},;
                                   {"BR_AZUL"   ,'Em Amalise'},;
                                   {"DISABLE"   ,'Encerrada'}})

Return(Nil)

/*
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³IPSF1COMP ºAutor  ³DENIS TSUCHIYA      º Data ³  07/14/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Para compensação da Nota de Coleta X PAs                    º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


/*

USER Function IPSF1COMP (_aRecNo,_cPrefixo,_cNumero,_cTipoTit,_cFornece,_cLoja,_cSaldo,_nValor,_cParcela,_dBaixa,_cNaturez)

Local 	nOpc
Local 	oDlg1
Local 	oDlg2

Private oList
Private oValComp
Private nValComp 	:= 0 
Private nSaldComp	:= 0
Private nRsto 		:= 0
Private _nSaldo   := _cSaldo

Private aList    	:= Array( 0 )
Private aListFIM 	:= Array( 0 )
Private oOk      	:= Loadbitmap( GetResources(), 'LBOK' )
Private oNo      	:= Loadbitmap( GetResources(), 'LBNO' )
Private lMarkAll    := .f.

Private	nSeq		:= 0
Private cDocTitOri  := _cPrefixo + _cNumero + _cParcela + _cTipoTit + _cLoja

_cSaldo := TRANSFORM( _nSaldo, "@E 9999,999,999.99" )
nResto	:= _nSaldo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo a ser compensado			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 FROM 88,31 TO 275,485 TITLE "Compensação de Coletas X Adiantamentos de Tit. a Pagar" PIXEL

@ 15, 006 MSGET _cPrefixo WHEN .F. SIZE 19, 10 OF oDlg1 PIXEL
@ 15, 032 MSGET _cNumero VALID !EMPTY(_cNumero) WHEN .F. SIZE 39, 10 OF oDlg1 PIXEL
@ 15, 072 MSGET _cParcela WHEN .F. SIZE 20, 10 OF oDlg1 PIXEL
@ 15, 098 MSGET _cTipoTit Picture "@!"  Valid !Empty(_cTipoTit) WHEN .F. SIZE 12, 10 OF oDlg1 PIXEL

@ 15, 124 MSGET _cFornece	WHEN .F. 	SIZE 70, 10 OF oDlg1 PIXEL
@ 15, 195 MSGET _cLoja		WHEN .F.	SIZE 16, 10 OF oDlg1 PIXEL
@ 47, 006 MSGET _cSaldo 	WHEN .F. 	SIZE 41, 10 OF oDlg1 PIXEL
@ 47, 060 MSGET _nMoeda 	WHEN .F. 	SIZE 18, 10 OF oDlg1 PIXEL
@ 47, 085 MSGET _nValor Picture "@E 9999,999,999.99" WHEN .F. SIZE 52, 10 OF oDlg1 PIXEL

@ 47, 142 MSGET _dBaixa 	WHEN .F. 	SIZE 41,10 OF oDlg1 PIXEL
@ 07, 006 SAY "Prefixo"				 	SIZE 21, 7 OF oDlg1 PIXEL
@ 07, 032 SAY "Número"  			 	SIZE 22, 7 OF oDlg1 PIXEL
@ 06, 072 SAY "Parcela"				 	SIZE 23, 7 OF oDlg1 PIXEL
@ 06, 098 SAY "Tipo"					SIZE 14, 7 OF oDlg1 PIXEL
@ 06, 124 SAY "Fornecedor"  			SIZE 34, 7 OF oDlg1 PIXEL
@ 06, 195 SAY "Loja"					SIZE 14, 7 OF oDlg1 PIXEL
@ 38, 006 SAY "Saldo"					SIZE 34, 7 OF oDlg1 PIXEL
@ 38, 060 SAY "Moeda"					SIZE 21, 7 OF oDlg1 PIXEL
@ 38, 085 SAY "Valor a Compensar"  		SIZE 55, 7 OF oDlg1 PIXEL
@ 38, 142 SAY "Data da Baixa"  			SIZE 45, 7 OF oDlg1 PIXEL

@ 00, 002 TO 30,227 OF oDlg1 PIXEL
@ 31, 002 TO 62,227 OF oDlg1 PIXEL    

//Se for usar algum ponto de validação... crio o mesmo na função IPSF1Tudok(oDlg1)!!!
//DEFINE SBUTTON FROM 68, 167 TYPE 1 ENABLE ACTION (nOpca:=1,If(IPSF1Tudok(oDlg1),oDLg1:End(),nOpca:=2)) OF oDlg1
DEFINE SBUTTON FROM 68, 167 TYPE 1 ENABLE ACTION (nOpca:=1,oDLg1:End()) OF oDlg1
DEFINE SBUTTON FROM 68, 195 TYPE 2 ENABLE ACTION (nOpca:=0,oDlg1:End()) OF oDlg1
ACTIVATE MSDIALOG oDlg1 CENTERED    

**************************************************
//Dados Invalidos serão validados no botao OK pela 
//função IPSF1Tudok(oDlg1)!!!

IF nOPCA == 1

	cQuery := " SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_EMISSAO, E2_VENCREA, E2_SALDO, E2_FORNECE, E2_LOJA, E2_NATUREZ,E2_MOTORIS,E2_DESCMOT   "
	cQuery += " FROM " + RetSqlName("SE2") "
	cQuery += " WHERE D_E_L_E_T_ = ''   "
	cQuery += "       AND E2_FILIAL = '" + xFilial("SE2") + "'"
	cQuery += "       AND E2_SALDO > 0  "
	cQuery += "       AND E2_FORNECE = '" + _cFornece	+ "'" 
	cQuery += "       AND E2_LOJA    = '" + _cLoja		+ "'" 
	cQuery += "       AND E2_TIPO = 'PA ' "
	cQuery += " ORDER BY E2_EMISSAO, R_E_C_N_O_ "
	cQuery := ChangeQuery(cQuery)
	MEMOWRITE("\CPROVA\pas_sql.sql",cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"PAS",.F.,.T.)
	DBSELECTAREA("PAS")
	DBGOTOP("PAS")
	DO WHILE !EOF("PAS")
		aAdd( aList, { 	.f.	,;		  	//01
						E2_PREFIXO	,;  		//02
						E2_NUM		,;			//03
						E2_PARCELA	,;       //04
						E2_TIPO		,;       //05
						STOD(E2_EMISSAO),;   //06
						STOD(E2_VENCREA),;   //07
						E2_SALDO		,;			//08			
						nSaldComp	,;			//09			
						E2_FORNECE	,;       //10
						E2_LOJA		,;			//11
						E2_NATUREZ  ,;       //12
						E2_MOTORIS + " - " + Trim(	E2_DESCMOT )  } )      //13 
		DBSKIP()
	ENDDO
	DbCloseArea('PAS')

	nOpca := 0	
	If !Empty(aList)                                                
	                                        
		Define MSDialog oDlg Title 'Selecione os títulos a Compensar ' From 0,0 To 32,120 Of oMainWnd //16,80
		
		@ 15,010 SAY "Valor da Nota de Entrada"	   SIZE 40, 20 OF oDlg PIXEL
		@ 15,150 SAY "Valor a Compensar"	 			   SIZE 40, 20 OF oDlg PIXEL
		@ 15,060 MSGET _nSaldo				    Picture "@E 9999,999,999.99" WHEN .F. SIZE 70, 10 OF oDlg PIXEL
		@ 15,210 MSGET oValComp VAR nValComp PICTURE "@E 9999,999,999.99" WHEN .F. SIZE 70, 10 OF oDlg PIXEL 
		
		@ 35,00  ListBox oList ;
		Fields Header  '  ','Prefixo', 'Número', 'Parcela', 'Tipo', 'Emissão', 'Vencimento', 'Saldo Título', 'Valor a Compensar', 'Fornecedor', 'Loja', 'Natureza', 'Motorista' ;
		Size 476,200 Pixel Of oDlg ;
		On dblClick( aList:=SDTroca( oList:nAt, aList, oValComp, nResto ), oList:Refresh() )
		
		oList:SetArray( aList )
		oList:bLine := { || { If( aList[ oList:nAt, 01 ], oOk, oNo ), ;
		aList[ oList:nAt, 02 ],;
		aList[ oList:nAt, 03 ],;
		aList[ oList:nAt, 04 ],;
		aList[ oList:nAt, 05 ],;
		aList[ oList:nAt, 06 ],;
		aList[ oList:nAt, 07 ],;		 
		aList[ oList:nAt, 08 ],;
		aList[ oList:nAt, 09 ],;
		aList[ oList:nAt, 10 ],;
		aList[ oList:nAt, 11 ],;
		aList[ oList:nAt, 12 ],;
		aList[ oList:nAt, 13 ]}}
	
	EndIf
	Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpc := 1, oDlg:End() )}, {||( nOpc := 0, oDlg:End() )},, ) Centered
	//ACTIVATE MSDIALOG oDlg CENTERED
EndIf
	     
If nOpc == 1  
                                                                                       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Query para verificar a última sequencia gravada na Movimentação Bancária. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT MAX(E5_SEQ) AS MAIOR_SEQ FROM " + RetSqlName("SE5")
		cQuery += " WHERE E5_PREFIXO = '" + _cPrefixo 	+ "'"
		cQuery += " AND E5_NUMERO = '"    + _cNumero	+ "'" 
		cQuery += " AND E5_PARCELA = '"   + _cParcela 	+ "'"
		cQuery += " AND E5_TIPO = '"      + _cTipoTit   + "'"
		cQuery += " AND E5_CLIFOR = '"    + _cFornece 	+ "'"
		cQuery += " AND E5_LOJA = '"      + _cLoja    	+ "'"
		cQuery += " AND D_E_L_E_T_ = ''" 
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"QSEQ",.F.,.T.)
		DbSelectArea("QSEQ")
		DbGoTop()
		nSeq := IIf(QSEQ->MAIOR_SEQ==Nil,0,Val(QSEQ->MAIOR_SEQ)) // Sequencia de Lançamentos na Movimentação Bancária
		nSeq := nSeq + 1
		DbSelectArea("QSEQ")
		QSEQ->(DbCloseArea())
	
		If nValComp < _nSaldo
			Alert("Valores a compesar menores que o valor da Nota")
			Return()
		EndIf
		
	//Aqui verifico os Titulos que serão
	//compesados apos o botão OK ser clicado!
	For nX := 1 to Len(aList)
		
		If aList[nX,1] == .T.

			**************
			//Dados da PA!
			**************
			cPrefixPA	:= aList[nX,02]
			cNumPA	    := aList[nX,03]
			cParcPA		:= aList[nX,04]
			cTipoPA		:= aList[nX,05]
			nValPA		:= aList[nX,09]
			cFornecPA	:= aList[nX,10]
			cLojaPA		:= aList[nX,11]
			cNatPA		:= aList[nX,12]
			
			Begin Transaction    
			
				//Dando baixa no Titulo do PA!
				DbSelectArea("SE2")
				DbSetOrder(1)
				DbSeek(xFilial("SE2") + cPrefixPA + cNumPA + cParcPA + cTipoPA + cFornecPA + cLojaPA , .F.)
				
				cTitPA := SE2->E2_Prefixo + cNumPA + cParcPA + cTipoPA + Left(cFornecPA,4)
				
				RecLock("SE2",.F.)
				SE2->E2_BAIXA	:= dDataBase
				SE2->E2_MOVIMEN := dDataBase
				SE2->E2_SALDO   -= nValPA
				SE2->E2_VALLIQ  += nValPA
				MsUnLock()

				//Movimentação Bancaria do Título (Não é o PA!!!)
				DbSelectArea("SE5")
				RecLock("SE5",.T.)
				SE5->E5_FILIAL	 := xFILIAL("SE5")
				SE5->E5_DATA	 := dDataBase
				SE5->E5_TIPO	 := _cTipoTit
				SE5->E5_VALOR 	 := nValPA
				SE5->E5_DOCUMEN := cTitPA
				SE5->E5_RECPAG	 := "P"  
				SE5->E5_BENEF	 := POSICIONE("SA2",1,xFILIAL("SA2")+_cFornece+_cLoja,"A2_NREDUZ")
				SE5->E5_HISTOR	 := "COMPENS. ADIANTAMENTO COLETA"
				SE5->E5_TIPODOC := "CP"
				SE5->E5_VLMOED2 := nValPA
				SE5->E5_LA		 := "N"
				SE5->E5_PREFIXO := _cPrefixo
				SE5->E5_NUMERO	 := _cNumero
				SE5->E5_PARCELA := _cParcela
				SE5->E5_CLIFOR	 := _cFornece
				SE5->E5_LOJA	 := _cLoja
				SE5->E5_DTDIGIT := dDataBase
				SE5->E5_MOTBX	 := "CMP"
				SE5->E5_SEQ		 := Strzero(nSeq,2)
				SE5->E5_DTDISPO := dDataBase
				SE5->E5_FORNADT := cFornecPA
				SE5->E5_LOJAADT := cLojaPA
				SE5->E5_FORNECE := _cFornece
				SE5->E5_NATUREZ := _cNaturez
				SE5->E5_LOTE    := "8850"
				MsUnLock()

				//Movimentação da PA!!!		
				DbSelectArea("SE5")
				RecLock("SE5",.T.)
				SE5->E5_FILIAL	 := xFILIAL("SE5")
				SE5->E5_DATA	 := dDataBase
				SE5->E5_TIPO	 := cTipoPA
				SE5->E5_VALOR 	 := nValPA
				SE5->E5_DOCUMEN := cDocTitOri
				SE5->E5_RECPAG	 := "P"  
				SE5->E5_BENEF	 := POSICIONE("SA2",1,xFILIAL("SA2")+cFornecPA+cLojaPA,"A2_NREDUZ")
				SE5->E5_HISTOR	 := "BAIXA POR COMPENSACÃO COLETA"			
				SE5->E5_TIPODOC := "BA"
				SE5->E5_VLMOED2 := nValPA
				SE5->E5_LA		 := "N"
				SE5->E5_PREFIXO := cPrefixPA
				SE5->E5_NUMERO	 := cNumPA
				SE5->E5_PARCELA := cParcPA
				SE5->E5_CLIFOR	 := cFornecPA
				SE5->E5_LOJA	 := cLojaPA
				SE5->E5_DTDIGIT := dDataBase
				SE5->E5_MOTBX	 := "CMP"
				SE5->E5_SEQ		 := Strzero(nSeq,2)
				SE5->E5_DTDISPO := dDataBase
				SE5->E5_FORNADT := _cFORNECE
				SE5->E5_LOJAADT := _cLOJA
				SE5->E5_FORNECE := cFornecPA
				SE5->E5_NATUREZ := cNatPA
				MsUnLock()
	                             
	
	
	

			End Transaction
   	EndIf 
   Next

   	**************************************************************
   	//Apos a compensação dos títulos, dou baixa no Título Original
	DbSelectArea("SE2")
	DbSetOrder(1)
	DbSeek(xFilial("SE2") + _cPrefixo + _cNumero + _cParcela + _cTipoTit + _cFornece + _cLoja, .F.)
	
	Begin Transaction   
		
		DbSelectArea("SE2")
		RecLock("SE2",.F.)
		SE2->E2_BAIXA	 := dDataBase
		SE2->E2_MOVIMEN := dDataBase
		SE2->E2_SALDO   -= nValComp
		SE2->E2_VALLIQ  += nValComp
		SE2->E2_LOTE	 := '8850'
		
		MsUnLock()
		
	End Transaction

EndIf   	
Return
*/
			
***************


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³IPSF100   ºAutor  ³Microsiga           º Data ³  07/14/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*...
Static Function SDTroca( nIt, aVetor, oValComp, _nSaldo )

	Local nResto := _nSaldo
	Local nT := 0
	
	                             
	
	******************************************
	//Este vai selecionando conforme os clics!
	aVetor[ nIt, 1 ] := !aVetor[ nIt, 1 ]         
	             
	********************************************************
	//Reinicio a Variavel ValComp que sempre será atualizada
	//quando um elemento da lista for selecionado!!!
	//Varro a lista e somo os valores!!!!
	//Depois devo checar se o valor total bate com o saldo
	//a compensar numa funcão TUDO_OK!!!
	nValComp := 0
	
	For nT := 1 to Len(aList)
	
		If aVetor[nT,1] == .T.
			******************************************
			//Se o titulo escolhido for menor ou igual
			//ao valor da nota a compensar, o saldo a
			//compensar recebe o valor do título...
			If aVetor[nT,8] <= nResto
				aVetor[nT,9] := aVetor[nT,8]
				nValComp += aVetor[nT,9]
				nResto -= aVetor[nT,9]
			
			Else 	
				**************************************************************
				//Aqui, se o titulo for maior do que o saldo a compesar,
				//Compenso apenas o valor restante, deixando o titulo parcial!
				aVetor[nT,9] := nResto		
				nValComp += aVetor[nT,9]
			
				//Se no caso o resto for igual a zero, desmarco o item...
				//...já que não faz sentido seleciona-lo!
				If nResto <= 0
					aVetor[ nT, 1 ] := .F.
				Endif
			EndIf
	
		Else     
			**********************************                   
			//Caso o item esteja selecionado,
			//...o valor a compensar é zero!!! 
			aVetor[nT,9] := 0
		Endif	
	
	Next nT                              
	
	****************************************************************
	//ObjectMethod: digo o nome do objeto e passo o que quero fazer,
	//no caso dar um refresh na caixa do valor a compensar!
	ObjectMethod(oValComp,"Refresh()")
	
Return( aVetor )         
...*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³IPSF100   ºAutor  ³Microsiga           º Data ³  07/14/09   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³Verifico nesta função se existe o titulo para ser compeçado.º±±
±±º          ³Só irá funcionar se o AUTOExec Também funcionar             º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*

Static Function fa340For( _cFornecedor, _cLoja )

	Local nRecSe2
	Local nOrdSe2
	Local lRet := .T.
	
	If Empty(_cFornecedor)
		lRet := .F.
	Else
		dbSelectArea("SA2")
		dbSetOrder(1)
		If !(dbSeek(xFilial("SA2")+cFornecedor+cLoja))
			lRet := .f.
		Else 
			dbSelectArea("SE2")
			DBSETORDER(1)
			If !MsSeek(xFilial("SE2")+_cPrefixo+_cNumero+_cParcela+_cTipoTit+_cFornecedor+_cLoja)
				Help(" ",1,"NOTIT")
				lRet := .F.
			Endif
		EndIf
	Endif	
	dbSelectArea(cAlias)
	
Return lRet  

*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TRACKCER  ³ Autor ³   Joao Mattos         ³ Data ³02.09.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela com os certificados relativo a placa do veiculo       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_TRACKCER()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSF100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre Silveira ³09/22/2014 ³  ³ Colocando uma validacao no fornecedor  ³±±
±±³                           ³  ³  para verificar se esta bloqueado.     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function TRACKCER(oGetD, oDlgEsp)

	Local aArea       := GetArea() //Guarda area atual
	Local aAreaDA3    := DA3->( GetArea() ) // Guarda area do DA3
	Local aAreaSA2    := SA2->( GetArea() ) // Guarda area do SA2
	
	//Guarda variaveis da msgetdados
	//Local aHeadAnt    := aClone(aHeader) //aClone(oGetd:aHeader)
	//Local aColsAnt    := aClone(aCols)
	//Local aaCols      := aClone(aCols)
	Local nPosQtde    := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_QTDE"}) //PEGO A POSIÇÃO Da quantidade
	Local nPosValor   := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_TOTAL"}) //PEGO A POSIÇÃO Do total
	Local nPosCerti   := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_CERTIF"}) //PEGO A POSIÇÃO Do CERTIFICADO
	
	Local nAnterior   := n
	Local cQuebra     := ""
	Local nX          := 0
	Local nTotal      := 0
	Local nTotGeral   := 0
	           
	Local	nXY
	Local cCodFornec := Space(06)
	Local cNomeForne := Space(40)
	Local cCodMunici := Space(07)
	Local cNomeMunic := Space(40)
	Local cEstado    := Space(02)
	Local lContinua  := .t.
	Local cVeiculo   := ""
	Local oVeiculo
	Local lFirst       := .f.
	Local nPosDeletado := 0
	Local lOkCerticado := .f.
	Local nIt          := 0
	Local cTesFornec   := ""
	Local cCC_Coleta   := GetNewPar("IP_CC_COLE", "99" )
	Local cArmazem     := Space(2)
	Local cItem        := "0000"
	Local lJaEstaAcolsAnt := .f.
	Local nZ              := 0
	Local lOk             := .t. 
	Local cQuery          := ""  
	Local cMsg            := ""
	
	//Private aHeader   := {}
	//Private aCols     := {}
	
	Private oDlg1
	Private oMult
	
	// Placa do veículo deve ser estar preenchida
	If Empty(M->ZF5_PLVEIC)
		Aviso("Atenção!","A placa do veículo deve estar preenchida.", { "OK" } )
		RestArea( aArea )
		Return Nil
	EndIf
	
	// O numero da Coleta deve ser estar preenchido
	If Empty(M->ZF5_COLETA)
		Aviso("Atenção!","O número da Coleta deve estar preenchido.", { "OK" } )
		RestArea( aArea )
		Return Nil
	EndIf
	
	If Empty(M->ZF5_CODPRO)
	
		SB1->( DbSetOrder(1) ) // B1_FILIAL + B1_COD
		If SB1->( DbSeek(xFilial("SB1") + M->ZF5_CODPRO ))
			cArmazem := SB1->B1_LOCPAD
	    EndIf
	EndIf
	    
	// Somente na inclusao
	If !Inclui .And. !Altera
		Aviso("Atenção!","Este procedimento é somente na Inclusão ou Alteração.", { "OK" } )
		RestArea( aArea )
		Return Nil
	EndIf
	
	// Valida o Veículo
	DA3->( DbSetOrder(3) ) // DA3_FILIAL + DA3_PLACA
	If !( DA3->( DbSeek(xFilial("DA3") + M->ZF5_PLVEIC )))
		Aviso("Atenção!","Veículo não cadastrado.", { "OK" } )
		RestArea( aAreaDA3 )
		RestArea( aArea )
		Return Nil
	EndIf
	
	// SELECT * FROM ReturnMessage_IIRTN  
	// SELECT count(*) FROM ReturnMessage_IIRTN Where Substring(IIRTN_TEXT,1,1) = "_" And IIRTN_IMPSIGA Is Null  
	// SELECT * FROM ReturnMessage_IIRTN Where IIRTN_MCTADDRES = '5325' And Substring(IIRTN_TEXT,1,1) = "_" And IIRTN_IMPSIGA Is Null
	
	aCertifi := {}
	// Busca os Certificados
	cQuery := " SELECT XYZ.*, CONVERT( CHAR(10), CONVERT( DATETIME, XYZ.IIRTN_PositionTime, 103), 103)    as DataCertificado "
	cQuery += " FROM ReturnMessage_IIRTN XYZ "
	cQuery += "	WHERE IIRTN_MCTADDRES = '" + Trim(DA3->DA3_IDAUTR) + "'"  
	cQuery += "  And Substring(IIRTN_TEXT,1,1) = '_' "     
	cQuery += "  And IIRTN_IMPSIGA Is Null "     
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.)                       
	DbGoTop()
	While !Eof()
	
		If ( nScan := ( Ascan( aCertifi, { |X| X[1] == TRABA->IIRTN_AccountNumber .and. X[2] == TRABA->IIRTN_MctAddres .and. X[3] == TRABA->IIRTN_GRMN } ))) == 0
	
			// Desmembra o texto do registro do autotrack
			aTexto := U_DesmText( TRABA->IIRTN_Text, "_" )
			
			x := 1
			x := 1
			x := 1
			// HJJ2146  
			// aTexto :=  U_DesmText ( "_243618_92647023000291_400_0_20" , "_" ) 
			//
			// 1) NRO CERTIFICADO
			// 2) CNPJ ou CPF DO FORNECEDOR
			// 3) QUANTIDADE DE LITROS (INTEIRO)
			// 4  VALOR INTEIRO
			// 5) VALOR DECIMAL
			
			// aCertifi
			// Elemento 01 = Campo 1 da Chave
			// Elemento 02 = Campo 2 da Chave
			// Elemento 03 = Campo 3 da Chave
			// Elemento 04 = Numero do Certificado
			// Elemento 05 = CNPJ ou CPF do Fornecedor
			// Elemento 06 = Quantidade de Litros (Inteiro)
			// Elemento 07 = Valor Unitário
			// Elemento 08 = Data do Certificado
	
			// Se estiver faltando qualquer informação do tracker não será importado
			lOk := .t.			
			If Len(aTexto) <> 5

				lOk := .f.

				//Update na tabela
				cUpDate := " UPDATE ReturnMessage_IIRTN "
				cUpDate += " SET	IIRTN_IMPSIGA	=	'S' "
				cUpDate += " WHERE IIRTN_AccountNumber = " + Trim(Str(TRABA->IIRTN_AccountNumber))
				cUpDate += "   AND IIRTN_MctAddres     = " + Trim(Str(TRABA->IIRTN_MctAddres))
				cUpDate += "   AND IIRTN_GRMN          = " + Trim(Str(TRABA->IIRTN_GRMN))
				TcSqlExec(cUpDate)   
			EndIf
			
			If lOk == .t.			
			
				aAdd ( aCertifi, {  TRABA->IIRTN_AccountNumber,;
									TRABA->IIRTN_MctAddres ,;
								 	TRABA->IIRTN_GRMN ,;
								 	aTexto[1][1],;
								 	aTexto[2][1],;
								 	Val(aTexto[3][1]),;
								 	(((Val(aTexto[4][1])*100) + Val(aTexto[5][1]))/100),;
								 	STOD( SUBSTR(TRABA->DataCertificado,7,4) + SUBSTR(TRABA->DataCertificado,4,2) + SUBSTR(TRABA->DataCertificado,1,2) );
								 })
			EndIf	
		EndIf
		
		DbSelectArea("TRABA") 
		DbSkip()
	EndDo
	DbSelectArea("TRABA")
	DbCloseArea()
	
	// ZF6_CERTIF  - C - 06 - 0
	// ZF6_QTDE    - N - 12 - 2 
	// ZF6_PRUNIT  - N - 12 - 2 
	// ZF6_CNPJ    - C - 14 - 0 
	// ZF6_CODFOR  - C -  6 - 0 
	// ZF6_NOMFOR  - C - 40 - 0 
	// ZF6_CODMUN  - C -  7 - 0  -- Tabela ZF3 - ExistCpo("ZF3",M->ZF6_CODMUN,1) 
	// ZF6_NOMMUN  - C - 40 - 0  -- Tabela ZF3
	// ZF6_UF      - C -  2 - 0  -- Tabela ZF3
	                           
	// Se nao houver certificados, encerra 
	If Empty(aCertifi)
		Aviso("Atenção!","Não existem Certificados a importar.", { "OK" } )
		RestArea( aAreaDA3 )
		RestArea( aArea )
		Return Nil
	EndIf

/*
	
	// Carrega aHeader                                                                                                                
	aAdd ( aHeader, {"Certificado"      , "ZF6_CERTIF"   , ""                 , 06, 0, ".t.", "", "C", ""       }  )
	aAdd ( aHeader, {"Quantidade"       , "ZF6_QTDE"     , "@E 999,999,999"   , 12, 0, ".t.", "", "N", ""       }  )
	aAdd ( aHeader, {"Preço Unitário"   , "UNITARIO"     , "@E 999,999.99"    , 12, 2, ".t.", "", "N", ""       }  )
	aAdd ( aHeader, {"CNPJ/CPF"         , "ZF6_CNPJ"     , ""                 , 14, 0, ".t.", "", "C", ""       }  )
	aAdd ( aHeader, {"Cod.Fornecedor"   , "ZF6_CODFOR"   , ""                 ,  6, 0, ".f.", "", "C", ""       }  )
	aAdd ( aHeader, {"Nome Fornecedor"  , "ZF6_NOMFOR"   , ""                 , 40, 0, ".f.", "", "C", ""       }  )
	aAdd ( aHeader, {"Código Município" , "ZF6_CODMUN"   , ""                 ,  7, 0, ".t.", "", "C", ""       }  )
	aAdd ( aHeader, {"Nome Município"   , "ZF6_NOMMUN"   , ""                 , 40, 0, ".f.", "", "C", ""       }  )
	aAdd ( aHeader, {"Estado"           , "ZF6_UF"       , ""                 ,  2, 0, ".f.", "", "C", ""       }  )
	aAdd ( aHeader, {"Data Certificado" , "ZF6_DATA"     , ""                 ,  8, 0, ".f.", "", "D", ""       }  )
	aAdd ( aHeader, {"TES" 	   			, "ZF6_TES"      , ""                 ,  3, 0, ".f.", "", "C", ""       }  )
	aAdd ( aHeader, {"AccountNumber" 	, "AccountNumber", ""                 , 10, 0, ".f.", "", "N", ""       }  )
	aAdd ( aHeader, {"MctAddres " 		, "MctAddres"	 , ""                 , 10, 0, ".f.", "", "N", ""       }  )
	aAdd ( aHeader, {"GRMN" 	   		, "GRMN"  		 , ""                 , 10, 0, ".f.", "", "N", ""       }  )
	*/
	
	nPosDeletado := Len(aHeader) + 1
	
	SA2->( DbSetOrder(3) )  // A2_FILIAL + A2_CGC // 92765361000147
	ZF3->( DbSetOrder(1) )  // ZF3_FILIAL + ZF3_CODMUN // TABELA DE MUNICIPIO
	
	cTesFornec := GetNewPar("IP_TES_COL", "111" ) //SA2->A2_TES
	           
	//aCols := {}
	
	_aListBox := {}
		
	For nX := 1 to Len(aCertifi)
	
		cCodFornec := Space(06)
		cNomeForne := Space(40)
		cCodMunici := Space(07)
		cNomeMunic := Space(40)
		cEstado    := Space(02)
		
	    //Pesquisa Fornecedor
		cQuery := " SELECT R_E_C_N_O_ TRECNO, A2_COD, A2_NOME "    		
		cQuery += " FROM 	" + RetSQLName("SA2")
		cQuery += " WHERE	A2_FILIAL  = '" + xFilial("SA2")	+ "'"
		cQuery += " 	AND	A2_CGC	   = '" + aCertifi[nX][5]	+ "'" 
	    cQuery += " 	AND	A2_MSBLQL  <> '1'"
	    cQuery += " 	AND	D_E_L_E_T_ <> '*'"
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSA2", .F., .T.)
		If !Eof()
		        
		        DbSelectArea("SA2") 
		        DbGoto(TMPSA2->TRECNO)

		    //	If SA2->( DbSeek( xFilial("SA2") + aCertifi[nX][5] ))
				cCodFornec := SA2->A2_COD
				cNomeForne := SA2->A2_NOME
				cCodMunici := SA2->A2_MUNCOL //SA2->A2_ANPMUNI
		
				//Pesquisa Municipio
				If ZF3->( DbSeek( xFilial("ZF3") + cCodMunici ))
					cNomeMunic := ZF3->ZF3_DESCMU
					cEstado    := ZF3->ZF3_ESTADO
				EndIf
			//EndIf
		    
		   aAdd( _aListBox,{ .f., ;
		    				 Pad(aCertifi[nX][4],Len(ZF6->ZF6_CERTIF)) , ; // Certificado          2
							 aCertifi[nX][6],;						 	// Quantidade              3
							 aCertifi[nX][7],; 							// Preço Unitário          4
							 Pad(aCertifi[nX][5],Len(ZF6->ZF6_CNPJ)),; 	// CGC - CPF               5
							 Pad(cCodFornec,Len(ZF6->ZF6_CODFOR)),;     // Codigo do Fornecedor    6
							 Pad(cNomeForne,Len(ZF6->ZF6_NOMFOR)),;     // Nome do Fornecedor      7
							 Pad(cCodMunici,Len(ZF6->ZF6_CODMUN)),;     // Codigo do Municipio     8
							 Pad(cNomeMunic,Len(ZF6->ZF6_NOMMUN)),;     // Nome do Municipio       9
							 Pad(cEstado,Len(ZF6->ZF6_UF)),;      	    // Estado                  10
							 aCertifi[nX][8],;      	    			// Data Certificado        11
							 cTesFornec,;  		    	    			// TES do fornecedor       12
							 aCertifi[nX][1],;      	    			// IIRTN_AccountNumber     13
							 aCertifi[nX][2],;      	    			// IIRTN_MctAddres         14
							 aCertifi[nX][3],;      	    			// IIRTN_GRMN              15
		                    } )	
	    Else    
	         //fornecedor e CGC - CPF - fica em branco --@R 99.999.999/9999-99    
	        aAdd( _aListBox,{ .f., ;
		    				 Pad(aCertifi[nX][4],Len(ZF6->ZF6_CERTIF)) , ; // Certificado          2
							 aCertifi[nX][6],;						 	// Quantidade              3
							 aCertifi[nX][7],; 							// Preço Unitário          4
							  transform("","@R 99.999.999/9999-99")   ,; // CGC - CPF               5
							           ""   ,;                          // Codigo do Fornecedor    6
							           ""  ,;                           // Nome do Fornecedor      7
							 Pad(cCodMunici,Len(ZF6->ZF6_CODMUN)),;     // Codigo do Municipio     8
							 Pad(cNomeMunic,Len(ZF6->ZF6_NOMMUN)),;     // Nome do Municipio       9
							 Pad(cEstado,Len(ZF6->ZF6_UF)),;      	    // Estado                  10
							 aCertifi[nX][8],;      	    			// Data Certificado        11
							 cTesFornec,;  		    	    			// TES do fornecedor       12
							 aCertifi[nX][1],;      	    			// IIRTN_AccountNumber     13
							 aCertifi[nX][2],;      	    			// IIRTN_MctAddres         14
							 aCertifi[nX][3],;      	    			// IIRTN_GRMN              15
		                    } )	
	    EndIf
	    TMPSA2->(DbCloseArea())    
	
	Next nX

	
		//Classifica o aacols em ordem de codigo de certificado
		aSort( _aListBox ,,,{ |X,Y| X[2] < Y[2] } )
		
		If Len(aCols) == 0
			Aviso("Atenção!","Não existem Certificados a importar.", { "OK" } )
			RestArea( aAreaDA3 )
			RestArea( aArea )
			Return Nil
		EndIf
		
		//Monta a Interface com o usuario
		_lOk   := .f.
		_lMark := .f.

		cVeiculo := DA3->DA3_PLACA + " - " + DA3->DA3_DESC
		DbSelectArea("ZF6")		                                                                                                   
		
		Private oOk      := Loadbitmap(GetResources(), 'LBOK')
        Private oNo      := Loadbitmap(GetResources(), 'LBNO')

		DEFINE MSDIALOG _oDlgFrt TITLE "Certificados a Importar" FROM 0,0 TO 500,1100 PIXEL
					
		//EnchoiceBar( _oDlgFrt, {|| ( lOkCerticado := .T., _oDlgFrt:End() ) }, {|| ( lOkCerticado := .F., _oDlgFrt:End() ) } )

		@ 015, 010 Say 'Veículo:'		 Size 032, 8 		  Of _oDlgFrt Pixel
		@ 015, 050 MsGet cVeiculo        Size 180, 8 When .f. Of _oDlgFrt Pixel
		
						
		@ 30,05 LISTBOX _oListBox FIELDS HEADER " ","Certificado","Quantidade","Preço Unitário" , "CNPJ/CPF" ,"Fornecedor","Nome Fornecedor" ,;
		   "Município" ,"Nome Município", "Estado" , "Data Certif" , "TES", "AccountNumber" , "MctAddres " , "GRMN" SIZE 490,200 OF _oDlgFrt PIXEL; 
		  ON DbLCLICK (_lMark := Inverte(_oListBox:nAt), _oListBox:Refresh())                               
					
		_oListBox:SetArray(_aListBox)
		_oListBox:bLine := { || { Iif( _aListBox[_oListBox:nAt,1], oOk, oNo ), _aListBox[_oListBox:nAt,2], Transform( _aListBox[_oListBox:nAt,3],"@E 999,999,999.99"), Transform(_aListBox[_oListBox:nAt,4],"@E 999,999,999.99"), _aListBox[_oListBox:nAt,5],_aListBox[_oListBox:nAt,6],_aListBox[_oListBox:nAt,7],_aListBox[_oListBox:nAt,8],_aListBox[_oListBox:nAt,9],_aListBox[_oListBox:nAt,10],_aListBox[_oListBox:nAt,11],_aListBox[_oListBox:nAt,12],_aListBox[_oListBox:nAt,13],_aListBox[_oListBox:nAt,14],_aListBox[_oListBox:nAt,15] } }
		
		@ 235,100 BUTTON "CONFIRMAR" SIZE 40,10 PIXEL ACTION ( lOkCerticado := .T., _oDlgFrt:End() ) 
		@ 235,150 BUTTON "SAIR"      SIZE 40,10 PIXEL ACTION ( lOkCerticado := .F., _oDlgFrt:End() )

						
		ACTIVATE MSDIALOG _oDlgFrt CENTERED
		
	
	If lOkCerticado
	
		aCertifi := aClone( _aListBox )
		
		For nZ := 1 to Len(aCertifi)
		
			// Este array sera usado para dar um update na tabela do autotrack 
			// para não trazer novamente nesta tela de coletas
			// Joao Mattos - 05/04/2010
			// Elemento            1                 2                3                 4
			//                 Chave 1           Chave 2           Chave 3           nro item no acols 
			aAdd ( aUPDCert, { aCertifi[nZ][13], aCertifi[nZ][14], aCertifi[nZ][15], ""                } ) 
		Next nZ
	
		nIt     := Len(acols)
		nAdd    := 0
	
	
		nX := 0
		nZ := 0
		For nXY := 1 to Len(aCertifi)
		
			// Define se cerficado ja esta no acols anterior
			lJaEstaAcolsAnt := .f.
			If ( nScan := ( Ascan( aCols, { |X| X[nPosCerti] == aCertifi[nXY][02] } ))) > 0
				lJaEstaAcolsAnt := .t.
			EndIf
	
			If aCertifi[nXY][1] .and. lJaEstaAcolsAnt == .f. // Se nao esta deletado e se nao esta no acols anterior
	
				
				aAdd( aCols, Array ( Len(aHeader) + 1 ) )	                                  
				
				nX := Len( aCols) //++
				
				For nZ := 1 to (Len(aHeader))
	
					If ( aHeader[nZ][10] != "V" ) // Pego campo somente que eh REAL
	
						If Trim(aHeader[nZ][2]) == "ZF6_ITEM"
							cItem := IIf( nX > 1 , aCols[ nX - 1, 1 ] , cItem )
							acols[nX][nZ] := SOMA1 ( cItem )

							// atualiza qual item ficou registrado o certificado
							aUPDCert[nXY][4] := acols[nX][nZ]

						ElseIf Trim(aHeader[nZ][2]) == "ZF6_COLETA"
							acols[nX][nZ] := M->ZF5_COLETA
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CERTIF"
							acols[nX][nZ] := aCertifi[nXY][02]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_QTDE"
							acols[nX][nZ] := aCertifi[nXY][03]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_PRUNIT"
							acols[nX][nZ] := aCertifi[nXY][04]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_TOTAL"
							acols[nX][nZ] := aCertifi[nXY][03] * aCertifi[nXY][04]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CNPJ"
							acols[nX][nZ] := aCertifi[nXY][05]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CODFOR"
							acols[nX][nZ] := aCertifi[nXY][06]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_NOMFOR"
							acols[nX][nZ] := aCertifi[nXY][07]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CODMUN"
							acols[nX][nZ] := aCertifi[nXY][08]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_NOMMUN"
							acols[nX][nZ] := aCertifi[nXY][09]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_UF"
							acols[nX][nZ] := aCertifi[nXY][10]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_ARMAZ"
							acols[nX][nZ] := cArmazem
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_TES"
							acols[nX][nZ] := aCertifi[nXY][12]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_DATA"
							acols[nX][nZ] := aCertifi[nXY][11]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CCUSTO"
							acols[nX][nZ] := cCC_Coleta
						Else
							acols[nX][nZ] := CriaVar( aHeader[nZ][2] )
						EndIf
					EndIf
				Next nZ
				acols[nX][Len(aHeader)+1] := .F.
				
			EndIf
		Next nXY

		n    := nAnterior
		oGetd:ForceRefresh()	  
		oGetD:REFRESH()   
		
	
	Else
	
		aCertifi := {}
		
	EndIf
	
	// restaura area atual
	RestArea(aArea)
	
Return ( aCols )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³DESMTEXT  ³ Autor ³ Joao Mattos           ³ Data ³02/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Desmembra texto de uma string e retorna array com campos.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_DESMTEXT()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 - String                                            ³±±
±±³          ³ cExp02 - Delimitador                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aExl02 - Array com as informacoes do texto                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function DesmText( _cTexto_, _delimitador_ )

	// Exemplo de como usar esta funcao:                                                                        
	//                            1      2      3     4      5
	// aTexto :=  U_DesmText ( "_243618_92647023000291_400_0_20" , "_" ) 
	//
	// 1) NRO CERTIFICADO
	// 2) CNPJ ou CPF DO FORNECEDOR
	// 3) QUANTIDADE DE LITROS (INTEIRO)
	// 4  VALOR INTEIRO
	// 5) VALOR DECIMAL
	
	Local aArea   := GetArea()
	Local aReturn := {}
	Local nAt     := 0 
	
	_cTexto_ := AllTrim( _cTexto_ )
	If Left(_cTexto_,1) == _delimitador_
		_cTexto_ := Substr(_cTexto_,2)
	EndIf
	
	While Len( _cTexto_ ) > 0
	
		If ( nAt := At( _delimitador_ , _cTexto_ ) ) > 0
	
			aAdd ( aReturn, { Substr(_cTexto_,1,nAt-1) } )
			_cTexto_ := Substr(_cTexto_,nAt+1)			
		Else
	
			aAdd ( aReturn, { Upper(Substr(_cTexto_,1)) } )
			_cTexto_ := ""
		EndIf
	EndDo
	
	
	RestArea( aArea )
	
Return ( aReturn )
 
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÝÝÝÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝËÝÝÝÝÝÝÑÝÝÝÝÝÝÝÝÝÝÝÝÝ»±±
±±ºPrograma  ³INVERTE   ºAutor  ³ FERNANDO MAZZAROLO º Data ³  09/23/08   º±±
±±ÌÝÝÝÝÝÝÝÝÝÝØÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÊÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¹±±
±±ºDesc.     ³ INVERTE A MARCACAO NA TELA                                  º±±
±±ÈÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝÝ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Inverte(_nMarca)

	_aListBox[ _nMarca, 1 ] := !_aListBox[ _nMarca, 1 ]
    
Return( _aListBox[ _nMarca, 1 ] )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PSF100CMP ³ Autor ³ Joao Mattos           ³ Data ³09/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±³Descricao ³ Compensacao de Adiantamentos de Coleta.                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ U_PSF100CMP()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lExp01 - Logico -                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSF100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function PSF100CMP()

Local lOk          := .t.
Local cFornece     := ZF5->ZF5_CODMOT // Motorista
Local cLoja        := ZF5->ZF5_LOJMOT // Loja do Motorista
Local cColeta      := ZF5->ZF5_COLETA // Numero da Coleta
Local cQuery       := ""
Local nValorComp   := 0
Local nVlCompensar := 0
Local nVlLancado   := 0
Local nX           := 0
Local nValCompensado := 0

Local nOpc := 0
Local oDlg
Local oValComp

Private oList
Private aList    	:= Array( 0 )
Private oOk      	:= Loadbitmap( GetResources(), 'LBOK' )
Private oNo      	:= Loadbitmap( GetResources(), 'LBNO' )

Private nValComp   := 0
Private nVlTotCole := ZF5->ZF5_SALDO // Saldo total da coleta
Private nResto     := nVlTotCole

Private aRecibo    := {} // Recibo - Joao Mattos - 30/07/2010

If ZF5->ZF5_SALDO <= 0

	Aviso("SEM SALDO!","Não existe SALDO de Coleta para Compensar", { "OK" } )
	lOk := .f.
	Return ( lOk )
EndIf


cQuery := " SELECT ZF8_DTEMIS, ZF8_NUM, ZF8_VENCTO, ZF8_SALDO,ZF8_CODFOR,ZF8_LOJA "
cQuery += " FROM " + RetSqlName("ZF8") + " ZF8 "
cQuery += " WHERE ZF8.ZF8_FILIAL = '" + xFilial("ZF8") + "' "  
//cQuery += "   AND ZF8.ZF8_CODFOR = '" + cFornece + "' "
//cQuery += "   AND ZF8.ZF8_LOJA   = '" + cLoja    + "' "
cQuery += "   AND ZF8.ZF8_SALDO > 0 "
cQuery += "   AND ZF8.ZF8_LIB    = 'S' " // somente os liberados
cQuery += "   AND ZF8.D_E_L_E_T_ = ' ' "
//cQuery += "   ORDER BY ZF8_CODFOR,ZF8_NUM "
cQuery := ChangeQuery( cQuery )
DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.)
TcSetField("TRABA","ZF8_DTEMIS","D",  8, 0)
TcSetField("TRABA","ZF8_VENCTO","D",  8, 0)
DbGoTop()
nVlCompensar := nVlTotCole
nVlLancado   := 0
While  !Eof()

	nValorComp := 0
	If nVlCompensar <= TRABA->ZF8_SALDO
	
		nValorComp   := nVlCompensar
		nVlCompensar := 0
		
	Else
	
		nValorComp   := TRABA->ZF8_SALDO
		nVlCompensar -= nValorComp
	EndIf
	
	nVlLancado += nValorComp
	
	aAdd( aList, { 	.f.													,;	//01 -- Marca
					TRABA->ZF8_DTEMIS									,;  //02 -- Data de Emissao do Adiantamento
					TRABA->ZF8_NUM										,;	//03 -- Numero do Adiantamento
					TRABA->ZF8_VENCTO									,;  //04 -- Vencimento do Adiantamento
					TRABA->ZF8_SALDO									,;  //05 -- Saldo do Adiantamento
					0													,;  //06 -- Valor que esta sendo compensado
					0													,;  //07 -- Saldo que ira ficar apos a compensacao
					TRABA->ZF8_CODFOR+"/"+TRABA->ZF8_LOJA 				,;  //08 -- cod motorista  Adiantamento
					Posicione("SA2",1,xFilial("SA2") + TRABA->ZF8_CODFOR+TRABA->ZF8_LOJA,"A2_NOME" ); //09 -- Nome motorista
						} )

	// Se não tem mais valor a compensar, sair do loop
	//If nVlCompensar == 0
	//	Exit
	//EndIf
	
	DbSelectArea("TRABA")
	DbSkip()
EndDo
DbSelectArea("TRABA")
DbCloseArea()
  


If !Empty(aList)                                                
                     
	aSort( aList ,,,{ |X,Y| X[9]+X[3] < y[9]+y[3] } )                     
                                        
	Define MSDialog oDlg Title 'Adiantamentos a Compensar' From 0,0 To 32,120 Of oMainWnd //16,80
	
	@ 40,010 SAY "Valor da Coleta"	   SIZE 40, 20 OF oDlg PIXEL
	@ 40,150 SAY "Valor Compensado"    SIZE 40, 20 OF oDlg PIXEL
//	@ 15,150 SAY "Valor a Compensar"   SIZE 40, 20 OF oDlg PIXEL

	@ 40,060 MSGET nVlTotCole		     Picture "@E 9999,999,999.99" WHEN .F. SIZE 70, 10 OF oDlg PIXEL
//	@ 15,210 MSGET nVlLancado			 PICTURE "@E 9999,999,999.99" WHEN .F. SIZE 70, 10 OF oDlg PIXEL 
	@ 40,210 MSGET oValComp VAR nValComp PICTURE "@E 9999,999,999.99" WHEN .F. SIZE 70, 10 OF oDlg PIXEL 
	
	@ 60,00  ListBox oList ;
	Fields Header  '  ','Dt.Emissão', 'Nro.Adiantamento', 'Vencimento', 'Saldo Atual', 'Valor Compensado', 'Saldo Apos Compensação', 'Fornecedor', 'Nome Fornecedor' ;
	Size 470,180 Pixel Of oDlg ;
	On dblClick(  aList:=MTroca( oList:nAt, aList, oValComp ), oList:Refresh() )
	
	oList:SetArray( aList )
	oList:bLine := { || { If( aList[ oList:nAt, 01 ], oOk, oNo ), ;
	aList[ oList:nAt, 02 ],;
	aList[ oList:nAt, 03 ],;
	aList[ oList:nAt, 04 ],;
	Transform(aList[ oList:nAt, 05 ], "@E 999,999,999.99") ,;
	Transform(aList[ oList:nAt, 06 ], "@E 999,999,999.99") ,;
	Transform(aList[ oList:nAt, 07 ], "@E 999,999,999.99") ,;
	aList[ oList:nAt, 08 ],;
	aList[ oList:nAt, 09 ] }}

	Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpc := 1, oDlg:End() )}, {||( nOpc := 0, oDlg:End() )},, ) Centered
Else
	Alert(" Nao foi encontrado Adiantamentos Liberados com Saldo!" )  	
EndIf

// Compensa
If nOpc == 1

   //Begin Transaction  --Andre luis 08/10
	
		nValCompensado := 0

		aRecibo := {}
		
		For nX := 1 to Len(aList)
		
			If aList[nX][1] == .t. // Se estiver selecionado será compensado
	
				//Atualiza Compensacao do adiantamento
				
				DbSelectArea("ZF8") // 	Controle de Adiantamentos
				DbSetOrder(1) // ZF8_FILIAL + ZF8_NUM
				If DbSeek(xFilial("ZF8") + aList[nX][3] ) 
	
					//Atualiza o saldo do adiantamento
					RecLock("ZF8",.f.)
					ZF8->ZF8_SALDO -= aList[nX][6]
					MsUnLock()
	
					//Gera Movimento do Adiantamento
					DbSelectArea("ZFM")
					DbSetOrder(1)
					RecLock("ZFM",.t.)
					ZFM->ZFM_FILIAL := xFilial("ZFM")
					ZFM->ZFM_NUM    := aList[nX][3]
					ZFM->ZFM_COLETA := cColeta
					ZFM->ZFM_CODFOR := aList[nX][8]
					ZFM->ZFM_LOJA   := Right(AllTrim(aList[nX][8]),2)
					ZFM->ZFM_DATA   := dDataBase
					ZFM->ZFM_VALOR  := aList[nX][6]
					MsUnLock()
			    
			    	nValCompensado += aList[nX][6]
			    
			    EndIf
		
				//------------------------------------------------------------------------------------\\
				// Se o Saldo após a compensação for maior que zero, será efetuado um recibo.         \\
				// Joao Mattos - 30/07/2010.                                                          \\
				//------------------------------------------------------------------------------------\\
				If aList[nX][7] > 0 // Se Saldo apos compensacao for maior que zero
				
					// Elemento 01 = Valor Saldo Devedor
					// Elemento 02 = Código do Fornecedor
					// Elemento 03 = Nome do Fornecedor
					// Elemento 04 = Número da Coleta
					// Elemento 05 = Número do Adiantamento
					// Elemento 06 = Valor do Adiantamento
					aAdd ( aRecibo, { aList[nX][7], aList[nX][8], aList[nX][9], cColeta, aList[nX][3], aList[nX][5]  } )
				EndIf
				//------------------------------------------------------------------------------------\\
				// Fim - Se o Saldo após a compensação for maior que zero, será efetuado um recibo.   \\
				// Joao Mattos - 30/07/2010.                                                          \\
				//------------------------------------------------------------------------------------\\
		
			EndIf	
		Next nX	

		// Atualiza Saldo da Coleta
		If nValCompensado > 0
			ZF5->( DbSetOrder(1) )
			ZF5->( DbSeek(xFilial("ZF5") + cColeta ))
			ZF5->( RecLock("ZF5",.f.) )
			ZF5->ZF5_SALDO -= nValCompensado
			ZF5->( MsUnLock() )
		EndIf	
	
	//End Transaction - Andre Luis 08/10/2014

	If Len(aRecibo) > 0
	
		// Imprime o Recibo
		u_IPSF100R ( aRecibo )
	EndIf

Else
	lOk := .f.
EndIf

Return ( lOk )           


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MTroca    ³ Autor ³ Joao Mattos           ³ Data ³12/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                                                            ³±±
±±³Descricao ³ Marca/Desmarca list e atualiza valores.                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MTroca( nItem, aVetor, oValComp )                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC01 = Item                                              ³±±
±±³          ³ ExpA01 = Array do List                                     ³±±
±±³          ³ ExpO01 = objeto do campo valor para ser atualizado refresh ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lExp01 - Logico -                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ IPSF100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÝÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function MTroca( nItem, aVetor, oValComp )

If aVetor[nItem][1] == .t.

	//Desmarca
	aVetor[nItem][7] := 0
	nResto           += aVetor[nItem][6]
	nValComp         -= aVetor[nItem][6]
	aVetor[nItem][6] := 0
	
	//Inverte selecao
	aVetor[nItem][1] := !aVetor[nItem][1]

Else

	If nResto > 0
	
		If nResto <= aVetor[nItem][5]
		
			aVetor[nItem][6] := nResto		
			aVetor[nItem][7] := ( aVetor[nItem][5] - aVetor[nItem][6] )
			nValComp         += nResto
			nResto           := 0
		Else
		
			aVetor[nItem][6] := aVetor[nItem][5]
			aVetor[nItem][7] := ( aVetor[nItem][5] - aVetor[nItem][6] )
			nResto           -= aVetor[nItem][5]
			nValComp         += aVetor[nItem][5]
		EndIf

		//Inverte selecao
		aVetor[nItem][1] := !aVetor[nItem][1]

	EndIf

EndIf

ObjectMethod(oValComp,"Refresh()")

Return ( aVetor )


// Se quizer usar mais tarde para importar novamente 
// Grava nulo no campo de atualizacao microsiga
//
//UPDATE ReturnMessage_IIRTN
//   SET IIRTN_ImpSiga = Null
// WHERE  IIRTN_AccountNumber = 268448208
//	AND	IIRTN_MCTADDRES		= 5266
//	AND IIRTN_GRMN			= 1073002930
//
	
//	
// query para filtrar os dados do autotrack
//	
//SELECT CONVERT( CHAR(10), CONVERT( DATETIME, IIRTN_PositionTime, 103), 103)    as DataCertificado,* FROM 
//ReturnMessage_IIRTN 
//WHERE Substring(CONVERT( CHAR(10), CONVERT( DATETIME, IIRTN_PositionTime, 103), 103),7,4) <> '2010'
//ORDER BY CONVERT( CHAR(10), CONVERT( DATETIME, IIRTN_PositionTime, 103), 103)
//

//gravacao log de campos
Static Function GravaLogCmp( cCampo , cContAnt, cContAtu ) 
    
	Local aArea := GetArea()
	
	If ValType(cContAnt) == "N"
		cContAnt := cValtochar( cContAnt )
	ElseIf ValType(cContAnt) == "D"	
		cContAnt := DtoC( cContAnt )
	EndIf	
	
	If ValType(cContAtu) == "N"
		cContAtu := cValtochar( cContAtu )
	ElseIf ValType(cContAtu) == "D"	
		cContAtu := DtoC( cContAtu )
	EndIf	
                            
	
		RecLock("ZFL",.T. )
	    ZFL_FILIAL := xfilial("ZFL")
	    ZFL_COLETA := ZF5->ZF5_COLETA
	    ZFL_USER   := Substr(cUsuario,7,15)
	    ZFL_DTALT  := dDataBase
	    ZFL_HRALT  := Time()
	    ZFL_CAMPO  := cCampo
	    ZFL_ANTERI := cContAnt
	    ZFL_ATUAL  := cContAtu                            
		MsUnLock() 
		
	
	RestArea( aArea )
	
Return




//IMPORTA CERTIFICADOS ZW1 - APPWEB

User Function F100WEB(oGetD, oDlgEsp)

	Local aArea       := GetArea() //Guarda area atual
	Local aAreaDA3    := DA3->( GetArea() ) // Guarda area do DA3
	Local aAreaSA2    := SA2->( GetArea() ) // Guarda area do SA2
	
	Local nPosQtde    := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_QTDE"}) //PEGO A POSIÇÃO Da quantidade
	Local nPosValor   := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_TOTAL"}) //PEGO A POSIÇÃO Do total
	Local nPosCerti   := AScan(aHeader,{|x| AllTrim(x[2]) == "ZF6_CERTIF"}) //PEGO A POSIÇÃO Do CERTIFICADO
	
	Local nAnterior   := n
	Local cQuebra     := ""
	Local nX          := 0
	Local nTotal      := 0
	Local nTotGeral   := 0
	           
	Local	nXY
	Local cCodFornec := Space(06)
	Local cNomeForne := Space(40)
	Local cCodMunici := Space(07)
	Local cNomeMunic := Space(40)
	Local cEstado    := Space(02)
	Local lContinua  := .t.
	Local cVeiculo   := ""
	Local oVeiculo
	Local lFirst       := .f.
	Local nPosDeletado := 0
	Local lOkCerticado := .f.
	Local nIt          := 0
	Local cTesFornec   := ""
	Local cCC_Coleta   := GetNewPar("IP_CC_COLE", "99" )
	Local cArmazem     := Space(2)
	Local cItem        := "0000"
	Local lJaEstaAcolsAnt := .f.
	Local nZ              := 0
	Local lOk             := .t. 
	Local cQuery          := ""  
	Local cMsg            := ""
	Local nJ
		
	Private oDlg1
	Private oMult
	    
	// Somente na inclusao
	If !Inclui .And. !Altera
		Aviso("Atencao!","Este procedimento s� somente na Inclusao ou Alteracao.", { "OK" } )
		RestArea( aArea )
		Return Nil
	EndIf
	
	// O numero da Coleta deve ser estar preenchido
	If Empty(M->ZF5_CODMOT) .OR. Empty(M->ZF5_LOJMOT)
		Aviso("Atencao!","O Codigo e Loja do Motorista devem estar preenchido.", { "OK" } )
		RestArea( aArea )
		Return Nil
	EndIf
	
	
	aCertifi := {}
	
	// Busca os Certificados
	cQuery := " SELECT *  "
	cQuery += " FROM " + RetSQlName("ZW1")
	cQuery += "	WHERE ZW1_CODMOT = '" + M->ZF5_CODMOT + "'"  
	cQuery += "   AND ZW1_LJMOT  = '" + M->ZF5_LOJMOT + "'"
	cQuery += "   AND ZW1_STATUS = 'A'"
    cQuery += "   AND D_E_L_E_T_ <> '*'"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.)                       
	DbGoTop()
	While !Eof()
	
			// 1) NRO CERTIFICADO
			// 2) CNPJ ou CPF DO FORNECEDOR
			// 3) QUANTIDADE DE LITROS (INTEIRO)
			// 4  VALOR INTEIRO
			// 5) VALOR DECIMAL
			
			aAdd ( aCertifi, {  TRABA->ZW1_DATA   ,;
								TRABA->ZW1_CERTIF ,;
								TRABA->ZW1_CNPJ   ,;
								TRABA->ZW1_VOLUME ,;
								TRABA->ZW1_VALOR  ,;
								TRABA->ZW1_NUMERO })
			
		DbSelectArea("TRABA") 
		DbSkip()
	EndDo
	DbSelectArea("TRABA")
	DbCloseArea()
	
	                           
	// Se nao houver certificados, encerra 
	If Empty(aCertifi)
		Aviso("Atencao!","Nao existem Certificados a importar.", { "OK" } )
		RestArea( aAreaDA3 )
		RestArea( aArea )
		Return Nil
	EndIf

	
	nPosDeletado := Len(aHeader) + 1
	
	SA2->( DbSetOrder(3) )  // A2_FILIAL + A2_CGC // 92765361000147
	ZF3->( DbSetOrder(1) )  // ZF3_FILIAL + ZF3_CODMUN // TABELA DE MUNICIPIO
	
	cTesFornec := GetNewPar("IP_TES_COL", "111" ) //SA2->A2_TES
	           
	_aListBox := {}
		
	For nX := 1 to Len(aCertifi)
	
		cCodFornec := Space(06)
		cNomeForne := Space(40)
		cCodMunici := Space(07)
		cNomeMunic := Space(40)
		cEstado    := Space(02)
		
	    //Pesquisa Fornecedor
		cQuery := " SELECT A2_COD, A2_NOME,A2_MUNCOL "    		
		cQuery += " FROM 	" + RetSQLName("SA2")
		cQuery += " WHERE	A2_FILIAL  = '" + xFilial("SA2")	+ "'"
		cQuery += " 	AND	A2_CGC	   = '" + aCertifi[nX][3]	+ "'" 
	    cQuery += " 	AND	A2_MSBLQL  <> '1'"
	    cQuery += " 	AND	D_E_L_E_T_ <> '*'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSA2", .F., .T.)
		If !Eof()
		        
			cCodFornec := TMPSA2->A2_COD
			cNomeForne := TMPSA2->A2_NOME
			cCodMunici := TMPSA2->A2_MUNCOL //SA2->A2_ANPMUNI
		
			//Pesquisa Municipio
			If ZF3->( DbSeek( xFilial("ZF3") + cCodMunici ))
				cNomeMunic := ZF3->ZF3_DESCMU
				cEstado    := ZF3->ZF3_ESTADO
			EndIf
		EndIf
	    TMPSA2->(DbCloseArea())    
		    

		aAdd( _aListBox,{ .f., ;
			PAd(aCertifi[nX][2],Len(ZF6->ZF6_CERTIF)) , ; // Certificado          2
			aCertifi[nX][4],;						 	// Quantidade              3
			Round(aCertifi[nX][5] /aCertifi[nX][4],2),;// Preço Unitário          4
			Pad(aCertifi[nX][3],Len(ZF6->ZF6_CNPJ)),; 	// CGC - CPF               5
			Pad(cCodFornec,Len(ZF6->ZF6_CODFOR)),;     // Codigo do Fornecedor    6
			Pad(cNomeForne,Len(ZF6->ZF6_NOMFOR)),;     // Nome do Fornecedor      7
			Pad(cCodMunici,Len(ZF6->ZF6_CODMUN)),;     // Codigo do Municipio     8
			Pad(cNomeMunic,Len(ZF6->ZF6_NOMMUN)),;     // Nome do Municipio       9
			Pad(cEstado,Len(ZF6->ZF6_UF)),;      	    // Estado                  10
			aCertifi[nX][1],;      	    			// Data Certificado        11
			aCertifi[nX][5],;      	    			// Vlr Total               12
			aCertifi[nX][6],;      	    			// numero do apontamento   13
			} )	
	
	Next nX

	
	//Classifica o aacols em ordem de codigo de certificado
	aSort( _aListBox ,,,{ |X,Y| X[2] < Y[2] } )
	
	//Monta a Interface com o usuario
	_lOk   := .f.
	_lMark := .f.

	cMotorista := M->ZF5_CODMOT
	DbSelectArea("ZF6")		                                                                                                   
	
	Private oOk      := Loadbitmap(GetResources(), 'LBOK')
	Private oNo      := Loadbitmap(GetResources(), 'LBNO')

	DEFINE MSDIALOG _oDlgFrt TITLE "Certificados a Importar" FROM 0,0 TO 500,1100 PIXEL
				
	
	@ 015, 010 Say 'Motorista:'		 Size 032, 8 		  Of _oDlgFrt Pixel
	@ 015, 050 MsGet cMotorista      Size 280, 8 When .f. Of _oDlgFrt Pixel
	
					
	@ 30,05 LISTBOX _oListBox FIELDS HEADER " ","Certificado","Quantidade","Preco Unitario", "CNPJ/CPF" ,"Fornecedor","Nome Fornecedor" ,;
		"Munici�pio" ,"Nome Munici�pio", "Estado" , "Data Certif","Valor Total" , "Nr Apontamento Web" SIZE 490,200 OF _oDlgFrt PIXEL; 
		ON DbLCLICK (_lMark := Inverte(_oListBox:nAt), _oListBox:Refresh())                               
				
	_oListBox:SetArray(_aListBox)
	_oListBox:bLine := { || { Iif( _aListBox[_oListBox:nAt,1], oOk, oNo ), _aListBox[_oListBox:nAt,2], Transform( _aListBox[_oListBox:nAt,3],"@E 999,999,999.99"), Transform(_aListBox[_oListBox:nAt,4],"@E 999,999,999.99"), _aListBox[_oListBox:nAt,5],_aListBox[_oListBox:nAt,6],_aListBox[_oListBox:nAt,7],_aListBox[_oListBox:nAt,8],_aListBox[_oListBox:nAt,9],_aListBox[_oListBox:nAt,10],_aListBox[_oListBox:nAt,11],Transform(_aListBox[_oListBox:nAt,12],"@E 999,999,999.99"),_aListBox[_oListBox:nAt,13] } }
	
	@ 235,100 BUTTON "CONFIRMAR" SIZE 40,10 PIXEL ACTION ( lOkCerticado := .T., _oDlgFrt:End() ) 
	@ 235,150 BUTTON "SAIR"      SIZE 40,10 PIXEL ACTION ( lOkCerticado := .F., _oDlgFrt:End() )
	
	ACTIVATE MSDIALOG _oDlgFrt CENTERED
	
	aAtuCertif := {}

	If lOkCerticado
	
		aCertifi := aClone( _aListBox )
		
		nIt     := Len(acols)
		nAdd    := 0
	
		nX := 0
		nZ := 0
		For nXY := 1 to Len(aCertifi)
		
			// Define se cerficado ja esta no acols anterior
			lJaEstaAcolsAnt := .f.
			If ( nScan := ( Ascan( aCols, { |X| X[nPosCerti] == aCertifi[nXY][02] } ))) > 0
				lJaEstaAcolsAnt := .t.
			EndIf
	
			If aCertifi[nXY][1] .and. lJaEstaAcolsAnt == .f. // Se nao esta deletado e se nao esta no acols anterior
	
				aAdd( aAtuCertif, 	aCertifi[nXY][13] )

				aAdd( aCols, Array ( Len(aHeader) + 1 ) )	                                  
				
				nX := Len( aCols) //++
				
				For nZ := 1 to (Len(aHeader))
	
					If ( aHeader[nZ][10] != "V" ) // Pego campo somente que eh REAL
	
						If Trim(aHeader[nZ][2]) == "ZF6_ITEM"
							cItem := IIf( nX > 1 , aCols[ nX - 1, 1 ] , cItem )
							acols[nX][nZ] := SOMA1 ( cItem )

						ElseIf Trim(aHeader[nZ][2]) == "ZF6_COLETA"
							acols[nX][nZ] := M->ZF5_COLETA
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CERTIF"
							acols[nX][nZ] := aCertifi[nXY][02]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_QTDE"
							acols[nX][nZ] := aCertifi[nXY][03]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_PRUNIT"
							acols[nX][nZ] := aCertifi[nXY][04]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_TOTAL"
							acols[nX][nZ] := aCertifi[nXY][12] //aCertifi[nXY][03] * aCertifi[nXY][04]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CNPJ"
							acols[nX][nZ] := aCertifi[nXY][05]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CODFOR"
							acols[nX][nZ] := aCertifi[nXY][06]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_NOMFOR"
							acols[nX][nZ] := aCertifi[nXY][07]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CODMUN"
							acols[nX][nZ] := aCertifi[nXY][08]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_NOMMUN"
							acols[nX][nZ] := aCertifi[nXY][09]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_UF"
							acols[nX][nZ] := aCertifi[nXY][10]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_ARMAZ"
							acols[nX][nZ] := cArmazem
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_TES"
							acols[nX][nZ] := cTesFornec
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_DATA"
							acols[nX][nZ] := aCertifi[nXY][11]
						ElseIf Trim(aHeader[nZ][2]) == "ZF6_CCUSTO"
							acols[nX][nZ] := cCC_Coleta
						Else
							acols[nX][nZ] := CriaVar( aHeader[nZ][2] )
						EndIf
					EndIf
				Next nZ
				acols[nX][Len(aHeader)+1] := .F.
				
			EndIf
		Next nXY

		n    := nAnterior
		oGetd:ForceRefresh()	  
		oGetD:REFRESH()   
		
	
	Else
	
		aCertifi := {}
		
	EndIf

	For nJ := 1 To Len( aAtuCertif)

		DbSelectArea("ZW1")
		DbSetOrder(1)
		If DbSeek( xfilial("ZW1") + aAtuCertif[nJ] )
			RecLock("ZW1",.f.)
			ZW1->ZW1_STATUS := "I"
			MsUnLock()
		ENDIF 
	Next

	// restaura area atual
	RestArea(aArea)
	
Return ( aCols )
