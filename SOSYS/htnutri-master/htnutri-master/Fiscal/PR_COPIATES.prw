//{HT} ================================================================================
//{HT} 000027 = User Function CopTes
//{HT} 000074 = User Function AJPARAM
//{HT} 000113 = STATIC FUNCTION GRAVAMV1
//{HT} 000144 = User Function GilCN
//{HT} 000167 = Static Function OkGeraTxt
//{HT} 000193 = Static Function RunCont
//{HT} 000238 = user function NfPToF3
//{HT} 000328 = User Function AssCte
//{HT} 000371 = static function basscte
//{HT} 000391 = static function gasscte
//{HT} 000412 = static function easscte
//{HT} 000420 = USER FUNCTION CCE_CDT
//{HT} 000630 = static function gravacce(pform, LSAIDA)
//{HT} 000692 = User Function cdamanut
//{HT} 000776 = static function filtracda
//{HT} 000786 = static function IncluiCDA
//{HT} 000829 = static function ExcluiCDA
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'FILEIO.CH'
//*****************************************************************************
//*****************************************************************************
User Function CopTes
   //=====================================================//
   //NOMEAR: COPIATES.PRW
   //NOMEFU: COPTES
   //INICIO: 01/12/10
   //APL001: copia uma TES com outro numero.
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // verifica proximo numero livre
   IF VAL(SF4->f4_codigo)>=500
      F4DE:='500'
      F4AT:='850'
   ELSE
      F4DE:='001'
      F4AT:='499'
   ENDIF
   cQuery := " SELECT MAX(f4_codigo) AS F4COD FROM SF4010 WHERE F4_FILIAL = '"+xFilial("SF4")+"'"
   cQuery += " AND f4_codigo>='" +F4DE+"' AND f4_codigo<='"+F4AT+"' AND D_E_L_E_T_=' '"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB2",.T.,.T.)
   DBSELECTAREA("TRB2")
   DBGOTOP("TRB2")
   M->f4_codigo:=TRB2->F4COD
   DBSELECTAREA("TRB2")
   DBCLOSEAREA()
   // copia o registro atual
   DbSelectArea("SF4")
   For nField := 1 To FCount()
      &("v"+fieldname(nfield)):=fieldget(nField)
   Next
   vf4_codigo:=padl(val(m->f4_codigo)+1,3,"0")
   // insere novo registro
   DbSelectArea("SF4")
   RecLock('SF4',.T.)
   For nField := 1 To FCount()
      var:=&("v"+fieldname(nfield))
      fieldput(nfield, var)
   Next
   msunlock()
   // avisa
   ALERT("GERADA A TES "+SF4->f4_codigo)
