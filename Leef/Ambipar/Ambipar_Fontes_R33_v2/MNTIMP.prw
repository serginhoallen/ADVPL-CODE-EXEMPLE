#include 'protheus.ch'



//---------------------------------------------------------------------
/*/{Protheus.doc} fValidArq
Gera o cadastro de bens ( ST9...) a partir de um arquivo texto ( *.txt )

@Refeito 07/05/13
@author Guilherme Benkendorf

@author Thiago Olis Machado
@since 09/07/01
@version MP10,MP11
@return .T.
/*/
//---------------------------------------------------------------------
user function MNTIMP()

	Local nOpcao 		:= 0
	Local nHdlArq 		:= 0
	Local cArqa105
	Local cArqVal 		:= space( 20 )
	Local cArquivo 		:= Space( 20 )
	Local aCampos  		:= {}
	Local aInd			:= { "LINHA" }
	
	Private cNewAlias	:= GetNextAlias()
	Private cCadastro	:= ""
	Private aTipos		:= 	{}
	Private aObriga		:=	{}	
	Private aOpcs		:=	{}

	Private _nFILIAL_ 	:=	0
	Private _nCODBEM_ 	:=	0
	Private _nCODFAM_ 	:=	0
	Private _nNOME_ 	:=	0
	Private _nCUSTO_ 	:=	0
	Private _nCALEND_ 	:=	0
	Private _nTIPMOD_ 	:=	0
	Private _nCATBEM_ 	:=	0
	Private _nPADRAO_ 	:=	0
	Private _nESTRUT_ 	:=	0
	Private _nPRIORI_ 	:=	0
	Private _nINDPON_ 	:=	0
	Private _nSITMAN_ 	:=	0
	Private _nSITBEM_ 	:=	0
	
	//Realiza a montagem do TRB
	aAdd( aCampos , { "LINHA"	, "C" , 05 , 0 } )
	aAdd( aCampos , { "BEM"		, "C" , 30 , 0 } )
	aAdd( aCampos , { "DESCR"	, "C" , 30 , 0 } )
	aAdd( aCampos , { "CONTEU"	, "C" , 15 , 0 } )
	
	cArqa105 := NGCriaTRB( aCampos , aInd , cNewAlias )
	
	Define MsDialog oDlg1 Title OemToAnsi( "Geracao do Cadastro de Bens a Partir do Arquivo Texto ") From 15 , 30 To 25,75 Of oMainwnd 
	
	//	@ 3.0 , 2  Say OemToAnsi( "Nome Arquivo Texto ?" ) 
	//	@ 3.0 , 10 MsGet cArqVal Picture "@!" Size 075 , 07 Valid NaoVazio(cArqVal)
	
	Activate MsDialog oDlg1 On Init EnchoiceBar( oDlg1 , ;
												{ | | nOpcao := 1 , oDlg1:End()  } , ; //Confirmar
												{ | | oDlg1:End() } )//Cancelar
	
												//{ | | nOpcao := 1 , If( !fValidArq( cArqVal , @cArquivo , @nHdlArq ) , nOpcao := 0 , oDlg1:End() ) } , ; //Confirmar

	If nOpcao == 1
	
		cArquivo 	:=	cGetFile("Todos (*.csv)|*.csv|","Pesquisa arquivos",0,,.T.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE)
		
		Processa( { | lEnd | fTextProc( cArquivo ) } )
		FClose( nHdlArq )
		dbSelectArea( cNewAlias )
		dbGotop() 
	   
		If RecCount() > 0
			IF MsgYesNo( "Foram encontrados erros na importacao... Deseja Imprimir?" )
				//fPrintInc( cArqVal )
				GeraExcel("Erros encontrados na importacao BENS/ST9")				
	 		ENDIF
		EndIf
	
	Endif
	
	NGDeleTRB( cNewAlias, cArqa105)

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fValidArq
Validacao do arquivo .TXT 

@Refeito 07/05/13
@author Guilherme Benkendorf

@author Elisangela Costa
@since 08/02/02
@version MP10,MP11
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fValidArq( cArqVal , cArquivo , nHdlArq )

	Local lRet := .T.
	cArquivo := AllTrim( cArqVal ) + ".CSV"
	
	If !File(cArquivo)
		Help(" ",1,"NAOEXISARQ")
	 	lRet := .F.
	Else
		nHdlArq := FOpen( cArquivo , 0 )
		FSeek( nHdlArq , 0 , 2 )
	Endif

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} fTextProc
Faz a leitura do arquivo texto e grava no ST9 

