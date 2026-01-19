#INCLUDE 'TOTVS.CH'

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*/{Protheus.doc} UACOMPAT
Função principal de processamento

@since		28/04/2016

@Example		U_UACOMPAT()

@see		http://www.universoadvpl.com/
/*/
User Function UPDNWLNG( cEmpAmb, cFilAmb )
Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := "ocorra eventuais falhas, esse backup seja ser restaurado."
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.
Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

Private oMainWnd  := NIL
Private oProcess  := NIL

#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

__cInterNet := NIL
__lPYME     := .F.

Set Dele On

// Mensagens de Tela Inicial
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
aAdd( aSay, cDesc4 )
aAdd( aSay, cDesc5 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

If lAuto
	lOk := .T.
Else
	FormBatch(  cTitulo,  aSay,  aButton )
EndIf

If lOk 
	If lAuto 
		aMarcadas :={{ cEmpAmb, cFilAmb, "" }}
	Else 
 		aMarcadas := EscEmpresa()
 	EndIf

	If !Empty( aMarcadas )
 		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
 			oProcess := MsNewProcess():New( { | lEnd | lOk := UPDProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
 			oProcess:Activate()

 		If lAuto
 			If lOk
 				MsgStop( "Atualização Realizada.", "UniversoADVPL" )
 			Else
 				MsgStop( "Atualização não Realizada.", "UniversoADVPL" )
 			EndIf
			dbCloseAll()
 		Else
 			If lOk
 				Final( "Atualização Concluída." )
 			Else
 				Final( "Atualização não Realizada." )
 			EndIf
 		EndIf

 		Else
 			MsgStop( "Atualização não Realizada.", "UniversoADVPL" )

 		EndIf

 	Else
 		MsgStop( "Atualização não Realizada.", "UniversoADVPL" )

 	EndIf

EndIf
Return( Nil )

/*/{Protheus.doc} UPDProc
Função principal de processamento

@since		28/04/2016

@Param		@lEnd, Boolean, Final
@Param		aMarcadas, Array, Array

@Example		UPDProc()

@see		http://www.universoadvpl.com/
/*/
Static Function UPDProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := "Arquivos Texto" + "(*.TXT)|*.txt|"
Local   cTCBuild  := "TCGetBuild"
Local   cTexto    := ""
Local   cTopBuild := ""
Local   lOpen     := .F.
Local   lRet      := .T.
Local   nI        := 0
Local   nPos      := 0
Local   nRecno    := 0
Local   nX        := 0
Local   oDlg      := NIL
Local   oFont     := NIL
Local   oMemo     := NIL

Private aArqUpd   := {}

If ( lOpen := MyOpenSm0(.T.) )

	dbSelectArea( "SM0" )
	dbGoTop()

	Do While !SM0->( EOF() )
 		// So adiciona no aRecnoSM0 se a empresa for diferente
 		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
 		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0 
 			aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
 		EndIf
 		SM0->( dbSkip() )
 	EndDo

 	SM0->( dbCloseArea() )

 	If lOpen

 		For nI := 1 To Len( aRecnoSM0 )

 			If !( lOpen := MyOpenSm0(.F.) )
 				MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
 				Exit
 			EndIf 

 			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

 			RpcSetType( 3 )
 			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

 			lMsFinalAuto := .F.
 			lMsHelpAuto  := .F.

 			cTexto += Replicate( "-", 128 ) + CRLF
 			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

 			oProcess:SetRegua1( 8 )

 			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 			//³Atualiza o dicionário SX3         ³
 			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
 			UPDSX3( @cTexto )

 			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 			//³Atualiza o dicionário SIX         ³
 			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
 			UPDSIX( @cTexto )

 			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 			//³Atualiza o dicionário HELP         ³
 			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
 			UPDHELP( @cTexto ) 

 			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
 			oProcess:IncRegua2( "Atualizando campos/índices" )

 			// Alteracao fisica dos arquivos
 			__SetX31Mode( .F. )

 			If FindFunction(cTCBuild)
 				cTopBuild := &cTCBuild.()
 			EndIf

 			For nX := 1 To Len( aArqUpd )

 				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
 					If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND.;
 						!aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
 						TcInternal( 25, "CLOB" )
 					EndIf
 				EndIf

 				If Select( aArqUpd[nX] ) > 0
 					dbSelectArea( aArqUpd[nX] )
 					dbCloseArea()
 				EndIf

 				X31UpdTable( aArqUpd[nX] )

 				If __GetX31Error()
 					Alert( __GetX31Trace() )
 					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
 					cTexto := __GetX31Trace() + aArqUpd[nX] + CRLF + cTexto 
 				EndIf

 				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
 					TcInternal( 25, "OFF" )
 				EndIf

 			Next nX 


 			RpcClearEnv()

 		Next nI

 		If MyOpenSm0(.T.)

 			cAux += Replicate( "-", 128 ) + CRLF
 			cAux += Replicate( " ", 128 ) + CRLF
 			cAux += "LOG DA ATUALIZACAO DOS DICIONÁRIOS" + CRLF
 			cAux += Replicate( " ", 128 ) + CRLF
 			cAux += Replicate( "-", 128 ) + CRLF
 			cAux += CRLF
 			cAux += " Dados Ambiente" + CRLF
 			cAux += " --------------------"  + CRLF
 			cAux += " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt  + CRLF
 			cAux += " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
 			cAux += " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
 			cAux += " DataBase...........: " + DtoC( dDataBase )  + CRLF
 			cAux += " Data / Hora Inicio.: " + DtoC( Date() )  + " / " + Time()  + CRLF
 			cAux += " Environment........: " + GetEnvServer()  + CRLF
 			cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
 			cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
 			cAux += " Versao.............: " + GetVersao(.T.)  + CRLF
 			cAux += " Usuario TOTVS .....: " + __cUserId + " " +  cUserName + CRLF
 			cAux += " Computer Name......: " + GetComputerName() + CRLF

 			aInfo   := GetUserInfo()
 			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
 				cAux += " "  + CRLF
 				cAux += " Dados Thread" + CRLF
 				cAux += " --------------------"  + CRLF
 				cAux += " Usuario da Rede....: " + aInfo[nPos][1] + CRLF
 				cAux += " Estacao............: " + aInfo[nPos][2] + CRLF
 				cAux += " Programa Inicial...: " + aInfo[nPos][5] + CRLF
 				cAux += " Environment........: " + aInfo[nPos][6] + CRLF
 				cAux += " Conexao............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
 			EndIf
 			cAux += Replicate( "-", 128 ) + CRLF
 			cAux += CRLF

 			cTexto += CRLF

 			cTexto += Replicate( "-", 128 ) + CRLF
 			cTexto += " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time()  + CRLF
 			cTexto += Replicate( "-", 128 ) + CRLF

 			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

 			Define Font oFont Name "Mono AS" Size 5, 12 

 			Define MsDialog oDlg Title "Atualizacao concluida." From 3, 0 to 340, 417 Pixel

 			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
 			oMemo:bRClicked := { || AllwaysTrue() }
 			oMemo:oFont     := oFont

 			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga 
 			Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
 			MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel

 			Activate MsDialog oDlg Center

 		EndIf

 	EndIf

Else

 	lRet := .F.

EndIf

Return lRet

/*/{Protheus.doc} UPDSX3
Atualiza SX3

