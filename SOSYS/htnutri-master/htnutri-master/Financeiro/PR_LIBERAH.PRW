//{HT} ================================================================================
//{HT} 000017 = User Function F580BH()
//{HT} 000168 = Static Function SDTroca( nIt, nNum )
//{HT} 000210 = User Function FiltraComb( acombo, cCombo )
//{HT} ================================================================================
#Include "Protheus.ch"
#DEFINE POS_MARCADO  01
#DEFINE POS_E2_PREFIXO 02
#DEFINE POS_E2_NUM  03
#DEFINE POS_E2_PARCELA 04
#DEFINE POS_E2_TIPO  05
#DEFINE POS_E2_FORNECE 06
#DEFINE POS_A2_NOME  07
#DEFINE POS_E2_SALDO 08
#DEFINE POS_E2_EMISSAO 09
#DEFINE POS_E2_VENCREA 10
User Function F580BH()
   //=====================================================//
   //NOMEAR: F580BH.PRW
   //NOMEFU: F580BH()
   //INICIO: 12/05/15
   //APL001: liberação de pagamentos personalizado      ¾
   //CHM001: PE_F580ADDB
   //DEP001:
   //PAR001:
   //ALT001: com todas as funcionalidades para o homero
   //=====================================================//
   Local nOpc
   Local oDlg1
   Local oDlg2
   Local oCombo
   Local cQuery    := ""
   Local lOk         := Pergunte( "FIN580", .T. )
   Private oList
   Private oTitSel
   Private oValComp
   Private oOk        := Loadbitmap( GetResources(), 'LBOK' )
   Private oNo        := Loadbitmap( GetResources(), 'LBNO' )
   Private nValSel   := 0
   Private nTitSel  := 0
   Private nSaldSel  := 0
   Private alist    := {}
   Private aCombo   := { "Prefixo + Nro Titulo + Parcela",;
   "Nro Titulo",;
   "Fornecedor + Vencimento",;
   "Emissao",;
   "Vencimento + Fornece + Titulo",;
   "Valor" }
   // Sempre que for incluido um campo para uma ordenacao, esse campo deve estar na tela e representado por uma posicao
   // dentro do array ( aList ), TEM QUE SER ASSIM para que a rotina que monta a ordenacao do array funcione corretamente ( FiltraComb() )
   Private aComboPos  := { { "Prefixo + Nro Titulo + Parcela" , { POS_E2_PREFIXO, POS_E2_NUM, POS_E2_PARCELA, POS_E2_VENCREA }},;
   { "Nro Titulo"        , { POS_E2_NUM }},;
   { "Fornecedor + Vencimento"        , { POS_E2_FORNECE, POS_E2_VENCREA }},;
   { "Emissao"        , { POS_E2_EMISSAO }},;
   { "Vencimento + Fornece + Titulo"       , { POS_E2_VENCREA, POS_E2_FORNECE, POS_E2_NUM }},;
   { "Valor"       , { POS_E2_SALDO }} }
   Private cCombo   := aCombo[1]
   u_ponto("F580B1")
   If !lOk
      Return .T.
   Endif
   cQuery := "SELECT SE2.E2_PREFIXO "
   cQuery += "   , SE2.E2_NUM "
   cQuery += "     , SE2.E2_PARCELA "
   cQuery += "     , SE2.E2_TIPO "
   cQuery += "     , SE2.E2_FORNECE "
   cQuery += "     , SA2.A2_NOME "
   cQuery += "     , SE2.E2_SALDO, SE2.E2_ACRESC, SE2.E2_DECRESC "   // ERA VALOR
   cQuery += "     , SE2.E2_EMISSAO "
   cQuery += "     , SE2.E2_VENCREA "
   cQuery += "  FROM " + RetSqlName("SE2") + " SE2 "
   cQuery += "     , " + RetSqlName("SA2") + " SA2 "
   cQuery += " WHERE SE2.D_E_L_E_T_  = ' ' "
   cQuery += "   AND SA2.D_E_L_E_T_  = ' ' "
   cQuery += "   AND SE2.E2_FORNECE     = SA2.A2_COD "
   cQuery += "   AND SE2.E2_FILIAL   = '"+xFilial("SE2")+"'"
   cQuery += "   AND (SE2.E2_FORNECE >='"+mv_par01+"' AND SE2.E2_FORNECE <='"+mv_par02+"'"
   cQuery += "   AND SE2.E2_PORTADO  >='"+mv_par03+"' AND SE2.E2_PORTADO <='"+mv_par04+"'"
   cQuery += "   AND SE2.E2_VENCTO   >='"+DTOS(mv_par05)+"'"
   cQuery += "   AND SE2.E2_VENCTO   <='"+Dtos(mv_par06)+"'"
   cQuery += "   AND SE2.E2_SALDO    >="+ALLTRIM(STR(mv_par07,17,2))
   cQuery += "   AND SE2.E2_SALDO    <="+ALLTRIM(STR(mv_par08,17,2))
   cQuery += "   AND SE2.E2_TIPO     >='"+mv_par09+"' AND SE2.E2_TIPO <='"+mv_par10+"'"
   cQuery += "   AND SE2.E2_TIPO NOT IN " + FormatIn(MVABATIM,"|")
   cQuery += "   AND SE2.E2_SALDO>0)"
   cQuery += "   AND ((SE2.E2_DATALIB ='"+dtos(ctod(""))+"')"
   cQuery += "    OR (SE2.E2_SALDO + SE2.E2_SDACRES - SE2.E2_SDDECRE <= "+ALLTRIM(STR(GetMv('MV_VLMINPG'),17,2))
   cQuery += "   AND SE2.E2_SALDO > 0"
   cQuery += "   AND SE2.E2_DATALIB = '"+dTos(ctod(""))+"'))"
   cQuery += " ORDER BY SE2.E2_PREFIXO, SE2.E2_NUM, SE2.E2_PARCELA, SE2.E2_VENCREA"
   cQuery := ChangeQuery(cQuery)
   //Memowrit( "C:\TEMP\PE_F580ADDB.sql", cQuery )
   DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TIT",.F.,.T.)
   DBSELECTAREA("TIT")
   DBGOTOP("TIF")
   WHILE !EOF("TIT")
      //Caso a opcao de ja trazer marcado esteja com o SIM, soma o total dos titulos selecionados
      IF MV_PAR11 = 1
         nTitSel++
         nValSel += E2_SALDO   // VALOR
      EndIf
      aAdd( aList, { IF( MV_PAR11 = 1, .T., .F. ),; //01 POS_MARCADO
      E2_PREFIXO,;         //02
      E2_NUM,;         //03
      E2_PARCELA,;             //04
      E2_TIPO,;                //05
      E2_FORNECE,;             //06
      left(A2_NOME,30),;        //07
      E2_SALDO+E2_ACRESC-E2_DECRESC,;               //08
      STOD( E2_EMISSAO),;     //09
      STOD( E2_VENCREA ) })    //10
      DBSKIP()
   ENDDO
   dbselectarea("TIT")
   DbCloseArea()
   If Len( aList ) <= 0
      Help(" ",1,"INDVAZIO")
      Return
   EndIf
   // altura, largura
   Define MSDialog oDlg Title 'Liberação dos Pagamentos - Personalizado-F580BH' From 0,0 To 600,960 Of oMainWnd Pixel
   @ 30,010 BUTTON "Seleciona Todos"                 SIZE 50,18 ACTION ( SDTroca( oList:nAt, 1 ) ) OF oDlg PIXEL
   @ 50,010 BUTTON "Inverte Seleção"                 SIZE 50,18 ACTION ( SDTroca( oList:nAt, 2 ) ) OF oDlg PIXEL
   @ 32,100 SAY    "Valor Selecionado"                 SIZE 90,10 OF oDlg PIXEL
   @ 30,150 MSGET  oValComp VAR nValSel   PICTURE "@E 9999,999,999.99" WHEN .F.  SIZE 70,10 OF oDlg PIXEL
   @ 52,100 SAY    "Titulos Selecionados"               SIZE 90,10 OF oDlg PIXEL
   @ 50,150 MSGET  oTitSel VAR nTitSel   PICTURE "@E 9999,999,999"    WHEN .F.  SIZE 70,10 OF oDlg PIXEL
   @ 32,250 SAY    "Ordenar por"                   SIZE 90,10 OF oDlg PIXEL
   @ 30,290 MSCOMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 83 ,50 OF oDlg PIXEL VALID U_FiltraComb( aList, cCombo )
   @ 75,00  ListBox oList ;
   Fields Header  '  ','Prefixo', 'No. Titulo', 'Parcela', 'Tipo' , 'Fornecedor', 'Nome Fornece', 'Vlr. Titulo', 'Dt. Emissao', 'Vencimento','';
   Size 483, 200 Pixel Of oDlg ;
   On dblClick( aList := SDTroca( oList:nAt, 3 ), oList:Refresh() )
   //largura, altura
   oList:SetArray( aList )
   oList:bLine := { || { If( aList[ oList:nAt, POS_MARCADO ], oOk, oNo ), ;
   aList[ oList:nAt, POS_E2_PREFIXO ],;
   aList[ oList:nAt, POS_E2_NUM ],;
   aList[ oList:nAt, POS_E2_PARCELA ],;
   aList[ oList:nAt, POS_E2_TIPO ],;
   aList[ oList:nAt, POS_E2_FORNECE ],;
   aList[ oList:nAt, POS_A2_NOME ],;
   Transform( aList[ oList:nAt, POS_E2_SALDO ], "@E 9,999,999.99" ),;
   aList[ oList:nAt, POS_E2_EMISSAO ],;
   aList[ oList:nAt, POS_E2_VENCREA ],;
   "" } }
   Activate MsDialog oDlg On Init EnchoiceBar( oDlg, {||( nOpc := 1, oDlg:End() )}, {||( nOpc := 0, oDlg:End() )},, ) Centered
   If nOpc <> 1
      Return
   EndIf
   DbSelectArea("SE2")
   DbSetOrder(1)
   Begin Transaction
      For nList := 1 To Len( aList )
         If aList[ nList, POS_MARCADO ]
            If DbSeek(xFilial("SE2") + aList[ nList, POS_E2_PREFIXO ] + aList[ nList, POS_E2_NUM ] + aList[ nList, POS_E2_PARCELA ] +;
               aList[ nList, POS_E2_TIPO ] + aList[ nList, POS_E2_FORNECE ] , .F.)
               RecLock("SE2")
               SE2->E2_DATALIB := dDataBase
               SE2->E2_USUALIB   := Subs(cUsuario,7,15)
               MsUnlock()
            EndIf
         EndIf
      Next
   End Transaction
