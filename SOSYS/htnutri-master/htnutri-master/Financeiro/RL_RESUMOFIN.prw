//{HT} ================================================================================
//{HT} 000015 = User Function HFINR002
//{HT} 000172 = Static Function AtuTot
//{HT} 000175 = Static function Atubko
//{HT} 000223 = Static Function HFINRR
//{HT} 000281 = Static Function RunReport(Cabec1,Cabec2,Titulo)
//{HT} 000670 = Static Function VerBaixas(cChave,pTipo)
//{HT} 000725 = static function id(pchave)
//{HT} 000736 = STATIC FUNCTION HTST(pFilial, pPrx, pDoc, Ppar, pCli, pDat, pVlr, pAcre)
//{HT} ================================================================================
#INCLUDE "fileio.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function HFINR002
   Private cmvpar01  := xfilial("SE1")   // só da filial ativa !
   Private cmvpar18  := Space(60)
   Private cmvpar19  := Space(60)
   Private cmvpar20  := Space(60)
   Private cmvpar21  := Space(60)
   Private cmvpar22  := Space(60)
   Private cmvpar23  := Space(60)
   Private cmvpar24  := Space(60)
   Private cmvpar25  := Space(60)
   Private dmvpar02  := dDatabase
   Private lmvpar26  := .F.
   Private lmvpar27  := .F.
   Private lmvpar28  := .F.
   Private lmvpar29  := .F.
   Private lmvpar30  := .F.
   Private nmvpar03  := 0
   Private nmvpar04  := 0
   Private nmvpar05  := 0
   Private nmvpar06  := 0
   Private nmvpar07  := 0
   Private nmvpar08  := 0
   Private nmvpar09  := 0
   Private nmvpar10  := 0
   Private nmvpar11  := 0
   Private nmvpar12  := 0
   Private nmvpar13  := 0
   Private nmvpar14  := 0
   Private nmvpar15  := 0
   Private nmvpar16  := 0
   Private nmvpar17  := 0
   Private vntotal   := 0
   Private vntotdt   := 0
   Private cArqObs := "c:\F"+xfilial("SE1")+"OBSRES.TXT"
   Private aDetBxCob := {}
   Private aDetBxCar := {}
   Private cObservs  := space(10)
   //U_HTLOGUT() - retirado em 22/10/18
   SetPrvt("oFont1","oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oSay8","oSay9","oSay10")
   SetPrvt("oSay12","oSay13","oSay14","oSay15","oSay16","oSay17","oSay18","oSay19","oSay20","oSay21","oSay22")
   SetPrvt("oSay24","oSay25","oSay26","oGet1","oGet2","oGet3","oGet4","oGet5","oGet6","oGet7","oGet8")
   SetPrvt("oGet10","oGet11","oGet12","oGet13","oGet14","oGet15","oGet16","oGet17","oGet18","oGet19","oGet20")
   SetPrvt("oGet22","oGet23","oGet24","oGet25","oGet26","oCBox1","oCBox2","oCBox3","oCBox4","oBrw2","oBtn1","oBtn2")
   SetPrvt("oGet27","oSay27","oCBox5")
   SetPrvt("oDlg1","oMGet1")
   ALERT("Atenção ! Não será incluida a Natureza financeira 20625=Imobilizado Caminhoes")
   aStru:={}
   aadd(aStru,{"BANCO","C",  3,0})
   aadd(aStru,{"AGENC","C",  5,0})
   aadd(aStru,{"CONTA","C", 10,0})
   aadd(aStru,{"DATAS","D",  8,0})
   aadd(aStru,{"SALDO","N", 14,2})
   cArqTrab:=CriaTrab(aStru,.t.)
   Use &cArqTrab alias SLDBKO new EXCLUSIVE
   // obtem a ultima movimentação de cada banco.
   // O PROPRIO SALDO NÃO PODE FAZER PARTE DA CHAVE !
   //U_HTLOGUT()
   cQuery:="SELECT E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA, MAX(E8_DTSALAT) AS DTSALDO"
   cQuery+=" FROM SE8010 "
   cQuery+=" WHERE E8_FILIAL='"+cmvpar01+"'"
   cQuery+=" AND D_E_L_E_T_=' ' AND E8_BANCO<='999'"
   cQuery+=" GROUP BY E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PM",.T.,.T.)
   DBGOTOP()
   nmvpar06:=0
   DO WHILE !EOF()
      vsaldo:=posicione("SE8",1,PM->E8_FILIAL+PM->E8_BANCO+PM->E8_AGENCIA+PM->E8_CONTA+PM->DTSALDO,"E8_SALATUA")
      dbselectarea("SLDBKO")
      reclock("SLDBKO",.t.)
      sldbko->banco:=pm->e8_banco
      sldbko->agenc:=pm->e8_agencia
      sldbko->conta:=pm->e8_conta
      sldbko->datas:=stod(pm->dtsaldo)
      sldbko->saldo:=vsaldo
      msunlock()
      nmvpar06+=vsaldo
      dbselectarea("PM")
      dbskip()
   enddo
   dbselectarea("PM")
   dbclosearea()
   dbselectarea("SLDBKO")
   dbgotop()
   vntotal:=nmvpar06
   vntotdt:=nmvpar06
   oFont1     := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
   oDlg1      := MSDialog():New( 088,232,716,1018,"Resumo Financeiro HT-HFINR002",,,.F.,,,,,,.T.,,oFont1,.T. )
   oSay1      := TSay():New( 020,012,{||"Filial....."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay2      := TSay():New( 032,012,{||"Data de Referencia............"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay3      := TSay():New( 044,012,{||"(+)Aplic Fin de Prazo Fixo...."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay4      := TSay():New( 056,012,{||"(+)Aplic Fin Diaria..........."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay5      := TSay():New( 068,012,{||"(+)Rendim. Aplic. Dia Ant....."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay6      := TSay():New( 080,012,{||"(+)Saldo Bancario............."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay7      := TSay():New( 092,012,{||"(+)Cheques a Receber.........."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay8      := TSay():New( 104,012,{||"(+)Cheques a Receber Devolv..."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay9      := TSay():New( 020,204,{||"   Despesas Bancarias........."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay10     := TSay():New( 032,204,{||"(+)Fretes Pagos Antecipad....."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay11     := TSay():New( 044,204,{||"(-)Cheques Devolvidos........."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay12     := TSay():New( 056,204,{||"(-)Adiantamentos de Clientes.."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay13     := TSay():New( 068,204,{||"(-)Deb.Encargos s/Desc.Dupl..."},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay14     := TSay():New( 080,204,{||"Valor dos Estoques..........R$"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay15     := TSay():New( 092,204,{||"Total fretes retorno........R$"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay16     := TSay():New( 104,204,{||"Caixa.......................R$"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay17     := TSay():New( 116,204,{||"Total.......................R$"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,110,008)
   oSay18     := TSay():New( 124,012,{||"Observações (até 62 carac/linha)"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,037,008)
   //oSay19     := TSay():New( 148,012,{||"Observ 2"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,037,008)
   //oSay20     := TSay():New( 160,012,{||"Observ 3"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,037,008)
   //oSay21     := TSay():New( 172,012,{||"Observ 4"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,037,008)
   //oSay22     := TSay():New( 184,012,{||"Observ 5"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,037,008)
   //oSay23     := TSay():New( 196,012,{||"Observ 6"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,037,008)
   //oSay24     := TSay():New( 208,012,{||"Observ 7"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,037,008)
   //oSay25     := TSay():New( 220,012,{||"Observ 8"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,037,008)
   oSay26     := TSay():New( 252,224,{||"TOTAL Atual  :"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   oSay27     := TSay():New( 264,224,{||"TOTAL Na Data:"},oDlg1,,oFont1,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   oGet1      := TGet():New( 020,128,{|u| If(PCount()>0,cmvpar01:=u,cmvpar01)},oDlg1,016,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cmvpar01",,)
   oGet2      := TGet():New( 032,128,{|u| If(PCount()>0,dmvpar02:=u,dmvpar02)},oDlg1,060,009,'',{||AtuBko()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dmvpar02",,)
   oGet3      := TGet():New( 044,128,{|u| If(PCount()>0,nmvpar03:=u,nmvpar03)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar03",,)
   oGet4      := TGet():New( 056,128,{|u| If(PCount()>0,nmvpar04:=u,nmvpar04)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar04",,)
   oGet5      := TGet():New( 068,128,{|u| If(PCount()>0,nmvpar05:=u,nmvpar05)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar05",,)
   oGet6      := TGet():New( 080,128,{|u| If(PCount()>0,nmvpar06:=u,nmvpar06)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar06",,)
   oGet7      := TGet():New( 092,128,{|u| If(PCount()>0,nmvpar07:=u,nmvpar07)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar07",,)
   oGet8      := TGet():New( 104,128,{|u| If(PCount()>0,nmvpar08:=u,nmvpar08)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar08",,)
   oGet9      := TGet():New( 020,320,{|u| If(PCount()>0,nmvpar09:=u,nmvpar09)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar09",,)
   oGet10     := TGet():New( 032,320,{|u| If(PCount()>0,nmvpar10:=u,nmvpar10)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar10",,)
   oGet11     := TGet():New( 044,320,{|u| If(PCount()>0,nmvpar11:=u,nmvpar11)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar11",,)
   oGet12     := TGet():New( 056,320,{|u| If(PCount()>0,nmvpar12:=u,nmvpar12)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar12",,)
   oGet13     := TGet():New( 068,320,{|u| If(PCount()>0,nmvpar13:=u,nmvpar13)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar13",,)
   oGet14     := TGet():New( 080,320,{|u| If(PCount()>0,nmvpar14:=u,nmvpar14)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar14",,)
   oGet15     := TGet():New( 092,320,{|u| If(PCount()>0,nmvpar15:=u,nmvpar15)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar15",,)
   oGet16     := TGet():New( 104,320,{|u| If(PCount()>0,nmvpar16:=u,nmvpar16)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nmvpar16",,)
   oGet17     := TGet():New( 116,320,{|u| If(PCount()>0,nmvpar17:=u,nmvpar17)},oDlg1,060,009,'@E 999,999,999.99',{||AtuTot()},CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nmvpar17",,)
   oMGet1     := TMultiGet():New( 136,012,{|u| If(PCount()>0,cObservs:=u,cObservs)},oDlg1,220,100,oFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,)
   //oGet18     := TGet():New( 136,052,{|u| If(PCount()>0,cmvpar18:=u,cmvpar18)},oDlg1,165,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cmvpar18",,)
   //oGet19     := TGet():New( 148,052,{|u| If(PCount()>0,cmvpar19:=u,cmvpar19)},oDlg1,165,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cmvpar19",,)
   //oGet20     := TGet():New( 160,052,{|u| If(PCount()>0,cmvpar20:=u,cmvpar20)},oDlg1,165,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cmvpar20",,)
   //oGet21     := TGet():New( 172,052,{|u| If(PCount()>0,cmvpar21:=u,cmvpar21)},oDlg1,165,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cmvpar21",,)
   //oGet22     := TGet():New( 184,052,{|u| If(PCount()>0,cmvpar22:=u,cmvpar22)},oDlg1,165,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cmvpar22",,)
   //oGet23     := TGet():New( 196,052,{|u| If(PCount()>0,cmvpar23:=u,cmvpar23)},oDlg1,165,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cmvpar23",,)
   //oGet24     := TGet():New( 208,052,{|u| If(PCount()>0,cmvpar24:=u,cmvpar24)},oDlg1,165,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cmvpar24",,)
   //oGet25     := TGet():New( 220,052,{|u| If(PCount()>0,cmvpar25:=u,cmvpar25)},oDlg1,165,009,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cmvpar25",,)
   oGet26     := TGet():New( 252,320,{|u| If(PCount()>0,vntotal :=u,vntotal )},oDlg1,060,009,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","vntotal",,)
   oGet27     := TGet():New( 264,320,{|u| If(PCount()>0,vntotdt :=u,vntotdt )},oDlg1,060,009,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","vntotdt",,)
   oCBox1     := TCheckBox():New( 236,012,"Mostrar CtaPag Por Tipo",{|u| If(PCount()>0,lmvpar26:=u,lmvpar26)},oDlg1,110,008,,,oFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oCBox2     := TCheckBox():New( 248,012,"Mostrar Composição CtaPag.....",{|u| If(PCount()>0,lmvpar27:=u,lmvpar27)},oDlg1,110,008,,,oFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oCBox3     := TCheckBox():New( 260,012,"Mostrar Diferença E2 x E5.x.E1",{|u| If(PCount()>0,lmvpar28:=u,lmvpar28)},oDlg1,110,008,,,oFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oCBox4     := TCheckBox():New( 272,012,"Imprimir Contra Provas........",{|u| If(PCount()>0,lmvpar29:=u,lmvpar29)},oDlg1,110,008,,,oFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   oCBox5     := TCheckBox():New( 284,012,"Imprimir Baixas...............",{|u| If(PCount()>0,lmvpar30:=u,lmvpar30)},oDlg1,110,008,,,oFont1,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
   DbSelectArea("SLDBKO")
   oBrw2      := MsSelect():New( "SLDBKO","","",{{"BANCO","","BANCO",""},{"SALDO","","SALDO","@E 99,999,999.99"},;
   {"DATAS","","DATA",""},{"AGENC","","AGENCIA",""},{"CONTA","","CONTA",""}},.F.,,{136,234,248,380},,, oDlg1 )
   oBtn1      := TButton():New( 284,136,"IMPRIME",oDlg1,{||HFinRr()},037,020,,oFont1,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 284,216,"SAI",oDlg1,{||oDlg1:End()},037,020,,oFont1,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
   dbselectarea("SLDBKO")
   dbclosearea()
Return
Static Function AtuTot
   nmvpar17:=nmvpar03+nmvpar04+nmvpar05+nmvpar06+nmvpar07+nmvpar08+nmvpar09+nmvpar10-nmvpar11-nmvpar12-nmvpar13+nmvpar14+nmvpar15+nmvpar16
Return .t.
Static function Atubko
   if empty(cmvpar18)
      if file(cArqObs)
         //fileobs:=memoread(cArqObs)
         //cmvpar18:=memoline(fileobs,60,1)
         //cmvpar19:=memoline(fileobs,60,2)
         //cmvpar20:=memoline(fileobs,60,3)
         //cmvpar21:=memoline(fileobs,60,4)
         //cmvpar22:=memoline(fileobs,60,5)
         //cmvpar23:=memoline(fileobs,60,6)
         //cmvpar24:=memoline(fileobs,60,7)
         //cmvpar25:=memoline(fileobs,60,8)
         cobservs:=memoread(cArqObs)
      endif
   endif
   dbselectarea("SLDBKO")
   ZAP
   dbgotop()
   cQuery:="SELECT E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA, MAX(E8_DTSALAT) AS DTSALDO"
   cQuery+=" FROM SE8010 "
   cQuery+=" WHERE E8_FILIAL='"+cmvpar01+"'"
   cQuery+=" AND D_E_L_E_T_=' ' AND E8_BANCO<='999' AND E8_DTSALAT<='"+DTOS(DMVPAR02)+"'"
   cQuery+=" GROUP BY E8_FILIAL, E8_BANCO, E8_AGENCIA, E8_CONTA"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PM",.T.,.T.)
   DBGOTOP()
   nmvpar06:=0
   DO WHILE !EOF()
      vsaldo:=posicione("SE8",1,PM->E8_FILIAL+PM->E8_BANCO+PM->E8_AGENCIA+PM->E8_CONTA+PM->DTSALDO,"E8_SALATUA")
      dbselectarea("SLDBKO")
      reclock("SLDBKO",.t.)
      sldbko->banco:=pm->e8_banco
      sldbko->agenc:=pm->e8_agencia
      sldbko->conta:=pm->e8_conta
      sldbko->datas:=stod(pm->dtsaldo)
      sldbko->saldo:=vsaldo
      msunlock()
      nmvpar06+=vsaldo
      dbselectarea("PM")
      dbskip()
   enddo
   dbselectarea("PM")
   dbclosearea()
   dbselectarea("SLDBKO")
   dbgotop()
   vntotdt:=nmvpar06
   oBrw2:oBrowse:Refresh()
return .t.
Static Function HFINRR
   //=====================================================//
   //NOMEAR: HFINR002.PRW
   //NOMEFU: HFINR002
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   Local cDesc1         := "Este programa tem como objetivo imprimir relatorio "
   Local cDesc2         := "de acordo com os parametros informados pelo usuario."
   Local cDesc3         := "Posicao Financeira de Saldos e Titulos"
   Local cPict          := ""
   Local imprime        := .T.
   Local aOrd       := {}
   Private Cabec1       := "Data de Referência: "
   Private Cabec2       := ""
   Private titulo       := "Posicao Financeira de Saldos e Titulos"
   Private lEnd         := .F.
   Private lAbortPrint  := .F.
   Private CbTxt        := ""
   Private limite       := 220
   Private tamanho      := "G"
   Private nomeprog     := "HFINR002"
   Private nTipo        := 18
   Private aReturn      := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
   Private nLastKey     := 0
   Private cbtxt        := Space(10)
   Private cbcont       := 00
   Private CONTFL       := 01
   Private m_pag        := 01
   Private wnrel        := "HFINR002"
   Private cString    := "SE1"
   Private nLin           := 80
   //fileobs:=cmvpar18+cmvpar19+cmvpar20+cmvpar21+cmvpar22+cmvpar23+cmvpar24+cmvpar25
   fileobs:=cobservs
   memowrit(cArqObs,fileobs)
   if !lmvpar26
      limite       := 80
      tamanho      := "P"
   endif
   wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)
   If nLastKey == 27
      Return
   Endif
   SetDefault(aReturn,cString)
   If nLastKey == 27
      Return
   Endif
   nTipo := If(aReturn[4]==1,15,18)
   dDataOld := dDatabase
   dDataBase := dmvpar02
   Cabec1 := "Data de Referência: "+dtoc(dMVPAR02)
   RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
   dDataBase := dDataOld
Return
Static Function RunReport(Cabec1,Cabec2,Titulo)
   //=====================================================//
   //NOMEAR: HFINR002.PRW
   //NOMEFU: RUNREPORT
   //INICIO:
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local nOrdem
   Local aImprime := {}
   Local hInicio:=time()
   Local iniR
   Local FimR
   Local iniP
   Local FimP
   Private nCarteira  := 0
   Private nCobranca  := 0
   Private nTransferido := 0
   Private nTotObrig  := 0
   Private aTipos   := {}
   Private nBxCart   := 0
   Private nBxCobr   := 0
   Private nCompensa  := 0
   Private nDcCart   := 0
   Private nDcCobr   := 0
   Private nJrCobr   := 0
   Private nJrCart   := 0
   Private nRecAnt   := 0
   DbSelectArea("SE5")
   DbSetOrder(7)
   DbSelectArea("SE1")
   DbSetOrder(1)
   // Saldo em Carteira e em Cobranca antes da data de referência
   cQuery:="SELECT E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA,E1_CLIENTE,E1_LOJA, E1_SALDO, E1_VLCRUZ, E1_NUMBOR, E1_DATABOR, E1_TIPO, "
   cQuery+=" E1_VALOR, E1_SDACRES, E1_EMISSAO, E1_BAIXA, E1_NATUREZ, E1_TXMOEDA, E1_MOEDA, E1_VENCTO "
   cQuery+=" FROM SE1010 WHERE D_E_L_E_T_<>'*' "
   cQuery+=" AND E1_FILIAL ='"+cmvpar01+"' "
   cQuery+=" AND E1_EMISSAO <= '"+dtos(dmvpar02)+"'"
   cQuery+=" AND (E1_BAIXA='' OR E1_BAIXA>='"+dtos(dmvpar02-30)+"' OR E1_SALDO>0)" // impagos, baixados nos ultimos 30 dias, ou que tenham saldo.
   cQuery+=" ORDER BY E1_PREFIXO, E1_NUM, E1_PARCELA"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TSE1",.T.,.T.)
   DbSelectArea("TSE1")
   dbGoTop()
   Count To nRecTrb01
   SetRegua(nRecTrb01)
   DbGoTop()
   li:=80
   inir:=time()
   caront:={}
   cobont:={}
   carhoj:={}
   cobhoj:={}
   //==============================================================CONTAS A RECEBER
   cabec2:="xxxxxxxxxxxxxx"
   nfaturado:=0
   nbaixado:=0
   While TSE1->(!EOF())
      incRegua()
      if TSE1->E1_TIPO =="RA " .or. TSE1->E1_TIPO =="NCC"
         DbSelectArea("TSE1")
         dbskip()
         loop
      endif
      SE1->(DbSeek(TSE1->E1_FILIAL+TSE1->E1_PREFIXO+TSE1->E1_NUM+TSE1->E1_PARCELA+TSE1->E1_TIPO))
      if TSE1->E1_EMISSAO < dtos(dmvpar02)
         If ((TSE1->E1_NUMBOR==space(6) .or. TSE1->E1_DATABOR>dtos(dmvpar02-1))) .or. (TSE1->E1_NUMBOR<>space(6) .and. TSE1->E1_DATABOR<dtos(dmvpar02))
            //ontem:=SaldoTit(TSE1->E1_PREFIXO,TSE1->E1_NUM,TSE1->E1_PARCELA,TSE1->E1_TIPO,TSE1->E1_NATUREZ,"R",TSE1->E1_CLIENTE,1,dmvpar02-1,dmvpar02-1,TSE1->E1_LOJA,TSE1->E1_FILIAL)
            //alterado 10/10/18
            If TSE1->E1_MOEDA == 1
	            nontem:=HTST(TSE1->E1_FILIAL,TSE1->E1_PREFIXO,TSE1->E1_NUM,TSE1->E1_PARCELA,TSE1->E1_CLIENTE,dmvpar02-1,TSE1->E1_VALOR,TSE1->E1_SDACRES)            
            Else //outra moeda, busca o valor em Real
    	        nontem:=HTST(TSE1->E1_FILIAL,TSE1->E1_PREFIXO,TSE1->E1_NUM,TSE1->E1_PARCELA,TSE1->E1_CLIENTE,dmvpar02-1,TSE1->E1_VLCRUZ,TSE1->E1_SDACRES)
            Endif
            //if nontem<>ontem                                                                                            VALOR
            // teste:=nontem
            //nontem:=HTST(TSE1->E1_FILIAL,TSE1->E1_PREFIXO,TSE1->E1_NUM,TSE1->E1_PARCELA,TSE1->E1_CLIENTE,dmvpar02-1,TSE1->E1_VALOR,TSE1->E1_ACRESC)
            //endif
            If (TSE1->E1_NUMBOR == space(6) .or. TSE1->E1_DATABOR > dtos(dmvpar02-1))
               // Saldo em Carteira antes da data de referência
               nCarteira += nontem
               VerBaixas(xFilial("SE5")+TSE1->E1_PREFIXO+TSE1->E1_NUM+TSE1->E1_PARCELA+TSE1->E1_TIPO+TSE1->E1_CLIENTE+TSE1->E1_LOJA,1)
            Endif
            If TSE1->E1_NUMBOR <> space(6) .and. TSE1->E1_DATABOR < dtos(dmvpar02)
               // Saldo em Cobranca antes da data de referência
               nCobranca += nontem
               VerBaixas(xFilial("SE5")+TSE1->E1_PREFIXO+TSE1->E1_NUM+TSE1->E1_PARCELA+TSE1->E1_TIPO+TSE1->E1_CLIENTE+TSE1->E1_LOJA,2)
            Endif
         endif
         If TSE1->E1_DATABOR == dtos(dmvpar02)
            // Valor Transferido para Cobrança
            //alterado 10/10/18
            If TSE1->E1_MOEDA == 1
	            HOJE:=HTST(TSE1->E1_FILIAL,TSE1->E1_PREFIXO,TSE1->E1_NUM,TSE1->E1_PARCELA,TSE1->E1_CLIENTE,dmvpar02,TSE1->E1_VALOR,TSE1->E1_SDACRES)            
            Else            
    	        HOJE:=HTST(TSE1->E1_FILIAL,TSE1->E1_PREFIXO,TSE1->E1_NUM,TSE1->E1_PARCELA,TSE1->E1_CLIENTE,dmvpar02,TSE1->E1_VlCRUZ,TSE1->E1_SDACRES)
            Endif
            nTransferido += hoje
         Endif
      ELSEIf TSE1->E1_EMISSAO == dtos(dmvpar02)
         // Valor Total por Tipo dos Títulos emitidos na data de referência
         _nPos := ascan(aTipos,{|x| x[1] == TSE1->E1_TIPO})
         If _nPos == 0
         	//Alterado 10/10/18
			If TSE1->E1_MOEDA = 1
	            aadd(aTipos,{TSE1->E1_TIPO,TSE1->E1_VALOR})
			Else         
	            aadd(aTipos,{TSE1->E1_TIPO,TSE1->E1_VLCRUZ}) //VALOR
            Endif
         Else
			If TSE1->E1_MOEDA = 1         
	            aTipos[_nPos,2] += TSE1->E1_VALOR //VAALOR
            Else
    	        aTipos[_nPos,2] += TSE1->E1_VLCRUZ            
            Endif
         Endif
         //Alterado 10/10/18
         If TSE1->E1_MOEDA = 1
	         nfaturado+=TSE1->E1_VALOR         
         Else
	         nfaturado+=TSE1->E1_VLCRUZ 
         Endif
         // Inclui baixas no mesmo dia da emissão
         If (TSE1->E1_NUMBOR == space(6) .or. TSE1->E1_DATABOR > dtos(dmvpar02-1))
            VerBaixas(xFilial("SE5")+TSE1->E1_PREFIXO+TSE1->E1_NUM+TSE1->E1_PARCELA+TSE1->E1_TIPO+TSE1->E1_CLIENTE+TSE1->E1_LOJA,1)
         Else
            VerBaixas(xFilial("SE5")+TSE1->E1_PREFIXO+TSE1->E1_NUM+TSE1->E1_PARCELA+TSE1->E1_TIPO+TSE1->E1_CLIENTE+TSE1->E1_LOJA,2)
         Endif
      Endif
      DbSelectArea("TSE1")
      TSE1->(dbSkip()) // Avanca o ponteiro do registro no arquivo
   EndDo
   TSE1->(DbCloseArea())
   fimr:=time()
   //==============================================================CONTAS A PAGAR
   dbselectarea("SE2")
   DBSETORDER(1)
   DBGOTOP()
   cQuery:="SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_NATUREZ, E2_FORNECE, E2_LOJA, E2_FILIAL, E2_SALDO, E2_BAIXA, E2_VALOR,"
   cQuery+=" E2_EMISSAO, E2_VENCORI, E2_VENCREA, E2_NOMFOR FROM SE2010 WHERE D_E_L_E_T_<>'*' "
   cQuery+=" AND E2_FILIAL ='"+cmvpar01+"' "
   cQuery+=" AND (E2_SALDO>0 OR E2_BAIXA='' OR E2_BAIXA>='"+dtos(dmvpar02-10)+"')"
   cQuery+=" AND E2_NATUREZ<>'20625'"
   cQuery+=" AND E2_DATAINC<='"+dtos(dmvpar02)+"'"   // usar data INCLUSAO - marilaine/machado 27/11/13
   cquery+=" ORDER BY E2_VENCREA, E2_NUM"
   // AND E2_NATUREZ<>'20625'" INCLUIDA EM 08/05/12 Machado
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TSE2",.T.,.T.)
   inip:=time()
   DbSelectArea("TSE2")
   dbGoTop()
   Count To nRecTrb01
   SetRegua(nRecTrb01)
   DbGoTop()
   aPMTip :={}
   adiferen :={}  // TITULOS CUJO E2_SALDO DIFEREM DO RESULTADO DE SALDOTIT()
   acompos :={} // compsicao do saldo
   DATANULA:=CTOD("")
   Do While !eof()
      valtmpx:=0
      incregua()
      SE2->(DbSeek(TSE2->E2_FILIAL+TSE2->E2_PREFIXO+TSE2->E2_NUM+TSE2->E2_PARCELA+TSE2->E2_TIPO+TSE2->E2_FORNECE))
      If TSE2->E2_TIPO == "PA " .or. TSE2->E2_TIPO == "NDF"
         //nTotObrig -= valtmpx em 03/03/10 reimer pediu que nao deduzisse adiantamentos.
         valtmpx:=0
      Else
         valtmpx:=SaldoTit(TSE2->E2_PREFIXO,TSE2->E2_NUM,TSE2->E2_PARCELA,TSE2->E2_TIPO,TSE2->E2_NATUREZ,"P",TSE2->E2_FORNECE,1,dmvpar02, ,TSE2->E2_LOJA,TSE2->E2_FILIAL)
         IF TSE2->E2_SALDO<>valtmpx
            AADD(ADIFEREN,{TSE2->E2_NUM,TSE2->E2_PARCELA,TSE2->E2_FORNECE, TSE2->E2_EMISSAO,TSE2->E2_BAIXA, TSE2->E2_VALOR, TSE2->E2_SALDO, valtmpx})
         ENDIF
         nTotObrig += valtmpx
      Endif
      IF valtmpx<>0 .and. (lmvpar26 .or. lmvpar27)
         vpos:=ascan(aPMTip,{|x|x[1]==Tse2->e2_tipo})
         if vpos==0
            aadd(aPMTip,{Tse2->e2_tipo,0})
            vpos:=len(aPMTip)
         endif
         IF TSE2->E2_TIPO $"NDF/PA "
            aPMTip[vpos][2]:= aPMTip[vpos][2]+(valtmpx*-1)
            aadd(acompos,{Tse2->e2_NUM, Tse2->e2_parcela, Tse2->e2_fornece, VALTMPX*-1,0, Tse2->e2_vencrea, TSE2->E2_NOMFOR})
         ELSE
            aPMTip[vpos][2]:= aPMTip[vpos][2]+valtmpx
            aadd(acompos,{Tse2->e2_NUM, Tse2->e2_parcela, Tse2->e2_fornece, VALTMPX,0,Tse2->e2_vencrea, TSE2->E2_NOMFOR})
         ENDIF
      ENDIF
      dbselectarea("TSE2")
      dbskip()
   Enddo
   TSE2->(DbCloseArea())
   //asort(acompos,,,{|x,y|x[1]<y[1]})
   fimp:=time()
   //==============================================================FIM DA COLETA
   cabec1:=cabec1+"     Inicio : "+hInicio+" Fim : "+time()
   cabec2:=" R("+inir+"->"+fimr+") P("+inip+"->"+fimp+")"
   Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
   _nTotal := 0
   aadd(aImprime,"(100) Saldo em Carteira em "+dtoc(dmvpar02-1)+"......R$ "+Transform(nCarteira,"@E 999,999,999,999.99"))
   _nTotal += nCarteira
   For _i := 1 to len(aTipos)
      If aTipos[_i,2] > 0
         aadd(aImprime,"(+) "+aTipos[_i,1]+"..................................R$ "+Transform(aTipos[_i,2],"@E 999,999,999,999.99"))
         _nTotal += aTipos[_i,2]
      Endif
   Next _i
   aadd(aImprime,"(-) Baixas Carteira......................R$ "+Transform(nBxCart,"@E 999,999,999,999.99"))
   _nTotal -= nBxCart
   aadd(aImprime,"(-) Valor Transferido p/Cobrança.........R$ "+Transform(nTransferido,"@E 999,999,999,999.99"))
   _nTotal -= nTransferido
   aadd(aImprime,"(-) Baixado por Compensação CEC .........R$ "+Transform(nCompensa,"@E 999,999,999,999.99"))
   _nTotal -= nCompensa
   aadd(aImprime,"    Descontos Concedidos.................R$ "+Transform(nDcCart,"@E 999,999,999,999.99"))
   _nTotal -= nDcCart
   aadd(aImprime,"    Juros Recebidos......................R$ "+Transform(nJrCart,"@E 999,999,999,999.99"))
   _nTotal += nJrCart
   aadd(aImprime,"(=) Total em Carteira em "+dtoc(dmvpar02)+"........R$ "+Transform(_nTotal,"@E 999,999,999,999.99"))
   aadd(aImprime," ")
   _nTotGer := _nTotal
   _nTotal := 0
   aadd(aImprime,"(xxx) Saldo em Cobrança em "+dtoc(dmvpar02-1)+"......R$ "+Transform(nCobranca,"@E 999,999,999,999.99"))
   _nTotal+= nCobranca
   aadd(aImprime,"(+) Valor Posto em Cobrança..............R$ "+Transform(nTransferido,"@E 999,999,999,999.99"))
   _nTotal+= nTransferido
   aadd(aImprime,"(-) Baixas Cobrança......................R$ "+Transform(nBxCobr,"@E 999,999,999,999.99"))
   _nTotal -= nBxCobr
   aadd(aImprime,"    Descontos Concedidos.................R$ "+Transform(nDcCobr,"@E 999,999,999,999.99"))
   _nTotal -= nDcCobr
   aadd(aImprime,"    Juros Recebidos......................R$ "+Transform(nJrCobr,"@E 999,999,999,999.99"))
   _nTotal += nJrCobr
   aadd(aImprime,"(=) Total em Cobrança em "+dtoc(dmvpar02)+"........R$ "+Transform(_nTotal,"@E 999,999,999,999.99"))
   aadd(aImprime," ")
   _nTotGer += _nTotal
   aadd(aImprime,"Carteira+Cobrança em "+dtoc(dmvpar02)+"............R$ "+Transform(_nTotGer,"@E 999,999,999,999.99"))
   aadd(aImprime,"(+) Aplic Fin de Prazo Fixo..............R$ "+Transform(nmvpar03,"@E 999,999,999,999.99"))
   aadd(aImprime,"(+) Aplic Fin Diaria.....................R$ "+Transform(nmvpar04,"@E 999,999,999,999.99"))
   aadd(aImprime,"(+) Rendim. Aplic. Dia Ant...............R$ "+Transform(nmvpar05,"@E 999,999,999,999.99"))
   aadd(aImprime,"(+) Saldo Bancario.......................R$ "+Transform(nmvpar06,"@E 999,999,999,999.99"))
   aadd(aImprime,"(+) Cheques a Receber....................R$ "+Transform(nmvpar07,"@E 999,999,999,999.99"))
   aadd(aImprime,"(+) Cheques a Receber Devolv.............R$ "+Transform(nmvpar08,"@E 999,999,999,999.99"))
   aadd(aImprime,"(+) Fretes Pagos Antecipad...............R$ "+Transform(nmvpar10,"@E 999,999,999,999.99"))
   aadd(aImprime,"(-) Cheques Devolvidos...................R$ "+Transform(nmvpar11,"@E 999,999,999,999.99"))
   aadd(aImprime,"(-) Adiantamentos de Clientes............R$ "+Transform(nmvpar12,"@E 999,999,999,999.99"))
   aadd(aImprime,"(-) Deb. Encargos s/Desc. Dupl...........R$ "+Transform(nmvpar13,"@E 999,999,999,999.99"))
   aadd(aImprime,"    Despesas Bancarias...................R$ "+Transform(nmvpar09,"@E 999,999,999,999.99"))
   _nTotGer := _nTotGer + nmvpar03 + nmvpar04 + nmvpar05 + nmvpar06 + nmvpar07 + nmvpar08 + nmvpar10 - nmvpar11 - nmvpar12 - nmvpar13
   aadd(aImprime,"Total das Disponibilidades...............R$ "+Transform(_nTotGer,"@E 999,999,999,999.99"))
   aadd(aImprime," ")
   aadd(aImprime,"Total das Obrigaçoes.....................R$ "+Transform(nTotObrig,"@E 999,999,999,999.99"))
   //-------------------------------------------------------------
   if lmvpar26
      for x:=1 to len(aPMTip)
         aadd(aImprime,"    Tipo "+aPMTip[x][1]+"......R$ "+Transform(aPMTip[x][2],"@E 999,999,999,999.99"))
      next
   endif
   //-------------------------------------------------------------
   aadd(aImprime," ")
   aadd(aImprime,"Observações:")
   aadd(aImprime,"Recebimentos Antecipados.................R$ "+Transform(nRecAnt,"@E 999,999,999,999.99"))
   aadd(aImprime,"Valor dos Estoques.......................R$ "+Transform(nmvpar14,"@E 999,999,999,999.99"))
   aadd(aImprime,"Total Fretes Retorno.....................R$ "+Transform(nmvpar15,"@E 999,999,999,999.99"))
   aadd(aImprime,"Caixa....................................R$ "+Transform(nmvpar16,"@E 999,999,999,999.99"))
   aadd(aImprime,"Total....................................R$ "+Transform(nmvpar17,"@E 999,999,999,999.99"))
   //aadd(aImprime,cmvpar18)
   //aadd(aImprime,cmvpar19)
   //aadd(aImprime,cmvpar20)
   //aadd(aImprime,cmvpar21)
   //aadd(aImprime,cmvpar22)
   //aadd(aImprime,cmvpar23)
   //aadd(aImprime,cmvpar24)
   //aadd(aImprime,cmvpar25)
   for i:=1 to mlcount(cobservs,62)
      aadd(aImprime,alltrim(memoline(cobservs,62,i)))
   next
   //==============================================================IMPRESSAO DOS DADOS
   _l:=9
   for _i:=1 to len(aImprime)
      @@ _l,01 PSAY aImprime[_i]
      _l++
      if _l>55
         _l:=9
         Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
      endif
   next
   //-------------------------------------------------------------
   IF LEN(ADIFEREN)>0 .and. lmvpar28
      cabec2:="Diferenças entre E2 e E5 em : "+dtoc(dmvpar02)
      Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
      _L:=9
      FOR _I:=1 TO LEN(ADIFEREN)
         if _l==9
            @@ 09,01 PSAY "Titulo       Fornec  Emissao   Baixa     Valor       Saldo E2    Saldo E5"
            @@ 10,01 PSAY "-------------------------------------------------------------------------"
            _l:=11
         endif
         @@ _L,01 PSAY ADIFEREN[_I][1]+"-"+ADIFEREN[_I][2]+"  "+ADIFEREN[_I][3]
         @@ _L,22 PSAY ADIFEREN[_I][4]
         @@ _L,32 PSAY ADIFEREN[_I][5]
         @@ _L,42 PSAY ADIFEREN[_I][6] PICTURE "@e 999,999.99"
         @@ _L,54 PSAY ADIFEREN[_I][7] PICTURE "@e 999,999.99"
         @@ _L,66 PSAY ADIFEREN[_I][8] PICTURE "@e 999,999.99"
         _L++
         if _l>55
            _l:=9
            Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
         endif
      NEXT
   ENDIF
   //-------------------------------------------------------------
   if lmvpar27
      xac:=0
      cabec2:="Composicao do Conta a Pagar em : "+dtoc(Dmvpar02)
      Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
      _L:=9
      FOR _I:=1 TO LEN(acompos)
         if _l==9
            @@ 09,00 PSAY "Titulo        Fornec Nome                  Vencim    Saldo         Acumulado"
            @@ 10,00 PSAY "----------------------------------------------------------------------------"
            _l:=11
         endif
         //          1         2         3         4         5         6         7
         //01234567890123456789012345678901234567890123456789012345678901234567890123456789
         //Titulo        Fornec Nome                  Vencim    Saldo         Acumulado"
         //123456789-12  123456 12345678901234567890  88/88/88  999,999.99  999,999,999.99
         xac:=xac+acompos[_I][4]
         @@ _L,00 PSAY acompos[_i][1]+"-"+acompos[_i][2]
         @@ _l,14 psay acompos[_i][3]+" "+ACOMPOS[_I][7]
         @@ _l,43 PSAY STOD(ACOMPOS[_I][6])
         @@ _L,53 PSAY acompos[_I][4] PICTURE "@e 999,999.99"
         @@ _L,65 PSAY xac PICTURE "@e 999,999,999.99"
         _L++
         if _l>55
            _l:=9
            Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
         endif
      NEXt
   endif
   //-------------------------------------------------------------
   if lmvpar29
      cabec2:="Relatorios Para Contra Prova."
      Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
      @@ 009,10 PSAY "Faturamento = FINR130 = Posicao dos Titulos a Receber
      @@ 010,10 PSAY " Cliente TODOS ; Prefixo TODOS; Titulo TODOS; Banco TODOS; Vencimento 01/01/01 a 31/12/20"
      @@ 011,10 PSAY " Natureza TODAS; Emissão "+dtoc(dmvpar02)+" a "+dtoc(dmvpar02)+"; Moeda 1; Provisorios NAO; Converte P/VENCIMENTO"
      @@ 012,10 PSAY " Tit.Descont NAO; Saldo Retr SIM; Adiant NAO; Data Contabil 01/01/01 a 31/12/20; Abatimentos LISTAR; Fluxo NAO;"
      @@ 013,10 PSAY " Database "+dtoc(dmvpar02)+"; Saldo por DIGITACAO; Emiss.Futura NAO; Converte TAXA DIA; Considera VENC REAL."
      @@ 015,10 PSAY "Juros Recebidos e Baixas = FINR190 = Relacao dos Titulos Recebidos"
      @@ 016,10 PSAY " Data Baixa de "+dtoc(dmvpar02)+" a "+dtoc(dmvpar02)+"; Data Digitacao 01/01/01 a 31/12/20; Historico DA BAIXA"
      @@ 017,10 PSAY " Baixas TODAS; ConsMovFin NAO; NCC Compensados SIM; Vencimento de 01/01/01 a 31/12/20; Adiantamentos SIM; Carteira SIM"
      @@ 018,10 PSAY " Aglutinado AMBOS; Nat Aglut SIM; Filtra Nat PADRAO"
      @@ 020,10 PSAY "Valor Transf. p/Cobranca = FINR170 = Emissao de Borderos"
      @@ 021,10 PSAY " Bordero Inicial e Final -> consulte financeiro."
      @@ 023,10 PSAY "Total das Obrigacoes = FINR150 = Posicao dos Titulos a Pagar"
      @@ 024,10 PSAY " Provisorios = NAO; Converte Venc PELO VENCTO; Saldo Retroativo SIM; Adiantam NAO; Fluxo NAO; Database "+dtoc(dmvpar02)
      @@ 025,10 PSAY " Saldo por DATA DIGITACAO; Taxa CONTRATADA; Emissao Futura NAO"
      @@ 027,10 PSAY "Saldo a Receber = FINR130 = Posicao dos Titulos a Receber
      @@ 028,10 PSAY " Cliente TODOS ; Prefixo TODOS; Titulo TODOS; Banco TODOS; Vencimento 01/01/01 a 31/12/20"
      @@ 029,10 PSAY " Natureza TODAS; Emissão 01/01/01 a 31/12/20; Moeda 1; Provisorios NAO; Converte P/VENCIMENTO"
      @@ 030,10 PSAY " Tit.Descont NAO; Saldo Retr SIM; Adiant NAO; Data Contabil 01/01/01 a 31/12/20; Abatimentos LISTAR; Fluxo NAO;"
      @@ 031,10 PSAY " Database "+dtoc(dmvpar02)+"; Saldo por DIGITACAO; Emiss.Futura NAO; Converte TAXA DIA; Considera VENC REAL."
   endif
   //-------------------------------------------------------------
   if lmvpar30
      cabec2:="Detalhamento das Baixas."
      nlin:=80
      vDetBxCar:=0
      for e:=1 to len(aDetBxCar)
         if nlin>56
            Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
            nlin:=9
            @nlin,10 psay "B A I X A S   C A R T E I R A"
            nlin+=1
            @nlin,10 psay "PFX  NUMERO         TP   COD.CLIENTE"
            nlin+=1
         endif
         @nlin,10 psay aDetBxCar[e][1]
         @nlin,60 psay aDetBxCar[e][2] picture "@E 999,999.99"
         vDetBxCar+=aDetBxCar[e][2]
         nlin+=1
      next
      @nlin,10 psay "TOTAL DE BAIXAS CARTEIRA =>"
      @nlin,60 psay vDetBxCar picture "@E 999,999.99"
      NLIN:=80
      vDetBxCob:=0
      for e:=1 to len(aDetBxCob)
         if nlin>56
            Cabec(Titulo,cabec1,cabec2,wnrel,Tamanho)
            nlin:=9
            @nlin,10 psay "B A I X A S   C O B R A N Ç A"
            nlin+=1
            @nlin,10 psay "PFX  NUMERO         TP   COD.CLIENTE"
            nlin+=1
         endif
         @nlin,10 psay aDetBxCob[e][1]
         @nlin,60 psay aDetBxCob[e][2] picture "@E 999,999.99"
         vDetBxCob+=aDetBxCob[e][2]
         nlin+=1
      next
      @nlin,10 psay "TOTAL DE BAIXAS COBRANÇA =>"
      @nlin,60 psay vDetBxCob picture "@E 999,999.99"
   endif
   //-------------------------------------------------------------
   SET DEVICE TO SCREEN
   If aReturn[5]==1
      dbCommitAll()
      SET PRINTER TO
      OurSpool(wnrel)
   Endif
   MS_FLUSH()
Return
//------------------------------------------------------------------------------//
Static Function VerBaixas(cChave,pTipo)
   //=====================================================//
   //NOMEAR: HFINR002.PRW
   //NOMEFU: VERBAIXAS
   //INICIO:
   //APL001:
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   dbselectarea("SE5")   //AKI
   If SE5->(DbSeek(cChave))
      Do While !SE5->(eof()) .and. xFilial("SE5")+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA == cChave
         If SE5->E5_RECPAG == "R" .and. SE5->E5_SITUACA <> "C" .and. (SE5->E5_MOTBX == "NOR" .or. SE5->E5_MOTBX == "DEB") .and. ;
            SE5->E5_TIPO <> "RA"  .and. SE5->E5_TIPO <> "NCC" .and. SE5->E5_DTDISPO == dmvpar02
            If SE5->E5_TIPODOC == "BA" .or. SE5->E5_TIPODOC == "VL"
               If pTipo == 1
                  nBxCart += SE5->E5_VALOR
                  aadd(aDetBxCar,{SE5->E5_PREFIXO+"  "+SE5->E5_NUMERO+"  "+SE5->E5_PARCELA+"  "+SE5->E5_TIPO+"  "+SE5->E5_CLIFOR,SE5->E5_VALOR})
               Else
                  nBxCobr += SE5->E5_VALOR
                  aadd(aDetBxCob,{SE5->E5_PREFIXO+"  "+SE5->E5_NUMERO+"  "+SE5->E5_PARCELA+"  "+SE5->E5_TIPO+"  "+SE5->E5_CLIFOR,SE5->E5_VALOR})
               Endif
               nbaixado+=SE5->E5_VALOR
            Endif
            If  SE5->E5_TIPODOC == "DC"
               If pTipo == 1
                  nDcCart += SE5->E5_VALOR
               Else
                  nDcCobr += SE5->E5_VALOR
               Endif
            Endif
            If SE5->E5_TIPODOC == "JR" .or. SE5->E5_TIPODOC == "MT"
               if ptipo==1
                  nJrCart += SE5->E5_VALOR
               else
                  nJrCobr += SE5->E5_VALOR
               endif
            Endif
         ElseIf SE5->E5_RECPAG == "R" .and. SE5->E5_TIPODOC == "BA" .and. SE5->E5_DTDISPO == dmvpar02 .and. SE5->E5_MOTBX$"CEC,CMP"
            // 09/07/12 - machado - para tratar compensação entre carteiras.
            nCompensa+=SE5->E5_VALOR
         ElseIf SE5->E5_RECPAG == "P" .and. SE5->E5_TIPODOC == "ES" .and. SE5->E5_DTDISPO == dmvpar02
            If pTipo == 1
               nBxCart -= SE5->E5_VALOR
            Else
               nBxCobr -= SE5->E5_VALOR
            Endif
         Endif
         SE5->(DbSkip())
      Enddo
   Endif
Return
//********************************************************************************************
static function id(pchave)
   static minhachave
   if minhachave==NIL
      minhachave:=""
   endif
   if pchave<>minhachave
      @nlin,00 psay pchave
      minhachave:=pchave
   endif
return
//********************************************************************************************
STATIC FUNCTION HTST(pFilial, pPrx, pDoc, Ppar, pCli, pDat, pVlr, pAcre)
   cQuery:="SELECT SUM(E5_VALOR-E5_VLJUROS+E5_VLDESCO+E5_VLDECRE-E5_VLMULTA) AS VALOR FROM SE5010 WHERE D_E_L_E_T_=' ' AND E5_FILIAL='"+PFILIAL+"'"
   cQuery+=" AND E5_PREFIXO='"+PPRX+"' AND E5_NUMERO='"+PDOC+"' AND E5_PARCELA='"+PPAR+"' AND E5_SITUACA=' '"
   cQuery+=" AND E5_CLIFOR='"+PCLI+"' AND (E5_TIPODOC='BA' OR E5_TIPODOC='VL' OR E5_TIPODOC='CP')"
   if empty(tse1->e1_numbor)
      cQuery+=" AND E5_DATA<='"+DTOS(PDAT)+"'"
   else
      cQuery+=" AND E5_DTDISPO<='"+DTOS(PDAT)+"'"
   endif
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"HTST1",.T.,.T.)
   DbGoTop()
   if pAcre==NIL
      pAcre:=0
   endif
   HTSTR:=pVlr+pAcre
   HTSTR:=HTSTR-HTST1->VALOR
   // verifica estornos 23/10/12
   cQuery:="SELECT SUM(E5_VALOR) AS VALOR FROM SE5010 WHERE D_E_L_E_T_=' ' AND E5_FILIAL='"+PFILIAL+"'"
   cQuery+=" AND E5_PREFIXO='"+PPRX+"' AND E5_NUMERO='"+PDOC+"' AND E5_PARCELA='"+PPAR+"' AND E5_SITUACA=' '"
   cQuery+=" AND E5_CLIFOR='"+PCLI+"' AND E5_TIPODOC='ES'"
   if empty(tse1->e1_numbor)
      cQuery+=" AND E5_DATA<='"+DTOS(PDAT)+"'"
   else
      cQuery+=" AND E5_DTDISPO<='"+DTOS(PDAT)+"'"
   endif
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"HTST2",.T.,.T.)
   DbGoTop()
   HTSTR:=HTSTR+HTST2->VALOR
   dbselectarea("HTST2")
   DBCLOSEAREA()
   dbselectarea("HTST1")
   DBCLOSEAREA()
RETURN HTSTR
//********************************************************************************************
