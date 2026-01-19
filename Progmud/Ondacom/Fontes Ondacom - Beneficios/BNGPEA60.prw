#INCLUDE "protheus.ch"

/*
##################################################################################
##Programa    # BNGPEA60        |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function BNGPEA60( nOpcAuto )

Local aIndexSRA  := {}

Private bFiltraBrw := {|| Nil}
Private cCadastro := OemToAnsi( "Lançamento dos Benefícios" )

Private aRotina := { { "Pesquisar"      , "AxPesqui"         , 0 , 1},;
                     { "Visualizar"     , "U_f60BNGPEA(,,2)" , 0 , 2},;
                     { "Incluir"        , "U_f60BNGPEA(,,3)" , 0 , 3},;
                     { "Alterar"        , "U_f60BNGPEA(,,4)" , 0 , 4},;
                     { "Calculo"        , "U_BNGPEM51(,,4)"  , 0 , 4},;
                     { "Impressao Mapa" , "U_BNGPER51(,,4)"  , 0 , 4} }

If nOpcAuto # Nil
   If nOpcAuto == 3
      INCLUI := .T.
      ALTERA := .F.
   ElseIf nOpcAuto == 4
      INCLUI := .F.
      ALTERA := .T.
   Else
      INCLUI := .F.
      ALTERA := .F.
   EndIf

   dbSelectArea( "SRA" )
   nPos := Ascan(aRotina,{|x| x[4]== nOpcAuto})
   If ( nPos <> 0 )
      bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nPos,2 ] + "(a,b,c,d,e) }" )
      Eval( bBlock, Alias(), (Alias())->(Recno()),nPos)
   EndIf
Else
   If !ChkVazio( "SRA" )
      Return
   Endif
   
   // Inicializa o filtro utilizando a funcao FilBrowse
   cFiltraRh  := CHKRH("BNGPEA60","SRA","1")
   bFiltraBrw := {|| FilBrowse("SRA",@aIndexSRA,@cFiltraRH)}
   Eval( bFiltraBrw ) 
   
   dbSelectArea( "SRA" )
   dbSetOrder( 1 )
   dbGoTop()
   mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )
   
   EndFilBrw("SRA",aIndexSra)
EndIf

Return

/*
##################################################################################
##Programa    # f60BNGPEA       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function f60BNGPEA(cAlias,nReg,nOpcx)

Local aOldAtu := GETAREA()

// Objetos Visuais
Local aAdvSize     := {}
Local aInfoAdvSize := {}
Local aObjSize     := {}
Local aObjCoords   := {}
Local aButtons     := {}
Local cPerShow     := ""
Local bSet15
Local bSet24
Local oDlg
Local oFont
Local oGroup

// Objetos da Pesquisa
Local aPesqIdx     := {}
Local aPesqOrd     := {}
Local lSeeAll      := .T.
Local cPesqCampo   := Space( 40 )
Local lAxPesqui    := .F. 
Local lPesqFun     := GETMV("GP_TRAPESQ",,"S") == "S"
  
// Blocos de Codigo usados para os objetos primeiro, ultimo, proximo e anterior
Local bRetrocOne
Local bRetrocAll
Local bAvancaOne
Local bAvancaAll
Local bFica

Local nOpca := 0.00 

// Alias Utilizado
Private cAliasPai := "ZVA"
Private cAliasFlh := "ZVB"

// arrays usados no GDMONTACOLS para o alias ZVA e ZVB
// Campos Nao Mostrados
Private aNoCpoPai := { "ZVA_FILIAL" , "ZVA_MAT" }
Private aNoCpoFlh := { "ZVB_FILIAL" , "ZVB_MAT" , "ZVB_DIAS" }

// Campos Editaveis
Private aGdAltPai := {}
Private aGdAltFlh := {}

// Campos Virtuais
Private aVirtPai := {}
Private aVirtFlh := {}

// Campos Visuais
Private aVisuaPai := {}
Private aVisuaFlh := {}

// Guarda o Recno() dos Registros
Private aColRPai := {}
Private aColRFlh := {}

//Campos que nao Serao Alterados
Private aNAltPai := {}
Private aNAltFlh := {}

// Cabecalho dos Campos
Private aHeadPai    := {}
Private aHeadPaiAll := {}
Private aHeadFlh    := {}
Private aHeadFlhAll := {}

// Colunas do Objeto
Private aColsPai    := {}
Private aColsFlh    := {}

// Guarda os Dados Originais para Comparacao na Gravacao
Private aColAntPai := {}
Private aColAntFlh := {}

// Guarda a Quantidade de Campos Editaveis
Private nUsadoPai := 0
Private nUsadoFlh := 0

// Variaveis para Montagem das Querys
Private aQueryPai := {}
Private aQueryFlh := {}

// Guarda a Posicao e Conteudo dos Campos LookUp 
Private nPosMeio
Private nPosDesc

// Variaveis Chave Usadas em Todo o Programa
Private cCodFil := SRA->RA_FILIAL
Private cCodMat := SRA->RA_MAT
Private cFolMes := U_fFolMes()

// Objetos ZVA e ZVB
Private oGetPai
Private oGetFlh

//Monta Block para Skip em GdMontaCols
Private bSkip      := { || .F. }
Private cSeekPai   := ""
Private cSeekFlh   := ""
Private lDaRefresh := .F.

DEFAULT cAlias := "SRA"
DEFAULT nReg   := SRA->(Recno())

ZVA->(dbSetOrder( 1 ))
ZVB->(dbSetOrder( 1 ))

// Monta os Blocos de Navegacao
bRetrocOne := {|| SRA->( dbskip(-1)), fGetDados(cAlias,nOpcX,SRA->RA_FILIAL,@cCodMat,@aVirtPai,@aColRPai,@aVirtFlh,@aColRFlh,.T.,.F.),oGetPai:oBrowse:Refresh(),oDLG:Refresh()}
bRetrocAll := {|| SRA->( dbGoTop()), fGetDados(cAlias,nOpcX,SRA->RA_FILIAL,@cCodMat,@aVirtPai,@aColRPai,@aVirtFlh,@aColRFlh,.T.,.F.),oGetPai:oBrowse:Refresh(),oDLG:Refresh()}
bAvancaOne := {|| SRA->( dbskip()),Ver_SRA_Eof(),fGetDados(cAlias,nOpcX,SRA->RA_FILIAL,@cCodMat,@aVirtPai,@aColRPai,@aVirtFlh,@aColRFlh,.T.,.F.),oGetPai:oBrowse:Refresh(),oDLG:Refresh()}
bAvancaAll := {|| SRA->( dbGoBottom()),fGetDados(cAlias,nOpcX,SRA->RA_FILIAL,@cCodMat,@aVirtPai,@aColRPai,@aVirtFlh,@aColRFlh,.T.,.F.),oGetPai:oBrowse:Refresh(),oDLG:Refresh()}
bFica      := {|| fGetDados(cAlias,nOpcX,SRA->RA_FILIAL,@cCodMat,@aVirtPai,@aColRPai,@aVirtFlh,@aColRFlh,.T.,.F.),If(lDaRefresh,(oGetPai:oBrowse:Refresh(),oDLG:Refresh()),.T.)}

Begin Sequence
   
   dbSelectArea( cAliasPai )

   cSeekPai := ( cCodFil + cCodMat )
   cSeekFlh := ( cCodFil + cCodMat )

   // Monta Querys Para TopConnect
   QrysTop()

   // Monta Array aColsPai e aColsFlh dos Objetos
   MontaCols()
   
   IF ( nOpcX == 3 ) .and. ( Len( aColRPai ) > 0 ) // Inclusao com lancamentos
      Help(" ",1,"A040CLANC")
      Break
   ElseIf ( nOpcX # 3 ) .and. ( Len( aColRPai ) == 0 ) // Alteracao sem lancamentos
      Help(" ",1,"A040SLANC")
      Break
   EndIf

   // monta campos virtuais
   MontaVirtuais()

   // carrega campos Editaveis
   MontaEditaveis()


   // Monta as Dimensoes dos Objetos
   aAdvSize     := MsAdvSize()
   aInfoAdvSize := { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4], 0, 0 }
   aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )   // Matricula + Nome + Admissao
   aAdd( aObjCoords , { 015 , 015 , .T. , .F. } )   // Vale Refeicao - Titulo
   aAdd( aObjCoords , { 000 , 070 , .T. , .F. } )   // Vale Refeicao - Dados
   aAdd( aObjCoords , { 015 , 015 , .T. , .F. } )   // Historico - Titulo
   aAdd( aObjCoords , { 000 , 110 , .T. , .F. } )   // Historico - Dados
   aAdd( aObjCoords , { 000 , 030 , .T. , .F. } )   // Navegacao
   aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )

   nOpcA       := 0
   aColAntPai  := Aclone( aColsPai )
   aColAntFlh  := Aclone( aColsFlh )
   cPerShow    := Right(cFolMes,2) + Left(cFolMes,4)

   DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
   
   DEFINE MSDIALOG oDlg TITLE cCadastro From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL

   // Matricula
   @ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] ),( ( aObjSize[1,4]/100*10 - 3 ) )   LABEL OemToAnsi( "Matricula" ) OF oDlg PIXEL
   oGroup:oFont:= oFont
   // Nome
   @ aObjSize[1,1] , ( ( aObjSize[1,4]/100*10 ) ) GROUP oGroup TO ( aObjSize[1,3] ),( aObjSize[1,4]/100*70 - 3 ) LABEL OemToAnsi( "Nome" ) OF oDlg PIXEL
   oGroup:oFont:= oFont
   // Admissao
   @ aObjSize[1,1] , ( ( aObjSize[1,4]/100*70 ) ) GROUP oGroup TO ( aObjSize[1,3] ),( aObjSize[1,4]/100*90 - 3 ) LABEL OemToAnsi( "Admissão" ) OF oDlg PIXEL
   oGroup:oFont:= oFont
   // Admissao
   @ aObjSize[1,1] , ( aObjSize[1,4]/100*90 ) GROUP oGroup TO ( aObjSize[1,3] ),aObjSize[1,4] LABEL OemToAnsi( "Período" ) OF oDlg PIXEL
   oGroup:oFont:= oFont

   // Matricula
   @ ( ( aObjSize[1,3] ) - ( aObjSize[1,1] ) + 19 ) , ( aObjSize[1,2] + 5 ) SAY StrZero(Val(SRA->RA_MAT),Len(SRA->RA_MAT)) SIZE 050,10 OF oDlg PIXEL FONT oFont
   // Nome
   @ ( ( aObjSize[1,3] ) - ( aObjSize[1,1] ) + 19 ) , ( ( aObjSize[1,4]/100*10 ) + 5 ) SAY OemToAnsi(SRA->RA_NOME) SIZE 146,10 OF oDlg PIXEL FONT oFont
   // Admissao
   @ ( ( aObjSize[1,3] ) - ( aObjSize[1,1] ) + 19 ) , ( ( aObjSize[1,4]/100*70 ) + 5 ) SAY Dtoc(SRA->RA_ADMISSA) SIZE 050,10 OF oDlg PIXEL FONT oFont
   // Periodo
   //@ ( ( aObjSize[1,3] ) - ( aObjSize[1,1] ) + 17 ) , ( ( aObjSize[1,4]/100*90 ) + 5 ) MSGET cPerShow SIZE 050,10 PICTURE '@R 99/9999' OF oDlg PIXEL FONT oFont

   // Meios de Transporte
   @ aObjSize[2,1] , aObjSize[2,2] GROUP oGroup TO ( aObjSize[2,3] ), ( aObjSize[2,4] )   LABEL ""   OF oDlg PIXEL
   oGroup:oFont:= oFont
   @ ( ( ( ( aObjSize[2,3] ) - ( aObjSize[2,1] ) ) / 2 ) + ( aObjSize[2,1] - 3 ) ) , ( ( aObjSize[2,2] ) + 180 ) SAY "Lançamento dos Benefícios" SIZE 150,10 OF oDlg PIXEL FONT oFont

   oGetPai := MsNewGetDados():New(  aObjSize[3,1],                      ;
                                    aObjSize[3,2],                      ;
                                    aObjSize[3,3],                      ;
                                    aObjSize[3,4],                      ;
                                    If(                                 ;
                                       nOpcx == 2 .Or. nOpcx == 5,      ;
                                       0,                               ;
                                       GD_INSERT+GD_UPDATE+GD_DELETE    ;
                                    ),                                  ; // Controle do que Podera ser Realizado na GetDado - nstyle
                                    "U_BN01LinOk()",                    ;
                                    "U_BN01TudOk()",                    ;
                                    Nil,                                ;
                                    Nil,                                ;
                                    0,                                  ;
                                    99999,                              ;
                                    Nil,                                ;
                                    Nil,                                ;
                                    Nil,                                ;
                                    oDlg,                               ;
                                    aHeadPai,                           ;
                                    aColsPai                            )

   // Historico
   @ aObjSize[4,1] , aObjSize[4,2] GROUP oGroup TO ( aObjSize[4,3] ), ( aObjSize[4,4] )            LABEL ""   OF oDlg PIXEL
   oGroup:oFont:= oFont
   @ ( ( ( ( aObjSize[4,3] ) - ( aObjSize[4,1] ) ) / 2 ) + ( aObjSize[4,1] - 3 ) ) , ( ( aObjSize[4,2] ) + 180 )      SAY "Histórico dos Benefícios"      SIZE 150,10 OF oDlg PIXEL FONT oFont

   oGetFlh := MsNewGetDados():New(  aObjSize[5,1],                      ; // nTop
                                    aObjSize[5,2],                      ; // nLelft
                                    aObjSize[5,3]+If(lPesqFun,0,55),    ; // nBottom
                                    aObjSize[5,4],                      ; // nRright
                                    If(                                 ;
                                       nOpcx == 2 .Or. nOpcx == 5,      ;
                                       0,                               ;
                                       GD_INSERT+GD_UPDATE+GD_DELETE    ;
                                    ),                                  ; // controle do que podera ser realizado na GetDado - nstyle
                                    "U_BN02LinOk()",                    ; // funcao para validar a edicao da linha - ulinhaOK
                                    "U_BN02TudOk()",                    ; // funcao para validar todos os registros da GetDados - uTudoOK
                                    NIL,                                ; // cIniCPOS
                                    NIL,                                ; // aAlter
                                    0,                                  ; // nfreeze
                                    99999,                              ; // nMax
                                    NIL,                                ; // cFieldOK
                                    NIL,                                ; // usuperdel
                                    Nil,                                ; // bloco com funcao para validar registros deletados 
                                    oDlg,                               ; // objeto de dialogo - oWnd
                                    aHeadFlh,                           ; // Vetor com Header - AparHeader
                                    aColsFlh                            ) // Vetor com Colunas - AparCols

   // Verifica se Pode Excluir Registro
   oGetFlh:bDelOk:= { || fCheckDel() }
   oGetFlh:lInsert := .F.

   If lPesqFun
      //Define grupo do rodape
      @ (aObjSize[6,1] + 6) , ( ( aObjSize[6,2]+2 ) ) GROUP oGroup TO ( aObjSize[6,3] +05 ),( (aObjSize[6,4]/100*78)) LABEL OemToAnsi( "Pesquisar Funcionarios" ) OF oDlg PIXEL    //
      oGroup:oFont:= oFont 
      @ (aObjSize[6,1] + 6) , ( ( aObjSize[6,4]/100*78 ) )    GROUP oGroup TO ( aObjSize[6,3] +05 ),( (aObjSize[6,4])) LABEL OemToAnsi( "" ) OF oDlg PIXEL    //
      oGroup:oFont:= oFont 

      //Lista Botoes de posicionamento do funcionario
      @ ( ( aObjSize[6,1] ) +17 ) , ( ( aObjSize[6,2] )+08.96) BUTTON oBtnPgPrev  PROMPT OemToAnsi("<<") SIZE 021.5,009 DESIGN ACTION BNGP60Mov(bRetrocAll) OF oDlg PIXEL
      @ ( ( aObjSize[6,1] ) +17 ) , ( ( aObjSize[6,2] )+29.96)  BUTTON oBtnPrev   PROMPT OemToAnsi("<")  SIZE 021.5,009 DESIGN ACTION BNGP60Mov(bRetrocOne) OF oDlg PIXEL
      @ ( ( aObjSize[6,1] ) +17 ) , ( ( aObjSize[6,2] )+50.96)  BUTTON oBntNext   PROMPT OemToAnsi(">")  SIZE 021.5,009 DESIGN ACTION BNGP60Mov(bAvancaOne) OF oDlg PIXEL
      @ ( ( aObjSize[6,1] ) +17 ) , ( ( aObjSize[6,2] )+71.96)  BUTTON oBtnPgNext PROMPT OemToAnsi(">>") SIZE 021.5,009 DESIGN ACTION BNGP60Mov(bAvancaALL) OF oDlg PIXEL

      AxPesqOrd("SRA",@aPesqIdx,,lSeeAll,@aPesqOrd)
      cPesqOrd := aPesqOrd[1]

      @ ((aObjSize[6,1])+17),((aObjSize[6,4])*0.22)       COMBOBOX oPesqCbx VAR cPesqOrd   ITEMS aPesqOrd SIZE 100,36  PIXEL OF oDlg ON CHANGE If(lAxPesqui,(DbSelectArea(cAliasPai),DbSetOrder(aPesqIdx[oPesqCbx:nAt][1]), MbrSetAllCols(cAliasPai,aIdxCol,,__oObjBrow),__oObjBrow:Refresh()),)
      @ ((aObjSize[6,1])+17),((aObjSize[6,4])*0.22 + 110) MSGET    oPesqGet VAR cPesqCampo SIZE 100,09    PIXEL OF oDlg 
      @ ((aObjSize[6,1])+17),((aObjSize[6,4])*0.22 + 220) BUTTON   "Ok"     SIZE 021.5,009 PIXEL OF oDlg  ACTION (AxPesqSeek("SRA",.F.,cPesqCampo,,aPesqIdx,oPesqCbx:nAt,lSeeAll,),Gp640Movimenta(bFica))

      //Pesquisar Competencia
      //@ ((aObjSize[6,1])+17),((aObjSize[6,4])/100*82)        MSGET    oFiltraGet   VAR cPesqFiltro   SIZE 040,09    PIXEL OF oDlg PICTURE "@R 99/9999"      VALID ( VAL(SubStr(cPesqFiltro,1,2)) > 0 .And. VAL(SubStr(cPesqFiltro,1,2)) < 13 )
      //@ ((aObjSize[6,1])+17),((aObjSize[6,4])/100*92)        BUTTON   "Ok"          SIZE 021.5,009    PIXEL OF oDlg ACTION ( fPosZVB(cPesqFiltro) )
   EndIf

   bSet15 := {|| nOpca:=If(nOpcx=5,2,1), If(oGetPai:TudoOk(), If(oGetFlh:TudoOk(), oDlg:End(), nOpca:= 0), nOpca:= 0)}
   bSet24 := {|| nOpca:= 0, oDlg:End() }
   
   //aButtons :=   {{ "EDIT"     ,{ ||U_FRGPER03() } ,"Impressao do Contrato","Contrato" },;
   //              {  "NOTE"     ,{ ||U_FRGPER04() } ,"Impressao do Demonstrativo","Demonstr" },;
   //              {  "BUDGETY"  ,{ ||U_FRGPER05() } ,"Impressao da Nota Promissoria","Promissoria" }}

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24, Nil, aButtons )

   If ( nOpca == 1 .And. nOpcX <> 2 ) .Or. nOpcx == 5
      fAuxGrava( cAliasPai , cCodFil , cCodMat , aVirtPai , aColRPai , nOpcx , .T. )
      fAuxGrava( cAliasFlh , cCodFil , cCodMat , aVirtFlh , aColRFlh , nOpcx , .F. )
   EndIf

End Sequence

RestArea( aOldAtu )
If nOpcX == 3
   MBrChgLoop(.F.)
EndIf   

Return( Nil )

/*
##################################################################################
##Programa    # QrysTop         |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function QrysTop()

#IFDEF TOP
   // Query Para ZVA
   aQueryPai    := Array( 1 )
   aQueryPai[1] := "ZVA_FILIAL = '" + cCodFil + "' AND ZVA_MAT = '" + cCodMat + "' AND D_E_L_E_T_ = ' '"

   // Query Para ZVB
   aQueryFlh    := Array( 1 )
   aQueryFlh[1] := "ZVB_FILIAL = '" + cCodFil + "' AND ZVB_MAT = '" + cCodMat + "' AND D_E_L_E_T_ = ' '"
#ENDIf

Return 

/*
##################################################################################
##Programa    # MontaEditaveis  |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function MontaEditaveis()

Local nX := 0

aGdAltPai := {}
aGdAltFlh := {}

For nX := 1 To nUsadoPai
    If (( aScan(aVirtPai,  aHeadPai[nX,02]) == 0 ) .And.         ;
       ( aScan(aVisuaPai,  aHeadPai[nX,02]) == 0 ) .And.          ;
       ( aScan(aNoCpoPai,  aHeadPai[nX,02]) == 0 ) .And.          ;
       ( aScan(aNAltPai,   aHeadPai[nX,02]) == 0 )                )
       aAdd( aGdAltPai, aHeadPai[nX,02] )
    EndIf
Next

For nX := 1 To nUsadoFlh
    If (( aScan( aVirtFlh,   aHeadFlh[nX,02]) == 0 ) .And.        ;
        ( aScan( aVisuaFlh,  aHeadFlh[nX,02]) == 0 ) .And.        ;
        ( aScan( aNoCpoFlh,  aHeadFlh[nX,02]) == 0 ) .And.        ;
        ( aScan( aNAltFlh,   aHeadFlh[nX,02]) == 0 )              )
        aAdd( aGdAltFlh, aHeadFlh[ nX , 02 ] )
    EndIf
Next nX

Return

/*
##################################################################################
##Programa    # MontaVirtuais   |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function MontaVirtuais(nOpcX)

 //Local nX:= 0.00

 /*/
 IF ( nOpcX <> 3 ) //Quando Nao for Inclusao
      lDaRefresh := .T.
    // descrição do meio para ZVA
    nPosMeio := GdFieldPos( "ZVA_MEIO"   , aHeadPai )
    nPosDesc := GdFieldPos( "ZVA_DESC"   , aHeadPai )
    For nX := 1 To Len( aColsPai )
       aColsPai[ nX , nPosDesc ] := fDesc( "SRN" , aColsPai[ nX , nPosMeio ] , "RN_DESC" )
    Next nX
 
    // DESCRICAO DO MEIO PARA O ZVB
    nPosMeio := GdFieldPos( "ZVB_MEIO"   , aHeadFlh )
    nPosDesc := GdFieldPos( "ZVB_DESC"   , aHeadFlh )
    For nX := 1 To Len( aColsFlh )
       aColsFlh[ nX , nPosDesc ] := fDesc( "SRN" , aColsFlh[ nX , nPosMeio ] , "RN_DESC" )
    Next nX
 EndIf
