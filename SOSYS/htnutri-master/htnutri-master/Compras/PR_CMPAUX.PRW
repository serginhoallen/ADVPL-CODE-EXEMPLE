//{HT} ================================================================================
//{HT} 000009 = user function xmlrcvr
//{HT} 000064 = user function RFPORFOR
//{HT} 000144 = Static Function RPTPFOR(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000208 = USER FUNCTION FRTVND
//{HT} 000293 = static function ret_ok
//{HT} ================================================================================
#INCLUDE "PROTHEUS.CH"
user function xmlrcvr
   //=====================================================//
   //MODULO: FIN
   //NOMEAR: PE_A100DEL.PRW
   //NOMEFU: XMLRCVR
   //INICIO: 17/11/11
   //APL001: Extrai XML da tabela ZXM mesmo quando nota deletada
   //TABELA:
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nn
   Local aPerg :={}
   local cperg:="XMLRECOVER"
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      //..             Ordem Pergunt    Variavl  Tipo  Tam  Dec  Var01   GSC F3   Def01  Def02   Def03  Help
      aAdd( aPerg , { "01"  ,"Chave da NFe..?" ,"mv_ch1", "C"   ,44  ,0   ,"MV_PAR01" ,"G"  ,""  ,""    ,""    ,""  ,""})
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
   if !pergunte(cperg)
      return
   endif
   cDirXML:=getmv("HT_XMLTMP")
   //cQuery := "SELECT ZXM_XML AS XML FROM ZXM010 WHERE ZXM_FILIAL='" + xFilial("ZXM")  + "' AND ZXM_CHVNFE= '" + MV_PAR01 + "'"
   //cQuery := ChangeQuery(cQuery)
   //dbUseArea( .T., 'TOPCONN', TCGENQRY(,,cQuery), "TW4", .F., .T.)
   //dbselectarea("TW4")
   dbselectarea("ZXM")
   set deleted off
   DBOrderNickname("ZXM02")
   dbseek(xFilial("ZXM")+mv_par01)
   If !EoF()
      MEMOWRITE(cDirXml+"H_"+ZXM->ZXM_CHVNFE+".XML",ZXM->ZXM_XML)
      ALERT("ARQUIVO XML DEVOVIDO PARA PASTA "+cDirXml)
   else
      ALERT("Chave não localizada !")
   ENDIF
   set deleted on
