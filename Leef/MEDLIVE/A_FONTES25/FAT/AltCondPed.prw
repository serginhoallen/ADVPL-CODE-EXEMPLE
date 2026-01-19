#Include "Protheus.ch"
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOPCONN.CH'
// ---------------------------------
// altera condição de pagamento do pedido mesmo em wms
// leef - machado - 08/12/20
// chamado 50720
// chamado de MA410MNU
// ---------------------------------
User Function Cond410
   LOCAL QRY
   LOCAL condarea   := getarea()
   local usrcod     := retcodusr()
   local mvlibcond  := alltrim(getmv("MV_LIBCOND"))
   Local aItens     := {}
   local ni
   Private filse4   := xfilial("SE4")
   Private ccpagatu := sc5->c5_condpag
   Private cdpagatu := posicione("SE4", 1, filSE4+ccpagatu, "E4_DESCRI")
   Private cfCndPag := ccpagatu
   Private cfDscPag := cdpagatu
   Private cpedido  := sc5->c5_num
   Private NTOTCONF
   if !(usrcod$mvlibcond)
      msgalert("Usuario Não Autorizado !", "MV_LIBCOND")
      restarea(condarea)
      return
   endif 
   qry:="SELECT SUM(C6_VALOR) AS C5TOTAL FROM "+retsqlname("SC6")
   qry+=" WHERE C6_NUM='"+SC5->C5_NUM+"' AND C6_FILIAL='"+SC5->C5_FILIAL+"' AND D_E_L_E_T_=' '"
   TCQUERY qry NEW ALIAS 'XSC6'
   dbgotop()
   NTOTCONF:=XSC6->C5TOTAL
   dbclosearea()
   SetPrvt("oFont1","oHDlg1","oSay1","oSay2","oSay3","oGet1","oGet2","oGet3","oGet4","oGet5","oFLBox1","oBtn1")
   if !Empty(sc5->C5_NOTA) .Or. sc5->C5_LIBEROK=='E' .And. Empty(sc5->C5_BLQ)  //"Pedidos Encerrados"
      msgalert("Pedido Encerrado não pode ser Alterado !", "Pedido "+sc5->c5_num)
      restarea(condarea)
      return
   endif
   //
   aadd(aItens,'Par.   Dt.Venc.  Vl.Par R$')
   aCondPa := Condicao(nTotConf,ccpagatu,0,DATE())
   for ni:=1 to len(aCondPa)
      aadd(aItens,padl(ni,2,"0")+'/'+padl(Len(aCondPa),2,"0")+'  ';
      + dToC(aCondPa[ni][1])+'  ';
      + transform(aCondPa [ni][2],'@E 9,999,999.99'))
   next
   //
   oFont1     := TFont():New( "MS Sans Serif",0,-19,,.F.,0,,400,.F.,.F.,,,,,, )
   oFont2     := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
   oHDlg1     := MSDialog():New( 117,261,324,1075,"Alterar Forma de Pagamento",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 012,016,{||"Pedido"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 032,016,{||"Cond Pag Atual"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oSay3      := TSay():New( 044,016,{||"Nova Cond Pag"},oHDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,048,008)
   oGet1      := TGet():New( 012,076,{|u| If(PCount()>0,cpedido:=u,cpedido)},oHDlg1,060,014,'',,CLR_BLACK,CLR_WHITE,oFont1,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cpedido",,)
   oGet2      := TGet():New( 032,076,{|u| If(PCount()>0,ccpagatu:=u,ccpagatu)},oHDlg1,024,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","ccpagatu",,)
   oGet3      := TGet():New( 032,112,{|u| If(PCount()>0,cdpagatu:=u,cdpagatu)},oHDlg1,148,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cdpagatu",,)   
   oGet4      := TGet():New( 044,076,{|u| If(PCount()>0,cfCndPag:=u,cfCndPag)},oHDlg1,024,008,'999',{||dscpag()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SE4","cfCndPag",,)
   oGet5      := TGet():New( 044,112,{|u| If(PCount()>0,cfDscPag:=u,cfDscPag)},oHDlg1,148,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cfDscPag",,)
   oFLBox1    := TListBox():New( 004,272,,aItens,120,088,,oHDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,oFont2,"",,,,,,, )
   oBtn1      := TButton():New( 072,060,"Altera",oHDlg1,{||altcpag()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 072,152,"Fecha",oHDlg1,{||oHdlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oHDlg1:Activate(,,,.T.)
   restarea(condarea)
return
//***************************************************
static function dscpag  // popula descricao da cond pagamento
   Local aCondPa:={}
   Local aFoPg  :={}
   lOCAL NI
   if !empty(cfCndPag)
      cfDscPag:=posicione("SE4", 1, filSE4+cfCndPag, "E4_DESCRI")
      oGet5:CtrlRefresh()
   endif
   aadd(aFoPg,'Par.   Dt.Venc.  Vl.Par R$')
   aCondPa := Condicao(nTotConf,cfCndPag,0,DATE())
   for ni:=1 to len(aCondPa)
      aadd(aFoPg,padl(ni,2,"0")+'/'+padl(Len(aCondPa),2,"0")+'  ';
      + dToC(aCondPa[ni][1])+'  ';
      + transform(aCondPa [ni][2],'@E 9,999,999.99'))
   next
   oFLBox1:SetArray(aFoPg)
   oFLBox1:GoTop()
   oFLBox1:Refresh()
Return
//***********************************************h****
static function altcpag
   dbselectarea("SC5")
   if sc5->c5_num==cpedido
      reclock("SC5",.f.)
      SC5->C5_condpag:=cfCndPag
      msunlock()
      alert("Condição Alterada")
      oHdlg1:End()
   else
      alert("erro na posição do ponteiro")
   endif
return
//***********************************************h****