/*/

Return (Nil)

/*
##################################################################################
##Programa    # fCheckDel       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fCheckDel()

Local lRet       := .T.
Local aHeadAux   := oGetFlh:aHeader
Local nPosDatarq := GdFieldPos( "ZVB_DATARQ" , aHeadAux )
Local cMesAno    := Right(aCols[n,nPosDatarq],4) + Left(aCols[n,nPosDatarq],2)

If !Empty( cMesAno ) .And. U_fFolMes() > cMesAno
   Aviso("ATENCAO","Registro de Período já Fechado! Nao Pode Ser Excluido.",{"Voltar"})
   lRet := .F.
EndIf

Return( lRet )

/*
##################################################################################
##Programa    # MontaCols       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function MontaCols()  

Local nPosCodigo
Local nPosDatarq
Local nPosPeriod
Local nPosTipo
Local nPosDelete
Local nPosRecno

aColsPai:= GdMontaCols( @aHeadPai,        ; //01 -> Array com os Campos do Cabecalho da GetDados
                        @nUsadoPai,       ; //02 -> Numero de Campos em Uso
                        @aVirtPai,        ; //03 -> [@]Array com os Campos Virtuais
                        @aVisuaPai,       ; //04 -> [@]Array com os Campos Visuais
                        "ZVA",            ; //05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
                        aNoCpoPai,        ; //06 -> Opcional, Campos que nao Deverao constar no aHeader
                        @aColRPai,        ; //07 -> [@]Array unidimensional contendo os Recnos
                        "ZVA",            ; //08 -> Alias do Arquivo Pai
                        cSeekPai,         ; //09 -> Chave para o Posicionamento no Alias Filho
                        NIL,              ; //10 -> Bloco para condicao de Loop While
                        bSkip,            ; //11 -> Bloco para Skip no Loop While
                        NIL,              ; //12 -> Se Havera o Elemento de Delecao no aCols
                        NIL,              ; //13 -> Se cria variaveis Publicas
                        NIL,              ; //14 -> Se Sera considerado o Inicializador Padrao
                        NIL,              ; //15 -> Lado para o inicializador padrao
                        NIL,              ; //16 -> Opcional, Carregar Todos os Campos
                        NIL,              ; //17 -> Opcional, Nao Carregar os Campos Virtuais
                        aQueryPai,        ; //18 -> Opcional, Utilizacao de Query para Selecao de Dados
                        .F.,              ; //19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
                        .F.,              ; //20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
                        .T.,              ; //21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
                        NIL,              ; //22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
                        NIL,              ; //23 -> Verifica se Deve Checar se o campo eh usado
                        NIL,              ; //24 -> Verifica se Deve Checar o nivel do usuario
                        NIL,              ; //25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
                        NIL,              ; //26 -> [@]Array que contera as chaves conforme recnos
                        NIL,              ; //27 -> [@]Se devera efetuar o Lock dos Registros
                        NIL,              ; //28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
                        NIL,              ; //29 -> Numero maximo de Locks a ser efetuado
                        .F.               ) //30 -> Utiliza Numeracao na GhostCol

//ZVB->(dbSetOrder( 2 ))
aColsFlh:= GdMontaCols( @aHeadFlh,        ; 
                        @nUsadoFlh,       ; 
                        @aVirtFlh,        ; 
                        @aVisuaFlh,       ; 
                        cAliasFlh,        ; 
                        aNoCpoFlh,        ; 
                        @aColRFlh,        ; 
                        cAliasFlh,        ; 
                        cSeekFlh,         ; 
                        NIL,              ; 
                        bSkip,            ; 
                        NIL,              ; 
                        NIL,              ; 
                        NIL,              ; 
                        NIL,              ; 
                        NIL,              ; 
                        NIL,              ; 
                        aQueryFlh,        ; 
                        .F.,              ; 
                        .F.,              ; 
                        .T.               ) 

nPosPeriod := GdFieldPos( "ZVB_PERIOD", aHeadFlh )
nPosDatarq := GdFieldPos( "ZVB_DATARQ", aHeadFlh )
nPosCodigo := GdFieldPos( "ZVB_CODIGO", aHeadFlh )
nPosTipo   := GdFieldPos( "ZVB_TIPO"  , aHeadFlh )
nPosRecno  := GdFieldPos( "ZVB_REC_WT", aHeadFlh )
nPosDelete := GdFieldPos( "GDDELETED" , aHeadFlh )

// Ordena o Array do Último para o Primeiro
aSort(aColsFlh,,,{|x,y| If(x[nPosDatarq] == y[nPosDatarq], x[nPosPeriod]+x[nPosTipo]+x[nPosCodigo] < y[nPosPeriod]+y[nPosTipo]+y[nPosCodigo], x[nPosDatarq] > y[nPosDatarq]) }) 

// Recria o Array dos Recnos
aColRFlh := {}
Aeval(aColsFlh,{|x| Aadd(aColRFlh,x[nPosRecno])})

//Ajusta campos ZVB_DATARQ no Formato MMAAAA
If nPosDatarq > 0
   Aeval(aColsFlh,{|x| x[nPosDatarq] := Right(x[nPosDatarq],2) + Left(x[nPosDatarq],4)})
EndIf

// Deleta Linha do Historico Quando Nao Houver Registro Valido
If Len( aColsFlh ) == 1 .And. Empty( aColsFlh[1,nPosCodigo] )
   aColsFlh[1,nPosDelete] := .T.
EndIf

Return

/*
##################################################################################
##Programa    # BN01LinOk       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function BN01LinOk()

Local lRet     := .T.
Local nPosTipo := GdFieldPos( "ZVA_TIPO"   , aHeadPai )
Local nPosCod  := GdFieldPos( "ZVA_CODIGO" , aHeadPai )
Local nPosQde  := GdFieldPos( "ZVA_QDEDIA" , aHeadPai )
Local nPosDel  := GdFieldPos( "GDDELETED"  , aHeadPai )
Local nPosAnt  := 0
Local nPosAtu  := 0
Local nX

If aCols[n,nPosDel]
   Return( lRet )
EndIf

nPosAtu := n
nPosAnt := If(nPosAtu>1,(nPosAtu-1),1)

If lRet .And. nPosQde > 0
   If aCols[n,nPosQde] <= 0
      Aviso("ATENCAO","Quantidade de Vales por Dia Não Informado!",{"Retornar"})
      lRet := .F.
   EndIf
EndIf

If lRet .And. nPosCod > 0
    For nX := 1 To Len( aCols )
       If nX == n .Or. aCols[nX,nPosDel]
          Loop
       EndIf
 
       // Verifica Registros Duplicados
       If aCols[nX,nPosTipo] == aCols[n,nPosTipo] .And. aCols[nX,nPosCod] == aCols[n,nPosCod]
          Aviso("ATENCAO","Codigo ja Lancado para Este Funcionario",{"Retornar"})
          lRet := .F.
          Exit
       EndIf
   Next nX
EndIf

Return( lRet )

/*
##################################################################################
##Programa    # BN01TudOk       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function BN01TudOk()

Local lRet := .T.

Return( lRet )

/*
##################################################################################
##Programa    # BN02LinOk       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function BN02LinOk()

//Local nPosPer   := GdFieldPos( "ZVB_PERIOD" , aHeadFlh )
Local nPosDel   := GdFieldPos( "GDDELETED"  , aHeadFlh )
Local lRet      := .T.

If aCols[n,nPosDel]
   Return( lRet )
EndIf

//If aCols[n,nPosPer] == "1" .And. aCols[n,nPosCompl] > 0
//   Aviso("ATENCAO","Dias para Pedido Complementar Somente Pode Ser Lançado no Período Correspondente!",{"Retornar"})
//   lRet := .F.
//EndIf

Return( lRet )

/*
##################################################################################
##Programa    # BN02TudOk       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## 
*/