return
//*****************************************************************
user function RFPORFOR
   //=====================================================//
   //MODULO: CMP
   //NOMEAR: PR_CMPAUX
   //NOMEFU: RFPORFOR
   //INICIO: 18/04/13
   //APL001: RF Por Fornecedor x Transportador - solicitado por Vagner
   //TABELA:
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1         := "Relaciona Recibos de frete de determinado transportador"
   Local cDesc2         := "que tenha transportado carga de determinado fornecedor."
   Local cDesc3         := "RF Por Fornecedor x Transportador"
   Local cPict          := ""
   Local titulo        := "RF Por Fornecedor x Transportador"
   Local nLin          := 80
   Local Cabec1        := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Local nn
   Local aPerg    :={}
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 80
   Private tamanho      := "P"
   Private nomeprog     := "CMPAUX"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cPerg        := "RFPORFORNE"
   Private cbtxt      := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "RFPORFOR"
   Private cString := "SF1"
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      //..             Ordem  Pergunt       Variavl  Tipo  Tam  Dec   Var01     GSC  F3   Def01  Def02   Def03  Help
      aAdd( aPerg , { "01"  ,"Emitido De....?" ,"mv_ch1", "D"   ,8   ,0   ,"MV_PAR01" ,"G"  ,""  ,""    ,""    ,""  ,""})
      aAdd( aPerg , { "02"  ,"Emitido Até...?" ,"mv_ch2", "D"   ,8   ,0   ,"MV_PAR02" ,"G"  ,""  ,""    ,""    ,""  ,""})
      aAdd( aPerg , { "03"  ,"Fornecedor....?" ,"mv_ch3", "C"   ,6   ,0   ,"MV_PAR03" ,"G"  ,"SA2"  ,""    ,""    ,""  ,""})
      aAdd( aPerg , { "04"  ,"Transportador.?" ,"mv_ch4", "C"   ,6   ,0   ,"MV_PAR04" ,"G"  ,"SA2"  ,""    ,""    ,""  ,""})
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
   if !pergunte(cperg)
      return
   endif
   if empty(MV_PAR03) .OR. EMPTY(MV_PAR04)
      alert("Fornecedor e Transportador são dados obrigatórios !")
      return
   endif
   wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RPTPFOR(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return
Static Function RPTPFOR(Cabec1,Cabec2,Titulo,nLin)
   Local nOrdem
   cQuery:="SELECT D1_DTDIGIT, D1_SERIE, D1_DOC, F1_VALBRUT"
   cQuery+=" FROM SD1010 D1, SF1010 F1, ZBB010 ZB"
   cQuery+=" WHERE D1.D_E_L_E_T_=' ' AND F1.D_E_L_E_T_=' ' AND ZB.D_E_L_E_T_=' '"
   cQuery+=" AND D1_DTDIGIT>='" +dtos(mv_par01)+"'"
   cQuery+=" AND D1_DTDIGIT<='" +dtos(mv_par02)+"'"
   cQuery+=" AND D1_FORNECE='" +(mv_par04)  +"'"
   cQuery+=" AND D1_FILIAL='"  +xfilial("SD1")+"'"
   cQuery+=" AND D1_DOC IN (SELECT ZBB_RF "
   cQuery+=" FROM ZBB010 "
   cQuery+=" WHERE D_E_L_E_T_=' '"
   cQuery+=" AND ZBB_CDFORN='"+mv_par03+"'"
   cQuery+=" AND ZBB_FILIAL='"+xfilial("SD1")+"'"
   cQuery+=" GROUP BY ZBB_RF)"
   cQuery+=" AND F1_FILIAL=D1_FILIAL"
   cQuery+=" AND F1_DOC=D1_DOC"
   cQuery+=" AND F1_FORNECE=D1_FORNECE"
   cQuery+=" AND F1_SERIE=D1_SERIE"
   cQuery+=" GROUP BY D1_DTDIGIT, D1_SERIE, D1_DOC, F1_VALBRUT"
   cQuery+=" ORDER BY D1_DOC"
   cQuery:=ChangeQuery(cQuery)
   //MEMOWRITE("C:\TMP\QRY.TXT",CQUERY)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.f.,.t.)
   dbGoTop()
   VTOTAL:=0
   While !EOF()
      If lAbortPrint
         @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 6
         @NLIN,010 PSAY "Fornecedor : "+mv_par03+"-"+alltrim(posicione("SA2",1,xfilial("SA1")+mv_Par03,"A2_NOME"))
         NLIN+=1
         @NLIN,010 PSAY "Transportador : "+mv_par04+"-"+alltrim(posicione("SA2",1,xfilial("SA1")+mv_Par04,"A2_NOME"))
         NLIN+=1
         @NLIN,010 PSAY "De : "+dtoc(mv_par01)+"   Ate : "+dtoc(mv_par02)
         NLIN+=1
         @NLIN,010 PSAY __PrtThinLine()
         NLIN+=1
      Endif
      @NLIN, 010 PSAY DTOC(STOD(TMP->D1_DTDIGIT))
      @NLIN, 025 PSAY TMP->D1_DOC
      @NLIN, 040 PSAY TMP->F1_VALBRUT PICTURE "@e 999,999,999.99"
      VTOTAL+=TMP->F1_VALBRUT
      nLin := nLin + 1
      dbSkip()
   EndDo
   @NLIN, 025 PSAY "TOTAL==>"
   @NLIN, 040 PSAY VTOTAL PICTURE "@e 999,999,999.99"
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
//******************************************************************
//******************************************************************
USER FUNCTION FRTVND
   //=====================================================//
   //MODULO: CMP
   //NOMEAR: PR_CMPAUX
   //NOMEFU: FRTVND
   //INICIO: 30/04/13
   //APL001: SELECIONA NOTAS DE VENDA TRANSPORTADAS - Matheus
   //TABELA:
   //CHM001: Valid em D1_NFORIGI
   //DEP001:
   //PAR001:
   //ALT001:
   // susbtitui gatilhos e consulta padrão SZ5
   // SF2->F2_FILIAL==CFILANT .AND. SF2->F2_CONHFRT==" " .AND. CA100FOR = Posicione("SA4",1,xFilial("SA4")+SF2->F2_TRANSP,"A4_CODFOR")
   //=====================================================//
   local areant:=getarea()
   Local nP_NfOrigi  := aScan( aHeader, { |y| AllTrim( y[2] ) == "D1_NFORIGI"    } )
   Local nP_SeriNFV  := aScan( aHeader, { |y| AllTrim( y[2] ) == "D1_SERINFV"    } )
   Local nP_EmiNFTr  := aScan( aHeader, { |y| AllTrim( y[2] ) == "D1_EMINFTR"    } )
   SetPrvt("oDlg1","oLBox1","oBtn1")
   Define Font _oFont8 Name "Courier New" Size 0, -11
   IF Alltrim(cespecie)$"CA,CTA,CTE,CTF,CTR,NFST,RF"
   ELSE
      RETURN .T.
   ENDIF
   aNotas:={space(22)}
   nforigi:=""
   serinfv:=""
   eminftr:=""
   //clientes
   cQuery:="SELECT F2_DOC, F2_SERIE, F2_CLIENTE, A1_NOME "
   cQuery+=" FROM SF2010 F2, SA1010 A1, SA4010 A4 "
   cQuery+=" WHERE F2.D_E_L_E_T_=' ' AND A1.D_E_L_E_T_=' ' "
   cQuery+=" AND A4.D_E_L_E_T_=' '"
   cQuery+=" AND F2_FILIAL='"+xFilial("SF2")+"'"
   cQuery+=" AND A1_FILIAL=''"
   cQuery+=" AND A4_FILIAL=''"
   cQuery+=" AND F2_CONHFRT=''"
   cQuery+=" AND F2_CLIENTE=A1_COD"
   cQuery+=" AND F2_TRANSP=A4_COD"
   cQuery+=" AND F2_EMISSAO>='"+DTOS(DATE()-45)+"'"
   cQuery+=" AND A4_CODFOR='"+CA100FOR+"'"
   cQuery+=" ORDER BY A1_NOME, F2_DOC"
   cQuery:=ChangeQuery(cQuery)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.f.,.t.)
   dbGoTop()
   do while !eof()
      aadd(aNotas,tmp->f2_doc+"|"+tmp->f2_serie+"|"+tmp->f2_cliente+"|"+tmp->a1_nome)
      dbskip()
   enddo
   dbselectarea("TMP")
   dbclosearea()
   //fornecedores
   cQuery:="SELECT F2_DOC, F2_SERIE, F2_CLIENTE, A2_NOME "
   cQuery+=" FROM SF2010 F2, SA2010 A2, SA4010 A4 "
   cQuery+=" WHERE F2.D_E_L_E_T_=' ' AND A2.D_E_L_E_T_=' ' "
   cQuery+=" AND A4.D_E_L_E_T_=' '"
   cQuery+=" AND F2_FILIAL='"+xFilial("SF2")+"'"
   cQuery+=" AND A2_FILIAL=''"
   cQuery+=" AND A4_FILIAL=''"
   cQuery+=" AND F2_CONHFRT=''"
   cQuery+=" AND F2_CLIENTE=A2_COD"
   cQuery+=" AND F2_TRANSP=A4_COD"
   cQuery+=" AND A4_CODFOR='"+CA100FOR+"'"
   cQuery+=" ORDER BY A2_NOME, F2_DOC"
   cQuery:=ChangeQuery(cQuery)
   dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TMP",.f.,.t.)
   dbGoTop()
   do while !eof()
      aadd(aNotas,tmp->f2_doc+"|"+tmp->f2_serie+"|"+tmp->f2_cliente+"|"+tmp->a2_nome)
      dbskip()
   enddo
   dbselectarea("TMP")
   dbclosearea()
   restarea(areant)
   nList :=1
   oDlg1 := MSDialog():New( 088,232,450,933,"Notas Transportadas-FRTVND",,,.F.,,,,,,.T.,,,.T. )
   oLBox1:= TListBox():New( 004,004,{|u|if(Pcount()>0,nList:=u,nList)},aNotas,340,156,,oDlg1,,CLR_BLACK,CLR_WHITE,.T., ,{||ret_ok()},_oFont8,"",,,,,,, )
   oBtn1 := TButton():New( 165,150,"OK",oDlg1,{||ret_ok()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1 :Activate(,,,.T.)
   aCols[1, np_nforigi]:=nforigi
   aCols[1, np_serinfv]:=serinfv
   aCols[1, np_eminftr]:=eminftr
return .t.
static function ret_ok
   nforigi:=substr(aNotas[oLbox1:nAt],01,09)
   serinfv:=substr(aNotas[oLbox1:nAt],11,03)
   eminftr:=substr(aNotas[oLbox1:nAt],15,06)
   oDLg1:End()
return
//******************************************************************
//******************************************************************
