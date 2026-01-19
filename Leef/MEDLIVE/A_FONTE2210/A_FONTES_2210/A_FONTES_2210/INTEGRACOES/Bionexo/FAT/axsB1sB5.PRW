//{IX} ================================================================================
//{IX} 000021 = User Function axSB5
//{IX} 000080 = static function troca
//{IX} 000090 = Static Function Disp()  //Funcao executada ao Marcar/Desmarcar um registro.
//{IX} 000103 = static function Salva
//{IX} 000108 = static function Busca
//{IX} 000114 = static function Filtra
//{IX} 000134 = static function Limpa
//{IX} 000142 = static function habil
//{IX} 000175 = Static Function regiprod()
//{IX} 000211 = User Function grava()
//{IX} 000233 = User Function Lfimport
//{IX} 000254 = static function Importa
//{IX} 000279 = User Function vregiao(cEst,cCodProd)
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
//*********************************************
User Function axSB5
   local cCdUsr       := retcodusr()
   local aGrupos      := UsrRetGrp()
   local lAdmin       := (ascan(aGrupos, '000000')>0)
   local cAcessos     := alltrim(getmv("LF_RAUTBIO"))
   Private cMark      := GetMark()
   Private cAlvo      := Space(50)
   Private nLfTsVenc  := 0
   Private nOrdB5     := 1
   Private nHabB5     := 0
   Private nContHab   := 0
   Private cFilSB5    := xFilial("SB5")
   Private cDesFiltro := ''
   //if !(cCdUsr$"000221,000428,000386,000427,000090")
   //   msgalert("Cleiton, Thiago, Machado, Eidt", "Acesso somente para")
   //   return
   //endif
   if !lAdmin .and. !(cCdUsr$cAcessos)
      msgalert("Acesso Restrito Para Admins do Protheus", "Admins ou LF_RAUTBIO")
      return
   endif
   SetPrvt("oDlg1","oGrp1","oSay1","oSay3","oSay4","oSay5","oSay2","oGrp2","oSay6","oSay7","oSay8","oGet1")
   SetPrvt("oGrp3","oRMenu1","oGet2","oBtn1","oBtn2","oBtn3","oBrw1","oBtn4")
   nLfTsVenc:=getmv("LF_TSVENC")
   //oDlg1      := MSDialog():New( 092,232,773,1099,"Produtos Para Resposta Automatica BIONEXO",,,.F.,,,,,,.T.,,,.T. )
   oDlg1      := MSDialog():New( 092,100,750,1299,"Produtos Para Resposta Automatica BIONEXO",,,.F.,,,,,,.T.,,,.T. )
   oGrp1      := TGroup():New( 004,004,056,600,"Utilização",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay1      := TSay():New( 012,012,{||"Indique quais produtos serão respondidos automaticamente pelo robô Bionexo caso não tenham sido respondidos manualmente por algum operador."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay3      := TSay():New( 020,012,{||"Prospects sempre respondem automaticamente quando produto habilitado."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay4      := TSay():New( 028,012,{||"Clientes tem que estar habilitados para que respondam automaticamente. (ajuste no cadastro de clientes)"},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay5      := TSay():New( 036,012,{||"Duplo clique Habilita/Desabilita - Não afeta cotações já baixadas."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay2      := TSay():New( 044,012,{||"O filtro é LENTO (cerca de 45 segundos até montar a tela, então use somente como apoio.)."},oGrp1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oGrp2      := TGroup():New( 060,004,104,600,"Disponibilização da Cotação para o Robô.",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oSay6      := TSay():New( 068,008,{||"Informe quantos minutos ANTES do vencimento o Protheus permitirá que o robô de resposta tenha acesso a cotação."},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,408,008)
   oSay7      := TSay():New( 076,008,{||"Exemplo: Se a cotação vence as 13:00 e informar 20 minutos, o robô de resposta terá acesso a cotação a partir das 12:40 hs."},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oSay8      := TSay():New( 088,136,{||"Minutos"},oGrp2,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 088,088,{|u| If(PCount()>0,nLfTsVenc:=u,nLfTsVenc)},oGrp2,040,008,'999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nLfTsVenc",,)
   oBtn5      := TButton():New( 088,168,"Salva",oGrp2,{||Salva()},037,012,,,,.T.,,"",,,,.F. )
   oGrp3      := TGroup():New( 108,004,304,600,"Produtos",oDlg1,CLR_BLACK,CLR_WHITE,.T.,.F. )
   GoRMenu1   := TGroup():New( 116,008,152,100,"Ordem",oGrp3,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oRMenu1    := TRadMenu():New( 125,014,{"Codigo","Descricao"},{|u| If(PCount()>0,nOrdB5:=u,nOrdB5)}    ,oGrp3,, {||troca()}  ,CLR_BLACK,CLR_WHITE,"",,,072,18,,.F.,.F.,.T. )
   oGet2      := TGet():New( 120,108,{|u| If(PCount()>0,cAlvo:=u,cAlvo)},oGrp3,144,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cAlvo",,)
   oBtn1      := TButton():New( 140,108,"Busca" ,oGrp3,{||Busca()} ,037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 140,160,"Filtra",oGrp3,{||Filtra()},037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 140,216,"Limpa" ,oGrp3,{||Limpa()} ,037,012,,,,.T.,,"",,,,.F. )
   //------------Leef Douglas CH66085
   GoRMenu2   := TGroup():New( 116,260,152,350,"Habilitados",oGrp3,CLR_BLACK,CLR_WHITE,.T.,.F. )
   oRMenu2    := TRadMenu():New( 125,270,{"SIM","NAO"},{|u| If(PCount()>0,nHabB5:=u,nHabB5)}    ,GoRMenu2,, {||habil()}  ,CLR_BLACK,CLR_WHITE,"",,,072,18,,.F.,.F.,.T. )
   oGet4      := TGet():New( 124,300,{|u| If(PCount()>0,nContHab:=u,nContHab)},GoRMenu2,040,008,,,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"",CVALTOCHAR(nContHab),,)
   oBtn4      := TButton():New( 120,354,"Região Produto" ,oGrp3,{||regiprod()} ,057,012,,,,.T.,,"",,,,.F. )
   //--------------------------------
   DbSelectArea("SB5")
   DbSetOrder(1)
   oBrw1      := MsSelect():New( "SB5","B5_COR","",{{"B5_RAUTO","","Automatico",""},{"B5_COD","","Codigo",""},{"B5_CEME","","Descricao",""},{"B5_REGIOES","","Regiões Produtos",""}},.F.,@cMark,{156,008,300,600},,, oGrp3 )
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
static function habil
   Local cHabSB5 := ""
   Local cFilt   := ""
   Local nContH  := 0
   if nHabB5==1
      cHabSB5 := "SIM"
   Elseif nHabB5==2
      cHabSB5 := "NAO"
   Endif
   If cDesFiltro = ''
      cDesFiltro := 'Habilitados'
   Endif
   DbSelectArea("SB5")
   nFilt := DbFilter()
   If alltrim(nFilt) <> '' .and. alltrim(cAlvo) <> ''
      cFilt := cAlvo
      set filter TO
      DBSETFILTER( {|| (cFilt$SB5->B5_COD).and.(cHabSB5==S0B5->B5_RAUTO)}, cDesFiltro)
   Else
      DBSETFILTER( {|| cHabSB5=SB5->B5_RAUTO}, cDesFiltro)
   Endif
   dbgotop()
   oBrw1:oBrowse:Refresh()
   If cHabSB5 = 'SIM'
      While !(EOF())
         nContH += 1
         dbskip()
      enddo
      nContHab := nContH
   Endif
   oGet4:Refresh()
return .t.
//*********************************************
Static Function regiprod()
   Local aEst          := {"AC", "AL", "AP", "AM", "BA", "CE", "DF", "ES", "GO", "MA", "MT", "MS","MG", "PA",;
   "PB", "PR", "PE", "PI", "RJ", "RN", "RS", "RO", "RR", "SC", "SP", "SE", "TO"}
   Local aSelecionados := {}
   Local I             := 0
   Local nI            := 0
   Local oOk           := LoadBitMap(GetResources(),"LBOK")
   Local oNo           := LoadBitMap(GetResources(),"LBNO")
   Private oDlg          := NIL
   Private oNewGet       := NIL
   Private bOk
   Private bCancel
   Private aHeader     := {}
   Private aCols       := {}
   AADD(aHeader,{'','STATUS','@BMP', 2, 0, '.F.' , '', 'C', '', 'V', '', '', '', 'V'})
   AADD(aHeader,{"Estados","ESTADOS","@!",02,00,".T.","","C"})
   for nI:=1 to len(aEst)
      AADD(aCols,{oNo,aEst[nI],.F.})
   next
   oDlg := MsDialog():New(000,000,600,300,"Estados",Nil,Nil,Nil,Nil,Nil,Nil,Nil,Nil,.T.,Nil,Nil,Nil,.F.)
   oNewGet :=MsNewGetdados():New(030,003,300,135,GD_UPDATE,'AllwaysTrue()','AllwaysTrue()','',aSelecionados,,999,'AllwaysTrue()','','AllwaysTrue()',oDlg,aHeader,aCols )
   If !Empty(SB5->B5_REGIOES)
      for I:= 1 to len(oNewGet:aCols)
         If oNewGet:aCols[I,2] $ SB5->B5_REGIOES
            oNewGet:aCols[I,1] := oOk
         else
            oNewGet:aCols[I,1] := oNo
         Endif
      Next
   Endif
   oNewGet:oBrowse:blDblClick := { || oNewGet:EditCell(), oNewGet:aCols[oNewGet:nAt,1] := IIf(oNewGet:aCols[oNewGet:nAt,1] == oOk,oNo,oOk) }
   bOk := {||u_grava()}
   bCancel := {||oDlg:End()}
   oDlg:bInit   :={||EnchoiceBar(oDlg,bOk,bCancel, , )}
   oDlg:Activate(,,,.T.)
Return
User Function grava()
   local axcols:=oNewGet:aCols
   local kk            := 0
   Local cEstado       := ""
   for kk:= 1 to len(axcols)
      if axCols[kk,1]:CNAME == "LBOK"
         If Empty(cEstado)
            cEstado := axCols[kk,2]
         Else
            cEstado += ";" + axCols[kk,2]
         endif
      Endif
   next
   RecLock("SB5",.F.)
   SB5->B5_REGIOES  := cEstado
   MSUNLOCK()
   oBrw1:oBrowse:Refresh()
   oDlg:End()
Return
//*********************************************
// Leef - Douglas - CH66085
// Chamado no menu para importar arq. com Regiões por produto e salvar no campo B5_REGIOES.
User Function Lfimport
   Local aPergs     := {}
   Local cArquivo   := space(150)
   If MSGYESNO("As regiões dentro do arquivo devem estar separadas por , (vírgula).","Confirma?" )
      aAdd( aPergs ,{6, "Arquivo",cArquivo,"",,"", 90 ,.T.,"Arquivos .CSV |*.CSV","C:\",GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE})
   else
      Return
   Endif
   If !ParamBox(aPergs ,"Parametros  v.20230620")
      RETURN
   EndIf
   cArquivo:=alltrim(MV_PAR01)
   nHandle := FT_FUse(cArquivo)
   if nHandle = -1
      alert("Arquivo não pode ser aberto")
      return
   endif
   FT_FGoTop()
   MsAguarde({|| Importa()}, "Aguarde...", "Processando Registros...")
   FT_FUSE()
RETURN
static function Importa
   local nNumLin:=1
   local cProd
   local cRegioes
   cTotLin:=cValToChar(FT_FLastRec())
   do While !FT_FEOF()
      cLine  := FT_FReadLn()
      MsProcTxt("Importando Linha " + cValToChar(nNumLin) + " de " + cTotLin + "...")
      aLine:=strtokarr2(cLine,";",.t.)
      cProd    := padr(aLine[1],len(SB5->B5_COD))
      cRegioes := aLine[4]
      dbselectarea("SB5")
      DBSETORDER( 1 )
      IF DBSeek(xFilial("SB5")+alltrim(cProd))
         RecLock("SB5",.F.)
         SB5->B5_REGIOES  := cRegioes
         MSUNLOCK()
         dbclosearea()
      endif
      FT_FSKIP()
      nNumLin:=nNumLin+1
   Enddo
   FT_FUSE()
RETURN .T.
//*********************************************
User Function vregiao(cEst,cCodProd)
   Local aArea     := GetArea()
   Local lRet  := .F.
   IF !ISBLIND() // so avalia regra para schedules.
      RETURN .T.
   ENDIF   
   DbSelectArea('SB5')
   DbSetOrder(1)
   DbSeek(xFilial('SB5')+cCodProd)
   if SB5->B5_RAUTO=='SIM'   // so avalia regra para produtoa habilitados.
      if empty(SB5->B5_REGIOES)   // se regioes em branco, pode todas.
         lRet:=.t.
      else
         If cEst $ SB5->B5_REGIOES  // mas se preenchido, tem que estar na lista
            lRet := .T.
         else
            u_lfconout("Item recusado pela regionalizacao "+cEst+" "+cCodProd)   
         Endif
      endif   
   ENDIF   
   RestArea(aArea)
Return lRet
//*********************************************