@Refeito 07/05/13
@author Guilherme Benkendorf

@author Elisangela Costa
@since 08/02/02
@version MP10,MP11
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fTextProc( cArquivo )
	
	Local i				:= 0
	Local nCmps			:= 0
	Local nNumLinhas	:= 0
	Local cTexLine  	:= ""
//	Local cString		:= MEMOREAD( cArquivo )
	Local lOk			:= .T.
	Local aInfos		:= {}
	Local aCmpST9		:= {}
	Local lExcluiAntes	:= .F.
	Local cAliasST9 	:= 	GetNextAlias()

	FT_FUSE(cArquivo)                
	FT_FGOTOP() 
	
	nNumLinhas	:= FT_FLastRec() //MLCOUNT( cString , 79 )
	
	ProcRegua( nNumLinhas )
	
	FT_FGOTOP() 
	
	If MsgYesNo("Deseja apagar a tabela ST9?")
		DbSelectArea("ST9")
		ZAP
	EndIf
	
	// apaga registros da ST9 para procedimento de atualização de dados 
	if lExcluiAntes 
		While !FT_FEOF()
			i++
			cTexLine := FT_FREADLN() //MEMOLINE( cString , , i )
			If i == 1
				If fPrepCampos( @aCmpST9 , cTexLine )
					FT_FSKIP()
					Loop
				Else
					RETURN()
				EndIf
			EndIf 
			fSepCampo( @aInfos , aCmpST9 , @cTexLine )
			
			BeginSQL Alias cAliasST9
				SELECT 
					ST9.R_E_C_N_O_ AS T9_RECNO
				FROM 
					%TABLE:ST9% ST9
				WHERE
					ST9.%NOTDEL% AND
					ST9.T9_CODBEM = %Exp:PADR(aInfos[ _nCODBEM_ ],TamSX3("T9_CODBEM")[1])%
			EndSQL
			(cAliasST9)->(DbGoTop())
			While (cAliasST9)->(!Eof())
				ST9->(dbgoto((cAliasST9)->T9_RECNO))
				Reclock("ST9",.F.)
					ST9->(DbDelete())
				MsUnLock("ST9")
				(cAliasST9)->(dbSkip())
			enddo
			(cAliasST9)->(dbCloseArea())
			FT_FSKIP()
		endDo 

		i := 0
		FT_FGOTOP() 
	endif
	
	
	
	//For i := 1 to nNumLinhas
	While !FT_FEOF()
		i++
		IncProc()
	    
		aInfos := {}
		//cTexLine recebe a linha de texto correspondente a i
		cTexLine := FT_FREADLN() //MEMOLINE( cString , , i )
	
		If i == 1
			If fPrepCampos( @aCmpST9 , cTexLine )
				FT_FSKIP()
				Loop
			Else
				RETURN()
			EndIf
		EndIf 
		
		// Carrega Valores
		fSepCampo( @aInfos , aCmpST9 , @cTexLine )
	
		// GRAVA NO ST9
		lOk := .t.
		
		//Valida o registro para importacao
		lOk := fValImport( i , @aInfos, aCmpST9 )
	
		If lOk
			dbSelectArea("ST9")
			dbSetOrder(1)                                                        
			If !dbSeek( aInfos[ _nFILIAL_ ] + PADR(aInfos[ _nCODBEM_ ],TamSX3("T9_CODBEM")[1]) )
				RecLock( "ST9" , .T. )
				ST9->T9_FILIAL	:= aInfos[ _nFILIAL_ ]
				For nCmps := 1 To Len( aCmpST9 )
					If aTipos[nCmps] == "D"
						&( "ST9->" + aCmpST9[ nCmps ] ) := CtoD(aInfos[ nCmps ])
					ElseIf aTipos[nCmps] == "N"
						&( "ST9->" + aCmpST9[ nCmps ] ) := Val(aInfos[ nCmps ])
					Else
						&( "ST9->" + aCmpST9[ nCmps ] ) := aInfos[ nCmps ]
					EndIf
				Next nCmps
				ST9->T9_TEMCONT	:= "N"	
				ST9->T9_MOVIBEM	:= "S" // Cadastra como "S"(Sim) a movimentação do bem.
				ST9->T9_LUBRIFI := "2"
				ST9->T9_PARTEDI := "2"
				ST9->( MsUnLock() )
			Else
				fGravaTrb( i ,aInfos[ _nCODBEM_ ], "Codigo do bem ja cadastrado" , aInfos[ _nCODBEM_ ] ) 
			EndIf
			
		EndIf
		FT_FSKIP()
	endDo 
	FT_FUSE()  

