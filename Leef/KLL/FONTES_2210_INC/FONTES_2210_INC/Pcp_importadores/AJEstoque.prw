//{IX} ================================================================================
//{IX} 000012 = User Function AjEstoque
//{IX} 000077 = static function PopDesc
//{IX} 000105 = static function VldB8
//{IX} 000119 = static function VldBF
//{IX} 000133 = static function Executa
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function AjEstoque
   // Leef - Machado - 12/0/23
   // Rotina para forçar saldos em SB2, SBF e SB8.
   // Procedimento emergencial e desaconselhavel, Use apenas em casos extremos
   // e proceda o ajuste de estoque padrão assim que possivel.
   // ------------------------------------------------------------------------
   local aGrupos      := UsrRetGrp()
   local lAdmin       := .t. // (ascan(aGrupos, '000000')>0)
   Private cB1Cod     := Space(15)
   Private cB1Desc    := Space(50)
   Private cB1LocPad  := Space(2)
   Private cB8LoteCtl := Space(40)
   Private cBFLocaliz := Space(1)
   Private nB2QAtu    := 0
   Private nB8Saldo   := 0
   Private nBFQuant   := 0
   Private nSaldoB2   := 0
   Private nSaldoB8   := 0
   Private nSaldoBF   := 0
   Private cFilSB1    := xFilial("SB1")
   Private cFilSB2    := xFilial("SB2")
   Private cFilSB8    := xFilial("SB8")
   Private cFilSBF    := xFilial("SBF")
   Private lB2Ok      := .f.
   Private lB8Ok      := .f.
   Private lBfOk      := .f.
   Private lB8Novo      := .f.
   Private lBfNovo      := .f.
   Private dDataFab   := CtoD(" ")
   //
   if !lAdmin 
       msgalert("Acesso Restrito Para Admins do Protheus", "Acesso Negado")
       return
   endif
   //
   cB1Cod     := Space(len(sb1->b1_cod))
   cB1Desc    := Space(len(sb1->b1_desc))
   cB1LocPad  := Space(len(sb1->b1_locpad))
   cB8LoteCtl := Space(len(sb8->b8_lotectl))
   cBFLocaliz := Space(len(sbf->bf_localiz))
   //
   SetPrvt("oDlgAj","oSayAj1","oSayAj2","oSayAj3","oSayAj4","oSayAj5","oSayAj6","oSayAj7","oSayAj8","oSayAj9","oSayAj10","oGetAj1","oSayAj11")
   SetPrvt("oGetAj3","oGetAj4","oGetAj5","oBtnAj1","oBtnAj2","oGetAj6","oGetAj7","oGetAj8","oGetAj9","oGetAj10","oGetAj11")
   oDlgAj       := MSDialog():New( 111,243,377,938,"Ajuste FORÇADO de Estoques e Saldos-28042023",,,.F.,,,,,,.T.,,,.T. )
   oSayAj1      := TSay():New( 008,008,{||"Esta Rotina altera saldos em SB2, SB8 e SBF via RECLOCK()"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,180,008)
   oSayAj2      := TSay():New( 032,008,{||"Produto"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayAj3      := TSay():New( 044,008,{||"Local"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayAj4      := TSay():New( 052,120,{||"Atual"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayAj5      := TSay():New( 052,236,{||"+ / -"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,020,008)
   //
   oSayAj7      := TSay():New( 064,008,{||"No Lote"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSayAj8      := TSay():New( 064,156,{||"Qtd a Ajustar em SB8"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
   oSayAj11     := TSay():New( 076,172,{||"Data de Fab"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   //
   oSayAj9      := TSay():New( 096,008,{||"No Endereço"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,016)
   oSayAj10     := TSay():New( 096,156,{||"Qtd a Ajustar em SBF"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   //
   oSayAj6      := TSay():New( 108,156,{||"Qtd a Ajustar em SB2"},oDlgAj,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,060,008)
   //---------------------------------------
   oGetAj1      := TGet():New( 032,048,{|u| If(PCount()>0,cB1Cod:=u,cB1Cod)},oDlgAj        ,060,008,'@!',{||PopDesc()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SB1","cB1Cod",,)
   oGetAj2      := TGet():New( 032,124,{|u| If(PCount()>0,cB1Desc:=u,cB1Desc)},oDlgAj      ,200,008,'@!',{||SldB2()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cB1Desc",,)
   oGetAj3      := TGet():New( 044,048,{|u| If(PCount()>0,cB1LocPad:=u,cB1LocPad)},oDlgAj  ,028,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cB1LocPad",,)
   //   
   oGetAj6      := TGet():New( 064,048,{|u| If(PCount()>0,cB8LoteCtl:=u,cB8LoteCtl)},oDlgAj,060,008,'',{||VldB8()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cB8LoteCtl",,)
   oGetAj7      := TGet():New( 064,120,{|u| If(PCount()>0,nSaldoB8:=u,nSaldoB8)},oDlgAj    ,028,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nSaldoB8",,)
   oGetAj8      := TGet():New( 064,216,{|u| If(PCount()>0,nB8Saldo:=u,nB8Saldo)},oDlgAj    ,052,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nB8Saldo",,)
   oGetAj12     := TGet():New( 076,216,{|u| If(PCount()>0,dDataFab:=u,dDataFab)},oDlgAj,052,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","dDataFab",,)
   //
   oGetAj9      := TGet():New( 096,048,{|u| If(PCount()>0,cBFLocaliz:=u,cBFLocaliz)},oDlgAj,060,008,'@!',{||VldBF()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cBFLocaliz",,)
   oGetAj10     := TGet():New( 096,120,{|u| If(PCount()>0,nSaldoBF:=u,nSaldoBF)},oDlgAj    ,028,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nSaldoBF",,)
   oGetAj11     := TGet():New( 096,216,{|u| If(PCount()>0,nBFQuant:=u,nBFQuant)},oDlgAj    ,052,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nBFQuant",,)
   //
   oGetAj4      := TGet():New( 108,120,{|u| If(PCount()>0,nSaldoB2:=u,nSaldoB2)},oDlgAj    ,028,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","nSaldoB2",,)
   oGetAj5      := TGet():New( 108,216,{|u| If(PCount()>0,nB2QAtu:=u,nB2QAtu)},oDlgAj      ,052,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","nB2QAtu",,)
   //
   oBtnAj1      := TButton():New( 064,288,"Executa",oDlgAj,{||Executa()},037,012,,,,.T.,,"",,,,.F. )
   oBtnAj2      := TButton():New( 096,288,"Fecha",oDlgAj,{|| oDlgAj:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlgAj:Activate(,,,.T.)
Return
//***********************************************
static function PopDesc
   local lRet:=.f.
   cB8LoteCtl := Space(len(sb8->b8_lotectl))
   cBFLocaliz := Space(len(sbf->bf_localiz))
   nB2QAtu    := 0
   nB8Saldo   := 0
   nBFQuant   := 0
   nSaldoB2   := 0
   nSaldoB8   := 0
   nSaldoBF   := 0
   lB8Ok      := .f.
   lBfOk      := .f.
   lB2Ok      := .f.
   DBSELECTAREA( "SB1" )
   dbsetorder(1)
   dbseek(cFilSB1+cB1Cod)
   if Found()
      cB1Desc  :=sb1->b1_DESC
      cB1LocPad:=sb1->b1_locpad
      lRet:=.t.
      dbselectarea("SB2")
      dbsetorder(1)  // filial+cod+local
      dbseek(cFilSB2+cB1Cod+cB1LocPad)
      nSaldoB2:= SaldoSB2()
      lB2Ok:=.t.
   endif
return lRet
//***********************************************
static function sldb2
   dbselectarea("SB2")
   dbsetorder(1)  // filial+cod+local
   dbseek(cFilSB2+cB1Cod+cB1LocPad)
   nSaldoB2:= SaldoSB2()
return lRet
//***********************************************
static function VldB8
   local lRet:=.f.
   lB8Ok:= .f.
   lB8Novo:=.f.
   if empty(cB8LoteCtl)
      lB8Ok:= .t.
      lRet := .t.
   else
      dbselectarea("SB8")
      dbsetorder(3)  // filial+produto+local+lotectl
      dbseek(cFilSB8+cB1Cod+cB1LocPad+cB8LoteCtl)
      if found()
         lRet    :=.t.
         lB8Ok   :=.t.
         nSaldoB8:=sb8->b8_saldo
         dDataFab:=SB8->B8_DATA
      else
         lB8Novo :=msgnoyes("Lote Nao localizado para o produto!", "Criar novo lote ?")
         lB8Ok:= lB8Novo
         lRet := lB8Novo
      endif
   endif   
return lRet
//***********************************************
static function VldBF
   local lRet:=.f.
   lBFOk :=.f.
   lBfNovo:=.f.
   if empty(cBFLocaliz)
      lBFOk :=.t.
      lRet  := .t.
   else
      dbselectarea("SBF")  // filial+local+localiz+produto
      dbsetorder(1)
      dbseek(cFilSBF+cB1LocPad+cBFLocaliz+cB1Cod)
      if found()
         lRet    :=.t.
         lBFOk   :=.t.
         nSaldoBF:=sbf->bf_quant
      else
         lBfNovo :=msgnoyes("Endereco Nao localizado para o produto!", "Criar novo Endereco ?")
         lBFOk:= lBfNovo
         lRet := lBfNovo
      ENDIF
   endif   
return lRet
//***********************************************
static function Executa
   if lB8Novo .or. lBfNovo
      if empty(cBFLocaliz) .or. empty(cB8LoteCtl) .or. empty(dDataFab)
         alert("Para  INCLUSAO, Endereco, Lote e Dt.Fab. devem ser informados")
         return .t.
      endif
   endif
   if lB2Ok .and. lBFOk .and. lB8Ok 
      //
      conout(replicate("*",80))
      conout("Ajuste Forcado de Estoque - Usuario : "+UsrRetName(RetCodUsr())+" - "+dtoc(date())+" - "+time())
      conout("Produto: "+cb1cod+" Local: "+cB1LocPad+" Descricao: "+cB1Desc)
      conout("   Saldo Antes: "+transform(sb2->b2_qatu, "@E 999,999,999.999"))
      conout("   Endereco...: "+cBFLocaliz+" Antes: "+transform(sbf->bf_quant, "@E 999,999,999.999"))
      conout("   Lote.......: "+cB8LoteCtl+" Antes: "+transform(sb8->b8_saldo, "@E 999,999,999.999"))
      conout("   ------------")
      //
      if sbf->bf_localiz==cBFLocaliz .and. nBFQuant<>0 .and. !lBfNovo
         dbselectarea("SBF")
         reclock("SBF", .f.)
         sbf->bf_quant:=sbf->bf_quant+nBFQuant
         MSUNLOCK()
      elseif lBfNovo
         // cria endereco
         dbselectarea("SBF")
         reclock("SBF", .t.)
         sbf->bf_filial := xfilial("SBF")
         sbf->bf_produto:= sb1->b1_cod
         sbf->bf_local  := cb1locpad
         sbf->bf_prior  := 'ZZZ'
         sbf->bf_localiz:= cBFLocaliz
         sbf->bf_lotectl:= cB8LoteCtl
         sbf->bf_quant  := nBFQuant
         //sbf->bf_estfis := "?????"
         MSUNLOCK()
         dbselectarea("SBJ")
         reclock("SBJ", .t.)
         sbj->bj_filial := xfilial("SBJ")
         sbj->bj_cod    := sbf->bf_produto
         sbj->bj_local  := sbf->bf_local
         sbj->bj_data   := dDataFab
         sbj->bj_qini   := nBFQuant
         sbj->bj_lotectl:= sbf->bf_lotectl
         sbj->bj_dtvalid:= ctod('01/01/2049')
         msunlock()
      endif   
      //
      if sb8->b8_lotectl==cB8LoteCtl .and. nB8Saldo<>0 .and. !lB8Novo
         dbselectarea("SB8")
         reclock("SB8", .f.)
         sb8->b8_saldo:=sb8->b8_saldo+nB8Saldo
         MSUNLOCK()
      elseif lB8Novo
         dbselectarea("SB8")
         reclock("SB8", .t.)
         sb8->b8_filial :=xfilial("SB8")
         sb8->b8_qtdori :=nB8Saldo
         sb8->b8_produto:=sb1->b1_cod
         sb8->b8_local  :=cb1locpad
         sb8->b8_data   :=dDataFab
         sb8->b8_dtvalid:=ctod('01/01/2049')
         sb8->b8_dfabric:=dDataFab
         sb8->b8_saldo  :=nB8SAldo
         sb8->b8_lotectl:=cB8Lotectl
         sb8->b8_doc    :=''
         sb8->b8_serie  :=''
         sb8->b8_clifor :=''
         sb8->b8_loja   :=''
         msunlock()
         dbselectarea("SBK")
         reclock("SBK", .t.)
         sbk->bk_filial := xfilial("SBK")
         sbk->bk_cod    := sb8->b8_produto
         sbk->bk_local  := sb8->b8_local
         sbk->bk_data   := sb8->b8_data
         sbk->bk_qini   := nB8Saldo
         sbk->bk_lotectl:= sb8->b8_lotectl
         sbk->bk_localiz:= cbflocaliz
         msunlock()
      endif   
      //
      if nB2QAtu<>0
         dbselectarea("SB2")
         dbsetorder(1)
         dbseek(cFilSB2+cB1Cod+cB1LocPad)
         reclock("SB2", .f.)
         sb2->b2_qatu:=sb2->b2_qatu+nB2QAtu
         MSUNLOCK()
      endif   
      //
      conout("   Saldo DEPOIS: "+transform(sb2->b2_qatu, "@E 999,999,999.999"))
      conout("   Endereco....: "+cBFLocaliz+" Depois: "+transform(sbf->bf_quant, "@E 999,999,999.999"))
      conout("   Lote........: "+cB8LoteCtl+" Depois: "+transform(sb8->b8_saldo, "@E 999,999,999.999"))
      conout(replicate("*",80))
      //
      oDlgAj:End()
   else
      alert("Lote, Produto ou Endereço Invalido !")
      return
   endif
return
//***********************************************