@since		28/04/2016

@Param		cTexto, String, Texto

@Example		UPDSX3()
/*/
Static Function UPDSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local aTmp	  := {}
Local aOrdem	  := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

aAdd( aEstrut, "X3_ARQUIVO" )
aAdd( aEstrut, "X3_ORDEM" )
aAdd( aEstrut, "X3_CAMPO" )
aAdd( aEstrut, "X3_TIPO" )
aAdd( aEstrut, "X3_TAMANHO" )
aAdd( aEstrut, "X3_DECIMAL" )
aAdd( aEstrut, "X3_TITULO" )
aAdd( aEstrut, "X3_TITSPA" )
aAdd( aEstrut, "X3_TITENG" )
aAdd( aEstrut, "X3_DESCRIC" )
aAdd( aEstrut, "X3_DESCSPA" )
aAdd( aEstrut, "X3_DESCENG" )
aAdd( aEstrut, "X3_PICTURE" )
aAdd( aEstrut, "X3_VALID" )
aAdd( aEstrut, "X3_USADO" )
aAdd( aEstrut, "X3_RELACAO" )
aAdd( aEstrut, "X3_F3" )
aAdd( aEstrut, "X3_NIVEL" )
aAdd( aEstrut, "X3_RESERV" )
aAdd( aEstrut, "X3_CHECK" )
aAdd( aEstrut, "X3_TRIGGER" )
aAdd( aEstrut, "X3_PROPRI" )
aAdd( aEstrut, "X3_BROWSE" )
aAdd( aEstrut, "X3_VISUAL" )
aAdd( aEstrut, "X3_CONTEXT" )
aAdd( aEstrut, "X3_OBRIGAT" )
aAdd( aEstrut, "X3_VLDUSER" )
aAdd( aEstrut, "X3_CBOX" )
aAdd( aEstrut, "X3_CBOXSPA" )
aAdd( aEstrut, "X3_CBOXENG" )
aAdd( aEstrut, "X3_PICTVAR" )
aAdd( aEstrut, "X3_WHEN" )
aAdd( aEstrut, "X3_INIBRW" )
aAdd( aEstrut, "X3_GRPSXG" )
aAdd( aEstrut, "X3_FOLDER" )
aAdd( aEstrut, "X3_PYME" )
aAdd( aEstrut, "X3_CONDSQL" )
aAdd( aEstrut, "X3_CHKSQL" )
aAdd( aEstrut, "X3_IDXSRV" )
aAdd( aEstrut, "X3_ORTOGRA" )
aAdd( aEstrut, "X3_IDXFLD" )
aAdd( aEstrut, "X3_TELA" )
aAdd( aEstrut, "X3_AGRUP" )
aAdd( aEstrut, "X3_POSLGT" )
aAdd( aEstrut, "X3_MODAL" )

If FieldPos("D1_ZVALDES") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZVALDES' )               		                      //X3_CAMPO
aAdd( aTmp, 'N' )                         	                           //X3_TIPO
aAdd( aTmp, 14 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Vlr.Despesa' )       		                                   //X3_TITULO
aAdd( aTmp, 'Vlr.Despesa' )              	                            //X3_TITSPA
aAdd( aTmp, 'Vlr.Despesa' )                  	                        //X3_TITENG
aAdd( aTmp, 'Valor da Despesa' )                                 //X3_DESCRIC
aAdd( aTmp, 'Valor da Despesa' )                                 //X3_DESCSPA
aAdd( aTmp, 'Valor da Despesa' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("D1_ZVALCIF") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZVALCIF' )               		                      //X3_CAMPO
aAdd( aTmp, 'N' )                         	                           //X3_TIPO
aAdd( aTmp, 14 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Vlr.cif' )       		                                   //X3_TITULO
aAdd( aTmp, 'Vlr.cif' )              	                            //X3_TITSPA
aAdd( aTmp, 'Vlr.cif' )                  	                        //X3_TITENG
aAdd( aTmp, 'Valor cif' )                                 //X3_DESCRIC
aAdd( aTmp, 'Valor cif' )                                 //X3_DESCSPA
aAdd( aTmp, 'Valor cif' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("D1_ZVALIPI") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZVALIPI' )               		                      //X3_CAMPO
aAdd( aTmp, 'N' )                         	                           //X3_TIPO
aAdd( aTmp, 14 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Vlr.Ipi' )       		                                   //X3_TITULO
aAdd( aTmp, 'Vlr.Ipi' )              	                            //X3_TITSPA
aAdd( aTmp, 'Vlr.Ipi' )                  	                        //X3_TITENG
aAdd( aTmp, 'Valor do Ipi' )                                 //X3_DESCRIC
aAdd( aTmp, 'Valor do Ipi' )                                 //X3_DESCSPA
aAdd( aTmp, 'Valor do Ipi' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("F1_ZTPFRE") == 0
	cOrdem := RetornaOrdem( "SF1", aOrdem )
Else
	cOrdem := GetOrdem( "SF1" )
Endif

aTmp := {}
aAdd( aTmp, 'SF1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'F1_ZTPFRE' )               		                      //X3_CAMPO
aAdd( aTmp, 'C' )                         	                           //X3_TIPO
aAdd( aTmp, 2 )                                                      //X3_TAMANHO
aAdd( aTmp, 0 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Tipo frete' )       		                                   //X3_TITULO
aAdd( aTmp, 'Tipo frete' )              	                            //X3_TITSPA
aAdd( aTmp, 'Tipo frete' )                  	                        //X3_TITENG
aAdd( aTmp, 'PP-PREPAID CC-COLLECT' )                                 //X3_DESCRIC
aAdd( aTmp, 'PP-PREPAID CC-COLLECT' )                                 //X3_DESCSPA
aAdd( aTmp, 'PP-PREPAID CC-COLLECT' )                                 //X3_DESCENG
aAdd( aTmp, '' )                 					                 //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("F1_ZTPSEG") == 0
	cOrdem := RetornaOrdem( "SF1", aOrdem )
Else
	cOrdem := GetOrdem( "SF1" )
Endif

aTmp := {}
aAdd( aTmp, 'SF1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'F1_ZTPSEG' )               		                      //X3_CAMPO
aAdd( aTmp, 'C' )                         	                           //X3_TIPO
aAdd( aTmp, 2 )                                                      //X3_TAMANHO
aAdd( aTmp, 0 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Tipo Seguro' )       		                                   //X3_TITULO
aAdd( aTmp, 'Tipo Seguro' )              	                            //X3_TITSPA
aAdd( aTmp, 'Tipo Seguro' )                  	                        //X3_TITENG
aAdd( aTmp, 'PP-PREPAID CC-COLLECT' )                                 //X3_DESCRIC
aAdd( aTmp, 'PP-PREPAID CC-COLLECT' )                                 //X3_DESCSPA
aAdd( aTmp, 'PP-PREPAID CC-COLLECT' )                                 //X3_DESCENG
aAdd( aTmp, '' )                 					                 //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )


If FieldPos("D1_ZII") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZII' )                     		                      //X3_CAMPO
aAdd( aTmp, 'N' )                         	                           //X3_TIPO
aAdd( aTmp, 14 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Vlr.II' )       		                                   //X3_TITULO
aAdd( aTmp, 'Vlr.II' )              	                            //X3_TITSPA
aAdd( aTmp, 'Vlr.II' )                  	                        //X3_TITENG
aAdd( aTmp, 'Valor do imp.importacao' )                                 //X3_DESCRIC
aAdd( aTmp, 'Valor do imp.importacao' )                                 //X3_DESCSPA
aAdd( aTmp, 'Valor do imp.importacao' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("D1_ZVALANT") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZVALANT' )                                            //X3_CAMPO
aAdd( aTmp, 'N' )                                                     //X3_TIPO
aAdd( aTmp, 14 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Vlr.AntiDump' )                                          //X3_TITULO
aAdd( aTmp, 'Vlr.AntiDump' )                                          //X3_TITSPA
aAdd( aTmp, 'Vlr.AntiDump' )                                          //X3_TITENG
aAdd( aTmp, 'Valor do anti dumping' )                                 //X3_DESCRIC
aAdd( aTmp, 'Valor do anti dumping' )                                 //X3_DESCSPA
aAdd( aTmp, 'Valor do anti dumping' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("D1_ZVALSIS") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZVALSIS' )                                            //X3_CAMPO
aAdd( aTmp, 'N' )                                                     //X3_TIPO
aAdd( aTmp, 14 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Vlr.Siscomex' )                                          //X3_TITULO
aAdd( aTmp, 'Vlr.Siscomex' )                                          //X3_TITSPA
aAdd( aTmp, 'Vlr.Siscomex' )                                          //X3_TITENG
aAdd( aTmp, 'Valor do siscomex' )                                     //X3_DESCRIC
aAdd( aTmp, 'Valor do siscomex' )                                     //X3_DESCSPA
aAdd( aTmp, 'Valor do siscomex' )                                     //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("D1_ZVALACR") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZVALACR' )                                             //X3_CAMPO
aAdd( aTmp, 'N' )                                                     //X3_TIPO
aAdd( aTmp, 14 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Vlr.THC' )                                               //X3_TITULO
aAdd( aTmp, 'Vlr.THC' )                                               //X3_TITSPA
aAdd( aTmp, 'Vlr.THC' )                                               //X3_TITENG
aAdd( aTmp, 'Valor do THC' )                                          //X3_DESCRIC
aAdd( aTmp, 'Valor do THC' )                                          //X3_DESCSPA
aAdd( aTmp, 'Valor do THC' )                                          //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

//-----------------------------------

If FieldPos("D1_ZVALFRE") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZVALFRE' )                                            //X3_CAMPO
aAdd( aTmp, 'N' )                                                     //X3_TIPO
aAdd( aTmp, 15 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Frete Narwal' )                                          //X3_TITULO
aAdd( aTmp, 'Frete Narwal' )                                          //X3_TITSPA
aAdd( aTmp, 'Frete Narwal' )                                          //X3_TITENG
aAdd( aTmp, 'Frete Narwal' )                                 //X3_DESCRIC
aAdd( aTmp, 'Frete Narwal' )                                 //X3_DESCSPA
aAdd( aTmp, 'Frete Narwal' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

//--

If FieldPos("D1_ZVALSEG") == 0
	cOrdem := RetornaOrdem( "SD1", aOrdem )
Else
	cOrdem := GetOrdem( "SD1" )
Endif

aTmp := {}
aAdd( aTmp, 'SD1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'D1_ZVALSEG' )                                            //X3_CAMPO
aAdd( aTmp, 'N' )                                                     //X3_TIPO
aAdd( aTmp, 15 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Seguro Narwa' )                                          //X3_TITULO
aAdd( aTmp, 'Seguro Narwa' )                                          //X3_TITSPA
aAdd( aTmp, 'Seguro Narwa' )                                          //X3_TITENG
aAdd( aTmp, 'Seguro Narwal' )                                 //X3_DESCRIC
aAdd( aTmp, 'Seguro Narwal' )                                 //X3_DESCSPA
aAdd( aTmp, 'Seguro Narwal' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

//--
If FieldPos("F1_ZCODOP") == 0
	cOrdem := RetornaOrdem( "SF1", aOrdem )
Else
	cOrdem := GetOrdem( "SF1" )
Endif

aTmp := {}
aAdd( aTmp, 'SF1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'F1_ZCODOP' )                                             //X3_CAMPO
aAdd( aTmp, 'C' )                                                     //X3_TIPO
aAdd( aTmp, 9 )                                                      //X3_TAMANHO
aAdd( aTmp, 0 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Código Processo' )                                       //X3_TITULO
aAdd( aTmp, 'Código Processo' )                                       //X3_TITSPA
aAdd( aTmp, 'Código Processo' )                                       //X3_TITENG
aAdd( aTmp, 'Código Processo' )                                       //X3_DESCRIC
aAdd( aTmp, 'Código Processo' )                                       //X3_DESCSPA
aAdd( aTmp, 'Código Processo' )                                       //X3_DESCENG
aAdd( aTmp, '' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("F1_ZGUID") == 0
	cOrdem := RetornaOrdem( "SF1", aOrdem )
Else
	cOrdem := GetOrdem( "SF1" )
Endif

aTmp := {}
aAdd( aTmp, 'SF1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'F1_ZGID' )                                             //X3_CAMPO
aAdd( aTmp, 'C' )                                                     //X3_TIPO
aAdd( aTmp, 40 )                                                      //X3_TAMANHO
aAdd( aTmp, 0 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Chave Unica NWL' )                                       //X3_TITULO
aAdd( aTmp, 'Chave Unica NWL' )                                       //X3_TITSPA
aAdd( aTmp, 'Chave Unica NWL' )                                       //X3_TITENG
aAdd( aTmp, 'Chave Unica NWL' )                                       //X3_DESCRIC
aAdd( aTmp, 'Chave Unica NWL' )                                       //X3_DESCSPA
aAdd( aTmp, 'Chave Unica NWL' )                                       //X3_DESCENG
aAdd( aTmp, '' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("F1_ZVALFRE") == 0
	cOrdem := RetornaOrdem( "SF1", aOrdem )
Else
	cOrdem := GetOrdem( "SF1" )
Endif

aTmp := {}
aAdd( aTmp, 'SF1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'F1_ZVALFRE' )                                            //X3_CAMPO
aAdd( aTmp, 'N' )                                                     //X3_TIPO
aAdd( aTmp, 15 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Frete Narwal' )                                          //X3_TITULO
aAdd( aTmp, 'Frete Narwal' )                                          //X3_TITSPA
aAdd( aTmp, 'Frete Narwal' )                                          //X3_TITENG
aAdd( aTmp, 'Frete Narwal' )                                 //X3_DESCRIC
aAdd( aTmp, 'Frete Narwal' )                                 //X3_DESCSPA
aAdd( aTmp, 'Frete Narwal' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

If FieldPos("F1_ZVALACR") == 0
	cOrdem := RetornaOrdem( "SF1", aOrdem )
Else
	cOrdem := GetOrdem( "SF1" )
Endif

aTmp := {}
aAdd( aTmp, 'SF1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'F1_ZVALACR' )                                            //X3_CAMPO
aAdd( aTmp, 'N' )                                                     //X3_TIPO
aAdd( aTmp, 15 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Vlr.Acrescimos' )                                          //X3_TITULO
aAdd( aTmp, 'Vlr.Acrescimos' )                                          //X3_TITSPA
aAdd( aTmp, 'Vlr.Acrescimos' )                                          //X3_TITENG
aAdd( aTmp, 'Vlr.Acrescimos' )                                 //X3_DESCRIC
aAdd( aTmp, 'Vlr.Acrescimos' )                                 //X3_DESCSPA
aAdd( aTmp, 'Vlr.Acrescimos' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )
//--

If FieldPos("F1_ZVALSEG") == 0
	cOrdem := RetornaOrdem( "SF1", aOrdem )
Else
	cOrdem := GetOrdem( "SF1" )
Endif

aTmp := {}
aAdd( aTmp, 'SF1' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'F1_ZVALSEG' )                                            //X3_CAMPO
aAdd( aTmp, 'N' )                                                     //X3_TIPO
aAdd( aTmp, 15 )                                                      //X3_TAMANHO
aAdd( aTmp, 2 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Seguro Narwa' )                                          //X3_TITULO
aAdd( aTmp, 'Seguro Narwa' )                                          //X3_TITSPA
aAdd( aTmp, 'Seguro Narwa' )                                          //X3_TITENG
aAdd( aTmp, 'Seguro Narwal' )                                 //X3_DESCRIC
aAdd( aTmp, 'Seguro Narwal' )                                 //X3_DESCSPA
aAdd( aTmp, 'Seguro Narwal' )                                 //X3_DESCENG
aAdd( aTmp, '@E 99,999,999,999.99' )                                  //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

//--

//-----------------------------------


If FieldPos("E2_ZKEYF1") == 0
	cOrdem := RetornaOrdem( "SE2", aOrdem )
Else
	cOrdem := GetOrdem( "SE2" )
Endif

aTmp := {}
aAdd( aTmp, 'SE2' )                                                   //X3_ARQUIVO
aAdd( aTmp, cOrdem )                                                  //X3_ORDEM
aAdd( aTmp, 'E2_ZKEYF1' )                                             //X3_CAMPO
aAdd( aTmp, 'C' )                                                     //X3_TIPO
aAdd( aTmp, 128 )                                                     //X3_TAMANHO
aAdd( aTmp, 0 )                                                       //X3_DECIMAL
aAdd( aTmp, 'Chave SF1' )                                             //X3_TITULO
aAdd( aTmp, 'Chave SF1' )                                             //X3_TITSPA
aAdd( aTmp, 'Chave SF1' )                                             //X3_TITENG
aAdd( aTmp, 'Chave SF1' )                                             //X3_DESCRIC
aAdd( aTmp, 'Chave SF1' )                                             //X3_DESCSPA
aAdd( aTmp, 'Chave SF1' )                                             //X3_DESCENG
aAdd( aTmp, '' )                                                      //X3_PICTURE
aAdd( aTmp, '' )                                                      //X3_VALID
aAdd( aTmp, Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128) )//X3_USADO
aAdd( aTmp, '' )                                                      //X3_RELACAO
aAdd( aTmp, '' )                                                      //X3_F3
aAdd( aTmp, 0 )                                                       //X3_NIVEL
aAdd( aTmp, Chr(254)+Chr(192) )                                       //X3_RESERV
aAdd( aTmp, '' )                                                      //X3_CHECK
aAdd( aTmp, '' )                                                      //X3_TRIGGER
aAdd( aTmp, 'U' )                                                     //X3_PROPRI
aAdd( aTmp, 'N' )                                                     //X3_BROWSE
aAdd( aTmp, 'A' )                                                     //X3_VISUAL
aAdd( aTmp, 'R' )                                                     //X3_CONTEXT
aAdd( aTmp, Chr(0) )                                                  //X3_OBRIGAT
aAdd( aTmp, '' )                                                      //X3_VLDUSER
aAdd( aTmp, '' )                                                      //X3_CBOX
aAdd( aTmp, '' )                                                      //X3_CBOXSPA
aAdd( aTmp, '' )                                                      //X3_CBOXENG
aAdd( aTmp, '' )                                                      //X3_PICTVAR
aAdd( aTmp, '' )                                                      //X3_WHEN
aAdd( aTmp, '' )                                                      //X3_INIBRW
aAdd( aTmp, '' )                                                      //X3_GRPSXG
aAdd( aTmp, '' )                                                      //X3_FOLDER
aAdd( aTmp, '' )                                                      //X3_PYME
aAdd( aTmp, '' )                                                      //X3_CONDSQL
aAdd( aTmp, '' )                                                      //X3_CHKSQL
aAdd( aTmp, '' )                                                      //X3_IDXSRV
aAdd( aTmp, 'N' )                                                     //X3_ORTOGRA
aAdd( aTmp, 'N' )                                                     //X3_IDXFLD
aAdd( aTmp, '' )                                                      //X3_TELA
aAdd( aTmp, '' )                                                      //X3_AGRUP
aAdd( aTmp, '' )                                                      //X3_POSLGT
aAdd( aTmp, '' )                                                      //X3_MODAL
aAdd( aSX3, aTmp )

//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF + CRLF
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == nPosOrd  // Ordem
				SX3->( FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu ) )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , " ", "" ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM"

				cMsg := "O campo " + aSX3[nI][nPosCpo] + " está com o " + SX3->( FieldName( nJ ) ) + ;
				" com o conteúdo" + CRLF + ;
				"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
				"que será substituido pelo NOVO conteúdo" + CRLF + ;
				"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
				"Deseja substituir ? "

				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SX3" )
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
					cTexto += "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()
				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return( Nil )

/*/{Protheus.doc} UPDSIX
Atualiza SIX

