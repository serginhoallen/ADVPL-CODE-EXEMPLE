//{HT} ================================================================================
//{HT} 000005 = User Function DET770
//{HT} 000072 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
User Function DET770
   //=====================================================//
   //NOMEAR: RL_F770.PRW
   //NOMEFU: DET770
   //INICIO: 04/09/2017
   //APL001: Detalha Recebimentos e Pagamentos do relatório FINR770
   //CHM001: Menu principal
   //DEP001: Solicitado por Marilaine
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Detalhamento do Relatorio FINR770"
   Local cPict          := ""
   Local titulo        := "Detalhamento do Relatorio FINR770"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "DET770"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "DET770"
   Private cString   := ""
   Private cPerg        := "DET770___"
   Private aPerg   :={}
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   DBSEEK(CPERG)
   IF !FOUND()
      aadd(aperg,{"01","Data Movimento","MV_CH1","D",8,"G","MV_PAR01","",""})
      RECLOCK("SX1",.T.)
      SX1->X1_GRUPO  :=CPERG
      SX1->X1_ORDEM  :=aperg[1][1]
      SX1->X1_PERGUNT:=aperg[1][2]
      SX1->X1_VARIAVL:=aperg[1][3]
      SX1->X1_TIPO   :=aperg[1][4]
      SX1->X1_TAMANHO:=aperg[1][5]
      SX1->X1_GSC    :=aperg[1][6]
      SX1->X1_VAR01  :=aperg[1][7]
      MSUNLOCK()
   ENDIF
   pergunte(cPerg,.t.)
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
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   dDataAnt  := mv_par01
   cOrder := StrTran(SqlOrder(IndexKey()), "E5_DATA", "E5_DTDISPO")
   cQuery := "SELECT * "
   cQuery += " FROM SE5010"
   cQuery += " WHERE E5_FILIAL = '" + xFilial("SE5") + "' AND"
   cQuery += " E5_DTDISPO = '" + DTOS(dDataAnt) + "' AND "
   cQuery += " E5_MOTBX <> 'FAT' AND "
   cQuery += " D_E_L_E_T_ <> '*'"
   cQuery += " ORDER BY E5_FILIAL,E5_DTDISPO,E5_BANCO,E5_AGENCIA,E5_CONTA,E5_NUMCHEQ"
   cQuery := ChangeQuery(cQuery)
   dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'E5DET', .T., .T.)
   dDataAnt  := E5DET->E5_DTDISPO
   HTPAG:={}
   HTREC:={}
   DBSELECTAREA("E5DET")
   While !EOF() .And. stod(E5DET->E5_DTDISPO) <= dDataBase
      If SA6->(dbSeek(xFilial()+E5DET->E5_BANCO+E5DET->E5_AGENCIA+E5DET->E5_CONTA))
         If SA6->A6_FLUXCAI == "N"
            E5DET->( dbSkip() )
            Loop
         Endif
      Endif
      If !Empty(E5DET->E5_MOTBX) .And.  !(E5DET->E5_TIPODOC$MVPAGANT+"|ES")
         If !MovBcoBx(E5DET->E5_MOTBX)
            E5DET->( dbSkip() )
            Loop
         EndIf
      Endif
      dbSelectArea("E5DET")
      If !Empty(E5DET->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO)) .or. E5DET->E5_SITUACA =="C"
         If E5DET->E5_SITUACA =="C" .Or. TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
            E5DET->(dbSkip())
            Loop
         EndIf
      EndIf
      If !Empty(E5DET->E5_NUMERO)
         If E5DET->E5_RECPAG == "R"
            If SE1->( dbSeek(xFilial()+E5DET->E5_PREFIXO+E5DET->E5_NUMERO+E5DET->E5_PARCELA+E5DET->E5_TIPO) )
               If SE1->E1_FLUXO == "N"
                  E5DET->( dbSkip() )
                  Loop
               Endif
            Endif
         Else
            dbSelectArea("SE2")
            If SE2->( dbSeek(xFilial()+E5DET->E5_PREFIXO+E5DET->E5_NUMERO+E5DET->E5_PARCELA+E5DET->E5_TIPO+E5DET->E5_CLIFOR) )
               If SE2->E2_FLUXO == "N"
                  E5DET->( dbSkip() )
                  Loop
               Endif
            Endif
         Endif
      Endif
      IF (!(E5DET->E5_TIPODOC $ "CH/DC/JR/MT/CM/D2/J2/M2/C2/V2/CP/TL/BL/EC/ES"+Iif(cPaisLoc == "BOL","/BA","")) .Or. ;
         (E5DET->E5_TIPODOC == "ES" .AND. !EMPTY(E5DET->E5_KEY)) )  .and. ; //Estorno de PA/RA OU titulos deletados
         !(Empty(E5DET->E5_TIPODOC) .AND. Empty(E5DET->E5_MOEDA)).Or.; // Totalizador Bx Cnab
         (Empty(E5DET->E5_TIPODOC) .AND. !Empty(E5DET->E5_MOEDA))
         If E5DET->E5_RECPAG == "R"
            aadd(HTREC,{E5DET->E5_DATA,E5DET->E5_PREFIXO, E5DET->E5_PARCELA, E5DET->e5_numero,E5DET->e5_clifor,E5DET->e5_valor, E5DET->E5_HISTOR} )
         Else
            aadd(HTPAG,{E5DET->E5_DATA,E5DET->E5_PREFIXO, E5DET->E5_PARCELA, E5DET->e5_numero,E5DET->e5_clifor,E5DET->e5_valor, E5DET->E5_HISTOR} )
         EndIf
      EndIf
      dbSelectArea("E5DET")
      dbSkip()
   enddo
   dbSelectArea("E5DET")
   DBCLOSEAREA()
   dbselectarea("SA1")
   dbsetorder(1)
   htfilial:=xFilial("SA1")
   if len(htrec)>0
      httotal:=0
      for i:=1 to len(htrec)
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
            @NLIN,000 PSAY "  DATA       PFX NUMERO    PC  CLIENTE                                          VALOR           HISTORICO"; NLIN:=NLIN+1
            @NLIN,000 PSAY REPLICATE('-',130); NLIN:=NLIN+1
         ENDIF
         @NLIN,002 PSAY stod(HTREC[I][1])
         @NLIN,013 PSAY HTREC[I][2]
         @NLIN,017 PSAY HTREC[I][4]
         @NLIN,027 PSAY HTREC[I][3]
         @NLIN,031 PSAY HTREC[I][5]
         dbseek(htfilial+HTREC[I][5])
         @NLIN,038 PSAY left(sa1->a1_nome,40)
         @NLIN,080 PSAY HTREC[I][6] picture"@E 999,999,999.99"
         @NLIN,099 PSAY left(HTREC[I][7],35)
         httotal:=httotal+HTREC[I][6]
         nLin := nLin + 1
      next
      @NLIN,080 PSAY HTtotal picture"@E 999,999,999.99"
      nlin:=80
   endif
   dbselectarea("SA2")
   dbsetorder(1)
   htfilial:=xFilial("SA2")
   if len(htrec)>0
      httotal:=0
      for i:=1 to len(htpag)
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
            @NLIN,000 PSAY "  DATA       PFX NUMERO    PC  FORNECEDOR                                       VALOR           HISTORICO"; NLIN:=NLIN+1
            @NLIN,000 PSAY REPLICATE('-',130); NLIN:=NLIN+1
         ENDIF
         @NLIN,002 PSAY stod(HTPAG[I][1])
         @NLIN,013 PSAY HTPAG[I][2]
         @NLIN,017 PSAY HTPAG[I][4]
         @NLIN,027 PSAY HTPAG[I][3]
         @NLIN,031 PSAY HTPAG[I][5]
         dbseek(htfilial+HTPAG[I][5])
         @NLIN,038 PSAY left(sa2->a2_nome,40)
         @NLIN,080 PSAY HTPAG[I][6] picture"@E 999,999,999.99"
         @NLIN,099 PSAY left(HTPAG[I][7],35)
         httotal:=httotal+HTPAG[I][6]
         nLin := nLin + 1
      next
      @NLIN,080 PSAY HTtotal picture"@E 999,999,999.99"
   endif
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