User Function BN02TudOk()

Local lRet := .T.

Return( lRet )

/*
##################################################################################
##Programa    # BNGP60Mov       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function BNGP60Mov( bFunc )

Eval(bFunc)

Return(.T.)

/*
##################################################################################
##Programa    # fAuxGrava       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fAuxGrava( cAlias , cCodFil , cCodMat , aVirtual , aRegAltera , nOpc , lPai )

Local aHeaderAux := Aclone( If( lPai, oGetPai:aHeader, oGetFlh:aHeader ) )
Local aColsAux   := Aclone( If( lPai, oGetPai:aCols,   oGetFlh:aCols   ) )
Local aColsAnt   := Aclone( If( lPai, aColAntPai,aColAntFlh ) )
Local cPrefixo   := ( PrefixoCpo( cAlias ) + "_" )
Local cCampo     := ""
Local lTudoIgual := .F.
Local nX         := 0
Local nY         := 0
Local nLenHeader := Len( aHeaderAux )
Local nLenCols   := Len( aColsAux )
Local nLenAlt    := Len( aRegAltera   )
Local nPosDel    := GdFieldPos( "GDDELETED" , aHeaderAux)
Local nPosDatarq

nLenCols := Len( aColsAux )

Begin Transaction 

If nOpc == 5  //Exclusao
   DelRecnos( cAlias , @aRegAltera )
   ( cAlias )->( EvalTrigger() )
Else //Inclusao ou Alteracao
   If !fCompArray( aColsAux , aColsAnt )

      //Ajusta campos ZVB_DATARQ no Formato AAAAMM
      If cAlias == "ZVB"      
          nPosDatarq := GdFieldPos( "ZVB_DATARQ", aHeaderAux )
          If nPosDatarq > 0
             Aeval(aColsAux,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
             Aeval(aColsAnt,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
          EndIf
      EndIf

      If nLenAlt > 0
         For nX := 1 To nLenAlt
             lTudoIgual := fCompArray( aColsAux[ nX ] , aColsAnt[nX] )
             If lTudoIgual .and. !( aColsAux[nX,nPosDel] )
                Loop
             EndIf
             ( cAlias )->( dbGoto( aRegAltera[nX] ) )
             ( cAlias )->( RecLock( cAlias , .F. , .T. ) )
             If ( aColsAux[nX,nPosDel] )
                (cAlias)->( dbDelete() )
             Else
                (cAlias)->(&(cPrefixo+"FILIAL")) := cCodFil
                (cAlias)->(&(cPrefixo+"MAT")) := cCodMat
                For nY := 1 To nLenHeader

                    //Obtem o Campo para Gravacao
                    cCampo := aHeaderAux[nY,2]

                    //Nao Grava Campo Virtual
                    If aScan(aVirtual,cCampo) # 0
                       Loop
                    EndIf
                     
                    (cAlias)->( &cCampo ) := aColsAux[nX,nY]
                                          
                Next nY           
             EndIf

             //Destrava o Registro
             ( cAlias )->( MsUnLock() )
         Next nX

         If ( nLenCols > nLenAlt ) // Se Trata de Inclusao de Itens
            fAuxGrInc( cAlias , cPrefixo , cCodFil , cCodMat , aVirtual , ( nLenAlt + 1 ), lPai )
         EndIf
      Else
         fAuxGrInc( cAlias , cPrefixo , cCodFil , cCodMat , aVirtual , 1, lPai )
      EndIf

      ( cAlias )->( EvalTrigger() )
   EndIf

EndIf

End Transaction

Return

/*
##################################################################################
##Programa    # fAuxGrInc       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fAuxGrInc( cAlias , cPrefixo , cCodFil , cCodMat , aVirtual , nIniciar, lPai )

Local aHeaderAux := Aclone( If( lPai, oGetPai:aHeader, oGetFlh:aHeader ) )
Local aColsAux   := Aclone( If( lPai, oGetPai:aCols,   oGetFlh:aCols   ) )
Local cCampo     := ""
Local nLenHeader := Len( aHeaderAux )
Local nLenCols   := Len( aColsAux )
Local nPosDel    := GdFieldPos( "GDDELETED", aHeaderAux )
Local nX         := 0
Local nY         := 0
Local nPosDatarq

If cAlias == "ZVB"
   nPosDatarq := GdFieldPos( "ZVB_DATARQ", aHeaderAux )
   If nPosDatarq > 0
      Aeval(aColsAux,{|x| x[nPosDatarq] := Right(x[nPosDatarq],4) + Left(x[nPosDatarq],2)})
   EndIf
EndIf

For nX := nIniciar To nLenCols

    If !( aColsAux[nX,nPosDel] )
       (cAlias)->( RecLock(cAlias,.T.) )
       (cAlias)->(&(cPrefixo+"FILIAL")) := cCodFil
       (cAlias)->(&(cPrefixo+"MAT"))    := cCodMat

       For nY := 1 To nLenHeader

           //Obtem o Campo para Gravacao
           cCampo := aHeaderAux[nY,2]

           //Nao Grava Campo Virtual
           If aScan(aVirtual,cCampo) # 0
              Loop
           EndIf

           (cAlias)->( &cCampo ) := aColsAux[nX,nY]

       Next nY
       //Destrava o Registro
       ( cAlias )->( MsUnLock() )
    EndIf

Next nX

Return


/*
##################################################################################
##Programa    # fGetDados       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function fGetDados(cAlias, nOpcX, cCodFil, cCodMat, aVirtual1, aColsRec1, aVirtual2, aColsRec2, lGravarAntes, lEntrada)

Default lEntrada    := .F.

// Antes de montar a tela, verifica se deseja gravar ... caso tenha tido alguma alteracao.
If lGravarAntes 
   MsAguarde( { || fAuxGrava( "ZVA" , cCodFil , cCodMat , aVirtual1 , aColsRec1 , nOpcx , .T. ),;
                   fAuxGrava( "ZVB" , cCodFil , cCodMat , aVirtual2 , aColsRec2 , nOpcx , .F. ) },;
                   OemToAnsi( "Gravando Registros..." ))
   //MsAguarde( { || fAuxGrava( "ZVA" , cCodFil , cCodMat , aVirtual1 , aColsRec1 , nOpcx , .T. ) },;
   //                OemToAnsi( "Gravando Registros..." ))
EndIf
   
cCodMat := SRA->RA_MAT

// Monta Query para a Selecao das Informacoes em GdMontaCols
QrysTop()

// Se esta entrando na tela, verifica se existe algum lancamento, independente do periodo, 
// para o funcionario selecionado. Se for inclusao, nao deve ter nenhum registro. Se for
// alteracao, deve ter pelo menos um registro. 
If lEntrada
   cKeySeek := ( cCodFil + cCodMat )

   // Monta array aColsPai e aColsFlh dos objetos
   MontaCols()

   If ( ( nOpcX == 3 ) .and. ( Len( aColsRec ) > 0 ) ) //Quando for Inclusao
      Help(" ",1,"A040CLANC")
      Break
   ElseIf ( nOpcX <> 3 ) .and. ( Len( aColsRec ) == 0 ) //Quando Nao for Inclusao
      Help(" ",1,"A040SLANC")
      Break
   EndIf
EndIf
   
cKeySeek := ( cCodFil + cCodMat )

//Monta os Detalhes
ZVA->(dbSetOrder( 1 ))

// Monta array aColsPai e aColsFlh dos objetos
MontaCols()
// monta campos virtuais
MontaVirtuais()
// carrega campos Editaveis
MontaEditaveis()

// Salva o acols antes da alteracao
aColAntPai   := aClone( aColsPai )
aColAntFlh := aClone( aColsFlh )

// atualiza a getdados
If !(oGetPai == nil)
   oGetPai:aCols := aClone(aColsPai)
   oGetPai:Refresh()
EndIf

If !(oGetFlh == nil)
   oGetFlh:aCols := aClone(aColsFlh)
   oGetFlh:Refresh()
EndIf

Return

/*
##################################################################################
##Programa    # Ver_SRA_EOF     |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Lançamento dos Benefícios                                       ##
##            #                                                                 ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
################################################################################## */
Static Function Ver_SRA_EOF()

