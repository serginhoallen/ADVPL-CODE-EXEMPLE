//{HT} ================================================================================
//{HT} 000013 = User Function SALFUN
//{HT} 000115 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000218 = User Function RLODONTO
//{HT} 000291 = Static Function RPRLODONT(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000366 = User Function grauinst
//{HT} 000446 = Static Function CriaLista(pLista)
//{HT} 000456 = Static Function GrInstA(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000547 = User Function GPER180HT
//{HT} 000596 = Static Function MEU180R(Cabec1,Cabec2,Titulo,nLin)
//{HT} ================================================================================
#INCLUDE "protheus.ch"
User Function SALFUN
   //=====================================================//
   //NOMEAR: SALFUN.PRW
   //NOMEFU: SALFUN
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1         := "Relaciona salarios liquidos dos funcionarios."
   Local cDesc2         := "Matriculas 410 e 762 extraidas de SRD010"
   Local cDesc3         := "Salarios Liquidos Dos Funcionarios"
   Local cPict          := ""
   Local titulo        := "Salarios Liquidos Dos Funcionarios"
   Local nLin          := 80
   Local Cabec1        := "Salarios Liquidos Dos Funcionarios"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "SALFUN"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "SALLIQFUNC"
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "SALFUN"
   Private cString   := "SRD"
   dbSelectArea("SRD")
   dbSetOrder(1)
   aperg:={}//  1     2    3                            4        5   6 7  8           9           10    11
   aadd(aperg,{cperg,"01","12 Meses a Partir de Do AnoMes.......:","mv_ch1","C", 6,0,"MV_PAR01", "naovazio" , ""  ,"G"})
   aadd(aperg,{cperg,"02","Da Matricula....:"       ,"mv_ch2","C", 6,0,"MV_PAR02", ""   , "SRA","G"})
   aadd(aperg,{cperg,"03","Ate a Matricula.:"       ,"mv_ch3","C", 6,0,"MV_PAR03", "naovazio" , "SRA","G"})
   aadd(aperg,{cperg,"04","Do Centro de C..:"       ,"mv_ch4","C", 9,0,"MV_PAR04", ""         , "CTT","G"})
   aadd(aperg,{cperg,"05","Ate o C.C.......:"       ,"mv_ch5","C", 9,0,"MV_PAR05", "naovazio" , "CTT","G"})
   aadd(aperg,{cperg,"06","Situacao Folha.(*ADFT)..:"     ,"mv_ch6","C", 5,0,"MV_PAR06", "naovazio" , ""   ,"G"})
   aadd(aperg,{cperg,"07","Ordem...........:"             ,"mv_ch7","N", 1,0,"MV_PAR07", ""       , ""   ,"C","Nome","CC+Nome"})
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek( cPerg  )
      for e:=1 to len(aperg)
         RecLock("SX1",.T.)
         sx1->X1_GRUPO   :=aperg[e][01]
         sx1->X1_ORDEM   :=aperg[e][02]
         sx1->X1_PERGUNT :=aperg[e][03]
         sx1->X1_VARIAVL :=aperg[e][04]
         sx1->X1_TIPO    :=aperg[e][05]
         sx1->X1_TAMANHO :=aperg[e][06]
         SX1->X1_DECIMAL :=aperg[e][07]
         sx1->X1_VAR01   :=aperg[e][08]
         sx1->X1_VALID   :=aperg[e][09]
         sx1->X1_F3      :=aperg[e][10]
         sx1->X1_GSC     :=aperg[e][11]
         if aperg[e][11]=="C"
            sx1->X1_DEF01   :=aperg[e][12]
            sx1->X1_DEF02   :=aperg[e][13]
         ENDIF
         MsUnlock()
      next
   endif
   pergunte(cPerg,.F.)
   vmv_par06:="("
   if "*"$MV_PAR06
      vmv_par06+="' ',"
   endif
   if "A"$MV_PAR06
      vmv_par06+="'A',"
   endif
   if "F"$MV_PAR06
      vmv_par06+="'F',"
   endif
   if "T"$MV_PAR06
      vmv_par06+="'T',"
   endif
   if "D"$MV_PAR06
      vmv_par06+="'D',"
   endif
   VMV_PAR06:=LEFT(VMV_PAR06,LEN(VMV_PAR06)-1)+")"
   MV_PAR06:=VMV_PAR06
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
//****************************************************************
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: RL_SALFUN.PRW
   //NOMEFU: RUNREPORT(CABE
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   VFILIAL:=XFILIAL("SRD")
   cquery:="SELECT RD_FILIAL, RD_DATARQ, RD_MAT, RA_NOME, RA_CC, RA_SITFOLH, SUM(RD_VALOR) AS VALOR"
   cquery+=" FROM SRD010 RD, SRA010 RA"
   cquery+=" WHERE RD.D_E_L_E_T_<>'*'"
   cquery+=" AND (RD_PD='410' OR RD_PD='762')"
   cquery+=" AND RD_FILIAL='"+VFILIAL+"'"
   cquery+=" AND RD_DATARQ>='"+MV_PAR01+"'"
   cquery+=" AND RD_MAT>='"+MV_PAR02+"' AND RD_MAT<='"+MV_PAR03+"'"
   cquery+=" AND RD_MAT=RA_MAT"
   cquery+=" AND RD_FILIAL=RA_FILIAL"
   cquery+=" AND RA_NASC>''"
   cquery+=" AND RA_CC>='"+MV_PAR04+"'AND RA_CC<='"+MV_PAR05+"'"
   cquery+=" AND RA_SITFOLH IN "+vMV_PAR06
   cquery+=" GROUP BY RD_FILIAL, RD_DATARQ, RD_MAT, RA_NOME, RA_CC, RA_SITFOLH"
   IF MV_PAR07==1
      cquery+=" ORDER BY RA_NOME, RD_DATARQ"
   ELSE
      cquery+=" ORDER BY RA_CC, RA_NOME, RD_DATARQ"
   ENDIF
   // MEMOWRITE("C:\SALFUN.TXT",CQUERY)
   cQuery:=ChangeQuery(cQuery)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"PHM",.f.,.t.)
   dbgotop()
   cabec2:="Matric  Nome"+space(31)
   aMes:={"/Jan","/Fev","/Mar","/Abr","/Mai","/Jun","/Jul","/Ago","/Set","/Out","/Nov","/Dez"}
   nano:=val(left(mv_par01,4))
   nmes:=val(right(mv_par01,2))
   ameses:={}
   maxmes:=mv_par01
   for mm:=1 to 12
      cabec2+=padl(nano,4,"0")+aMes[nmes]+space(5)
      aadd(ameses,padl(nano,4,"0")+padl(nmes,2,"0"))
      maxmes:=padl(nano,4,"0")+padl(nmes,2,"0")
      nmes+=1
      if nmes>12
         nmes:=1
         nano+=1
      endif
   next
   cabec2+="Media     C.Cust."
   SetRegua(RecCount())
   dbGoTop()
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 59
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      vmat :=phm->rd_mat
      VCC :=PHM->RA_CC
      @nlin,000 psay phm->rd_mat+phm->ra_sitfolh
      @nlin,008 psay left(phm->ra_nome,30)
      ncol:=041
      avalores:={0,0,0,0,0,0,0,0,0,0,0,0}
      do while !eof() .and. vmat==phm->rd_mat .and. phm->rd_datarq<=maxmes
         xpos:=ascan(ameses,phm->rd_datarq)
         if xpos<1 .or. xpos>12
            alert(phm->rd_mat+"/"+phm->rd_datarq)
            dbskip()
            exit
         endif
         avalores[xpos]:=phm->valor
         dbskip()
      enddo
      vmedia:=0
      vpgtos:=0
      for e:=1 to 12
         @nlin,ncol psay avalores[e] picture"@E 999,999.99"
         vmedia+=avalores[e]
         if avalores[e]>0
            vpgtos+=1
         endif
         ncol+=13
      next
      @nlin,ncol psay vmedia/vpgtos picture"@E 999,999.99"
      @NLIN,NCOL+12 PSAY VCC
      nlin+=1
      //dbSkip() JA HOUVE AVANCO NO WHILE ANTERIOR
   EndDo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//****************************************************************
