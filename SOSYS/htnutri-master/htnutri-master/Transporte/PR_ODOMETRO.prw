//{HT} ================================================================================
//{HT} 000014 = User Function odom
//{HT} 000051 = static function busca
//{HT} 000077 = static function gravaOdo
//{HT} 000112 = User function tokio
//{HT} 000162 = Static Function Geratk
//{HT} 000238 = Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//{HT} 000341 = user function FREECTE
//{HT} 000364 = static function libtabs
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function odom
   //=====================================================//
   //MODULO: TMS
   //NOMEAR: ODOMETRO.PRW
   //NOMEFU: ODOM
   //INICIO: 01/01/11
   //APL001: Ajusta odometro das carretas.
   //CHM001: Menu Principal
   //DEP001: Busca(); Grava()
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cgetBuscar := Space(6)
   Private cplaca     := Space(7)
   Private tdataent   := CtoD(" ")
   Private tdatasai   := CtoD(" ")
   Private tdata      := CtoD(" ")
   Private noent      := 0
   Private nosai      := 0
   SetPrvt("dlgOdometro","sayBuscar","oSay1","oSay2","data","datasai","dataent","placa","getBuscar","btnBuscar")
   SetPrvt("odosai","odoent","oBtn1")
   dlgOdometr := MSDialog():New( 259,377,575,689,"Alteração de Odometro-ODOM",,,.F.,,,,,,.T.,,,.T. )
   sayBuscar  := TSay():New( 028,012,{||"VIAGEM"},dlgOdometro,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
   oSay1      := TSay():New( 088,012,{||"SAÍDA"},dlgOdometro,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
   oSay2      := TSay():New( 104,008,{||"ENTRADA"},dlgOdometro,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,028,008)
   ddata      := TSay():New( 028,108,{||tdata},dlgOdometro,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   datasai    := TSay():New( 088,108,{||tdatasai},dlgOdometro,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   dataent    := TSay():New( 104,108,{||tdataent},dlgOdometro,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   placa      := TSay():New( 016,040,{||cplaca},dlgOdometro,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   getBuscar  := TGet():New( 028,040,{|u| If(PCount()>0,cgetBuscar:=u,cgetBuscar)},dlgOdometro,056,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cgetBuscar",,)
   btnBuscar  := TButton():New( 040,040,"Buscar",dlgOdometro,{||busca()},056,012,,,,.T.,,"",,,,.F. )
   odosai     := TGet():New( 088,040,{|u| If(PCount()>0,nosai:=u,nosai)},dlgOdometro,056,008,'999999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nosai",,)
   odoent     := TGet():New( 104,040,{|u| If(PCount()>0,noent:=u,noent)},dlgOdometro,056,008,'999999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","noent",,)
   oBtn1      := TButton():New( 116,040,"Alterar",dlgOdometro,{||gravaodo()},056,012,,,,.T.,,"",,,,.F. )
   dlgOdometro:Activate(,,,.T.)
Return
static function busca
   //=====================================================//
   //MODULO: TMS
   //NOMEAR: ODOMETRO.PRW
   //NOMEFU: BUSCA
   //INICIO: 01/01/11
   //APL001: Posiciona no registro (DUV) de odometro para ajuste.
   //CHM001: Odom() via botao
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   dbselectarea("DUV")
   dbsetorder(1)
   dbseek(xFilial("DUV")+xFilial("SE1")+cgetBuscar)
   if !found()
      alert("Viagem inválida !")
      return
   endif
   noSai  :=DUV->DUV_ODOSAI
   noEnt  :=DUV->DUV_ODOENT
   tdata  :=DUV->DUV_DATA
   tdatasai :=DUV->DUV_DATSAI
   tdataent :=DUV->DUV_DATENT
   cplaca  :=DUV->DUV_CODVEI
Return
static function gravaOdo
   //=====================================================//
   //MODULO: TMS
   //NOMEAR: ODOMETRO.PRW
   //NOMEFU: GRAVAodo
   //INICIO: 01/01/11
   //APL001: Grava novos valores de Odometro em DUV
   //CHM001: Odom() via botão
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   dbselectarea("DTQ")
   dbsetorder(1)
   dbseek(xFilial("DTQ")+cgetBuscar)
   if !found()
      alert("Viagem inválida !")
      return
   endif
   if TRIM(DTQ->DTQ_ACERTO)!=""
      alert('Não pode alterar odometro de viagem que já tem acerto!')
      return
   endif
   if (noSai>=noEnt)
      alert('Odometro de Entrada deve ser maior que o de Saída!')
      return
   endif
   dbselectarea("DUV")
   reclock("DUV",.f.)
   DUV->DUV_ODOSAI:=noSai
   DUV->DUV_ODOent:=noEnt
   msunlock()
   alert('Odometro Alterado')
Return
//******************************************************************************************
User function tokio
   //=====================================================//
   //MODULO: FAT
   //NOMEAR: ODOMETRO.PRW
   //NOMEFU: TOKIO
   //INICIO: 15/02/11
   //APL001: Gera arquivo de averbação para seguradora TOKIO
   //CHM001: Menu Principal
   //DEP001: GeraTk
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cLocArq   := "C:\TOKIO"+SPACE(42)
   Private nfimnf    := 0
   Private nininf    := 0
   Private aItems  :={"Para Local do Arquivo Sugiro C:\TOKIO"}
   Private nlist:=1
   SetPrvt("oDlg9","oSay1","oSay2","oSay3","oGet1","oGet2","oGet3","oBtn1","oBtn2","oBtn3")
   SetPrvt("oBrw9","oLBox1")
   DBSELECTAREA("SF3")
   vini:=ddatabase-30
   vini:=ctod("01/"+substr(dtoc(vini),4,5))
   cQuery:="SELECT F3_EMISSAO AS EMISSAO, F3_NFISCAL AS NFISCAL, F3_OBSERV AS OBSERV"
   cQuery+=" FROM SF3010"
   cQuery+=" WHERE D_E_L_E_T_=' ' AND F3_FILIAL='"+xFilial("SF3")+"'"
   cQuery+=" AND F3_EMISSAO>='"+DTOS(vini)+"' AND F3_EMISSAO<='"+DTOS(DDATABASE)+"'"
   cQuery+=" AND F3_SERIE='4  ' AND F3_CFO>'500 '"
   cQuery+=" ORDER BY F3_EMISSAO, F3_NFISCAL"
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., "TOPCONN", TCGenQry( ,,cQuery ), "FORDEV", .t., .t. )
   DBGOTOP()
   do while !eof()
      aadd(aItems,DTOC(STOD(fordev->emissao))+"-"+fordev->nfiscal+"="+fordev->observ)
      dbskip()
   enddo
   DBSELECTAREA("FORDEV")
   DBCLOSEAREA()
   oDlg9 := MSDialog():New( 105,457,782,933,"Gera Arquivo de Averbação para TOKIO-TOKIO",,,.F.,,,,,,.T.,,,.T. )
   oSay1 := TSay():New( 288,008,{||"Da Nota :"},oDlg9,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2 := TSay():New( 288,120,{||"Até a Nota :"},oDlg9,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3 := TSay():New( 300,008,{||"Local Arquivo :"},oDlg9,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oLBox1:= TListBox():New(004,008,{|u|if(Pcount()>0,nList:=u,nList)},aItems,228,275,,oDlg9,,,,.T.)
   oGet1 := TGet():New( 284,048,{|u| If(PCount()>0,nininf:=u,nininf)},oDlg9,060,008,'999999999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nininf",,)
   oGet2 := TGet():New( 284,160,{|u| If(PCount()>0,nfimnf:=u,nfimnf)},oDlg9,060,008,'999999999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nfimnf",,)
   oGet3 := TGet():New( 300,048,{|u| If(PCount()>0,cLocArq:=u,cLocArq)},oDlg9,172,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cLocArq",,)
   oBtn1 := TButton():New( 320,044,"GERA",oDlg9,{||GeraTk()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2 := TButton():New( 320,108,"SAI",oDlg9,{||oDlg9:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg9:Activate(,,,.T.)
Return
Static Function Geratk
   //=====================================================//
   //MODULO: FAT
   //NOMEAR: ODOMETRO.PRW
   //NOMEFU: GERATK
   //INICIO: 15/02/11
   //APL001: Gera o arquivo e o relatorio de averbação para seguradora TOKIO
   //CHM001: Tokio() via botão
   //DEP001: RunReport()
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nn
   Local aPerg    :={}
   Local cDesc1         := "Gera arquivo de averbação de carga para seguradora TOKIO. "
   Local cDesc2         := "Contato Tokio - Sr. Jean - Fone 11 3054 7096"
   Local cDesc3         := "Arquivo para Averbação Seguradora Tokio"
   Local cPict          := ""
   Local titulo         := "Arquivo para Averbação Seguradora Tokio"
   Local nLin           := 80
   Local Cabec1         := "Notas Acima de R$ RRR emitidas em FF/FF/FF"
   Local Cabec2         := ""
   Local imprime        := .T.
   Local aOrd       := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "TOKIO"
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private m_pag        := 01
   Private wnrel        := "TOKIO_0001"
   private cPerg     := "TOKIO_0001"
   Private cString    := ""
   mv_par01:=nininf
   mv_par02:=nfimnf
   mv_par03:='4  '
   mv_par04:=cLocArq
   MV_PAR04:=ALLTRIM(MV_PAR04)
   If !File(mv_par04+"\*.*")
      MakeDir(mv_par04)
   EndIf
   TokioArq:=mv_par04+"\HT"+xFilial("SF2")+"_"+PADL(mv_par01,9,"0")+"_"+PADL(mv_par02,9,"0")+".TXT"
   Cabec1:= "Nf: "+PADL(mv_par01,9,"0")+" Ate: "+PADL(mv_par02,9,"0")+" Arq: "+tokioarq
   Cabec2:= "     Ser    Nota        UF              Placa       Data             Valor  "
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   cQuery:= "SELECT F3_FILIAL, F3_SERIE, F3_NFISCAL, F3_ESTADO, F3_VALCONT, F3_EMISSAO, F3_DTCANC, F3_CLIEFOR, F3_TIPO, F3_CFO"
   cQuery+= " FROM SF3010 F3"
   cQuery+= " WHERE F3.D_E_L_E_T_=' '"
   cQuery+= " AND F3_NFISCAL>='"+PADL(mv_par01,9,"0")+"'"
   cQuery+= " AND F3_NFISCAL<='"+PADL(mv_par02,9,"0")+"'"
   cQuery+= " AND F3_SERIE='"+mv_par03+"'"
   cQuery+= " AND F3_CFO>'500 '"
   cQuery+= " AND F3_FILIAL='"+XFILIAL("SF3")+"'"
   cQuery+= " ORDER BY F3_SERIE, F3_NFISCAL"
   //memowrite("c:\tokiosql.txt",cQuery)
   cQuery := ChangeQuery( cQuery )
   dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TOKIO', .t., .t. )
   nTipo := If(aReturn[4]==1,15,18)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
   DBSELECTAREA("TOKIO")
   DBCLOSEAREA()
Return
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
   //=====================================================//
   //MODULO: FAT
   //NOMEAR: ODOMETRO.PRW
   //NOMEFU: RUNREPORT
   //INICIO: 15/02/11
   //APL001: Imprime relatorio de averbação para seguradora TOKIO
   //CHM001: GeraTK()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOrdem, sTokio, sReg
   dbSelectArea("TOKIO")
   dbGoTop()
   sTokio:=""
   DO WHILE !EOF()
      // PLACA
      dbselectarea("SF2")
      dbsetorder(1)
      dbseek(tokio->f3_filial+TOKIO->F3_NFISCAL+TOKIO->F3_SERIE+TOKIO->F3_CLIEFOR)
      vPlaca:=if(empty(tokio->f3_dtcanc),left(sf2->f2_veicul1,7),"ZZZ9999")
      if empty(vplaca)
         vPlaca:="ZZZ9999"
      endif
      // NREDUZ
      dbselectarea(if(tokio->f3_tipo$"DB","SA2","SA1"))
      dbsetorder(1)
      dbseek(tokio->f3_filial+TOKIO->F3_CLIEFOR)
      vNReduz:=if(tokio->f3_tipo$"DB",SA2->A2_NREDUZ,SA1->A1_NREDUZ)
      dbselectarea("TOKIO")
      sReg:=if(tokio->f3_filial="01","001  ","002  ")
      sReg+=padr(tokio->f3_SERIE,5," ")+"  "+padr(tokio->f3_NFISCAL,10," ")+"  RS      "+TOKIO->F3_ESTADO+"   T  "
      sReg+=vPlaca+"  "+SUBSTR(TOKIO->F3_EMISSAO,7,2)+"  "+SUBSTR(TOKIO->F3_EMISSAO,5,2)+"  "+SUBSTR(TOKIO->F3_EMISSAO,1,4)+"  "
      vobs:=space(10)
      if empty(tokio->f3_dtcanc)
         chave:=tokio->f3_filial+TOKIO->F3_NFISCAL+TOKIO->F3_SERIE+TOKIO->F3_CLIEFOR
         vobs:=""
         vvlr:=0
         do while !eof() .and. chave==tokio->f3_filial+TOKIO->F3_NFISCAL+TOKIO->F3_SERIE+TOKIO->F3_CLIEFOR
            if substr(tokio->f3_cfo,2,3)$"922;122"  // venda entrega futura/venda conta e ordem
               vvlr+=0
               vobs+="CFOP "+TOKIO->F3_CFO
            elseif SF2->F2_PLIQUI>40000 .AND. .NOT. (SF2->F2_CLIENT$'I01060 / O00107 ')
               // CAMIL // EXTREMO
               vvlr+=0
               vobs+="NOTA MAE"
            else
               vvlr+=tokio->f3_VALCONT
               if substr(tokio->f3_cfo,2,3)$"116;924"  // remessas de venda entrega futura ou venda conta e ordem
                  vobs+=substr(SF2->F2_SMEN,4,10)
               endif
            endif
            dbskip()
         enddo
         if empty(vobs)
            vobs:=space(10)
         endif
         sReg+=padl(u_pmsonum(vvlr),18,"0")
      else
         sReg+=padl(1,18,"0")
         vobs:="CANCELADO "
         dbskip()
      endif
      sReg+="  "+space(18)+"  "
      sReg+=vobs
      sReg+=chr(13)+chr(10)
      sTokio:=sTokio+sReg
   ENDDO
   memowrite(tokioarq,sTokio)
   SetRegua(RecCount())
   dbGoTop()
   acum:=0
   for n:=1 to mlcount(sTokio,144)
      If nLin > 55
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
      dbselectarea("SF2")
      dbsetorder(1)
      dbseek(tokio->f3_filial+TOKIO->F3_NFISCAL+TOKIO->F3_SERIE+TOKIO->F3_CLIEFOR)
      vPlaca:=if(empty(tokio->f3_dtcanc),left(sf2->f2_veicul1,7),space(7))
      // NREDUZ
      dbselectarea(if(tokio->f3_tipo$"DB","SA2","SA1"))
      dbsetorder(1)
      dbseek(tokio->f3_filial+TOKIO->F3_CLIEFOR)
      vNReduz:=if(tokio->f3_tipo$"DB",SA2->A2_NREDUZ,SA1->A1_NREDUZ)
      dbselectarea("TOKIO")
      linha:=memoline(sTokio,114,n)
      @nlin,000 psay linha
      acum:=acum+(val(substr(linha,64,18))/100)
      nLin := nLin + 1
   next
   @nlin,61 psay "Total : "+transform(acum,"@E 9,999,999.99")
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//***************************************************************************************
user function FREECTE
   // limpa tabelas de viagens associadas ao CT-e
   // SÓ PODE SER USADO DEPOIS QUE O CTE TIVER SIDO ESTORNADO
   Private cdocumento := Space(9)
   Private clote      := Space(6)
   Private cserie     := Space(3)
   Private cviagem    := Space(6)
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oBtn1","oBtn2","oGet1","oGet2","oGet3","oGet4")
   oDlg1      := MSDialog():New( 284,473,516,824,"Desbloqueio de Viagem de CT-e-FREECTE",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 008,072,{||"Informe :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 024,024,{||"Lote :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 036,024,{||"Viagem :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay4      := TSay():New( 048,024,{||"Documento :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   //oSay5      := TSay():New( 060,024,{||"Serie :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBtn1      := TButton():New( 084,024,"Desbloqueia",oDlg1,{||libtabs()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 084,104,"Sai",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oGet1      := TGet():New( 024,068,{|u| If(PCount()>0,clote:=u,clote)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","clote",,)
   oGet2      := TGet():New( 036,068,{|u| If(PCount()>0,cviagem:=u,cviagem)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cviagem",,)
   oGet3      := TGet():New( 048,068,{|u| If(PCount()>0,cdocumento:=u,cdocumento)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cdocumento",,)
   //oGet4      := TGet():New( 060,068,{|u| If(PCount()>0,cserie:=u,cserie)},oDlg1,024,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cserie",,)
   oDlg1:Activate(,,,.T.)
Return
static function libtabs
   clotenfc  :=padl(alltrim(clote),6,'0')
   cviagem  :=padl(alltrim(cviagem),6,'0')
   cdocumento :=padl(alltrim(cdocumento),9,'0')
   cserie  :='0  '
   tberr   :=''
   dbselectarea("SF3")
   dbsetorder(5) // FILIAL+SERIE+NFISCAL
   dbseek(xFilial("SF3")+cserie+cdocumento)
   if found()
      alert("O CTe Ainda Não Foi Cancelado !")
      return .t.
   endif
   // limpa viagem no dt6
   dbselectarea("DT6")
   dbsetorder(1) //  filial+fildoc+doc+serie
   dbseek(xFilial("DT6")+"01"+cdocumento+cserie)
   if found()
      reclock("DT6",.f.)
      dt6->dt6_numvga:=""
      msunlock()
   endif
   // limpa o lote
   dbselectarea("DTP")
   dbsetorder(1)
   dbseek(xfilial("DTP")+cLoteNfc)
   if !found() .or. dtp->dtp_viagem<>cviagem
      alert('Lote não condiz com a viagem !')
      return .t.
   endif
   reclock("DTP",.f.)
   dtp->dtp_viagem:=''
   dtp->dtp_status:='2' // digitado
   msunlock()
   // limpa mov viagem = DUD JÁ FOI LIMPO QUANDO ESTORNOU O CALCULO DO CTE.= MACHADO 13/07/12
   //dbselectarea("DUD")
   //dbsetorder(1)  // filial+fildoc+doc+serie+filori+viagem
   //dbseek(xfilial("DUD")+'01'+cdocumento+cserie)
   //if !found()
   //   tberr+=',DUD'
   //endif
   //do while !eof() .and. ('01'+cdocumento+cserie==dud->dud_filori+dud->dud_doc+dud->dud_serie)
   // reclock("DUD",.f.)
   // delete
   // msunlock()
   // dbskip()
   //enddo
   // limpa motoristas viagem
   dbselectarea("DUP")
   dbsetorder(1)
   dbseek(xfilial("DUP")+'01'+cViagem)
   if !found()
      tberr+=',DUP'
   endif
   do while !eof() .and. ('01'+cViagem==dup->dup_filori+dup->dup_viagem)
      reclock("DUP",.f.)
      delete
      msunlock()
      dbskip()
   enddo
   // limpa veiculos da viagem
   dbselectarea("DTR")
   dbsetorder(1)
   dbseek(xfilial("DTR")+'01'+cViagem)
   if !found()
      tberr+=',DTR'
   endif
   do while !eof() .and. ('01'+cViagem==dtr->dtr_filori+dtr->dtr_viagem)
      reclock("DTR",.f.)
      delete
      msunlock()
      dbskip()
   enddo
   // limpa Viagem
   dbselectarea("DTQ")
   dbsetorder(1)
   dbseek(xfilial("DTQ")+cViagem)
   if !found()
      tberr+=',DTQ'
   endif
   reclock("DTQ",.f.)
   delete
   msunlock()
   // limpa dtw
   dbselectarea("DTW")
   dbsetorder(1)
   dbseek(xfilial("DTW")+'01'+cViagem)
   if !found()
      tberr+=',DTW'
   endif
   do while !eof() .and. ('01'+cViagem==dtw->dtw_filori+dtw->dtw_viagem)
      reclock("DTW",.f.)
      delete
      msunlock()
      dbskip()
   enddo
   IF EMPTY(TBERR)
Admin
      ALERT("CT-e, lotes e viagens liberadas.")
   else
      alert("Erro nas tabelas : "+tberr+" avise o Machado.")
   endif
   oDlg1:End()
RETURN
