//{HT} ================================================================================
//{HT} 000021 = User Function CIAPHT
//{HT} 000108 = Static Function SDTroca( nIt, nNum )
//{HT} 000111 = Static Function Importa
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE POS_MARCA   01
#DEFINE POS_NOTA    02
#DEFINE POS_SERIE   03
#DEFINE POS_DTDIGIT 04
#DEFINE POS_DTEMISS 05
#DEFINE POS_VALICM  06
#DEFINE POS_CODMERC 07
#DEFINE POS_DESMERC 08
#DEFINE POS_CODFORN 09
#DEFINE POS_DESFORN 10
#DEFINE POS_ITEM    11
User Function CIAPHT
   //=====================================================//
   //NOMEAR: PR_CIAP.PRW
   //NOMEFU: CIAP
   //INICIO: 03/11/2016
   //APL001: Importa itens das notas fiscais para CIAP - PEDIDO POR MARTIELE/ELTON 07/11/16
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cPerg :="IMP_CIAPHT"
   Private aPerg :={}
   Private aList :={}
   Private oOk    := Loadbitmap( GetResources(), 'LBOK' )
   Private oNo    := Loadbitmap( GetResources(), 'LBNO' )
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Do Dia .....?" , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","",0 })
   aAdd( aPerg , { "02", "Ate o Dia...?" , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0 })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  ,  X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_DEF01   WITH APERG[nn,09],;
         X1_DEF02   WITH APERG[nn,10], X1_DEF03   WITH APERG[nn,11],;
         X1_PRESEL  WITH APERG[nn,12]
         MsUnlock()
      End
   Next
   if !Pergunte( cPerg, .T. )
      return .t.
   endif
   cQuery:="SELECT D1_QUANT, D1_FILIAL, D1_EMISSAO, D1_DTDIGIT, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA , "
   cQuery+=" D1_ITEM, D1_COD, B1_DESC, D1_VALICM, D1_ICMSRET, D1_ICMSCOM, D1_CF, A2_NOME"
   cQuery+=" FROM SD1010 D1 "
   cQuery+=" INNER JOIN SB1010 B1 ON (D1_FILIAL=B1_FILIAL AND D1_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
   cQuery+=" INNER JOIN SA2010 A2 ON (D1_FORNECE=A2_COD AND A2.D_E_L_E_T_=' ')"
   cQuery+=" WHERE D1_FILIAL='21'"
   cQuery+=" AND D1.D_E_L_E_T_=' '"
   cQuery+=" AND ((D1_CF IN ('1551','2551','2406') AND ((D1_VALICM+D1_ICMSRET+D1_ICMSCOM)>0))"
   cQuery+="     OR D1_CF='1406')"
   cQuery+=" AND D1_DTDIGIT>='"+dtos(MV_PAR01)+"'"
   cQuery+=" AND D1_DTDIGIT<='"+dtos(MV_PAR02)+"'"
   cQuery+=" ORDER BY D1_DTDIGIT, D1_DOC, D1_COD"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"XCIAP",.F.,.T.)
   do while !eof()//1        2             3                4                  5                  6                 7             8                9                 10              11
      aadd(aList,{.F.,xCiap->d1_doc, xCiap->d1_serie, xCiap->d1_dtdigit, xCiap->d1_emissao, xCiap->d1_valicm, xCiap->d1_cod, xCiap->b1_desc, xCiap->d1_fornece, xCiap->a2_nome, xCiap->d1_item})
      dbskip()
   enddo
   DBSELECTAREA("XCIAP")
   dbclosearea()
   SetPrvt("oFont1","oDlg1","oSay1","oSay2","oSay3","oSay4","oLBox1","oGet1","oGet2","oBtn1","oBtn2","oBtn3")
   oFont1   := TFont():New( "MS Sans Serif",0,-21,,.T.,0,,700,.F.,.F.,,,,,, )
   oDlg1    := MSDialog():New( 040,248,550,1177,"Importação Para CIAP-CIAPHT",,,.F.,,,,,,.T.,,,.T. )
   oSay3    := TSay():New( 004,008,{||"Importação de Registros Para CIAP"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,188,016)
   oSay4    := TSay():New( 024,008,{||"Marque os Registros que deverão ser incluidos no CIAP"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,152,008)
   //-----------------------------------------
   @ 30,00  ListBox oList ;
   Fields Header  ' ','Nota','Serie','DtDigit','DtEmiss','ValIcm','CodMerc','DesMerc','CodForn','NomForn','Item';
   Size 483, 200 Pixel Of oDlg1 ;
   On dblClick( aList := SDTroca( oList:nAt, 3 ), oList:Refresh() )
   //largura, altura
   oList:SetArray( aList )
   oList:bLine := { || { If( aList[ oList:nAt, POS_MARCA ], oOk, oNo ), ;
   aList[ oList:nAt, POS_NOTA ],;
   aList[ oList:nAt, POS_SERIE],;
   STOD(aList[ oList:nAt, POS_DTDIGIT]),;
   STOD(aList[ oList:nAt, POS_DTEMISS]),;
   Transform( aList[ oList:nAt, POS_VALICM], "@E 999,999.99" ),;
   aList[ oList:nAt, POS_CODMERC ],;
   aList[ oList:nAt, POS_DESMERC ],;
   aList[ oList:nAt, POS_CODFORN ],;
   aList[ oList:nAt, POS_DESFORN ],;
   aList[ oList:nAt, POS_ITEM    ] } }
   //----------------------------------------
   oBtn2      := TButton():New( 240,132,"IMPORTA" ,oDlg1,{||importa()},085,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 240,296,"FECHA"  ,oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
Return
Static Function SDTroca( nIt, nNum )
   aList[ nIt, POS_MARCA ] := !aList[ nIt, POS_MARCA ]
Return( aList )
Static Function Importa
   vFilial  :=xFilial("SD1")
   vdtiniut :=ctod('31/12/2017')
   iniciap :=''
   fimciap :=''
   for i:=1 to len(aList)
      if aList[i][1]
         dbselectarea("SD1")
         dbsetorder(1) //filial+doc+serie+fornece+loja+cod+item
         dbSeek(vFilial+aList[i][POS_NOTA]+alist[i][POS_SERIE]+aList[i][POS_CODFORN]+'01'+aList[i][POS_CODMERC]+aList[i][POS_ITEM])
         vF9Codigo := GetSXENum("SF9","F9_CODIGO")
         confirmSx8()
         if empty(iniciap)
            iniciap:=vF9Codigo
         endif
         fimciap:=vF9Codigo
         reclock("SF9",.T.)
         sf9->f9_filial :=vFilial
         sf9->f9_codigo :=vF9Codigo
         sf9->f9_descri :=aList[i][POS_DESMERC]
         sf9->f9_fornece:=aList[i][POS_CODFORN]
         sf9->f9_lojafor:='01'
         sf9->f9_docnfe :=aList[i][POS_NOTA]
         sf9->f9_sernfe :=alist[i][POS_SERIE]
         sf9->f9_itemnf2:=aList[i][POS_ITEM]
         sf9->f9_proprio:='N'
         sf9->f9_rotina :='MATA905'
         sf9->f9_baixapr:='0'
         sf9->f9_nlre :=0
         sf9->f9_flre :=0
         sf9->f9_dtentne:=stod(aList[i][POS_DTDIGIT])
         sf9->f9_dtemine:=stod(aList[i][POS_DTEMISS])
         sf9->f9_valicms:=SD1->D1_VALICM+SD1->D1_ICMSRET+SD1->D1_ICMSCOM
         sf9->f9_cfoent :=sd1->d1_cf
         sf9->f9_valupf :=11.5241
         sf9->f9_vidutil:=120
         sf9->f9_prod :=aList[i][POS_CODMERC]
         sf9->f9_cc  :='3'
         sf9->f9_pl  :=sd1->d1_conta
         sf9->f9_tipo :='03'
         sf9->f9_icmsst :=sd1->d1_icmsret
         sf9->f9_difaliq:=sd1->d1_icmscom
         sf9->f9_dtiniut:=vdtiniut
         msunlock()
      endif
   next
   alert('Importados CIAP '+iniciap+' até '+fimCiap)
   oDlg1:End()
Return
//*****************************************************************************