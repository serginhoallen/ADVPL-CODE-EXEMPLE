//{HT} ================================================================================
//{HT} 000008 = User Function RecIcm
//{HT} 000088 = Static Function RECICM1(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000176 = Static Function pmmes(pd)
//{HT} 000190 = Static Function stod(pd)
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
User Function RecIcm
   //=====================================================//
   //NOMEAR: RECICM.PRW
   //NOMEFU: RECICM
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local aPerg :={}
   Local cDesc1        := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2        := "de acordo com os parametros informados pelo usuario."
   Local cDesc3        := "Recibo de Icms Sobre Frete"
   Local cPict         := ""
   Local titulo        := "Recibo de Icms Sobre Frete"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd    := {}
   Private lEnd        := .F.
   Private lAbortPrint := .F.
   Private CbTxt       := ""
   Private limite      := 80
   Private tamanho     := "P"
   Private nomeprog    := "RECICM" // Coloque aqui o nome do programa para impressao no cabecalho
   Private nTipo       := 18
   Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey    := 0
   Private cPerg       := "RECICM"
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "RECICM" // Coloque aqui o nome do arquivo usado para impressao em disco
   Private cString := "SF2"
   dbSelectArea("SF2")
   dbSetOrder(1)
   //..           Ordem    Perguntas           Variavel  Tipo Tam Dec  Variavel  GSC
   aAdd( aPerg , { "01", "Série da Nota.....?", "mv_ch1", "C",  3 , 0 ,"MV_PAR01","G","","","",""})
   aAdd( aPerg , { "02", "Da Nota...........?", "mv_ch2", "C",  9 , 0 ,"MV_PAR02","G","","","",""})
   aAdd( aPerg , { "03", "Recibo para o.....?", "mv_ch3", "N",  1 , 0 ,"MV_PAR03","C","Cliente","Fornecedor","Transportador","S"})
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg )
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         SX1->X1_GRUPO   := cPerg
         SX1->X1_ORDEM   := aPerg[nn,01]
         SX1->X1_PERGUNT := aPerg[nn,02]
         SX1->X1_VARIAVL := aPerg[nn,03]
         SX1->X1_TIPO    := aPerg[nn,04]
         SX1->X1_TAMANHO := aPerg[nn,05]
         SX1->X1_DECIMAL := aPerg[nn,06]
         SX1->X1_VAR01   := aPerg[nn,07]
         SX1->X1_GSC     := aPerg[nn,08]
         SX1->X1_XDEF01  := aPerg[nn,09]
         SX1->X1_XDEF02  := aPerg[nn,10]
         SX1->X1_XDEF03  := aPerg[nn,11]
         SX1->X1_PYME    := aPerg[nn,12]
         MsUnlock()
      Next
   End
   pergunte(cPerg,.t.)
   MV_PAR02:=PADL(ALLTRIM(MV_PAR02),9,"0")
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RECICM1(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
//**************************************************************************************
Static Function RECICM1(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //NOMEAR: RECICM.PRW
   //NOMEFU: RECICM1(CABEC1
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nOrdem
   dbSelectArea(cString)
   dbSetOrder(1)
   DBSeek(xFIlial("SF2")+mv_par02+mv_par01)
   SetRegua(RecCount())
   While !EOF() .and. xFilial("SF2")==sf2->f2_filial .AND. SF2->F2_DOC==MV_PAR02
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 8
      Endif
      if MV_PAR03==1
         DBSelectArea("SA1")
         DBSetOrder(1)
         DBSeek(xFilial("SA1")+SF2->F2_CLIENTE)
      elseif MV_PAR03==2
         DBSelectArea("SA2")
         DBSetOrder(1)
         DBSeek(xFilial("SA2")+SF2->F2_CLIENTE)
      elseif MV_PAR03==3
         DBSelectArea("SA4")
         DBSetOrder(1)
         DBSeek(xFilial("SA4")+SF2->F2_TRANSP)
      endif
      DBSelectArea("SD2")
      DBSetOrder(3)
      DBSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE)
      DBSelectArea("SC5")
      DBSetOrder(1)
      DBSeek(xFilial("SC5")+SD2->D2_PEDIDO)
      DBSelectArea("SA4")
      DBSetOrder(1)
      DBSeek(xFilial("SA4")+SF2->F2_TRANSP)
      @nlin, 010 psay replicate("=",60) ; nlin++
      @nlin, 010 psay sm0->m0_nomecom  ; nlin++
      @nlin, 010 psay "C.N.P.J.: "+alltrim(sm0->m0_cgc)+"    Insc. Est.: "+alltrim(sm0->m0_insc) ; nlin++
      @nlin, 010 psay alltrim(sm0->m0_endent) ; nlin++
      @nlin, 010 psay "Fone : "+alltrim(sm0->m0_tel)+" - "+alltrim(sm0->m0_cident)+" - "+alltrim(sm0->m0_estent) ; nlin++
      @nlin, 010 psay replicate("=",60) ; nlin+=3
      @nlin, 030 psay "===========          R$ "+transform(SC5->C5_FRIICM,"@E 999,999.99"); nlin++ // C5_FRIVAL //sf2->f2_friICM
      @nlin, 030 psay "R E C I B O"; nlin++
      @nlin, 030 psay "==========="; nlin+=2
      cExt:=PADR(Extenso(sf2->f2_friICM), 163, "*" )
      if MV_PAR03==1
         @nlin,10 psay padr("Recebi(emos) de "+alltrim(sa1->a1_nome),60,"*")  ; nlin+=2
      elseif MV_PAR03==2
         @nlin,10 psay padr("Recebi(emos) de "+alltrim(sa2->a2_nome),60,"*")  ; nlin+=2
      elseif MV_PAR03==3
         @nlin,10 psay padr("Recebi(emos) de "+alltrim(sa4->a4_nome),60,"*")  ; nlin+=2
      endif
      @nlin,10 psay "a importancia de "+substr(cExt,001,43)                         ; nlin++
      @nlin,10 psay substr(cExt,044,60)                                             ; nlin++
      @nlin,10 psay substr(cExt,104,60)                                             ; nlin+=2
      @nlin,10 psay "Correspondente a ICMS Substituicao Tributaria do Frete Refe-"  ; nlin++
      @nlin,10 psay "rente a Nossa Nota Fiscal Eletronica " ; NLIN++
      @NLIN,10 PSAY "Serie "+sf2->f2_serie+", Numero: "+sf2->f2_doc      ; nlin+=2
      @nlin,10 psay "Placa do Veiculo.: "+SF2->F2_VEICUL1  ; nlin++
      @nlin,10 psay "Motorista........: "+SF2->F2_MOTORIS  ; nlin+=2
      @nlin,10 psay padc(alltrim(sm0->m0_cident)+", "+str(day(date()),2,0)+" de "+pmmes(date())+" de "+str(year(date()),4,0)+".",60) ; nlin+=4
      @nlin,10 psay padc(replicate("_",len(alltrim(sm0->m0_nomecom))),60) ;nlin++
      @nlin,10 psay padc(                  alltrim(sm0->m0_nomecom)  ,60) ;nlin++
      nlin:=60
      DBSELECTAREA("SF2")
      dbSkip() // Avanca o ponteiro do registro no arquivo
   EndDo
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//************************************************************************
Static Function pmmes(pd)
   //=====================================================//
   //NOMEAR: RECICM.PRW
   //NOMEFU: PMMES(PD)
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   ra:={"Janeiro","Fevereiro","Marco","Abril","Maio","Junho","Julho","Agosto","Setembro","Outubro","Novembro","Dezembro"}
return ra[month(pd)]
//************************************************************************
Static Function stod(pd)
   //=====================================================//
   //NOMEAR: RECICM.PRW
   //NOMEFU: STOD(PD)
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   local d:=substr(pd,7,2)
   local m:=substr(pd,5,2)
   local a:=substr(pd,1,4)
return ctod(d+"/"+m+"/"+a)
//************************************************************************
