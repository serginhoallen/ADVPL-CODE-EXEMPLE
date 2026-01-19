#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*
##################################################################################
##Programa    # BNGPEA53        |Autor  | Adilson Silva      |Data | 14/08/2022 ##
##################################################################################
##Desc.       # Cadastro do Calendario por Período de Cálculo dos Benefícios    ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA53()

Private cCadastro := "Tabela de Escalas"
Private cDelFunc  := ".T."

Private aRotina := { { "Pesquisar"    , "AxPesqui"       ,0 , 1 } ,;
                     { "Manutencao"   , "U_MNTGPA53"     ,0 , 4 }  }

dbSelectArea( "ZV3" )
dbSetOrder( 1 )

mBrowse( 6,1,22,75,"ZV3" )

Return

/*
##################################################################################
##Programa    # BNGPEA53        |Autor  | Adilson Silva      |Data | 14/08/2022 ##
##################################################################################
##Desc.       # Monta Calendario de Escalas dos Benefícios                      ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function MNTGPA53()

Local aOldZv6 := ZV6->( GETAREA() ) 
Local aIndex   := {}
Local cFiltra  := ""

Private aRotina := {{ "Pesquisar"  , "PesqBrw"        , 0 , 1 }  ,;
                    { "Visualizar" , "U_f53BNGPEA(2)" , 0 , 2 }  ,;
                    { "Incluir"    , "U_f53BNGPEA(3)" , 0 , 3 }  ,;
                    { "Alterar"    , "U_f53BNGPEA(4)" , 0 , 4 }  ,;
                    { "Excluir"    , "U_f53BNGPEA(5)" , 0 , 5 }   }

Private bFiltraBrw := { || NIL }
Private cCadastro  := OemToAnsi( "Períodos de Cálculo dos Benefícios (" + Alltrim(ZV3->ZV3_DESC) + ")" )
Private nTpBen     := 1
Private cCompDe    := ""
Private cCompAte   := ""
Private cPeriod    := ""
Private lGeraPer   := GETMV("NG_CAL2PER",,"S") == "S"

If lGeraPer
   aRotina := {{ "Pesquisar"  , "PesqBrw"        , 0 , 1 }  ,;
               { "Visualizar" , "U_f53BNGPEA(2)" , 0 , 2 }   }
EndIf

// Inicializa o filtro utilizando a funcao FilBrowse                      ³
cFiltra := "ZV6->ZV6_FILIAL == ZV3->ZV3_FILIAL .And. ZV6->ZV6_CODIGO == ZV3->ZV3_CODIGO"
//If !Empty( cCompDe ) .And. !Empty( cCompAte )
//   cFiltra += " .And. ZV6->(ZV6_PERIOD) >= cCompDe .And. ZV6->(ZV6_PERIOD) <= cCompAte"
//EndIf
bFiltraBrw 	:= { || FilBrowse( "ZV6" , @aIndex , @cFiltra ) }
Eval( bFiltraBrw )

mBrowse( 6 , 1 , 22 , 75 , "ZV6" , , , , , , )
	
// Deleta o filtro utilizando a funcao FilBrowse                     	 ³
EndFilBrw( "ZV6" , aIndex )
	
RestArea( aOldZv6 ) 

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function f53BNGPEA( nOpc )

Local cKey			:= ''
Local aFields		:= {}
Local aColsRec		:= {}
Local aAltera		:= {}
Local aNaoAltera	:= {}
Local aNotFields	:= {}
Local aVirtChoice	:= {}
Local aVirtGd		:= {}
Local aVisualChoice := {}
Local aVisualGD		:= {} 
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local bSet15		:= { || NIL }
Local bSet24		:= { || NIL }
Local nOpcAlt		:= 0.00
Local nUsado		:= 0.00
Local nX			:= 0.00
Local nXs			:= 0.00
Local nPosDiaMes	:= 0.00
Local nPosDesDia	:= ""
Local dData			:= ctod("//")

Private oDlg		:= NIL
Private oEnchoice	:= NIL
Private oGetDados	:= NIL

Private aEnchoice	:= {}
Private aColsEnCho  := {}
Private aHeader		:= {}
Private aCols		:= {}
Private aSvCols		:= {}
Private aSvEnchoice	:= {}
Private c_Filial   := ""

Private cAlias      := "ZV6"
Private nReg        := If(ZV6->(RecCount()) >= 1, ZV6->(Recno()), 0)
Private aQuerySel   := Array(1)
Private bSkip

// Determina a Filial das Tabelas ZV6 e ZV5
c_Filial := Space(FWSizeFilial())
If U_fX2Access( "ZV6" ) == "EEE"
   c_Filial := cFilAnt
ElseIf U_fX2Access( "ZV6" ) == "CEE"
   c_Filial := PadR(Left(cFilAnt,4),6)
ElseIf U_fX2Access( "ZV6" ) == "CCE"
   c_Filial := PadR(Left(cFilAnt,2),6)
EndIf

If !Empty( c_Filial ) .And. c_Filial <> ZV3->ZV3_FILIAL 
   Aviso("ATENCAO","Filial inválida para este cadastramento. Posicione a filial correta no cadastro das escalas!",{"Sair"})
   Return
EndIf

Begin Sequence

   // Quando For Inclusao Posiciona o ZV6 No Final do Arquivo
   If nOpc == 3
      fPosIncl( @nReg ) 
   EndIf 

   //Monta os Dados para a Enchoice
   aColsEnCho  := ZV6->(GdMontaCols(@aEnChoice,@nXs,@aVirtChoice,@aVisualChoice,NIL,{ "ZV6_FILIAL" })) 
   aSvEnchoice := aClone( aColsEnCho )

   //Cria as Variaveis de Memoria e Carrega os Dados Conforme o arquivo
   For nX := 1 To nXs
       Aadd(aFields, aEnchoice[nX,02])
       Private &( "M->"+aEnchoice[nX,02] ) := aColsEnCho[01,nX]
   Next
   
   If nOpc == 3 //Inclusao
      M->ZV6_CODIGO := ZV3->ZV3_CODIGO
   EndIf
   M->ZV6_DESC := ZV3->ZV3_DESC
   
   //Define os Campos Editaveis na Enchoice Apenas na Inclusao( 3 ) ou Alteracao(4)
   If nOpc == 3 .Or. nOpc == 4
      //Define campos como nao editaveis na alteracao
      Aadd(aVisualChoice,"ZV6_CODIGO" )
      Aadd(aVisualChoice,"ZV6_DESC"   )
      If nOpc == 4 
         Aadd(aVisualChoice,"ZV6_PERIOD" )
      EndIf	
      nXs := Len( aVisualChoice )
      For nX := 1 To nXs
          Aadd(aNaoAltera, aVisualChoice[nX])
      Next nX
      nXs := Len( aFields ) 
      For nX := 1 To nXs
          If Ascan(aNaoAltera, { |x| x==aFields[nX] }) == 0
             Aadd(aAltera, aFields[nX])
          EndIf
      Next nX
   EndIf

   //Monta os Dados para a GetDados
   Aadd( aNotFields, "ZV5_FILIAL" )
   Aadd( aNotFields, "ZV5_CODIGO" )
   Aadd( aNotFields, "ZV5_PERIOD" )
   
   cKey  := c_Filial + M->ZV6_CODIGO + M->ZV6_PERIOD
   bSkip := { || .F. }
   If TCGetDB() == "ORACLE"
      aQuerySel[1] := "ZV5_FILIAL||ZV5_CODIGO||ZV5_PERIOD = '" + cKey + "' AND ZV5_DATA BETWEEN '" + Dtos(M->ZV6_DTINI) + "' AND '" + Dtos(M->ZV6_DTFIM) + "' AND D_E_L_E_T_ <> '*'"
   Else
      aQuerySel[1] := "ZV5_FILIAL+ZV5_CODIGO+ZV5_PERIOD = '" + cKey + "' AND ZV5_DATA BETWEEN '" + Dtos(M->ZV6_DTINI) + "' AND '" + Dtos(M->ZV6_DTFIM) + "' AND D_E_L_E_T_ <> '*'"
   EndIf
   
   aCols  := GdMontaCols( @aHeader,	; 
                           @nUsado, 	;
                           @aVirtGd, 	;
                           @aVisualGd, 	;
                           "ZV5",      	;
                           aNotFields, 	;
                           @aColsRec, 	;
                           "ZV5", 		;
                           cKey, 		;
                           Nil,			;
                           bSkip,		;
                           Nil,			;
                           Nil,			;
                           Nil,			;
                           Nil,			;
                           Nil,			;
                           Nil,			;
                           aQuerySel	)

   aVisualGd := {"ZV5_DATA","ZV5_DESC","ZV5_TPDIA","ZV5_VT","ZV5_VC","ZV5_VR","ZV5_VA"}
   aEval(aHeader,{|x| x[14] := "V"})

   If nOpc # 3	// Se nao for inclusao 
      nPosDiaMes := GdFieldPos( "ZV5_DATA" ,aHeader ) 
      nPosDesDia := GdFieldPos( "ZV5_DESC" ,aHeader ) 
      For nX := 1 To Len( aCols )
          //Carrega a Descricao Do Dia do Mes
          dData := aCols[nX,nPosDiaMes]
          If !Empty(dData)
             aCols[nX,nPosDesDia] := GPEDiaSem( dData )
          EndIf
      Next nX
      aSvCols := aClone( aCols )
   EndIf
   
   // Monta as Dimensoes dos Objetos
   aAdvSize     := MsAdvSize() 
   aInfoAdvSize := { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 } 
   Aadd( aObjCoords , { 015 , 080 , .T. , .F. } )
   Aadd( aObjCoords , { 000 , 000 , .T. , .T. } )
   aObjSize     := MsObjSize( aInfoAdvSize , aObjCoords )
	
   //Monta o Dialogo Principal
   SetaPilha()
   DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 

   oEnchoice := MsmGet():New( "ZV6",			;
                               nReg,			;
                               nOpc,			;
                               NIL,				;
                               NIL,				;
                               NIL,				;
                               aFields,			;
                               aObjSize[1],		;
                               aAltera,			;
                               NIL,				;
                               NIL,				;
                               NIL,				;
                               oDlg,			;
                               NIL,				;
                               .F. 				;
                             )

   oGetDados := MsGetDados():New( aObjSize[2,1],	;
                                   aObjSize[2,2],	;
                                   aObjSize[2,3],	;
                                   aObjSize[2,4],	;
                                   nOpc,			;
                                   "U_fOkMNT53GPA",	;
                                   "",				;
                                   "",				;
                                   .F.,				;
                                   {},				;
                                   2,				;
                                   NIL,				;
                                   Len(aCols)		;
                                  ) 

   oGetDados:oBrowse:bGotFocus := { || If( Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ), MontaCalend( nOpc ), (oEnChoice:SetFocus(), oEnChoice:Refresh(), .F.)) }

   bSet15 := {||If( Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ) .And. EnchoTudOk( oEnchoice ) ,( nOpcAlt := 1.00 , oDlg:End() ) , ( nOpcAlt := 0.00 , .F. ) ) }
   bSet24 := {||oDlg:End() } 

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24,  )
   SetaPilha()                          
	
   If nOpcAlt == 1 .And. nOpc # 2
      MNTGPA53Grava( nOpc , nReg , aEnchoice , aVirtChoice , aHeader , aCols )
   EndIf

End Sequence
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
User Function fOkMNT53GPA( oBrowse ) 

Local lRet := .T.

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function MNTGPA53Grava(	nOpc		,;	//Opcao de Acordo com aRotina
							 	nReg		,;	//Numero do Registro do Arquivo Pai ( ZV6 )
							 	aEnchoice	,;	//Campos do Arquivo Pai ( ZV6 ) Mesma Estrutura do aHeader
							 	aVirtChoice ,;	//Campos Virtuais do Arquivo Pai ( ZV6 )
							 	aHeader		,;	//Campos do Arquivo Filho ( ZV5 )
							 	aCols		 ;	//Itens do Arquivo Filho ( ZV5 )
							  )
							  
Local cKey			:= ""
Local nChoice		:= 0
Local nChoices		:= 0
Local nHeaders		:= 0
Local nCols			:= 0
Local nDeleted		:= 0

DEFAULT nOpc		:= 0
DEFAULT nReg		:= 0
DEFAULT aEnchoice	:= {}
DEFAULT aVirtChoice	:= {}
DEFAULT aHeader		:= {}
DEFAULT aCols		:= {}

nChoices			:= Len( aEnchoice )
nHeaders			:= Len( aHeader )
nCols				:= Len( aCols )
nDeleted			:= Len( aHeader ) + 1 

If nOpc == 5		// Exclusao ( nOpc == 5 )
	Begin Transaction
		If nReg > 0
			ZV6->( dbGoto( nReg ) )
			cKey := ZV6->(ZV6_FILIAL + ZV6_CODIGO + ZV6_PERIOD)
			RecLock("ZV6",.F.)
			ZV6->( dbDelete() )
			ZV6->( MsUnLock() )
		EndIf
	End Transaction
ElseIf nOpc == 3 .Or. nOpc == 4		// Inclusao/Alteracao ( nOpc == 3 .or. nOpc == 4 )
	For nChoice := 1 To nChoices
		aColsEnCho[ 01 , nChoice ] := &( "M->"+aEnchoice[ nChoice , 02 ] )
	Next nChoice
    
	// Compara os arrays na alteracao caso não houve modificacao nao grava
	If nOpc == 4 .and. ( fCompArray( aCols , aSvCols ) )  .And. fCompArray( aColsEnCho , aSvEnchoice)
		Return
	EndIf 

	Begin Transaction
	
		If nReg > 0
			ZV6->( dbGoto( nReg ) )
			RecLock("ZV6",.F.)
		Else
			RecLock("ZV6",.T.)
			 ZV6->ZV6_FILIAL := c_Filial
		EndIf

		For nChoice := 1 To nChoices
			IF ( Ascan( aVirtChoice , { |cCpo| ( cCpo == aEnchoice[ nChoice , 02 ] ) } ) == 0.00 )
				ZV6->( &( aEnchoice[ nChoice , 02 ] ) ) := &( "M->"+aEnchoice[ nChoice , 02 ] )
			EndIf
		Next nChoice

		cKey := ZV6->(ZV6_FILIAL+ZV6_CODIGO+ZV6_PERIOD)
		ZV6->( MsUnLock() )

	End Transaction
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fPosIncl( nReg )

ZV6->( dbGoBottom() )
ZV6->( dbSkip() )
nReg := 0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fNewAcols(dDataIni, dDataFim, cCompet )

Local aNotFields	:= {}
Local cKey			:= ''
Local nUsado		:= 0.00
Local aVirtGd		:= {}
Local aVisualGD		:= {} 
Local aColsRec		:= {}
Local nPosDiaMes	:= 0.00
Local nPosDesDia	:= ""
Local dData			:= ctod("//")
Local aColsAux    := {}
Local nX

//Monta os Dados para a GetDados
Aadd( aNotFields, "ZV5_FILIAL" )
Aadd( aNotFields, "ZV5_CODIGO" )
Aadd( aNotFields, "ZV5_PERIOD" )

cKey  := c_Filial + M->ZV6_CODIGO + M->ZV6_PERIOD
bSkip := { || .F. }
If TCGetDB() == "ORACLE"
   aQuerySel[1] := "ZV5_FILIAL||ZV5_CODIGO||ZV5_PERIOD = '" + cKey + "' AND ZV5_DATA BETWEEN '" + Dtos(M->ZV6_DTINI) + "' AND '" + Dtos(M->ZV6_DTFIM) + "' AND D_E_L_E_T_ <> '*'"
Else
   aQuerySel[1] := "ZV5_FILIAL+ZV5_CODIGO+ZV5_PERIOD = '" + cKey + "' AND ZV5_DATA BETWEEN '" + Dtos(M->ZV6_DTINI) + "' AND '" + Dtos(M->ZV6_DTFIM) + "' AND D_E_L_E_T_ <> '*'"
EndIf

aColsAux := GdMontaCols( @aHeader,	; 
                        @nUsado, 	;
                        @aVirtGd, 	;
                        @aVisualGd, 	;
                        "ZV5",      	;
                        aNotFields, 	;
                        @aColsRec, 	;
                        "ZV5", 		;
                        cKey, 		;
                        Nil,			;
                        bSkip,		;
                        Nil,			;
                        Nil,			;
                        Nil,			;
                        Nil,			;
                        Nil,			;
                        Nil,			;
                        aQuerySel	)

aVisualGd := {"ZV5_DATA","ZV5_DESC","ZV5_TPDIA","ZV5_VT","ZV5_VC","ZV5_VR","ZV5_VA"}
aEval(aHeader,{|x| x[14] := "V"})

nPosDiaMes := GdFieldPos( "ZV5_DATA" ,aHeader ) 
nPosDesDia := GdFieldPos( "ZV5_DESC" ,aHeader ) 
For nX := 1 To Len( aColsAux )
      //Carrega a Descricao Do Dia do Mes
      dData := aColsAux[nX,nPosDiaMes]
      If !Empty(dData)
         aColsAux[nX,nPosDesDia] := GPEDiaSem( dData )
      EndIf
Next nX
aSvCols := aClone( aColsAux )
         
Return( aClone(aColsAux) ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function GPEDiaSem(dData)

Local aDias := {}

Aadd(aDias,OemToAnsi( "Domingo"       ))
Aadd(aDias,OemToAnsi( "Segunda-Feira" ))
Aadd(aDias,OemToAnsi( "Terça-Feira"   ))
Aadd(aDias,OemToAnsi( "Quarta-Feira"  ))
Aadd(aDias,OemToAnsi( "Quinta-Feira"  ))
Aadd(aDias,OemToAnsi( "Sexta-Feira"   ))
Aadd(aDias,OemToAnsi( "Sábado"        ))

Return( aDias[Dow(dData)] )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
User Function fx2CDias( cCampo , cConteudo )

Local nPosData	 :=  0
Local nPosTpDia :=  0
Local nPosVT	 :=  0
Local nPosVR	 :=  0
Local nDiasVT	 :=  0 
Local nDiasVC	 :=  0 
Local nDiasVR	 :=  0 
Local nDiasVA	 :=  0 

If ValType(oEnchoice) = "O" .and. ValType(oGetDados) = "O" 

   nPosData  := GdFieldPos( "ZV5_DATA"  , aHeader )	
   nPosTpDia := GdFieldPos( "ZV5_TPDIA" , aHeader )		// Tipo do Dia
   nPosVT    := GdFieldPos( "ZV5_VT"    , aHeader )		// Dia de Utilizacao de VT
   nPosVC    := GdFieldPos( "ZV5_VC"    , aHeader )		// Dias de Vale Combustivel
   nPosVR    := GdFieldPos( "ZV5_VR"    , aHeader )		// Dias de Vale Refeicao
   nPosVA    := GdFieldPos( "ZV5_VA"    , aHeader )		// Dias de Vale Alimentacao

   //Atualiza aCols com novos Valores p/ calcular
   //If cCampo == "ZV5_TPDIA"
   //   aCols[oGetDados:oBrowse:nAt,nPosTpDia] := cConteudo
   //   aCols[oGetDados:oBrowse:nAt,nPosVT] := If(cConteudo == "1","S","N") //-- Atualiza  o Valor do Vale Transporte 	
   //   aCols[oGetDados:oBrowse:nAt,nPosVC] := If(cConteudo == "1","S","N") //-- Atualiza  o Valor do Vale Combustivel
   //   aCols[oGetDados:oBrowse:nAt,nPosVR] := If(cConteudo == "1","S","N") //-- Atualiza  o Valor do Vale Refeicao
   //   aCols[oGetDados:oBrowse:nAt,nPosVA] := If(cConteudo == "1","S","N") //-- Atualiza  o Valor do Vale Alimentacao
   //ElseIf cCampo == "ZV5_VT"
   //   aCols[oGetDados:oBrowse:nAt,nPosVT] := cConteudo 
   //ElseIf cCampo == "ZV5_VC" 
   //   aCols[oGetDados:oBrowse:nAt,nPosVC] := cConteudo
   //ElseIf cCampo == "ZV5_VR"
   //   aCols[oGetDados:oBrowse:nAt,nPosVR] := cConteudo
   //ElseIf cCampo == "ZV5_VA" 
   //   aCols[oGetDados:oBrowse:nAt,nPosVA] := cConteudo
   //EndIf
   //oGetDados:oBrowse:Refresh(.T.)

   //Efetua a Somatoria
   Aeval(aCols,{|x,y| nDiasVT += If(aCols[y,nPosVT]  == "S", 1, 0)})
   Aeval(aCols,{|x,y| nDiasVC += If(aCols[y,nPosVC]  == "S", 1, 0)})
   Aeval(aCols,{|x,y| nDiasVR += If(aCols[y,nPosVR]  == "S", 1, 0)})
   Aeval(aCols,{|x,y| nDiasVA += If(aCols[y,nPosVA]  == "S", 1, 0)})
   M->ZV6_DVT := nDiasVT		// Dias Uteis V.T. 
   M->ZV6_DVC := nDiasVC		// Dias de Vale Combustivel
   M->ZV6_DVR := nDiasVR		// Dias de Vale Refeicao
   M->ZV6_DVA := nDiasVA		// Dias de Vale Alimentacao
   
   oEnchoice:Refresh()

EndIf

Return( .T. ) 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function MontaCalend( nOpc )

Local aLstEnchoice := aClone( aColsEnCho )
Local lRet := .T.

If nOpc == 3 .And. !fValidData()
   oEnChoice:SetFocus()
   oEnChoice:Refresh()
   Return( .F. )
EndIf

Begin Sequence

	//--Atualizar a DataIni e DataFim par comparacao	
	GdFieldPut( "ZV6_DTINI" 	,;
				GdFieldGet( "ZV6_DTINI" , 1 , .F. , aEnchoice , aColsEnCho ) ,;
				1				,;
				aEnchoice		,;
				aLstEnchoice	,;
			   )

	GdFieldPut( "ZV6_DTFIM" 	,;
				GdFieldGet( "ZV6_DTFIM" , 1 , .F. , aEnchoice , aColsEnCho ) ,;
				1				,;
				aEnchoice		,;
				aLstEnchoice	,;
			   )

	//--SALVA VARIAVEL DE MEMORIA EM ARRAY PARA COMPRAR SE HOUVE ALTERACAO
	GdFieldPut( "ZV6_DTINI" 	,;
				M->ZV6_DTINI	,;
				1				,;
				aEnchoice		,;
				aColsEnCho	,;
			   )

	GdFieldPut( "ZV6_DTFIM" 	,;
				M->ZV6_DTFIM	,;
				1				,;
				aEnchoice		,;
				aColsEnCho	,;
			   )

	//--Compara DataIni e DataFim e Verifica se Houve alteracao
	
	IF (;
			GdFieldGet( "ZV6_DTINI"  , 1 , .F. , aEnchoice , aColsEnCho ) == GdFieldGet( "ZV6_DTINI"  , 1 , .F. , aEnchoice , aLstEnchoice ) .and.	;
			GdFieldGet( "ZV6_DTFIM"  , 1 , .F. , aEnchoice , aColsEnCho ) == GdFieldGet( "ZV6_DTFIM"  , 1 , .F. , aEnchoice , aLstEnchoice )	   	;
		)			
		Break
	EndIf

	IF !( lRet := Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ) )
		Break
	EndIf

	IF !( lRet := EnchoTudOk( oEnchoice ) )
		Break
	EndIf

	/* 
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta aCols com os dados de acordo com   competencia  e periodo Desejado          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
 	MsgRun(OemToAnsi("Montando Calendario ..."),OemToAnsi("Aguarde"),{|| aCols	:= fNewAcols( M->ZV6_DTINI, M->ZV6_DTFIM , M->ZV6_PERIOD )})
	aSvCols	:= aClone( aCols )
	//oGetDados:oBrowse:nAt
	oGetDados:oBrowse:Refresh(.T.)
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Calcula os valores de Dias Trab/DSR/V.T./V.F                 ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	U_fx2CDias()

End Sequence
	
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ BNGPEA53 ºAutor  ³Microsiga           º Data ³  09/27/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fValidData()

Local aOldAtu := GETAREA()
Local nZv6Ord := ZV6->(IndexOrd())
Local nZv6Rec := ZV6->(Recno())
Local lRet    := .T.

ZV6->(dbSetOrder( 1 ))

// Valida Digitacao do Periodo de Referencia
If lRet .And. Empty( M->ZV6_PERIOD )
   Aviso( "ATENCAO", "Mes de Referencia Não Informado!!",{"Voltar"})
   lRet := .F.
EndIf

If lRet .And. ZV6->(dbSeek( xFilial("ZV6") + M->ZV6_CODIGO + M->ZV6_PERIOD + M->ZV6_CALC ))
   Aviso( "ATENCAO", "Calendário Já Cadastrado!!",{"Voltar"})
   lRet := .F.
EndIf

ZV6->(dbSetOrder( nZv6Ord ))
ZV6->(dbGoTo( nZv6Rec ))
RESTAREA( aOldAtu )

Return( lRet )
