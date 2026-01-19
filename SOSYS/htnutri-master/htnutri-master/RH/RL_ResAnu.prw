//{HT} ================================================================================
//{HT} 000011 = User Function ResAnu
//{HT} 000086 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000210 = User Function Semestre
//{HT} 000279 = Static Function RunSemet(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000326 = User Function Organo
//{HT} 000400 = STATIC FUNCTION MEMOSYP(PCHAVE)
//{HT} 000411 = Static Function RptOrgan(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "rwmake.ch"
User Function ResAnu
   //=====================================================//
   //NOMEAR: RESANU.PRW
   //NOMEFU: RESANU
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cInd
   Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2        := "de acordo com os parametros informados pelo usuario."
   Local cDesc3        := "Resumo Anual"
   Local cPict         := ""
   Local titulo        := "Resumo Anual"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd    := {}
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt       := ""
   Private limite      := 132
   Private tamanho     := "M"
   Private nomeprog    := "RESANU"
   Private nTipo       := 15
   Private aReturn     := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey    := 0
   Private cPerg       := "RESUAN    "
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "RESANU"
   Private cString   := "SE2"
   Private aPerg   := {}
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Data Inicial ....?"   , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","" })
   aAdd( aPerg , { "02", "Data Final.......?"   , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","" })
   aAdd( aPerg , { "03", "Do Fornecedor....?"   , "mv_ch3", "C",  6 , 0 ,"MV_PAR03","G","SA2" })
   aAdd( aPerg , { "04", "Ate o Fornecedor.?"   , "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G","SA2" })
   aAdd( aPerg , { "05", "Do Codigo de Ret.?"   , "mv_ch5", "C",  4 , 0 ,"MV_PAR05","G","" })
   aAdd( aPerg , { "06", "Ate o Cod. Ret...?"   , "mv_ch6", "C",  4 , 0 ,"MV_PAR06","G","" })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3 With aperg[nn,09]
         MsUnlock()
      End
   Next
   If !Pergunte(cPerg,.t.)
      Return
   EndIf
   cabec1:="Data de "+dtoc(mv_par01)+" ate "+dtoc(mv_par02)+" | Fornecedor de : "+mv_par03+" ate "+mv_par04+"  | Cod.Ret de "+mv_par05+" ate "+mv_par06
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
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: RESANU.PRW
   //NOMEFU: RUNREPORT(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   cQuery:="SELECT E2_FORNECE, A2_NOME, A2_CGC, A2_NUMDEP, E2_CODRET, E2_EMISSAO, E2_VALOR+E2_IRRF+E2_INSS+E2_SEST AS VALOR, E2_IRRF, E2_INSS"
   cQuery+=" FROM SE2010 E2, SA2010 A2"
   cQuery+=" WHERE E2.D_E_L_E_T_=' '"
   cQuery+=" AND E2_FILIAL='"+XFILIAL("SE2")+"'"
   cQuery+=" AND E2_EMISSAO>='"+DTOS(MV_PAR01)+"'"
   cQuery+=" AND E2_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cQuery+=" AND E2_FORNECE>='"+MV_PAR03+"'"
   cQuery+=" AND E2_FORNECE<='"+MV_PAR04+"'"
   cQuery+=" AND E2_CODRET>='" +MV_PAR05+"'"
   cQuery+=" AND E2_CODRET<='" +MV_PAR06+"'"
   cQuery+=" AND E2_FORNECE=A2_COD"
   cQuery+=" AND A2_CGC<>''"
   cQuery+=" ORDER BY E2_FORNECE, E2_CODRET, E2_EMISSAO"
   cQuery:=ChangeQuery(cQuery)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.f.,.t.)
   SetRegua(RecCount())
   dbGoTop()
   vano:="2010"
   declare tt[12][8]
   declare tg[8]
   mes:={"JAN","FEV","MAR","ABR","MAI","JUN","JUL","AGO","SET","OUT","NOV","DEZ"}
   irvez:=0
   do while !eof()
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
         irvez:=0
      Endif
      for b:=1 to 8
         tg[b]:=0
         for a:=1 to 12
            tt[a][b]:=0
         next
      next
      vfornec :=tmp->e2_fornece
      vnome   :=tmp->a2_nome
      vcodret :=tmp->e2_codret
      vnomecod:="Desc do CodRet"
      vinscr  :=tmp->a2_cgc
      do while vfornec==tmp->e2_fornece .and. vcodret==tmp->e2_codret
         if left(tmp->e2_emissao,4)==vano
            ind:=if(vcodret=="0588",0.40,1)
            m:=month(stod(tmp->e2_emissao))
            tt[m][1]+= tmp->valor
            tt[m][2]+=(tmp->valor*ind)
            tt[m][3]+=(tmp->valor*(1-ind))
            tt[m][4]+=tmp->e2_irrf
            if tt[m][5]==0
               tt[m][5]:=150.69*tmp->a2_numdep
            endif
            tt[m][6]+=tmp->e2_inss
            tt[m][7]+=0
            tt[m][8]+=0
         endif
         skip
         if eof()
            exit
         endif
      enddo
      o:=0
      for b:=1 to 8
         for a:=1 to 12
            tg[b]+=tt[a][b]
            o+=tt[a][b]
         next
      next
      if o>0
         irvez++
         @nlin,028 psay vfornec+" - "+vnome+" - Cgc/Cpf : "+vinscr ;  nlin+=1
         @nlin,029 psay vcodret+" - "+vnomecod       ; nlin+=2
         @nlin,021 psay "MES  RENDIMENTOS TRIBUTAVEL  NAO TRIBUT  I"+;
         "MP.RETIDO  ABAT.DEPEN   - I.N.S.S.-    --------   ----------" ; nlin+=1
         for m:=1 to 12
            nlin+=1
            @nlin,021 psay mes[m]
            @nlin,026 psay tt[m][1] picture "999,999.99"
            @nlin,038 psay tt[m][2] picture "999,999.99"
            @nlin,050 psay tt[m][3] picture "999,999.99"
            @nlin,062 psay tt[m][4] picture "999,999.99"
            @nlin,074 psay tt[m][5] picture "999,999.99"
            @nlin,087 psay tt[m][6] picture "999,999.99"
            @nlin,099 psay tt[m][8] picture "999,999.99"
            @nlin,112 psay tt[m][7] picture "999,999.99"
         next
         nlin+=1
         @nlin,026 psay tg[1] picture "999,999.99"
         @nlin,038 psay tg[2] picture "999,999.99"
         @nlin,050 psay tg[3] picture "999,999.99"
         @nlin,062 psay tg[4] picture "999,999.99"
         @nlin,074 psay tg[5] picture "999,999.99"
         @nlin,087 psay tg[6] picture "999,999.99"
         @nlin,099 psay tg[8] picture "999,999.99"
         @nlin,112 psay tg[7] picture "999,999.99"
         nlin+=1
         if irvez<3
            @nlin,021 psay replicate("-",101)
            nlin+=1
         endif
      endif
      if irvez==3
         nlin:=80   // forca o salto
      endif
   enddo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//*********************************************************************************
User Function Semestre
   //=====================================================//
   //NOMEAR: RESANU.PRW
   //NOMEFU: SEMESTRE
   //INICIO: 23/11/12
   //APL001: Relação de funcionários que completam semestre ( Anderson - Seg Trab)
   //CHM001: Menu Relatórios
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Relação de funcionários que completam semestre"
   Local cDesc2         := "( Anderson - Seg Trab)"
   Local cDesc3         := "Funcionários que Completam Semestre."
   Local cPict          := ""
   Local titulo       := "Funcionários que Completam Semestre."
   Local nLin         := 80
   Local Cabec1       := space(10)+"Matricula     Funcionário                   Data Admissão"
   Local Cabec2       := ""
   Local imprime      := .T.
   Local aOrd := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite           := 80
   Private tamanho          := "P"
   Private nomeprog         := "SEMEST" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo            := 18
   Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey        := 0
   Private cPerg       := "SEMESTRE01"
   Private aPerg  :={}
   Private cbtxt      := Space(10)
   Private cbcont     := 00
   Private CONTFL     := 01
   Private m_pag      := 01
   Private wnrel      := "SEMEST" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString := "SRA"
   dbSelectArea("SRA")
   dbSetOrder(3)
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Mes referencia.?"   , "mv_ch1", "N",  2 , 0 ,"MV_PAR01","G","" })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3 With aperg[nn,09]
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
   RptStatus({|| RunSemet(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//**************************************************************************
Static Function RunSemet(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   mes:=(MV_PAR01-6)
   if mes<1
      mes:=mes+12
   endif
   cQuery:="SELECT RA_MAT, RA_NOME, RA_ADMISSA"
   cQuery+=" FROM SRA010"
   cQuery+=" WHERE D_E_L_E_T_=' '"
   cQuery+=" AND (MONTH(RA_ADMISSA)="+STR(MV_PAR01)
   cQuery+=" OR MONTH(RA_ADMISSA)="+STR(mes)
   cQuery+=" ) AND RA_DEMISSA=''"
   cQuery+=" AND RA_FILIAL='"+XFILIAL("SRA")+"'"
   cQuery+=" ORDER BY DAY(RA_ADMISSA)"
   cQuery:=ChangeQuery(cQuery)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.f.,.t.)
   SetRegua(RecCount())
   dbGoTop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      @nlin,010 psay tmp->ra_mat
      @nlin,020 psay tmp->ra_nome
      @nlin,055 psay stod(tmp->ra_admissa)
      nLin := nLin + 1
      DBSELECTAREA("TMP")
      dbSkip()
   EndDo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   dbselectarea("TMP")
   dbclosearea()
   MS_FLUSH()
Return
//*************************************************************************
//*************************************************************************
//*************************************************************************
User Function Organo
   //=====================================================//
   //NOMEAR: RL_RESANU.PRW
   //NOMEFU: ORGANO
   //INICIO: 10/04/13
   //APL001: Organograma de cargos e funções (Vilmar - RH)
   //CHM001: Menu Relatórios
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Organograma de cargos, funções e responsabilidades"
   Local cDesc2         := ", tabelas SRA, SRJ e SQ3. "
   Local cDesc3         := "Organograma de Cargos e Funções."
   Local cPict          := ""
   Local titulo        := "Organograma de Cargos e Funções."
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Local nn
   Local aPerg :={}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "RL_RESANU"
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "ORGANOGRAM"
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "RL_RESANU"
   Private cString   := "SRA"
   //..            Ordem    Perguntas       Variavel  Tipo Tam Dec  Variavel  GSC   F3
   aAdd( aPerg , { "01", "Matricula DE.....?", "mv_ch1", "C",  6 , 0 ,"MV_PAR01","G" ,"SRA" })
   aAdd( aPerg , { "02", "Matricula ATE....?", "mv_ch2", "C",  8 , 0 ,"MV_PAR02","G" ,"SRA" })
   aAdd( aPerg , { "03", "C.Custo DE.......?", "mv_ch3", "C",  5 , 0 ,"MV_PAR03","G" ,"CTT" })
   aAdd( aPerg , { "04", "C.Custo ATE......?", "mv_ch4", "C",  6 , 0 ,"MV_PAR04","G" ,"CTT"})
   aAdd( aPerg , { "05", "Nome DE..........?", "mv_ch5", "C",  15, 0 ,"MV_PAR05","G" ,"" })
   aAdd( aPerg , { "06", "Nome ATE.........?", "mv_ch6", "C",  6 , 0 ,"MV_PAR06","G" ,"" })
   aAdd( aPerg , { "07", "Sit Folha........?", "mv_ch7", "C",  6 , 0 ,"MV_PAR07","G" ,"" })
   DbSelectArea("SX1")
   DbSetOrder(1)
   cPerg := Left( cPerg + Space(Len( SX1->X1_GRUPO )) , Len( SX1->X1_GRUPO ))
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09]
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
   RptStatus({|| RptOrgan(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
STATIC FUNCTION MEMOSYP(PCHAVE)
   // COLETA/MONTA STRING A PARTIR DE SYP
   local vret:=""
   DBSELECTAREA("SYP")
   DBSETORDER(1)
   DBSEEK("  "+pchave)
   do while !eof() .and. syp->yp_chave==pchave
      vret:=vret+rtrim(syp->yp_texto)
      dbskip()
   enddo
return vret
Static Function RptOrgan(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   Local vTemp
   Local vListaSit
   Local vpos
   vListaSit:="("
   vtemp  :=RTRIM(MV_PAR07)
   if empty(MV_PAR07)
      vListaSit:=vListaSit+"' ')"
   else
      for i:=1 to len(vtemp)
         vpos:=substr(vtemp,i,1)
         if vpos==" "
            vpos:="*"
         endif
         if vlistasit=="("
            vListaSit:=vListaSit+"'"+vpos+"'"
         else
            vListaSit:=vListaSit+",'"+vpos+"'"
         endif
      next
      vlistasit:=vlistasit+")"
      vlistasit:=strtran(vlistasit,"*"," ")
   endif
   cQuery:="SELECT RA_MAT, RA_CC, RA_NOME, RA_ADMISSA, RA_CBO, RA_CODFUNC, RA_GRINRAI,"
   cQuery+=" RA_SITFOLH, RJ_CARGO, RJ_DESC, RJ_CODCBO, Q3_DESCSUM, Q3_SETOR,"
   cQuery+=" Q3_DESCDET, Q3_DRESP, Q3_DRELINT, Q3_DHABILI, Q3_ESCOLA,"
   cQuery+=" CONVERT(VARCHAR(2000),CONVERT(BINARY(2000) ,Q3_SUBORD )) As SUBORD,"
   cQuery+=" CONVERT(VARCHAR(2000),CONVERT(BINARY(2000) ,Q3_CONHEC )) As CONHEC,"
   cQuery+=" CONVERT(VARCHAR(2000),CONVERT(BINARY(2000) ,Q3_ESPDES )) As ESPDES "
   cQuery+=" FROM SRA010 RA, SRJ010 RJ, SQ3010 Q3"
   cQuery+=" WHERE RA.D_E_L_E_T_=' ' AND RJ.D_E_L_E_T_=' ' AND Q3.D_E_L_E_T_=' '"
   cQuery+=" AND (RA_FILIAL='"+XFILIAL("SRA")+"'"
   cQuery+=" AND (RA_MAT>='"+MV_PAR01 +"' AND RA_MAT<='"+MV_PAR02+"')"
   cQuery+=" AND (RA_CC>='" +MV_PAR03 +"' AND RA_CC<='" +MV_PAR04+"')"
   cQuery+=" AND (RA_NOME>='" +MV_PAR05+"' AND RA_NOME<='" +MV_PAR06+"')"
   cQuery+=" AND RA_SITFOLH IN "+vListaSit
   cQuery+=") AND RJ_FUNCAO=RA_CODFUNC AND Q3_CARGO=RJ_CARGO"
   cQuery+=" ORDER BY RA_NOME"
   cQuery:=ChangeQuery(cQuery)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.f.,.t.)
   dbGoTop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      // COLETA MEMOS
      VDESCDET:=MEMOSYP(TMP->Q3_DESCDET)
      VDRESP  :=MEMOSYP(TMP->Q3_DRESP)
      VDRELINT:=MEMOSYP(TMP->Q3_DRELINT)
      VDHABILI:=MEMOSYP(TMP->Q3_DHABILI)
      VSUBORD :={}
      VCONHEC :={}
      VESPDES :={}
      DBSELECTAREA("TMP")
      Q_MemoArray( TMP->SUBORD, VSUBORD, 200)
      Q_MemoArray( TMP->CONHEC, VCONHEC, 200)
      Q_MemoArray( TMP->ESPDES, VESPDES, 200)
      if len(vsubord)==0; vsubord:={""};endif
         if len(vconhec)==0; vconhec:={""};endif
            if len(vespdes)==0; vespdes:={""};endif
               vident1:= "MATRICULA...: " +tmp->RA_MAT+"    C.CUSTO.....: " +tmp->RA_CC+"    NOME........: " +tmp->RA_NOME+;
               "    ESCOLARIDADE: " +POSICIONE("SX5",1,XFILIAL("SX5")+"26"+TMP->RA_GRINRAI,"X5_DESCRI")+;
               "    CARGO.......: " +tmp->RJ_CARGO+"-"+TMP->Q3_DESCSUM
               vident2:="ADMISSAO....: " +DTOC(STOD(tmp->RA_ADMISSA))+"    CBO.........: " +tmp->RJ_CODCBO+"    SETOR.......: " +;
               TMP->Q3_SETOR+"    SIT.FOLHA...: ["+tmp->RA_SITFOLH+"]"
               @nlin,000 psay vident1
               nlin+=1
               @nlin,010 psay vident2
               nlin+=1
               @nlin, 010 psay "DS.DETAL: "+ MEMOLINE(VDESCDET , 200,1); nlin+=1
               for i:=2 to 15
                  if !empty(memoline(VDESCDET,200,i)   )
                     @nlin, 010 psay "          "+ MEMOLINE(VDESCDET , 200,i); nlin+=1
                     If nLin > 55
                        Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                        nLin := 7
                        @nlin,000 psay vident1
                        nlin+=1
                        @nlin,010 psay vident2
                        nlin+=1
                     Endif
                  endif
               next
               @nlin, 010 psay "RESPONSA: "+ MEMOLINE(VDRESP   , 200,1); nlin+=1
               for i:=2 to 15
                  if !empty(memoline(VDRESP,200,i)   )
                     @nlin, 010 psay "          "+ MEMOLINE(VDRESP   , 200,i); nlin+=1
                     If nLin > 55
                        Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                        nLin := 7
                        @nlin,000 psay vident1
                        nlin+=1
                        @nlin,010 psay vident2
                        nlin+=1
                     Endif
                  endif
               next
               @nlin, 010 psay "RELAC.IN: "+ MEMOLINE(VDRELINT , 200,1); nlin+=1
               for i:=2 to 15
                  if !empty(memoline(VDRELINT,200,i)   )
                     @nlin, 010 psay "          "+ MEMOLINE(VDRELINT , 200,i); nlin+=1
                     If nLin > 55
                        Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                        nLin := 7
                        @nlin,000 psay vident1
                        nlin+=1
                        @nlin,010 psay vident2
                        nlin+=1
                     Endif
                  endif
               next
               @nlin, 010 psay "HABILIDA: "+ MEMOLINE(VDHABILI , 200,1); nlin+=1
               for i:=2 to 15
                  if !empty(memoline(VDHABILI,200,i)   )
                     @nlin, 010 psay "          "+ MEMOLINE(VDHABILI , 200,i); nlin+=1
                     If nLin > 55
                        Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                        nLin := 7
                        @nlin,000 psay vident1
                        nlin+=1
                        @nlin,010 psay vident2
                        nlin+=1
                     Endif
                  endif
               next
               @nlin, 010 psay "SUBORDIN: "+ VSUBORD[1]; nlin+=1
               IF LEN(VSUBORD)>1
                  for i:=2 to LEN(VSUBORD)
                     if !empty(VSUBORD[I])
                        @nlin, 010 psay "          "+ VSUBORD[I]; nlin+=1
                        If nLin > 55
                           Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                           nLin := 7
                           @nlin,000 psay vident1
                           nlin+=1
                           @nlin,010 psay vident2
                           nlin+=1
                        Endif
                     endif
                  next
               ENDIF
               @nlin, 010 psay "CONHECIM: "+ VCONHEC[1]; nlin+=1
               IF LEN(VCONHEC)>1
                  for i:=2 to LEN(VCONHEC)
                     if !empty(VCONHEC[I])
                        @nlin, 010 psay "          "+ VCONHEC[I]; nlin+=1
                        If nLin > 55
                           Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                           nLin := 7
                           @nlin,000 psay vident1
                           nlin+=1
                           @nlin,010 psay vident2
                           nlin+=1
                        Endif
                     endif
                  next
               ENDIF
               @nlin, 010 psay "EXP.DESE: "+ VESPDES[1]; nlin+=1
               IF LEN(VESPDES)>1
                  for i:=2 to LEN(VESPDES)
                     if !empty(VESPDES[I])
                        @nlin, 010 psay "          "+ VESPDES[I]; nlin+=1
                        If nLin > 55
                           Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
                           nLin := 7
                           @nlin,000 psay vident1
                           nlin+=1
                           @nlin,010 psay vident2
                           nlin+=1
                        Endif
                     endif
                  next
               ENDIF
               @nlin,000 psay replicate("-",220)
               nlin+=1
               dbSkip()
            EndDo
            SET DEVICE TO SCREEN
            If aReturn[5]==1
               dbCommitAll()
               SET PRINTER TO
               OurSpool(wnrel)
            Endif
            dbselectarea("TMP")
            dbclosearea()
            MS_FLUSH()
            Return