Local lSkip:= .T.

If SRA->(Eof())
   lSkip       := .F.
   aColsPai    := {}
EndIf   

Return( lSkip )


/*
##################################################################################
##Programa    # fExistZv7       |Autor  | Adilson Silva      |Data | 19/08/2022 ##
##################################################################################
##Desc.       # Valida Existência do Benefício Informado                        ##
##            # Uso X3_VLDUSER: ZVA_TIPO e ZVB_TIPO                             ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fExistZv7(cTab)

Local nPosTipo := 0
Local lRet     := .T.

If cTab == "ZVA"
   nPosTipo := GdFieldPos( "ZVA_TIPO" , aHeadPai )
   lRet := ExistCpo('ZV7',aCols[n,nPosTipo]+M->ZVA_CODIGO)
ElseIf cTab == "ZVB"
   nPosTipo := GdFieldPos( "ZVB_TIPO" , aHeadFlh )
   lRet := ExistCpo('ZV7',aCols[n,nPosTipo]+M->ZVB_CODIGO)
EndIf

Return( lRet )

/*
##################################################################################
##Programa    # fZv7001         |Autor  | Adilson Silva      |Data | 22/08/2022 ##
##################################################################################
##Desc.       # Filtro para Consulta Padrão ZV7001                              ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fZv7001()

Local nPosTipo := GdFieldPos( "ZVA_TIPO", aHeadPai )
Local cRet     := ""

If !Empty(aCols[n,nPosTipo])
   cRet := 'ZV7->ZV7_TIPO == "' + aCols[n,nPosTipo] + '"'
EndIf

Return( cRet )

/*
##################################################################################
##Programa    # fZvaGat01       |Autor  | Adilson Silva      |Data | 22/08/2022 ##
##################################################################################
##Desc.       # Gatilho Para Preencher o Campo ZVA_DESC                         ##
##            #                                                                 ##
##            #                                                                 ##
##################################################################################
##Uso         # MP12                                                            ##
##################################################################################
*/

User Function fZvaGat01()

Local nPosTipo := GdFieldPos( "ZVA_TIPO",   aHeadPai )
Local nPosCod  := GdFieldPos( "ZVA_CODIGO", aHeadPai )
Local cRet     := "Nao Cadastrado"

ZV7->(dbSetOrder( 1 ))
If ZV7->(dbSeek( xFilial("ZV7",cFilAnt) + aCols[n,nPosTipo] + aCols[n,nPosCod] ))
   cRet := ZV7->ZV7_DESC
EndIf

Return( cRet )