@since		28/04/2016

@Param		cTexto, String, Texto

@Example		UPDSIX()
/*/
Static Function UPDSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local aTmp	  := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SIX" + CRLF + CRLF

aAdd( aEstrut, "INDICE" )
aAdd( aEstrut, "ORDEM" )
aAdd( aEstrut, "CHAVE" )
aAdd( aEstrut, "DESCRICAO" )
aAdd( aEstrut, "DESCSPA" )
aAdd( aEstrut, "DESCENG" )
aAdd( aEstrut, "PROPRI" )
aAdd( aEstrut, "F3" )
aAdd( aEstrut, "NICKNAME" )
aAdd( aEstrut, "SHOWPESQ" )

aTmp := {}
aAdd( aTmp, 'SE2' )                                                   //INDICE
aAdd( aTmp, 'J' )                                                     //ORDEM
aAdd( aTmp, 'E2_FILIAL+E2_ZKEYF1' )                                   //CHAVE
aAdd( aTmp, 'Chave SF1' )                                             //DESCRICAO
aAdd( aTmp, 'Chave SF1' )                                             //DESCSPA
aAdd( aTmp, 'Chave SF1' )                                             //DESCENG
aAdd( aTmp, 'U' )                                                     //PROPRI
aAdd( aTmp, '' )                                                      //F3
aAdd( aTmp, 'KEYF1' )                                                 //NICKNAME
aAdd( aTmp, 'N' )                                                     //SHOWPESQ
aAdd( aSIX, aTmp )


aTmp := {}
aAdd( aTmp, 'SE2' )                                                   //INDICE
aAdd( aTmp, 'K' )                                                     //ORDEM
aAdd( aTmp, 'E2_FILIAL+E2_ZCODOP' )                                   //CHAVE
aAdd( aTmp, 'Nr.Proc.Importacao' )                                    //DESCRICAO
aAdd( aTmp, 'Nr.Proc.Importacao' )                                    //DESCSPA
aAdd( aTmp, 'Nr.Proc.Importacao' )                                    //DESCENG
aAdd( aTmp, 'U' )                                                     //PROPRI
aAdd( aTmp, '' )                                                      //F3
aAdd( aTmp, '' )            	                                      //NICKNAME
aAdd( aTmp, 'S' )                                                     //SHOWPESQ
aAdd( aSIX, aTmp )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += "Indice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	oProcess:IncRegua2( "Atualizando índices..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return( Nil )

/*/{Protheus.doc} UPDHELP
Atualiza UPDHELP

