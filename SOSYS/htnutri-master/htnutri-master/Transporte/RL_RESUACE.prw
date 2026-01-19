//{HT} ================================================================================
//{HT} 000007 = User Function RESUACE
//{HT} 000060 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000219 = Static Function ValidPerg()
//{HT} ================================================================================
#INCLUDE "protheus.ch"
User Function RESUACE
   //=====================================================//
   //NOMEAR: RESUACE.PRW
   //NOMEFU: RESUACE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1         := "Resumo e acertos de viagem"
   Local cDesc2         := ""
   Local cDesc3         := "Resumo de Acertos"
   Local cPict          := ""
   Local titulo        := "Resumo de Acertos"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "RESUACE"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private cperg   := "RESUACE   "
   Private wnrel       := "RESUACE"
   Private cString   := ""
   ValidPerg()
   Pergunte(cPerg)
   MV_PAR07:=ALLTRIM(UPPER(MV_PAR07))
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//------------------------
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: RESUACE.PRW
   //NOMEFU: RUNREPORT(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   // SELECIONA ACERTOS
   cqr:="SELECT ZFA_FILIAL, ZFA_NUM, ZFA_DATA, ZFA_CODMOT, ZFA_DESMOT, ZFA_PLACA1, ZFA_COMVLR, ZFA_COMVL2, ZFA_ODOFIM-ZFA_ODOINI AS KM"
   cqr+=" FROM ZFA010 ZFA"
   cqr+=" WHERE ZFA.D_E_L_E_T_<>'*'"
   cqr+=" AND ZFA_DATA>='"+dtos(mv_par01)+"'"
   cqr+=" AND ZFA_DATA<='"+dtos(mv_par02)+"'"
   cqr+=" AND ZFA_FILIAL='"+xFilial("ZFA")+"'"
   if !empty(mv_par03)
      cqr+=" AND ZFA_PLACA1='"+mv_par03+"'"
   endif
   if !empty(mv_par04)
      cqr+=" AND ZFA_CODMOT='"+mv_par04+"'"
   endif
   IF MV_PAR06==1
      cqr+=" ORDER BY ZFA_DATA, ZFA_NUM"
   ELSE
      cqr+=" ORDER BY ZFA_DESMOT, ZFA_NUM"
   ENDIF
   cQuery := ChangeQuery(cQr)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.T.)
   DBGOTOP()
   aLinha :={}
   if mv_par05==0
      mv_par05:=2
   endif
   if mv_par05==1 .and. mv_par06==0
      mv_par06:=1
   endif
   controle :=""
   DO WHILE !EOF()
      if mv_par05==1 // agrupar
         if   mv_par06==1 .and. controle<>tmp->zfa_data  // data
            controle :=tmp->zfa_data                     // U  Y  Z
            aadd(aLinha,{tmp->zfa_data,space(15), SPACE(7), 0, 0, 0, 0, 0,0})
            pos:=len(aLinha)
         elseif  mv_par06==2 .and. controle<>tmp->zfa_codmot // motorista
            controle :=tmp->zfa_codmot
            aadd(aLinha,{space(8),left(tmp->zfa_desmot,15), SPACE(7), 0, 0, 0, 0, 0,0})
            pos:=len(aLinha)
         elseif mv_par06==3 .and. controle<>tmp->zfa_placa1   // placa
            controle :=tmp->zfa_placa1
            aadd(aLinha,{space(8),space(15), tmp->zfa_placa1, 0, 0, 0, 0, 0,0})
            pos:=len(aLinha)
         endif
      else
         aadd(aLinha,{tmp->zfa_data,left(tmp->zfa_desmot,15), tmp->zfa_placa1, 0, 0, 0, 0, 0,0})
         pos:=len(aLinha)
      endif
      aLinha[pos][9]+=tmp->km
      // COLETA RECEITAS
      dbselectarea("ZFB")
      DBOrderNickname("ZFB01")
      dbseek(TMP->ZFA_FILIAL+TMP->ZFA_NUM)
      DO WHILE !EOF() .AND. ((TMP->ZFA_FILIAL+TMP->ZFA_NUM)==(ZFB->ZFB_FILIAL+ZFB->ZFB_NUMERO))
         if zfb->zfb_serie=="0"   // era "U" ate 10/07/12 - machado
            aLinha[pos][4]+=zfb->zfb_valfre
         elseif zfb->zfb_serie=="Y"
            aLinha[pos][5]+=zfb->zfb_valfre
         elseif zfb->zfb_serie=="Z"
            aLinha[pos][6]+=zfb->zfb_valfre
         endif
         aLinha[pos][7]+=zfb->zfb_valfre
         dbskip()
      ENDDO
      // COLETA DESPESAS
      aLinha[pos][8]:=TMP->ZFA_COMVLR+TMP->ZFA_COMVL2
      dbselectarea("ZFC")
      DBOrderNickname("ZFC01")
      dbseek(TMP->ZFA_FILIAL+TMP->ZFA_NUM)
      DO WHILE !EOF() .AND. ((TMP->ZFA_FILIAL+TMP->ZFA_NUM)==(ZFC->ZFC_FILIAL+ZFC->ZFC_NUMERO))
         aLinha[pos][8]+=ZFC->ZFC_VALOR
         DBSKIP()
      ENDDO
      DBSELECTAREA("TMP")
      DBSKIP()
   ENDDO
   //       2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
   // 4567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   //        | -----------Identificacao---------- | ---------------Receitas----------------- | --------------Fechamento---------------- | --------------Acumuladores-------------- |---KM----|
   //        | Data      Motorista        Placa   | Frete U       Frete Y       Frete Z      | Receita       Despesa       Liquido      | Receita       Despesa       Liquido      |         |
   //        | 88/88/88  123456789012345  1234567 | 9,999,999.99  9,999,999.99  9,999,999.99 | 9,999,999.99  9,999,999.99  9,999,999.99 | 9,999,999.99  9,999,999.99  9,999,999.99 | 999.999 |
   DBSELECTAREA("TMP")
   DBCLOSEAREA()
   cabec1:="RESUMO DE ACERTOS - DE : "+DTOC(MV_PAR01)+" ATÉ : "+DTOC(MV_PAR02)
   nacr:=0
   nacd:=0
   nacl:=0
   toty:=0
   totu:=0
   totz:=0
   totk:=0
   FOR E:=1 TO LEN(aLinha)
      If nLin > 60
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
         @nlin,021 psay "| -----------Identificacao---------- | ---------------Receitas----------------- | --------------Fechamento---------------- | --------------Acumuladores-------------- |------------|" ; nlin+=1
         @nlin,021 psay "| Data      Motorista        Placa   | CTRC [0]      Retor[Y]      Propr[Z]     | Receita       Despesa       Liquido      | Receita       Despesa       Liquido      |-----KM-----|" ; nlin+=1
         @nlin,021 psay replicate("-",179)+"|"
         nlin+=1
      Endif
      @nlin,021 psay "|"
      @nlin,023 psay stod(aLinha[e][1])
      @nlin,033 psay alinha[e][2]+"  "+alinha[e][3]+" |"
      @nlin,060 psay alinha[e][4] picture "@E 9,999,999.99"
      @nlin,074 psay alinha[e][5] picture "@E 9,999,999.99"
      @nlin,088 psay alinha[e][6] picture "@E 9,999,999.99"
      totu+=alinha[e][4]
      toty+=alinha[e][5]
      totz+=alinha[e][6]
      totk+=alinha[e][9]
      @nlin,101 psay "|"
      @nlin,103 psay alinha[e][7] picture "@E 9,999,999.99"
      @nlin,117 psay alinha[e][8] picture "@E 9,999,999.99"
      fliq:=alinha[e][7]-alinha[e][8]
      @nlin,131 psay fliq    picture "@E 9,999,999.99"
      @nlin,144 psay "|"
      nacr+=alinha[e][7]
      nacd+=alinha[e][8]
      nacl+=fliq
      @nlin,146 psay nacr  picture "@E 9,999,999.99"
      @nlin,160 psay nacd  picture "@E 9,999,999.99"
      @nlin,174 psay nacl  picture "@E 9,999,999.99"
      @nlin,187 psay "|"
      @nlin,189 psay alinha[e][9] picture "99,999,999"  // hermes pediu em 11/01/17
      @nlin,200 psay "|"
      nLin := nLin + 1
   next
   @nlin,021 psay "|"
   @nlin,023 psay "TOTAIS  --->"
   @nlin,058 psay "|"
   @nlin,060 psay TOTU picture "@E 9,999,999.99"
   @nlin,074 psay TOTY picture "@E 9,999,999.99"
   @nlin,088 psay TOTZ picture "@E 9,999,999.99"
   @nlin,101 psay "|"
   @nlin,103 psay REPLICATE("-",83)
   @nlin,187 psay "|"
   @nlin,189 psay TOTK picture "@E 99,999,999"
   @nlin,200 psay "|"
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//-----------------------------
Static Function ValidPerg()
   //=====================================================//
   //NOMEAR: RESUACE.PRW
   //NOMEFU: VALIDPERG()
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nn
   Local aPerg :={}
   DbSelectArea("SX1")
   DbSetOrder(1)
   If DbSeek(cPerg)
      return
   endif
   //..             Ordem Pergunt    Variavl  Tipo  Tam  Dec  Var01   GSC F3   Def01  Def02   Def03  Help
   aAdd( aPerg , { "01"  ,"Emitidos de..?" ,"mv_ch1", "D"   ,8   ,0   ,"MV_PAR01" ,"G"  ,""  ,""    ,""    ,""  ,""})
   aAdd( aPerg , { "02"  ,"Emitidas até.?" ,"mv_ch2", "D"   ,8   ,0   ,"MV_PAR02" ,"G"  ,""    ,""    ,""    ,""  ,""})
   aAdd( aPerg , { "03"  ,"Placa........?" ,"mv_ch3", "C"   ,7   ,0   ,"MV_PAR03" ,"G"  ,""    ,""  ,""   ,""  ,""})
   aAdd( aPerg , { "04"  ,"Motorista....?" ,"mv_ch4", "C"   ,6   ,0   ,"MV_PAR04" ,"G"  ,"DA4"   ,""    ,""   ,""  ,""})
   aAdd( aPerg , { "05"  ,"Agrupar......?" ,"mv_ch5", "N"   ,1   ,0   ,"MV_PAR05" ,"C"  ,""    ,"Sim" ,"Nao"  ,""      ,""})
   aAdd( aPerg , { "06"  ,"Ordem........?" ,"mv_ch6", "N"   ,1   ,0   ,"MV_PAR06" ,"C"  ,""    ,"Data" ,"Motorista","Placa" ,""})
   For nn := 1 to Len( aPerg )
      RecLock("SX1",.t.)
      Replace  X1_GRUPO   With cPerg   , X1_ORDEM   With aPerg[nn,01],;
      X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
      X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
      X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
      X1_GSC     With aPerg[nn,08] , X1_F3      With aPerg[nn,09],;
      X1_Def01   With aPerg[nn,10] , X1_Def02   With aPerg[nn,11],;
      X1_Def03   With aPerg[nn,12] , X1_HELP    With aPerg[nn,13]
      MsUnlock()
   Next
Return
//*************************************************************************