return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fPrepCampos
Carrega array aCampos, definindo os campos da ST9, que serão importados;

@author Guilherme Benkendorf
@since 07/05/13
@version MP10,MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fPrepCampos( aCampos , cTexLine)
	Local	nCamp	:=	0

	//Faz o Texto da Linha trocar todas as virgulas, por " , "
	cTexLine		:= StrTran( cTexLine , "," , "." )
	cTexLine		:= StrTran( cTexLine , ";" , " ; " )
	
	//Realiza o tratamento no texto para que a cada existencia de ",", vire uma posicao de array
	aCampos			:= StrTokArr( cTexLine , ";" )

	If Len (aCampos) > 0
		For nCamp := 1 to Len(aCampos)
			aCampos[nCamp] := AllTrim(Upper(aCampos[nCamp]))	
			DbSelectArea("SX3")
		    DbSetOrder(2)
		    If DbSeek(aCampos[nCamp])
		    	aAdd(aTipos, SX3->X3_TIPO)
		    	aAdd(aObriga, X3Obrigat(SX3->X3_CAMPO))	
	 			aAdd(aOpcs, SX3->X3_CBOX)
	 			//SX3->X3_RELACAO
			EndIf	
		Next nCamp
		
		_nFILIAL_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_FILIAL"}		) //fILIAL
		_nCODBEM_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_CODBEM"}		) //1Bem
		_nCODFAM_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_CODFAMI"}	) //2Familia
		_nNOME_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_NOME"}		) //3Nome do Bem
		_nCUSTO_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_CCUSTO"}		) //4Centro Custo
		_nCALEND_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_CALENDA"}	) //5Turno
		_nTIPMOD_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_TIPMOD"}		) //6Tipo Modelo
		_nCATBEM_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_CATBEM"}		) //7Categ. Bem
		_nPADRAO_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_PADRAO"}		) //8Padrao Famil 
		_nESTRUT_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_ESTRUTU"}	) //9Estrutura
		_nPRIORI_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_PRIORID"}	) //10Prioridade
		_nINDPON_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_INDPOND"}	) //11Muda Pondera
		_nSITMAN_ := aScan(aCampos, {|x| AllTrim(x) ==  "T9_SITMAN"}		) //12Situacao Manutencao
		_nSITBEM_ := aScan(aCampos, {|x| AllTrim(x) == "T9_SITBEM"}		) //13Situacao Bem

	Else
		Alert('A Primeira linha do arquivo deve conter o nome dos campos. Estrutura Inválida!')
		RETURN(.F.)
	EndIf

Return(.T.)

//---------------------------------------------------------------------
/*/{Protheus.doc} fGravaTrb
Carrega TRB com inconssistencias;

@Refeito Guilherme Benkendorf
@since 07/05/13

@author
@since 
@version MP10,MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fGravaTrb( nItem , cBem, cDes , nConteu )
    //GRAVACAO NA TABELA TRB DOS REGISTROS ERRADOS ENCONTRADOS NO ARQUIVO TXT
    
    dbSelectArea( cNewAlias )
    ( cNewAlias )->( DbAppend() )
    ( cNewAlias )->LINHA	:= Str( nItem , 5 )
    ( cNewAlias )->BEM		:= cBem
    ( cNewAlias )->DESCR		:= cDes
    ( cNewAlias )->CONTEU	:= nConteu
       
Return .t.

//---------------------------------------------------------------------
/*/{Protheus.doc} fSepCampo
Separa os campo da linha do arquivo *.TXT

@Refeito 07/05/13
@author Guilherme Benkendorf

@author 
@since 
@version MP10,MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fSepCampo( aInfos , aCampos , cTexLine )

	Local nCampo	:= 0
	Local nTotCampo := Len( aCampos )

	cTexLine		:= StrTran( cTexLine , "," , "." )
	cTexLine		:= StrTran( cTexLine , ";" , " ; " )
	
	//Realiza o tratamento no texto para que a cada existencia de ",", vire uma posicao de array
	aInfos			:= StrTokArr( cTexLine , ";" )
	//Clona o array com as informacoes dos campos
   //	aInfos 			:= aClone( aCampos )
	
	//Verifica se há divergencia no tamanho dos campos
	If Len( aInfos ) < nTotCampo
		//Caso haja, adiciona posicoes para completar a diferenca
		For nCampo := 1 To ( nTotCampo - Len( aInfos ) )
			aAdd( aInfos , "" )
		Next nCampo
	EndIf
    
    //Retira os Espacos e Coloca para Maiusculas as Posicoes para nao adicionar errado os campos 
	For nCampo := 1 To Len( aInfos )
		aInfos[ nCampo ] := AllTrim( Upper( aInfos[ nCampo ] ) )
	Next nCampo
	
Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} fValImport
Valida importancao do arquivo txt

