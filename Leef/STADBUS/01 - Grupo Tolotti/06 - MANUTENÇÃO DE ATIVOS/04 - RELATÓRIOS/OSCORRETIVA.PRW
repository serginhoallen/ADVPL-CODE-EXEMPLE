//{IX} ================================================================================
//{IX} 000014 = USER FUNCTION OSCORRET
//{IX} 000119 = static function quebra(mmoobs)
//{IX} 000133 = STATIC FUNCTION IMPST1
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPrintSetup.ch"
USER FUNCTION OSCORRET
   local osarea:=getarea()
   Local lAdjustToLegacy := .F.
   Local lDisableSetup := .T.
   Local cLocal := "\spool"
   Local oPrinter
   Local lo
   local npag:=1
   Private pNumOs:=stj->tj_ordem
   //
   dbselectarea("STJ")
   dbsetorder(1)  // filial+ordem
   dbseek(xFilial("STJ")+pNumOs)
   //
   oPrinter:=FWMSPrinter():New("CORRETIVA", IMP_PDF, lAdjustToLegacy,cLocal, lDisableSetup, , , , , , .F., )
   oFont07N   := TFontEx():New(oPrinter,"Arial",06,06,.T.,.T.,.F.)// 2
   oFont08N   := TFontEx():New(oPrinter,"Arial",06,06,.T.,.T.,.F.)// 5
   oFont09N   := TFontEx():New(oPrinter,"Arial",08,08,.T.,.T.,.F.)// 6
   oFont10N   := TFontEx():New(oPrinter,"Arial",08,08,.T.,.T.,.F.)// 1
   oFont11N   := TFontEx():New(oPrinter,"Arial",10,10,.T.,.T.,.F.)// 11
   oFont12N   := TFontEx():New(oPrinter,"Arial",11,11,.T.,.T.,.F.)// 12
   oFont18N   := TFontEx():New(oPrinter,"Arial",17,17,.T.,.T.,.F.)// 12
   oFont07    := TFontEx():New(oPrinter,"Arial",06,06,.F.,.T.,.F.)// 3
   oFont08    := TFontEx():New(oPrinter,"Arial",07,07,.F.,.T.,.F.)// 4
   oFont09    := TFontEx():New(oPrinter,"Arial",08,08,.F.,.T.,.F.)// 7
   oFont10    := TFontEx():New(oPrinter,"Arial",09,09,.F.,.T.,.F.)// 8
   oFont14    := TFontEx():New(oPrinter,"Arial",14,14,.F.,.T.,.F.)// 8
   oFont11    := TFontEx():New(oPrinter,"Arial",10,10,.F.,.T.,.F.)// 9
   oFont12    := TFontEx():New(oPrinter,"Arial",11,11,.F.,.T.,.F.)// 10
   oFontPN    := TFont():New("Courier New"     ,13,13,,.T.,,,,.F.,.F.)
   oFontMN := TFont():New("Courier New",18,18,,.T.,,,,.F.,.F.)
   oFontGN := TFont():New("Courier New",20,20,,.T.,,,,.F.,.F.)
   oFontZ1 := TFont():New("Times New Roman",11,11,,.T.,,,,.F.,.F.)
   oFontZ2 := TFont():New("Times New Roman",11,11,,.F.,,,,.F.,.F.)
   oFontZ3 := TFont():New("Arial Black",32,32,,.T.,,,,.F.,.F.)
   oPrinter:StartPage()
   //
   //oPrinter:Say(080, 040, "oFont12N - Ordem de Serviço de Manutenção", oFont12N:oFont)
   //oPrinter:Say(160, 040, "oFont18N - Ordem de Serviço de Manutenção", oFont18N:oFont)
   //oPrinter:Say(240, 040, "oFontPN - Ordem de Serviço de Manutenção", oFontPN)
   //oPrinter:Say(320, 040, "oFontMN - Ordem de Serviço de Manutenção", oFontMN)
   //oPrinter:Say(400, 040, "oFontGN - Ordem de Serviço de Manutenção", oFontGN)
   //oPrinter:Say(480, 040, "oFontZ1 - Ordem de Serviço de Manutenção", oFontZ1)
   //oPrinter:Say(560, 040, "oFontZ2 - Ordem de Serviço de Manutenção", oFontZ2)
   //oPrinter:Say(640, 040, "oFontZ3 - Ordem de Serviço de Manutenção", oFontZ3)
   //oPrinter:EndPage()
   //oPrinter:StartPage()
   //
   oPrinter:Box(120,030,770,560)
   oPrinter:Line(228,030,228,560)
   oPrinter:Line(351,030,351,560)
   oPrinter:Line(438,030,438,560)
   oPrinter:Line(669,030,669,560)
   if left(cFilAnt,2)=='01'
      oPrinter:SayBitMap(122,032,"\System\logostad.BMP",140,048)
   else
      oPrinter:SayBitMap(122,032,"\System\logocone.BMP",140,048)
   endif   
   oPrinter:Say(135, 160, "Ordem de Serviço de Manutenção", oFontGN)
   oPrinter:Say(135, 510, "Pág. "+padl(npag,3,'0'), oFont10:oFont)
   oPrinter:Say(180, 040, "Filial : "+stj->tj_Filial, oFont10:oFont)
   oPrinter:Say(195, 040, "Plano : "+stj->tj_plano, oFont10:oFont)
   oPrinter:Say(195, 125, "O.S. : "+pnumos, oFontZ3)
   oPrinter:Say(210, 040, "Previsão :", oFont10:oFont)
   oPrinter:Say(210, 090, "Inicio : "+dtoc(stj->tj_dtmpini)+" "+stj->tj_hompini, oFont10:oFont)
   oPrinter:Say(210, 246, "Fim : "   +dtoc(stj->tj_dtmpfim)+" "+stj->tj_hompfim, oFont10:oFont)
   oPrinter:Say(210, 420, "Emissão : "+dtoc(stj->tj_dtorigi), oFont10:oFont)
   bs:=145
   be:=400
   bt:=150  // tamanho
   ba:=030  // altura
   oPrinter:Box(bs-5,be-15,bs+ba+12,be+bt+7)
   oPrinter:Ean13(bs,be,PADL("1"+pnumos,12,'0'),bt,ba)
   //--------------------------------------------------
   oPrinter:Say(249, 040, "Bem:", oFont10:oFont)
   oPrinter:Say(255, 105, stj->tj_codbem, oFontZ3)
   dbselectarea("ST9")
   dbsetorder(1)  // filial+codbem
   dbseek(xfilial("ST9")+stj->tj_codbem)
   oPrinter:Say(255, 420, st9->t9_placa, oFontZ3)
   oPrinter:Say(275, 040, alltrim(st9->t9_nome), oFont10:oFont)
   oPrinter:Say(300, 040, "C.Custo :", oFont10:oFont)
   oPrinter:Say(300, 130, stj->tj_ccusto, oFont10:oFont)
   dbselectarea("CTT")
   dbsetorder(1) // filial + custo
   dbseek(xFilial("CTT")+stj->tj_ccusto)
   oPrinter:Say(300, 200, ctt->ctt_desc01, oFont10:oFont)
   oPrinter:Say(315, 040, "Unidade Op.:" , oFont10:oFont)
   dbseek(xFilial("CTT")+left(stj->tj_ccusto,4)+' ')
   if found()
      oPrinter:Say(315, 130, ctt->ctt_custo , oFont10:oFont)
      oPrinter:Say(315, 200, ctt->ctt_desc01, oFont10:oFont)
   endif   
   //--------------------------------------------------
   oPrinter:Say(345, 250, "Manutenção", oFont12N:oFont)
   oPrinter:Say(363, 040, "Serviço..:", oFont10:oFont)
   dbselectarea("ST4")
   dbsetorder(1)  // filial+servico
   dbseek(xfilial("ST4") +stj->tj_servico )
   oPrinter:Say(363, 105, stj->tj_servico+"  "+st4->t4_nome, oFont10:oFont)
   //--------------------------------------------------
   oPrinter:Say(430, 255, "Observação", oFont12N:oFont)
   oPrinter:Say(450, 040, "Descrição da OS:", oFont10:oFont)
   mmoobs:=stj->tj_observa
   for lo:=1 to 14
      mmolin:=quebra(@mmoobs)
      oPrinter:Say(435+(lo*15), 100, mmolin, oFont14:oFont)
   next
   //--------------------------------------------------
   oPrinter:Say(660, 255, "Ocorrências", oFont12N:oFont)
   oPrinter:Say(690, 040, "Tarefa", oFont10:oFont)
   oPrinter:Say(690, 140, "Ocorrência", oFont10:oFont)
   oPrinter:Say(690, 240, "Causa", oFont10:oFont)
   oPrinter:Say(690, 340, "Solução", oFont10:oFont)
   for lo:=1 to 5
      llo:=690+(15*lo)
      oPrinter:Line(llo,040,llo,130)
      oPrinter:Line(llo,140,llo,230)
      oPrinter:Line(llo,240,llo,330)
      oPrinter:Line(llo,340,llo,430)
   next
   oPrinter:EndPage()
   oPrinter:Preview()
   restarea(osarea)
