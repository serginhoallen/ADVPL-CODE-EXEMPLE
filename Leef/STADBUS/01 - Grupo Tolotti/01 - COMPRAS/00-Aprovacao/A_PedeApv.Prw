#include "Protheus.ch"
#include "RwMake.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

User function ShowDest(cC7Filial, cC7Num)  //Interface para pedido de aprovação
   Local nI       :=0
   Local chvmmo   :=NIL
   local aEmailOrg:={}
   Private oDlg
   Private oxSay1
   Private oGetObs
   Private oxBtnConf1
   Private cGetObs := ""
   //
   dbselectarea("SC7")
   dbsetorder(1)
   dbseek(cC7Filial, cC7Num)
   if !empty(sc7->c7_codobs)
      chvmmo:=sc7->c7_codobs
      cGetObs:=MSMM(chvmmo,,,,3,,,"SC7","C7_CODOBS")  //memo
   endif
   //
   aEmailOrg:=u_lstApvs(sc7->c7_filial, sc7->c7_num)
   if len(aEmailOrg)==0
      alert("Nao existe Aprovação pendente para Este Pedido")
	  return
   endif
   //
   SetPrvt("oxDlg1","oxSay1","oxSay2","oxSay3","oxSay4","oxSay5","oxSay6","oxMget1","oxBtn1","oxBtn2","oxBtn3","oxPanel1")
   SetPrvt("oxSay8")
   oxSay1txt:="Pedido : "+sc7->c7_num
   oxSay2txt:="Fornecedor : "+sc7->c7_fornece+"/"+sc7->c7_loja+"-"+posicione("SA2",1,Xfilial("SA2")+sc7->c7_fornece+sc7->c7_loja,"A2_NOME")
   oxDlg1  := MSDialog():New( 092,232,535,978,"Complementos Para Aprovação 20/04/20"+sc7->c7_num,,,.F.,,,,,,.T.,,,.T. )
   oxPanel1:= TPanel():New( 004,004,"",oxDlg1,,.F.,.F.,,,216,040,.T.,.F. )
   oxGrp1  := TGroup():New( 004,228,188,360,"Anexos",oxDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oxLbox1 := TListBox():New( 012,232,,,124,172,,oxGrp1,,CLR_BLACK,CLR_WHITE,.T.,,,,"",,,,,,, )
   oxSay1  := TSay():New( 008,012,{||oxSay1txt},oxPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
   oxSay2  := TSay():New( 024,012,{||oxSay2txt},oxPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
   oxSay3  := TSay():New( 048,008,{||"Os emails abaixo receberao a mensagem de aprovacao do pedido de acordo o nivel,"},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
   oxSay4  := TSay():New( 056,008,{||"caso necessario insira abaixo alguma observacao adicional para a mensagem."},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
   oxSay5  := TSay():New( 072,008,{||""},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
   oxSay6  := TSay():New( 080,008,{||""},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
   oxSay7  := TSay():New( 088,008,{||""},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,208,008)
   oxSay8  := TSay():New( 104,008,{||"Observação:"},oxDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
   oxMget1 := TMultiGet():New( 112,008,{|u| If(PCount()>0,cGetObs:=u,cGetObs)},oxDlg1,212,076,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.F.,,,.F.,,  )
   oxBtn1  := TButton():New( 196,008,"Conhecimento",oxDlg1,{||CALLMSDOC()},037,012,,,,.T.,,"",,,,.F. )
   oxBtn2  := TButton():New( 196,156,"Anexar"  ,oxDlg1,{||u_IncAnx(SC7->C7_FILIAL,sc7->c7_num),AtuLbox1(sc7->c7_filial+sc7->c7_num+"0001") },037,012,,,,.T.,,"",,,,.F. )
   oxBtn3  := TButton():New( 196,276,"Enviar"  ,oxDlg1,{||SlvMemo(cGetObs, chvmmo), Processa({|| u_SndToApr(oGetObs,aEmailOrg, sc7->c7_filial, SC7->C7_num), oxDlg1:End() },;
   "Aguarde!", "Enviando email para o aprovador",.F.)},037,012,,,,.T.,,"",,,,.F. )
   AtuLbox1(sc7->c7_filial+sc7->c7_num+"0001")  /// atualiza o listbox
   if len(aEmailOrg) >= 1
      oxSay5:SetText(aEmailOrg[1][1])
   endIf
   if len(aEmailOrg) >= 2
      oxSay6:SetText(aEmailOrg[2][1])
   endIf
   if len(aEmailOrg) >= 3
      oxSay7:SetText(aEmailOrg[3][1])
   endIf
   oxDlg1:Activate(,,,.T.)
Return
//************************************************
static function callmsdoc  // posiciona no primeiro registro de sc7 antes de chamar o conhecimento.
   MsDocument("SC7", sc7->(Recno()),2)
return
//************************************************
static function atulbox1(chave)  // atualiza listbox com arquivos anexados para aprovação
   local items:={}
   local lbxarea:=getarea()
   local qry
   qry:="SELECT AC9_CODOBJ, ACB_OBJETO "+CRLF
   qry+=" FROM "+RETSQLNAME("AC9")+" AC9 "+CRLF
   qry+=" INNER JOIN "+RETSQLNAME("ACB")+" ACB ON (AC9_FILIAL=ACB_FILIAL AND AC9_CODOBJ=ACB_CODOBJ AND ACB.D_E_L_E_T_=' ')"+CRLF
   qry+=" WHERE AC9_FILENT='"+SC7->C7_FILIAL+"' AND AC9_ENTIDA='SC7'"+CRLF
   qry+=" AND AC9_CODENT='"+chave+"'AND AC9.D_E_L_E_T_=' '"+CRLF
   //MEMOWRITE("C:\TEMP\CHAVE.TXT", QRY)
   TCQUERY Qry NEW ALIAS 'XAC9'
   dbgotop()
   do while !eof()
      aadd(items, alltrim(xac9->acb_objeto))
      dbskip()
   enddo
   dbselectarea("XAC9")
   dbclosearea()
   oxLbox1:SetArray(ITEMS)
   restarea(lbxarea)
return .t.
//************************************************
static function SlvMemo(pmm, chvmmo) //  salva OBS para aprovação
   local qry
   chvmmo:=MSMM(chvmmo,,,pmm,1,,,"SC7","C7_CODOBS")  //GRAVA/ALTERA UM MEMO
   // atualiza SC7
   qry:="UPDATE "+RETSQLNAME("SC7")+" SET C7_CODOBS='"+chvmmo+"' WHERE C7_FILIAL='"+SC7->C7_FILIAL+"'"
   qry+=" AND C7_NUM='"+SC7->C7_NUM+"'"
   TCSQLExec (Qry)
return .t.
//**************************************************
