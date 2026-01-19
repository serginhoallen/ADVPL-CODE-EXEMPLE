//{HT} ================================================================================
//{HT} 000012 = User Function CONF23()
//{HT} 000042 = User Function AjVenc
//{HT} 000078 = Static Function MHoBrw1()
//{HT} 000109 = Static Function MCoBrw1()
//{HT} 000128 = user function datainc
//{HT} 000148 = User Function HtAjuFin
//{HT} 000210 = static function buscatit
//{HT} 000228 = static function grava
//{HT} ================================================================================
#INCLUDE "Protheus.ch"
User Function CONF23()
   //=====================================================//
   //NOMEAR: CONF23.PRW
   //NOMEFU: CONF23()
   //INICIO: 03/19/08
   //APL001: Define o Codigo de barra nos pagamentos via cnab
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cRet    := ""
   Local cCodBar := AllTrim( SE2->E2_NBANCO  )
   //Se o tamanho do codigo de barra for maior que 44 , é Digitado.....entao possui 47 posicoes...
   If Len( cCodBar ) > 44
      cRet := Substr( cCodBar , 1 , 4 )   //Banco + Moeda              4
      cRet += Substr( cCodBar , 33, 1 )   //DV do Codigo de Barra      1
      cRet += Substr( cCodBar , 34, 4 )   //Fator de Vencimento        4
      cRet += Substr( cCodBar , 38, 10)   //Valor                     10
      cRet += Substr( cCodBar , 5 , 5 )   //Campo Livre                5
      cRet += Substr( cCodBar , 11, 10)   //Campo Livre               10
      cRet += Substr( cCodBar , 22, 10)   //Campo Livre               10
      // TOTAL =>   44
   Else
      // Codigo de Barra pelo Leitor 44 posicoes
      cRet := cCodBar
   EndIf