Return .t.
//**************************************************************************************************
User Function AJPARAM
   //=====================================================//
   //NOMEAR: COPIATES.PRW
   //NOMEFU: AJPARAM
   //INICIO: 06/09/11
   //APL001: Ajusta parametros sem que precise acessar o CFG
   //CHM001: Menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cCfopDev   := padr(getmv("MV_DEVCFOP"),300)
   Private nRepete    :=if(getnewpar("HT_REPETE",.F., cFilAnt),"Sim","Nao")
   Private prxMDFECT  :=0
   Private prxSerie   :="   "
   Private prxNumero  :=0
   DBSELECTAREA("SX5")
   DBSETORDER(1)  // FILIAL+TABELA+CHAVE
   DBSEEK(xFilial("SF2")+"PT3     ")
   PRXmdfeCT :=VAL(SX5->X5_DESCRI)
   // velho
   SetPrvt("oDlg1","oSay1","oSay2","oGet1","oSay3","oGet2","oCBox1","oBtn1", "oSay4","oGet3","oSay5","oGet4"  )
   //novo
   oDlg1      := MSDialog():New( 092,232,473,962,"Ajuste de Parâmetrso e Sequência de Documentos",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 012,008,{||"CFOPs que devem ser consideradas Tipo 1-Normal (finNFe) separadas por ponto e virgula."},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,220,008)
   oSay2      := TSay():New( 044,008,{||"Permitir Itens Duplicados no DANFE ?"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,092,008)
   oSay3      := TSay():New( 072,008,{||"MDFe s/CT-e - Liberar Numero :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,084,008)
   oSay4      := TSay():New( 108,008,{||"Liberar  Numero:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
   oSay5      := TSay():New( 120,008,{||"Na Série:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,052,008)
   oSay6      := TSay():New( 096,008,{||"Outros Docs Com Série"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,068,008)
   oGet1      := TGet():New( 024,008,{|u| If(PCount()>0,cCfopDev:=u,cCfopDev)},oDlg1,350,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCfopDev",,)
   oCBox1     := TComboBox():New( 044,108,{|u| If(PCount()>0,nRepete:=u,nRepete)},{"Nao","Sim"},036,010,oDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nRepete )
   oGet2      := TGet():New( 068,108,{|u| If(PCount()>0,prxMdfeCt:=u,prxMdfeCt)},oDlg1,040,008,'999999999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","prxMdfeCt",,)
   oGet3      := TGet():New( 108,068,{|u| If(PCount()>0,prxNumero:=u,prxNumero)},oDlg1,040,008,'999999999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","prxNumero",,)
   oGet4      := TGet():New( 120,068,{|u| If(PCount()>0,prxSerie:=u,prxSerie)},oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","prxSerie",,)
   oBtn1      := TButton():New( 156,108,"GRAVAR",oDlg1,{||gravamv1()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
Return
STATIC FUNCTION GRAVAMV1
   putmv("MV_DEVCFOP", cCfopDev)
   putmv("HT_REPETE" , nRepete=="Sim")
   DBSELECTAREA("SX5")
   DBSEEK(xFilial("SF2")+"PT3     ")
   RECLOCK("SX5",.F.)
   SX5->X5_DESCRI :=PADL(PRXMDFECT,9,"0")
   SX5->X5_DESCSPA:=PADL(PRXMDFECT,9,"0")
   SX5->X5_DESCENG:=PADL(PRXMDFECT,9,"0")
   MSUNLOCK()
   if !empty(prxSerie) .and. prxNumero>0
      // ajusta tabela 01 no X5 (documentos fiscais)
      DBSELECTAREA("SX5")
      DBSEEK(xFilial("SF2")+"01"+prxSerie)
      RECLOCK("SX5",.F.)
      SX5->X5_DESCRI :=PADL(PRXnumero,9,"0")
      SX5->X5_DESCSPA:=PADL(PRXnumero,9,"0")
      SX5->X5_DESCENG:=PADL(PRXnumero,9,"0")
      MSUNLOCK()
      DBSELECTAREA("SD9")
      DBSETORDER(2)  // FILIAL+SERIE+DOC
      DBSEEK(xFilial("SD9")+prxSerie+PADL(PRXNumero,9,"0"))
      RECLOCK("SD9",.F.)
      SD9->D9_DTUSO  :=CTOD("")
      SD9->D9_HORA   :=""
      SD9->D9_USUARIO:=""
      MSUNLOCK()
   endif
   oDlg1:End()
RETURN
//**************************************************************************************************
User Function GilCN
   //=====================================================//
   //NOMEAR: COPIATES.PRW
   //NOMEFU: GILCN
   //INICIO: 00/00/00
   //APL001: Exporta arqauivo de compras de produtores para GIA
   //CHM001: formulas
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private oGeraTxt
   Private cString := ""
   @ 200,1 TO 380,380 DIALOG oGeraTxt TITLE OemToAnsi("Geracao de Arquivo Texto")
   @ 02,10 TO 080,190
   @ 10,018 Say " Exporta para C:\tmp\arquivo.txt - filial 41 de 01/01/11 até "
   @ 18,018 Say " 31/12/11 CFOP 1101 e 1102."
   @ 26,018 Say "                                                            "
   @ 70,128 BMPBUTTON TYPE 01 ACTION OkGeraTxt()
   @ 70,158 BMPBUTTON TYPE 02 ACTION Close(oGeraTxt)
   Activate Dialog oGeraTxt Centered
Return
Static Function OkGeraTxt
   //=====================================================//
   //NOMEAR: GILCN.PRW
   //NOMEFU: OKGERATXT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Private cArqTxt := "C:\TMP\ARQUIVO.TXT"
   Private nHdl    := fCreate(cArqTxt)
   Private cEOL    := "CHR(13)+CHR(10)"
   If Empty(cEOL)
      cEOL := CHR(13)+CHR(10)
   Else
      cEOL := Trim(cEOL)
      cEOL := &cEOL
   Endif
   If nHdl == -1
      MsgAlert("O arquivo de nome "+cArqTxt+" nao pode ser executado! Verifique os parametros.","Atencao!")
      Return
   Endif
   Processa({|| RunCont() },"Processando...")
Return
Static Function RunCont
   //=====================================================//
   //NOMEAR: GILCN.PRW
   //NOMEFU: RUNCONT
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local nTamLin, cLin, cCpo
   cquery:="SELECT A2_INSCR, SUM(D1_TOTAL) AS VALOR FROM SA2010 A2, SD1010 D1"
   cquery+=" WHERE A2.D_E_L_E_T_=' ' AND D1.D_E_L_E_T_=' '"
   cquery+=" AND D1_FILIAL='41' AND (D1_CF='1102' OR D1_CF='1101')"
   cquery+=" AND A2_COD=D1_FORNECE"
   cquery+=" AND A2_TIPO='F' AND A2_INSCR<>''"
   cquery+=" AND D1_DTDIGIT BETWEEN '20110101' AND '20111231'"
   cquery+=" GROUP BY A2_INSCR ORDER BY A2_INSCR"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PM",.T.,.T.)
   DBGOTOP()
   ProcRegua(RecCount()) // Numero de registros a processar
   NOSSAIE:=PADL(AllTrim(SM0->M0_INSC),10,"0")
   CLIN:=PADR("9102011",540," ")+CHR(13)+CHR(10)
   fWrite(nHdl,cLin,Len(cLin))
   While !EOF()
      clin:="910"+nossaie
      for ctr:=1 to 21
         IncProc()
         cLin := clin+PADL(U_PMSONUM(PM->A2_INSCR),10,"0")+padl(u_pmsonum(PM->VALOR),14,"0")
         DBSKIP()
         IF EOF()
            EXIT
         ENDIF
      NEXT
      CLIN:=PADR(CLIN,540,"0")+CHR(13)+CHR(10)
      fWrite(nHdl,cLin,Len(cLin))
   EndDo
   dbclosearea()
   fClose(nHdl)
   Close(oGeraTxt)
   ALERT("ok")
Return
//*******************************************************************
user function NfPToF3
   //=====================================================//
   //NOMEAR: FUNTOF3.PRW
   //NOMEFU: NFPTOF3
   //INICIO: 04/04/10
   //APL001: acrescenta o numero da nf de produtor e valor do funrural no F3_observ
   //CHM001: menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nn
   Local aPerg :={}
   Local cPerg:="NFPTOF3   "
   Local Variavel:=""
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      aAdd( aPerg , { "01"  ,"Recebidas de.?" ,"mv_ch1", "D"   ,8  ,0   ,"MV_PAR01" ,"G" })
      aAdd( aPerg , { "02"  ,"          ate?" ,"mv_ch2", "D"   ,8  ,0   ,"MV_PAR02" ,"G" })
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         Replace  X1_GRUPO   With cPerg   , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08]
         MsUnlock()
      Next
   ENDIF
   ALERT("Esta rotina inclui NFProdutor e Funrural na OBS do Livro (se houverem)")
   if !PERGUNTE(CPERG,.t.,"NFProdutor/Funcrural => SF3->F3_OBSERV")
      return
   endif
   DBSELECTAREA("SF3")
   DBSETORDER(5) // FILIAL+SERIE+NFISCAL+CLIEFOR
   cquery:="SELECT D1_FILIAL, D1_SERIE, D1_DOC, D1_FORNECE, D1_NFPRODT, SUM(D1_VALFUN) AS FUNRURAL"
   cquery+=" FROM SD1010 D1 WHERE D1.D_E_L_E_T_<>'*' AND (D1_NFPRODT<>'' OR D1_VALFUN>0) AND D1_FILIAL='"+XFILIAL("SD1")+"'"
   cquery+=" AND D1_EMISSAO>='"+DTOS(MV_PAR01)+"' AND D1_EMISSAO<='"+DTOS(MV_PAR02)+"' AND D1_SERIE='5  '"
   cquery+=" GROUP BY D1_NFPRODT, D1_FILIAL, D1_SERIE, D1_DOC, D1_FORNECE"
   CQUERY+=" ORDER BY D1_FILIAL, D1_SERIE, D1_DOC, D1_FORNECE, D1_NFPRODT"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PM",.T.,.T.)
   DBGOTOP()
   cString:="OCORRENCIAS DA INFORMACAO DA NF DO PRODUTOR E FUNRURAL EM F3_OBSERV"+chr(13)+chr(10)
   cBuffer:=space(256)
   nOutFile:=FCREATE("c:\NFPTOF3.TXT", FC_NORMAL)
   fwrite(nOutFile,cstring)
   DO WHILE !EOF()
      DBSELECTAREA("SF3")
      DBSEEK(PM->D1_FILIAL+PM->D1_SERIE+PM->D1_DOC+PM->D1_FORNECE)
      cstring:=PM->D1_FILIAL+" "+PM->D1_SERIE+" "+PM->D1_DOC+" "+PM->D1_FORNECE+"="
      IF !FOUND()
         cString+="NAO ENCONTRADO EM F3"+chr(13)+chr(10)
         DBSELECTAREA("PM")
         DBSKIP()
         LOOP
      ENDIF
      variavel:=""
      cString+=SF3->F3_OBSERV+"->"
      if LEFT(SF3->F3_OBSERV,5)<>"CONT." .and. PM->FUNRURAL>0
         variavel+="CONT.SEG.SOC: "+ALLTRIM(transform(PM->FUNRURAL,"@E 99,999.99"))+" "
      endif
      IF !("NFP"$SF3->F3_OBSERV) .and. !empty(PM->D1_NFPRODT)
         variavel+="NFP: "+PM->D1_NFPRODT+" "
      endif
      IF EMPTY(VARIAVEL)
         cstring+=" OK"+chr(13)+chr(10)
      else
         variavel+=alltrim(SF3->F3_OBSERV)
         if len(variavel)>40
            cstring+=" Erro"+chr(13)+chr(10)
         else
            reclock("SF3",.f.)
            SF3->F3_OBSERV:=variavel
            msunlock()
            cstring+=SF3->F3_OBSERV+chr(13)+chr(10)
         endif
      ENDIF
      fwrite(nOutFile,cstring)
      DBSELECTAREA("PM")
      DBSKIP()
   ENDDO
   FCLOSE(nOutFile)
   DBSELECTAREA("PM")
   dbclosearea()
   alert("O Log esta em c:\NFPTOF3.TXT")
return
//**************************************************************************************************
User Function AssCte
   //=====================================================//
   //NOMEAR: PR_COPIATES.PRW
   //NOMEFU: ASSCTE
   //INICIO: 28/02/14
   //APL001: Associa uma nf transportada a um Conhec de transp complementar.
   //CHM001: Menu Incial
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cCodEmit   := Space(6)
   Private cEmitente  := Space(25)
   Private cNota      := Space(9)
   Private cNumCT     := Space(9)
   Private cSerie     := Space(3)
   Private cSerieCT   := Space(3)
   Private CDigit   := ctod("")
   Private cEspec   := space(5)
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay5","oSay6","oBtnBusca","oBtnGrava","oGet1","oGet2","oGet3")
   SetPrvt("oGet5","oGet6","oGet7","oGet8","oBtn1")
   oDlg1      := MSDialog():New( 088,232,462,604,"Associação de CT Complementar",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 016,020,{||"Numero CT:"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 028,020,{||"Série CT:"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 040,020,{||"Emitente :"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay5      := TSay():New( 108,024,{||"Nota Transportada :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oSay6      := TSay():New( 120,024,{||"Série NF :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBtnBusca  := TButton():New( 064,076,"Busca",oDlg1,{||BASSCTE()},037,012,,,,.T.,,"",,,,.F. )
   oSay4      := TSay():New( 080,024,{||"Dt.Digit :"} ,oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 016,056,{|u| If(PCount()>0,cNumCT:=u,cNumCT)}   ,oDlg1,044,008,'@!',     ,CLR_BLACK,  CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cNumCT",,)
   oGet2      := TGet():New( 028,056,{|u| If(PCount()>0,cSerieCT:=u,cSerieCT)} ,oDlg1,024,008,'@!',     ,CLR_BLACK,  CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cSerieCT",,)
   oGet3      := TGet():New( 040,056,{|u| If(PCount()>0,cCodEmit:=u,cCodEmit)} ,oDlg1,044,008,'@!',{||EASSCTE()} ,CLR_BLACK, CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA2","cCodEmit",,)
   oGet4      := TGet():New( 052,056,{|u| If(PCount()>0,cEmitente:=u,cEmitente)} ,oDlg1,108,008,'',     ,CLR_BLACK,  CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cEmitente",,)
   oGet5      := TGet():New( 080,056,{|u| If(PCount()>0,CDigit:=u,CDigit)}   ,oDlg1,044,008,'',     ,CLR_BLACK,  CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"CDigit",,)
   oGet6      := TGet():New( 080,120,{|u| If(PCount()>0,cEspec:=u,cEspec)}   ,oDlg1,044,008,'',     ,CLR_BLACK,  CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"" ,"cEspec",,)
   oGet7      := TGet():New( 108,076,{|u| If(PCount()>0,cNota:=u,cNota)}   ,oDlg1,040,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cNota",,)
   oGet8      := TGet():New( 120,076,{|u| If(PCount()>0,cSerie:=u,cSerie)}   ,oDlg1,020,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cSerie",,)
   oBtnGrava  := TButton():New( 148,036,"Grava",oDlg1,{||GASSCTE()},037,012,,,,.T.,,"",,,,.F. )
   oBtn1      := TButton():New( 148,120,"Sai",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
Return
//**************************************************************************************************
static function basscte
   // busca conhecimento em sd1
   DBSELECTAREA("SD1")
   DBSETORDER(1)
   DBSEEK(XFILIAL("SD1")+CNUMCT+CSERIECT+CCODEMIT)
   IF !FOUND() .OR. EOF()
      ALERT("NÃO Localizado !")
   ELSE
      if !empty(SD1->D1_NFORIGI)
         alert("Já tem nota associada !")
      else
         ALERT("Ainda não foi associado !")
      endif
   endif
   CNOTA :=SD1->D1_NFORIGI
   CSERIE:=SD1->D1_SERINFV
   CDIGIT:=SD1->D1_DTDIGIT
   CESPEC:=posicione("SF1",1,XFILIAL("SF1")+CNUMCT+CSERIECT+CCODEMIT,"F1_ESPECIE")
return .t.
//**************************************************************************************************
static function gasscte
   // grava nota no conhecimento
   // confirma posicionamento
   if empty(cespec)
      alert("Clique em BUSCA para verificar existência do CT !")
      return .t.
   endif
   DBSELECTAREA("SD1")
   DBSETORDER(1)
   DBSEEK(XFILIAL("SD1")+CNUMCT+CSERIECT+CCODEMIT)
   IF EOF() .or. !found()
      alert("Não foi possivel gravar !")
   else
      reclock("SD1",.f.)
      SD1->D1_NFORIGI:=CNOTA
      SD1->D1_SERINFV:=CSERIE
      msunlock()
      alert("Dados Gravados/Atualizados !")
   endif
return .t.
//**************************************************************************************************
static function easscte
   // identifica o emitente do ct
   DBSELECTAREA("SA2")
   DBSETORDER(1)
   DBSEEK(XFILIAL("SA2")+CCODEMIT)
   cEMITENTE:=sa2->a2_nreduz
return !EMPTY(CEMITENTE)
//**************************************************************************************************
USER FUNCTION CCE_CDT
   //=====================================================//
   //NOMEAR: PR_DIVERSOS.PRW
   //NOMEFU: CDT_CCE
   //INICIO: 04/02/2013
   //APL001: carrega tabela CDT e CCE (correspondente aos regisros C110 e 0450 do EFD Fiscal)
   //CHM001: menu
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   // sf4-tes = exclusiva
   // sd2-itens = exclusiva
   // cce-complementos = exclusiva
   // sm4-formulas = compartilhada
   // cdt-amarracao = exclusiva
   Local nn
   Local aPerg :={}
   Local cperg :="CCE_CDT"
   //..             Grupo    Ordem    Perguntas    Variavel  Tipo Tam Dec  Variavel  GSC   F3
   aAdd( aPerg , { "01", "Data Emissao DE.....?", "mv_ch1", "D",  8  , 0 ,"MV_PAR01","G" ,""  })
   aAdd( aPerg , { "02", "Data Emissao ATE....?", "mv_ch2", "D",  8  , 0 ,"MV_PAR02","G" ,"" })
   //aAdd( aPerg , { "03", "Reg 0205 p/Arquivo.:?", "mv_ch3", "c",  30 , 0 ,"MV_PAR03","G" ,"" })
   //aAdd( aPerg , { "04", "Reg 0175 p/Arquivo.:?", "mv_ch4", "c",  30 , 0 ,"MV_PAR04","G" ,"" })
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
   if !pergunte(cPerg)
      return
   endif
   //================================================================
   // Notas de saida
   //================================================================
   ALERT("CLIQUE OK PARA PROCESSAR SAIDAS")
   D2FILIAL:=XFILIAL("SD2")        
   cquery:="SELECT * FROM SD2010 WHERE D2_FILIAL='"+D2FILIAL+"' AND D_E_L_E_T_=' '"
   cquery+=" AND D2_EMISSAO>='"+DTOS(MV_PAR01)+"' AND D2_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cquery+=" AND D2_SERIE IN ('4  ','5  ','0  ')"
   cquery+=" ORDER BY D2_EMISSAO, D2_SERIE, D2_DOC"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL2",.T.,.T.)
   dbgotop()
   NP:=0
   dini:=sql2->d2_emissao
   dfim:=sql2->d2_emissao
   DO WHILE !EOF() .AND. sql2->D2_FILIAL==D2FILIAL
      // verifica o tipo do frete
      dbselectarea("SF2")
      dbsetorder(1) // filial+doc+serie+cliente
      dbseek(sql2->d2_filial+sql2->d2_doc+sql2->d2_serie+sql2->d2_cliente)
      if empty(sf2->f2_tpfrete)
         dbselectarea("SC5")
         dbsetorder(1) // filial+num
         dbseek(sql2->d2_filial+sql2->d2_pedido)
         vindfrt:="9"
         //Alterado Novas regras IndFrt - Fernanda - Sosys
         //if sc5->c5_tpfrete=="T"  
         //   vindfrt:="0"
         //elseif sc5->c5_tpfrete=="C"
         //   vindfrt:="1"
         //elseif sc5->c5_tpfrete=="F"
         //   vindfrt:="2"
         //elseif sc5->c5_tpfrete=="R"
         //   vindfrt:="3"
         //elseif sc5->c5_tpfrete=="D"
         //   vindfrt:="4" 
         if sc5->c5_tpfrete=="C"
            vindfrt:="0"
         elseif sc5->c5_tpfrete=="F"
            vindfrt:="1"
         elseif sc5->c5_tpfrete=="T"
            vindfrt:="2"
         elseif sc5->c5_tpfrete=="R"
            vindfrt:="3"
         elseif sc5->c5_tpfrete=="D"
            vindfrt:="4"
	     elseif sc5->c5_tpfrete=="S"
            vindfrt:="9"
         endif
      else
         vindfrt:="9"
          //Alterado Novas regras IndFrt - Fernanda - Sosys
         //if sf2->f2_tpfrete=="T"   
         //   vindfrt:="0"
         //elseif sf2->f2_tpfrete=="C"
         //   vindfrt:="1"
         //elseif sf2->f2_tpfrete=="F"
         //   vindfrt:="2"
         //elseif sf2->f2_tpfrete=="R"
         //   vindfrt:="3"
         //elseif sf2->f2_tpfrete=="D"
         //   vindfrt:="4"    
         if sf2->f2_tpfrete=="C"
            vindfrt:="0"
         elseif sf2->f2_tpfrete=="F"
            vindfrt:="1"
         elseif sf2->f2_tpfrete=="T"
            vindfrt:="2"
         elseif sf2->f2_tpfrete=="R"
            vindfrt:="3"
         elseif sf2->f2_tpfrete=="D"
            vindfrt:="4"
		 elseif sf2->f2_tpfrete=="S"
            vindfrt:="9"
         endif
      endif
      dfim:=sql2->d2_emissao
      // posiciona na TES
      dbselectarea("SF4")
      dbsetorder(1)
      dbseek(sql2->d2_filial+sql2->d2_tes)
      // começa a avaliar mensagens
      if !empty(sf4->f4_form1)
         dbselectarea("SM4")
         dbseek("  "+sf4->f4_form1)
         if sm4->m4_efd=="C110"
            gravacce(sf4->f4_form1,.T.)
         endif
      endif
      if !empty(sf4->f4_form2)
         dbselectarea("SM4")
         dbseek("  "+sf4->f4_form2)
         if sm4->m4_efd=="C110"
            gravacce(sf4->f4_form2,.T.)
         endif
      endif
      if !empty(sf4->f4_form3)
         dbselectarea("SM4")
         dbseek("  "+sf4->f4_form3)
         if sm4->m4_efd=="C110"
            gravacce(sf4->f4_form3,.T.)
         endif
      endif
      if !empty(sf4->f4_form4)
         dbselectarea("SM4")
         dbseek("  "+sf4->f4_form4)
         if sm4->m4_efd=="C110"
            gravacce(sf4->f4_form4,.T.)
         endif
      endif
      DBSELECTAREA("SQL2")
      DBSKIP()
   ENDDO
   //================================================================
   // Notas de entrada
   //================================================================
   ALERT("CLIQUE OK PARA PROCESSAR ENTRADAS")
   D1FILIAL:=XFILIAL("SD1")   
   cquery:="SELECT * FROM SD1010 WHERE D1_FILIAL='"+D1FILIAL+"' AND D_E_L_E_T_=' '"
   cquery+=" AND D1_DTDIGIT>='"+DTOS(MV_PAR01)+"' AND D1_DTDIGIT<='"+DTOS(MV_PAR02)+"'"
   cquery+=" AND D1_SERIE IN ('4  ','5  ') AND D1_FORMUL='S'"
   cquery+=" ORDER BY D1_DTDIGIT, D1_SERIE, D1_DOC"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL1",.T.,.T.)
   dbgotop()
   NP:=0
   dini:=min(stod(SQL1->d1_DTDIGIT),stod(dini))
   dfim:=stod(dfim)                 
   DO WHILE !EOF() .AND. SQL1->D1_FILIAL==D1FILIAL
      dfim:=MAX(stod(SQL1->d1_DTDIGIT),DFIM)
      // verifica o tipo do frete
      dbselectarea("SF1")
      dbsetorder(1) // filial+doc+serie+cliente
      dbseek(SQL1->d1_filial+SQL1->d1_doc+SQL1->d1_serie+SQL1->d1_fornece)
      if empty(sf1->f1_tpfrete)
         dbselectarea("SC7")
         dbsetorder(1) // filial+num
         dbseek(SQL1->d1_filial+SQL1->d1_pedido)
         vindfrt:="9"
         //Alterado Novas regras IndFrt - Fernanda - Sosys
         //if sc7->c7_tpfrete=="T"
         //   vindfrt:="0"
         //elseif sc7->c7_tpfrete=="C"
         //   vindfrt:="1"
         //elseif sc7->c7_tpfrete=="F"
         //   vindfrt:="2"
         //elseif sc7->c7_tpfrete=="R"
         //   vindfrt:="3"
         //elseif sc7->c7_tpfrete=="D"
         //   vindfrt:="4" 
         if sc7->c7_tpfrete=="C"
            vindfrt:="0"
         elseif sc7->c7_tpfrete=="F"
            vindfrt:="1"
         elseif sc7->c7_tpfrete=="T"
            vindfrt:="2"
         elseif sc7->c7_tpfrete=="R"
            vindfrt:="3"
         elseif sc7->c7_tpfrete=="D"
            vindfrt:="4"
		   elseif sc7->c7_tpfrete=="S"
            vindfrt:="9"
         endif
      else
         vindfrt:="9"
         //Alterado Novas regras IndFrt - Fernanda - Sosys
         //if sf1->f1_tpfrete=="T"
         //   vindfrt:="0"
         //elseif sf1->f1_tpfrete=="C"
         //   vindfrt:="1"
         //elseif sf1->f1_tpfrete=="F"
         //   vindfrt:="2"
         //elseif sf1->f1_tpfrete=="R"
         //   vindfrt:="3"
         //elseif sf1->f1_tpfrete=="D"
         //   vindfrt:="4" 
         if sf1->f1_tpfrete=="C"
            vindfrt:="0"
         elseif sf1->f1_tpfrete=="F"
            vindfrt:="1"
         elseif sf1->f1_tpfrete=="T"
            vindfrt:="2"
         elseif sf1->f1_tpfrete=="R"
            vindfrt:="3"
         elseif sf1->f1_tpfrete=="D"
            vindfrt:="4"
	     elseif sf1->f1_tpfrete=="S"
            vindfrt:="9"
         endif
      endif
      // posiciona na TES
      dbselectarea("SF4")
      dbsetorder(1)
      dbseek(SQL1->D1_filial+SQL1->d1_tes)
      // começa a avaliar mensagens
      if !empty(sf4->f4_form1)
         dbselectarea("SM4")
         dbseek("  "+sf4->f4_form1)
         if sm4->m4_efd=="C110"
            gravacce(sf4->f4_form1,.F.)
         endif
      endif
      if !empty(sf4->f4_form2)
         dbselectarea("SM4")
         dbseek("  "+sf4->f4_form2)
         if sm4->m4_efd=="C110"
            gravacce(sf4->f4_form2,.F.)
         endif
      endif
      if !empty(sf4->f4_form3)
         dbselectarea("SM4")
         dbseek("  "+sf4->f4_form3)
         if sm4->m4_efd=="C110"
            gravacce(sf4->f4_form3,.F.)
         endif
      endif
      if !empty(sf4->f4_form4)
         dbselectarea("SM4")
         dbseek("  "+sf4->f4_form4)
         if sm4->m4_efd=="C110"
            gravacce(sf4->f4_form4,.F.)
         endif
      endif
      DBSELECTAREA("SQL1")
      DBSKIP()
   ENDDO
   //================================================================
   // FIM
   //================================================================
   dini:=dtoc(dini)
   dfim:=dtoc(dfim)
   DBSELECTAREA("SQL1")
   DBCLOSEAREA()
   DBSELECTAREA("SQL2")
   DBCLOSEAREA()
   if MsgYesNo( "Deseja popular a tabela CDD ?", "Tabela CDD" )
	   GeraCDD()
	endif   
Return .t.
static function gravacce(pform, LSAIDA)
   // se mensagem vai para EFD
   // procura na tabela de amparos
   dbselectarea("CCE")
   dbseek(sf4->f4_filial+"000"+pform)
   if found()
      reclock("CCE",.F.)      // GILBERTO 12/11/14
   ELSE
      // se não tem, inclui
      // a tebela CCE é exclusiva
      reclock("CCE",.t.)
      cce->cce_filial:=sf4->f4_filial
      cce->cce_cod :="000"+pform
   ENDIF
   cce->cce_descr :=strtran(sm4->m4_formula,chr(34),"")
   msunlock()
   // amarra o complemento
   dbselectarea("CDT")
   DBSETORDER(1)   //CDT_FILIAL+CDT_TPMOV+CDT_DOC+CDT_SERIE+CDT_CLIFOR+CDT_LOJA+CDT_IFCOMP
   IF LSAIDA
      dbseek(sql2->d2_filial+"S"+sql2->d2_doc+sql2->d2_serie+sql2->d2_cliente+'01'+cce->cce_cod)
      //if found()
      // reclock("CDT",.f.)
      // cdt->cdt_indfrt:=vindfrt
      // msunlock()
      //else
      if !found()
         reclock("CDT",.t.)
         cdt->cdt_filial:=sql2->d2_filial
         cdt->cdt_tpmov :="S"
         cdt->cdt_doc :=sql2->d2_doc
         cdt->cdt_serie :=sql2->d2_serie
         cdt->cdt_clifor:=sql2->d2_cliente
         cdt->cdt_loja :=sql2->d2_loja
         cdt->cdt_ifcomp:=cce->cce_cod
         cdt->cdt_indfrt:=""//vindfrt
         msunlock()
         NP:=NP+1
      endif
   ELSE
      dbseek(SQL1->d1_filial+"E"+SQL1->d1_doc+SQL1->d1_serie+SQL1->d1_FORNECE+'01'+cce->cce_cod)
      //if found()
      // reclock("CDT",.f.)
      // cdt->cdt_indfrt:=vindfrt
      // msunlock()
      //else
      if !found()
         reclock("CDT",.t.)
         cdt->cdt_filial:=SQL1->d1_filial
         cdt->cdt_tpmov :="E"
         cdt->cdt_doc :=SQL1->d1_doc
         cdt->cdt_serie :=SQL1->d1_serie
         cdt->cdt_clifor:=SQL1->d1_FORNECE
         cdt->cdt_loja :=SQL1->d1_loja
         cdt->cdt_ifcomp:=cce->cce_cod
         cdt->cdt_indfrt:=""//vindfrt
         msunlock()
         NP:=NP+1
      endif
   ENDIF
return
//******************************************************************//
User Function cdamanut
   //=====================================================//
   //NOMEAR: PR_COPIATES.PRW
   //NOMEFU: CDAMANUT
   //INICIO: 04/08/2016
   //APL001: Manutenção da tabela CDA (martiele)
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cCDACALPRO := Space(1)
   Private cCDACLIFOR := Space(6)
   Private cFCDACLIFO := Space(6)
   Private cCDACODLAN := Space(10)
   Private cCDAESPECI := Space(5)
   Private cCDAIFCOMP := Space(6)
   Private cCDANUMERO := Space(9)
   Private cCDANUMITE := Space(4)
   Private cCDASEQ    := Space(3)
   Private cCDASERIE  := Space(3)
   Private cCDATPLANC := Space(1)
   Private nCDAALIQ   := 0
   Private nCDABASE   := 0
   Private nCDAFORMUL
   Private nCDATPMOVI
   Private nCDAVALOR  := 0
   ///*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±± Declaração de Variaveis Private dos Objetos                             ±±
   //Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","CDATPMOVI","CDAFORMUL","CDACLIFOR","CFCDACLIFO","oBtnExclui","oGrp1","oSay5")
   SetPrvt("oSay7","oSay8","oSay9","oSay10","oSay11","oSay12","oSay13","oSay14","oSay15","oSay16","CDAESPECI")
   SetPrvt("CDASERIE","CDANUMITE","CDASEQ","CDACALPRO","CDABASE","CDAALIQ","CDAVALOR","CDACODLAN","CDAIFCOMP")
   SetPrvt("oBtnInclui","oGrp2","oBtnBusca","oBrw1")
   ///*ÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
   //±± Definicao do Dialog e todos os seus componentes.                        ±±
   //Ù±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/
   oDlg1      := MSDialog():New( 092,232,691,1295,"Manutenção da Tabela CDA",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 008,228,{||"Manutenção tabela CDA"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,064,008)
   oSay2      := TSay():New( 028,012,{||"Tipo Mov (E/S):"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   oSay3      := TSay():New( 028,136,{||"Form.Proprio ?"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oSay4      := TSay():New( 028,272,{||"Cod.Cli/For :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   CDATPMOVI  := TComboBox():New( 028,060,{|u| If(PCount()>0,nCDATPMOVI:=u,nCDATPMOVI)},{"S","E"},048,010,oDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nCDATPMOVI )
   CDAFORMUL  := TComboBox():New( 028,176,{|u| If(PCount()>0,nCDAFORMUL:=u,nCDAFORMUL)},{"?","S"," "},048,010,oDlg1,,,,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nCDAFORMUL )
   CDACLIFOR  := TGet():New( 028,304,{|u| If(PCount()>0,cFCDACLIFO:=u,cFCDACLIFO)},oDlg1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cFCDACLIFO",,)
   oBtnBusca := TButton():New( 028,408,"Busca Modelos",oDlg1,{||FiltraCDA()},068,012,,,,.T.,,"",,,,.F. )
   oGrp1      := TGroup():New( 188,012,252,516,"Novo Registro",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay5      := TSay():New( 200,024,{||"Cod.Cli/For :"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay6      := TSay():New( 212,024,{||"Especie"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay7      := TSay():New( 212,136,{||"Numero"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay8      := TSay():New( 212,252,{||"Serie"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay9      := TSay():New( 212,364,{||"Sequencia"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay10     := TSay():New( 212,436,{||"NumItem"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay11     := TSay():New( 224,024,{||"Base"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay12     := TSay():New( 224,136,{||"Aliq"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay13     := TSay():New( 224,252,{||"Valor"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay14     := TSay():New( 236,024,{||"Cod.Lan"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay15     := TSay():New( 236,136,{||"Inf.Comp"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay16     := TSay():New( 236,252,{||"CalPro"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay17     := TSay():New( 236,364,{||"TpLanc"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   CDACLIFOR  := TGet():New( 200,060,{|u| If(PCount()>0,cCDACLIFOR:=u,cCDACLIFOR)},oGrp1,032,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDACLIFOR",,)
   CDAESPECI  := TGet():New( 212,060,{|u| If(PCount()>0,cCDAESPECI:=u,cCDAESPECI)},oGrp1,032,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDAESPECI",,)
   CDANUMERO  := TGet():New( 212,172,{|u| If(PCount()>0,cCDANUMERO:=u,cCDANUMERO)},oGrp1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDANUMERO",,)
   CDASERIE   := TGet():New( 212,288,{|u| If(PCount()>0,cCDASERIE:=u,cCDASERIE)},oGrp1,020,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDASERIE",,)
   CDASEQ     := TGet():New( 212,400,{|u| If(PCount()>0,cCDASEQ:=u,cCDASEQ)},oGrp1,028,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDASEQ",,)
   CDANUMITE  := TGet():New( 212,472,{|u| If(PCount()>0,cCDANUMITE:=u,cCDANUMITE)},oGrp1,028,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDANUMITE",,)
   CDABASE    := TGet():New( 224,060,{|u| If(PCount()>0,nCDABASE:=u,nCDABASE)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nCDABASE",,)
   CDAALIQ    := TGet():New( 224,172,{|u| If(PCount()>0,nCDAALIQ:=u,nCDAALIQ)},oGrp1,028,008,'@E 99.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nCDAALIQ",,)
   CDAVALOR   := TGet():New( 224,288,{|u| If(PCount()>0,nCDAVALOR:=u,nCDAVALOR)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nCDAVALOR",,)
   CDACODLAN  := TGet():New( 236,060,{|u| If(PCount()>0,cCDACODLAN:=u,cCDACODLAN)},oGrp1,060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDACODLAN",,)
   CDAIFCOMP  := TGet():New( 236,172,{|u| If(PCount()>0,cCDAIFCOMP:=u,cCDAIFCOMP)},oGrp1,044,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDAIFCOMP",,)
   CDACALPRO  := TGet():New( 236,288,{|u| If(PCount()>0,cCDACALPRO:=u,cCDACALPRO)},oGrp1,012,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDACALPRO",,)
   CDATPLANC  := TGet():New( 236,400,{|u| If(PCount()>0,cCDATPLANC:=u,cCDATPLANC)},oGrp1,012,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCDATPLANC",,)
   oBtnInclui := TButton():New( 232,464,"INCLUI",oGrp1,{||IncluiCDA()},037,012,,,,.T.,,"",,,,.F. )
   oGrp2      := TGroup():New( 256,012,284,516,"Excluir Registro",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oBtnExclui := TButton():New( 264,232,"Excluir Registro Selecionado",oGrp2,{||ExcluiCDA()},084,016,,,,.T.,,"",,,,.F. )
   oBrw1      := MsSelect():New( "CDA","","",{{"CDA_ESPECI" ,"","ESPECIE",""},{"CDA_NUMERO" ,"","NUMERO",""},{"CDA_SERIE" ,"","SERIE",""},;
   {"CDA_SEQ" ,"","SEQ",""},{"CDA_NUMITE" ,"","NUMITE",""},{"CDA_BASE" ,"","BASE",""},{"CDA_ALIQ" ,"","ALIQ",""},;
   {"CDA_VALOR" ,"","VALOR",""},{"CDA_CODLAN" ,"","CODLAN",""},{"CDA_IFCOMP" ,"","IFCOMP",""},;
   {"CDA_CALPRO" ,"","CALPRO",""},{"CDA_TPLANC" ,"","TPLANC",""},{"CDA_FILIAL" ,"","FILIAL",""},{"CDA_CLIFOR" ,"","CLI/FOR",""}},.F.,,{044,012,184,516},,, oDlg1 )
   oDlg1:Activate(,,,.T.)
Return
//*************************************************
static function filtracda
   alert(xFilial("CDA")+'/'+nCDATPMOVI+'/'+nCDAFORMUL+'/'+cFCDACLIFO+'/')
   DBSELECTAREA("CDA")
   DBSETORDER(1)
   SET FILTER TO
   DBGOTOP()
   SET FILTER TO CDA_FILIAL==xFilial("CDA") .AND. CDA_TPMOVI==nCDATPMOVI .AND. CDA_FORMUL==nCDAFORMUL .AND. CDA_CLIFOR==cFCDACLIFO
   DBGOTOP()
return
//*************************************************
static function IncluiCDA
   if empty(cCDAESPECI) .or. empty(cCDACODLAN) .or. empty(nCDATPMOVI) .or. empty(cCDANUMERO) .or. empty(cCDACLIFOR)
      alert("Campos importantes estão em branco, revise.")
      return .t.
   endif
   If Iw_MsgBox( "Inclusão na tabela CDA. Confirma ?","Inclusão","YESNO")
      dbselectarea("CDA")
      reclock("CDA",.t.)
      CDA->CDA_FILIAL:=xFilial("CDA")
      CDA->CDA_TPMOVI:=nCDATPMOVI
      CDA->CDA_FORMUL:=nCDAFORMUL
      CDA->CDA_CLIFOR:=cCDACLIFOR
      CDA->CDA_ESPECI:=cCDAESPECI
      CDA->CDA_NUMERO:=cCDANUMERO
      CDA->CDA_SERIE :=cCDASERIE
      CDA->CDA_LOJA  :='01'
      CDA->CDA_NUMITE:=cCDANUMITE
      CDA->CDA_SEQ   :=cCDASEQ
      CDA->CDA_CALPRO:=cCDACALPRO
      CDA->CDA_BASE  :=nCDABASE
      CDA->CDA_ALIQ  :=nCDAALIQ
      CDA->CDA_VALOR :=nCDAVALOR
      CDA->CDA_CODLAN:=cCDACODLAN
      CDA->CDA_IFCOMP:=cCDAIFCOMP
      CDA->CDA_TPLANC:=cCDATPLANC
      msunlock()
      alert("Registro incluido")
      cCDACALPRO := Space(1)
      cCDACLIFOR := Space(6)
      cCDACODLAN := Space(10)
      cCDAESPECI := Space(5)
      cCDAIFCOMP := Space(6)
      cCDANUMERO := Space(9)
      cCDANUMITE := Space(4)
      cCDASEQ    := Space(3)
      cCDASERIE  := Space(3)
      cCDATPLANC := Space(1)
      nCDAALIQ   := 0
      nCDABASE   := 0
      nCDAVALOR  := 0
   endif
return .t.
//*************************************************
static function ExcluiCDA
   If Iw_MsgBox( "Excluir a linha destacada ?","EXCLUSAO","YESNO")
      dbselectarea("CDA")
      reclock("CDA",.f.)
      dbdelete()
      msunlock()
      alert("Registro excluido !")
      dbgobottom()
   endif
return .t.
STATIC FUNCTION GERACDD
   //=====================================================//
   //NOMEAR: PR_COPIATES.PRW
   //NOMEFU: geraccd
   //INICIO: 04/08/2016
   //APL001: popula tabela CDD com dados de notas vinculadas. 
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cQuery:=""
   Local nRegCdd:=0
	//saidas   
   cquery:="SELECT D2_FILIAL, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA, D2_NFORI, D2_SERIORI, F2_CHVNFE AS CHVREF2, F1_CHVNFE AS CHVREF1"
   cquery+="  FROM SD2010 D2 
   cquery+="  LEFT JOIN SF2010 F2 ON (D2_FILIAL=F2_FILIAL AND D2_NFORI=F2_DOC AND D2_SERIORI=F2_SERIE AND D2_CLIENTE=F2_CLIENTE AND F2.D_E_L_E_T_=' ')"
   cquery+="  LEFT JOIN SF1010 F1 ON (D2_FILIAL=F1_FILIAL AND D2_NFORI=F1_DOC AND D2_SERIORI=F1_SERIE AND D2_CLIENTE=F1_FORNECE AND F1.D_E_L_E_T_=' ')"
   cquery+=" WHERE D2_FILIAL='"+D2FILIAL+"' AND D2.D_E_L_E_T_=' '"
   cquery+=" AND D2_EMISSAO>='"+DTOS(MV_PAR01)+"' AND D2_EMISSAO<='"+DTOS(MV_PAR02)+"'"
   cquery+=" AND D2_SERIE IN ('4  ','5  ','0  ')"
   cquery+=" ORDER BY D2_EMISSAO, D2_SERIE, D2_DOC"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL2",.T.,.T.)
   dbgotop()      
   do while !eof()
      IF !EMPTY(SQL2->D2_NFORI)
      	//ajusta tabela CDD - Martiele 27/11/17 - Machado          
      	IF EMPTY(SQL2->CHVREF2) .AND. EMPTY(SQL2->CHVREF1)
    			alert("Nota de saida: "+sql2->d2_doc+" nao tem chave relacionada !")
     		else
	      	dbselectarea("CDD")
	      	dbsetorder(1)  //FILIAL+TPMOV+DOC+SERIE+CLIFOR+LOJA                                  +DOCREF+SERREF                    +PARREF+LOJREF
	      	dbseek(SQL2->d2_filial+'S'+sql2->d2_doc+sql2->d2_serie+sql2->d2_CLIENTE+sql2->d2_loja+sql2->d2_nfori+sql2->d2_seriori)
	      	if !found()
	      		reclock("CDD",.T.)
	      		CDD->CDD_FILIAL:=SQL2->d2_filial
	      		CDD->CDD_TPMOV :='S'
	      		CDD->CDD_DOC   :=sql2->d2_doc
	      		CDD->CDD_SERIE :=sql2->d2_serie
	      		CDD->CDD_CLIFOR:=sql2->d2_CLIENTE
	      		CDD->CDD_LOJA  :=sql2->d2_LOJA
	      		CDD->CDD_DOCREF:=sql2->d2_nfori
	      		CDD->CDD_SERREF:=sql2->d2_SERIORI
	      		CDD->CDD_PARREF:=sql2->d2_CLIENTE
	      		CDD->CDD_LOJREF:=sql2->d2_LOJA
	      		CDD->CDD_IFCOMP:='000004'
	      		CDD->CDD_CHVNFE:=IF(EMPTY(SQL2->CHVREF1),SQL2->CHVREF2,SQL2->CHVREF1)
	      		MSUNLOCK()
	      		nregcdd++       
	      	ENDIF
	      endif	
      ENDIF		           
      dbselectarea("SQL2")
      dbskip()
   enddo
   dbselectarea("SQL2")
   dbclosearea("SQL2")   
	// entradas
   cquery:="SELECT D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_NFORI, D1_SERIORI, F1_CHVNFE AS CHVREF1, F2_CHVNFE AS CHVREF2"
   cquery+="  FROM SD1010 D1 
   cquery+="  LEFT JOIN SF2010 F2 ON (D1_FILIAL=F2_FILIAL AND D1_NFORI=F2_DOC AND D1_SERIORI=F2_SERIE AND D1_FORNECE=F2_CLIENTE AND F2.D_E_L_E_T_=' ')"
   cquery+="  LEFT JOIN SF1010 F1 ON (D1_FILIAL=F1_FILIAL AND D1_NFORI=F1_DOC AND D1_SERIORI=F1_SERIE AND D1_FORNECE=F1_FORNECE AND F1.D_E_L_E_T_=' ')"
   cquery+="  WHERE D1_FILIAL='"+D1FILIAL+"' AND D1.D_E_L_E_T_=' '"
   cquery+=" AND D1_DTDIGIT>='"+DTOS(MV_PAR01)+"' AND D1_DTDIGIT<='"+DTOS(MV_PAR02)+"'"
   cquery+=" ORDER BY D1_DTDIGIT, D1_SERIE, D1_DOC"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQL1",.T.,.T.)
   dbgotop()
   do while !eof()  
      IF !EMPTY(SQL1->D1_NFORI)
      	//ajusta tabela CDD - Martiele 27/11/17 - Machado
      	IF EMPTY(SQL1->CHVREF2) .AND. EMPTY(SQL1->CHVREF1)
    			alert("Nota de entrada: "+sql1->d1_doc+" nao tem chave relacionada !")
     		else
	      	dbselectarea("CDD")
	      	dbsetorder(1)
	      	dbseek(SQL1->d1_filial+'E'+sql1->d1_doc+sql1->d1_serie+sql1->d1_fornece)
	      	if !found()
	      		reclock("CDD",.T.)
	      		CDD->CDD_FILIAL:=SQL1->d1_filial
	      		CDD->CDD_TPMOV :='E'
	      		CDD->CDD_DOC   :=sql1->d1_doc
	      		CDD->CDD_SERIE :=sql1->d1_serie
	      		CDD->CDD_CLIFOR:=sql1->d1_fornece
	      		CDD->CDD_LOJA  :=sql1->d1_LOJA
	      		CDD->CDD_DOCREF:=sql1->d1_nfori
	      		CDD->CDD_SERREF:=sql1->d1_SERIORI
	      		CDD->CDD_PARREF:=sql1->d1_fornece
	      		CDD->CDD_LOJREF:=sql1->d1_LOJA
	      		CDD->CDD_IFCOMP:='000004'
	      		CDD->CDD_CHVNFE:=IF(EMPTY(SQL1->CHVREF1),SQL1->CHVREF2,SQL1->CHVREF1)
	      		MSUNLOCK()
	      		NREGCDD++
	      	endif	
      	ENDIF
      ENDIF		   
      dbselectarea("SQL1")
      dbskip()
   enddo   
   dbselectarea("SQL1")
   dbclosearea("SQL1")   
   alert("Foram incluidos "+str(nregcdd,3,0)+" registros no CDD")
return .t.   