@param nlin - Valor de i no fTextProc()

@author Guilherme Benkendorf
@since 06/05/2013 
@version MP10,MP11
@return lOk
/*/
//---------------------------------------------------------------------
Static Function fValImport( nLin , aInfos, aCmpST9 )

	Local lOk		:= .T.
	Local lFrota	:= NGVERUTFR()//Verifica se eh ambiente Frota
	Local aArea 	:= GetArea()
	Local	nCamp	:=	0
	
	//Verifica se o codigo do bem esta preenchido
	If Empty( aInfos[ _nCODBEM_ ] )
		fGravaTrb( nLin , aInfos[ _nCODBEM_ ], "Bem nao informado" ) //
		lOk := .F.
	Endif
	//Verifica se o codigo da familia esta preenchido	     
	If Empty( aInfos[ _nCODFAM_ ] )
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Familia nao informada" ) //
		lOk := .F.
	Endif 
	//Verifica se o codigo do centro de custo esta preenchido	
	If Empty( aInfos[ _nCUSTO_ ] )
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Centro de Custo nao Informado" ) //
		lOk := .F.
	Endif
	//Verifica se o codigo do turno esta preenchido	
	If Empty( aInfos[ _nCALEND_ ] )
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Calendario nao Informado" ) //
		lOk := .F.
	Endif
	//Caso for Frota verifica se o codigo do tipo modelo esta preenchido	
	If lFrota
		If Empty( aInfos[ _nTIPMOD_ ] )
			fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Tipo Modelo não informado" ) //
			lOk := .F.
		EndIf
	Endif
	//Define valeres padrão...
	//Verifica se o categoria do bem não esta preenchido
	If Empty( aInfos[ _nCATBEM_ ] )
	 	//define como '1 = Bem' caso nao preenchido
		aInfos[ _nCATBEM_ ] := "1"
	//Verifica a existencia do Combo
	ElseIf Empty(NGRETSX3BOX(aCmpST9[_nCATBEM_],aInfos[ _nCATBEM_ ]))
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Categoria do Bem Inválido", aInfos[ _nCATBEM_ ] ) //
		lOk := .F.
	EndIf
	
	If Empty( aInfos[ _nPADRAO_ ] )
		//define como 'N = Nao' caso nao preenchido
		aInfos[ _nPADRAO_ ] := "N"
	//Verifica a existencia do Combo
	ElseIf Empty(NGRETSX3BOX(aCmpST9[_nPADRAO_],aInfos[ _nPADRAO_ ]))
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Familia padrão Inválido" , aInfos[ _nPADRAO_ ] ) //
		lOk := .F.
	Endif
	
	If Empty( aInfos[ _nESTRUT_ ] )
		//define como 'N = Nao' caso nao preenchido
		aInfos[ _nESTRUT_ ] := "N"
	//Verifica a existencia do Combo
	ElseIf Empty(NGRETSX3BOX(aCmpST9[_nESTRUT_],aInfos[ _nESTRUT_ ]))
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Estrutura Inválido" , aInfos[ _nESTRUT_ ] ) //
		lOk := .F.	
	Endif
	
	If Empty( aInfos[ _nPRIORI_ ] )
		//define como 'ZZZ' caso nao preenchido
		aInfos[ _nPRIORI_ ] := Replicate( "Z" , Len( ST9->T9_PRIORID ) )
	EndIf
	
	If Empty( aInfos[ _nINDPON_ ] )
		//define como 'N = Nao' caso nao preenchido
		aInfos[ _nINDPON_ ] := "N"
	//Verifica a existencia do Combo
	ElseIf Empty(NGRETSX3BOX(aCmpST9[_nINDPON_],aInfos[ _nINDPON_ ]))
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Muda Pondera Inválido" , aInfos[ _nINDPON_ ] ) //
		lOk := .F.	
	Endif
	
	If Empty( aInfos[ _nSITMAN_ ] )
		//define como 'A = Ativo' caso nao preenchido
		aInfos[ _nSITMAN_ ] := "A"
	//Verifica a existencia do Combo
	ElseIf Empty(NGRETSX3BOX(aCmpST9[_nSITMAN_],aInfos[ _nSITMAN_ ]))
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Situação Manutenção Inválido" , aInfos[ _nSITMAN_ ] ) //
		lOk := .F.		
	Endif
	
	If Empty( aInfos[ _nSITBEM_ ] )
		//define como 'A = Ativo' caso nao preenchido
		aInfos[ _nSITBEM_ ] := "A"
	//Verifica a existencia do Combo
	ElseIf Empty(NGRETSX3BOX(aCmpST9[_nSITBEM_],aInfos[ _nSITBEM_ ]))
		fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Situação do Bem Inválido" , aInfos[ _nSITMAN_ ] ) //
		lOk := .F.	
	Endif
	     
	// CONSISTENCIA DA FAMILIA
	If !Empty( aInfos[ _nCODFAM_ ] )  
		dbSelectArea( "ST6" ) //COMPARTILHADA
		dbSetOrder( 1 )
		If !dbSeek( XFILIAL('ST6')  + aInfos[ _nCODFAM_ ] )
			fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Familia Invalida" , aInfos[ _nCODFAM_ ] )  //
			lOk := .F.
		EndIf                             
	EndIf
	                 
	// CONSISTENCIA DO CENTRO DE CUSTO 
	If !Empty( aInfos[ _nCUSTO_ ] )  
		dbSelectArea( "CTT" ) //EXCLUSIVA
		dbSetOrder( 1 )
		If !dbSeek( aInfos[ _nFILIAL_ ] + aInfos[ _nCUSTO_ ] )
			fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Centro de Custo Invalido" , aInfos[ _nCUSTO_ ] ) //
			lOk := .F.
		EndIf
	EndIf
	       
	//CONSISTENCIA DO CALENDARIO
	If !Empty( aInfos[ _nCALEND_ ] )
		dbSelectArea( "SH7" )  //COMPARTILHADA
		dbSetOrder( 1 )
		If !dbSeek( XFILIAL('SH7') + aInfos[ _nCALEND_ ] )
			fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Calendario Invalido" , aInfos[ _nCALEND_ ] ) //
			lOk := .F.
		EndIf                     
	EndIf
	     
	//CONSISTENCIA DO TIPO MODELO
	If !Empty( aInfos[ _nTIPMOD_ ] )   
		dbSelectArea( "TQR" ) //COMPARTILHADA
		dbSetOrder( 1 )
		If !dbSeek( XFILIAL('TQR') + aInfos[ _nTIPMOD_ ] ) 
			fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "Tipo Modelo Invalido" , aInfos[ _nTIPMOD_ ] ) //
			lOk := .F.
		EndIf                     
	EndIf

	For nCamp := 1 to Len(aCmpST9)
		If ! Empty(aOpcs[nCamp]) .and. ! Empty(aInfos[ nCamp ])
			If Empty(NGRETSX3BOX(aCmpST9[nCamp],aInfos[nCamp]))
				fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "VALOR INVALIDO - " + aCmpST9[nCamp], aInfos[ nCamp ] ) //
				lOk := .F.		
			Endif
		EndIf
		If aObriga[nCamp] .and. Empty(aInfos[nCamp])
			fGravaTrb( nLin ,aInfos[ _nCODBEM_ ], "OBRIGA - " + aCmpST9[nCamp] , aInfos[ nCamp ] ) //		
		EndIf
	Next nCamp
	
	RestArea( aArea )
     
Return lOk

//---------------------------------------------------------------------
/*/{Protheus.doc} fPrintInc
Impressao de inconssistencias da importacao