Return( cRet )
//***********************************************************
User Function AjVenc
   //=====================================================//
   //NOMEAR: PR_CONF23.PRW
   //NOMEFU: AJVENC
   //INICIO: 18/10/11
   //APL001: ajusta vencimentos no contas a receber
   //CHM001: Menu Principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   //Local nOpc := GD_INSERT+GD_DELETE+GD_UPDATE
   Local nOpc := GD_UPDATE
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private noBrw1  := 0
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oBrw1","oGet1","oGet2","oGet3","oBtn1","oBtn2","oGet4")
   dbselectarea("SE1")
   dbsetorder(1)
   dbgotop()
   oDlg1      := MSDialog():New( 154,353,596,862,"Ajuste de Vencimentos-AJVENC",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 008,008,{||"Cliente"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 024,008,{||"Documento"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 024,116,{||"Prefixo"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   MHoBrw1()
   MCoBrw1()
   oBrw1      := MsNewGetDados():New(040,008,184,248,nOpc,'LinhaOk()','TudoOk()','',{"E1_VENCTO", "E1_VENCREA"} ,0,99,'FieldOk()','','DelOk()',oDlg1,aHoBrw1,aCoBrw1 )
   oGet1      := TGet():New( 008,040,,oDlg1,032,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA1","",,)
   oGet2      := TGet():New( 024,040,,oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SE1","",,)
   oGet3      := TGet():New( 024,148,,oDlg1,024,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)
   oBtn1      := TButton():New( 196,052,"Grava",oDlg1,,037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 196,148,"Sai",oDlg1,,037,012,,,,.T.,,"",,,,.F. )
   oGet4      := TGet():New( 008,092,,oDlg1,156,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)
   oDlg1:Activate(,,,.T.)
Return
Static Function MHoBrw1()
   //=====================================================//
   //NOMEAR: PR_CONF23.PRW
   //NOMEFU: MHoBrw1
   //INICIO: 18/10/11
   //APL001: Monta aHeader da MsNewGetDados para o Alias: SE1
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   DbSelectArea("SX3")
   DbSetOrder(1)
   DbSeek("SE1")
   While !Eof() .and. SX3->X3_ARQUIVO == "SE1"
      If X3Uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
         noBrw1++
         Aadd(aHoBrw1,{Trim(X3Titulo()),;
         SX3->X3_CAMPO,;
         SX3->X3_PICTURE,;
         SX3->X3_TAMANHO,;
         SX3->X3_DECIMAL,;
         "",;
         "",;
         SX3->X3_TIPO,;
         "",;
         "" } )
      EndIf
      DbSkip()
   End
Return
Static Function MCoBrw1()
   //=====================================================//
   //NOMEAR: PR_CONF23.PRW
   //NOMEFU: MCoBrw1()
   //INICIO: 18/10/11
   //APL001: Monta aCols da MsNewGetDados para o Alias: SE1
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local aAux := {}
   Aadd(aCoBrw1,Array(noBrw1+1))
   For nI := 1 To noBrw1
      aCoBrw1[1][nI] := CriaVar(aHoBrw1[nI][2])
   Next
   aCoBrw1[1][noBrw1+1] := .F.
Return
///**************************************************************/
user function datainc
   //=====================================================//
   //NOMEAR: PR_CONF23.PRW
   //NOMEFU: datainc
   //INICIO: 03/04/14
   //APL001: popula e2_datainc que tenham ficado vazios
   //CHM001: F580ADDB, MTA103MNU
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   local dtiarea:=getarea()
   local dtiqry := "UPDATE SE2010"
   dtiqry += " SET E2_DATAINC='"+dtos(dDataBase)+"'"
   dtiqry += " WHERE E2_DATAINC=''"
   TcSqlExec(dtiqry)
   restarea(dtiarea)
return
///**************************************************************/
User Function HtAjuFin
   //=====================================================//
   //NOMEAR: PR_CONF23.PRW
   //NOMEFU: ajufin
   //INICIO: 06/01/2017
   //APL001: permite que modifique valor e vencimento de titulos impagos e não liberados
   //CHM001: menu principal
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cFornece   := Space(6)
   Private cNomFor    := Space(30)
   Private cNum       := Space(9)
   Private dOldVen    := CtoD(" ")
   Private coldHis  := Space(50)
   Private cnewHis  := Space(50)
   Private cParcela   := Space(2)
   Private cPrefixo   := Space(3)
   Private cSitFin    := Space(8)
   Private cSitLib    := Space(8)
   Private dNewVen    := CtoD(" ")
   Private nNewVal    := 0
   Private nOldVal    := 0
   SetPrvt("oDlg1","oPanel1")
   SetPrvt("oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oSay8","oSay9","oSay10","oSay11","oSay12")
   SetPrvt("oGet1","oGet2","oGet3","oGet4","oGet5","oGet6","oGet7","oGet8","oGet9","oGet10","oGet11","oGet12","oGet13")
   SetPrvt("btnBusca","btnGrava","btnFecha")
   oDlg1      := MSDialog():New( 092,232,404,734,"Ajuste de Titulo A Pagar-HTAJUFIN",,,.F.,,,,,,.T.,,,.T. )
   oPanel1    := TPanel():New( 004,004,"Ajuste de Vencimento e Valor de Titulos A Pagar",oDlg1,,.F.,.F.,,,240,020,.T.,.F. )
   oGrp1      := TGroup():New( 056,008,102,240,"Situação",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1      := TSay():New( 032,008,{||"Fornecedor"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 044,008,{||"Numero"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,024,008)
   oSay3      := TSay():New( 044,093,{||"Parcela"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
   oSay4      := TSay():New( 044,156,{||"Prefixo"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
   oSay5      := TSay():New( 064,016,{||"Vencimento"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay6      := TSay():New( 076,016,{||"Valor"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay7      := TSay():New( 064,128,{||"Liberação"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay8      := TSay():New( 076,128,{||"Financeiro"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay9      := TSay():New( 088,016,{||"Historico"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay10     := TSay():New( 115,012,{||"Novo Vencim"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay11     := TSay():New( 127,012,{||"Novo Valor"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay12     := TSay():New( 139,012,{||"Novo Historico"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oGet1      := TGet():New( 032,040,{|u| If(PCount()>0,cFornece:=u,cFornece)},oDlg1,040,008,'@!',{||cNomFor:=SA2->A2_NOME},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA2","cFornece",,)
   oGet2      := TGet():New( 032,096,{|u| If(PCount()>0,cNomFor:=u,cNomFor)},oDlg1,144,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNomFor",,)
   oGet3      := TGet():New( 044,040,{|u| If(PCount()>0,cNum:=u,cNum)},oDlg1,040,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SE2HT","cNum",,)
   oGet4      := TGet():New( 044,121,{|u| If(PCount()>0,cParcela:=u,cParcela)},oDlg1,016,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cParcela",,)
   oGet5      := TGet():New( 044,180,{|u| If(PCount()>0,cPrefixo:=u,cPrefixo)},oDlg1,016,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cPrefixo",,)
   btnBusca   := TButton():New( 044,216,"Busca",oDlg1,{||BUSCATIT()},024,012,,,,.T.,,"",,,,.F. )
   oGet6      := TGet():New( 064,052,{|u| If(PCount()>0,dOldVen:=u,dOldVen)},oGrp1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","dOldVen",,)
   oGet7      := TGet():New( 076,052,{|u| If(PCount()>0,nOldVal:=u,nOldVal)},oGrp1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nOldVal",,)
   oGet8      := TGet():New( 064,160,{|u| If(PCount()>0,cSitLib:=u,cSitLib)},oGrp1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cSitLib",,)
   oGet9      := TGet():New( 076,160,{|u| If(PCount()>0,cSitFin:=u,cSitFin)},oGrp1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cSitFin",,)
   oGet10     := TGet():New( 088,052,{|u| If(PCount()>0,coldHis:=u,coldHis)},oDlg1,180,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cOldHis",,)
   oGet11     := TGet():New( 115,060,{|u| If(PCount()>0,dNewVen:=u,dNewVen)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dNewVen",,)
   oGet12     := TGet():New( 127,060,{|u| If(PCount()>0,nNewVal:=u,nNewVal)},oDlg1,060,008,'@E 999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nNewVal",,)
   oGet13     := TGet():New( 139,060,{|u| If(PCount()>0,cNewHis:=u,cNewHis)},oDlg1,180,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cNewHis",,)
   btnGrava   := TButton():New( 110,136,"Grava",oDlg1,{||GRAVA()},037,024,,,,.T.,,"",,,,.F. )
   btnFecha   := TButton():New( 110,200,"Fecha",oDlg1,{||oDlg1:End()},037,024,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
Return
static function buscatit
   dbselectarea("SE2")
   dbsetorder(6)  // filial+fornece+loja+prefixo+num+parcela
   dbseek(xFilial("SE2")+cFornece+sa2->a2_loja+cPrefixo+cNum+cParcela)
   if !found()
      alert("Titulo não localizado !")
      return .t.
   endif
   cNomFor:=SA2->A2_NOME
   dOldVen:=SE2->E2_VENCTO
   nOldVal:=SE2->E2_VALOR
   cOldHis:=SE2->E2_HIST
   cSitLib:=if(empty(SE2->E2_USUALIB), "Aguarda Lib","Lib "+SE2->E2_USUALIB)
   cSitFin:=if(SE2->E2_SALDO<SE2->E2_VALOR,"Baixado","Aberto")
   dNewVen:=dOldVen
   nNewVal:=nOldVal
   cNewHis:=cOldHis
return .t.
static function grava
   if cSitLib<>"Aguarda Lib" .or. cSitFin<>"Aberto"
      alert("Titulo Baixado ou Liberado não pode ser alterado !")
      return .t.
   endif
   reclock("SE2",.f.)
   SE2->E2_VENCTO :=dNewVen
   SE2->E2_VENCREA:=dNewVen
   SE2->E2_VALOR  :=nNewVal
   SE2->E2_SALDO  :=nNewVal
   SE2->E2_VLCRUZ :=nNewVal
   SE2->E2_HIST :=cNewHis
   msunlock()
   alert("O Titulo foi alterado !")
   cFornece := Space(6)
   cNomFor  := Space(30)
   cNum     := Space(9)
   dOldVen  := CtoD(" ")
   cOldHis := space(50)
   cNewHis := space(50)
   cParcela := Space(2)
   cPrefixo := Space(3)
   cSitFin  := Space(8)
   cSitLib  := Space(8)
   dNewVen  := CtoD(" ")
   nNewVal  := 0
   nOldVal  := 0
return .t.
///**************************************************************/
