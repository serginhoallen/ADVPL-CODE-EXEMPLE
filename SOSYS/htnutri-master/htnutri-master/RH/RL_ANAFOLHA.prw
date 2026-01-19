//{HT} ================================================================================
//{HT} 000008 = User Function ANAFOLHA
//{HT} 000088 = Static Function rlanafol(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000222 = User Function FUNPORID
//{HT} 000296 = Static Function RFUNID(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.ch"
User Function ANAFOLHA
   //=====================================================//
   //NOMEAR: RL_ANAFOLHA.PRW
   //NOMEFU: ANAFOLHA
   //INICIO:
   //APL001: ANALISE DA FOLHA DE PAGAMENTO"
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "ANALISE DA FOLHA DE PAGAMENTO"
   Local cPict          := ""
   Local titulo        := "ANALISE DA FOLHA DE PAGAMENTO"
   Local nLin          := 80
   Local Cabec1        := "          MATR    CC         NOME                             SALARIO      QUINQUENIO   GRAT/PERIC   HS.EXTRAS    TOTAL        C-S"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt      := ""
   Private limite     := 132
   Private tamanho    := "M"
   Private nomeprog   := "RL_ANAFOLHA"
   Private nTipo      := 18
   Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey   := 0
   Private cPerg      := "RHANAFOLHA"
   Private aPerg   :={}
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "ANAFOLHA"
   Private cString   := "SRD"
   dbSelectArea("SRD")
   dbSetOrder(1)
   DBSELECTAREA("SX1")
   dbSetOrder(1)
   DBSEEK(CPERG)
   IF !FOUND()
      aperg:={} // 1      2                  3       4  5  6      7       8
      aadd(aperg,{"01","Ano Incial       ","MV_CH1","C",4,"G","MV_PAR01",""})
      aadd(aperg,{"02","Mes Inicial 01-13","MV_CH2","C",2,"G","MV_PAR02",""})
      aadd(aperg,{"03","Ano Final        ","MV_CH3","C",4,"G","MV_PAR03",""})
      aadd(aperg,{"04","Mes Final   01-13","MV_CH4","C",2,"G","MV_PAR04",""})
      aadd(aperg,{"05","Do CC            ","MV_CH5","C",9,"G","MV_PAR05","CTT"})
      aadd(aperg,{"06","Ate CC           ","MV_CH6","C",9,"G","MV_PAR06","CTT"})
      aadd(aperg,{"07","Categorias     [AMP] ","MV_CH7","C",3,"G","MV_PAR07",""})
      aadd(aperg,{"08","Situação Folha [ FAD]","MV_CH8","C",4,"G","MV_PAR08",""})
      for i:=1 to len(aperg)
         RECLOCK("SX1",.T.)
         SX1->X1_GRUPO  :=CPERG
         SX1->X1_ORDEM  :=aperg[i][1]
         SX1->X1_PERGUNT:=aperg[i][2]
         SX1->X1_VARIAVL:=aperg[i][3]
         SX1->X1_TIPO   :=aperg[i][4]
         SX1->X1_TAMANHO:=aperg[i][5]
         SX1->X1_GSC    :=aperg[i][6]
         SX1->X1_VAR01  :=aperg[i][7]
         SX1->X1_F3   :=aperg[i][8]
         MSUNLOCK()
      next
   ENDIF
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
   RptStatus({|| rlanafol(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function rlanafol(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   //**************
   catfun:=""
   for i:=1 to 10
      if !empty(substr(mv_par07,i,1))
         catfun:=catfun+"'"+substr(mv_par07,i,1)+"'"
      endif
   next
   catfun:=upper(strtran(catfun,"''","','"))
   //**************
   sitfol:=""
   for i:=1 to 10
      if i==1 .or. !empty(substr(mv_par08,i,1))
         sitfol:=sitfol+"'"+substr(mv_par08,i,1)+"'"
      endif
   next
   sitfol:=upper(strtran(sitfol,"''","','"))
   //**************
   cquery:="SELECT RD_FILIAL, RD_MAT, RA_NOME, RA_SALARIO, RD_PD, RD_VALOR, RA_CATFUNC, RA_SITFOLH, RD_CC, CTT_DESC01"
   cquery+=" FROM SRD010 RD"
   cquery+=" INNER JOIN SRA010 RA ON (RD_FILIAL=RA_FILIAL AND RD_MAT=RA_MAT AND RA.D_E_L_E_T_=' '
   IF !EMPTY(CATFUN)
      cquery+=" AND RA_CATFUNC IN ("+CATFUN+")"
   ENDIF
   IF !EMPTY(SITFOL)
      cquery+=" AND RA_SITFOLH IN ("+SITFOL+")"
   ENDIF
   cquery+=")"  // fecha o inner
   cquery+=" INNER JOIN CTT010 CT ON (RD_FILIAL=CTT_FILIAL AND RD_CC=CTT_CUSTO AND CT.D_E_L_E_T_=' ')"
   cquery+=" WHERE RD.D_E_L_E_T_=' '"
   cquery+=" AND RD_FILIAL='"+xFilial("SRD")+"'"
   cquery+=" AND RD_DATARQ>='"+MV_PAR01+MV_PAR02+"'"
   cquery+=" AND RD_DATARQ<='"+MV_PAR03+MV_PAR04+"'"
   cquery+=" AND RD_CC>='"+MV_PAR05+"'"
   cquery+=" AND RD_CC<='"+MV_PAR06+"'"
   cquery+=" ORDER BY CTT_DESC01, RA_NOME, RD.R_E_C_N_O_"
   memowrite("C:\TEMP\AnaFol.sql", cquery)
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TW1",.T.,.T.)
   dbGoTop()
   tqui:=0
   tgra:=0
   thor:=0
   tsal:=0
   tger:=0
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      Cqui:=0
      Cgra:=0
      Chor:=0
      Csal:=0
      Cger:=0
      CNOM:=TW1->CTT_DESC01
      CTRL:=TW1->RD_CC
      Sitf:=TW1->RA_SITFOLH
      Catf:=TW1->RA_CATFUNC
      @nlin,000 psay ctrl+'-'+cnom
      nlin:=nlin+1
      do while !eof() .and. CTRL==TW1->RD_CC
         If nLin > 55
            Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
            nLin := 8
         Endif
         vqui:=0
         vgra:=0
         vhor:=0
         vmat:=tw1->rd_mat
         vsal:=tw1->ra_salario
         vnom:=tw1->ra_nome
         do while !eof() .and. vmat==tw1->RD_MAT
            if tw1->rd_pd$"124/194/201"
               vgra+=tw1->rd_valor
            elseif tw1->rd_pd$"130/132/133/134/135/210"
               vhor+=tw1->rd_valor
            elseif tw1->rd_pd=="129"
               vqui+=tw1->rd_valor
            endif
            vcc :=tw1->rd_cc
            dbskip()
         enddo
         @nlin,010 psay vmat
         @nlin,018 psay vcc
         @nlin,029 psay vnom
         @nlin,062 psay vsal picture "@E 999,999.99"
         @nlin,075 psay vqui picture "@E 999,999.99"
         @nlin,090 psay vgra picture "@E 999,999.99"
         @nlin,101 psay vhor picture "@E 999,999.99"
         @nlin,114 psay vsal+vqui+vgra+vhor picture "@E 999,999.99"
         @nlin,127 psay Catf+"-"+Sitf
         tqui+=vqui
         tgra+=vgra
         thor+=vhor
         tsal+=vsal
         Cqui+=vqui
         Cgra+=vgra
         Chor+=vhor
         Csal+=vsal
         nLin := nLin + 1
      enddo
      @nlin,010 psay "TOTAL DO CC  ====>"
      @nlin,062 psay Csal picture "@E 999,999.99"
      @nlin,075 psay Cqui picture "@E 999,999.99"
      @nlin,090 psay Cgra picture "@E 999,999.99"
      @nlin,101 psay Chor picture "@E 999,999.99"
      @nlin,114 psay Csal+Cqui+Cgra+Chor picture "@E 999,999.99"
      nLin := nLin + 2
   EndDo
   @nlin,010 psay    "TOTAL GERAL  ====>"
   @nlin,062 psay tsal picture "@E 999,999.99"
   @nlin,075 psay tqui picture "@E 999,999.99"
   @nlin,090 psay tgra picture "@E 999,999.99"
   @nlin,101 psay thor picture "@E 999,999.99"
   @nlin,114 psay tsal+tqui+tgra+thor picture "@E 999,999.99"
   dbselectarea("TW1")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//=======================================================================
//=======================================================================
//=======================================================================
User Function FUNPORID
   //=====================================================//
   //NOMEAR: RL_ANAFOLHA.PRW
   //NOMEFU: FUNPORID
   //INICIO: 29/10/15
   //APL001: RELACAO DE FUNCIONARIOS E DEPENDENTES AGRUPADOS POR IDADE - VILMAR 29/10/15
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Relaciona funcionarios e dependentes por grupo de idade."
   Local cDesc2         := "No parâmetro GRUPOS informe a idade INICIAL do grupo."
   Local cDesc3         := "EX: 0;19;30;50"
   Local cPict          := ""
   Local titulo        := "FUNCIONARIOS E DEPENDENTES POR GRUPO DE IDADE"
   Local nLin          := 80
   Local Cabec1        := "          MATRIC   NOME                                       DT.NASC      IDADE"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "P"
   Private nomeprog     := "ANAFOLHA"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt      := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "FUNPORIDADE"
   Private cPerg        := "IDADEUNIME"
   Private aPerg   :={}
   Private cString := ""
   //               1          2                        3        4    5   6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas               Variavel Tipo Tam Dec  Variavel GSC DEF01 DEF02 DEF03 PRESEL F3
   aAdd( aPerg , { "01", "Da Matricula...?"      , "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G","" ,"" ,"" ,0 ,""})
   aAdd( aPerg , { "02", "Ate a Matricula...?"     , "mv_ch2", "C",  6 , 0 ,"MV_PAR02","G","" ,"" ,"" ,0 ,""})
   aAdd( aPerg , { "03", "Ordem...?"         , "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C","NOME" ,"MATRICULA" ,"" ,0 ,""})
   aAdd( aPerg , { "04", "Grupos de idade (0;19;25;...)?", "mv_ch4", "C", 30 , 0 ,"MV_PAR04","G","" ,"" ,"" ,0 ,""})
   aadd( aperg , { "05", "Categorias     [AMP] "   , "mv_ch5", "C",  3 , 0 ,"MV_PAR05","G","" ,"" ,"" ,0 ,""})
   aadd( aperg , { "06", "Situação Folha [ FAD]"   , "mv_ch6", "C",  4 , 0 ,"MV_PAR06","G","" ,"" ,"" ,0 ,""})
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
         X1_PRESEL  WITH APERG[nn,12], X1_F3      WITH APERG[nn,13]
         MsUnlock()
      End
   Next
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
   RptStatus({|| RFUNID(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RFUNID(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   //**************
   catfun:=""
   for i:=1 to 10
      if !empty(substr(mv_par05,i,1))
         catfun:=catfun+"'"+substr(mv_par05,i,1)+"'"
      endif
   next
   catfun:=upper(strtran(catfun,"''","','"))
   //**************
   sitfol:=""
   for i:=1 to 10
      if i==1 .or. !empty(substr(mv_par06,i,1))
         sitfol:=sitfol+"'"+substr(mv_par06,i,1)+"'"
      endif
   next
   sitfol:=upper(strtran(sitfol,"''","','"))
   //**************
   cquery:="SELECT RA_MAT, RA_NOME, RA_NASC, RB_NOME, RB_DTNASC"
   cquery+=" FROM SRA010 RA"
   cquery+=" LEFT JOIN SRB010 RB ON (RA_FILIAL=RB_FILIAL AND RA_MAT=RB_MAT AND RB.D_E_L_E_T_=' ' AND RB_DTNASC<>'')"
   cquery+=" WHERE RA.D_E_L_E_T_=' '"
   cquery+=" AND RA_FILIAL='"+XFILIAL("SRA")+"'"
   cquery+=" AND RA_MAT>='"+MV_PAR01+"'"
   cquery+=" AND RA_MAT<='"+MV_PAR02+"'"
   cquery+=" AND RA_NASC<>''"
   IF !EMPTY(CATFUN)
      cquery+=" AND RA_CATFUNC IN ("+CATFUN+")"
   ENDIF
   IF !EMPTY(SITFOL)
      cquery+=" AND RA_SITFOLH IN ("+SITFOL+")"
   ENDIF
   cquery+=" ORDER BY "+IF(MV_PAR03==1,"RA_NOME", "RA_MAT")+", RB_NOME"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TMP', .t., .t. )
   SetRegua(RecCount())
   dbGoTop()
   ano  :=year(date())
   sgrupos :=alltrim(MV_PAR04)
   agrupos :={}
   do while sgrupos<>""
      pv:=at(";", sgrupos)
      IF pv==0
         g:=sgrupos
         sgrupos:=""
      else
         g:=substr(sgrupos,1,pv-1)
         sgrupos:=alltrim(substr(sgrupos,pv+1,30))
      endif
      aadd(agrupos,val(g))
   enddo
   asort(agrupos,,,{|x,y| x>y})
   declare afun[len(agrupos)]
   declare adep[len(agrupos)]
   afill(afun,0)
   afill(adep,0)
   do While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      idade:=ano-year(stod(TMP->RA_NASC))
      @nlin,005 PSAY TMP->RA_MAT
      @NLIN,019 PSAY TMP->RA_NOME
      @NLIN,062 PSAY stod(TMP->RA_NASC)
      @NLIN,075 PSAY IDADE picture "999"
      for i:=1 to len(agrupos)
         if idade>=agrupos[i]
            afun[i]:=afun[i]+1
            exit
         endif
      next
      nlin:=nlin+1
      if empty(tmp->RB_nome)
         dbskip()
      else
         vmat:=tmp->ra_mat
         do while !eof() .and. vmat==tmp->ra_mat
            If nLin > 55
               Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
               nLin := 8
            Endif
            idade:=ano-year(stod(TMP->RB_DTNASC))
            @nlin,010 PSAY "-->"
            @NLIN,029 PSAY TMP->RB_NOME
            @NLIN,062 PSAY stod(TMP->RB_DTNASC)
            @NLIN,075 PSAY IDADE picture "999"
            for i:=1 to len(agrupos)
               if idade>=agrupos[i]
                  adep[i]:=adep[i]+1
                  exit
               endif
            next
            nlin:=nlin+1
            dbskip()
         enddo
      endif
   EndDo
   // monta resumo
   resumo:={"",;
   "QUANT POR FAIXA ETARIA",;
   REPLICATE("-",60),;
   "FUNCIONARIOS                  | DEPENDENTES",;
   REPLICATE("-",60)}
   ini :=agrupos[1]
   fim :=len(agrupos)
   tfun:=0
   tdep:=0
   for i:=1 to fim
      if i==1
         AADD(resumo,"APARTIR DE "+str(agrupos[i],3,0)+" = "+str(afun[i],3,0)+"          | APARTIR DE "+str(agrupos[i],3,0)+" = "+str(adep[i],3,0))
      else
         AADD(resumo,"DE "+str(agrupos[i],3,0)+" ATE "+str(agrupos[i-1]-1,3,0)+" = "+str(afun[i],3,0)+"          | DE "+str(agrupos[i],3,0)+" ATE "+str(agrupos[i-1]-1,3,0)+" = "+str(adep[i],3,0))
      endif
      tfun:=tfun+afun[i]
      tdep:=tdep+adep[i]
   next
   AADD(resumo,REPLICATE("-",60))
   aadd(resumo, "TOTAL          = "+str(tfun,3,0)+"          | TOTAL          = "+str(tdep,3,0))
   for i:=1 to len(resumo)
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,005 psay resumo[i]
      nlin:=nlin+1
   next
   dbselectarea("TMP")
   dbclosearea()
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