RETURN
//********************************************
static function quebra(mmoobs)
   local pcr:=at(chr(13), mmoobs)
   if empty(mmoobs)
      return ""
   endif
   if pcr==0  // nao tem mais quebras
      mmolin:=mmoobs
      mmoobs:=""
   else
      mmolin:=left(mmoobs,pcr-1)
      mmoobs:=alltrim(substr(mmoobs,pcr+1,250))
   endif
return mmolin
//*************************************************
User FUNCTION IMPST1  //  imprime etiquetas com barras do ST1 - Cadastro de funcionarios.
   //chamada do 
   Local lAdjustToLegacy := .F.
   Local lDisableSetup := .T.
   Local cLocal := "\spool"
   Local oPrinter
   LOCAL nn
   local etilin, eticol, nSel
   local numetq:=0
   Private cPerg:= "IMPETIQST1"
   Private aPerg:={}
   Private filst1:=xfilial("ST1")
   private aFuncs:={}
   //              1      2                3         4     5        6        7           8    9        0          1       2       3
   //..   Grupo    Ordem, Pergunt        , Variavl , Tipo, Tamanho, Decimal, Var01     , GSC, F3      ,valid    , presel, def01 , def02   .....
   aAdd( aPerg , { "01" , "Funcionario De ", "mv_ch1", "C" ,  6     , 0      , "MV_PAR01", "G", "ST1"   ,""       , 0     , ""    , ""      })
   aAdd( aPerg , { "02" , "Funcionario Ate", "mv_ch2", "C" ,  6     , 0      , "MV_PAR02", "G", "ST1"   ,""       , 0     , ""    , ""      })
   DbSelectArea("SX1")
   DbSetOrder(1)
   For nn := 1 to Len( aPerg )
      If !DbSeek(cPerg + aPerg[nn,1] )
         RecLock("SX1",.t.)
         SX1->X1_GRUPO   := cPerg
         SX1->X1_ORDEM   := aPerg[nn,01]
         SX1->X1_PERGUNT := aPerg[nn,02]
         SX1->X1_VARIAVL := aPerg[nn,03]
         SX1->X1_TIPO    := aPerg[nn,04]
         SX1->X1_TAMANHO := aPerg[nn,05]
         SX1->X1_DECIMAL := aPerg[nn,06]
         SX1->X1_VAR01   := aPerg[nn,07]
         SX1->X1_GSC     := aPerg[nn,08]
         SX1->X1_F3      := APERG[nn,09]
         SX1->X1_VALID   := APERG[nn,10]
         SX1->X1_PRESEL  := APERG[nn,11]
         SX1->X1_DEF01   := APERG[nn,12]
         SX1->X1_DEF02   := APERG[nn,13]
         MsUnlock()
      endif
   next   
   If !Pergunte(cPerg,.T.,"Etiquetas de Funcionarios-(A4 3x10)")
      Return
   Endif
   //
   dbselectarea("ST1")
   dbsetorder(1)
   dbseek(filst1)
   do while !eof() .and. filst1==st1->t1_filial
      if st1->t1_codfunc>=mv_par01 .and. st1->t1_codfunc<=MV_PAR02
         aadd(aFuncs, {PADL(alltrim(st1->t1_codfunc),12,'0'), left(st1->t1_nome,25)})
      endif
      dbskip()
   enddo
   //
   oPrinter:=FWMSPrinter():New("BARRAFUN", IMP_PDF, lAdjustToLegacy,cLocal, lDisableSetup, , , , , , .F., )
   oFont10 :=TFontEx():New(oPrinter,"Arial",09,09,.F.,.T.,.F.)// 8
   oPrinter:StartPage()
   bt:=100  // tamanho
   ba:=030  // altura
   numetq:=1
   nsel:=len(aFuncs)
   do while numetq<=nsel
      bs:=040
      be:=040
      for etilin:=1 to 10
         for eticol:=1 to 3
            oPrinter:Ean13(bs,be,afuncs[numetq][1],bt,ba)
            oPrinter:Say(bs+45, be, afuncs[numetq][2], oFont10:oFont)
            numetq:=numetq+1
            be:=be+200
            if numetq>nsel
               exit
            endif
         Next
         bs:=bs+75
         be:=040
         if numetq>nsel
            exit
         endif
      next
      oPrinter:EndPage()
      oPrinter:StartPage()
   enddo
   oPrinter:EndPage()
   oPrinter:Preview()
RETURN
//***************************************************
