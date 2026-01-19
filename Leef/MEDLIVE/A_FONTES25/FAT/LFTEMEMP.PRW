#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TOTVS.CH"
#INCLUDE 'TOPCONN.CH'
//*************************************************
// Leef - Machado - 05/09/21
// VALID no campo CND_EMPENH
// avisa se ja tem empenho para a medicao
//*************************************************
user function jatememp
   local lret:=.t.
   local cndarea:=getarea()
   local qry
   local cndempenh:=""
   Local nOpc := GD_INSERT+GD_DELETE+GD_UPDATE
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private cEmpenho   := Space(20)
   Private noBrw1  := 0
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oBrw1","oGet1","oBtn1")
   //EXTRAI SOMENTE OS NUMEROS DO EMPENHO
   cndempenh:=u_pmsonum(m->CND_EMPENH)
   cEmpenho:=m->CND_EMPENH
   qry:= "SELECT * FROM "+RETSQLNAME("CND")+" CND 
   QRY+= " WHERE CND_EMPNUM LIKE '"+CNDEMPENH+"%' AND CND_FILIAL='"+XFILIAL("CND")+"'"
   QRY+= " AND CND_CONTRA='"+m->CND_CONTRA+"'"
   QRY+= " AND D_E_L_E_T_=' ' ORDER BY CND_EMPENH"
   TCQUERY QRY NEW ALIAS "XCND"
   dbselectarea("XCND")
   dbgotop()
   if !eof()
      oDlg1      := MSDialog():New( 092,232,536,927,"Empenho Possivelmente Ja Utilizado !",,,.F.,,,,,,.T.,,,.T. )
      oSay1      := TSay():New( 004,008,{||"O Empenho : "},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay2      := TSay():New( 004,116,{||"(Ou Similar)"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay3      := TSay():New( 004,152,{||"Ja Foi Usado Nas Seguintes Medições"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,140,008)
      MHoBrw1()
      MCoBrw1()
      oBrw1      := MsNewGetDados():New(016,008,192,336,nOpc,'AllwaysTrue()','AllwaysTrue()','',,0,99,'AllwaysTrue()','','AllwaysTrue()',oDlg1,aHoBrw1,aCoBrw1 )
      oGet1      := TGet():New( 004,048,{|u| If(PCount()>0,cEmpenho:=u,cEmpenho)},oDlg1,060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cEmpenho",,)
      oBtn1      := TButton():New( 200,156,"OK",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
      oDlg1:Activate(,,,.T.)
   endif
   dbselectarea("XCND")
   dbclosearea()
   restarea(cndarea)
return lret
//*************************************************
user function pmsonum(pString)
   local csonum:=""
   local c:=""
   local p:=1
   if empty(pstring)
      return ""
   endif   
   for p:=1 to len(pstring)
      c:=substr(pString,p,1)
      if c$"1234567890"
         csonum:=csonum+c
      endif   
   next
return csonum
//*************************************************
Static Function MHoBrw1()
   local aCampos:={"CND_EMPENH","CND_NUMMED","CND_CONTRA","CND_REVISA","CND_CLIENT","CND_LOJACL","CND_DTFIM"}
   local e
   DbSelectArea("SX3")
   DbSetOrder(2)  // campo
   for e:=1 to len(aCampos)
      DbSeek(aCampos[e])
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
      DbSkip()
   next
Return
//*************************************************
Static Function MCoBrw1()
   Local aAux := {}
   dbselectare("XCND")
   dbgotop()
   do while !eof()
      aAux := {XCND->CND_EMPENH,XCND->CND_NUMMED,XCND->CND_CONTRA,XCND->CND_REVISA,XCND->CND_CLIENT,XCND->CND_LOJACL,XCND->CND_DTFIM,.F.}
      Aadd(aCoBrw1,aAux)
      dbskip()
   enddo   
Return
//*************************************************