@since		28/04/2016

@Param		cTexto, String, Texto

@Example		UPDHELP()
/*/
Static Function UPDHELP( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao  -  Helps de Campos"

oProcess:IncRegua2( "Atualizando Helps de Campos ..." ) 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpPor, 'Valor do anti-dumping vindo da' ) 
aAdd( aHlpPor, 'Narwal' ) 
aAdd( aHlpPor, 'sistemas.' ) 
PutHelp( "PD1_ZVALANT" , aHlpPor, aHlpEng, aHlpSpa, .T. ) 
cTexto  += CRLF + " Atualizado o Help do campo D1_ZVALANT " 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpPor, 'Valor do siscomex oriundo da' ) 
aAdd( aHlpPor, 'Narwal' ) 
aAdd( aHlpPor, 'Sistemas.' ) 
PutHelp( "PD1_ZVALSIS" , aHlpPor, aHlpEng, aHlpSpa, .T. ) 
cTexto  += CRLF + " Atualizado o Help do campo D1_ZVALSIS " 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpPor, 'Valor do THC oriundo do portal' ) 
aAdd( aHlpPor, 'Narwal' ) 
aAdd( aHlpPor, 'Sistemas.' ) 
PutHelp( "PD1_ZVALACR " , aHlpPor, aHlpEng, aHlpSpa, .T. ) 
cTexto  += CRLF + " Atualizado o Help do campo D1_ZVALACR  " 

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
PutHelp( "PE2_ZKEYF1 " , aHlpPor, aHlpEng, aHlpSpa, .T. ) 
cTexto  += CRLF + " Atualizado o Help do campo E2_ZKEYF1  " 


cTexto  += CRLF + CRLF + " Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 )

Return( Nil )

/*/{Protheus.doc} GetOrdem 
Retorna a ordem do campo na SX3 
 