User Function RLODONTO
   //=====================================================//
   //NOMEAR: RL_SALFUN.PRW
   //NOMEFU: RLODONTO
   //INICIO: 07/04/15
   //APL001: titulares e dependentes plano odontologico (verbas 452 e 819) - HOMERO
   //CHM001: menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Convênio Odontológico - Titulares e Dependentes"
   Local cPict          := ""
   Local titulo        := "Convênio Odontológico - Titulares e Dependentes"
   Local nLin          := 80
   Local Cabec1        := "Matric  Titular/Dependentes            C.P.F.               Vlr.Tit   Vlr.Depend"
   //                                                                                   999,999.99   999,999.99
   //                          01234567890123456789012345678901234567890123456789012345678901234567890123456789
   //                                    1         2         3         4         5         6         7
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "P"
   Private nomeprog     := "RLODONTOLO"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "RLODONTOLO"
   Private aPerg     :={}
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "RLODONTOLO"
   Private cString   := ""
   //               1          2                     3       4   5    6      7       8   9  0 1
   //..   Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Do Dia .....?"   , "mv_ch1", "D",  8 , 0 ,"MV_PAR01","G","","","",0,"" })
   aAdd( aPerg , { "02", "Ate o Dia...?"   , "mv_ch2", "D",  8 , 0 ,"MV_PAR02","G","","","",0,"" })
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
         X1_PRESEL  WITH APERG[nn,12], X1_F3 WITH APERG[NN,13]
         MsUnlock()
      End
   Next
   pergunte(cPerg,.T.,"Titulares e Dependentes de Convênios")
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RPRLODONT(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RPRLODONT(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cQuery:="SELECT RHS_FILIAL, RHS_MAT, RA_NOME, RA_CIC, RHS_ORIGEM, RHS_CODIGO, RHS_TPFORN, RHS_CODFOR, RHS_VLRFUN, RHS_VLREMP"
   cQuery+=" FROM RHS010 RHS"
   cQuery+=" INNER JOIN SRA010 SRA ON (RHS_FILIAL=RA_FILIAL AND RHS_MAT=RA_MAT AND SRA.D_E_L_E_T_=' ')"
   cQuery+=" WHERE RHS_DATA>='"+DTOS(MV_PAR01)+"' AND RHS_DATA<='"+DTOS(MV_PAR02)+"'"
   cQuery+=" AND RHS.D_E_L_E_T_=' '"
   cQuery+=" AND RHS_PD IN ('452','470') AND RHS_TPFORN='2'"
   cQuery+=" AND RHS_FILIAL='"+XFILIAL("RHS")+"' "
   cQuery+=" ORDER BY RHS_FILIAL, RA_NOME, RHS_CODIGO "
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TDRF",.T.,.T.)
   dbselectarea("TDRF")
   dbgotop()
   VMAT :=''
   vttit:=0
   vtdep:=0
   do while !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      if vmat<>tdrf->rhs_mat
         vmat:=tdrf->rhs_mat
         @nlin,000 psay tdrf->rhs_mat+' '+tdrf->ra_nome+'    '+tdrf->ra_cic
         @nlin,057 psay tdrf->RHS_VLREMP PICTURE "@e 999,999.99"
         vttit:=vttit+tdrf->RHS_VLREMP
         nlin:=nlin+1
         dbskip()
         loop
      endif
      if !empty(tdrf->rhs_codigo) .and. tdrf->rhs_origem='2'
         // dependentes
         dbselectarea("SRB")
         dbsetorder(1) // FILIAL+MAT
         dbseek(tdrf->rhs_filial+tdrf->rhs_mat)
         do while !eof() .and. tdrf->rhs_mat==srb->rb_mat
            if srb->rb_cod==tdrf->rhs_codigo
               @nlin,007 psay srb->rb_nome+'    '+srb->rb_cic
               @nlin,070 psay tdrf->RHS_VLRfun PICTURE "@e 999,999.99"
               vtdep:=vtdep+tdrf->RHS_VLRfun
               nlin:=nlin+1
            endif
            dbskip()
         enddo
      endif
      if !empty(tdrf->rhs_codigo) .and. tdrf->rhs_origem='3'
         // agregados
         dbselectarea("RHM")
         dbsetorder(1) // filial+mat+tpforn+codfor+codigo
         dbseek(tdrf->rhs_filial+tdrf->rhs_mat+tdrf->rhs_tpforn+tdrf->rhs_codfor+tdrf->rhs_codigo)
         @nlin,007 psay rhm->rhm_nome+'    '+rhm->rhm_cpf
         @nlin,070 psay tdrf->RHS_VLRfun PICTURE "@e 999,999.99"
         vtdep:=vtdep+tdrf->RHS_VLRfun
         nlin:=nlin+1
      endif
      dbselectarea("TDRF")
      dbSkip()
   EndDo
   @nlin,030 psay "Totais  =>"
   @nlin,057 psay vttit PICTURE "@e 999,999.99"
   @nlin,070 psay vtdep PICTURE "@e 999,999.99"
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//********************************************************
User Function grauinst
   //=====================================================//
   //NOMEAR: SALFUN.PRW
   //NOMEFU: GRAUINST
   //INICIO: 13/10/17
   //APL001: RELACAO DE GRAU DE INSTRUCAO POR FUNCIONARIO POR CENTRO DE CUSTO.
   //CHM001: MENU PRINCIPAL
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Relaciona funcionarios e graus de instrucao  "
   Local cDesc2         := "por centro de custo."
   Local cDesc3         := "Grau de Instrução dos Funcionarios"
   Local cPict          := ""
   Local titulo        := "Grau de Instrução dos Funcionarios"
   Local nLin          := 80
   Local Cabec1        := "Grau de Instrução dos Funcionarios"
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "GRAUINST"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "GRAUINSTRU"
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "GRAUINST"
   Private cString   := "SRD"
   aperg:={}//  1     2    3                            4        5   6 7  8           9           10    11 12 13
   aadd(aperg,{cperg,"01","Da Matricula....:"        ,"mv_ch1","C", 6,0,"MV_PAR01", ""         , "SRA","G","",""})
   aadd(aperg,{cperg,"02","Ate a Matricula.:"        ,"mv_ch2","C", 6,0,"MV_PAR02", "naovazio" , "SRA","G","",""})
   aadd(aperg,{cperg,"03","Do Centro de C..:"        ,"mv_ch3","C", 9,0,"MV_PAR03", ""         , "CTT","G","",""})
   aadd(aperg,{cperg,"04","Ate o C.C.......:"        ,"mv_ch4","C", 9,0,"MV_PAR04", "naovazio" , "CTT","G","",""})
   aadd(aperg,{cperg,"05","Admitido de.....:"        ,"mv_ch5","D", 8,0,"MV_PAR05", "naovazio" , ""   ,"G","",""})
   aadd(aperg,{cperg,"06","Admitido ate....:"        ,"mv_ch6","D", 8,0,"MV_PAR06", "naovazio" , ""   ,"G","",""})
   aadd(aperg,{cperg,"07","Situacao Folha.(*ADFT)..:","mv_ch7","C", 5,0,"MV_PAR07", "naovazio" , ""   ,"G","",""})
   aadd(aperg,{cperg,"08","Categoria (ACDEGHIJMPST):","mv_ch8","C",15,0,"MV_PAR08", "naovazio" , ""   ,"G","",""})
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek( cPerg  )
      for e:=1 to len(aperg)
         RecLock("SX1",.T.)
         sx1->X1_GRUPO   :=aperg[e][01]
         sx1->X1_ORDEM   :=aperg[e][02]
         sx1->X1_PERGUNT :=aperg[e][03]
         sx1->X1_VARIAVL :=aperg[e][04]
         sx1->X1_TIPO    :=aperg[e][05]
         sx1->X1_TAMANHO :=aperg[e][06]
         SX1->X1_DECIMAL :=aperg[e][07]
         sx1->X1_VAR01   :=aperg[e][08]
         sx1->X1_VALID   :=aperg[e][09]
         sx1->X1_F3      :=aperg[e][10]
         sx1->X1_GSC     :=aperg[e][11]
         sx1->X1_DEF01   :=aperg[e][12]
         sx1->X1_DEF02   :=aperg[e][13]
         MsUnlock()
      next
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
   RptStatus({|| GrInstA(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function CriaLista(pLista)
   local rlista:='('
   local e:=1
   for e:=1 to len(alltrim(plista))
      rlista:=rlista+"'"+substr(plista,e,1)+"'"
   next
   rlista:=strtran(rlista,"''","','")
   rlista:=strtran(rlista,"*"," ")
   rlista:=rlista+")"
return rlista
Static Function GrInstA(Cabec1,Cabec2,Titulo,nLin)
   // relatorio analitico
   Local nOrdem
   VFILIAL:=XFILIAL("SRD")
   MVPAR07:=crialista(mv_par07)
   mvpar08:=crialista(mv_par08)
   cquery:="SELECT RA_FILIAL, RA_MAT, RA_CC, CTT_DESC01, RA_NOME, RA_RG, RA_NASC, RA_ADMISSA, RA_DEMISSA, X5_DESCRI, RA_CATFUNC"
   cquery+=" FROM SRA010 RA"
   cquery+=" LEFT JOIN CTT010 CC ON (RA_FILIAL=CTT_FILIAL AND RA_CC=CTT_CUSTO AND CC.D_E_L_E_T_=' ')"
   cquery+=" LEFT JOIN SX5010 X5 ON (RA_FILIAL=X5_FILIAL AND RA_GRINRAI=X5_CHAVE AND X5_TABELA='26' AND X5.D_E_L_E_T_=' ')"
   cquery+=" WHERE RA_FILIAL='"+vfilial+"'"
   cquery+=" AND RA_MAT>='"+mv_par01+"'"
   cquery+=" AND RA_MAT<='"+mv_par02+"'"
   cquery+=" AND RA_CC>='"+mv_par03+"'"
   cquery+=" AND RA_CC<='"+mv_par04+"'"
   cquery+=" AND RA_ADMISSA>='"+dtos(mv_par05)+"'"
   cquery+=" AND RA_ADMISSA<='"+dtos(mv_par06)+"'"
   cquery+=" AND RA_SITFOLH IN "+mvPar07
   cquery+=" AND RA_CATFUNC IN "+mvpar08
   cquery+=" ORDER BY RA_CC, X5_DESCRI, RA_NOME"
   MEMOWRITE("C:\tmp\grinst.TXT",CQUERY)
   cQuery:=ChangeQuery(cQuery)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"PHM",.f.,.t.)
   dbgotop()
   SetRegua(RecCount())
   CONTROLE:=phm->ra_cc
   resumo:={}
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 59
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
         @NLIN,001 PSAY "Centro de Custo"
         @NLIN,053 PSAY "Matric Nome"
         @NLIN,092 PSAY "Rg"
         @NLIN,109 PSAY "Nascimen     Admissao     Demissao     Grau de Instrucao"
         @NLIN,205 PSAY "CF"
         nlin:=nlin+1
         @nlin,001 psay replicate("-",200)
         nlin:=nlin+1
      Endif
      IF CONTROLE<>phm->ra_cc
         CONTROLE:=phm->ra_cc
         nlin:=nlin+1
      endif
      @nlin,001 psay phm->ra_cc+" "+phm->ctt_desc01
      @nlin,053 psay phm->ra_mat+" "+phm->ra_nome
      @nlin,092 psay phm->ra_rg
      @nlin,109 psay stod(phm->ra_nasc)
      @nlin,122 psay stod(phm->ra_admissa)
      @nlin,135 psay stod(phm->ra_demissa)
      @nlin,148 psay phm->x5_descri
      @nlin,205 psay phm->ra_catfunc
      pos:=ascan(resumo,{|x| x[1]==phm->ra_cc .and. x[3]==phm->x5_descri})
      if pos==0
         aadd(resumo,{phm->ra_cc, phm->ctt_desc01, phm->x5_descri, 1})
      else
         resumo[pos][4]:=resumo[pos][4]+1
      endif
      //          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
      //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
      // Centro de Custo                                     Matric Nome                            Rg               Nascimen     Admissao     Demissao     Grau de Isntrucao                                        CF
      // 123456789 1234567890123456789012345678901234567890  123456 123456789012345678901234567890  123456789012345  88/88/88     88/88/88     88/88/88     1234567890123456789012345678901234567890123456789012345  1
      //          123456789 1234567890123456789012345678901234567890  1234567890123456789012345678901234567890123456789012345 9999
      nlin+=1
      dbSkip()
   EndDo
   nLin := 80
   for pos:=1 to len(resumo)
      If nLin > 59
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      endif
      @nlin,010 psay resumo[pos][1]
      @nlin,020 psay resumo[pos][2]
      @nlin,062 psay resumo[pos][3]
      @nlin,119 psay resumo[pos][4] picture "@e 9999"
      nlin:=nlin+1
   next
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//*************************************************************************
User Function GPER180HT
   //=====================================================//
   //NOMEAR: RL_SALFUN.PRW
   //NOMEFU: GPER180HT
   //INICIO: 23/02/2018
   //APL001: INSS RETIDO POR CENTRO DE CUSTO - MACHADO / VITOR
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "INSS retido por centro de Custo"
   Local cDesc2         := "Baseado em GPER180 de 02/06/2017 cfe chamado 2227567 "
   Local cDesc3         := "RELAÇÄO NOMINAL DO I.N.S.S. RETIDO"
   Local cPict          := ""
   Local titulo        := "RELAÇÄO NOMINAL DO I.N.S.S. RETIDO"
   Local nLin          := 80
   Local Cabec1        := "FIL C. CUSTO             MATR.  NOME FUNCIONARIO               SALARIO CONTRIB. SALARIO CONTRIB.  SALARIO CONTRIB.       I.N.S.S."
   Local Cabec2        := "                                                                 ATE O LIMITE    ACIMA DO LIMITE      T O T A L            RETIDO"
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "MEU180"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "MEU180"
   Private cString    := "SRA"    // alias do arquivo principal
   Private cPerg    := "GP180R"
   Pergunte(cPerg,.t.)
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| MEU180R(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function MEU180R(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   Local cFiltro  := ""
   Local cSitQuery := ""
   Local cCatQuery := ""
   Local nReg  := 0
   // Variaveis de Acesso do Usuario
   Local cAcessaSRA := &( " { || " + ChkRH( "GPER180" , "SRA" , "2" ) + " } " )
   Local aPerAberto    := {}
   Local aPerFechado   := {}
   Local aVerbasFunc   := {}
   Local aVerbas       := {}
   Local x    := 0
   Local nInss  := nSalAte   := nSalAci  := 0
   Local cTitCC := ""
   Local cTitFil := ""
   Local xQuebra
   Local cOrdem  := ""
   // Carregar os Mnemonicos
   SetMnemonicos(Nil,Nil,.T.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Variaveis utilizadas para parametros                         ?
   //?mv_par01        //  Filial                                   ?
   //?mv_par02        //  Centro de Custo                          ?
   //?mv_par03        //  Matricula                                ?
   //?mv_par04        //  Relat.= 1-Folha/2-13?alario/3-Totalizado?
   //?mv_par05        //  Situacoes                                ?
   //?mv_par06        //  Categorias                               ?
   //?mv_par07        //  Imprime C.C em Outra Pagina              ?
   //?mv_par08        //  Mes/Ano Competencia                      ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Private nTipRel   := mv_par04
   Private cSituacao := mv_par05
   Private cCategoria:= mv_par06
   Private lSalta    := If( mv_par07 == 1 .and. nOrdem == 2, .T. , .F. )
   Private cMesArqRef:= mv_par08
   Private dDtRefe   := ctod( "01/" + SubStr(mv_par08,1,2)+"/"+SubStr(mv_par08,3,4), "DDMMYY" )
   Private cMes      := StrZero(Month(dDtRefe),2)
   Private cAno      := StrZero(Year(dDtRefe),4)
   Private aLinha   	:= {{"Totais",0,0,0,0,0}}
   dbSelectArea(cString)
   dbSetOrder(1)
   SetRegua(RecCount())
   dbGoTop()
   // COLETA DE DADOS
   cAliasQry := GetNextAlias()
   // Modifica variaveis para a Query
   For nReg:=1 to Len(cSituacao)
      cSitQuery += "'"+Subs(cSituacao,nReg,1)+"'"
      If ( nReg+1 ) <= Len(cSituacao)
         cSitQuery += ","
      EndIf
   Next nReg
   cCatQuery := ""
   For nReg:=1 to Len(cCategoria)
      cCatQuery += "'"+Subs(cCategoria,nReg,1)+"'"
      If ( nReg+1 ) <= Len(cCategoria)
         cCatQuery += ","
      EndIf
   Next nReg
   // Transforma parametros do tipo Range em expressao ADVPL para ser utilizada no filtro
   MakeSqlExpr(cPerg)
   cquery:="SELECT RA_FILIAL, RA_CC, RA_MAT, RA_NOME, RA_SITFOLH, RA_CATFUNC, RA_PROCES"
   cquery+="  FROM SRA010 SRA""
   cquery+="  WHERE RA_SITFOLH IN ("+Upper(cSitQuery)+")"
   cquery+="  AND RA_CATFUNC IN ("+Upper(cCatQuery)+")"
   IF !EMPTY(MV_PAR01)
      cQuery+="  AND "+MV_PAR01
   ENDIF   
   IF !EMPTY(MV_PAR02)
      cquery+="  AND "+MV_PAR02 
   ENDIF   
   IF !EMPTY(MV_PAR03)
	   cquery+="  AND "+MV_PAR03
	ENDIF   
   cquery+="  AND D_E_L_E_T_=' '"
   cquery+="  ORDER BY RA_FILIAL,RA_CC,RA_MAT"
   cQuery:= ChangeQuery( cQuery )
   memowrite("c:\temp\inss180.txt",cquery)
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), cAliasQry, .t., .t. )
   dbgotop()
   // Carregar os periodos abertos (aPerAberto) e/ou os periodos
   // fechados (aPerFechado), de acordo com uma determinada competencia
   fRetPerComp( cMes, cAno, Nil, Nil, Nil, @aPerAberto, @aPerFechado)
   SetRegua(Reccount())
   While !(cAliasQry)->( EOF() )
      // Consiste Filiais e Acessos
      If !( (cAliasQry)->RA_FILIAL $ fValidFil() ) .Or. !Eval( cAcessaSRA )
         (cAliasQry)->(DbSkip())
         Loop
      EndIf
      nInss    := nSalAte := nSalAci := 0
      nInss    := nSalAte := nSalAci := 0
      cProcesso:= (cAliasQry)->RA_PROCES 
      CC_ANT   := (cAliasQry)->RA_CC
      aVerbas  := {}
      cRoteiro := If((cAliasQry)->RA_CATFUNC $ "A*P", fGetCalcRot("9"), fGetCalcRot("1")) //"FOL"
      aAdd( aVerbas, {fGetCodFol("0064")} ) // Pega INSS da Folha
      aAdd( aVerbas, {fGetCodFol("0065")} ) // Pega INSS de F‚rias
      aAdd( aVerbas, {fGetCodFol("0013")} ) // Pega Salario Contribui‡„o Ate o Limite Base ( Folha )
      aAdd( aVerbas, {fGetCodFol("0014")} ) // Pega Salario Contribui‡„o Acima do Limite Base ( Folha )
      aAdd( aVerbas, {fGetCodFol("0221")} ) // Base Inss Aut./Pro-Labore 15%
      aAdd( aVerbas, {fGetCodFol("0225")} ) // Base Inss Aut./Pro-Labore 20%
      aAdd( aVerbas, {fGetCodFol("0070")} ) // Pega Inss 13o.
      aAdd( aVerbas, {fGetCodFol("0019")} ) // Pega Salario Contribui‡„o Ate o Limite Base ( 13?Salario )
      aAdd( aVerbas, {fGetCodFol("0020")} ) // Pega Salario Contribui‡„o Acima do Limite Base (13?Salario)
      // Retorna as verbas do funcionario, de acordo com os periodos selecionados
      aVerbasFunc := RetornaVerbasFunc( (cAliasQry)->RA_FILIAL  ,;  // Filial do funcionario corrente
      (cAliasQry)->RA_MAT     ,;  // Matricula do funcionario corrente
      NIL     ,;  // Centro de Custo da verba (opcional)
      cRoteiro     ,;  // Roteiro selecionado na pergunte
      aVerbas    ,;  // Array com as verbas que dever? ser listadas. Se NIL retorna todas as verbas.
      aPerAberto     ,;  // Array com os Periodos e Numero de pagamento abertos
      aPerFechado  )    // Array com os Periodos e Numero de pagamento fechados
      For x:= 1 To Len( aVerbasFunc ) Step 1
         nInss  += Iif((aVerbasFunc[x,3] == fGetCodFol("0070") .Or. aVerbasFunc[x,3] == fGetCodFol("0064")) .Or. (aVerbasFunc[x,3] == fGetCodFol("0065")), aVerbasFunc[x,7], 0 )
         nSalAte+= Iif((aVerbasFunc[x,3] == fGetCodFol("0019") .Or. aVerbasFunc[x,3] $ fGetCodFol("0013")+"/"+fGetCodFol("0221")), aVerbasFunc[x,7], 0 )
         nSalAci+= Iif((aVerbasFunc[x,3] == fGetCodFol("0020") .Or. aVerbasFunc[x,3] $ fGetCodFol("0014")+"/"+fGetCodFol("0225")), aVerbasFunc[x,7], 0 )
      Next x             
      //totaliza por CC
      apos:=ascan(alinha,{|x| x[1]==CC_ANT})
      if apos==0
         aadd(alinha,{CC_ANT,0,0,0,0,0})
         apos:=ascan(alinha,{|x| x[1]==CC_ANT})
      endif
      // acum CC
      if nSalAte+nSalAci+nInss>0  
      	//considera apenas funcionários que tenha valores, independente da situação.
	      alinha[apos][2]:=alinha[apos][2]+1   
	      alinha[1][2]   :=alinha[1][2]+1
	   endif   
      alinha[apos][3]:=alinha[apos][3]+nSalAte
      alinha[apos][4]:=alinha[apos][4]+nSalAci
      alinha[apos][5]:=alinha[apos][5]+(nSalAte+nSalAci)
      alinha[apos][6]:=alinha[apos][6]+nInss
      // acum Geral
      alinha[1][3]:=alinha[1][3]+nSalAte
      alinha[1][4]:=alinha[1][4]+nSalAci
      alinha[1][5]:=alinha[1][5]+(nSalAte+nSalAci)
      alinha[1][6]:=alinha[1][6]+nInss
      (cAliasQry)->(DbSkip())
      IncRegua()
   EndDo
   If Select(cAliasQry) > 0
      (cAliasQry)->(dbCloseArea())
   EndIf
   dbSelectArea( "SRA" )
   Set Filter to
   dbSetOrder(1)
   // inicia impressao
   filcorr:=xFilial("SRA")
   for e:=2 to len(alinha)
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      if alinha[e][4]+alinha[e][5]+alinha[e][6]>0
         @nlin,000 psay "TOTAL C.CUSTO -> "+ alinha[e][1]+" - "+DescCc(alinha[e][1],filcorr) +"  ("+str(alinha[e][2],3,0)+" Fun)"
         @NLIN,065 PSAY TRANSFORM(alinha[e][3],"@E 999,999,999.99")
         @NLIN,080 PSAY TRANSFORM(alinha[e][4],"@E 999,999,999.99")
         @NLIN,095 PSAY TRANSFORM(alinha[e][5],"@E 999,999,999.99")
         @NLIN,110 PSAY TRANSFORM(alinha[e][6],"@E 999,999,999.99")
         nLin := nLin + 1                         
      endif
   next    
   @nlin,000 psay alinha[1][1]
   @nlin,015 psay "("+str(alinha[1][2],3,0)+" Fun)"
   @NLIN,065 PSAY TRANSFORM(alinha[1][3],"@E 999,999,999.99")
   @NLIN,080 PSAY TRANSFORM(alinha[1][4],"@E 999,999,999.99")
   @NLIN,095 PSAY TRANSFORM(alinha[1][5],"@E 999,999,999.99")
   @NLIN,110 PSAY TRANSFORM(alinha[1][6],"@E 999,999,999.99")
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//************************************************************
