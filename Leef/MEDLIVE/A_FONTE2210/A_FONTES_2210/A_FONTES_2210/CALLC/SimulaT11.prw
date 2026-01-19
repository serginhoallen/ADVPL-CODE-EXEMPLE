#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#DEFINE ENTER CHR(13)+CHR(10)
//*******************************************
User function ST11
   Private cCliCod    := Space(6)
   Private cCliLoj    := Space(2)
   Private cCliNom    := Space(50)
   Private cMgInfo   
   Private cMgMargem 
   Private cMgPreco  
   Private cPrdCod    := Space(15)
   Private cPrdDes    := Space(100)
   Private nPreco     := 0
   Private t11memcalc :={}   // armazena dados dos calculos de precos
   Private t11memmrg  :={}   // armazena dados dos calculos de margens

   //
   Private cfilSB1    := xFilial("SB1")
   Private cfilDA0    := xFilial("DA0")
   Private cfilSB8    := xFilial("SB8")
   Private cfilSB2    := xFilial("SB2")
   Private cfilSA1    := xFilial("SA1")
   Private cfilSF4    := xFilial("SF4")
   Private cfilZ07    := xFilial("Z07")
   Private cfilSB5    := xFilial("SB5")
   Private cfilSUS    := xFilial("SUS")
   //
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oGet1","oGet2","oGet3","oGet4","oGet5")
   SetPrvt("oBtn2","oMgPreco","oMgMargem","oMgInfo")
   oDlg1      := MSDialog():New( 092,232,652,1148,"Simulador de Preços e Margens",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 020,004,{||"Cliente"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 044,004,{||"Produto"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 068,004,{||"Preço"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay4      := TSay():New( 004,144,{||"Faixas Padrao"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay5      := TSay():New( 008,296,{||"Margem"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay6      := TSay():New( 180,008,{||"Informações"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 020,048,{|u| If(PCount()>0,cCliCod:=u,cCliCod)},oDlg1,052,008,'@!'           ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"ST11","cCliCod",,)
   oGet6      := TGet():New( 020,108,{|u| If(PCount()>0,cCliLoj:=u,cCliLoj)},oDlg1,028,008,'@!'           ,{||crgcli()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.f.,.F.,"","cCliLoj",,)
   oGet2      := TGet():New( 032,004,{|u| If(PCount()>0,cCliNom:=u,cCliNom)},oDlg1,132,008,'@!'           ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cCliNom",,)
   oGet3      := TGet():New( 044,060,{|u| If(PCount()>0,cPrdCod:=u,cPrdCod)},oDlg1,076,008,'@!'           ,{||crgprd()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1VG","cPrdCod",,)
   oGet4      := TGet():New( 056,004,{|u| If(PCount()>0,cPrdDes:=u,cPrdDes)},oDlg1,132,008,'@!'           ,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cPrdDes",,)
   oGet5      := TGet():New( 068,060,{|u| If(PCount()>0,nPreco:=u,nPreco)},oDlg1,076,008,'@E 999,999.9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nPreco",,)
   oBtn1      := TButton():New( 116,020,"limpa"  ,oDlg1,{||limpa()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 116,072,"calcula",oDlg1,{||CalcT11()},037,012,,,,.T.,,"",,,,.F. )
   oMgPreco   := TMultiGet():New( 016,144,{|u| If(PCount()>0,cMgPreco:=u,cMgPreco)}  ,oDlg1,144,168,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   oMgMargem  := TMultiGet():New( 016,296,{|u| If(PCount()>0,cMgMargem:=u,cMgMargem)},oDlg1,148,168,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   oMgInfo    := TMultiGet():New( 188,008,{|u| If(PCount()>0,cMgInfo:=u,cMgInfo)}    ,oDlg1,436,072,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   oDlg1:Activate(,,,.T.)
RETURN
//*******************************************
static function limpa
   cCliCod    := Space(6)
   cCliLoj    := Space(2)
   cCliNom    := Space(50)
   cMgInfo    := ""
   cMgMargem  := ""
   cMgPreco   := ""
   cPrdCod    := Space(15)
   cPrdDes    := Space(100)
   nPreco     := 0
   t11memcalc := {}
   t11memmrg  := {}
return
//*******************************************
static function crgcli
   if cClicod<>sa1->a1_cod .or. cCliLoj<>sa1->a1_loja
      dbselectarea("SA1")
      dbsetorder(1)
      dbseek(cFilSA1+cCliCod+cCliLoj)
      cCliCod:=sa1->a1_cod
      cCliLoj:=sa1->a1_loja
      cCliNom:=sa1->a1_nome
   endif
return .t.
//*******************************************
static function crgprd
   if cPrdCod<>sb1->b1_cod
      dbselectArea("SB1")
      dbsetorder(1)
      dbseek(cfilSB1+cPrdCod)
      cPrdCod:=sb1->b1_cod
      cPrdDes:=sb1->b1_desc
   endif
return .t.
//*******************************************
static function CalcT11
   local nfx
   local cTES
   cMgPreco :=""
   cMgMargem:=""
   cMgInfo  :=""
   oSay5:SetText('Margem para R$ '+transform(nPreco,"@E 999,999.9999"))
   if cClicod<>sa1->a1_cod .or. cCliLoj<>sa1->a1_loja .or. cPrdCod<>sb1->b1_cod .or. nPreco<=0
      alert("Complete os campos")
      return
   endif   
   // para calculo do lucro chamo a rotina FM904TMK já implementada
   cTES   := MaTesInt( 2, "01", sa1->a1_cod, sa1->a1_loja, "C", sb1->b1_cod )
   //
   nUItem :=u_CgMaFisI(SB1->b1_cod, sa1->a1_cod,sa1->a1_loja, 0, 0)
   if nUItem>0
      u_PdvCalc( SB1->b1_cod, sa1->a1_cod,sa1->a1_loja, nUItem)
   endif
   //
   nLucro:=U_FB904TMK( "FB501TMK", "1", 1, SB1->b1_cod, nPreco, 1, cTES, dDataBase, sa1->a1_cod, sa1->a1_loja )
   for nfx:=1 to len(t11memcalc)
      if !empty(t11memcalc[nfx])
         cMgPreco:=cMgPreco+t11memcalc[nfx]+ENTER
      endif
   next
   for nfx:=1 to len(t11memmrg)
      if !empty(t11memmrg[nfx])
         cMgMargem:=cMgMargem+t11memmrg[nfx]+ENTER
      endif
   next
   nSocial  := U_FB904TMK( "FB501TMK", "2", 1, sb1->b1_cod, nPreco, 1, cTES, dDataBase, sa1->a1_cod, sa1->a1_loja)
   nSocial2 := U_FB904TMK( "FB501TMK", "3", 1, sb1->b1_cod, nPreco, 1, cTES, dDataBase, sa1->a1_cod, sa1->a1_loja)
   nJeferso := U_FB904TMK( "FB501TMK", "4", 1, sb1->b1_cod, nPreco, 1, cTES, dDataBase, sa1->a1_cod, sa1->a1_loja)
   cMgMargem:=cMgMargem+replicate("-",30)+ENTER
   cMgMargem:=cMgMargem+"MPLUCRO  :="+transform(nLucro,"@E 999.9999")+ENTER
   cMgMargem:=cMgMargem+"MPERCS   :="+transform(nSocial,"@E 999.9999")+ENTER
   cMgMargem:=cMgMargem+"MPERCS2  :="+transform(nSocial2,"@E 999.9999")+ENTER
   cMgMargem:=cMgMargem+"MPERCS3  :="+transform(nJeferso,"@E 999.9999")+ENTER
   cMgMargem:=cMgMargem+replicate("-",30)+ENTER
   cMgInfo:=cMgInfo+"   Cliente: "+sa1->a1_cod+"/"+SA1->A1_LOJA+"/"+SA1->A1_EST
   cMgInfo:=cMgInfo+ENTER+replicate("-",80)+ENTER
   cMgInfo:=cMgInfo+ENTER+"Preco Estipulado em B1_MPRCMIN : "+transform(sb1->b1_mprcmin,"@E 999,999.9999")
   cMgInfo:=cMgInfo+ENTER+"A1_GRPTRIB="+alltrim(sa1->A1_GRPTRIB)+" B1_GRTRIB="+alltrim(sb1->B1_GRTRIB)+" B1_TIPO="+sb1->b1_tipo
return 
//*******************************************