@author Natalia Sartori 
@since 04.07.2012 
@version 1.00  
 
@param		cCampo		Nome do campo a ser pesquisado 
 
@return		cOrdem		Ordem do campo (X3_ORDEM) 
/*/ 
Static Function GetOrdem( cCampo ) 
Local cOrdem 	:= "" 
Local aAreaSX3 	:= SX3->( GetArea() ) 
	 
SX3->( dbSetOrder(2) ) 
If SX3->( dbSeek(cCampo) ) 
	cOrdem := SX3->X3_ORDEM		 
EndIf 
 
RestArea( aAreaSX3 ) 
Return( cOrdem ) 

/*/{Protheus.doc} GetOrdem 
Retorna a ordem do campo na SX3 
 
@author Natalia Sartori 
@since 04.07.2012 
@version 1.00  
 
@param		cCampo		Nome do campo a ser pesquisado 
 
@return		cOrdem		Ordem do campo (X3_ORDEM) 
/*/ 
Static Function RetornaOrdem( cTabela, aOrdem ) 
Local cOrdem		:= "" 
Local cProxOrdem	:= "" 
 
Local nX		:= aScan( aOrdem,{ |x| x[1] == cTabela } ) 
 
Local aAreaSX3	:= SX3->( GetArea() ) 
 
If nX > 0 
 
	cProxOrdem		:= Soma1( aOrdem[nX,02] ) 
	aOrdem[nX,02]	:= cProxOrdem  
	 
Else 
 
	SX3->( dbSetOrder(1) ) 
	If SX3->( dbSeek( cTabela ) ) 
		 
		Do While SX3->X3_ARQUIVO == cTabela ; 
			.AND. SX3->( !EOF() ) 
			 
			cOrdem := SX3->X3_ORDEM 
			 
			SX3->( dbSkip() ) 
		EndDo 
		 
	Else 
	 
		cOrdem := "00" 
		 
	EndIf 
 
	cProxOrdem := Soma1( cOrdem ) 
	aAdd( aOrdem, { cTabela, cProxOrdem } ) 
	 
EndIf 
 
RestArea( aAreaSX3 ) 
Return( cProxOrdem ) 

/*/{Protheus.doc} EscEmpresa
Funcao Generica para escolha de Empresa, montado pelo SM0
Retorna vetor contendo as selecoes feitas
Se nao For marcada nenhuma o vetor volta vazio

