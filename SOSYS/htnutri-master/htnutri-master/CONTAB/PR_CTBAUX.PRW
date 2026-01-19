//{HT} ================================================================================
//{HT} 000014 = User Function CTMP
//{HT} 000075 = Static Function idFor
//{HT} 000092 = static function ctmpg
//{HT} 000193 = User Function CtbTab
//{HT} 000213 = User Function LimpaCtb
//{HT} 000341 = static function TipoOk(pt)
//{HT} 000353 = User Function LP650001()
//{HT} 000385 = User Function CmpVerb(pcc, pAPos, pANeg, pMostra)
//{HT} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
User Function CTMP
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: CTMP
   //INICIO: 00/00/00
   //APL001: Inclusão de Multiparcela a PAGAR
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Private cFornece   := Space(6)
   Private cNaturez   := Space(10)
   Private cNomFor    := Space(25)
   Private cNum       := Space(9)
   Private nParcela   := 1
   Private cTipo      := Space(3)
   Private dVencto    := CtoD(" ")
   Private dEmissa    := CtoD(" ")
   Private nDia       := 0
   Private nInterv    := 0
   Private nNumParc   := 0
   Private nValor     := 0
   Private cHist   := Space(50)
   Private cCCD   := Space(09)
   SetPrvt("oDlgmp","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oSay8","oSay9","oSay10","oSay11","oSay12","oGet1")
   SetPrvt("oGet3","oGet4","oGet5","oGet6","oGet7","oGet8","oGet9","oGet10","oGet11","oGet12","oGet13","oBtn1","oGet14","oSay14", "oBtn2")
   oDlgmp     := MSDialog():New( 088,232,444,672,"Inclusão de Multiparcela a PAGAR-CTMP",,,.F.,,,,,,.T.,,,.T. )
   oSay1      := TSay():New( 012,012,{||"Parcela Inic"}  ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 024,012,{||"Numero"}    ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay3      := TSay():New( 036,012,{||"Fornecedor"}   ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay12     := TSay():New( 048,012,{||"Dt.Emissão"}  ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
   oSay5      := TSay():New( 048,120,{||"1º Vencimento"}  ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,036,008)
   oSay4      := TSay():New( 060,012,{||"Vlr.Parcela"}  ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay6      := TSay():New( 072,012,{||"Nº Parcelas"}  ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay7      := TSay():New( 084,012,{||"Intervalo (Dias)"} ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oSay8      := TSay():New( 096,012,{||"OU Dia Fixo Venc"} ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay9      := TSay():New( 108,012,{||"Natureza"}   ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay10     := TSay():New( 120,012,{||"CC"}     ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay11     := TSay():New( 132,012,{||"Historico"}   ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay14     := TSay():New( 120,130,{||"Tipo"}     ,oDlgmp,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 012,056,{|u| If(PCount()>0,nParcela:=u,nParcela)},oDlgmp,020,008,'99'      ,{||nParcela>=1},CLR_BLACK,CLR_WHITE    ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""  ,"nParcela",,)
   oGet2      := TGet():New( 024,056,{|u| If(PCount()>0,cNum:=u,cNum)}   ,oDlgmp,060,008,'@!'      ,{||!empty(cNum)},CLR_BLACK,CLR_WHITE    ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""  ,"cNum",,)
   oGet3      := TGet():New( 036,056,{|u| If(PCount()>0,cFornece:=u,cFornece)},oDlgmp,060,008,'@!'      ,{||IDFOR()},CLR_BLACK,CLR_WHITE      ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA2" ,"cFornece",,)
   oGet4      := TGet():New( 036,120,{|u| If(PCount()>0,cNomFor:=u,cNomFor)}  ,oDlgmp,100,008,'@!'      ,,CLR_BLACK,CLR_WHITE         ,,,,.T.,"",,,.F.,.F.,,.T.,.F.,""  ,"cNomFor",,)
   oGet13     := TGet():New( 048,056,{|u| If(PCount()>0,dEmissa:=u,dEmissa)}  ,oDlgmp,060,008,''       ,{||dEmissa<=dDatabase .and. !empty(dEmissa)},CLR_BLACK,CLR_WHITE  ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""  ,"dEmissa",,)
   oGet6      := TGet():New( 048,160,{|u| If(PCount()>0,dVencto:=u,dVencto)}  ,oDlgmp,060,008,''       ,{||dVencto>=dDatabase},CLR_BLACK,CLR_WHITE  ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""  ,"dVencto",,)
   oGet5      := TGet():New( 060,056,{|u| If(PCount()>0,nValor:=u,nValor)}   ,oDlgmp,060,008,'9,999,999.99',,CLR_BLACK,CLR_WHITE         ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""  ,"nValor",,)
   oGet7      := TGet():New( 072,056,{|u| If(PCount()>0,nNumParc:=u,nNumParc)},oDlgmp,020,008,'99'      ,{||nNumParc>0},CLR_BLACK,CLR_WHITE     ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""  ,"nNumParc",,)
   oGet8      := TGet():New( 084,056,{|u| If(PCount()>0,nInterv:=u,nInterv)}  ,oDlgmp,020,008,'999'     ,{||nInterv>=0},CLR_BLACK,CLR_WHITE     ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""  ,"nInterv",,)
   oGet9      := TGet():New( 096,056,{|u| If(PCount()>0,nDia:=u    ,nDia    )},oDlgmp,060,008,'99'      ,{||nDia>=0 .and. nDia<=31},CLR_BLACK,CLR_WHITE ,,,,.T.,"",,{||nInterv==0},.F.,.F.,,.F.,.F.,"","nDia",,)
   oGet10     := TGet():New( 108,056,{|u| If(PCount()>0,cNaturez:=u,cNaturez)},oDlgmp,060,008,'9999999999' ,{||!empty(cNaturez)},CLR_BLACK,CLR_WHITE   ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SED" ,"cNaturez",,)
   oGet11     := TGet():New( 120,056,{|u| If(PCount()>0,cCCD:=u,cCCD)}     ,oDlgmp,020,008,'999999999'  ,{||!empty(cCCD)},CLR_BLACK,CLR_WHITE    ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"CTT" ,"cCCD",,)
   oGet12     := TGet():New( 132,056,{|u| If(PCount()>0,cHist:=u,cHist)}    ,oDlgmp,150,008,'@!'      ,,CLR_BLACK,CLR_WHITE         ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,""  ,"cHist",,)
   oGet14     := TGet():New( 120,160,{|u| If(PCount()>0,cTipo:=u,cTipo)}    ,oDlgmp,020,008,'@!'    ,{||TipoOk(cTipo)},CLR_BLACK,CLR_WHITE    ,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"" ,"cTipo",,)
   oBtn1      := TButton():New( 148,060,"GERA",oDlgmp,{||CTMPG()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2      := TButton():New( 148,120,"SAI",oDlgmp,{||oDlgmp:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlgmp:Activate(,,,.T.)
Return
//-----------------------------------------------------------------
Static Function idFor
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: IDFOR
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   DBSELECTAREA("SA2")
   DBSETORDER(1)
   DBSEEK(XFILIAL("SA2")+CFORNECE)
   cNomfor:=sa2->a2_nreduz
return !empty(cNomFor)
//---------------------------------------------------------
static function ctmpg
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: CTMPG
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   nCont  := 0
   cFornece := sa2->a2_cod
   cLoja    := sa2->a2_loja
   cNomeFor := sa2->a2_nreduz
   IF EMPTY(cNum) .OR. EMPTY(cFornece)
      ALERT("DADOS MÍNIMOS PARA CADASTRO NÃO FORAM INFORMADOS !")
      RETURN .T.
   ENDIF
   IF nInterv==0 .and. nDia==0
      ALERT("INFORME O INTERVALO >OU< O DIA FIXO PARA PARCELAS !")
      RETURN .T.
   ENDIF
   IF nDia>0 .and. DAY(dVencto)<>nDia
      ALERT("O DIA INFORMADO NÃO CONDIZ COM O 1º VENCIMENTO !")
      RETURN .T.
   ENDIF
   DBSELECTAREA("SA2")
   DBSETORDER(1)
   DBSEEK(XFILIAL("SA2")+CFORNECE)
   IF !FOUND()
      ALERT("FORNECEDOR INVÁLIDO !")
      RETURN
   ENDIF
   DBSELECTAREA("SED")
   DBSETORDER(1)
   DBSEEK(XFILIAL("SED")+CNATUREZ)
   IF !FOUND()
      ALERT("NATUREZA INVÁLIDA !")
      RETURN
   ENDIF
   lOk:=.t.
   dDataOld := dDataBase
   for ncont:=1 to nNumParc
      aGrvSe2 :={ { "E2_FILIAL"  , xFilial("SE2")  , Nil },;
      { "E2_PREFIXO" , "MAN"          , Nil },;
      { "E2_NUM"  , cNum            , Nil },;
      { "E2_PARCELA" , strzero(nParcela,2), Nil },;
      { "E2_TIPO"  , cTipo       , Nil },;
      { "E2_NATUREZ" , cNaturez       , Nil },;
      { "E2_FORNECE" , cFornece        , Nil },;
      { "E2_LOJA"    , cLoja       , Nil },;
      { "E2_NOMFOR" , cNomeFor        , Nil },;
      { "E2_EMISSAO" , dEmissa        , Nil },;
      { "E2_VENCTO" , dVencto         , Nil },;
      { "E2_VALOR"   , nValor          , Nil },;
      { "E2_HIST"    , cHist        , Nil },;
      { "E2_CCD"   , cCCD            , Nil }}
      lMsErroAuto := .f.
      nParcela+=1
      //dDataBase := dVencto   comentado para que o campo E2_EMIS1 seja preenchido com a data do lançamento.(hoje)  08/07/13 -
      // pedido por paulo roberto (contab)
      //Grava no Contas a Pagar
      msExecAuto({|x,y|FINA050(x,y)},aGrvSe2,3)
      If lMsErroAuto
         MostraErro()
         lVolta      := .t.
         lMsErroAuto := .f.
         lOk:=.f.
      EndIf
      if nInterv>0
         dVencto:=dVencto+nInterv
      elseif nDia>0
         dVencto+=26
         mesatu:=month(dvencto)
         for d:=1 to 10
            if DAY(dvencto)==nDia .or. month(dvencto)<>mesatu
               exit
            endif
            dVencto+=1
         next
      endif
   next
   DBCOMMITALL()
   dDataBase := dDataOld
   ALERT("PARCELAS INCLUÍDAS !")
   cFornece    := Space(6)
   cNaturez    := Space(10)
   cNomFor     := Space(25)
   cNum        := Space(9)
   cCC        := Space(9)
   cPrefixo    := Space(3)
   cTipo       := Space(3)
   nDia     := 0
   dVencto     := CtoD(" ")
   nInterv     := 0
   nNumParc    := 0
   nValor      := 0
   cHist   :=space(50)
Return
//-----------------------------------------------------------------
User Function CtbTab
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: CTBTAB
   //INICIO: Fevereiro/2010
   //APL001: Tabela de relacionamento de Lancamentos padrão e Centros de custo para definir conta contábil usada em CtbDef()
   //CHM001:
   //DEP001:
   //PAR001:
   //ALT001:
   //=====================================================//
   Local cVldAlt := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
   Local cVldExc := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
   Private cString := "ZCC"
   dbSelectArea("ZCC")
   DBOrderNickname("ZCC01")
   AxCadastro(cString,"Cadastro de . . .",cVldExc,cVldAlt)
Return
//----------------------------------------------------------------
User Function LimpaCtb
   //=====================================================//
   //NOMEAR: CTMP.PRW
   //NOMEFU: LIMPACTB
   //INICIO: 00/00/00
   //APL001: o que a funcao faz
   //CHM001: de onde e chamada
   //DEP001: quais funcoes chama
   //PAR001: quais parametros usa
   //ALT001: alteracoes feitas
   //=====================================================//
   ///*
   //para desbloquear coleta contabil quando "cair" o sistema no meio de uma importacao.
   //Machado 24/08/09
   //*/
   // alert("Está em USOGERAL.PRW, não está completa, fale com Machado")
   //Return
   dini:=ctod('06/01/2012')
   dfim:=ctod('03/02/2012')
   LIMPAFIN:=.T.
   LIMPANOTA:=.F.
   vtot:=vsub:=0
   //----------------------------
   vFilial:=XFILIAL("SF1")
   if limpanota
      DBSELECTAREA("SF1")
      DBSETORDER(1)
      DBSEEK(vFilial)
      vsub:=0
      do while !eof() .and. SF1->F1_filial==vFilial
         if sF1->F1_DTLANC>=dini .and. sF1->F1_DTLANC<=dfim
            RecLock("SF1",.f.)
            sF1->F1_DTLANC:=CTOD('')
            MSUnlock()
            vsub+=1
         endif
         dbskip()
      enddo
      vtot+=vsub
      ALERT("SF1 COMPLETO !"+str(vsub))
      //---------------------------
      DBSELECTAREA("SF2")
      DBSETORDER(1)
      DBSEEK(vFilial)
      vsub:=0
      do while !eof() .and. SF2->F2_filial==vFilial
         if sF2->F2_DTLANC>=dini .and. sF2->F2_DTLANC<=dfim
            RecLock("SF2",.f.)
            sF2->F2_DTLANC:=CTOD('')
            MSUnlock()
            vsub+=1
         endif
         dbskip()
      enddo
      vtot+=vsub
      ALERT("SF2 COMPLETO !"+str(vsub))
   endif
   //--------------------------
   if limpafin
      DBSELECTAREA("SE1")
      DBSETORDER(1)
      DBSEEK(vFilial)
      vsub:=0
      do while !eof() .and. Se1->e1_filial==vFilial
         if se1->e1_emis1>=dini .and. se1->e1_emis1<=dfim
            RecLock("SE1",.f.)
            se1->e1_la:=' '
            MSUnlock()
            vsub+=1
         endif
         dbskip()
      enddo
      vtot+=vsub
      ALERT("SE1 COMPLETO !"+str(vsub))
      //--------------------------
      DBSELECTAREA("SE2")
      DBSETORDER(1)
      DBSEEK(vFilial)
      vsub:=0
      do while !eof() .and. Se2->e2_filial==vFilial
         if se2->e2_emis1>=dini .and. se2->e2_emis1<=dfim
            RecLock("SE2",.f.)
            se2->e2_la:=' '
            MSUnlock()
            vsub+=1
         endif
         dbskip()
      enddo
      vtot+=vsub
      ALERT("SE2 COMPLETO !"+str(vsub))
      //--------------------------
      DBSELECTAREA("SE5")
      DBSETORDER(1)
      DBGOTOP()
      vsub:=0
      do while !eof()
         if (se5->e5_DATA>=dini .and. se5->e5_DATA<=dfim) .AND. SE5->E5_MSFIL==VFILIAL
            RecLock("SE5",.f.)
            se5->e5_la:=' '
            MSUnlock()
            vsub+=1
         endif
         dbskip()
      enddo
      vtot+=vsub
      ALERT("SE5 COMPLETO !"+str(vsub))
      //--------------------------
      DBSELECTAREA("SEF")
      DBSETORDER(1)
      DBGOTOP()
      vsub:=0
      do while !eof()
         if (seF->eF_DATA>=dini .and. seF->eF_DATA<=dfim) .AND. SEF->EF_MSFIL==VFILIAL
            RecLock("SEF",.f.)
            seF->eF_la:=' '
            MSUnlock()
            vsub+=1
         endif
         dbskip()
      enddo
      //--------------------------
      vtot+=vsub
      ALERT("SEF COMPLETO !"+str(vsub))
   endif
   ALERT("FIM"+str(vtot))
Return
//-------------------------------------------------
static function TipoOk(pt)
   ctipo:=posicione("SX5",1,xFilial("SX5")+"05"+cTipo,"X5_CHAVE")
   If empty(cTipo)
      alert("Informe um Tipo de Documento Válido !")
      return .f.
   endif
   IF cTipo=='FAT'
      alert("Use FTR para faturas")
      return .f.
   endif
return .t.
//*************************************************************
User Function LP650001()
   //=====================================================//
   //NOMEAR: CT5.PRW
   //NOMEFU: LP650001
   //INICIO: 13/02/15
   //APL001: Função para chamar string muito grande que não cabe no LP650001
   //CHM001: Lançamento Padrão
   //DEP001:
   //PAR001: nenhum
   //ALT001:
   //=====================================================//
   local retorno:=0
   // "IF(SD1->D1_TIPO$'D/B' .OR. SF4->F4_DUPLIC=='N' .OR. SF1->F1_ESPECIE$'RF   ',0"+;
   // ",IF(SUBSTR(SD1->D1_CF,2,3)$'351/352/353/556/922' .AND. SD1->D1_CF<>'1556',0"+;
   // ",(SD1->D1_TOTAL+SD1->D1_VALFRE+SD1->D1_ICMSRET+SD1->D1_VALIPI)"+"+SD1->D1_DESPESA-SD1->D1_VALDESC"+;
   // "-IF(SF4->F4_CREDIPI=='S',SD1->D1_VALIPI,0)"+;
   // "-SD1->D1_VALIMP5-SD1->D1_VALIMP6"+;
   // "-IF(SUBSTR(SD1->D1_CF,2,3)$'116/117/556',0,"+;
   // "IF(SF4->F4_CREDICM=='S',SD1->D1_VALICM,0))))"
   //RETORNO:=IF(SD1->D1_TIPO$'D/B' .OR. SF4->F4_DUPLIC=='N' .OR. SF1->F1_ESPECIE$'RF   ' .OR. (SF1->F1_ESPECIE='CTR  ' .AND. SF1->F1_FILIAL='21'),0,;
   //       IF(SUBSTR(SD1->D1_CF,2,3)$'351/352/353/556/922' .AND. SD1->D1_CF<>'1556',0,       ;
   //       (SD1->D1_TOTAL+SD1->D1_VALFRE+SD1->D1_ICMSRET+SD1->D1_VALIPI)+SD1->D1_DESPESA-SD1->D1_VALDESC- ;
   //   IF(SF4->F4_CREDIPI=='S',SD1->D1_VALIPI,0)-SD1->D1_VALIMP5-SD1->D1_VALIMP6-        ;
   //   IF(SUBSTR(SD1->D1_CF,2,3)$'116/117/556',0,IF(SF4->F4_CREDICM=='S',SD1->D1_VALICM,0))))
   RETORNO:=IF(SD1->D1_TIPO$'D/B' .OR. SF4->F4_DUPLIC=='N' .OR. ALLTRIM(SF1->F1_ESPECIE)$"CTR/CTE/RF",0,;
   IF(SUBSTR(SD1->D1_CF,2,3)$'351/352/353/556/922' .AND. SD1->D1_CF<>'1556',0,;
   (SD1->D1_TOTAL+SD1->D1_VALFRE+SD1->D1_ICMSRET+SD1->D1_VALIPI)+SD1->D1_DESPESA-SD1->D1_VALDESC-;
   IF(SF4->F4_CREDIPI=='S',SD1->D1_VALIPI,0)-SD1->D1_VALIMP5-SD1->D1_VALIMP6-;
   IF(SUBSTR(SD1->D1_CF,2,3)$'116/117/556',0,IF(SF4->F4_CREDICM=='S',SD1->D1_VALICM,0))))
return retorno
//******************************************************************//
User Function CmpVerb(pcc, pAPos, pANeg, pMostra)
   //=====================================================//
   //NOMEAR: CT5.PRW
   //NOMEFU: CMPVERB(PCC, PAPOS, PANEG)
   //INICIO: 02/10/2011
   //APL001: Compensa verbas em SRZ e retorna a diferença.
   //APL002: É executada tantas vezes quantas chamadas na tabela SRV->RV_LCTOP
   //CHM001: Lançamento Padrão
   //DEP001:
   //PAR001: PCC é o centro de custo.
   //PAR002: pAPos array com verbas positivas   pANeg array com vergas negativas
   //ALT001:
   //=====================================================//
   local Retorno:=0
   local ccArea:=GetArea()
   local e
   if pMostra==NIL
      pmostra:=.f.
   endif
   cQuery:="SELECT RZ_PD, RZ_VAL FROM SRZ010 WHERE D_E_L_E_T_=' ' AND RZ_FILIAL='"+XFILIAL("SRZ")+"'"
   cQuery+=" AND RZ_CC='"+PCC+"'"
   cQuery+=" AND RZ_MAT = 'zzzzzz'"
   cQuery+=" AND (RZ_PD='"+PAPOS[1]+"'"
   if len(papos)>1
      for e:=2 to len(papos)
         cQuery+=" OR RZ_PD='"+papos[e]+"'"
      next
   endif
   for e:=1 to len(paneg)
      cQuery+=" OR RZ_PD='"+paneg[e]+"'"
   next
   cQuery+=") ORDER BY RZ_CC"
   cQuery:= ChangeQuery( cQuery )
   dbUseArea(.t., 'TOPCONN', TCGenQry( ,,cQuery ), 'TW1', .t., .t. )
   dbgotop()
   retorno:=0
   do while !eof()
      if ascan(papos,tw1->rz_pd)>0
         retorno:=retorno+tw1->rz_val
      elseif ascan(paneg,tw1->rz_pd)>0
         retorno:=retorno-tw1->rz_val
      endif
      dbskip()
   enddo
   IF RETORNO<0
      RETORNO:=0
   ENDIF
   dbselectarea("TW1")
   dbclosearea()
   RestArea(ccArea)
Return retorno
//******************************************************************//
USER FUNCTION FIXC100
   //=====================================================//
   //NOMEAR: PR_CTBAUX.PRW
   //NOMEFU: FIXC100
   //INICIO: 08/03/18
   //APL001: CORRIGE CAMPO 17 TIPO DO FRETE DO REGISTRO C100 (SPED CONTRIBUIÇÕES)
   //CHM001:
   //DEP001:
   //PAR001: Machado/Paulo Roberto
   //ALT001:
   //=====================================================//
   Local nn				:=1
   Local aPerg 		:={}
   Local cPerg			:="FIXC100   "
   Private	nHandle	:= -1
   ALERT('Esta rotina corrige o tipo de frete do registro C100.')
   //..    Grupo    Ordem Perguntas             Variavel  Tipo Tam Dec Variavel  GSC  F3       Def01       Def02          Def03             Def04          Def05    Valid
   //..             1     2                     3         4    5   6   7          8   9        10          11             12                13             14      15   16    17
   aAdd( aPerg , { "01", "Arquivo Origem?", "mv_ch1", "C",  99, 0 ,"MV_PAR01","G" ,"","","","","","", "fDir()","",""})
   DbSelectArea("SX1")
   DbSetOrder(1)
   cPerg := Left( cPerg + Space(Len( SX1->X1_GRUPO )) , Len( SX1->X1_GRUPO ))
   If !DbSeek(cPerg )
      RecLock("SX1",.t.)
      Replace X1_GRUPO   With cPerg  , X1_ORDEM   With aPerg[nn,01],;
      X1_PERGUNT With aPerg[nn,02], X1_VARIAVL With aPerg[nn,03],;
      X1_TIPO    With aPerg[nn,04], X1_TAMANHO With aPerg[nn,05],;
      X1_DECIMAL With aPerg[nn,06], X1_VAR01   With aPerg[nn,07],;
      X1_GSC     With aPerg[nn,08], X1_F3      With aPerg[nn,09],;
      X1_Def01   With aPerg[nn,10], X1_Def02   With aPerg[nn,11],;
      X1_Def03   With aPerg[nn,12], X1_Def04   With aPerg[nn,13],;
      X1_Def05   With aPerg[nn,14], X1_Valid   With aPerg[nn,15]
      MsUnlock()
   Endif 
   If !Pergunte(cPerg,.t.,"Corrigir TPFRETE em C100")
      Return .t.
   EndIf
   arqlista:=alltrim(mv_par01)  
   nHandle	:=FCreate("C:\TEMP\CORRIGIDO.TXT")
   if nHandle=-1
  		alert('Nao foi possivel criar arquivo de saida !')
  	endif	
   if file(arqlista) .and. nHandle<>-1
		nlin:=0
	   arqlista:=FT_FUSE(arqlista)  
	   FT_FGOTOP()
	   While !FT_FEOF()   
	   	htolinha:= FT_FReadLn()
	      id:=left(htolinha,7)
			if id=="|C100|1"
				vlin:=alltrim(htolinha)
	      	vlinnova:=""
	      	nbarra:=0
	      	vfrete:=""
	      	for i:=1 to len(vlin)
	         	vcar:=substr(vlin,i,1)
	         	if vcar=="|"
	            	nbarra++
	         	endif
	         	if empty(vfrete)
	            	vlinnova:=vlinnova+vcar
	         	else
	            	vlinnova:=vlinnova+vfrete
	            	vfrete:=""
	            	nbarra++
	         	endif
	         	if nbarra==17
	            	vfrete:=substr(vlin,i+1,1)
	            	if vfrete=="1"
	              		vfrete:="0"
	            	elseif vfrete="2"
	              		vfrete:="1"
	            	endif
	         	endif
	     		next
	     		htolinha:=vlinnova
	  		elseif id=="x|C170|1"
	     		vlin:=alltrim(htolinha)
	     		vlinnova:=""
	     		nbarra:=0
	     		vfrete:=""
	     		for i:=1 to len(vlin)
	         	vcar:=substr(vlin,i,1)
	         	if vcar=="|"
	            	nbarra++
	         	endif
	         	if empty(vfrete)
	            	vlinnova:=vlinnova+vcar
	         	else
	            	vlinnova:=vlinnova+vfrete
	            	vfrete:=""
	            	nbarra++
	         	endif
	         	if nbarra==21
	            	vfrete:="999|"
		         endif
	     		next
	    		htolinha:=vlinnova
	  		endif                
	  		htolinha:=htolinha+chr(13)+chr(10)
	  		FWrite(nHandle,htolinha)
	  		FT_FSKIP()
	   enddo         
	   FT_FUSE()   
	   FClose(nHandle)
	   if file("C:\TEMP\CORRIGIDO.TXT")
		   alert("C:\TEMP\CORRIGIDO.TXT Criado com sucesso !")
		else
		   alert("Nao foi possivel criar arquivo !")
		endif   
	else
	   alert("Arquivo de origem não localizado !")
      alert(arqlista)
	endif		
return
//******************************************************************//           
