#include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FABXSIX  ³ Autor ³ Joao Mattos           ³ Data ³15/08/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ±±
±±³Descricao ³ Irá ler arquivo SIX para verificar quais indices de usuario³±±
±±³          ³ e verificar fontes com este indice e gravar log.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Sintaxe   ³ FABXSIX()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ Uso      ³ Especifico                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
User Function FABXSIX() //U_FABXSIX() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aArea := GetArea()

Private aSays     := {}
Private aButtons  := {}
Private cCadastro := OemToAnsi('Ler SIX, verificar indices de usuarios, verificar fontes e gerar log.')
Private nOpca     := 0
Private cPerg     := Padr("FXSIX",Len(SX1->X1_GRUPO))
Private aPerg     :={}
Private cArq      := Space(150)
Private lArqOk    := .f.

/*
//..Perguntas -- Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel  GSC   F3    Def01 Def02 Def03 Def04 Def05  Valid
aAdd( aPerg , { "01", "Local do arquivo log?", "mv_ch1", "C", 99, 0 ,"MV_PAR01","G" ,"   ", ""   ,""     ," ","   ","   ", "" } )
aAdd( aPerg , { "02", "Nome do arquivo log?" , "mv_ch2", "C", 15, 0 ,"MV_PAR02","G" ,"   ", " "  ,"   "  ," ","   ","   ", "" } )

DbSelectArea("SX1")
DbSetOrder(1)
For nn := 1 to Len( aPerg )

	If !DbSeek(cPerg + aPerg[nn,1] )

		RecLock("SX1",.T.)
		Replace ;
		X1_GRUPO   With cPerg       , X1_ORDEM   With aPerg[nn,01],;
		X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
		X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
		X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
		X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
		X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
		X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
		X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15]
		MsUnlock()
	EndIf
Next nn
*/

AADD(aSays,OemToAnsi('Este programa tem o objetivo de ler o arquivo de indices (SIX), ') )
AADD(aSays,OemToAnsi('verificar quais são do usuário, comparar com fontes especificos e ') )
AADD(aSays,OemToAnsi('gerar um log.') )
AADD(aSays,OemToAnsi('') )
AADD(aSays,OemToAnsi('Clique no botão "Abrir" para selecionar o Projeto.') )