@since		28/04/2016

@Example		EscEmpresa()
/*/
Static Function EscEmpresa()
Local   aSalvAmb := GetArea()
Local   aSalvSM0 := {}
Local   aRet     := {}
Local   aVetor   := {}
Local   oDlg     := NIL
Local   oChkMar  := NIL
Local   oLbx     := NIL
Local   oMascEmp := NIL
Local   oMascFil := NIL
Local   oButMarc := NIL
Local   oButDMar := NIL
Local   oButInv  := NIL
Local   oSay     := NIL
Local   oOk      := LoadBitmap( GetResources(), "LBOK" )
Local   oNo      := LoadBitmap( GetResources(), "LBNO" )
Local   lChk     := .F.
Local   lOk      := .F.
Local   lTeveMarc:= .F.
Local   cVar     := ""
Local   cNomEmp  := ""
Local   cMascEmp := "??"
Local   cMascFil := "??"

Local   aMarcadas  := {}


If !MyOpenSm0(.F.)
	Return( aRet )
EndIf

dbSelectArea( "SM0" )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

Do While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
 	EndIf

 	SM0->( dbSkip() )
EndDo

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title "" From 0, 0 To 270, 396 Pixel

oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos"   Message  Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando máscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando máscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Seleção"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Seleção" Enable Of oDlg
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return( aRet )

/*/{Protheus.doc} MarcaTodos
Funcao Auxiliar para marcar/desmarcar todos os itens do ListBox ativo