@author 
@since 
@version MP10,MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fPrintInc( cArqErro )

	Local cString  		:= "SA1"
	
	Private cDesc1   	:= "Geracao de Erros encontrados durante a importacao de bens para a tabela ST9" //
	Private cDesc2   	:= " "
	Private cDesc3   	:= " "
	Private wnrel    	:= "MNTA105"
	Private aReturn  	:= { "Zebrado" , 1 , "Administracao" , 1 , 2 , 1 , "" , 1 }
	Private nLastKey 	:= 0
	Private cTamanho  	:= "M"
	Private cNomeProg 	:= "MNTA105"
	Private Titulo   	:= "Erros Encontrados na Importacao de Bens no" + " " + cArqErro //
	
	//---------------------------------------------
	// Envia controle para a funcao SETPRINT
	//---------------------------------------------
	wnrel := SetPrint( cString , wnrel , , Titulo , cDesc1 , cDesc2 , cDesc3 , .F. , "" )
	
	If nLastKey == 27
	   Set Filter To
	   Return
	Endif
	
	SetDefault( aReturn , cString )
	If nLastKey == 27
	   Set Filter To
	   Return
	Endif
	
	RptStatus( { | lEnd | fPrintRel( @lEnd , wnRel , Titulo , cTamanho ) } , Titulo )
	
