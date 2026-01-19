#INCLUDE "protheus.ch"
#INCLUDE "topconn.ch"

/*
##################################################################################
##Programa    # BNGPEA52        |Autor  | Adilson Silva      |Data | 12/08/2022 ##
##################################################################################
##Desc.       # Cadastro do Calendario das Escalas dos Benefํcios               ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA52()

Private cCadastro := "Manuten็ใo dos Calendแrios"
Private cDelFunc  := ".T."

Private aRotina := { { "Pesquisar"    , "AxPesqui"       ,0 , 1 } ,;
                     { "Manutencao"   , "U_MNTGPA52"     ,0 , 4 }  }

dbSelectArea( "ZV3" )
dbSetOrder( 1 )

mBrowse( 6,1,22,75,"ZV3" )

Return

/*
##################################################################################
##Programa    # BNGPEA52        |Autor  | Adilson Silva      |Data | 12/08/2022 ##
##################################################################################
##Desc.       # Monta Calendario de Escalas dos Benefํcios                      ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function MNTGPA52()

Local aOldAtu  := ZV4->(GETAREA()) 
Local aIndex   := {}
Local cFiltra  := ""

Private aRotina := {{ "Pesquisar"  , "PesqBrw"        , 0 , 1 }  ,;
                    { "Visualizar" , "U_f52BNGPEA(2)" , 0 , 2 }  ,;
                    { "Incluir"    , "U_f52BNGPEA(3)" , 0 , 3 }  ,;
                    { "Alterar"    , "U_f52BNGPEA(4)" , 0 , 4 }  ,;
                    { "Excluir"    , "U_f52BNGPEA(5)" , 0 , 5 }   }

Private bFiltraBrw := { || NIL }
Private cCadastro  := OemToAnsi( "Calendแrio dos Benefํcios (" + Alltrim(ZV3->ZV3_DESC) + ")" )
Private nTpBen     := 1
Private cCompDe    := ""
Private cCompAte   := ""
Private cPeriod    := ""

// Inicializa o filtro utilizando a funcao FilBrowse                      ณ
cFiltra := "ZV4->ZV4_FILIAL == ZV3->ZV3_FILIAL .And. ZV4->ZV4_CODIGO == ZV3->ZV3_CODIGO"
//If !Empty( cCompDe ) .And. !Empty( cCompAte )
//   cFiltra += " .And. ZV4->(ZV4_PERIOD) >= cCompDe .And. ZV4->(ZV4_PERIOD) <= cCompAte"
//EndIf
bFiltraBrw 	:= { || FilBrowse( "ZV4" , @aIndex , @cFiltra ) }
Eval( bFiltraBrw )

mBrowse( 6 , 1 , 22 , 75 , "ZV4" , , , , , , )
	
// Deleta o filtro utilizando a funcao FilBrowse                     	 ณ
EndFilBrw( "ZV4" , aIndex )
	
RestArea( aOldAtu ) 

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function f52BNGPEA( nOpc )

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
Private lGeraPer   := GETMV("NG_CAL2PER",,"S") == "S"

Private cAlias      := "ZV4"
Private nReg        := If(ZV4->(RecCount()) >= 1, ZV4->(Recno()), 0)
Private aQuerySel   := Array(1)
Private bSkip

// Determina a Filial das Tabelas ZV4 e ZV5
c_Filial := Space(FWSizeFilial())
If U_fX2Access( "ZV4" ) == "EEE"
   c_Filial := cFilAnt
ElseIf U_fX2Access( "ZV4" ) == "CEE"
   c_Filial := PadR(Left(cFilAnt,4),6)
ElseIf U_fX2Access( "ZV4" ) == "CCE"
   c_Filial := PadR(Left(cFilAnt,2),6)
EndIf

If !Empty( c_Filial ) .And. c_Filial <> ZV3->ZV3_FILIAL 
   Aviso("ATENCAO","Filial invแlida para este cadastramento. Posicione a filial correta no cadastro das escalas!",{"Sair"})
   Return
EndIf

Begin Sequence

   // Quando For Inclusao Posiciona o ZV4 No Final do Arquivo
   If nOpc == 3
      fPosIncl( @nReg ) 
   EndIf 

   //Monta os Dados para a Enchoice
   aColsEnCho  := ZV4->(GdMontaCols(@aEnChoice,@nXs,@aVirtChoice,@aVisualChoice,NIL,{ "ZV4_FILIAL" })) 
   aSvEnchoice := aClone( aColsEnCho )

   //Cria as Variaveis de Memoria e Carrega os Dados Conforme o arquivo
   For nX := 1 To nXs
       Aadd(aFields, aEnchoice[nX,02])
       Private &( "M->"+aEnchoice[nX,02] ) := aColsEnCho[01,nX]
   Next
   
   If nOpc == 3 //Inclusao
      M->ZV4_CODIGO := ZV3->ZV3_CODIGO
   EndIf
   M->ZV4_DESC := ZV3->ZV3_DESC
   
   //Define os Campos Editaveis na Enchoice Apenas na Inclusao( 3 ) ou Alteracao(4)
   If nOpc == 3 .Or. nOpc == 4
      //Define campos como nao editaveis na alteracao
      Aadd(aVisualChoice,"ZV4_CODIGO" )
      Aadd(aVisualChoice,"ZV4_DESC"   )
      If nOpc == 4 
         Aadd(aVisualChoice,"ZV4_PERIOD" )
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
   
   cKey  := c_Filial + M->ZV4_CODIGO + M->ZV4_PERIOD
   bSkip := { || .F. }
   If TCGetDB() == "ORACLE"
      aQuerySel[1] := "ZV5_FILIAL||ZV5_CODIGO||ZV5_PERIOD = '" + cKey + "' AND D_E_L_E_T_ <> '*'"
   Else
      aQuerySel[1] := "ZV5_FILIAL+ZV5_CODIGO+ZV5_PERIOD = '" + cKey + "' AND D_E_L_E_T_ <> '*'"
   EndIf
   
   aCols   := GdMontaCols( @aHeader,	; 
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
   aSvCols := aClone( aCols )
	
   If nOpc # 3	// Se nao for inclusao 
      //If Len(aCols) <= 1
      //   MontaCalend( nOpc ) ZV5 DELETADO. MOTIVO??
      //EndIf
      nPosDiaMes := GdFieldPos( "ZV5_DATA" ,aHeader ) 
      nPosDesDia := GdFieldPos( "ZV5_DESC" ,aHeader ) 
      For nX := 1 To Len( aCols )
          //Carrega a Descricao Do Dia do Mes
          dData := aCols[nX,nPosDiaMes]
          If !Empty(dData)
             aCols[nX,nPosDesDia] := GPEDiaSem( dData )
          EndIf
      Next nX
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

   oEnchoice := MsmGet():New( "ZV4",			;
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

   //oEnchoice:oBox:bLostFocus := { || fValidData() }
   //oEnchoice:oBox:bValid := { || fValidData() }

   oGetDados := MsGetDados():New( aObjSize[2,1],	;
                                   aObjSize[2,2],	;
                                   aObjSize[2,3],	;
                                   aObjSize[2,4],	;
                                   nOpc,			;
                                   "U_fOkMNT52GPA",	;
                                   "",				;
                                   "",				;
                                   .F.,				;
                                   NIL,				;
                                   2,				;
                                   NIL,				;
                                   Len(aCols)		;
                                  ) 

   //oGetDados:oBrowse:bGotFocus := { || MontaCalend( nOpc ) }
   oGetDados:oBrowse:bGotFocus := { || If( Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ), MontaCalend( nOpc ), (oEnChoice:SetFocus(), oEnChoice:Refresh(), .F.)) }

   bSet15 := {||If( Obrigatorio( oEnchoice:aGets , oEnchoice:aTela ) .And. EnchoTudOk( oEnchoice ) ,( nOpcAlt := 1.00 , oDlg:End() ) , ( nOpcAlt := 0.00 , .F. ) ) }
   bSet24 := {||oDlg:End() } 

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24,  )
   SetaPilha()                          
	
   If nOpcAlt == 1 .And. nOpc # 2
      MNTGPA52Grava( nOpc , nReg , aEnchoice , aVirtChoice , aHeader , aCols )
   EndIf

End Sequence
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fOkMNT52GPA( oBrowse ) 

Local lRet := .T. 

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function MNTGPA52Grava(	nOpc		,;	//Opcao de Acordo com aRotina
							 	nReg		,;	//Numero do Registro do Arquivo Pai ( ZV4 )
							 	aEnchoice	,;	//Campos do Arquivo Pai ( ZV4 ) Mesma Estrutura do aHeader
							 	aVirtChoice ,;	//Campos Virtuais do Arquivo Pai ( ZV4 )
							 	aHeader		,;	//Campos do Arquivo Filho ( ZV5 )
							 	aCols		 ;	//Itens do Arquivo Filho ( ZV5 )
							  )
							  
Local cCampo		:= ""
Local cKey			:= ""
Local nChoice		:= 0
Local nChoices		:= 0
Local nHeaders		:= 0
Local nCols			:= 0
Local nX			:= 0
Local nY			:= 0 
Local xConteudo 	:= ""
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
         If lGeraPer
            dbSelectArea( "ZV6" )
            dbSetOrder( 1 )   // ZV6_FILIAL+ZV6_CODIGO+ZV6_PERIOD+ZV6_CALC+Dtos(ZV6_DTINI)
            cKey := ZV4->(ZV4_FILIAL+ZV4_CODIGO+ZV4_PERIOD+"1"+Dtos(ZV4->ZV4_DTINI))
            If dbSeek( cKey )
               RecLock("ZV6",.F.)
               dbDelete()
               MsUnlock()
            EndIf
         EndIf

			ZV4->( dbGoto( nReg ) )
			cKey := ZV4->(ZV4_FILIAL + ZV4_CODIGO + ZV4_PERIOD)
			RecLock("ZV4",.F.)
			fDeletaItens( cKey )
			ZV4->( dbDelete() )
			ZV4->( MsUnLock() )
		EndIf
	End Transaction
ElseIf nOpc == 3 .Or. nOpc == 4		// Inclusao/Alteracao ( nOpc == 3 .or. nOpc == 4 )
	For nChoice := 1 To nChoices
		aColsEnCho[ 01 , nChoice ] := &( "M->"+aEnchoice[ nChoice , 02 ] )
	Next nChoice
    
	// Compara os arrays na alteracao caso nใo houve modificacao nao grava
	If nOpc == 4 .and. ( fCompArray( aCols , aSvCols ) )  .And. fCompArray( aColsEnCho , aSvEnchoice)
		Return
	EndIf 

	Begin Transaction
	
		If nReg > 0
			ZV4->( dbGoto( nReg ) )
			RecLock("ZV4",.F.)
		Else
			RecLock("ZV4",.T.)
			 ZV4->ZV4_FILIAL := c_Filial
		EndIf

		For nChoice := 1 To nChoices
			IF ( Ascan( aVirtChoice , { |cCpo| ( cCpo == aEnchoice[ nChoice , 02 ] ) } ) == 0.00 )
				ZV4->( &( aEnchoice[ nChoice , 02 ] ) ) := &( "M->"+aEnchoice[ nChoice , 02 ] )
			EndIf
		Next nChoice
		ZV4->( MsUnLock() )

      // Grava os Perํodos de Cแlculo (Tabela ZV6)
      If lGeraPer
         dbSelectArea( "ZV6" )
         dbSetOrder( 1 )   // ZV6_FILIAL+ZV6_CODIGO+ZV6_PERIOD+ZV6_CALC+Dtos(ZV6_DTINI)
         cKey := ZV4->(ZV4_FILIAL+ZV4_CODIGO+ZV4_PERIOD+"1"+Dtos(ZV4->ZV4_DTINI))
         If dbSeek( cKey )
            RecLock("ZV6",.F.)
         Else
            RecLock("ZV6",.T.)
         EndIf
         ZV6->ZV6_FILIAL := ZV4->ZV4_FILIAL
         ZV6->ZV6_CODIGO := ZV4->ZV4_CODIGO
         ZV6->ZV6_DESC   := ZV4->ZV4_DESC
         ZV6->ZV6_PERIOD := ZV4->ZV4_PERIOD
         ZV6->ZV6_CALC   := "1"
         ZV6->ZV6_DTINI  := ZV4->ZV4_DTINI
         ZV6->ZV6_DTFIM  := ZV4->ZV4_DTFIM
         ZV6->ZV6_DVT    := ZV4->ZV4_DVT
         ZV6->ZV6_DVC    := ZV4->ZV4_DVC
         ZV6->ZV6_DVR    := ZV4->ZV4_DVR
         ZV6->ZV6_DVA    := ZV4->ZV4_DVA
         ZV6->(MsUnlock())
      EndIf

		cKey := ZV4->(ZV4_FILIAL+ZV4_CODIGO+ZV4_PERIOD)
		fDeletaItens(cKey)	// Deleta Itens Para Nova Inclusao das Alteracoes

		dbSelectArea( "ZV5" )
		For nX := 1 To nCols 
			If !aCols[nX,nDeleted] 
				RecLock("ZV5",.T.)
				ZV5->ZV5_FILIAL	:= ZV4->ZV4_FILIAL
				ZV5->ZV5_CODIGO	:= ZV4->ZV4_CODIGO
				ZV5->ZV5_PERIOD	:= ZV4->ZV4_PERIOD
				xConteudo := ""
				For nY := 1 To nHeaders 
					cCampo    := Trim(aHeader[ny][2])
					xConteudo := aCols[nX,ny]
					&cCampo   := xConteudo
				Next nY 
				ZV5->( MsUnlock() )
			EndIf

		Next nX
	End Transaction
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function fDeletaItens(cKey)

Local aOldAtu := GETAREA()

dbSelectArea( "ZV5" )
dbSeek( cKey )
Do While !(ZV5->(Eof())) .And. ZV5->(ZV5_FILIAL+ZV5_CODIGO+ZV5_PERIOD ) ==  cKey 
   RecLock("ZV5",.F.)
   dbDelete()
   MsUnLock()
   dbSkip()
EndDo

RESTAREA( aOldAtu )	

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function fPosIncl( nReg )

ZV4->( dbGoBottom() )
ZV4->( dbSkip() )
nReg := 0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function fNewAcols(dDataIni, dDataFim, cCompet )

Local cAliasZV5	:= "ZV5"
Local nPrim_Dia	:= Day( dDataIni )
Local nDias 	:= dDataFim - dDataIni + 1
Local nTam		:= Len( aHeader ) + 1 
Local dData		:= CtoD("//") 
Local aOldZv4	:= ZV4->(GETAREA()) 
Local aNotFields:= { "ZV5_FILIAL", "ZV5_CODIGO", "ZV5_PERIOD" }
Local nCnt		:= 0
Local cTipSem   := ""
Local aFeriados := {}
Local nPosFer   := 0
Local cMesDia
Local cQuery

Local nPosData  := GdFieldPos( "ZV5_DATA"  ,aHeader )
Local nPosDesc  := GdFieldPos( "ZV5_DESC"  ,aHeader )
Local nPosTpDia := GdFieldPos( "ZV5_TPDIA" ,aHeader )
Local nPosVT    := GdFieldPos( "ZV5_VT"    ,aHeader )
Local nPosVC    := GdFieldPos( "ZV5_VC"    ,aHeader )
Local nPosVR    := GdFieldPos( "ZV5_VR"    ,aHeader )
Local nPosVA    := GdFieldPos( "ZV5_VA"    ,aHeader )

M->ZV5_CODIGO := M->ZV4_CODIGO
M->ZV5_PERIOD := M->ZV4_PERIOD

// Monta Array com os Feriados
cQuery := " SELECT SP3.P3_DATA, SP3.P3_MESDIA"
cQuery += " FROM " + RetSqlName( "SP3" ) + " SP3"
cQuery += " WHERE SP3.D_E_L_E_T_ <> '*'"
cQuery += "   AND SP3.P3_DATA BETWEEN '" + Dtos( dDataIni ) + "' AND '" + Dtos( dDataFim ) + "'"
cQuery += " UNION"
cQuery += " SELECT SP3.P3_DATA, SP3.P3_MESDIA"
cQuery += " FROM " + RetSqlName( "SP3" ) + " SP3"
cQuery += " WHERE SP3.D_E_L_E_T_ <> '*'"
cQuery += "   AND SP3.P3_FIXO = 'S'"

TCQuery cQuery New Alias "WSP3"
TcSetField( "WSP3" , "P3_DATA" , "D" , 08 , 00 )
dbSelectArea( "WSP3" )
dbGoTop()
Do While !Eof()
   Aadd(aFeriados,{WSP3->P3_DATA, WSP3->P3_MESDIA})
   dbSkip()
EndDo
WSP3->(dbCloseArea())

aColsAux := Array(nDias, nTam )

For nCnt := 1 To nDias
    nUsado := 0
    If nCnt == 1
       dData := CtoD(Strzero(nPrim_Dia,2) + "/" + Substr(cCompet,5,2) + "/" + Substr(cCompet,1,4)  ,"DDMMYY")
    Else
       dData := dData + 1
    EndIf

    If     Dow( dData  ) == 1		; cTipSem := ZV3->ZV3_DOM
    ElseIf Dow( dData  ) == 2		; cTipSem := ZV3->ZV3_SEG
    ElseIf Dow( dData  ) == 3		; cTipSem := ZV3->ZV3_TER
    ElseIf Dow( dData  ) == 4		; cTipSem := ZV3->ZV3_QUA
    ElseIf Dow( dData  ) == 5		; cTipSem := ZV3->ZV3_QUI
    ElseIf Dow( dData  ) == 6		; cTipSem := ZV3->ZV3_SEX
    ElseIf Dow( dData  ) == 7		; cTipSem := ZV3->ZV3_SAB
    EndIf
    
    // Verifica se o Dia eh Feriado
    If ( nPosFer := Ascan(aFeriados,{|x| x[1]==dData}) ) > 0
       cTipSem := "4"
    Else
       cMesDia := StrZero(Month( dData ),2) + StrZero(Day( dData ),2)
       If ( nPosFer := Ascan(aFeriados,{|x| x[2]==cMesDia}) ) > 0
          cTipSem := "4"
       EndIf
    EndIf

    dbSelectArea( "SX3" )
    dbSetOrder( 1 )
    dbSeeK( "ZV5" )
    Do While !Eof() .And. SX3->X3_ARQUIVO == cAliasZV5 
       If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL  .And. !Ascan(aNotFields,AllTrim(SX3->X3_CAMPO)) > 0
          nUsado++
          If SX3->X3_CAMPO = "ZV5_DATA"
             aColsAux[nCnt,nPosData] := dData	// Dia do Mes 
          ElseIf SX3->X3_CAMPO = "ZV5_DESC"
             cRet := GPEDiaSem( dData )			// Descricao do dia da Semana
             aColsAux[nCnt,nPosDesc] := cRet
          ElseIf SX3->X3_CAMPO = "ZV5_TPDIA"
             cRet := cTipSem					// 1=Trabalhado;2=Nao Trabalhado;3=Dsr;4=Feriado	
             aColsAux[nCnt,nPosTpDia] := cRet							
          ElseIf SX3->X3_CAMPO = "ZV5_VT"		// Utiliza Vale Transporte (1=sim; 2=Nao)
             If cTipSem == "1"
                aColsAux[nCnt,nPosVT] := "S"
             Else
                aColsAux[nCnt,nPosVT] := "N"
             EndIf
          ElseIf SX3->X3_CAMPO = "ZV5_VC"		// Vale Combustivel (1=sim; 2=Nao) 
             If cTipSem == "1"
                aColsAux[nCnt,nPosVC] := "S"
             Else
                aColsAux[nCnt,nPosVC] := "N"
             EndIf	
          ElseIf SX3->X3_CAMPO = "ZV5_VR"		// Utiliza Vale Refeicao (1=sim; 2=Nao)
             If cTipSem == "1"
                aColsAux[nCnt,nPosVR] := "S"
             Else
                aColsAux[nCnt,nPosVR] := "N"
             EndIf						
          ElseIf SX3->X3_CAMPO = "ZV5_VA"		// Utiliza Vale Alimentacao (1=sim; 2=Nao)
             If cTipSem == "1"
                aColsAux[nCnt,nPosVA] := "S"
             Else
                aColsAux[nCnt,nPosVA] := "N"
             EndIf						
          Else	
             aColsAux[nCnt,nUsado] := &(cAliasZV5+"->"+SX3->X3_CAMPO)
          EndIf
       EndIf	
       
       dbSkip()
    EndDo
    aColsAux[nCnt,nTam] := .F.  														//-- Se Linha Deletada 
Next 

RestArea( aOldZv4 )

Return( aClone(aColsAux) ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function GPEDiaSem(dData)

Local aDias := {}

Aadd(aDias,"1=Domingo"       )
Aadd(aDias,"2=Segunda-Feira" )
Aadd(aDias,"3=Ter็a-Feira"   )
Aadd(aDias,"4=Quarta-Feira"  )
Aadd(aDias,"5=Quinta-Feira"  )
Aadd(aDias,"6=Sexta-Feira"   )
Aadd(aDias,"7=Sแbado"        )

Return( aDias[Dow(dData)] )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fxCDias( cCampo , cConteudo )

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
   If cCampo == "ZV5_TPDIA"
      aCols[oGetDados:oBrowse:nAt,nPosTpDia] := cConteudo
      aCols[oGetDados:oBrowse:nAt,nPosVT] := If(cConteudo == "1","S","N") //-- Atualiza  o Valor do Vale Transporte 	
      aCols[oGetDados:oBrowse:nAt,nPosVC] := If(cConteudo == "1","S","N") //-- Atualiza  o Valor do Vale Combustivel
      aCols[oGetDados:oBrowse:nAt,nPosVR] := If(cConteudo == "1","S","N") //-- Atualiza  o Valor do Vale Refeicao
      aCols[oGetDados:oBrowse:nAt,nPosVA] := If(cConteudo == "1","S","N") //-- Atualiza  o Valor do Vale Alimentacao
   ElseIf cCampo == "ZV5_VT"
      aCols[oGetDados:oBrowse:nAt,nPosVT] := cConteudo 
   ElseIf cCampo == "ZV5_VC" 
      aCols[oGetDados:oBrowse:nAt,nPosVC] := cConteudo
   ElseIf cCampo == "ZV5_VR"
      aCols[oGetDados:oBrowse:nAt,nPosVR] := cConteudo
   ElseIf cCampo == "ZV5_VA" 
      aCols[oGetDados:oBrowse:nAt,nPosVA] := cConteudo
   EndIf
   oGetDados:oBrowse:Refresh(.T.)

   //Efetua a Somatoria
   Aeval(aCols,{|x,y| nDiasVT += If(aCols[y,nPosVT]  == "S", 1, 0)})
   Aeval(aCols,{|x,y| nDiasVC += If(aCols[y,nPosVC]  == "S", 1, 0)})
   Aeval(aCols,{|x,y| nDiasVR += If(aCols[y,nPosVR]  == "S", 1, 0)})
   Aeval(aCols,{|x,y| nDiasVA += If(aCols[y,nPosVA]  == "S", 1, 0)})
   M->ZV4_DVT := nDiasVT		// Dias Uteis V.T. 
   M->ZV4_DVC := nDiasVC		// Dias de Vale Combustivel
   M->ZV4_DVR := nDiasVR		// Dias de Vale Refeicao
   M->ZV4_DVA := nDiasVA		// Dias de Vale Alimentacao
   
   oEnchoice:Refresh()

EndIf

Return( .T. ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fxVldDtIni( dDtIni, dDtFim, cPeriodo )

Local cAnoMesI	:= MesAno( dDtIni )
Local cAnoMesX	:= cPeriodo
Local lEscMSeg := GETMV( "NG_ESCMSEG",,"N" ) == "S"

/* 
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณValidacao do Campo Data Inicial                                                    |
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
If NaoVazio()
   If !lEscMSeg
      If !Empty(dDtIni) .And. cAnoMesX # cAnoMesI 
         Help(" ",1,"PERIMCOMPA")  		//Periodo digitado esta incompativel com  a Competencia (Mes/Ano) informado.
         Return( .F. )
      EndIf	
   EndIf	
   If !Empty(dDtFim) .And. dDtIni > dDtFim 
      Help(" ",1,"DATA2INVAL")
      Return( .F. )
   EndIf	
EndIf

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
User Function fxVldDtFim( dDtIni, dDtFim, cPeriodo ) 

Local cAlias 	:= Alias()
Local cAnoMesF	:= MesAno( dDtFim )        
Local cAnoMesX	:= cPeriodo
Local lEscMSeg := GETMV( "NG_ESCMSEG",,"N" ) == "S"

If NaoVazio() .And. !Empty( dDtFim )
   If !lEscMSeg
      If cAnoMesX < cAnoMesF 
         Help(" ",1,"PERIMCOMPA")  		//Periodo digitado esta incompativel com  a Competencia (Mes/Ano) informado.
         Return( .F. )
      EndIf
   EndIf
   If dDtFim < dDtIni
      Help(" ",1,"DATA2INVAL")
      Return( .F. ) 
   EndIf
EndIf
dbSelectArea( cAlias )

Return( .T. ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function MontaCalend( nOpc )

Local aLstEnchoice	:= aClone( aColsEnCho )
Local lRet			:= .T.

If nOpc == 3 .And. !fValidData()
   oEnChoice:SetFocus()
   oEnChoice:Refresh()
   Return( .F. )
EndIf

Begin Sequence

	//--Atualizar a DataIni e DataFim par comparacao	
	GdFieldPut( "ZV4_DTINI" 	,;
				GdFieldGet( "ZV4_DTINI" , 1 , .F. , aEnchoice , aColsEnCho ) ,;
				1				,;
				aEnchoice		,;
				aLstEnchoice	,;
			   )

	GdFieldPut( "ZV4_DTFIM" 	,;
				GdFieldGet( "ZV4_DTFIM" , 1 , .F. , aEnchoice , aColsEnCho ) ,;
				1				,;
				aEnchoice		,;
				aLstEnchoice	,;
			   )

	//--SALVA VARIAVEL DE MEMORIA EM ARRAY PARA COMPRAR SE HOUVE ALTERACAO
	GdFieldPut( "ZV4_DTINI" 	,;
				M->ZV4_DTINI	,;
				1				,;
				aEnchoice		,;
				aColsEnCho	,;
			   )

	GdFieldPut( "ZV4_DTFIM" 	,;
				M->ZV4_DTFIM	,;
				1				,;
				aEnchoice		,;
				aColsEnCho	,;
			   )

	//--Compara DataIni e DataFim e Verifica se Houve alteracao
	
	IF (;
			GdFieldGet( "ZV4_DTINI"  , 1 , .F. , aEnchoice , aColsEnCho ) == GdFieldGet( "ZV4_DTINI"  , 1 , .F. , aEnchoice , aLstEnchoice ) .and.	;
			GdFieldGet( "ZV4_DTFIM"  , 1 , .F. , aEnchoice , aColsEnCho ) == GdFieldGet( "ZV4_DTFIM"  , 1 , .F. , aEnchoice , aLstEnchoice )	   	;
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
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณ Monta aCols com os dados de acordo com   competencia  e periodo Desejado          ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
 	MsgRun(OemToAnsi("Montando Calendario ..."),OemToAnsi("Aguarde"),{|| aCols	:= fNewAcols( M->ZV4_DTINI, M->ZV4_DTFIM , M->ZV4_PERIOD )})
	aSvCols	:= aClone( aCols )
	//oGetDados:oBrowse:nAt
	oGetDados:oBrowse:Refresh(.T.)
	
	/*
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณ Calcula os valores de Dias Trab/DSR/V.T./V.F                 ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	U_fxCDias()

End Sequence
	
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ BNGPEA52 บAutor  ณMicrosiga           บ Data ณ  09/27/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP10                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿ */
Static Function fValidData()

Local aOldAtu := GETAREA()
Local nZV4Ord := ZV4->(IndexOrd())
Local nZV4Rec := ZV4->(Recno())
Local lRet    := .T.

ZV4->(dbSetOrder( 1 ))

// Valida Digitacao do Periodo de Referencia
If lRet .And. Empty( M->ZV4_PERIOD )
   Aviso( "ATENCAO", "Mes de Referencia Nใo Informado!!",{"Voltar"})
   lRet := .F.
EndIf

If lRet .And. ZV4->(dbSeek( xFilial("ZV4") + M->ZV4_CODIGO + M->ZV4_PERIOD ))
   Aviso( "ATENCAO", "Calendแrio Jแ Cadastrado!!",{"Voltar"})
   lRet := .F.
EndIf

ZV4->(dbSetOrder( nZV4Ord ))
ZV4->(dbGoTo( nZV4Rec ))
RESTAREA( aOldAtu )

Return( lRet )