@since		28/04/2016

@Param		lMarca, Boolean, Marca
@Param		aVetor, Array, Vetor
@Param		oLbx, Objeto, Box

@Example		MarcaTodos()
/*/
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local nI			:= 0
Local nTamArray	:= 0

nTamArray := Len( aVetor )
For nI := 1 To nTamArray
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return( Nil )

/*/{Protheus.doc} InvSelecao
Funcao Auxiliar para inverter selecao do ListBox Ativo

@since		28/04/2016

@Param		aVetor, Array, Vetor
@Param		oLbx, Objeto, Box

@Example		InvSelecao()
/*/
Static Function InvSelecao( aVetor, oLbx )
Local nI 			:= 0
Local nTamArray	:= 0

nTamArray := Len( aVetor )
For nI := 1 To nTamArray
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return( Nil )

/*/{Protheus.doc} RetSelecao
Funcao Auxiliar que monta o retorno com as selecoes

@since		28/04/2016

@Param		aRet, Array, Retorno
@Param		aVetor, Array, Vetor

@Example		RetSelecao()
/*/
Static Function RetSelecao( aRet, aVetor )
Local nI			:= 0
Local nTamArray	:= 0

aRet := {}
nTamArray := Len( aVetor )
For nI := 1 To nTamArray
	If aVetor[nI][1]
 		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
 	EndIf
Next nI

Return( Nil )

/*/{Protheus.doc} MarcaMas
Funcao para marcar/desmarcar usando mascaras

