//{HT} ================================================================================
//{HT} 000007 = User Function FinTr01
//{HT} 000083 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000206 = User Function tmsapo
//{HT} ================================================================================
#INCLUDE "protheus.ch"
User Function FinTr01
   //=====================================================//
   //MODULO: TMS
   //NOMEAR: FINTR01.PRW
   //NOMEFU: FinTr01
   //INICIO: 29/12/2011
   //APL001: Relatorio de Despesas financeiras da transportadora.
   //   Itens dos documentos de entrada com D1_CLWTR=='1'
   //   Despesas de viagem de DTG
   //   Financeiro quando E2_ORIGEM='FINA050'
   //TABELA:
   //CHM001: menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nn
   Local aPerg :={}
   Local cDesc1         := "Resumo financeiro da atividade da transportadora"
   Local cDesc2         := "Utiliza o campo D1_CLWTR e tabela SDG."
   Local cDesc3         := "Resumo financeiro Depto Transportes"
   Local cPict          := ""
   Local titulo        := "Resumo financeiro Depto Transportes"
   Local nLin          := 80
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private Cabec1        := "FINANCEIRO MANUAL NO PERIODO"
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "P"
   Private nomeprog     := "FINTR01"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "FINTR0"
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "FINTR01"
   Private cString   := ""
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      //..             Ordem Pergunt    Variavl  Tipo  Tam  Dec  Var01   GSC F3   Def01  Def02   Def03  Help
      aAdd( aPerg , { "01"  ,"Emitidas de..?" ,"mv_ch1", "D"   ,8   ,0   ,"MV_PAR01" ,"G"  ,""    ,""    ,""    ,""  ,""})
      aAdd( aPerg , { "02"  ,"........Ate..?" ,"mv_ch2", "D"   ,8   ,0   ,"MV_PAR02" ,"G"  ,""    ,""  ,""   ,""  ,""})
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
   endif
   pergunte(cPerg,.F.)
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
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
//===============================================================
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //MODULO: TMS
   //NOMEAR: FINTR01.PRW
   //NOMEFU:
   //INICIO: 29/12/2011
   //APL001:
   //TABELA:
   //CHM001: FinTr01
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOrdem
   cQuery:="SELECT D1_DTDIGIT, D1_DOC, D1_COD, D1_DESCRI, D1_TOTAL FROM SD1010 WHERE D_E_L_E_T_=' ' AND D1_CLWTR='1' AND D1_FILIAL='01'"
   cQuery+=" AND D1_DTDIGIT>='"+DTOS(mv_par01)+"' AND D1_DTDIGIT<='"+DTOS(MV_PAR02)+"'"
   cQuery+=" ORDER BY D1_DTDIGIT, D1_DOC"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"R_D1",.T.,.T.)
   DBGOTOP()
   cQuery:="SELECT DG_EMISSAO, DG_VIAGEM, DG_CODVEI, DG_TOTAL FROM SDG010 WHERE D_E_L_E_T_=' ' AND DG_FILIAL='01'"
   cQuery+=" AND DG_EMISSAO>='"+DTOS(mv_par01)+"' AND DG_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cQuery+=" ORDER BY DG_EMISSAO, DG_VIAGEM"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"R_DG",.T.,.T.)
   DBGOTOP()
   cQuery:="SELECT E2_EMISSAO, E2_PREFIXO, E2_NUM, E2_NOMFOR, E2_VALOR FROM SE2010 WHERE D_E_L_E_T_=' ' AND E2_FILIAL='01' AND E2_ORIGEM='FINA050' AND E2_CLWTR='1'"
   cQuery+=" AND E2_EMISSAO>='"+DTOS(mv_par01)+"' AND E2_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cQuery+=" ORDER BY E2_EMISSAO, E2_NUM"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"R_E2",.T.,.T.)
   DBGOTOP()
   SetRegua(RecCount())
   // FINANCEIRO
   tote2:=0
   dbselectarea("R_E2")
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin, 000 psay stod(r_e2->e2_emissao)
      @nlin, 020 psay r_e2->e2_prefixo+'-'+r_e2->e2_Num+"  "+r_e2->e2_nomfor
      @nlin, 065 psay r_e2->e2_valor picture "@E 999,999.99"
      tote2+=r_e2->e2_valor
      nLin := nLin + 1
      dbSkip()
   EndDo
   // itens
   nlin:=80
   totd1:=0
   CABEC1:="COMPRAS NO PERIODO"
   dbselectarea("R_D1")
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin, 000 psay stod(r_d1->d1_dtdigit)
      @nlin, 020 psay r_d1->d1_doc+'-'+r_d1->d1_cod+"  "+r_d1->d1_descri
      @nlin, 065 psay r_d1->d1_total picture "@E 999,999.99"
      totd1+=r_d1->d1_total
      nLin := nLin + 1
      dbSkip()
   EndDo
   // despesas
   nlin:=80
   totdg:=0
   cabec1:="DESPESAS EM VIAGENS NO PERIODO"
   dbselectarea("R_DG")
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin, 000 psay stod(r_dg->dg_emissao)
      @nlin, 020 psay r_dg->dg_viagem+'-'+r_dg->dg_codvei
      @nlin, 065 psay r_dg->dg_total picture "@E 999,999.99"
      totdg+=r_dg->dg_total
      nLin := nLin + 1
      dbSkip()
   EndDo
   nlin+=3
   aResumo:={ "-----------TOTAIS------------: ",;
   "Lançado Direto no Financeiro : "+transform(tote2,"999,999,999.99"),;
   "Despesas em Viagens......... : "+transform(totdg,"999,999,999.99"),;
   "Compras no perirodo......... : "+transform(totd1,"999,999,999.99")}
   if nlin>40
      NLIN:=80
   ENDIF
   for e:=1 to len(aResumo)
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 58
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin, 000 psay aResumo[e]
      nLin := nLin + 1
   next
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//==================================================================
User Function tmsapo
   //=====================================================//
   //NOMEAR: RTMSR01.PRW
   //NOMEFU: TMSAPO
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   // cadastro de apólices de seguros pra a conhecimetnos de transporte rodoviario
   // chamado por menu
   // machado - nov/2010
   Local cVldAlt  := ".T."
   Local cVldExc  := ".T."
   Private cString:= "ZAP"
   dbSelectArea("ZAP")
   DBOrderNickname("ZAP01")
   AxCadastro(cString,"Cadastro de Apolices",cVldExc,cVldAlt)
Return
//*************************************************************************