Return
Static Function SDTroca( nIt, nNum )
   //=====================================================//
   //NOMEAR: F580B1.PRW
   //NOMEFU: SDTROCA( NIT,
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nT := 0
   // Seleciona todos ou inverte a selecao
   If nNum <> 3
      nTitSel := 0
      nValSel := 0
      For nT := 1 to Len( aList )
         // Seleciona todos
         If nNum = 1
            aList[ nT, POS_MARCADO ] := .T.
         Else // Inverte a selecao
            aList[ nT, POS_MARCADO ] := !aList[ nT, POS_MARCADO ]
         EndIf
         If aList[ nT, POS_MARCADO ]
            nTitSel++
            nValSel += aList[ nT, POS_E2_SALDO ]
         EndIf
      Next
   Else
      //Este vai selecionando conforme o titulo posicionado
      aList[ nIt, POS_MARCADO ] := !aList[ nIt, POS_MARCADO ]
      If aList[ nIt, POS_MARCADO ]
         nTitSel++
         nValSel += aList[ nIt, POS_E2_SALDO ]
      Else
         nTitSel--
         nValSel -= aList[ nIt, POS_E2_SALDO ]
      Endif
   EndIf
   ObjectMethod( oValComp, "Refresh()" )
   ObjectMethod( oTitSel, "Refresh()" )