@since		28/04/2016

@Param		oLbx, Objeto, Box
@Param		aVetor, Array, Vetor
@Param		cMascEmp, String, Mascara
@Param		lMarDes, Boolean, Marca

@Example		MarcaMas()
/*/
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1		:= SubStr( cMascEmp, 1, 1 )
Local cPos2		:= SubStr( cMascEmp, 2, 1 )
Local nPos		:= oLbx:nAt
Local nZ			:= 0
Local nTamArray	:= 0

nTamArray := Len( aVetor )
For nZ := 1 To nTamArray
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
 		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
 			aVetor[nZ][1] :=  lMarDes
 		EndIf
 	EndIf
Next nX

oLbx:nAt := nPos
oLbx:Refresh()

Return( Nil )

/*/{Protheus.doc} VerTodos
Funcao auxiliar para verificar se estao todos marcardos ou nao

@since		28/04/2016

@Param		aVetor, Array, Vetor
@Param		lChk, Boolean, Check
@Param		oChkMar, Objeto, Check

@Example		VerTodos()
/*/
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTrue		:= .T.
Local nTamArray	:= 0
Local nI			:= 0

nTamArray := Len( aVetor )
For nI := 1 To nTamArray
 	lTrue := IIf( !aVetor[nI][1], .F., lTrue )
Next nI

lChk := IIf( lTrue, .T., .F. )
oChkMar:Refresh()

Return( Nil )

/*/{Protheus.doc} MyOpenSM0
Funcao de processamento abertura do SM0 modo exclusivo

@since		28/04/2016

@Param		lShared, Boolean, Compartilhada

@Return		lOpen, Boolean, Abriu?

@Example		MyOpenSM0(lShared)
/*/
Static Function MyOpenSM0(lShared)
Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )

	If !Empty( Select( "SM0" ) )
 		lOpen := .T.
 		dbSetIndex( "SIGAMAT.IND" )
 		Exit
 	EndIf

 	Sleep( 500 )

Next nLoop

If !lOpen
 	MsgStop( "Não foi possível a abertura da tabela " + ;
 	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return( lOpen )
