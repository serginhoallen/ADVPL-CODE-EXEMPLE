//{IX} ================================================================================
//{IX} 000022 = User Function MnCarga
//{IX} 000084 = Static Function MHoGetDad1
//{IX} 000105 = Static Function MCoGetDad1
//{IX} 000114 = Static Function TdOk(poGet)
//{IX} 000171 = User Function MnCgLiOk(poGet, _n)
//{IX} 000190 = User Function VldNota(poGet, _n)
//{IX} 000216 = Static Function ExecMan()
//{IX} 000224 = Static Function CrgDel()  // Faz a desmontagem dos itens deletados
//{IX} 000276 = Static Function CrgInc()  // Faz a Montagem da Carga
//{IX} 000328 = Static Function SelModo
//{IX} 000352 = static function PrepTela(cdTransp)
//{IX} 000358 = static function SelCarga  // seleciona cargas do OMS
//{IX} 000440 = static function limpa
//{IX} 000447 = static function FillCrg
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#Include "TopConn.ch"
User Function MnCarga
   // MANUTENÇÃO DE CARGA - LEEF - MACHADO - 02/11/21
   Local nOpc        := GD_INSERT+GD_DELETE+GD_UPDATE
   Local lConf       := .F.
   local _i
   Private nTpOper   := 2
   Private aColsSC5  := {}
   Private aHeadSC5  := {}
   Private cCarga    := Space(6)
   Private cdTransp  := Space(6)
   Private aNFInc    := {}
   Private aNFDel    := {}
   Private noGetDad1 := 0
   Private dsTransp  := ""
   Private cdVeicul  := space(8)


   Private aDados    := {}
   private filSF2    := xFilial("SF2")
   private filSD2    := xFilial("SD2")
   private filDAI    := xFilial("DAI")
   private filDAK    := xFilial("DAK")
   private filSA1    := xFilial("SA1")
   private filSC9    := xFilial("SC9")
   private filSA4    := xFilial("SA4")
   //
   SetPrvt("oDlg1","oSay1","oSay2","oSay3","oSay4","oCBox1","oCdTr","oBtnCrg","oCarga","oGetDad1","oBtn2")
   oDlg1      := MSDialog():New( 90,007,679,1354,"Manutenção de Carga (ML) 0811",,,.F.,,,,,,.T.,,,.T. )
   oRMenu1    := TRadMenu():New( 008,010,{"Carga Avulsa","Carga OMS","Desmontagem"},{|u| If(PCount()>0,nTpOper:=u,nTpOper)},oDlg1,,{|| SelModo() },CLR_BLACK,CLR_WHITE,"",,,072,17,,.F.,.F.,.T. )
   //
   oSay4      := TSay():New( 008,152,{||"Carga"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oCarga     := TGet():New( 008,188,{|u| If(PCount()>0,cCarga:=u,cCarga)},oDlg1,036,008,'',{||limpa()},CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cCarga",,)
   oBtn4      := TButton():New( 008,224,"...",oDlg1,{||SelCarga()},012,012,,,,.T.,,"",,,,.F. )
   //
   oSay1      := TSay():New( 008,256,{||"Transportadora"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oCdTr      := TGet():New( 008,300,{|u| If(PCount()>0,cdTransp:=u,cdTransp)},oDlg1,032,008,'',{|| PrepTela(cdTransp) },CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA4","cdTransp",,)
   oSay2      := TSay():New( 008,340,{||dsTransp},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,168,008)
   //
   oSay3      := TSay():New( 032,152,{||"Veiculo :"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 032,188,{|u| If(PCount()>0,cdVeicul:=u,cdVeicul)},oDlg1,036,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"DA3","cdVeicul",,)
   //
   oBtnCrg    := TButton():New( 028,536,"Carrega",oDlg1,{||FillCrg()},037,012,,,,.T.,,"",,,,.F. )
   //
   MHoGetDad1()
   MCoGetDad1()
   oGetDad1   := MsNewGetDados():New(050,004,260,678,nOpc,"U_MnCgLiOk(oGetDad1,oGetDad1:oBrowse:nAt)","U_TdOk()",,{"F2_CHVNFE","C9_NFISCAL","C9_SERIENF"},0,99,"U_VldNota(oGetDad1,oGetDad1:oBrowse:nAt)",/*superdel*/,/*delok*/ ,oDlg1,aHeadSC5,aColsSC5)
   oBtn2      := TButton():New( 268,392,"OK",oDlg1,{|| iif (TdOk(oGetDad1),(lConf := .T., oDlg1:End()),nil) },037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 268,464,"Cancelar",oDlg1,{|| (lConf := .F., oDlg1:End())        },037,012,,,,.T.,,"",,,,.F. )
   oDlg1:Activate(,,,.T.)
   if lConf
      nPosDel:=Len(oGetDad1:aCols[1])
      nPosF2C:=GdFieldPos("F2_CARGA"  ,aHeadSC5)
      nPosC9F:=GdFieldPos("C9_NFISCAL",aHeadSC5)
      nPosC9S:=GdFieldPos("C9_SERIENF",aHeadSC5)
      For _i := 1 to Len (oGetDad1:aCols)
         if !empty(oGetDad1:aCols[_i,nPosC9F])
            IF !(oGetDad1:aCols[_i,nPosDel]) .AND. empty(oGetDad1:aCols[_i, nPosF2C]) // so inclui quem nao tem carga
               aAdd (aNFInc,{oGetDad1:aCols[_i,nPosC9F],oGetDad1:aCols[_i,nPosC9S]})
            elseif nTpOper==3
               aAdd (aNFDel,{oGetDad1:aCols[_i,nPosC9F],oGetDad1:aCols[_i,nPosC9S]})
            endif
         endif
      next
      IF (Len(aNFInc) + Len(aNFDel)) > 0
         ExecMan()
      endif
   endif
Return
//***************************************************
Static Function MHoGetDad1
   local aCampos:={"F2_CHVNFE", "DAI_COD","A1_MUN","C9_PEDIDO","C9_NFISCAL","C9_SERIENF","C9_CLIENTE","C9_LOJA","C9_MNOMCLI","F2_CARGA"}
   local c:=0
   DbSelectArea("SX3")
   DbSetOrder(2)  // campo
   for c:=1 to len(aCampos)
      DbSeek(aCampos[c])
      noGetDad1++
      Aadd(aHeadSC5,{Trim(X3Titulo()),;
      SX3->X3_CAMPO,;
      SX3->X3_PICTURE,;
      SX3->X3_TAMANHO,;
      SX3->X3_DECIMAL,;
      "",;
      "",;
      SX3->X3_TIPO,;
      "",;
      "" } )
   next
Return
//***************************************************
Static Function MCoGetDad1
   local nI
   Aadd(aColsSC5,Array(noGetDad1+1))
   For nI := 1 To noGetDad1
      aColsSC5[1][nI] := CriaVar(aHeadSC5[nI][2])
   Next
   aColsSC5[1][noGetDad1+1] := .F.
Return
//***************************************************
Static Function TdOk(poGet)
   Local lRet  := .T.
   Local cMsg  := ""
   Local aColOrd := aClone(poGet:aCols)
   Local _i
   local _x
   IF lRet .and. nTpOper<3
      xx := 0
      For _x := 1 to Len(poGet:aCols)
         IF !(poGet:aCols[_x,Len(poGet:aCols[_x])]) .and. !empty(poGet:aCols[_x,5])
            xx++
         endif
      next
      IF xx == 0
         cMsg += "Para a montagem da carga, Notas devem ser informadas." + CHR(13)+CHR(10)
         lRet := .F.
      endif
      IF Empty(cdTransp)
         cMsg += "Para a montagem da carga, a transportadora deve ser informada." + CHR(13)+CHR(10)
         lRet := .F.
      endif
   endif
   IF lRet .and. nTpOper==3
      xx := 0
      For _x := 1 to Len(poGet:aCols)
         IF poGet:aCols[_x,Len(poGet:aCols[_x])]
            xx++
         endif
      next
      IF xx == 0
         cMsg += "Para a desmontagem da carga, alguma nota deve ser deletada." + CHR(13)+CHR(10)
         lRet := .F.
      endif
   endif
   IF lRet
      aSort (aColOrd,,,{|x,y| x[1] > y[1] })
      _cPedAnt := ""
      For _i := 1 to Len(aColOrd)
         //Para verificar se a Linha esta deletada
         IF !GdDeleted( _i , poGet:aHeader , aColOrd )
            IF _cPedAnt == aColOrd[_i,1]
               IF Empty (cMsg)
                  cMsg := "Notas(s) não pode(m) estar duplicada(s). " + CHR(13)+CHR(10) + aColOrd[_i,1]
               else
                  cMsg += CHR(13)+CHR(10) + aColOrd[_i,1]
               endif
               lRet := .F.
            endif
            _cPedAnt := aColOrd[_i,1]
         endif
      next
   endif
   IF !lRet
      MsgStop(cMsg)
   endif
Return lRet
//***************************************************
User Function MnCgLiOk(poGet, _n)
   Local lRet   := .T.
   Local cNF    := GdFieldGet("C9_NFISCAL",_n,.T.,poGet:aHeader,poGet:aCols)
   Local cSerie := GdFieldGet("C9_SERIENF",_n,.T.,poGet:aHeader,poGet:aCols)
   if empty(cnf) .and. empty(cserie)
      return .t.
   endif
   lRet := GDCheckKey( {"C9_NFISCAL","C9_SERIENF"} , 4 , {} , "A NF não pode ser informada mais de uma vez." , .T. )
   IF lRet
      DbSelectArea("SF2")
      DbSetOrder(1)
      dbSeek(filSF2 + cNF + cSerie)
      IF !found()
         MsgStop("Nota Fiscal informada não existe.")
         lRet := .F.
      elseif !Empty(SF2->F2_CARGA) .and. nTpOper<>3
         MsgStop("Nota Fiscal informada em outra carga.")
         lRet := .F.
      endif
   endif
Return lRet
//***************************************************
User Function VldNota(poGet, _n)
   Local lRet   := .T.
   Local cNF    := GdFieldGet("C9_NFISCAL",_n,.T.,poGet:aHeader,poGet:aCols)
   Local cSerie := GdFieldGet("C9_SERIENF",_n,.T.,poGet:aHeader,poGet:aCols)
   Local cChvNfe:= GdFieldGet("F2_CHVNFE",_n,.T.,poGet:aHeader,poGet:aCols)
   IF !Empty(cChvNfe)
      DbSelectArea("SF2")
      DbOrderNickName("CHVNFE")
      dbSeek(filSF2 + cChvNfe)
      GdFieldPut("C9_NFISCAL"  ,SF2->F2_DOC     ,_n,poGet:aHeader,poGet:aCols)
      GdFieldPut("C9_SERIENF"  ,SF2->F2_SERIE    ,_n,poGet:aHeader,poGet:aCols)
      GdFieldPut("C9_CLIENTE"  ,SF2->F2_CLIENTE ,_n,poGet:aHeader,poGet:aCols)
      GdFieldPut("C9_LOJA"     ,SF2->F2_LOJA  ,_n,poGet:aHeader,poGet:aCols)
      GdFieldPut("C9_MNOMCLI"  ,Posicione("SA1",1,filSA1 + SF2->F2_CLIENTE+SF2->F2_LOJA,"A1_NOME")  ,_n,poGet:aHeader,poGet:aCols)
   elseIF !empty(cNF+cSerie)
      DbSelectArea("SF2")
      DbSetOrder(1)
      dbSeek(filSF2 + cNF + cSerie)
      GdFieldPut("F2_CHVNFE"  ,SF2->F2_CHVNFE ,_n,poGet:aHeader,poGet:aCols)
      GdFieldPut("C9_CLIENTE" ,SF2->F2_CLIENTE ,_n,poGet:aHeader,poGet:aCols)
      GdFieldPut("C9_LOJA"    ,SF2->F2_LOJA  ,_n,poGet:aHeader,poGet:aCols)
      GdFieldPut("C9_MNOMCLI" ,Posicione("SA1",1,filSA1 + SF2->F2_CLIENTE+SF2->F2_LOJA,"A1_NOME")  ,_n,poGet:aHeader,poGet:aCols)
   endif
   oGetDad1:oBrowse:bEditCol :={ || oGetDad1:oBrowse:GoDown(),oGetDad1:oBrowse:nColPos := 1 }
Return lRet
//***************************************************
Static Function ExecMan()
   IF nTpOper==3
      Processa ( {|| CrgDel() },"Processando a desmontagem, aguarde...")
   else
      Processa ( {|| CrgInc() },"Processando a montagem, aguarde...")
   endif
Return
//***************************************************
Static Function CrgDel()  // Faz a desmontagem dos itens deletados
   local _x
   Local _Fez:=.f.
   ProcRegua(Len(aNFDel))
   For _x := 1 to Len(aNFDel)
      IncProc("Nota Fiscal: " + aNFDel[_x,01] +"/"+ aNFDel[_x,02])
      DbSelectArea("SC9")
      DbSetOrder(6)
      dbSeek(filSC9+aNFDel[_x,02]+aNFDel[_x,01])
      Do While !Eof() .and. filSC9+aNFDel[_x,02]+aNFDel[_x,01]==SC9->C9_FILIAL+SC9->C9_SERIENF+SC9->C9_NFISCAL
         If alltrim (SC9->C9_CARGA) == alltrim (cCarga)
            RecLock("SC9",.F.)
            if sc9->c9_carga==sc9->C9_FSCRG
               // se for carga fusion, não limpa o c9_carga para nao comprometer o OMS
            else
               SC9->C9_CARGA   := ""
            endif
            SC9->C9_CARGATR := ""
            SC9->C9_MDTCARG := ctod("")
            SC9->C9_MHRCARG := ""
            MsUnlock()
            _Fez := .t.
            aadd(aDados,{SC9->C9_PEDIDO, SC9->C9_ITEM , SC9->C9_PRODUTO,  "",  "", "", SC9->C9_NFISCAL,SC9->C9_SERIENF, SC9->C9_QTDLIB, "Desmonta Carga", CUSERNAME, dDatabase, time() })
         EndIf
         DbSkip()
      Enddo
      DbSelectArea("SF2")
      DbSetOrder(1)
      If Len(aNFDel) > 0
         xxn2 := _x
         dbSeek(filSF2 + aNFDel[xxn2,01] + aNFDel[xxn2,02] )
         While !Eof() .and. filSF2 + aNFDel[xxn2,01] + aNFDel[xxn2,02] == SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE
            RecLock("SF2",.F.)
            SF2->F2_CARGA   := ""
            SF2->F2_CARGATR := ""
            SF2->F2_MDTCARG := ctod("")
            SF2->F2_MHRCARG := ""
            MsUnlock()
            DbSkip()
         End
      EndIf
   next
   If _Fez
      MsgInfo("Carga Desmontada.")
      if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
         u_FB212FAT(aDados)  // tracker
      endif
   Else
      MsgInfo("Esta Carga não havia sido montada.")
   Endif
Return()
//***************************************************
Static Function CrgInc()  // Faz a Montagem da Carga
   local xxn2
   DbSelectArea("SC9")
   DbSetOrder(5)
   ProcRegua(Len(aNFInc))
   IF MsgYesNo("Confirma Gravacao da Carga nos Pedidos informados ?","ATENÇÃO")
      if nTpOper==1
         cCarga:=GETSXENUM('DAK','DAK_COD')    // MACHADO 31/10/21
         ConfirmSX8()
      else
         cCarga:=cCarga
      endif
      For xxn2 := 1 TO Len(aNFInc)
         IncProc("Nota Fiscal: " + aNFInc[xxn2,01] +"/" + aNFInc[xxn2,02])
         If !Empty(aNFInc[xxn2,01])
            DbSelectArea("SC9")
            DbSetOrder(15)  // FILIAL+SERIE+NFISCAL  =   INDICE PERSONALIZADO ML
            dbSeek(filSC9 + aNFInc[xxn2,02] + aNFInc[xxn2,01] )
            do While !SC9->(Eof()) .and. filSC9 + aNFInc[xxn2,02] + aNFInc[xxn2,01] == SC9->(C9_FILIAL+C9_SERIENF+C9_NFISCAL)
               RecLock("SC9",.F.)
               SC9->C9_CARGA   := cCarga
               SC9->C9_MDTCARG := MSDATE()
               SC9->C9_MHRCARG := Left(Time(),5)
               SC9->C9_CARGATR  := cdTransp
               if nTpOper==2
                  SC9->C9_FSCRG    := cCarga  // carga oriunda do OMS/FUSION
               endif
               MsUnlock()
               aadd(aDados,{SC9->C9_PEDIDO, SC9->C9_ITEM , SC9->C9_PRODUTO,  "",  "", cCarga, SC9->C9_NFISCAL,SC9->C9_SERIENF, SC9->C9_QTDLIB, "Monta Carga", CUSERNAME, dDatabase, time() })
               DbSkip()
            Enddo
            DbSelectArea("SF2")
            DbSetOrder(1)
            dbSeek(filSF2 + aNFInc[xxn2,01] + aNFInc[xxn2,02] )
            While !Eof() .and. filSF2 + aNFInc[xxn2,01] + aNFInc[xxn2,02] == SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE
               RecLock("SF2",.F.)
               SF2->F2_CARGA   := cCarga
               SF2->F2_MDTCARG := MSDATE()
               SF2->F2_MHRCARG := Left(Time(),5)
               SF2->F2_CARGATR := cdTransp
               if !empty(cdVeicul)
                  sf2->f2_veicul1 := cdVeicul
               endif   
               MsUnlock()
               DbSkip()
            End
         EndIf
      next
   Endif
   MsgInfo( "Carga Nr. "+cCarga+ " (" + dtoc(Date()) + ") " + " Gerada !" + CHR(13) + CHR(10) )
   if Len(aDados) > 0 .AND. ExistBlock( "FB212FAT" )
      u_FB212FAT(aDados)  // tracker
   endif
Return
//***************************************************
Static Function SelModo
   limpa()
   oCdTr:Disable()   // cod transp
   oCarga:Disable()  // carga
   oBtnCrg:Disable()
   IF nTpOper==3
      // desmontagem, so precisa da carga.
      oCarga:Enable()
      oBtnCrg:Enable()
   elseif nTpOper==2
      // montagem OMS
      oCarga:Enable()
      oCdTr:Enable()
      oBtnCrg:Enable()
   elseif nTpOper==1
      // montagem Avulsa
      oCdTr:Enable()
   endif
   cdTransp := Space(06)
   cCarga := Space(06)
   dsTransp := ""
   oDlg1:Refresh()
Return
//***************************************************
static function PrepTela(cdTransp)
   dsTransp := Posicione("SA4",1,filSA4 + cdTransp,"A4_NOME")
   oSay2:SetText(dsTransp)
   oDlg1:Refresh()
Return .t.
//***************************************************
static function SelCarga  // seleciona cargas do OMS
   Local nOpc      := GD_INSERT+GD_DELETE+GD_UPDATE
   local scarea    := getarea()
   local qry       := ""
   local cp        := 0
   local acampos   := {"DAI_COD", "DAI_PEDIDO", "F2_DOC", "F2_SERIE", "F2_CARGA", "DAI_CLIENT", "DAI_LOJA", "F2_CHVNFE",  "F2_CLIENTE", "F2_LOJA", "A1_NOME"}
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private noBrw1  := 0
   cCarga:=""
   IF nTpOper<>2
      return ""
   endif
   SetPrvt("oDlg2","oBrw1","oBtnOK")
   qry:="SELECT DISTINCT C9_CARGA, C9_PEDIDO, C9_CLIENTE, C9_LOJA, F2_CHVNFE, F2_DOC, F2_SERIE, A1_COD, A1_LOJA, A1_NOME, F2_CARGA"
   qry+=" FROM "+retsqlname("SC9")+" C9"
   qry+=" INNER JOIN "+retsqlname("DAI")+" DAI ON (DAI_FILIAL='"+filDAI+"' AND C9_CARGA=DAI_COD AND DAI.D_E_L_E_T_=' ')"
   qry+=" INNER JOIN "+retsqlname("SA1")+" A1  ON ( A1_FILIAL='"+filsa1+"' AND C9_CLIENTE=A1_COD AND C9_LOJA=A1_LOJA AND A1.D_E_L_E_T_=' ')"   
   qry+=" LEFT JOIN " +retsqlname("SD2")+" D2  ON ( D2_FILIAL='"+filsd2+"' AND C9_PEDIDO=D2_PEDIDO AND C9_ITEM=D2_ITEMPV AND D2_EMISSAO>=C9_DATALIB AND D2.D_E_L_E_T_=' ')"
   qry+=" LEFT JOIN " +retsqlname("SF2")+" F2  ON (D2_FILIAL=F2_FILIAL AND D2_DOC=F2_DOC AND D2_SERIE=F2_SERIE AND D2_CLIENTE=F2_CLIENTE AND F2.D_E_L_E_T_=' ')"
   qry+=" WHERE C9.D_E_L_E_T_=' '"
   qry+=" ORDER BY C9_CARGA"
   TCQUERY qry NEW ALIAS 'XDAI'
   dbgotop()
   if eof()
      dbclosearea()
      restarea(scarea)
      alert("Nenhuma Carga Disponivel no OMS")
      return ""
   endif
   // ----------------------------------------
   oDlg2 := MSDialog():New( 092,232,566,748,"Seleção de Carga - OMS",,,.F.,,,,,,.T.,,,.T. )
   //--------------------
   DbSelectArea("SX3")
   DbSetOrder(2)  // CAMPO
   for cp:=1 to len(acampos)
      DbSeek(acampos[cp])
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
   next
   //--------------------
   dbselectarea("XDAI")
   dbgotop()
   do while !eof()
      Aadd(aCoBrw1, {XDAI->C9_CARGA, XDAI->C9_PEDIDO,  XDAI->F2_DOC, XDAI->F2_SERIE, XDAI->F2_CARGA, XDAI->C9_CLIENTE, XDAI->C9_LOJA, XDAI->F2_CHVNFE, XDAI->A1_COD, XDAI->A1_LOJA, XDAI->A1_NOME, .F.}  )
      dbskip()
   Enddo
   dbclosearea()
   //--------------------
   oBrw1 := MsNewGetDados():New(004,004,208,260,nOpc,'AllwaysTrue()','AllwaysTrue()','',,0,99,'AllwaysTrue()','','AllwaysTrue()',oDlg2,aHoBrw1,aCoBrw1 )
   oBtnOK:= TButton():New( 212,108,"OK",oDlg2,{||oDlg2:End()},037,012,,,,.T.,,"",,,,.F. )
   oDlg2:Activate(,,,.T.)
   cCarga:=aCoBrw1[oBrw1:nAt][1]
   restarea(scarea)
Return
//***************************************************
static function limpa
   aColsSC5:={}
   MCoGetDad1()
   oGetDad1:SetArray(aColsSC5)
   oGetDad1:oBrowse:Refresh(.t.)
return .t.
//***************************************************
static function FillCrg
   local qry:=""
   if nTpOper==2   // carga do OMS pelo numero da carga
      if empty(cdTransp)
         alert("Informe a Transportadora")
         return
      endif
      qry:="SELECT DISTINCT C9_CARGA, C9_PEDIDO, C9_CLIENTE, C9_LOJA, F2_CHVNFE, F2_DOC, F2_SERIE, A1_COD, A1_LOJA, A1_NOME, F2_CARGA, A1_MUN"
      qry+=" FROM "+retsqlname("SC9")+" C9"
      qry+=" INNER JOIN "+retsqlname("DAI")+" DAI ON (DAI_FILIAL='"+filDAI+"' AND C9_CARGA=DAI_COD AND DAI.D_E_L_E_T_=' ')"
      qry+=" INNER JOIN "+retsqlname("SA1")+" A1  ON ( A1_FILIAL='"+filsa1+"' AND C9_CLIENTE=A1_COD AND C9_LOJA=A1_LOJA AND A1.D_E_L_E_T_=' ')"   
      qry+=" LEFT JOIN " +retsqlname("SD2")+" D2  ON ( D2_FILIAL='"+filsd2+"' AND C9_PEDIDO=D2_PEDIDO AND C9_ITEM=D2_ITEMPV AND D2_EMISSAO>=C9_DATALIB AND D2.D_E_L_E_T_=' ')"
      qry+=" LEFT JOIN " +retsqlname("SF2")+" F2  ON (D2_FILIAL=F2_FILIAL AND D2_DOC=F2_DOC AND D2_SERIE=F2_SERIE AND D2_CLIENTE=F2_CLIENTE AND F2.D_E_L_E_T_=' ')"
      qry+=" WHERE C9.D_E_L_E_T_=' ' AND C9_FILIAL='"+filSC9+"' AND C9_CARGA='"+cCarga+"'"
      qry+=" ORDER BY C9_CARGA"
      TCQUERY qry NEW ALIAS 'XDAI'
      dbgotop()
      aColsSC5 :={}
      IF EOF()
         alert("Carga Nao Encontrada ou Ja Carregada do OMS")
         MCoGetDad1()
      else
         do while !eof()
            aadd(aColsSC5, {XDAI->F2_CHVNFE, XDAI->C9_CARGA, XDAI->A1_MUN, XDAI->C9_PEDIDO, XDAI->F2_DOC, XDAI->F2_SERIE, XDAI->C9_CLIENTE, XDAI->C9_LOJA, XDAI->A1_NOME, XDAI->F2_CARGA, .F.})
            dbskip()
         Enddo
      endif
      dbselectarea("XDAI")
      dbclosearea()
   elseif nTpOper==3  // desmontagem pelo numero da carga
      if empty(cCarga)
         alert("Informe a Carga")
         return
      endif
      qry:="SELECT DISTINCT F2_CARGA, D2_PEDIDO, F2_CLIENTE, F2_LOJA, F2_CHVNFE, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, A1_NOME, F2_CARGA, F2_CARGATR, A1_MUN"
      qry+=" FROM "+RetSqlName("SF2")+" F2"
      qry+=" INNER JOIN "+RetSqlName("SD2")+" D2 ON (F2_FILIAL=D2_FILIAL AND F2_DOC=D2_DOC AND F2_SERIE=D2_SERIE AND D2.D_E_L_E_T_=' ')"
      qry+=" INNER JOIN "+RetSqlName("SA1")+" A1 ON (F2_CLIENTE=A1_COD AND F2_LOJA=A1_LOJA AND A1.D_E_L_E_T_=' ' AND A1_FILIAL='"+filSA1+"')"
      qry+=" WHERE F2_FILIAL='"+filSF2+"' AND F2_CARGA='"+cCarga+"' AND F2.D_E_L_E_T_=' '"
      qry+=" ORDER BY F2_DOC, F2_SERIE"
      TCQUERY qry NEW ALIAS 'XDAI'
      dbgotop()
      aColsSC5 :={}
      IF EOF()
         alert("Carga Nao Localizada")
         MCoGetDad1()
      else
         cdTransp:=xdai->F2_CARGATR
         dsTransp := Posicione("SA4",1,filSA4 + cdTransp,"A4_NOME")
         oSay2:SetText(dsTransp)
         do while !eof()
            aadd(aColsSC5, {XDAI->F2_CHVNFE, XDAI->F2_CARGA, XDAI->A1_MUN, XDAI->D2_PEDIDO, XDAI->F2_DOC, XDAI->F2_SERIE, XDAI->F2_CLIENTE, XDAI->F2_LOJA, XDAI->A1_NOME, XDAI->F2_CARGA, .F.})
            dbskip()
         Enddo
      endif
      dbselectarea("XDAI")
      dbclosearea()
   endif
   oGetDad1:SetArray(aColsSC5)
   oGetDad1:oBrowse:Refresh(.t.)
return
//***************************************************