Return NIL

//---------------------------------------------------------------------
/*/{Protheus.doc} fPrintInc
Chamada do Relat¢rio

@Refeito 07/05/13
@author Guilherme Benkendorf

@author Elisangela Costa 
@since 08/02/02
@version MP10,MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fPrintRel


	
	// Monta os Cabecalhos 
	Local Cabec1	:= "Linha    Mensagem                        Conteudo" //
	Local Cabec2	:= " "
	Local nTipo		:= 0
	
	//Define variaveis basicas de impressao
	Private Li		:= 80
	Private lEnd	:= .F.
	Private m_pag	:= 1
	
	// Verifica se deve comprimir ou nao
	nTipo  := If( aReturn[4] == 1 , 15 , 18 )
	
	/*/
	          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
	01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	*************************************************************************************************************************************
	                                                                                                                         xxxxx.:   xx
	xxx/xxxxxxx/xxxxx                     Erros Encontrados na Importacao de Bens                                         xxxxx: xx/xx/xx
	xxxx...: xx:xx:xx                                                                                                    xxxxxx: xx/xx/xx
	*************************************************************************************************************************************
	Linha    Mensagem                        Conteudo
	*************************************************************************************************************************************
	xxxxx    xxxxxxxxxxxxxxxxxxxxxxxxxxxxx   xxxxxxxxxxxx
	xxxxx    xxxxxxxxxxxxxxxxxxxxxxxxxxxxx   xxxxxxxxxxxx
	*/
	
	dbSelectArea( cNewAlias )
	dbGoTop()
	SetRegua( LastRec() )
	While !Eof()
	      If lEnd
	         @ PROW() + 1 , 001 PSAY "CANCELADO PELO OPERADOR" //
	         Exit
	      EndIf
	      IncRegua()
	      SomaLinha( Cabec1 , Cabec2 , nTipo )
	      @Li , 001 PSAY ( cNewAlias )->LINHA
	      @Li , 009 PSAY ( cNewAlias )->DESCR
	      @Li , 041 PSAY ( cNewAlias )->CONTEU
	      dbSelectArea( cNewAlias )
	      dbskip()
	EndDo
	
	RetIndex( "SA1" )
	Set Filter To
	Set device to Screen
	If aReturn[ 5 ] == 1
	   Set Printer To
	   dbCommitAll()
	   OurSpool( wnrel )
	Endif
	Ms_Flush()

Return NIL

//---------------------------------------------------------------------
/*/{Protheus.doc} SomaLinha
Chamada do Relat¢rio

@Refeito 07/05/13
@author Guilherme Benkendorf

@author Inacio Kolling 
@since 08/02/02
@version MP10,MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function SomaLinha( Cabec1 , Cabec2 , nTipo )
    
    Li++
	If Li > 58
        Cabec( Titulo , Cabec1 , Cabec2 , cNomeProg , cTamanho , nTipo )
	EndIf
Return .T.



//+-------------------------------------------
//|Função: GeraExcel - Gera a planilha Excel
//+-------------------------------------------   
STATIC FUNCTION GeraExcel(cTit)
	Local	aHder   	:=	{}
	Local 	aCls		:=	{}
	Local	nLenHdr		:=	0

	aAdd(aHder, "Linha")
	aAdd(aHder, "Bem")
	aAdd(aHder, "Mensagem")
	aAdd(aHder, "Conteudo")
	                        
	nLenHdr		:=	Len(aHder)

	dbSelectArea( cNewAlias )
	dbGoTop()
	While !Eof()
	      aAdd(aCls, {;
		      	( cNewAlias )->LINHA,;
		      	( cNewAlias )->BEM,;
		      	( cNewAlias )->DESCR,;
		      	( cNewAlias )->CONTEU})
		      	
	      dbSelectArea( cNewAlias )
	      dbskip()
	EndDo


	DlgToExcel( { { "ARRAY" , cTit , aHder , aCls } } )

RETURN()