AADD(aButtons, { 14,.T.,{|| Arquivo() } } )
//AADD(aButtons, {  5,.T.,{|| Pergunte(cPerg,.T. ) } } )
AADD(aButtons, {  1,.T.,{|o| nOpca := 1,IF(gpconfOK(),FechaBatch(),nOpca:=0) }} )
AADD(aButtons, {  2,.T.,{|o| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1 .And. lArqOk == .t. .and. !Empty(cArq)

	Processa  ({|| OkLeSIX() }, 'Lendo arquivo de Indices (SIX)...')
Else

	MsgAlert("Selecione o Projeto.","Atenção!")
Endif

RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Arquivo       ³ Autor ³ Joao Mattos       ³ Data ³15/08/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ±±
±±³Descricao ³ Informacao do local e nome do projeto                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Sintaxe   ³ Arquivo()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ Uso      ³ FABXSIX                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function Arquivo()

Local cTitulo := "Informação do local e nome do Projeto"                                  

Define MsDialog oDlg1 Title cTitulo From 0,0 To 280,550 Pixel Of oMainWnd                         
@ 030, 010 Say 'Arquivo Texto:'	 Size 032, 8    								  	 Of oDlg1 Pixel
@ 030, 050 MsGet cArq    	 	 Size 150, 8 F3 "DIR"            					 Of oDlg1 Pixel

Define sButton oBut From 110,040 Type 01 Enable Of oDlg1 Pixel Action ( lArqOk := .T. , oDlg1:End() )
Define sButton oBut From 110,125 Type 02 Enable Of oDlg1 Pixel Action ( lArqOk := .F. , oDlg1:End() )
Activate MsDialog oDlg1 Centered

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³OkLeSIX       ³ Autor ³ Joao Mattos       ³ Data ³15/08/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ±±
±±³Descricao ³ Le arquivo de indices (SIX)                                ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Sintaxe   ³ OkLeSIX()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ Uso      ³ FABXSIX                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³                          ULTIMAS ALTERACOES                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function OkLeSIX()

Local aArea      := GetArea()
Local aAreaSIX   := SIX->( GetArea() )
Local aAreaSM0   := SM0->( GetArea() )
Local __cEmpAnt  := cEmpAnt // Empresa Atual

//Local bCondicao  := { || PROPRI == "U" .and. Left(INDICE,2) <> "SZ" .and. Left(INDICE,1) <> "Z" }   
Local bCondicao  := { || PROPRI == "U"  }   

Local aIndices   := {}
Local cPasta     := ""
Local cArqLog    := ""
Local cEmpresa   := ""
Local aProgramas := {}
Local nAt        := 0
Local nX         := 0
Local nY         := 0
Local aLog       := {}
Local cLog       := ""
Local nLinha     := 0
Local cLinha     := ""
Local nScan      := 0
Local cString    := ""
Local cString2   := ""

Pergunte(cPerg, .f. )
cPasta := AllTrim(MV_PAR01)
If Right(cPasta,1) <> '\'
	cPasta += '\'
EndIf
cArqLog := cPasta + AllTrim(MV_PAR02)

DbSelectArea("SM0") // Empresas
DbSetOrder(1) // M0_CODIGO + M0_CODFIL -- Codigo da Empresa + Filial
DbGoTop()
ProcRegua(RecCount())
While !Eof()

	IncProc("Vericando Indices por Empresa...")

	If cEmpresa <> SM0->M0_CODIGO

		cEmpAnt := SM0->M0_CODIGO // Empresa
	
		DbSelectArea("SIX")
		DbSetOrder(1) // INDICE + ORDEM
		//dbSetFilter(bCondicao, "PROPRI == 'U' .and. Left(INDICE,2) <> 'SZ' .and. Left(INDICE,1) <> 'Z'" )  
		dbSetFilter(bCondicao, "PROPRI == 'U'" )  		
		DbGotop()
		While !Eof()
		         
		    If  Left(SIX->INDICE,2) <> 'SZ' .and. Left(SIX->INDICE,1) <> 'Z'                                                                   
			
				If ( nScan := aScan( aIndices, { |x| x[2] == SIX->INDICE }) ) == 0  
				
					aAdd ( aIndices, {  cEmpAnt,;		// Empresa
										SIX->INDICE,; 	// ALIAS
										SIX->ORDEM,;	// ORDEM
										SIX->CHAVE,;	// CHAVE
										SIX->DESCRICAO;	// DESCRICAO
										})
				EndIf
			EndIf		
			DbSelectArea("SIX")
			DbSkip()
		EndDo            
	
		cEmpAnt := __cEmpAnt // Empresa
		
		cEmpresa := SM0->M0_CODIGO
	EndIf

	DbSelectArea("SM0")
	DbSkip()
EndDo

// Le o projeto
ProcRegua(0)
If FT_FUse( cArq ) <> -1 //Verifica se o Projeto esta Disponivel para uso

	// posiciona no Inicio do Arquivo
	FT_FGOTOP()
	
	While !FT_FEOF()
		
		IncProc("Lendo Projeto...")

		cLinha := AllTrim( FT_FREADLN() )
		
		If At ("file",Lower(cLinha)) > 0

			If (nAt := At ("\",Lower(cLinha))) > 0
			
				aAdd ( aProgramas, Substr(AllTrim(Lower(cLinha)),nAt) )
			EndIf
		EndIf

		// Proxima linha
		FT_FSKIP()
	EndDo
	
	// libera o arquivo
	FT_FUSE()
Else

	MsgAlert("Nao foi possivel abrir o projeto informado no parâmetro! " + cArq)
EndIf

If Len(aProgramas) == 0

	MsgAlert("Não foi encontrado nenhum programa neste Projeto.","Atenção!")
Else

	If Len(aIndices) == 0

		MsgAlert("Não foi encontrado nenhum indice de usuário.","Atenção!")

	Else

		ProcRegua(Len(aProgramas))
		For nY := 1 to Len(aProgramas)
		
			IncProc("Pesquisando Programas...")

			For nX := 1 to Len(aIndices)

				cString  := 'dbselectarea("' + Lower(aIndices[nX][2]) + '")'
				cString2 := Lower(aIndices[nX][2]) + "->(dbsetorder"      
				cString3 := "fivewin.ch"      
			
				// Le o programa
				If FT_FUse( Left(cArq,2) + aProgramas[nY] ) <> -1 //Verifica se o Programa esta Disponivel para uso
				
					// posiciona no Inicio do programa
					FT_FGOTOP()
					
					nLinha := 0
					
					While !FT_FEOF()
						
						nLinha ++ 
						
						cLinha := AllTrim( FT_FREADLN() )
						cLinha := Strtran( cLinha, "'", '"' )
						cLinha := Strtran( cLinha, " ", "" )
						cLinha := Strtran( cLinha, Chr(9), "" )
						
						If At ( cString, Lower(cLinha)) > 0
				
							cLog := "Programa: " + aProgramas[nY] + " - Linha: " + Strzero(nLinha,5) + " - " + cLinha 
							aAdd ( aLog, {  aIndices[nX][1],; // Empresa
											aIndices[nX][2],; // Alias do Indice
											aIndices[nX][3],; // Ordem do Indice
											aIndices[nX][4],; // Chave do Indice
											aIndices[nX][5],; // Descricao do Indice
											cLog; // log
											  } ) 
						EndIf
				
						If At ( cString2, Lower(cLinha)) > 0
				
							cLog := "Programa: " + aProgramas[nY] + " - Linha: " + Strzero(nLinha,5) + " - " + cLinha 
							aAdd ( aLog, {  aIndices[nX][1],; // Empresa
											aIndices[nX][2],; // Alias do Indice
											aIndices[nX][3],; // Ordem do Indice
											aIndices[nX][4],; // Chave do Indice
											aIndices[nX][5],; // Descricao do Indice
											cLog; // log
											  } ) 
						EndIf
						
						
						//verifica se tem fivewin.ch
						If At ( cString3, Lower(cLinha)) > 0
				
							cLog := "Programa: " + aProgramas[nY] + " - Linha: " + Strzero(nLinha,5) + " - " + cLinha 
							aAdd ( aLog, {  aIndices[nX][1],; // Empresa
											aIndices[nX][2],; // Alias do Indice
											aIndices[nX][3],; // Ordem do Indice
											aIndices[nX][4],; // Chave do Indice
											aIndices[nX][5],; // Descricao do Indice
											cLog; // log
											  } ) 
						EndIf
						
						
						
						
						// Proxima linha
						FT_FSKIP()
					EndDo
					
					// libera o arquivo
					FT_FUSE()
				Else

					cLog := "Nao foi possivel abrir o programa " + aProgramas[nY] + "."
					//MsgAlert( cLog )
					aAdd ( aLog, {  aIndices[nX][1],; // Empresa
									aIndices[nX][2],; // Alias do Indice
									aIndices[nX][3],; // Ordem do Indice
									aIndices[nX][4],; // Chave do Indice
									aIndices[nX][5],; // Descricao do Indice
									cLog; // log
									  } ) 
				EndIf
			Next nX
		Next nY
	EndIf
EndIf
   

If Len(aProgramas) > 0
							aAdd ( aLog, {  "",; // Empresa
									"",; // Alias do Indice
									"",; // Ordem do Indice
									"",; // Chave do Indice
									"",; // Descricao do Indice
									"Total de Fontes: "+ cValtochar( Len(aProgramas)); // log
									  } ) 
EndiF
If Len(aLog) == 0

	MsgAlert("Não encontrado nenhuma ocorrência.")
Else

	ImpLog ( aLog )
EndIf

RestArea( aAreaSM0 )
RestArea( aAreaSIX )
RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ImpLog    ³ Autor ³ Joao Mattos           ³ Data ³ 16-08-2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Descrição ³ Esta funcao tera objetivo de imprimir os logs.               ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ Parametro³ aExp01 - Array contendo logs                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ Retorno  ³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ Uso      ³ FABXSIX                  				                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpLog( aLog )

Local nX         := 0

Private cDesc1   := "Este relatorio tem objetivo de imprimir os logs de Indices de Usuario x Programas"
Private cDesc2   := ""
Private cDesc3   := ""
Private cPerg    := ""
Private Titulo   := "LOG de Indices Usuario x Programas"
Private Tamanho  := "M"
Private wnrel    := "FABXSIX"
Private NomeProg := "FABXSIX"
Private Limite   := 132
Private nLastKey := 0
Private cString  := Nil
Private cbTxt    := "registro(s) lido(s)"
Private cbCont   := 0
Private aOrd     := {}
Private Cabec1   := ""
Private Cabec2   := ""
Private iContLOG := 0 
Private m_pag    := 1
Private aReturn  := { "Zebrado",2,"Administração",2,2,1,"",1 }
Private nTipo    := 0

Cabec1   := "Emp Alias Ord Log"
//           0123456789012345678901234567890
//                     1         2

wnrel := SetPrint( cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,Tamanho,.F.,.F. )

If  nLastKey == 27

	Return Nil
Endif

SetDefault( aReturn, cString )

nTipo := IIf(aReturn[4] == 1, 15, 18)

If  nLastKey == 27

	Return Nil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressão do LOG                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Cabec( Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo )

For nX := 1 to Len(aLog)

	If Prow() > 55

		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	Endif

	@ Prow()+1,000 PSAY aLog[nX][1]
	@ Prow()  ,004 PSAY aLog[nX][2]
	@ Prow()  ,010 PSAY aLog[nX][3]
	@ Prow()  ,014 PSAY aLog[nX][6]
Next nX

Set Device to Screen

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1

   dbCommitAll()
   Set Printer to
   OurSpool(wnrel)
Endif

Return Nil
