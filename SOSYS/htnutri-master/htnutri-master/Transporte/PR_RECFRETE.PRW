//{HT} ================================================================================
//{HT} 000014 = User Function GeraRF(pCodFor, pNumDoc)
//{HT} 000124 = Static Function SaiOk
//{HT} 000143 = Static Function LocTck
//{HT} 000301 = Static Function TckExc(nEle)
//{HT} 000343 = STATIC FUNCTION prxnum(pSerie)
//{HT} 000370 = STATIC FUNCTION GERAF1
//{HT} 000622 = USER FUNCTION IMPRF(cNumDoc, pSerDoc)
//{HT} 001047 = STATIC FUNCTION MARCAZBB
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function GeraRF(pCodFor, pNumDoc)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: RECFRETE.PRW
   //NOMEFU: GERARF
   //INICIO: 14/06/11
   //APL001: Agrupa tickets de balanca e gera recibos de frete.
   //TABELA:
   //CHM001: Menu principal
   //DEP001: LocTck(); SaiOk(); GeraF1()
   //PAR001:
   //ALT001:
   //=====================================================//
   Private nFpton    := 0
   Private nTicket := 0
   Private lViagem   := .F.
   Private nAcmNum := 1
   Private nLastkey := 0
   Private cCodFor
   Private cNumDoc
   Private Primeiro :=""
   Private Ultimo  :=""
   Private cObsRf  :=space(40)
   Private nValOut :=0
   Private nInvert :=9999
   Private sLastDay :=left(dtos(dDatabase),6)+padl(Last_Day(dDatabase),2,'0')
   Private sFirstDay :=left(dtos(dDatabase),6)+'01'
   cCodFor:=if(pCodFor==NIL,"",pCodFor)
   cNumDoc:=pNumDoc
   SetPrvt("oDlg1","oFont1","oSay1","oSay2","oSay3","oSay4","oSay5")
   SetPrvt("oGet1","oGet2","oGet3","oGet4")
   SetPrvt("oBtn1","oBtn2","oBtn3")
   SetPrvt("oGrp1","oGrp2","oGrp3")
   SetPrvt("oBrw1","oBrw2")
   SetPrvt("oCBox1")
   aStru := {}
   AADD(aStru,{ "TICKET", "N",  6, 0})    //TICKET
   AADD(aStru,{ "PLACAV", "C",  7, 0})    //PLACA
   AADD(aStru,{ "CDTRAN", "C",  6, 0})    //COD TRANSP
   AADD(aStru,{ "DSTRAN", "C", 20, 0})    //NOME TRANSP
   AADD(aStru,{ "PESOLQ", "N",  5, 0})    //PESO TICKET
   AADD(aStru,{ "FRPTON", "N", 10, 2})  //FRETE PTON
   AADD(aStru,{ "MOTORI", "C", 30, 0})  //MOTORISTA
   AADD(aStru,{ "EHVIAG", "C",  1, 0})    //EH VIAGEM
   AADD(aStru,{ "TPMOVI", "C",  1, 0})    //S=SAIDA        E=ENTRADA
   AADD(aStru,{ "ACMNUM", "C",  4, 0})    //NUMERO DO REGISTRO ACUMULADOR
   AADD(aStru,{ "OBSRF" , "C", 40, 0})    //OBSERVACAO NO RECIBO DE FRETE
   AADD(aStru,{ "INVERT" ,"N",  4, 0})    //INVERSOR DE INDICE PARA O BROWSE
   AADD(aStru,{ "VALOUT" ,"N", 10, 2})    //OUTROS VALORES (EX: DIARIA)
   cArqTrab := CriaTrab(aStru, .T.)
   dbUseArea(.t., "DBFCDX", cArqTrab, "TCK1", .F., .F.)
   IndRegua("TCK1", "TCK13", "TCK1->INVERT")
   IndRegua("TCK1", "TCK12", "TCK1->ACMNUM")
   IndRegua("TCK1", "TCK11", "TCK1->TICKET")
   DBSETINDEX("TCK11"+OrdBagExt())
   DBSETINDEX("TCK12"+OrdBagExt())
   DBSETINDEX("TCK13"+OrdBagExt())
   dbsetorder(3)
   aStru := {}
   AADD(aStru,{ "CHEIO" , "C",  1, 0})    //INDICA SE O ACUMULADOR ESTA CHEIO
   AADD(aStru,{ "CDTRAN", "C",  6, 0})    //TRANSPORTADOR
   AADD(aStru,{ "DSTRAN", "C", 20, 0})    //TRANSPORTADOR
   AADD(aStru,{ "PLACAV", "C",  7, 0})    //PLACA
   AADD(aStru,{ "MOTORI", "C", 30, 0})  //MOTORISTA
   AADD(aStru,{ "VACM" , "N", 10, 2})    //VALOR ACUM
   AADD(aStru,{ "FRPTON", "N", 10, 2})    //VALOR DO FRETE
   AADD(aStru,{ "VSRV" , "N",  8, 0})    //QUANTIDADE DE SERVICO (PESO OU No VIAGENS)
   AADD(aStru,{ "EHVIAG", "C",  1, 0})    //S=VSR=VIAGEM   N=VSRV=KG
   AADD(aStru,{ "TPMOVI", "C",  1, 0})    //S=SAIDA        E=ENTRADA
   AADD(aStru,{ "ACMNUM", "C",  4, 0})    //NUMERO DO REGISTRO ACUMULADOR
   AADD(aStru,{ "CODNAT", "C", 10, 0})    //NATUREZA DE CALCULO
   AADD(aStru,{ "CODPAG", "C",  3, 0})    //CODIGO DE PAGAMENTO
   AADD(aStru,{ "CONTAD", "N",  2, 0})    //contador de tickets (máximo 40)
   AADD(aStru,{ "VALOUT" ,"N", 10, 2})    //OUTROS VALORES (EX: DIARIA)
   cArqTrab := CriaTrab(aStru, .T.)
   USE &cArqTrab ALIAS ACM1 NEW EXCLUSIVE
   Index on ACM1->CHEIO+ACM1->CDTRAN+ACM1->PLACAV+ACM1->TPMOVI+ACM1->EHVIAG+STR(ACM1->FRPTON,6,2) To &cArqTrab
   DBSETINDEX(CARQTRAB)
   oFont1     := TFont():New( "Courier New",0,-19,,.F.,0,,400,.F.,.F.,,,,,, )
   oDlg1      := MSDialog():New( 082,032,653,1004,"Composição de recibos de frete.",,,.F.,,,,,,.T.,,,.T. )
   oGrp3      := TGroup():New( 004,350,026,480,"Dicas",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrp1      := TGroup():New( 040,008,280,196,"Tickets Incluidos",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oGrp2      := TGroup():New( 040,200,280,480,"Totais Acumulados",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1      := TSay():New( 004,004,{||"R$/Ton:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 004,212,{||"Ticket :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 012,356,{||"Para remover um ticket repita o numero."},oGrp3,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,120,008)
   oSay4      := TSay():New( 016,004,{||"Total Diárias:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oSay5      := TSay():New( 028,004,{||"Observação...:"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oGet1      := TGet():New( 004,046,{|u| If(PCount()>0,nFpton:=u,nFpton)}  ,oDlg1,060,008,'@E 999,999.99',{||SaiOk()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nFpton",,)
   oGet2      := TGet():New( 016,210,{|u| If(PCount()>0,nTicket:=u,nTicket)} ,oDlg1,056,018,'9999999'   ,{||LocTck()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nTicket",,)
   oGet3      := TGet():New( 016,046,{|u| If(PCount()>0,nValOut:=u,nValout)} ,oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nValout",,)
   oGet4      := TGet():New( 028,046,{|u| If(PCount()>0,cObsRf:=u,cObsRf)} ,oGrp1,155,008,,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cObsRf",,)
   oBtn1      := TButton():New( 004,290,IF(empty(cCodFor),"Gera Recibos","Confirma"),oDlg1,{||GeraF1()},044,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 028,290,"Sai",oDlg1,{||oDlg1:End()},044,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 028,350,IF(empty(cCodFor),"Marca Tickets","Confirma"),oDlg1,{||MarcaZBB()},044,012,,,,.T.,,"",,,,.F. )
   oBrw1      := MsSelect():New( "TCK1","","",{{"TICKET","","TICKET",""},{"PLACAV","","PLACA",""},{"DSTRAN","","TRANSP",""},;
   {"PESOLQ","","PESO","99999"},{"FRPTON","","FRETE","@E 99,999.99"},{"VALOUT","","FRETE","@E 99,999.99"},{"OBSRF","","OBSERVACAO",""}},.F.,,;
   {052,012,260,190},,, oDlg1 )
   oBrw2      := MsSelect():New( "ACM1","","",{{"CONTAD","","Nº","99"},{"DSTRAN","","NOME",""},{"PLACAV","","PLACA",""},{"VACM","","VTOTAL","@E 999,999.99"},{"FRPTON","","FRETE","@E 99,999.99"},{"VSRV","","QUANTI","99999999"},;
   {"EHVIAG","","VIAGEM",""},{"CODNAT","","NATUREZA",""},{"CODPAG","","COD.PAG",""}},.F.,,;
   {052,204,275,475},,, oDlg1 )
   oCBox1     := TCheckBox():New( 004,136,"Por Viagem",{|u| If(PCount()>0,lViagem:=u,lViagem)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oDlg1:Activate(,,,.T.)
   dbselectarea("TCK1")
   dbclosearea()
   dbselectarea("ACM1")
   dbclosearea()
Return .t.
Static Function SaiOk
   //=====================================================//
   //MODULO: COM
   //NOMEAR: RECFRETE.PRW
   //NOMEFU: SAIOK
   //INICIO: 17/06/11
   //APL001: Confirma saida da GERARF
   //TABELA:
   //CHM001: GERARF()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   if NLASTKEY==27
      if !MsgYesNo("Deseja Sair Sem Gravar ?","Fechar Gerador de RF")
         return .F.
      endif
   endif
return .T.
Static Function LocTck
   //=====================================================//
   //MODULO: COM
   //NOMEAR: RECFRETE.PRW
   //NOMEFU: LOCTCK
   //INICIO: 14/06/11
   //APL001: Localiza o ticket em ZBB e captura dados. Se Ticket já capturado, exclui da lista.
   //TABELA:
   //CHM001: GeraRf() via valid
   //DEP001: TckExc()
   //PAR001:
   //ALT001:
   //=====================================================//
   if nTicket<=0
      return .T.
   endif
   DBSELECTAREA("TCK1")
   dbsetorder(1)
   DBSEEK(nTicket)
   if found()
      TckExc()  // exclui ticket
      DBSELECTAREA("TCK1")
      dbsetorder(3)
      oBrw2:oBrowse:Refresh()
      oBrw1:oBrowse:GoTop()                                                                                                  
      oBrw1:oBrowse:Refresh()
      nTicket:=0
      oGet2:SetFocus()
      return .t.
   endif
   dbsetorder(0)
   // validacoes
   dbselectarea("ZBB")
   DBOrderNickname("ZBB01")
   xxx:=xFilial("ZBB")+str(nTicket,6,0)
   dbseek(xFilial("ZBB")+str(nTicket,6,0))
   cMensagem:=""
   if !found()
      cMensagem+=" Ticket não encontrado !"
   endif
   if !empty(zbb->zbb_rf) .and. empty(cMensagem)
      cMensagem+=" Ticket já foi pago no RF "+zbb->zbb_rf
   endif
   if zbb->zbb_cancel>0 .and. empty(cMensagem)
      cMensagem+=" Ticket foi EXCLUIDO !"
   endif
   if empty(zbb->zbb_DATASA) .and. empty(cMensagem)
      cMensagem+=" Ticket ainda não foi concluído !"
   endif
   if !empty(cCodFor) .and. cCodFor<>zbb->zbb_cdtran .and. empty(cMensagem)
      cMensagem+=" Ticket pertence ao outro transportador !"
   endif
   if cFilAnt<>zbb->zbb_filial .and. empty(cMensagem)        // 22/01/14
      cMensagem+=" Ticket pertence ao outra empresa !"
   endif
   DBSELECTAREA("SA2")
   DBSETORDER(1)
   DBSEEK(XFILIAL("SA2")+ZBB->ZBB_CDTRAN)
   vdstran:=SA2->A2_NREDUZ
   vcodnat:=sa2->a2_NATUREZ
   vcodpag:=sa2->a2_COND
   if empty(vdstran) .and. empty(cMensagem)
      cMensagem+=" Proprietário sem codigo no ticket !"
   endif
   if ALLTRIM(vcodnat)<>"20701" .and. ALLTRIM(vcodnat)<>"20702" .and. ALLTRIM(vcodnat)<>"20510"
      cMensagem+=" Natureza inválida no fornecedor para esta operação!"
   endif
   if sa2->a2_msblql=='1'
      cMensagem+=" Fornecedor BLOQUEADO !"
   endif
   if !empty(cMensagem)
      alert(cMensagem)
      dbselectarea("TCK1")
      dbsetorder(3)
      oBrw1:oBrowse:GoTop()
      oBrw1:oBrowse:Refresh()
      oGet2:SetFocus()
      return .f.
   endif
   // VERIFICA SE TEM FATURAS NO MES PARA EVITAR ERRO DE CALCULO DE IR
   // CHAMADO TEUWIJ - 21/05/2012 - MACHADO
   //CQUERY:="SELECT SUM(E2_VALOR) AS VALOR FROM SE2010 WHERE D_E_L_E_T_=' ' AND E2_FILIAL='"+XFILIAL("SE2")+"'"
   //CQUERY+=" AND E2_EMISSAO>='"+sFirstDay+"'"
   //cquery+=" AND E2_EMISSAO<='"+sLastDay+"'"
   //cquery+=" AND E2_FORNECE='"+ZBB->ZBB_CDTRAN+"'"
   //cquery+=" AND E2_PREFIXO='FAT' AND E2_PARCELA='0A'"
   //cQuery:= ChangeQuery( cQuery )
   //dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'PHM', .t., .t. )
   //dbgotop()
   //valfat:=phm->valor
   //DBSELECTAREA("PHM")
   //dbclosearea()
   //if valfat>0
   // alert("Fornecedor tem faturas "+ZBB->ZBB_CDTRAN)
   // alert("Fornecedor tem faturas "+ZBB->ZBB_CDTRAN)
   //endif
   //
   DBSELECTAREA("TCK1")
   RECLOCK("TCK1",.T.)
   TCK1->TICKET:=NTICKET
   TCK1->PLACAV:=ZBB->ZBB_PLACAV
   TCK1->CDTRAN:=ZBB->ZBB_CDTRAN
   TCK1->DSTRAN:=vdstran
   TCK1->PESOLQ:=IF(lViagem,1,ZBB->ZBB_PESOLQ)
   TCK1->FRPTON:=NFPTON
   TCK1->EHVIAG:=IF(lViagem,"S",if(empty(cCodFor),"N","C"))
   TCK1->TPMOVI:=if(zbb->zbb_pesosa>zbb->zbb_pesoen,"S","E")
   TCK1->MOTORI:=ZBB->ZBB_MOTORI
   tck1->obsrf :=cobsrf
   tck1->invert:=ninvert
   TCK1->VALOUT:=NVALOUT
   MSUNLOCK()
   ninvert:=ninvert-1
   vChave:=" "+TCK1->CDTRAN+TCK1->PLACAV+TCK1->TPMOVI+TCK1->EHVIAG+str(TCK1->FRPTON,6,2)
   dbselectarea("ACM1")
   dbseek(vChave)
   if !found()
      reclock("ACM1",.t.)
      ACM1->CDTRAN:=TCK1->CDTRAN
      ACM1->DSTRAN:=tck1->DStran
      ACM1->placaV:=tck1->placaV
      ACM1->MOTORI:=TCK1->MOTORI
      ACM1->FRPTON:=tck1->FRPTON
      ACM1->EHVIAG:=TCK1->EHVIAG
      ACM1->TPMOVI:=TCK1->TPMOVI
      ACM1->ACMNUM:=PADL(NACMNUM,4,'0')
      ACM1->CODPAG:=vcodpag
      ACM1->CODNAT:=vcodnat
      msunlock()
      NACMNUM+=1
   endif
   reclock("ACM1",.f.)
   if ACM1->EHVIAG=="S"
      ACM1->VSRV:=ACM1->VSRV+1
      ACM1->VACM:=ACM1->VSRV*ACM1->FRPTON
   else
      ACM1->VSRV:=ACM1->VSRV+TCK1->PESOLQ
      ACM1->VACM:=(ACM1->VSRV/1000)*ACM1->FRPTON
   endif
   acm1->valout:=ACM1->VALOUT+TCK1->VALOUT
   ACM1->CONTAD:=ACM1->CONTAD+1
   msunlock()
   DBSELECTAREA("TCK1")
   RECLOCK("TCK1",.F.)
   TCK1->ACMNUM:=ACM1->ACMNUM
   MSUNLOCK()
   dbselectarea("TCK1")
   dbsetorder(3)
   oBrw1:oBrowse:GoTop()
   oBrw1:oBrowse:Refresh()
   dbselectarea("ACM1")
   dbgotop()
   oBrw2:oBrowse:Refresh()
   nTicket :=0
   nValOut :=0
   cObsRf :=space(40)
   oGet2:SetFocus()
Return
Static Function TckExc(nEle)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: RECFRETE.PRW
   //NOMEFU: TCKEXC
   //INICIO: 14/06/11
   //APL001: Exclui ticket da lista e ajusta valores acumulados.
   //TABELA:
   //CHM001: LocTck()
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   dbselectarea("ACM1")
   vChave:=" "+TCK1->CDTRAN+TCK1->PLACAV+TCK1->TPMOVI+TCK1->EHVIAG+str(TCK1->FRPTON,6,2)
   dbseek(vChave)
   if !found()
      alert("Erro no totalizador !")
      return
   endif
   reclock("ACM1",.f.)
   if ACM1->EHVIAG=="S"
      ACM1->VSRV:=ACM1->VSRV-1
      ACM1->VACM:=ACM1->VSRV*ACM1->FRPTON
   else
      ACM1->VSRV:=ACM1->VSRV-TCK1->PESOLQ
      ACM1->VACM:=(ACM1->VSRV/1000)*ACM1->FRPTON
   endif
   acm1->valout:=ACM1->VALOUT-TCK1->VALOUT
   ACM1->CONTAD:=ACM1->CONTAD-1
   msunlock()
   dbselectarea("TCK1")
   reclock("TCK1",.f.)
   dbdelete()
   msunlock()
   oBrw2:oBrowse:Refresh()
   dbselectarea("TCK1")
   dbsetorder(3)
   oBrw1:oBrowse:GoTop()
   oBrw1:oBrowse:Refresh()
   alert("Ticket Excluido !")
RETURN
STATIC FUNCTION GERAF1
   //=====================================================//
   //MODULO: COM
   //NOMEAR: RECFRETE.PRW
   //NOMEFU: GERAF1
   //INICIO: 17/06/11
   //APL001: Gera F1 Doc. Entrada para Recibos de Frete.
   //TABELA:
   //CHM001: GERARF via botão
   //DEP001: PRXF1(); HT100COMP()
   //PAR001:
   //ALT001:
   //=====================================================//
   Private aCabec:={}
   Private aItens:={}
   Private aLinha:={}
   Private aAcmNum:={}
   If !MsgYesNo( "Confirma geração dos recibos ?")
      return .t.
   endif
   //==================================================================
   // PREPROCESSA  PARA QUE NAO HAJM RF COM MAIS DE 35 TICKETS
   //==================================================================
   dbselectarea("TCK1")
   if lastrec()>35
      alert("Preprocessamento necessario. (35)")
      // limpa acumuladores
      dbselectarea("ACM1")
      zap
      dbselectarea("TCK1")
      dbsetorder(1)
      dbgotop()
      do while !eof()
         reclock("TCK1",.f.)
         tck1->acmnum:=""
         msunlock()
         dbskip()
      enddo
      dbgotop()
      // reorganiza acumuladores
      NACMNUM:=1
      do while !eof()
         vChave:=" "+TCK1->CDTRAN+TCK1->PLACAV+TCK1->TPMOVI+TCK1->EHVIAG+str(TCK1->FRPTON,6,2)
         dbselectarea("ACM1")
         dbseek(vChave)
         IF !FOUND()
            reclock("ACM1",.t.)
            ACM1->ACMNUM:=PADL(NACMNUM,4,'0')
            ACM1->CDTRAN:=TCK1->CDTRAN
            ACM1->DSTRAN:=tck1->DStran
            ACM1->placaV:=tck1->placaV
            ACM1->MOTORI:=TCK1->MOTORI
            ACM1->FRPTON:=tck1->FRPTON
            ACM1->EHVIAG:=TCK1->EHVIAG
            ACM1->TPMOVI:=TCK1->TPMOVI
            msunlock()
            NACMNUM+=1
         endif
         reclock("ACM1",.f.)
         if ACM1->EHVIAG=="S"
            ACM1->VSRV:=ACM1->VSRV+1
            ACM1->VACM:=ACM1->VSRV*ACM1->FRPTON
         else
            ACM1->VSRV:=ACM1->VSRV+TCK1->PESOLQ
            ACM1->VACM:=(ACM1->VSRV/1000)*ACM1->FRPTON
         endif
         acm1->valout:=ACM1->VALOUT+TCK1->VALOUT
         ACM1->CONTAD:=ACM1->CONTAD+1
         msunlock()
         IF ACM1->CONTAD==35
            reclock("ACM1",.f.)
            ACM1->CHEIO:="*"
            msunlock()
         ENDIF
         DBSELECTAREA("TCK1")
         RECLOCK("TCK1",.F.)
         TCK1->ACMNUM:=ACM1->ACMNUM
         MSUNLOCK()
         dbskip()
      enddo
      alert("Tickets Pre Processados !")
      dbselectarea("TCK1")
      dbsetorder(3)
      oBrw1:oBrowse:GoTop()
      oBrw1:oBrowse:Refresh()
      dbselectarea("ACM1")
      oBrw2:oBrowse:Refresh()
   ENDIF
   //==================================================================
   //==================================================================
   dbselectarea("ACM1")
   DBGOTOP()
   if empty(cCodFor)
      DO WHILE !EOF()
         IF ACM1->VACM==0
            DBSKIP()
            LOOP
         ENDIF
         dbselectarea("SA2")
         dbsetorder(1)
         dbseek(xFilial("SA2")+acm1->cdtran)
         aCabec:={}
         aItens:={}
         aadd(acabec,{"F1_DOC"  ,"",Nil})  // no P12 passa-se branco, no P11 passa-se o proximo livre.
         aadd(acabec,{"F1_FORMUL" ,"S"   ,Nil})
         aadd(acabec,{"F1_SERIE"  ,"RF "   ,Nil})
         aadd(acabec,{"F1_FORNECE",SA2->A2_COD ,Nil})
         aadd(acabec,{"F1_LOJA"   ,SA2->A2_LOJA ,Nil})
         aadd(acabec,{"F1_COND"   ,"035"   ,Nil})
         aadd(acabec,{"F1_EMISSAO",DDATABASE  ,Nil})
         aadd(acabec,{"F1_EST"    ,SA2->A2_EST ,Nil})
         aadd(acabec,{"F1_VALMERC",ACM1->VACM  ,NIL})
         aadd(acabec,{"F1_VALBRUT",ACM1->VACM  ,NIL})
         aadd(acabec,{"F1_TIPO"   ,"N"    ,Nil})
         aadd(acabec,{"F1_DTDIGIT",dDataBase   ,NIL})
         aadd(acabec,{"F1_FORMUL" ,"S"    ,Nil})
         aadd(acabec,{"F1_ESPECIE","RF "   ,Nil})
         aadd(acabec,{"F1_PREFIXO","RF "   ,Nil})
         aadd(acabec,{"E2_NATUREZ",SA2->A2_NATUREZ,Nil})     
         VMOTORI:=ACM1->MOTORI
         VPLACAV:=ACM1->PLACAV
         //-------------
         dbselectarea("ACM1")
         vChave :=acm1->acmnum+ACM1->CDTRAN+ACM1->PLACAV
         aAcmNum:={}
         VITEM  :=1
         vvalout:=0
         vfilial:=xFilial("SD1")
         DO WHILE !EOF() .AND. vChave==acm1->acmnum+ACM1->CDTRAN+ACM1->PLACAV
            aLinha:={}
            dbselectarea("SB1")
            dbsetorder(1)
            dbseek(xFilial("SB1")+IF(ACM1->TPMOVI=="E","S013001 ","S014001 "))
            aadd(aLinha,{"D1_ITEM" ,PADL(VITEM,4,"0") ,Nil})
            aadd(aLinha,{"D1_COD" ,sb1->b1_cod ,Nil})
            aadd(aLinha,{"D1_QUANT" ,if(ACM1->EHVIAG=="S",ACM1->VSRV,ACM1->VSRV/1000) ,Nil})
            aadd(aLinha,{"D1_VUNIT" ,ACM1->FRPTON ,Nil})
            aadd(aLinha,{"D1_TOTAL" ,ACM1->VACM  ,Nil})
            if vfilial=="41"
               aadd(aLinha,{"D1_TES" ,"127"   ,Nil})
            elseif vfilial="61"
               aadd(aLinha,{"D1_TES" ,"102"   ,Nil})
            else
               aadd(aLinha,{"D1_TES" ,"131"   ,Nil})
            endif
            aadd(aLinha,{"D1_CF"  ,"000"   ,Nil})
            aadd(aLinha,{"D1_UM"  ,sb1->b1_um  ,Nil})
            aadd(aLinha,{"D1_LOCAL" ,"01"    ,Nil})
            aadd(aLinha,{"D1_CC"  ,sb1->b1_cc  ,Nil})
            aadd(aLinha,{"D1_CONTA" ,sb1->b1_conta ,Nil})
            aadd(aLinha,{"D1_EHVIAG",ACM1->EHVIAG ,Nil})
            aadd(aLinha,{"D1_TPCC" ,IF(ACM1->TPMOVI=="E","M","D"),Nil}) // 09/01/14
            aadd(aItens, aLinha)
            aadd(aAcmNum,ACM1->ACMNUM)
            VITEM:=VITEM+1
            vvalout:=vvalout+acm1->valout
            dbselectarea("ACM1")
            dbskip()
         enddo
         if vvalout>0
            aLinha:={}       
            aadd(aLinha,{"D1_ITEM" ,PADL(VITEM,4,"0") ,Nil})
            aadd(aLinha,{"D1_COD" ,"S013003" ,Nil})
            aadd(aLinha,{"D1_QUANT" ,1 ,Nil})
            aadd(aLinha,{"D1_VUNIT" ,VVALOUT ,Nil})
            aadd(aLinha,{"D1_TOTAL" ,VVALOUT  ,Nil})
            if vfilial=="41"
               aadd(aLinha,{"D1_TES" ,"127"   ,Nil})
            elseif vfilial="61"
               aadd(aLinha,{"D1_TES" ,"102"   ,Nil})
            else
               aadd(aLinha,{"D1_TES" ,"131"   ,Nil})
            endif
            aadd(aLinha,{"D1_CF"  ,"000"   ,Nil})
            aadd(aLinha,{"D1_UM"  ,"UN"  ,Nil})
            aadd(aLinha,{"D1_LOCAL" ,"01"    ,Nil})
            aadd(aLinha,{"D1_CC"  ,sb1->b1_cc  ,Nil})
            aadd(aLinha,{"D1_CONTA" ,sb1->b1_conta ,Nil})
            aadd(aLinha,{"D1_EHVIAG","S" ,Nil})
            aadd(aItens, aLinha)
         endif
         Begin Transaction
            lMsErroAuto := .f.
            MSExecAuto({|x,y,z| mata103(x,y,z)}, aCabec, aItens,3)
            If lMsErroAuto
               alert("Erro na Inclusao do RF")
               DisarmTransaction()
               MostraErro()
               break
            EndIf     
            if empty(Primeiro)
               Primeiro:=sf1->f1_doc
            endif
            Ultimo:=sf1->f1_doc
            // atualiza ZBB com numero do RF no ticket.
            for e:=1 to len(aAcmNum)
               DBSELECTAREA("TCK1")
               DBSETORDER(2)
               DBSEEK(aAcmNum[e])
               do while !eof() .and. tck1->acmnum==aacmnum[e]
                  dbselectarea("ZBB")
                  dbseek(xFilial("ZBB")+str(TCK1->TICKET,6,0))
                  RECLOCK("ZBB",.F.)
                  ZBB->ZBB_RF    :=sf1->f1_doc
                  ZBB->ZBB_FRPTON:=TCK1->FRPTON
                  ZBB->ZBB_EHVIAG:=TCK1->EHVIAG
                  ZBB->ZBB_OBSRF :=TCK1->OBSRF
                  MSUNLOCK()
                  DBSELECTAREA("TCK1")
                  dbskip()
               enddo
            NEXT
         End Transaction
         If lMsErroAuto
            alert("Devido ao Erro o processo será interrompido !")
            exit
         endif
         DBSELECTAREA("SF1")
         dbsetorder(1)
         DBSEEK(XFILIAL("SF1")+sf1->f1_doc+"RF ")
         IF FOUND()
            RECLOCK("SF1",.F.)
            SF1->F1_MOTORIS:=VMOTORI
            SF1->F1_PLACA  :=VPLACAV
            MSUNLOCK()
         ELSE
            alert("Nao achei: "+XFILIAL("SF1")+sf1->f1_doc+"RF ")
         ENDIF
         oSay3:SetText("Gerado : "+sf1->f1_doc)
         dbselectarea("ACM1")
      ENDDO
      alert("Foram Gerados Recibos de : "+Primeiro+" Até : "+Ultimo)
   else
      DBSELECTAREA("TCK1")
      DBSETORDER(2)
      dbgotop()
      do while !eof()
         dbselectarea("ZBB")
         dbseek(xFilial("ZBB")+str(TCK1->TICKET,6,0))
         RECLOCK("ZBB",.F.)
         ZBB->ZBB_RF  :=cNumDoc
         ZBB->ZBB_FRPTON:=TCK1->FRPTON
         ZBB->ZBB_EHVIAG:=TCK1->EHVIAG
         MSUNLOCK()
         DBSELECTAREA("TCK1")
         dbskip()
      enddo
   endif
   oDlg1:End()
return
USER FUNCTION IMPRF(cNumDoc, pSerDoc)
   //=====================================================//
   //MODULO: COM
   //NOMEAR: RECFRETE.PRW
   //NOMEFU: IMPRF
   //INICIO: 21/06/11
   //APL001: Imprime recibo de frete baseado em SF1, SD1, SE2, SE5 e ZBB
   //TABELA: SF1, SD1, SE2, SE5 e ZBB
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cDesc1   := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2     := "de acordo com os parametros informados pelo usuario."
   Local cDesc3     := "Recibo de Frete"
   Local cPict      := ""
   Local titulo     := "Recibo de Frete"
   Local nLin       := 80
   Local Cabec1     := ""
   Local Cabec2        := ""
   Local imprime       := .T.
   Local aOrd     := {}
   Private lEnd         := .F.
   Private lAbortPrint := .F.
   Private CbTxt        := ""
   Private limite       := 132
   Private tamanho      := "M"
   Private nomeprog     := "IMPRF"
   Private nTipo        := 15
   Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt       := Space(10)
   Private cbcont      := 00
   Private CONTFL      := 01
   Private m_pag       := 01
   Private wnrel       := "IMPRF"
   Private cString   := "SF1"
   Private cPerg   := "RFLASER   "
   Private _oFont10    := Nil
   Private _oFont10n   := Nil
   Private _oFont12    := Nil
   Private _oFont12n   := Nil
   Private _oBrush     := Nil
   Private _oPrint
   Private aPerg    :={}
   _oFont10  := TFont():New("Courier New", 09, 10,.T.,.F., 5,.T., 5, .T., .F.)
   _oFont10n := TFont():New("Courier New", 09, 10,.T.,.T., 5,.T., 5, .T., .F.)
   _oFont12  := TFont():New("Courier New", 09, 12,.T.,.F., 5,.T., 5, .T., .F.)
   _oFont12n := TFont():New("Courier New", 09, 12,.T.,.T., 5,.T., 5, .T., .F.)
   _oBrush   := TBrush():New("",4)
   DbSelectArea("SX1")
   DbSetOrder(1)
   If !DbSeek(cPerg)
      aAdd( aPerg , { "01"  ,"Do RF........?" ,"mv_ch1", "c"   ,9  ,0   ,"MV_PAR01" ,"G" })
      aAdd( aPerg , { "02"  ,"Ate o RF.....?" ,"mv_ch2", "c"   ,9  ,0   ,"MV_PAR02" ,"G" })
      aAdd( aPerg , { "03"  ,"Serie........?" ,"mv_ch3", "c"   ,3  ,0   ,"MV_PAR03" ,"G" })
      For nn := 1 to Len( aPerg )
         RecLock("SX1",.t.)
         Replace  X1_GRUPO   With cPerg   , X1_ORDEM   With aPerg[nn,01],;
         X1_PERGUNT With aPerg[nn,02] , X1_VARIAVL With aPerg[nn,03],;
         X1_TIPO    With aPerg[nn,04] , X1_TAMANHO With aPerg[nn,05],;
         X1_DECIMAL With aPerg[nn,06] , X1_VAR01   With aPerg[nn,07],;
         X1_GSC     With aPerg[nn,08]
         MsUnlock()
      Next
   endif
   if cNumDoc==NIL
      pergunte(cPerg,.t.,"Impressão de Recibo de Frete")
      cNumDoc:=mv_par01
      pAteDoc:=mv_par02
      pSerDoc:=mv_par03
   else
      cNumDoc:=cNumDoc
      pAteDoc:=cNumDoc
   endif
   _oPrint := TMSPrinter():New( "Impressão Gráfica de Frete PM" )
   _oPrint:Setup()
   _oPrint:SetPortrait()
   NINICIO:=VAL(CNUMDOC)
   FOR NRF:=NINICIO TO VAL(PATEDOC)
      CNUMDOC:=PADL(NRF,9,"0")
      dbselectarea("SF1")
      dbsetorder(1)
      dbseek(xFilial("SF1")+cNumDoc+pSerDoc)
      if !found()
         loop
      endif
      cPlaca  :=sf1->f1_placa
      cMotorista :=sf1->f1_motoris
      dbselectarea("SD1")
      dbsetorder(1)
      dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
      dbselectarea("SA2")
      dbsetorder(1)
      dbseek(xFilial("SA2")+sf1->f1_fornece)
      dbselectarea("SE2")
      dbsetorder(1)
      dbseek(xFilial("SE2")+sf1->f1_SERIE+SF1->F1_DOC+"  NF "+SF1->F1_FORNECE)
      //verifica de tem SF8, se tiver, usa para o recibo
      dbselectarea("SF8")
      dbsetorder(3)
      dbseek(xFilial("SF8")+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
      if found()
         cOrigem:="SF8"
         //coleta dados da nota transportada
         cQuery:="SELECT * FROM SF1010 F1, SF8010 F8 "
         cQuery+=" WHERE F1.D_E_L_E_T_=' ' AND F8.D_E_L_E_T_=' '"
         cQuery+=" AND F1_DOC=F8_NFORIG AND F1_SERIE=F8_SERORIG AND F1_FORNECE=F8_FORNECE"
         cQuery+=" AND F8_NFDIFRE='"+SF1->F1_DOC+"'"
         cQuery+=" AND F8_SEDIFRE='"+SF1->F1_SERIE+"'"
         cQuery+=" AND F8_TRANSP='"+SF1->F1_FORNECE+"'"
         cQuery+=" AND F8_FILIAL='"+SF1->F1_FILIAL+"'"
         cQuery:= ChangeQuery( cQuery )
         dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TWENT', .t., .t. )
         dbgotop()
         // usa dados da nota transportada
         cPlaca    :=sf1->f1_placa
         cMotorista:=sf1->f1_motoris
      else
         cOrigem:="ZBB"
         //coleta movimentos de entrada
         cQuery:="SELECT * FROM ZBB010 WHERE D_E_L_E_T_=' '
         cQuery+=" AND ZBB_RF='"+cNumDoc+"' AND ((ZBB_PESOEN>ZBB_PESOSA) AND ZBB_PESOSA>0)"
         cQuery+=" AND ZBB_FILIAL='"+SF1->F1_FILIAL+"'"
         cQuery+=" ORDER BY ZBB_CDTRAN,ZBB_PLACAV,ZBB_EHVIAG,ZBB_FRPTON"
         cQuery:= ChangeQuery( cQuery )
         dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TWENT', .t., .t. )
         //coleta movimentos de saida
         cQuery:="SELECT * FROM ZBB010 WHERE D_E_L_E_T_=' '
         cQuery+=" AND ZBB_RF='"+cNumDoc+"' AND ((ZBB_PESOEN<ZBB_PESOSA) AND ZBB_PESOSA>0)"
         cQuery+=" AND ZBB_FILIAL='"+SF1->F1_FILIAL+"'"
         cQuery+=" ORDER BY ZBB_CDTRAN,ZBB_PLACAV,ZBB_EHVIAG,ZBB_FRPTON"
         cQuery:= ChangeQuery( cQuery )
         dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TWSAI', .t., .t. )
      endif
      n100:=50
      maxpage:=2
      FOR NRF1:=1 TO maxpage
         // força posicionamento correto do ponteiro. (o "posisione" pode ter bagunçado)
         dbselectarea("SF1")
         dbsetorder(1)
         dbseek(xFilial("SF1")+cNumDoc+pSerDoc)
         dbselectarea("SD1")
         dbsetorder(1)
         dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
         dbselectarea("SA2")
         dbsetorder(1)
         dbseek(xFilial("SA2")+sf1->f1_fornece)
         cFavorecido:=sa2->a2_nome
         dbselectarea("SE2")
         dbsetorder(1)
         dbseek(xFilial("SE2")+sf1->f1_SERIE+SF1->F1_DOC+"  NF "+SF1->F1_FORNECE)
         if n100==0
            _oPrint:StartPage()
         endif
         _oPRINT:LINE( n100,0010, n100,2310)
         _oPRINT:LINE( n100+10,0010, n100+10,2310)
         _oPRINT:SAY( n100+60,0010, ALLTRIM(SM0->M0_NOMECOM )               ,_oFONT10n)
         _oPRINT:SAY( n100+60,1550, "RECIBO DE TRANSPORTE"                  ,_oFONT12n)
         _oPRINT:SAY( n100+110,0010, AllTrim(SM0->M0_ENDCOB) + " - " + AllTrim(SM0->M0_CIDCOB)+ " - " + AllTrim(SM0->M0_ESTCOB) ,_oFONT10n)
         _oPRINT:SAY( n100+160,0010, "FONE/FAX: " + AllTrim(SM0->M0_TEL) + " - CEP: " + AllTrim(SM0->M0_CEPCOB),_oFONT10)
         _oPRINT:SAY( n100+160,1600, "NR.: " + sf1->f1_doc+"/"+sf1->f1_serie+" v."+str(nrf1,1,0)  ,_oFONT12n)
         _oPRINT:SAY( n100+210,0010, "CNPJ: " + AllTrim(SM0->M0_CGC)+ " - IE.: " + AllTrim(SM0->M0_INSC)+" - E-MAIL: ht@htnutri.com.br",_oFONT10)
         _oPRINT:LINE( n100+260,0010, n100+260,2310)
         _oPRINT:LINE( n100+270,0010, n100+270,2310)
         _oPRINT:LINE( n100+10,1500, n100+260,1500)
         _oPRINT:LINE( n100+10,1510, n100+260,1510)
         _oPRINT:SAY( n100+320,0010, "MOTORISTA ..: " ,_oFONT10)
         _oPRINT:SAY( n100+320,0300, cMotorista   ,_oFONT10)
         _oPRINT:SAY( n100+320,1200, "PROPRIETARIO: " ,_oFONT10)
         _oPRINT:SAY( n100+320,1500, SA2->A2_Nome     ,_oFONT10)
         _oPRINT:SAY( n100+370,0010, "ENDEREÇO ...: "  ,_oFONT10)
         _oPRINT:SAY( n100+370,0300, SA2->A2_END      ,_oFONT10)
         _oPRINT:SAY( n100+370,1200, "CIDADE .....: "  ,_oFONT10)
         _oPRINT:SAY( n100+370,1500, SA2->A2_MUN      ,_oFONT10)
         _oPRINT:SAY( n100+420,0010, "PLACAS .....: "  ,_oFONT10)
         _oPRINT:SAY( n100+420,0300, cPlaca    ,_oFONT10)
         _oPRINT:SAY( n100+420,1200, "CNPJ/CPF ...: "  ,_oFONT10)
         _oPRINT:SAY( n100+420,1500, SA2->A2_CGC       ,_oFONT10)
         _oPRINT:SAY( n100+470,0010, "MAT. INSS ..: "  ,_oFONT10)
         _oPRINT:SAY( n100+470,0300, SA2->A2_CODINSS   ,_oFONT10)
         _oPRINT:SAY( n100+470,1200, "VENCIMENTO .: "  ,_oFONT10)
         _oPRINT:SAY( n100+470,1500, DtoC( SE2->E2_VENCREA)  ,_oFONT10)
         _oPRINT:LINE( n100+520,0010, n100+520,2310)
         _oPRINT:LINE( n100+530,0010, n100+530,2310)
         if sa2->a2_tipo=="J" .and. SE2->E2_IRRF>0
            _oPRINT:SAY( n100+320,2200, "*****" ,_oFONT10)
            _oPRINT:SAY( n100+370,2200, "* E *"  ,_oFONT10)
            _oPRINT:SAY( n100+420,2200, "*****" ,_oFONT10)
         endif
         vc_tck:=0050               //0050
         vc_not:=vc_tck+0172        //222
         vc_for:=vc_not+0238        //460
         vc_pro:=vc_for+0480        //940
         vc_pes:=vc_pro+0480        //1420
         vc_frt:=vc_pes+0194        //1614
         vc_v_p:=vc_frt+0260        //1874
         vc_e_s:=vc_v_p+0106        //1980
         vc_vlr:=vc_e_s+0106        //2086
         IF NRF1==1
            VCHKACM:=0   // acumulador para checagem
         ENDIF
         _oPRINT:SAY( n100+580,vc_tck, "TICKET",_oFONT10)
         _oPRINT:SAY( n100+580,vc_not, "NOTA",_oFONT10)
         _oPRINT:SAY( n100+580,vc_for, "FORNECEDOR",_oFONT10)
         _oPRINT:SAY( n100+580,vc_pro, "PRODUTO",_oFONT10)
         _oPRINT:SAY( n100+580,vc_pes, "PESO",_oFONT10)
         _oPRINT:SAY( n100+580,vc_frt, "FRETE",_oFONT10)
         _oPRINT:SAY( n100+580,vc_v_p, "V/P",_oFONT10)
         _oPRINT:SAY( n100+580,vc_e_s, "E/S",_oFONT10)
         _oPRINT:SAY( n100+580,vc_vlr, "VLR.SRV",_oFONT10)
         if cOrigem=="SF8"
            dbselectarea("TWENT")
            DBGOTOP()
            NLIN:=n100+630
            amensagem:={}
            do while !eof()
               _oPRINT:SAY(NLIN,vc_not, TWENT->F1_DOC,_oFONT10)
               _oPRINT:SAY(NLIN,vc_for, left(posicione("SA2",1,xFilial("SA2")+TWENT->F1_FORNECE,"A2_NOME"),20),_oFONT10)
               _oPRINT:SAY(NLIN,vc_pro, str(twent->f1_volume1,3,0)+" "+TWENT->f1_especi1,_oFONT10)
               NLIN+=50
               DBSKIP()
            enddo
            _oPRINT:LINE( NLIN,0010, NLIN,2310)
            NLIN+=10
            _oPRINT:LINE( NLIN,0010, NLIN,2310)
            NLIN+=50
         elseif cOrigem=="ZBB"
            dbselectarea("TWENT")
            DBGOTOP()
            NLIN:=n100+630
            amensagem:={}
            do while !eof()
               if zbb->zbb_ehviag=="C"
                  VVSERV:=0
               else
                  VVSERV:=TWENT->ZBB_FRPTON*IF(TWENT->ZBB_EHVIAG=="S",1,TWENT->ZBB_PESOLQ/1000)
               endif
               if !empty(twent->zbb_obsrf)
                  if ascan(amensagem,alltrim(twent->zbb_obsrf))==0
                     aadd(amensagem,alltrim(twent->zbb_obsrf))
                  endif
                  _oPRINT:SAY(NLIN,05, chr(64+len(amensagem)),_oFONT10)
               endif
               _oPRINT:SAY(NLIN,vc_tck, PADL(TWENT->ZBB_TCK,6,"0"),_oFONT10)
               _oPRINT:SAY(NLIN,vc_not, TWENT->ZBB_NOTAFI,_oFONT10)
               _oPRINT:SAY(NLIN,vc_for, LEFT(TWENT->ZBB_DSFORN,20),_oFONT10)
               _oPRINT:SAY(NLIN,vc_pro, LEFT(TWENT->ZBB_DSPROD,20),_oFONT10)
               _oPRINT:SAY(NLIN,vc_pes, TRANSFORM(TWENT->ZBB_PESOLQ,"999,999"),_oFONT10)
               if zbb->zbb_ehviag<>"C"
                  _oPRINT:SAY(NLIN,vc_FRT, TRANSFORM(TWENT->ZBB_FRPTON,"@E 999,999.99"),_oFONT10)
               ENDIF
               _oPRINT:SAY(NLIN,vc_v_p, SUBSTR("VP_ ",AT(TWENT->ZBB_EHVIAG,"SNC "),1),_oFONT10)
               _oPRINT:SAY(NLIN,vc_e_s, "E",_oFONT10)
               _oPRINT:SAY(NLIN,vc_VLR, TRANSFORM(VVSERV,"@E 999,999.99"),_oFONT10)
               IF NRF1==1
                  vchkacm+=vvserv
               ENDIF
               NLIN+=50
               DBSKIP()
            enddo
            dbselectarea("TWSAI")
            DBGOTOP()
            do while !eof()
               if zbb->zbb_ehviag=="C"
                  VVSERV:=0
               else
                  VVSERV:=TWSAI->ZBB_FRPTON*IF(TWSAI->ZBB_EHVIAG=="S",1,TWSAI->ZBB_PESOLQ/1000)
               ENDIF
               if !empty(twsai->zbb_obsrf)
                  if ascan(amensagem,alltrim(twsai->zbb_obsrf))==0
                     aadd(amensagem,alltrim(twsai->zbb_obsrf))
                  endif
                  _oPRINT:SAY(NLIN,05, chr(64+len(amensagem)),_oFONT10)
               endif
               _oPRINT:SAY(NLIN,vc_tck, PADL(TWSAI->ZBB_TCK,6,"0"),_oFONT10)
               _oPRINT:SAY(NLIN,vc_not, TWSAI->ZBB_NOTAFI,_oFONT10)
               _oPRINT:SAY(NLIN,vc_for, LEFT(TWSAI->ZBB_DSFORN,20),_oFONT10)
               _oPRINT:SAY(NLIN,vc_pro, LEFT(TWSAI->ZBB_DSPROD,20),_oFONT10)
               _oPRINT:SAY(NLIN,vc_pes, TRANSFORM(TWSAI->ZBB_PESOLQ,"999,999"),_oFONT10)
               if zbb->zbb_ehviag<>"C"
                  _oPRINT:SAY(NLIN,vc_FRT, TRANSFORM(TWSAI->ZBB_FRPTON,"@E 999,999.99"),_oFONT10)
               ENDIF
               _oPRINT:SAY(NLIN,vc_v_p, SUBSTR("VP_ ",AT(TWSAI->ZBB_EHVIAG,"SNC "),1),_oFONT10)
               _oPRINT:SAY(NLIN,vc_e_s, "S",_oFONT10)
               _oPRINT:SAY(NLIN,vc_VLR, TRANSFORM(VVSERV,"@E 999,999.99"),_oFONT10)
               IF NRF1==1
                  vchkacm+=vvserv
               ENDIF
               NLIN+=50
               DBSKIP()
            enddo
            _oPRINT:LINE( NLIN,0010, NLIN,2310)
            NLIN+=10
            _oPRINT:LINE( NLIN,0010, NLIN,2310)
            NLIN+=50
            DBSELECTAREA("SD1")
            dbseek(sf1->f1_filial+sf1->f1_doc+sf1->f1_serie+sf1->f1_fornece)
            // O (***) indicará discretamente que há uma divergencia no calculo do peso em relação a nota.
            _oPRINT:SAY(NLIN,vc_FOR, "RESUMO :"+IF(str(vchkacm,10,2)<>str(sf1->f1_valbrut,10,2),"(***)",""),_oFONT10)
            DO WHILE !EOF() .AND. SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE==SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE
               if alltrim(sd1->d1_COD)=='S013003'
                  _oPRINT:SAY(NLIN,vc_PRO, "DIARIAS (VALOR TOTAL)",_oFONT10)
                  //_oPRINT:SAY(NLIN,vc_PES, IF(SD1->D1_EHVIAG=="S","VIAGEM","TON"),_oFONT10)
                  _oPRINT:SAY(NLIN,vc_FRT, TRANSFORM(SD1->D1_VUNIT,"@E 999,999.99"),_oFONT10)
                  _oPRINT:SAY(NLIN,vc_VLR, TRANSFORM(SD1->D1_TOTAL,"@E 999,999.99"),_oFONT10)
               else
                  _oPRINT:SAY(NLIN,vc_PRO, TRANSFORM(IF(SD1->D1_EHVIAG=="S",SD1->D1_QUANT,SD1->D1_QUANT),"999,999.99"),_oFONT10)
                  _oPRINT:SAY(NLIN,vc_PES, IF(SD1->D1_EHVIAG=="S","VIAGENS","TON"),_oFONT10)
                  _oPRINT:SAY(NLIN,vc_FRT, TRANSFORM(SD1->D1_VUNIT,"@E 999,999.99"),_oFONT10)
                  _oPRINT:SAY(NLIN,vc_VLR, TRANSFORM(SD1->D1_TOTAL,"@E 999,999.99"),_oFONT10)
               endif
               NLIN+=50
               DBSKIP()
            ENDDO
         endif
         //=====================================================================
         //coleta pedagios compensados se houverem
         cQuery:="SELECT SUM(E5_VALOR) AS PEDAGIO FROM SE5010 WHERE D_E_L_E_T_=' '
         cQuery+=" AND E5_DOCUMEN='"+pSerDoc+cNumDoc+"  NF 01' AND E5_MSFIL='"+xFilial("SE2")+"'"
         cQuery:= ChangeQuery( cQuery )
         dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TWPED', .t., .t. )
         DBGOTOP()
         vPedagio:=twped->pedagio
         DBSELECTAREA("TWPED")
         dbclosearea()
         //coleta DESCONTOS (NDF) // 28032016 - MACHADO
         cQuery:="SELECT SUM(E5_VALOR) AS NDF FROM SE5010 WHERE D_E_L_E_T_=' '
         cQuery+=" AND E5_PREFIXO='"+pSerDoc+"' AND E5_NUMERO='"+cNumDoc+"'"
         cQuery+=" AND (E5_DOCUMEN LIKE 'MAN%' AND E5_DOCUMEN LIKE '%NDF%')"
         cQuery+=" AND E5_MSFIL='"+xFilial("SE2")+"'"
         cQuery:= ChangeQuery( cQuery )
         dbUseArea( .t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TWPED', .t., .t. )
         DBGOTOP()
         vndf:=if(eof(),0,twped->NDF)
         dbselectarea("TWPED")
         dbclosearea()
         //=====================================================================
         _oPRINT:LINE( NLIN,0010, NLIN,2310)
         NLIN+=10
         _oPRINT:LINE( NLIN,0010, NLIN,2310)
         _oPRINT:LINE( NLIN,0850, NLIN+600 ,0850)
         _oPRINT:LINE( NLIN,0860, NLIN+600 ,0860)
         // soma parcelas se houverem
         e2saldo :=0
         e2irrf :=0
         e2inss :=0
         e2sest :=0
         e2valliq :=0
         dbselectarea("SE2")
         dbsetorder(1)
         dbseek(SF1->F1_FILIAL+sf1->f1_SERIE+SF1->F1_DOC+"  NF "+SF1->F1_FORNECE)
         DO WHILE !EOF() .AND. SF1->F1_FILIAL+sf1->f1_SERIE+SF1->F1_DOC==SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM
            if SE2->E2_TIPO="NF "
               e2saldo +=SE2->E2_SALDO
               e2irrf +=SE2->E2_IRRF
               e2inss +=SE2->E2_INSS
               e2sest +=SE2->E2_SEST
               e2valliq +=SE2->E2_VALLIQ
            ENDIF
            SKIP
         ENDDO
         dbseek(SF1->F1_FILIAL+sf1->f1_SERIE+SF1->F1_DOC+"  NF "+SF1->F1_FORNECE)
         NLIN+=50
         vextenso:=padr(extenso(IF(E2SALDO==0,E2VALLIQ,E2SALDO)),175,"*")
         _oPRINT:SAY(nLIN,0010 , "Total do Serviço..: R$ "+transform(sf1->f1_valbrut,"@E 999,999.99") ,_oFONT10)
         _oPRINT:SAY(nLIN,0900 , "Recebi de : "+ alltrim(sm0->m0_nomecom),_oFONT10)
         nLIN += 50
         _oPRINT:SAY(nLIN,0900 , "a importancia de "+substr(vextenso,1,47) ,_oFONT10)
         nLIN += 50
         _oPRINT:SAY(nLIN,0010 , "Imposto de Renda..: R$ "+transform(E2IRRF   ,"@E 999,999.99 (-)") ,_oFONT10)
         _oPRINT:SAY(nLIN,0900 , substr(vextenso,48,64) ,_oFONT10)
         nLIN += 50
         _oPRINT:SAY(nLIN,0900 , substr(vextenso,112,64) ,_oFONT10)
         nlin+=50
         _oPRINT:SAY(nLIN,0010 , "I.N.S.S...........: R$ "+transform(E2INSS   ,"@E 999,999.99 (-)") ,_oFONT10)
         _oPRINT:SAY(nLIN,0900 , "correspondente aos serviços de transporte prestados conforme de-" ,_oFONT10)
         nLIN += 50
         _oPRINT:SAY(nLIN,0900 , "monstrativo acima." ,_oFONT10)
         nlin+=50
         _oPRINT:SAY(nLIN,0010 , "S.E.S.T...........: R$ "+transform(E2SEST   ,"@E 999,999.99 (-)") ,_oFONT10)
         _oPRINT:SAY(nLIN,1350 , "Camaqua, "+dtoc(SF1->F1_EMISSAO)+"." ,_oFONT10)
         nLIN+=50
         nlin+=50
         _oPRINT:SAY(nLIN,0010 , "Pedagio Antecipado: R$ "+transform(vPedagio       ,"@E 999,999.99 (-)") ,_oFONT10)
         nLIN+=50
         _oPRINT:SAY(nLIN,0010 , "Desconto..(NDF)...: R$ "+transform(vNdf           ,"@E 999,999.99 (-)") ,_oFONT10)
         nlin+=50
         _oPRINT:SAY(nLIN,0010 , "Valor Liquido.....: R$ "+transform(IF(E2SALDO==0,E2VALLIQ,E2SALDO),"@E 999,999.99 (=)") ,_oFONT10)
         _oPRINT:SAY(nLIN,1350 , alltrim(cFavorecido),_oFONT10)
         nlin+=50
         _oPRINT:LINE( NLIN,0010, NLIN,2310)
         NLIN+=10
         _oPRINT:LINE( NLIN,0010, NLIN,2310)
         NLIN+=50
         if len(amensagem)>0
            for i:=1 to len(amensagem)
               _oPRINT:SAY(NLIN,05, chr(64+I)+" = "+amensagem[i],_oFONT10)
               NLIN+=50
            next
            _oPRINT:LINE( NLIN,0010, NLIN,2310)
            NLIN+=10
            _oPRINT:LINE( NLIN,0010, NLIN,2310)
            NLIN+=50
         endif
         if nlin>=1710 .or. nrf==maxpage
            _oPrint:EndPage()
            n100:=0
         else
            n100:=1760
         endif
      NEXT
      DBSELECTAREA("TWENT")
      DBCLOSEAREA()
      if cOrigem=="ZBB"
         DBSELECTAREA("TWSAI")
         DBCLOSEAREA()
      endif
   NEXT
   _oPRINT:ENDPAGE()
   _oPRINT:PREVIEW()
RETURN
//=============================================================
STATIC FUNCTION MARCAZBB
   //=====================================================//
   //MODULO: COM
   //NOMEAR: RECFRETE.PRW
   //NOMEFU: GERAF1
   //INICIO: 17/06/11
   //APL001: Gera F1 Doc. Entrada para Recibos de Frete.
   //TABELA:
   //CHM001: GERARF via botão
   //DEP001: PRXF1(); HT100COMP()
   //PAR001:
   //ALT001:
   //=====================================================//
   Private aCabec:={}
   Private aItens:={}
   Private aLinha:={}
   Private aAcmNum:={}
   If !MsgYesNo( "Confirma BLOQUEIO dos Tickets ?")
      return .t.
   endif
   //==================================================================
   // PREPROCESSA  PARA QUE NAO HAJM RF COM MAIS DE 35 TICKETS
   //==================================================================
   dbselectarea("TCK1")
   if lastrec()>35
      alert("Preprocessamento necessario. (35)")
      // limpa acumuladores
      dbselectarea("ACM1")
      zap
      dbselectarea("TCK1")
      dbsetorder(1)
      dbgotop()
      do while !eof()
         reclock("TCK1",.f.)
         tck1->acmnum:=""
         msunlock()
         dbskip()
      enddo
      dbgotop()
      // reorganiza acumuladores
      NACMNUM:=1
      do while !eof()
         vChave:=" "+TCK1->CDTRAN+TCK1->PLACAV+TCK1->TPMOVI+TCK1->EHVIAG+str(TCK1->FRPTON,6,2)
         dbselectarea("ACM1")
         dbseek(vChave)
         IF !FOUND()
            reclock("ACM1",.t.)
            ACM1->ACMNUM:=PADL(NACMNUM,4,'0')
            ACM1->CDTRAN:=TCK1->CDTRAN
            ACM1->DSTRAN:=tck1->DStran
            ACM1->placaV:=tck1->placaV
            ACM1->MOTORI:=TCK1->MOTORI
            ACM1->FRPTON:=tck1->FRPTON
            ACM1->EHVIAG:=TCK1->EHVIAG
            ACM1->TPMOVI:=TCK1->TPMOVI
            msunlock()
            NACMNUM+=1
         endif
         reclock("ACM1",.f.)
         if ACM1->EHVIAG=="S"
            ACM1->VSRV:=ACM1->VSRV+1
            ACM1->VACM:=ACM1->VSRV*ACM1->FRPTON
         else
            ACM1->VSRV:=ACM1->VSRV+TCK1->PESOLQ
            ACM1->VACM:=(ACM1->VSRV/1000)*ACM1->FRPTON
         endif
         acm1->valout:=ACM1->VALOUT+TCK1->VALOUT
         ACM1->CONTAD:=ACM1->CONTAD+1
         msunlock()
         IF ACM1->CONTAD==35
            reclock("ACM1",.f.)
            ACM1->CHEIO:="*"
            msunlock()
         ENDIF
         DBSELECTAREA("TCK1")
         RECLOCK("TCK1",.F.)
         TCK1->ACMNUM:=ACM1->ACMNUM
         MSUNLOCK()
         dbskip()
      enddo
      alert("Tickets Pre Processados !")
      dbselectarea("TCK1")
      dbsetorder(3)
      oBrw1:oBrowse:GoTop()
      oBrw1:oBrowse:Refresh()
      dbselectarea("ACM1")
      oBrw2:oBrowse:Refresh()
   ENDIF
   //==================================================================
   //==================================================================
   dbselectarea("ACM1")
   DBGOTOP()
   if empty(cCodFor)
      DO WHILE !EOF()
         IF ACM1->VACM==0
            DBSKIP()
            LOOP
         ENDIF
         dbselectarea("SA2")
         dbsetorder(1)
         dbseek(xFilial("SA2")+acm1->cdtran)
         aCabec:={}
         aItens:={}
         aadd(acabec,{"F1_DOC"  ,"",Nil})  // no P12 passa-se BRANCO, no P11 passa-se o proximo livre.         
         aadd(acabec,{"F1_SERIE"  ,"A  "   ,Nil})
         aadd(acabec,{"F1_FORMUL" ,"S"   ,Nil})
         aadd(acabec,{"F1_FORNECE" ,SA2->A2_COD ,Nil})
         aadd(acabec,{"F1_LOJA"  ,SA2->A2_LOJA ,Nil})
         aadd(acabec,{"F1_COND"  ,"035"   ,Nil})
         aadd(acabec,{"F1_EMISSAO" ,DDATABASE  ,Nil})
         aadd(acabec,{"F1_EST"  ,SA2->A2_EST ,Nil})
         aadd(acabec,{"F1_VALMERC" ,ACM1->VACM  ,NIL})
         aadd(acabec,{"F1_VALBRUT"  ,ACM1->VACM  ,NIL})
         aadd(acabec,{"F1_TIPO"  ,"N"    ,Nil})
         aadd(acabec,{"F1_DTDIGIT"  ,dDataBase   ,NIL})
         aadd(acabec,{"F1_FORMUL" ,"S"    ,Nil})
         aadd(acabec,{"F1_ESPECIE" ,"RF "   ,Nil})
         aadd(acabec,{"F1_PREFIXO" ,"A  "   ,Nil})
         aadd(acabec,{"E2_NATUREZ" ,SA2->A2_NATUREZ,Nil})
         VMOTORI:=ACM1->MOTORI
         VPLACAV:=ACM1->PLACAV
         //-------------
         dbselectarea("ACM1")
         vChave :=acm1->acmnum+ACM1->CDTRAN+ACM1->PLACAV
         aAcmNum:={}
         VITEM  :=1
         vvalout:=0
         vfilial:=xFilial("SD1")
         DO WHILE !EOF() .AND. vChave==acm1->acmnum+ACM1->CDTRAN+ACM1->PLACAV
            aLinha:={}
            dbselectarea("SB1")
            dbsetorder(1)
            dbseek(xFilial("SB1")+IF(ACM1->TPMOVI=="E","S013001 ","S014001 "))
            aadd(aLinha,{"D1_ITEM" ,PADL(VITEM,4,"0") ,Nil})
            aadd(aLinha,{"D1_COD" ,sb1->b1_cod ,Nil})
            aadd(aLinha,{"D1_QUANT" ,if(ACM1->EHVIAG=="S",ACM1->VSRV,ACM1->VSRV/1000) ,Nil})
            aadd(aLinha,{"D1_VUNIT" ,ACM1->FRPTON ,Nil})
            aadd(aLinha,{"D1_TOTAL" ,ACM1->VACM  ,Nil})
            if vfilial=="01"
               aadd(aLinha,{"D1_TES" ,"165"   ,Nil})
            elseif vfilial="21"
               aadd(aLinha,{"D1_TES" ,"279"   ,Nil})
            else
               aadd(aLinha,{"D1_TES" ,"000"   ,Nil})
            endif
            aadd(aLinha,{"D1_CF"  ,"000"   ,Nil})
            aadd(aLinha,{"D1_UM"  ,sb1->b1_um  ,Nil})
            aadd(aLinha,{"D1_LOCAL" ,"01"    ,Nil})
            aadd(aLinha,{"D1_CC"  ,sb1->b1_cc  ,Nil})
            aadd(aLinha,{"D1_CONTA" ,sb1->b1_conta ,Nil})
            aadd(aLinha,{"D1_EHVIAG",ACM1->EHVIAG ,Nil})
            aadd(aItens, aLinha)
            aadd(aAcmNum,ACM1->ACMNUM)
            VITEM:=VITEM+1
            vvalout:=vvalout+acm1->valout
            dbselectarea("ACM1")
            dbskip()
         enddo
         if vvalout>0
            aLinha:={}
            aadd(aLinha,{"D1_ITEM" ,PADL(VITEM,4,"0") ,Nil})
            aadd(aLinha,{"D1_COD" ,"S013003" ,Nil})
            aadd(aLinha,{"D1_QUANT" ,1 ,Nil})
            aadd(aLinha,{"D1_VUNIT" ,VVALOUT ,Nil})
            aadd(aLinha,{"D1_TOTAL" ,VVALOUT  ,Nil})
            if vfilial=="01"
               aadd(aLinha,{"D1_TES" ,"165"   ,Nil})
            elseif vfilial="21"
               aadd(aLinha,{"D1_TES" ,"279"   ,Nil})
            else
               ALERT("NÃO TEM TES CADASTRADA;(PR_RECFRETE 1329 !)")
               aadd(aLinha,{"D1_TES" ,"000"   ,Nil})
            endif
            aadd(aLinha,{"D1_CF"  ,"000"   ,Nil})
            aadd(aLinha,{"D1_UM"  ,"UN"  ,Nil})
            aadd(aLinha,{"D1_LOCAL" ,"01"    ,Nil})
            aadd(aLinha,{"D1_CC"  ,sb1->b1_cc  ,Nil})
            aadd(aLinha,{"D1_CONTA" ,sb1->b1_conta ,Nil})
            aadd(aLinha,{"D1_EHVIAG","S" ,Nil})
            aadd(aItens, aLinha)
         endif
         Begin Transaction
            lMsErroAuto := .f.
            MSExecAuto({|x,y,z| mata103(x,y,z)}, aCabec, aItens,3)
            If lMsErroAuto
               alert("Erro na Inclusao do RF")
               DisarmTransaction()
               MostraErro()
               break
            EndIf  
            if empty(Primeiro)
               Primeiro:=sf1->f1_doc
            endif
            Ultimo:=sf1->f1_doc
            // atualiza ZBB com numero do RF no ticket.
            for e:=1 to len(aAcmNum)
               DBSELECTAREA("TCK1")
               DBSETORDER(2)
               DBSEEK(aAcmNum[e])
               do while !eof() .and. tck1->acmnum==aacmnum[e]
                  dbselectarea("ZBB")
                  dbseek(xFilial("ZBB")+str(TCK1->TICKET,6,0))
                  RECLOCK("ZBB",.F.)
                  ZBB->ZBB_RF  	:=sf1->f1_doc
                  ZBB->ZBB_FRPTON:=TCK1->FRPTON
                  ZBB->ZBB_EHVIAG:=TCK1->EHVIAG
                  ZBB->ZBB_OBSRF :=TCK1->OBSRF
                  MSUNLOCK()
                  DBSELECTAREA("TCK1")
                  dbskip()
               enddo
            NEXT
         End Transaction
         If lMsErroAuto
            alert("Devido ao Erro o processo será interrompido !")
            exit
         endif
         DBSELECTAREA("SF1")
         dbsetorder(1)
         DBSEEK(XFILIAL("SF1")+sf1->f1_doc+"A  ")
         IF FOUND()
	         RECLOCK("SF1",.F.)
   	      SF1->F1_MOTORIS:=VMOTORI
      	   SF1->F1_PLACA :=VPLACAV
         	MSUNLOCK()
         ELSE 
         	ALERT("F1_MOTORIS e F1_PLACA não foram atualizados em "+sf1->f1_doc)
         ENDIF	
         oSay3:SetText("Gerado : "+sf1->f1_doc)
         dbselectarea("ACM1")
      ENDDO
      alert("Foram Gerados Recibos de : "+Primeiro+" Até : "+Ultimo)
   else
      DBSELECTAREA("TCK1")
      DBSETORDER(2)
      dbgotop()
      do while !eof()
         dbselectarea("ZBB")
         dbseek(xFilial("ZBB")+str(TCK1->TICKET,6,0))
         RECLOCK("ZBB",.F.)
         ZBB->ZBB_RF  :=cNumDoc
         ZBB->ZBB_FRPTON:=TCK1->FRPTON
         ZBB->ZBB_EHVIAG:=TCK1->EHVIAG
         MSUNLOCK()
         DBSELECTAREA("TCK1")
         dbskip()
      enddo
   endif
   oDlg1:End()
return
