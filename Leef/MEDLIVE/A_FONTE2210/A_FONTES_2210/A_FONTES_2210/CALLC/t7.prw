//{IX} ================================================================================
//{IX} 000023 = User Function T7  // Tela 7 - Followup Cliente
//{IX} 000162 = Static Function HeadObs()  // HEADER E ACOLS PARA OBSERVACOES
//{IX} 000169 = Static Function HeadCnt()  // HEADER E ACOLS PARA CONTATOS
//{IX} 000192 = Static Function HeadDoc()  // HEADER E ACOLS PARA DOCUMENTOS
//{IX} 000201 = static function crgCli   // CARREGA DADOS DO CLIENTE
//{IX} 000218 = static function crgobs  // carrega observações do cliente. Z03
//{IX} 000240 = static function crgesp   // carrega especialidades
//{IX} 000260 = static function crgcnt  // carrega contatos
//{IX} 000282 = static Function t7obs(pInc)
//{IX} 000305 = static function grvobs // grava observacao
//{IX} 000330 = static function grvpot  // grava potenciais do cliente
//{IX} 000355 = static function t7exc  // exclui observacao
//{IX} 000372 = static function grvesp  // grava especialidades
//{IX} 000397 = static function viewcnt   // mostra dados do contato
//{IX} 000423 = static function viewdoc  // mostra/altera documentos do cliente.  ROTINA DESATIVADA.
//{IX} 000430 = static function crgdoc()   //  carrega documentos do cliente
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function T7  // Tela 7 - Followup Cliente
   // Leef Tecnologia - Paulo Machado - Dezembro/2018
   // -----------------------------------------------
   Local n7Opc := GD_INSERT+GD_DELETE+GD_UPDATE
   Local filEsp := ""
   Local strESP := {}  // estrutura tmp para especialidades
   Private aColObs := {}
   Private aColCnt := {}
   Private aColDoc := {}
   Private aHeadObs:= {}
   Private aHeadCnt:= {}
   Private aHeadDoc:= {}
   Private c7Cargo := Space(15)
   Private c7CNPJ  := Space(18)
   Private c7CodCli:= Space(6)
   Private c7Loja  :=space(2)
   Private c7Email := Space(100)
   Private c7Fone  := Space(20)
   Private c7Nome  := Space(50)
   Private c7RazSoc:= Space(50)
   Private d7DtNas := CtoD(" ")
   Private n7Conv  := 0
   Private n7Mater := 0
   Private n7Medic := 0
   Private n7Nutric:= 0
   Private n7Onco  := 0
   Private n7Partic:= 0
   Private n7Sus   := 0
   Private n7Total := 0
   Private filZ03  := xfilial("Z03")
   Private filSA1  := xfilial("SA1")
   Private filSU5  := xfilial("SU5")
   Private filSA3  := xfilial("SA3")
   Private filACB  := xfilial("ACB")
   Private filAC9  := xfilial("AC9")
   Private filACC  := xfilial("ACC")
   Private filAC8  := xfilial("AC8")
   Private filSX5  := xFilial("SX5")
   Private filSUM  := xFilial("SUM")
   Private tamobs  := 70  // tamanho da linha do obs no preview multiline
   Private recnosa1:= "000000000"
   Private cMkESP  := GetMark()
   //
   SetPrvt("o7Dlg1","o7Say1","o7Say2","o7Say3","o7Get1","o7Get2","o7Get3","o7Fld1","brwEsp","o7Btn5","o7Say14","o7Say15")
   SetPrvt("o7Say17","o7Say18","oBrwCnt","o7Get12","o7Get13","o7Get14","o7Get15","o7Get16","o7Btn6","o7Btn7","o7Btn8")
   SetPrvt("o7Say19","o7Say20","o7Say21","o7Say22","o7Say23","o7CBox1","o7Get17","o7Get18","o7Get19","o7Get20","oBrwDoc")
   SetPrvt("o7Btn11","o7Btn12","o7Btn13","o7Btn14","o7Grp1","o7Say4","o7Say5","o7Say6","o7Say7","o7Say8","o7Say9","o7Say10")
   SetPrvt("o7Say12","o7Say13","o7Get4","o7Get5","o7Get6","o7Get7","o7Get8","o7Get9","o7Get10","o7Get11","o7Btn1","o7Grp2")
   SetPrvt("o7Btn2","o7Btn3","o7Btn4","o7Btn15")
   //
   //-------------------------------------//
   //dados para teste                     //
   //dbselectarea("SUA")                  //
   //dbsetorder(1) // FILIAL+NUM          //
   //DBSEEK(xFilial("SUA")+"156091")      //
   //crgCli()                             //
   // ------------------------------------//
   //
   dbselectarea("SA1")
   dbsetorder(1)  // filial+cod
   dbseek(filSA1+c5CodCli+c5Loja)
   recnosa1:=padl(recno(),9,"0")
   c7CodCli:=sa1->a1_cod
   c7Loja  :=sa1->a1_loja
   c7espec :=sa1->a1_espcc
   // cria tabela temporaria para especialidades
   aadd(strEsp,{"MK"    ,"C", 2,0})
   aadd(strEsp,{"CHAVE" ,"C", 6,0})
   aadd(strEsp,{"DESCRI","C",55,0})
   filEsp:=Criatrab(strEsp,.T.)
   DBUSEAREA(.t.,,filESP,"XESP")
   aCpoEsp:={{ "MK",,"Mark","@!"},{"DESCRI",,"Especialidade","@!"}}
   //
   o7Dlg1  := MSDialog():New( 092,232,651,917,"TELA T7 - Followup Cliente-02/02/23",,,.F.,,,,,,.T.,,,.T. )
   // ABA GERAL
   o7Say1  := TSay():New( 004,004,{||"Código"}      ,o7Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7Say2  := TSay():New( 004,056,{||"CNPJ"}        ,o7Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7Say3  := TSay():New( 004,128,{||"Razão Social"},o7Dlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7Get1  := TGet():New( 012,004,{|u| If(PCount()>0,c7CodCli:=u,c7CodCli)},o7Dlg1,040,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c7CodCli",,)
   o7Get2  := TGet():New( 012,056,{|u| If(PCount()>0,c7CNPJ:=u,c7CNPJ)}    ,o7Dlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c7CNPJ",,)
   o7Get3  := TGet():New( 012,128,{|u| If(PCount()>0,c7RazSoc:=u,c7RazSoc)},o7Dlg1,204,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c7RazSoc",,)
   o7Fld1  := TFolder():New( 024,004,{"Geral","Especialidades","Contatos","Documentos"},{},o7Dlg1,,,,.T.,.F.,328,228,)
   // ABA GERAL GRUPO POTENCIAL
   o7Grp1  := TGroup():New( 000,000,072,324,"Potencial do Cliente",o7Fld1:aDialogs[1],CLR_BLACK,CLR_WHITE,.T.,.F. )
   o7Say4  := TSay():New( 012,004,{||"Número de Leitos"},o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   o7Say5  := TSay():New( 028,004,{||"Total"}           ,o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o7Say6  := TSay():New( 040,004,{||"SUS %"}           ,o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o7Say7  := TSay():New( 028,068,{||"Partic %"}        ,o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o7Say8  := TSay():New( 040,068,{||"Convên %"}        ,o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,025,008)
   o7Say9  := TSay():New( 012,144,{||"Potencial de Compra (R$)"},o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   o7Say10 := TSay():New( 028,144,{||"Material"}        ,o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7Say11 := TSay():New( 040,144,{||"Medicamentos"}    ,o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7Say12 := TSay():New( 028,240,{||"Nutrição"}        ,o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7Say13 := TSay():New( 040,240,{||"Oncologia"}       ,o7Grp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7Get4  := TGet():New( 028,028,{|u| If(PCount()>0,n7Total:=u,n7Total)}  ,o7Grp1,035,008,'9999'             ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","n7Total",,)
   o7Get5  := TGet():New( 040,028,{|u| If(PCount()>0,n7Sus:=u,n7Sus)}      ,o7Grp1,035,008,'@E 999.99'        ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","n7Sus",,)
   o7Get6  := TGet():New( 028,096,{|u| If(PCount()>0,n7Partic:=u,n7Partic)},o7Grp1,035,008,'@E 999.99'        ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","n7Partic",,)
   o7Get7  := TGet():New( 040,096,{|u| If(PCount()>0,n7Conv:=u,n7Conv)}    ,o7Grp1,035,008,'@E 999.99'        ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","n7Conv",,)
   o7Get8  := TGet():New( 028,184,{|u| If(PCount()>0,n7Mater:=u,n7Mater)}  ,o7Grp1,050,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","n7Mater",,)
   o7Get9  := TGet():New( 040,184,{|u| If(PCount()>0,n7Medic:=u,n7Medic)}  ,o7Grp1,050,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","n7Medic",,)
   o7Get10 := TGet():New( 028,272,{|u| If(PCount()>0,n7Nutric:=u,n7Nutric)},o7Grp1,050,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","n7Nutric",,)
   o7Get11 := TGet():New( 040,272,{|u| If(PCount()>0,n7Onco:=u,n7Onco)}    ,o7Grp1,050,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","n7Onco",,)
   o7Btn1  := TButton():New( 056,128,"Grava",o7Grp1,{||grvpot()},037,012,,,,.T.,,"",,,,.F. )
   // ABA GERAL GRUPO OBSERVACOES
   o7Grp2  := TGroup():New( 076,000,212,324,"Observações",o7Fld1:aDialogs[1],CLR_BLACK,CLR_WHITE,.T.,.F. )
   o7Btn2  := TButton():New( 195,056,"Nova"  ,o7Grp2,{||t7obs(.T.)}  ,037,012,,,,.T.,,"",,,,.F. )
   o7Btn3  := TButton():New( 195,132,"Altera",o7Grp2,{||t7obs(.F.)}  ,037,012,,,,.T.,,"",,,,.F. )
   o7Btn4  := TButton():New( 195,212,"Exclui",o7Grp2,{||t7exc()}     ,037,012,,,,.T.,,"",,,,.F. )
   o7Btn15 := TButton():New( 256,144,"Fecha" ,o7Dlg1,{||o7Dlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   // ABA ESPECIALIDADES (2)
   o7Btn5 := TButton():New( 195,140,"Grava",o7Fld1:aDialogs[2],{||GrvEsp()},037,012,,,,.T.,,"",,,,.F. )
   // ABA CONTATOS (3)
   o7Btn6 := TButton():New( 195,068,"Cad.Contatos",o7Fld1:aDialogs[3],{||TMKA070()}                                  ,045,012,,,,.T.,,"",,,,.F. )
   o7Btn7 := TButton():New( 195,124,"Associação"  ,o7Fld1:aDialogs[3],{||FtContato('SA1',SA1->(RecNo()),4), crgCnt()},045,012,,,,.T.,,"",,,,.F. )
   o7Btn8 := TButton():New( 195,180,"Visualiza"   ,o7Fld1:aDialogs[3],{||viewcnt()}                                  ,045,012,,,,.T.,,"",,,,.F. )
   // ABA DOCUMENTOS (4)
   //o7Btn12 := TButton():New( 195,140,"Altera",o7Fld1:aDialogs[4],{||viewdoc(), crgdoc()},037,012,,,,.T.,,"",,,,.F. ) // cfe Grasiano, somente farmaceutica fara alterações.
   //-----------------
   HeadObs()
   HeadCnt()
   HeadDoc()
   //-----------------
   oBrwObs:= MsNewGetDados():New(084,008,190,320,n7Opc,'AllwaysTrue()','AllwaysTrue()','',{},2,99,'AllwaysTrue()','','AllwaysTrue()',o7Grp2,aHeadObs,aColObs )
   oBrwCnt:= MsNewGetDados():New(008,008,190,320,n7Opc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',o7Fld1:aDialogs[3],aHeadCnt,aColCnt)
   oBrwDoc:= MsNewGetDados():New(008,008,190,320,n7Opc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',o7Fld1:aDialogs[4],aHeadDoc,aColDoc )
   oBrwEsp:= MsSelect():New( "XESP","MK","",aCpoEsp,.F.,cMKEsp,{008,008,190,320},,, o7Fld1:aDialogs[2] )
   //-----------------
   crgcli()
   crgobs()
   crgcnt()
   crgdoc()
   crgesp()
   o7Dlg1:Activate(,,,.T.)
   //Fecha a Area e elimina os arquivos de apoio criados em disco.
   dbselectarea("XESP")
   DbCloseArea()
   Iif(File(filesp + GetDBExtension()),FErase(filesp  + GetDBExtension()) ,Nil)
Return
//******************************************************
Static Function HeadObs()  // HEADER E ACOLS PARA OBSERVACOES
   Aadd(aHeadObs,{"Data/Hora" ,"Z03DATA","",16,0,"","","C","",""})
   Aadd(aHeadObs,{"Usuario"   ,"Z03NUSU","",10,0,"","","C","",""})
   Aadd(aHeadObs,{"Observação","Z03OBSV","",tamobs,0,"","","C","",""})
   aColObs:={{SPACE(aHeadObs[1][4]),SPACE(aHeadObs[2][4]),SPACE(aHeadObs[3][4]),SPACE(17),.F.}}  // o quarto campo não deve aparecer.
RETURN
//******************************************************
Static Function HeadCnt()  // HEADER E ACOLS PARA CONTATOS
   Aadd(aHeadCnt,{"Nome"       ,"U5_CONTAT" ,"",20,0,"","","C","",""})  // 1 1
   Aadd(aHeadCnt,{"Cargo"      ,"UM_DESC"   ,"",15,0,"","","C","",""})  // 2 2
   Aadd(aHeadCnt,{"DDD"        ,"U5_DDD"    ,"",3 ,0,"","","C","",""})  // 3
   Aadd(aHeadCnt,{"Telefone"   ,"U5_FONE"   ,"",15,0,"","","C","",""})  // 4 3
   Aadd(aHeadCnt,{"Email"      ,"U5_EMAIL"  ,"",50,0,"","","C","",""})  // 5 4
   Aadd(aHeadCnt,{"Aniversario","U5_NIVER"  ,"",08,0,"","","D","",""})  // 6 5
   Aadd(aHeadCnt,{"Cod.Cnt."   ,"U5_CODCONT","",06,0,"","","C","",""})  // 7 6
   aColCnt:={{SPACE(aHeadCnt[1][4]),;
   SPACE(aHeadCnt[2][4]),;
   SPACE(aHeadCnt[3][4]),;
   SPACE(aHeadCnt[4][4]),;
   SPACE(aHeadCnt[5][4]),;
   ctod(""),;
   SPACE(aHeadCnt[7][4]),.F.}}
   //   aColCnt:={{SPACE(aHeadCnt[1][4]),;
   //              SPACE(aHeadCnt[2][4]),;
   //     SPACE(aHeadCnt[3][4]),;
   //     SPACE(aHeadCnt[3][4]),;
   //     ctod(""),;
   //     SPACE(aHeadCnt[6][4]),.F.}}
Return
//******************************************************
Static Function HeadDoc()  // HEADER E ACOLS PARA DOCUMENTOS
   Aadd(aHeadDoc,{"Nome"       ,"ACB_DESCRI","",30,0,"","","C","",""})
   Aadd(aHeadDoc,{"Dt.Inclusao","ACB_MLDTIN","",08,0,"","","D","",""})
   Aadd(aHeadDoc,{"Dt.Validade","ACB_MLDTVL","",08,0,"","","D","",""})
   Aadd(aHeadDoc,{"Verificado" ,"ACB_MLFMOK","",03,0,"","","C","",""})
   Aadd(aHeadDoc,{"Arquivo"    ,"ACB_OBJETO","",99,0,"","","C","",""})
   aColDoc:={{SPACE(aHeadDoc[1][4]),ctod(""),ctod(""),SPACE(aHeadDoc[4][4]),SPACE(aHeadDoc[5][4]),.f.}}
Return
//******************************************************
static function crgCli   // CARREGA DADOS DO CLIENTE
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(filSA1+c5codCli+c5Loja)
   c7Cnpj  := sa1->a1_cgc
   c7CodCli:= sa1->a1_cod
   c7RazSoc:= sa1->a1_nome
   n7Total := sa1->a1_mltotal
   n7Partic:= sa1->a1_mlpart
   n7SUS   := sa1->a1_mlsus
   n7Conv  := sa1->a1_mlconv
   n7Mater := sa1->a1_mpcmat
   n7Medic := sa1->a1_mpcmed
   n7Nutric:= sa1->a1_mpcnut
   n7Onco  := sa1->a1_mpconc
return
//********************************
static function crgobs  // carrega observações do cliente. Z03
   local chave :=filZ03+"SA1"+recnosa1
   Local aDados:={}
   local idmemo:=1
   LOCAL idlin :=1
   dbselectarea("Z03")
   dbsetorder(1)  // filial+tabela+recno+data+hora
   dbseek(chave)
   do while !eof() .and. chave==z03->z03_filial+z03->z03_tabela+z03->z03_recno
      idlin:=1
      aadd(aDados, {dtoc(z03->z03_data)+" "+z03->z03_hora, z03->z03_nomusu, memoline(z03->z03_memo,tamobs,idlin), dtos(z03->z03_data)+z03->z03_hora+padl(idmemo,4,'0'), .f.})
      idmemo:=idmemo+1
      for idlin:=2 to mlcount(z03->z03_memo,tamobs)
         aadd(aDados, {"","", memoline(z03->z03_memo,tamobs,idlin), dtos(z03->z03_data)+z03->z03_hora+padl(idmemo,4,'0'), .f.})
         idmemo:=idmemo+1
      next
      dbskip()
   enddo
   oBrwObs:SetArray(aDados,.T.)
   oBrwObs:oBrowse:Refresh()
return
//********************************
static function crgesp   // carrega especialidades
   dbselectarea("SX5")
   DBSETORDER(1)
   dbseek(filSX5+"1Y")
   do while !eof() .and. filSX5+"1Y"==SX5->X5_FILIAL+SX5->X5_TABELA
      dbselectarea("XESP")
      reclock("XESP",.t.)
      if alltrim(sx5->x5_chave)$c7espec
         XESP->MK:=cMkEsp
      endif
      XESP->CHAVE :=sx5->x5_chave
      XESP->DESCRI:=sx5->x5_descri
      msunlock()
      dbselectarea("SX5")
      dbskip()
   enddo
   dbselectarea("XESP")
   dbgotop()
return .t.
//********************************
static function crgcnt  // carrega contatos
   local cntkey:=filAC8+'SA1'+filAC8+padr(c7CodCli+c7Loja,25)
   local aDados:={}
   dbselectarea("AC8")
   dbsetorder(2)  // filial+entida+filent+codent+codcon
   dbseek(cntkey)
   do while !eof() .and. cntkey==ac8->ac8_filial+ac8->ac8_entida+ac8->ac8_filent+ac8->ac8_codent
      dbselectarea("SU5")
      dbsetorder(1)  // filial+codcont+idexc
      dbseek(filSU5+ac8->ac8_codcon)
      dbselectarea("SUM")
      dbsetorder(1) // filial+cargo
      dbseek(filSUM+SU5->U5_FUNCAO)
      // os alltrim no ddd e no fone - assis em 270819 1616
      aadd(aDados, {SU5->U5_CONTAT,SUM->UM_DESC, SU5->U5_DDD, SU5->U5_FONE, SU5->U5_EMAIL, SU5->U5_NIVER, SU5->U5_CODCONT,.f.})
      dbselectarea("AC8")
      dbskip()
   enddo
   oBrwCnt:SetArray(aDados,.T.)
   oBrwCnt:oBrowse:Refresh()
return
//********************************
static Function t7obs(pInc)
   Private edtobs :=""
   Private NovaObs:=pInc
   Private cDdsObs:=USRRETNAME(RETCODUSR())+" "+dtoc(dDatabase)+" "+time()
   if !pInc
      edtobs:=oBrwObs:aCols[oBrwObs:oBrowse:nAt][4]
      vData :=substr(edtobs,1,8)
      vhora :=substr(edtobs,9,5)
      dbselectarea("Z03")
      dbsetorder(1)  // filial+tabela+recno+data+hora
      dbseek(filZ03+"SA1"+recnosa1+vdata+vhora)
      edtobs :=z03->z03_memo
      cDdsObs:=z03->z03_codusu+" "+dtoc(z03->z03_data)+" "+z03->z03_hora
   endif
   SetPrvt("oDlg1","oMGet1","oBtn1","oBtn2")
   o7oDlg1  := MSDialog():New( 092,232,380,741,"Observação do Cliente",,,.F.,,,,,,.T.,,,.T. )
   o7Get1 := TGet():New( 004,008,{|u| If(PCount()>0,cDdsObs:=u,cDdsObs)},o7oDlg1,236,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.T.,.F.,,.T.,.F.,"","cDdsObs",,)
   oo7MGet1 := TMultiGet():New( 020,008,{|u| If(PCount()>0,edtobs:=u,edtobs)},oDlg1,236,096,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
   o7oBtn1  := TButton():New( 120,076,"Grava"  ,o7oDlg1,{||grvobs()},037,012,,,,.T.,,"",,,,.F. )
   o7oBtn2  := TButton():New( 120,128,"Cancela",o7oDlg1,{||o7oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   o7oDlg1:Activate(,,,.T.)
Return
//********************************
static function grvobs // grava observacao
   local z03recno
   local antes
   dbselectarea("Z03")
   antes:=dtos(z03->z03_data)+"/"+z03->z03_hora+"/"+z03->z03_nomusu
   if NovaObs
      reclock("Z03",.t.)
      z03->z03_filial:=filZ03
      z03->z03_tabela:="SA1"
      z03->z03_recno :=recnosa1
   else
      reclock("Z03",.f.)
   endif
   z03->z03_data  :=dDatabase
   z03->z03_hora  :=time()
   z03->z03_codusu:=RETCODUSR()
   z03->z03_nomusu:=USRRETNAME(RETCODUSR())
   z03->z03_memo  :=edtobs
   msunlock()
   z03recno:=recno()
   u_logcc("Z03_MEMO", RETCODUSR(), z03recno, "Z03", "SA1"+recnosa1+"/"+dtos(z03->z03_data)+"/"+z03->z03_hora+"/"+z03->z03_nomusu, "SA1"+recnosa1+"/"+antes)
   crgobs()
   o7oDlg1:End()
return
//********************************
static function grvpot  // grava potenciais do cliente
   if n7partic+n7SUS+n7Conv<>100
      msgalert("Soma do % de leitos deve ser 100%","Erro")
      return .f.
   endif
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(filSA1+c7CodCli+c7Loja)
   if found()
      reclock("SA1",.f.)
      sa1->a1_mltotal:=n7Total
      sa1->a1_mlpart :=n7Partic
      sa1->a1_mlsus  :=n7SUS
      sa1->a1_mlconv :=n7Conv
      sa1->a1_mpcmat :=n7Mater
      sa1->a1_mpcmed :=n7Medic
      sa1->a1_mpcnut :=n7Nutric
      sa1->a1_mpconc :=n7Onco
      msunlock()
      msgalert("Dados Atualizados !","Aviso")
   else
      msgalert(filSA1+c7CodCli+c7Loja,"Falha na Atualização")
   endif
return .t.
//********************************
static function t7exc  // exclui observacao
   LOCAL edtobs, vdata, vhora
   if MsgNoYes( "Excluir a Observação Destacada ?","Confirma Exclusão")
      edtobs:=oBrwObs:aCols[oBrwObs:oBrowse:nAt][4]
      vData :=substr(edtobs,1,8)
      vhora :=substr(edtobs,9,5)
      dbselectarea("Z03")
      dbsetorder(1)  // filial+tabela+recno+data+hora
      dbseek(filZ03+"SA1"+recnosa1+vdata+vhora)
      reclock("Z03",.f.)
      dbdelete()
      msunlock()
      msgalert("Observação Excluida !","Aviso")
   endif
   crgobs()
return
//********************************
static function grvesp  // grava especialidades
   local vespcc:=""
   dbselectarea("XESP")
   dbgotop()
   do while !eof()
      if !empty(XESP->MK)
         vespcc:=vespcc+alltrim(XESP->CHAVE)+";"
      endif
      dbskip()
   enddo
   if len(vespcc)>len(sa1->a1_espcc)
      msgalert("Desmarque algumas Especialidades ou Aumente o campo A1_ESPCC","Atenção")
      return
   endif
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(filSA1+c7CodCli+c7Loja)
   reclock("SA1",.f.)
   sa1->a1_espcc:=vespcc
   msunlock()
   msgalert("Dados Atualizados !","Aviso")
   dbselectarea("XESP")
   dbgotop()
return .t.
//********************************
static function viewcnt   // mostra dados do contato
   Altera:=.f.
   c7Nome  :=oBrwCnt:aCols[oBrwCnt:oBrowse:nAt][1]
   c7Cargo :=oBrwCnt:aCols[oBrwCnt:oBrowse:nAt][2]
   c7Fone  :=oBrwCnt:aCols[oBrwCnt:oBrowse:nAt][3]
   c7Email :=oBrwCnt:aCols[oBrwCnt:oBrowse:nAt][4]
   d7DtNas :=oBrwCnt:aCols[oBrwCnt:oBrowse:nAt][5]
   c7CodCon:=oBrwCnt:aCols[oBrwCnt:oBrowse:nAt][6]
   SetPrvt("o7cDlg1","o7cSay1","o7cSay2","o7cSay3","o7cSay4","o7cSay5","o7cGet1","o7cGet2","o7cGet3","o7cGet4","o7cGet5","o7cBtn1")
   o7cDlg1  := MSDialog():New( 092,232,281,785,"Dados do Contato",,,.F.,,,,,,.T.,,,.T. )
   o7cSay6  := TSay():New( 008,008,{||"Codigo"}  ,o7cDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7cSay1  := TSay():New( 024,008,{||"Nome"}    ,o7cDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7cSay2  := TSay():New( 024,152,{||"Cargo"}   ,o7cDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7cSay3  := TSay():New( 036,008,{||"Email"}   ,o7cDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7cSay4  := TSay():New( 048,008,{||"Telefone"},o7cDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   o7cSay5  := TSay():New( 048,152,{||"Dt.Nascimento"},o7cDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   o7cGet6  := TGet():New( 008,060,{|u| If(PCount()>0,c7CodCon:=u,c7CodCon)},o7cDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","c7CodCon",,)
   o7cGet1  := TGet():New( 024,060,{|u| If(PCount()>0,c7Nome:=u,c7Nome)}    ,o7cDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c7Nome",,)
   o7cGet2  := TGet():New( 024,204,{|u| If(PCount()>0,c7Cargo:=u,c7Cargo)}  ,o7cDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c7Cargo",,)
   o7cGet3  := TGet():New( 036,060,{|u| If(PCount()>0,c7Email:=u,c7Email)}  ,o7cDlg1,204,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c7Mail",,)
   o7cGet4  := TGet():New( 048,060,{|u| If(PCount()>0,c7Fone:=u,c7Fone)}    ,o7cDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c7fone",,)
   o7cGet5  := TGet():New( 048,204,{|u| If(PCount()>0,d7DtNas:=u,d7DtNas)}  ,o7cDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","c7DtNas",,)
   o7cBtn1  := TButton():New( 068,112,"OK",o7cDlg1,{||o7cDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   o7cDlg1:Activate(,,,.T.)
return .t.
//********************************
static function viewdoc  // mostra/altera documentos do cliente.  ROTINA DESATIVADA.
   local t7area:=getarea()
   Private aRotina:={{},{},{},{0,0,0,4}}
   MsDocument('SA1',SA1->(RecNo()),4)
   restarea(t7area)
return .t.
//********************************
static function crgdoc()   //  carrega documentos do cliente
   local ac9key:=filAC9+'SA1'+filAC9+padr(c7CodCli+c7Loja,70)
   local aDados:={}
   dbselectarea("AC9")
   dbsetorder(2)  // filial+entida+filent+codent+codobj
   dbseek(ac9key)
   do while !eof() .and. ac9key==ac9->ac9_filial+ac9->ac9_entida+ac9->ac9_filent+ac9->ac9_codent
      dbselectarea("ACB")
      dbsetorder(1)  // filial+codobj
      dbseek(filACB+ac9->ac9_codobj)
      aadd(aDados, {left(ACB->ACB_DESCRI,30),ACB->ACB_MLDTIN, ACB->ACB_MLDTVL, IF(ACB->ACB_MLFMOK=='1','Sim','Nao'), left(ACB->ACB_OBJETO,50),.f.})
      dbselectarea("AC9")
      dbskip()
   enddo
   oBrwDoc:SetArray(aDados,.T.)
   oBrwDoc:oBrowse:Refresh()
return .t.
//********************************
