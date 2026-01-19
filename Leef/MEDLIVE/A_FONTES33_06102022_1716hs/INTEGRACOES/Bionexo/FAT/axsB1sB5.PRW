#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'

//*********************************************
User Function axSB5
   local cCdUsr     := retcodusr()
   Private cMark    := GetMark()
   Private cAlvo    := Space(50)
   Private nLfTsVenc:= 0
   Private nOrdB5   := 1
   Private cFilSB5  := xFilial("SB5")
   if !(cCdUsr$"000221,000428,000386,000427")
      msgalert("Cleiton, Thiago, Machado", "Acesso somente para")
      return
   endif
   SetPrvt("oDlg1","oGrp1","oSay1","oSay3","oSay4","oSay5","oSay2","oGrp2","oSay6","oSay7","oSay8","oGet1")
   SetPrvt("oGrp3","oRMenu1","oGet2","oBtn1","oBtn2","oBtn3","oBrw1","oBtn4")
   nLfTsVenc:=getmv("LF_TSVENC")
   oDlg1      := MSDialog():New( 092,232,773,1099,"Produtos Para Resposta Automatica BIONEXO",,,.F.,,,,,,.T.,,,.T. )
   oGrp1      := TGroup():New( 004,004,056,424,"Utilização",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1      := TSay():New( 012,012,{||"Indique quais produtos serão respondidos automaticamente pelo robô Bionexo caso não tenham sido respondidos manualmente por algum operador."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay3      := TSay():New( 020,012,{||"Prospects sempre respondem automaticamente quando produto habilitado."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay4      := TSay():New( 028,012,{||"Clientes tem que estar habilitados para que respondam automaticamente. (ajuste no cadastro de clientes)"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay5      := TSay():New( 036,012,{||"Duplo clique Habilita/Desabilita - Não afeta cotações já baixadas."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay2      := TSay():New( 044,012,{||"O filtro é LENTO (cerca de 45 segundos até montar a tela, então use somente como apoio.)."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oGrp2      := TGroup():New( 060,004,104,424,"Disponibilização da Cotação para o Robô.",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay6      := TSay():New( 068,008,{||"Informe quantos minutos ANTES do vencimento o Protheus permitirá que o robô de resposta tenha acesso a cotação."},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,408,008)
   oSay7      := TSay():New( 076,008,{||"Exemplo: Se a cotação vence as 13:00 e informar 20 minutos, o robô de resposta terá acesso a cotação a partir das 12:40 hs."},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay8      := TSay():New( 088,136,{||"Minutos"},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 088,088,{|u| If(PCount()>0,nLfTsVenc:=u,nLfTsVenc)},oGrp2,040,008,'999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nLfTsVenc",,)
   oBtn5      := TButton():New( 088,168,"Salva",oGrp2,{||Salva()},037,012,,,,.T.,,"",,,,.F. )
   oGrp3      := TGroup():New( 108,004,304,424,"Produtos",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   GoRMenu1   := TGroup():New( 116,008,152,100,"Ordem",oGrp3,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oRMenu1    := TRadMenu():New( 120,014,{"Codigo","Descricao"},{|u| If(PCount()>0,nOrdB5:=u,nOrdB5)}    ,oGrp3,, {||troca()}  ,CLR_BLACK,CLR_WHITE,"",,,072,18,,.F.,.F.,.T. )
   oGet2      := TGet():New( 120,108,{|u| If(PCount()>0,cAlvo:=u,cAlvo)},oGrp3,144,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cAlvo",,)
   oBtn1      := TButton():New( 140,108,"Busca" ,oGrp3,{||Busca()} ,037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 140,160,"Filtra",oGrp3,{||Filtra()},037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 140,216,"Limpa" ,oGrp3,{||Limpa()} ,037,012,,,,.T.,,"",,,,.F. )
   DbSelectArea("SB5")
   DbSetOrder(1)
   oBrw1      := MsSelect():New( "SB5","B5_COR","",{{"B5_RAUTO","","Automatico",""},{"B5_COD","","Codigo",""},{"B5_CEME","","Descricao",""}},.F.,@cMark,{156,008,300,420},,, oGrp3 ) 
   oBrw1      :bMark := {|| Disp()}
   oBtn4      := TButton():New( 312,184,"Fecha",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
RETURN   
//*********************************************
static function troca
   DbSelectArea("SB5")
   if nOrdB5==1
      DbSetOrder(1)
   elseif nOrdB5==2
      DbSetOrder(6)
   endif   
   oBrw1:oBrowse:Refresh()
return .t.
//*********************************************
Static Function Disp()  //Funcao executada ao Marcar/Desmarcar um registro.
   RecLock("SB5",.F.)
   If EMPTY(SB5->B5_CTDACON)
      SB5->B5_RAUTO  :="SIM"
      SB5->B5_CTDACON:="SIM"
   ELSE
      SB5->B5_RAUTO  :="NAO"
      SB5->B5_CTDACON:=""
   Endif
   MSUNLOCK()
   oBrw1:oBrowse:Refresh()
Return
//*********************************************
static function Salva
  PUTMV("LF_TSVENC", nLfTsVenc)
  alert("Salvo !")
RETURN
//*********************************************
static function Busca
  DbSelectArea("SB5")
  dbseek(cFilSB5+alltrim(cAlvo))
  oBrw1:oBrowse:Refresh()
RETURN
//*********************************************
static function Filtra
  local cDesFiltro:=""
  local cAlvo2:=alltrim(cAlvo)
  if nOrdB5==1
     cDesFiltro:="Codigo"
  elseif nOrdB5==2
     cDesFiltro:="Descricao"
  endif   
  cDesFiltro:=cDesFiltro+" Contem "+cAlvo2
  CursorWait()
  DbSelectArea("SB5")
  if nOrdB5==1
     DBSETFILTER( {|| cAlvo2$SB5->B5_COD}, cDesFiltro)
  elseif nOrdB5==2   
     DBSETFILTER( {|| cAlvo2$SB5->B5_CEME}, cDesFiltro)
  endif
  dbgotop()
  oBrw1:oBrowse:Refresh()
  CursorArrow()
RETURN
//*********************************************
static function Limpa
  cAlvo := Space(50)
  DbSelectArea("SB5")
  set filter TO
  dbgotop()
  oBrw1:oBrowse:Refresh()
RETURN
//*********************************************