Return( aList )
User Function FiltraComb( acombo, cCombo )
   //=====================================================//
   //NOMEAR: F580B1.PRW
   //NOMEFU: FILTRACOMB( ACOM
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nCombo := POS_E2_PREFIXO
   Local cFiltra := ""
   Local cOpcoesX := ""
   Local cOpcoesY := ""
   Local cFiltra  := ""
   Local nPos  := 0
   // Busca em que linha do array foi selecionado
   nCombo := aScan( aComboPos, { |x| x[1] == cCombo } )
   // Primeiro, verifica se a ordem selecionada tem mais de uma opcao
   // 9 e 10 sao datas
   If At( "+", cCombo ) > 0
      cOpcoesX := ""
      cOpcoesY := ""
      // Monta uma string com as opcoes
      For nPos := 1 To Len( aComboPos[ nCombo ] )
         cOpcoesX += " x[ " + cValToChar( aComboPos[ nCombo, 2, nPos ] ) + " ] +"
         cOpcoesY += " y[ " + cValToChar( aComboPos[ nCombo, 2, nPos ] ) + " ] +"
      Next
      cOpcoesX := SubStr( cOpcoesX, 1, Len( cOpcoesX )-1 )
      cOpcoesY := SubStr( cOpcoesY, 1, Len( cOpcoesY )-1 )
      cFiltra := "{ |x,y| " + cOpcoesX + " < " + cOpcoesY + " }"
   Else
      // So tem uma opcao para o filtro
      If nCombo > 0
         nCombo := aComboPos[ nCombo, 2, 1 ]
      EndIf
      cFiltra := "{ |x,y| x[ " + cValToChar( nCombo ) + " ] < y[ " + cValToChar( nCombo ) + " ] }"
   EndIf
   cFiltra:=strtran(cFiltra, "x[ 9 ]" ,"dtos(x[9])" )
   cFiltra:=strtran(cFiltra, "x[ 10 ]" ,"dtos(x[10])" )
   cFiltra:=strtran(cFiltra, "y[ 9 ]" ,"dtos(y[9])" )
   cFiltra:=strtran(cFiltra, "y[ 10 ]" ,"dtos(y[10])" )
   // Agora ordena
   aSort( aList,,,&cFiltra )
   // Atualiza a variavel com a nova opcao escolhida
   cCombo := aCombo[ nCombo ]
   oList:SetArray( aList )
   oList:bLine := { || { If( aList[ oList:nAt, POS_MARCADO ], oOk, oNo ), ;
   aList[ oList:nAt, POS_E2_PREFIXO ],;
   aList[ oList:nAt, POS_E2_NUM ],;
   aList[ oList:nAt, POS_E2_PARCELA ],;
   aList[ oList:nAt, POS_E2_TIPO ],;
   aList[ oList:nAt, POS_E2_FORNECE ],;
   aList[ oList:nAt, POS_A2_NOME ],;
   Transform( aList[ oList:nAt, POS_E2_SALDO ], "@E 9,999,999.99" ),;
   aList[ oList:nAt, POS_E2_EMISSAO ],;
   aList[ oList:nAt, POS_E2_VENCREA ],;
   "" } }
   oList:GoTop()
   oList:Refresh()
Return
