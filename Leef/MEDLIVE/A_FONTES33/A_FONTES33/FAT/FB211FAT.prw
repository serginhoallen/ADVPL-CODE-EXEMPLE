//{IX} ================================================================================
//{IX} 000088 = User Function FB211FAT()
//{IX} 000270 = Static Function _ImpEtq(_cPedido,_cVolume)
//{IX} 000322 = Static Function Sair(_cPedido)
//{IX} 000353 = Static Function AtuPeso()
//{IX} 000383 = User Function _AtuBrow(oGet)
//{IX} 000435 = User Function _AtuCols(oGet, cCodBar)
//{IX} 000657 = Static Function RefazVol(cPed,oGet,cVol)
//{IX} 000861 = Static Function SalvaAtu(cPed,oGet,cVol,cEmb)
//{IX} 001150 = Static Function _VolPrev(cPed,oGet,cVol)
//{IX} 001206 = Static Function _VolNext(cPed,oGet,cVol)
//{IX} 001235 = Static Function ShowPeso(cPed)
//{IX} 001304 = Static Function LastVol(cPed)
//{IX} 001353 = Static Function _CargaItens(cPed,oGet,cVol,lLastVol)
//{IX} 001524 = Static Function _ExecSql(cPed)
//{IX} 001652 = Static Function _InitDad(cPed,cVol)
//{IX} 001747 = Static Function _ImpEtqVol(cPed,cVol)
//{IX} 001827 = Static Function _ImpEtqPlt()
//{IX} 001931 = User Function Sema(xParam)
//{IX} 002007 = Static Function _105FAT()
//{IX} 002132 = Static Function _GetPeso()
//{IX} 002164 = Static Function _GeraNota()
//{IX} 002209 = Static Function _MntPallet()
//{IX} 002233 = Static Function _MarkVol(_cNfPlt, _cSerPlt)
//{IX} 002306 = Static Function Troca(nIt, aArray)
//{IX} 002320 = Static Function MarkAll(aArray)
//{IX} 002338 = Static Function _GerPallet(aVols, _cNfPlt, _cSerPlt)
//{IX} 002440 = Static Function _RefPallet(aVols, oQual)
//{IX} 002530 = Static Function _ReImpEtq(aVols, oQual)
//{IX} 002564 = Static Function Libera(aPvlNfs,lEstorno,aItensDiverg)
//{IX} 002792 = Static Function CarregaEmpenho()
//{IX} 002830 = Static Function AtuCB0(cNota,cSerie,lEstorna,lInfoNFs)
//{IX} 002984 = Static Function _AltEmp(aCOld)
//{IX} 003098 = Static Function ProcAtuEmp(aItensEmp,lEstorno)
//{IX} 003201 = Static Function MontaCols(cSeekCB8)
//{IX} 003257 = Static Function GravaCB8()
//{IX} 003314 = Static Function AtuCB7()
//{IX} ================================================================================
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.ch"
#INCLUDE "TOPCONN.ch"
#INCLUDE "fileio.ch"

#xTranslate .OrdSep => 1
#xTranslate .Item => 2
#xTranslate .Prod => 3
#xTranslate .Desc => 4
#xTranslate .Local => 5
#xTranslate .Ender => 6

#xTranslate .LoteP => 7

#xTranslate .SalEnd => 8
#xTranslate .QtdOri => 9
#xTranslate .PesoL => 10
#xTranslate .NumSer => 11
#xTranslate .Lote => 12
#xTranslate .NomFun => 13

#xTranslate .ColDel => 14
#xTranslate .TamVet => 14

#xTranslate ._Mark => 1
#xTranslate ._MVOL => 2
#xTranslate ._Vol => 3
#xTranslate ._PBru => 4
#xTranslate ._Palle => 5

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ?FB211FAT ?Autor ?Alisson R. Teles            ?Data ?28/03/16  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ?TRS              ³Contato ?alisson.teles@totvs.com.br            ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ?Rotina de Volumes por Pedido.                                     ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?Especifico para cliente Medlive                                   ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ? Data  ?Manutencao Efetuada                                      ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±?         ? /  /  ?                                                         ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB211FAT()

   Local cTitle  := ""
   Local oFont14 := TFont():New( "Arial",,14,,.F.,,,,,.f. )
   Local oFont14N := TFont():New( "Arial",,14,,.T.,,,,,.f. )
   Local oFont17N := TFont():New( "Arial",,17,,.T.,,,,,.f. )
   Local _i:=0
   Local aPosObj := {{002,002,499,013},; // TPanel 1
   {017,002,499,226},; // TPanel 2
   {245,002,499,014},; // TPanel 3
   {002,002,497,209}}  // MsNewGetDados

   Local cFant := ""
   Local lCont := .T.

   Private _cFilSP := "010102" // Filial de São Paulo

   Private _cCRLF  := CHR(13) + CHR(10)

   Private lConf := .F.
   Private oTGet1, oSay2, oTGet2, oDlg105

   Private _cNomTrans := ""

   Private _cPedido  := Space(len(CriaVar("C5_NUM")) + 1)
   Private _cTransp := ""
   Private _cCliente := ""
   Private _cCNPJ   := ""
   Private _cMunic  := ""
   Private _cUF  := ""
   Private _cVolume := CriaVar("CB6_MVOL")
   Private _cVolFim := CriaVar("CB6_MVOL")
   Private _cEmbal  := CriaVar("CB6_TIPVOL")
   Private _nPesoE  := CriaVar("B1_PESO")
   Private _nPesoB  := CriaVar("B1_PESO")
   Private _nPesoL  := CriaVar("B1_PESO")
   Private _cProdBar := CriaVar("CB0_MCODAN")+Space(1)
   Private aHeadCB8  := {}
   Private aColsCB8  := {}
   Private _aDados  := {}
   Private _aRecs   := {}
   Private _lSegVol  := .F.
   Private _lLimpa := .F.
   Private _cAviso := ""

   Private _cVend     := ""
   Private _cNomVend  := ""

   Private _aItemInc  := {}

   Private aCols       := {}
   Private aHeader     := {}
   Private oCBox1
   dbSelectArea("CB8")


   While lCont

      _cPedido := Space(len(CriaVar("C5_NUM")) + 1)
      _cTransp := ""

      _cVolume  := "000001"
      _cVolFim  := "000001"

      _cNomTrans := ""
      cTitle := "Manutenção de Volumes por Pedido"

      _aYesAlter := {}
      _aYesFields := {"CB8_ORDSEP","CB8_ITEM","CB8_PROD","CB8_MDESCP","CB8_LOCAL","CB8_LCALIZ","CB8_LOTECT","CB8_SALDOS","CB8_QTDORI","CB8_SLDPRE","CB8_NUMSER","CB8_NUMLOT","CB8_NOMFUN"}


      aHeadCB8 := U_GeraHead ("CB8", .T.,,_aYesFields,.T.)
      aColsCB8 := {}

      For _i:=1 to len(aHeadCB8)
         If Alltrim(aHeadCB8[_i,2]) == "CB8_ORDSEP"
            aHeadCB8[_i,1] := "Ordem Sep."
         Endif
         If Alltrim(aHeadCB8[_i,2]) == "CB8_ITEM"
            aHeadCB8[_i,1] := "Item"
         Endif
         If Alltrim(aHeadCB8[_i,2]) == "CB8_PROD"
            aHeadCB8[_i,4] := 6
         Endif
         If Alltrim(aHeadCB8[_i,2]) == "CB8_MDESCP"
            aHeadCB8[_i,1] := "Descrição"
            aHeadCB8[_i,4] := 45
         Endif
         If Alltrim(aHeadCB8[_i,2]) == "CB8_NOMFUN"
            aHeadCB8[_i,1] := "Nome Sep"
            aHeadCB8[_i,3] := "@!"
            aHeadCB8[_i,4] := 30
         Endif
         If Alltrim(aHeadCB8[_i,2]) == "CB8_SLDPRE"
            aHeadCB8[_i,1] := "Peso Liq."
            aHeadCB8[_i,3] := "@E 999,999.999"
            aHeadCB8[_i,4] := 10
            aHeadCB8[_i,5] := 3
         Endif
         If Alltrim(aHeadCB8[_i,2]) == "CB8_SALDOS"
            aHeadCB8[_i,1] := "Qtd. Separada"
         Endif

         If Alltrim(aHeadCB8[_i,2]) == "CB8_NOMFUN"
            aHeadCB8[_i,1] := "Funcionário/Hora"
            aHeadCB8[_i,4] := 45
         endif
      Next


      DEFINE MSDIALOG oDlg105 TITLE cTitle  From 00,00 To 580,1000 OF oMainWnd PIXEL

      oPane1 := TPanel():New(aPosObj[1,1],aPosObj[1,2],"",oDlg105,,.F.,.F.,,SetTransparentColor(CLR_BLUE ,080),aPosObj[1,3],aPosObj[1,4],.F.,.F.)

      oSay1  := TSay():New(004,002,{||"Volume " + _cVolume  },oPane1,,oFont17N,,,,.T.,CLR_WHITE,CLR_WHITE,200,10)
      oSay2  := TSay():New(004,050,{||"Pedido:" },oPane1,,oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)
      //oTGet1 := TGet():New(001,070,{|u| iif( Pcount( )>0,_cPedido:=u, _cPedido )},oPane1,030,009,"@!",{|| _CargaItens(Alltrim(_cPedido),oGetDad1,_cVolume,.T.) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,"CB7SEP","_cPedido",,,, )
      oTGet1 := TGet():New(001,070,{|u| iif( Pcount( )>0,_cPedido:=u, _cPedido )},oPane1,030,009,"@!",{|| F3Srv() .and. _CargaItens(Alltrim(_cPedido),oGetDad1,_cVolume,.T.)},0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"_cPedido",,,, )

      oSay3  := TSay():New(004,110,{||"Embalagem:" },oPane1,,oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)
      oTGet2 := TGet():New(001,140,{|u| iif( Pcount( )>0,_cEmbal:=u, _cEmbal )},oPane1,040,009,"@!",{|| Vazio() .or. (ExistCPO("CB3",_cEmbal) .AND. AtuPeso())},0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,"CB3","_cEmbal",,,, )

      oSay4  := TSay():New(004,190,{||"Peso Emb.:" },oPane1,,oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)
      oTGet3 := TGet():New(001,220,{|u| iif( Pcount( )>0,_nPesoE:=u, _nPesoE )},oPane1,045,009,"@e 999,999.9999",{|| U__AtuBrow(oGetDad1) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,/*"75"*/,"_nPesoE",,,, )

      oTGet3:Disable()

      oSay8  := TSay():New(004,345,{||"Cod. Barras:" },oPane1,,oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)
      oTGet4 := TGet():New(001,380,{|u| iif( Pcount( )>0,_cProdBar:=u, _cProdBar )},oPane1,060,009,"@!",{|| U__AtuCols(oGetDad1, _cProdBar), U__AtuBrow(oGetDad1) },0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,"_cProdBar",,,, )

      oPane2 := TPanel():New(aPosObj[2,1],aPosObj[2,2],"",oDlg105,,.F.,.F.,,SetTransparentColor(CLR_BLUE ,030),aPosObj[2,3],aPosObj[2,4],.F.,.F.)
      oGetDad1 := MsNewGetDados():New(aPosObj[4,1],aPosObj[4,2],aPosObj[4,4],aPosObj[4,3],GD_UPDATE,"AllwaysTrue()","AllwaysTrue()",,_aYesAlter,/*freeze*/,,".T.",/*superdel*/,/*delok*/,oPane2,aHeadCB8,aColsCB8)

      oSay7 := TSay():New(211,005,{||"Cliente: " + _cCliente + "  " + _cUf +"/ " +_cMunic + " CNPJ: " + _cCNPJ },oPane2,,oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,500,10)
      oSay5 := TSay():New(218,005,{||"Transportadora: " + _cTransp + " - " + _cNomTrans },oPane2,,oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)
      oSay9 := TSay():New(218,250,{||"Vendedor: " + _cVend + " - " + _cNomVend },oPane2,,oFont14,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)
      oSay6 := TSay():New(218,400,{||"Peso Líquido Total: " + Transform(_nPesoL,"@e 999,999.9999") + " Kg    " },oPane2,,oFont14N,,,,.T.,CLR_BLUE,CLR_WHITE,200,10)

      bColor := &("{|| iif(oGetDad1:aCols[oGetDad1:oBrowse:nAt,"+Alltrim(Str(.SalEnd))+"] = 0,iif((oGetDad1:oBrowse:nAt%2)>0,"+Str(CLR_HGREEN)+","+Str(CLR_GREEN)+"), iif(oGetDad1:aCols[oGetDad1:oBrowse:nAt,"+Alltrim(Str(.SalEnd))+"] == oGetDad1:aCols[oGetDad1:oBrowse:nAt,"+Alltrim(Str(.QtdOri))+"], "+Str(SetTransparentColor(CLR_RED,80))+"  ,"+Str(SetTransparentColor(CLR_YELLOW,80))+") ) }")
      //bColor := &("{|| iif(oGetDad1:aCols[oGetDad1:oBrowse:nAt,"+Alltrim(Str(.SalEnd))+"] = 0,iif((oGetDad1:oBrowse:nAt%2)>0,"+Str(CLR_LIGHTGRAY)+","+Str(CLR_GRAY)+"), iif(oGetDad1:aCols[oGetDad1:oBrowse:nAt,"+Alltrim(Str(.SalEnd))+"] == oGetDad1:aCols[oGetDad1:oBrowse:nAt,"+Alltrim(Str(.QtdOri))+"], "+Str(SetTransparentColor(321940,80))+"  ,"+Str(SetTransparentColor(CLR_YELLOW,80))+") ) }")


      oGetDad1:oBrowse:SetBlkBackColor(bColor)
      oGetDad1:oBrowse:bLDblClick := {|| }

      oPane3 := TPanel():New(aPosObj[3,1],aPosObj[3,2],"",oDlg105,,.F.,.F.,,SetTransparentColor(CLR_BLUE ,080),aPosObj[3,3],aPosObj[3,4],.F.,.F.)

      oTButton1 := TButton():New( 02, 010, "&Anterior"   ,oPane3,{|| _VolPrev(Alltrim(_cPedido),oGetDad1,_cVolume) },40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      oTButton2 := TButton():New( 02, 050, "&Próximo"    ,oPane3,{|| _VolNext(Alltrim(_cPedido),oGetDad1,_cVolume) },40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      oTButton3 := TButton():New( 02, 105, "&Refaz Volume"  ,oPane3,{|| RefazVol(Alltrim(_cPedido),oGetDad1,_cVolume) },45,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      oTButton4 := TButton():New( 02, 165, "&Reimprime"   ,oPane3,{|| Processa({|_lEnd| _ImpEtq(_cPedido,_cVolume)} , "Gerando etiquetas..." ) },40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      //oTButton4 := TButton():New( 02, 165, "&Reimprime"   ,oPane3,{|| Processa({|_lEnd| _ImpEtqVol(_cPedido,_cVolume)} , "Gerando etiquetas..." ) },40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      oTButton5 := TButton():New( 02, 205, "&Limpar"    ,oPane3,{|| (lConf := .F., _aItemInc := {}, oDlg105:End()) },40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      oTButton6 := TButton():New( 02, 260, "&Gera Volume"   ,oPane3,{|| ( IIF( Len( _aItemInc ) < 1, Alert("Sem itens!", .F.), ( SalvaAtu(Alltrim(_cPedido),oGetDad1,_cVolume,_cEmbal)/*, U_FB601FAT(_cPedido,_cVolume,.T.)*/, _VolNext(Alltrim(_cPedido),oGetDad1,_cVolume) ) ) ) }, 50,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      //oTButton7 := TButton():New( 02, 315, "&Monta Pallet"  ,oPane3,{|| ( _MntPallet() ) }, 50,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      oTButton8 := TButton():New( 02, 380, "&Nota Fiscal"   ,oPane3,{|| IIF(MsgYesNo("Deseja gerar Nota Fiscal?"),_GeraNota(), .T.) }, 50,10,,,.F.,.T.,.F.,,.F.,,,.F. )
      oTButton9 := TButton():New( 02, 450, "&Sair"    ,oPane3,{|| (Sair(Alltrim(_cPedido))) /*(lConf := .T., oDlg105:End())*/ },40,10,,,.F.,.T.,.F.,,.F.,,,.F. )

      //oTButton8 := TButton():New( 02, 380, "&Peso Total Pedido" ,oPane3,{|| (ShowPeso(Alltrim(_cPedido))) },50,10,,,.F.,.T.,.F.,,.F.,,,.F. )

      If _cVolume == "000001"
         oTButton1:Disable()
      EndIf

      oSay8 := TSay():New(270,005,{||"AVISO FATURA: " + _cAviso },oDlg105,,oFont17N,,,,.T.,CLR_HRED,CLR_WHITE,300,10)

      oTButton2:Disable()

      ACTIVATE MSDIALOG oDlg105 CENTERED

      If lConf
         lCont := .F.
      EndIf

   EndDo

Return


///*
//ROTINA DE GERACAO DE ETIQUETAS DA MEDLIVE
//
//
//*/
Static Function _ImpEtq(_cPedido,_cVolume)
   Local aTRB := GetArea()
   Local cMsg := 'Não existe NF para esse pedido de venda!'
   // -- ordena documentos de saida
   dbselectarea("SF2")
   dbSetOrder(1) // -- FILIAL + DOC + SERIE
   dbselectarea("SD2")
   dbSetOrder(8) // -- D2_FILIAL+D2_PEDIDO+D2_ITEMPV
   dbGoTop()
   dbselectarea("SC5")
   dbseek(xFilial('SC5') + _cPedido)
   dbselectarea("SA4")
   dbsetorder(1)
   dbseek(xFilial("SA4")+sc5->c5_transp)
   if SA4->A4_ETIQ<>'3'  
      If SF2->(MsSeek(xFilial('SF2') + SC5->(C5_NOTA + C5_SERIE)))   // -- pedido total
         if SA4->A4_ETIQ=='2'  // perguntar
            if Aviso("Etiquetas","Confirma Impressão ?",{"Não", "Sim"})==1
               RestArea(aTRB)
               Return nil
            endif         
         endif   
         U_FB602ACD("000001", SF2->F2_DOC, SF2->F2_SERIE)  
         //ElseIf SD2->(MsSeek(xFilial("SD2") + SC5->(C5_NUM + )))    // -- pedido parcial
         //   U_FB602ACD("000001", SD2->D2_DOC, SD2->D2_SERIE)
      Else   // -- nao encontrou nenhuma referencia total/parcial
         msginfo (cMsg)
      EndIf
   endif

   RestArea(aTRB)
Return nil


///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?Sair       ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Tratamento para finalização da rotina.                            ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function Sair(_cPedido)

   Local aRet := aClone(_ExecSql(Alltrim(_cPedido)))

   If len(aRet) > 0
      TONE()
      If MsgYesNo("Existem Volumes Pendentes! Confirma a Saida?")
         lConf := .T.
         oDlg105:End()
      EndIf
   Else
      lConf := .T.
      oDlg105:End()
   EndIf

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?AtuPeso    ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Atualiza o peso conforme a embalagem.                             ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AtuPeso()

   dbSelectArea("CB3")

   If !Empty(_cEmbal)

      _nPesoE := FBuscaCPO( "CB3", 1, xFilial( "CB3" ) + _cEmbal, "CB3_PESO" )

      If Type( "oTGet3" ) != "U"
         oTGet3:Refresh()
      EndIf

   Endif

Return .T.

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_AtuBrow   ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Atualiza o Browser.                                               ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function _AtuBrow(oGet)

   Local nLin := oGet:oBrowse:nAt
   Local nAux := 0
   Local _i:=0
   AtuPeso()

   _nPesoB := 0
   _nPesoL := 0

   SC6->(dbSetOrder(1))

   For _i:=1 To len(oGet:aCols)

      If oGet:aCols[_i, .SalEnd] > 0
         _nPesoL += oGet:aCols[_i, .PesoL]
      EndIf

   Next _i

   _nPesoB += _nPesoL + _nPesoE

   oTButton1:Enable()
   If _cVolume == "000001"
      oTButton1:Disable()
   EndIf

   //oGet:Goto(1)
   //oGet:oBrowse:nAt := nLin
   oGet:oBrowse:Refresh()

   oDlg105:Refresh()
   oSay7:Refresh()

   oSay6:Refresh()

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_AtuCols   ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Função de busca da etiqueta e atualização da grid.                ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function _AtuCols(oGet, cCodBar)

   Local cPrdEtq := ""
   Local cLocEtq := ""
   Local cEndEtq   := ""
   Local cLotEtq   := ""
   Local lAchei := .F.
   Local nQuant := 0
   Local nI  := 0

   Local lErro := .F.
   Local lRet := .T.

   Local nLinPrd := 0

   Local cMsg := ""

   cCodBar := Left(cCodBar,Len(CriaVar("CB0_MCODAN")))

   dbSelectArea("SB1")
   SB1->(dbSetOrder(1))

   If !Empty(cCodBar)
      RecLock("CB7",.f.)
      // AJUSTE DO STATUS
      If CB7->CB7_STATUS == "0" .or. Empty(CB7->CB7_STATUS) // nao iniciado
         CB7->CB7_STATUS := "1"  // em separacao
         CB7->CB7_DTINIS := dDataBase
         CB7->CB7_HRINIS := StrTran(Time(),":","")
      EndIf
      CB7->CB7_STATPA := " "  // se estiver pausado tira o STATUS  de pausa
      CB7->CB7_MSUPER := RetCodUsr() + space(02) + UsrRetName(RetCodUsr())
      CB7->(MsUnlock())
      nPesoA := 0

      CB0->(dBOrderNickname("_CODANT")) // Cód. Etiqueta Antiga
      If !CB0->(MsSeek(xFilial("CB0")+AllTrim(cCodBar)))

         CB0->(dbSetOrder(1)) // Cód Etiqueta
         If !CB0->(MsSeek(xFilial("CB0")+AllTrim(cCodBar)))
            lRet := .F.
         Endif

      Endif

      If lRet
         cCodBar := CB0->CB0_CODETI
         cPrdEtq := Alltrim(CB0->CB0_CODPRO)
         cLocEtq := CB0->CB0_LOCAL
         cEndEtq := CB0->CB0_LOCALI
         cLotEtq := CB0->CB0_LOTE
         nQuant  := CB0->CB0_QTDE
      Else
         TONE()
         MsgInfo("Etiqueta não encontrada.")
         _cProdBar := CriaVar("CB0_MCODAN")+Space(1)
         oTGet4:SetFocus()
         Return
      Endif

      // -- verifica se a etiqueta ja foi adicionada na lista de etiquetas
      nI := aScan(_aItemInc, {|x| Alltrim(x[1]) == Alltrim(cCodBar)})

      If SB1->(MsSeek( xFilial("SB1") + cPrdEtq ))
         nPesoA := SB1->B1_PESBRU
      Endif

      nPesoA := ( nQuant * nPesoA )

      // -- se etiqueta eh nova
      If nI == 0

         // Verifica se a etiqueta j?não foi utilizada.
         dbSelectArea("CB9")
         CB9->(dbSetOrder(3)) // CB9_FILIAL+CB9_PROD+CB9_CODETI

         If CB9->(MsSeek( xFilial("CB9") + CB0->CB0_CODPRO + CB0->CB0_CODETI ))
            cMsg := "Etiqueta j?utilizada!" + _cCRLF + _cCRLF
            cMsg += "Ord. Separação: " + CB9->CB9_ORDSEP + _cCRLF
            cMsg += "Pedido: " + CB9->CB9_PEDIDO + _cCRLF

            dbSelectArea("CB6")
            CB6->(dbSetOrder(1)) // CB6_FILIAL+CB6_VOLUME

            If CB6->(MsSeek( xFilial("CB6") + CB9->CB9_VOLUME ))
               cMsg += "Volume: " + CB6->CB6_MVOL
            Endif

            TONE()
            MsgInfo(cMsg)
            _cProdBar := CriaVar("CB0_MCODAN")+Space(1)
            oTGet4:SetFocus()
            Return
         Endif

         nLinPrd := aScan(oGet:aCols, {|x| Alltrim(x[.Prod]) == Alltrim(cPrdEtq) .AND. AllTrim(x[.LoteP]) == Alltrim(cLotEtq) .AND. x[.SalEnd] <> x[.QtdOri] })
      Else
         nLinPrd := _aItemInc[nI,2]
      Endif

      lAchei := nLinPrd > 0

      If lAchei

         aAuxCols := oGet:aCols[nLinPrd]

         // -- se lotes diferentes
         if cLotEtq != aAuxCols[.LoteP]
            TONE()
            MsgInfo('Lote inválido!')
            _cProdBar := CriaVar("CB0_MCODAN")+Space(1)
            oTGet4:SetFocus()
            Return
         endif

         // Verifica se Ordem de Separação teve inicio
         dbSelectArea("CB7")
         CB7->(dbSetOrder(1))

         If CB7->(MsSeek( xFilial("CB7") + oGet:aCols[nLinPrd,.OrdSep] ))

            If .T.//CB7->CB7_MSEP == "S"

               If nI == 0

                  // Valida quantidade lida na etiqueta
                  If (oGet:aCols[nLinPrd,.SalEnd] + nQuant) > oGet:aCols[nLinPrd,.QtdOri]

                     TONE()
                     MsgAlert("Quantidade da etiqueta lida, ultrapassa o saldo ?separar.")

                     _cProdBar := CriaVar("CB0_MCODAN")+Space(1)
                     oTGet4:SetFocus()
                     Return
                  EndIf
               Endif

               _lEtLida := .F.

               // Modificado por Felipe S. Raota - 13/01/15
               If nI <> 0
                  nI := 0
                  lAchei := .F.
                  TONE()
                  MsgInfo("Etiqueta j?lida!")
                  _lEtLida := .T.
               Else

                  //Everson da Costa Almeida 02/02/2016
                  //Adicionado para validar se o item que est?sendo conferido est?liberado para faturamento.
                  //FB926FAT(cPED,cITEM,cPROD, cLOTE, nQtd  )
                  If U_FB926FAT( _cPedido, oGet:aCols[nLinPrd,.Item], cPrdEtq, cLotEtq, ( oGet:aCols[nLinPrd,.SalEnd] + nQuant ) )

                     oGet:aCols[nLinPrd,.SalEnd] := IIF(nI <> 0 .and. IIF(Len(_aItemInc)>0,_aItemInc[nI,2] <> 0,.T.), oGet:aCols[nLinPrd,.SalEnd] -= nQuant, oGet:aCols[nLinPrd,.SalEnd] += nQuant)
                     oGet:aCols[nLinPrd,.PesoL]  := IIF(nI <> 0 .and. IIF(Len(_aItemInc)>0,_aItemInc[nI,2] <> 0,.T.), oGet:aCols[nLinPrd,.PesoL] -= nPesoA, oGet:aCols[nLinPrd,.PesoL] += nPesoA)

                     If Len(_aItemInc) > 0 .AND. nI > 0
                        _aItemInc[nI,1] := IIF(nI <> 0 .and. IIF(Len(_aItemInc)>0,_aItemInc[nI,2] <> 0,.T.),"",_aItemInc[nLinPrd,1])
                     EndIf

                  EndIf

               Endif

               If nI == 0
                  If !_lEtLida
                     aADD(_aItemInc,{CB0->CB0_CODETI, nLinPrd, CB0->CB0_NUMSER, CB0->CB0_QTDE})
                  Endif
               Else
                  If _aItemInc[nI,2] <> 0
                     _aItemInc[nI,2] := 0
                  Else
                     _aItemInc[nI,2] := nLinPrd
                  EndIf
               EndIf

            Else
               TONE()
               Alert("Ordem de Separação: " + CB7->CB7_ORDSEP + " não iniciada.")
            Endif

         Endif

      Else
         cMsg := " ----- Etiqueta não encontrada na lista ----- " + _cCRLF + _cCRLF
         cMsg += "Código: "      + Alltrim(CB0->CB0_CODETI) + _cCRLF
         cMsg += "Cód. Antigo: " + Alltrim(CB0->CB0_MCODAN) + _cCRLF
         cMsg += "Produto: "     + Alltrim(CB0->CB0_CODPRO) + _cCRLF
         cMsg += "Local: "       + Alltrim(CB0->CB0_LOCAL) + _cCRLF
         cMsg += "Endereço: "    + Alltrim(CB0->CB0_LOCALI) + _cCRLF
         cMsg += "Lote: "        + Alltrim(CB0->CB0_LOTE) + _cCRLF
         MsgAlert(cMsg)
      Endif

      If Len( oGet:aCols ) > 22
         oGet:Goto(nLinPrd)
      Endif

      // -- limpa tela depois de leitura
      oGet:oBrowse:Refresh()
      _cProdBar := CriaVar("CB0_MCODAN")+Space(1)
      oDlg105:Refresh()
      oTGet4:SetFocus()

   EndIf

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?RefazVol   ?Autor ?Felipe S. Raota            ?Data ?16/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Elimina o volume posicionado.                                     ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function RefazVol(cPed,oGet,cVol)

   Local lLastVol := .F.
   Local cOrdSep := ""
   Local aAuxOrd := {}
   Local aSDCAux := {}
   Local lItemPen := .F.
   Local _x

   Local nPosAux := 0

   Local aTRB    := GetArea()

   TONE()
   If !MsgYesNo("Deseja refazer esse volume?")
      Return
   Endif

   If len(oGet:aCols) == 0
      TONE()
      MsgAlert("Volume incorreto!")
      Return
   Else

      For _x:=1 to len(oGet:aCols)

         If oGet:aCols[_x, .SalEnd] <> oGet:aCols[_x, .QtdOri]
            lItemPen := .T.
            EXIT
         Endif

      Next

      If lItemPen
         TONE()
         MsgAlert("Volume ainda não est?gerado!")
         Return
      Endif

   Endif

   If Val(cVol) <> Val(_cVolFim) - 1
      TONE()
      MsgAlert("S??possível refazer o último volume!")
      Return
   Endif

   // Verifica se não existe Nota Fiscal para o Pedido de Venda.
   dbSelectArea("SD2")
   SD2->(dbSetOrder(8)) // D2_FILIAL+D2_PEDIDO+D2_ITEMPV

   If SD2->(MsSeek( xFilial("SD2") + cPed ))
      TONE()
      MsgAlert("Pedido de Venda j?foi faturado, não ?possível refazer o volume.")
      Return
   Endif

   dbSelectArea("SDC")
   SDC->(dbOrderNickname("_VOLUME")) // DC_FILIAL+DC_MVOLUME

   dbSelectArea("CB0")
   CB0->(dbOrderNickname("_VOLETQ")) // CB0_FILIAL+CB0_VOLUME

   dbSelectArea("CB6")
   CB6->(dbOrderNickname("_MVOL")) // CB6_FILIAL+CB6_PEDIDO+CB6_MVOL

   dbSelectArea("CB7")
   CB7->(dbSetOrder(1)) // CB7_FILIAL+CB7_ORDSEP

   dbSelectArea("CB8")
   CB8->(dbSetOrder(4)) //CB8_FILIAL+CB8_ORDSEP+CB8_ITEM+CB8_PROD+CB8_LOCAL+CB8_LCALIZ+CB8_LOTECT+CB8_NUMLOT+CB8_NUMSER

   dbSelectArea("CB9")
   CB9->(dbSetOrder(4)) // CB9_FILIAL+CB9_VOLUME

   For _i:=1 to Len(oGet:aCols)

      //***********************************************************
      // Modifica status na CB7
      //***********************************************************

      If CB6->(MsSeek( xFilial("CB6") + cPed + cVol ))

         If CB9->(MsSeek( xFilial("CB9") + CB6->CB6_VOLUME ))

            While !CB9->(EoF()) .AND. xFilial("CB9") + CB6->CB6_VOLUME == CB9->CB9_FILIAL + CB9->CB9_VOLUME

               RecLock("CB9", .F.)
               CB9->(dbDelete())
               MsUnLock()

               CB9->(dbSkip())
            Enddo

         Endif

         If SDC->(MsSeek( xFilial("SDC") + CB6->CB6_VOLUME ))

            While !SDC->(EoF()) .AND. xFilial("SDC") + CB6->CB6_VOLUME == SDC->DC_FILIAL + SDC->DC_MVOLUME

               If aScan(aSDCAux, {|x| x[1] == SDC->(Recno())}) = 0
                  aADD(aSDCAux,{ SDC->(Recno()), SDC->DC_PRODUTO, "" } )
               Endif

               SDC->(dbSkip())
            Enddo

         Endif

         // Remove etiqueta de volume Matriz e Filial
         If CB0->(MsSeek( xFilial("CB0") + CB6->CB6_VOLUME ))
            RecLock("CB0", .F.)
            CB0->(dbDelete())
            CB0->(MsUnLock())
         Endif
         If CB0->(MsSeek( _cFilSP + CB6->CB6_VOLUME ))
            RecLock("CB0", .F.)
            CB0->(dbDelete())
            CB0->(MsUnLock())
         Endif

         RecLock("CB6", .F.)
         CB6->(dbDelete())
         CB6->(MsUnLock())

      Endif

      If CB7->(MsSeek( xFilial("CB7") + oGet:aCols[_i,.OrdSep] ))

         If aScan(aAuxOrd, {|x| x == oGet:aCols[_i,.OrdSep] }) == 0

            RecLock("CB7", .F.)
            CB7->CB7_STATUS := "0"
            CB7->(MsUnLock())

            aADD(aAuxOrd, oGet:aCols[_i,.OrdSep])

         Endif

         If CB8->(MsSeek( xFilial("CB8") + oGet:aCols[_i,.OrdSep] + oGet:aCols[_i,.Item] + oGet:aCols[_i,.Prod] + ;
            oGet:aCols[_i,.Local] + oGet:aCols[_i,.Ender] + oGet:aCols[_i,.LoteP] ))

            //CB8->(dbGoTo(_aRecs[_i]))

            //If CB8->(RecNo()) == _aRecs[_i]
            RecLock("CB8", .F.)
            CB8->CB8_SALDOS += oGet:aCols[_i,.SalEnd]
            MsUnLock()

            nPosAux := aScan(aSDCAux, {|x| x[2] == CB8->CB8_PROD .AND. Empty(x[3]) })

            If nPosAux <> 0
               aSDCAux[nPosAux, 3] := CB8->CB8_NUMSER
            Endif

            //Endif
         Endif

      Endif

   Next

   //U_ShowArray(aSDCAux)
   ///*
   //For _x:=1 to len(aSDCAux)
   //
   //SDC->(dbGoTo(aSDCAux[_x,1]))
   //
   //If SDC->(Recno()) == aSDCAux[_x,1]
   //RecLock("SDC", .F.)
   //SDC->DC_NUMSERI := aSDCAux[_x,3]
   //SDC->DC_MVOLUME := ""
   //MsUnLock()
   //Endif
   //
   //Next
   //*/

   oTButton2:Enable()
   lLastVol := (Val(_cVolFim) - Val(_cVolume)) == 1
   If lLastVol
      _cVolFim := StrZero(Val(_cVolFim)-1,4)
      oTButton2:Disable()
   Endif

   _aItemInc := {}
   _CargaItens(cPed,oGet,cVol,lLastVol)

   RestArea(aTRB)
Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?SalvaAtu   ?Autor ?Felipe S. Raota            ?Data ?16/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Salva o volume atual.                                             ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function SalvaAtu(cPed,oGet,cVol,cEmb)

   Local lInc := .F.
   Local lFim := .T.
   Local lRet := .T.
   Local nJ := 0
   Local nLock := 0
   Local aAuxOrd := {}

   Local aPeso := {}
   Local nPesoLiq := 0
   Local nPesoBru := 0

   Local cSeekCB8 := xFilial("CB8") + CB7->CB7_ORDSEP
   Local aColsOld := {}

   //MsgInfo("Gera Volume")
   //U_ShowArray(_aItemInc)

   If Len( _aItemInc ) < 1
      TONE()
      Alert( "Sem itens" )
      Return
   Endif

   // Verifica se volume j?foi gerado.
   dbSelectArea("CB6")
   CB6->(dbOrderNickname("_MVOL")) // CB6_FILIAL+CB6_PEDIDO+CB6_MVOL

   If CB6->(MsSeek( xFilial("CB6") + cPed + cVol ))
      TONE()
      MsgInfo("Volume ja gerado.")
      Return
   Endif

   //nLock := U_Semaforo("SalvaAtu")

   CB0->(dbSetOrder(1))

   lInc := .F.

   aPeso := _GetPeso()

   If len(aPeso) == 0
      TONE()
      MsgInfo("Geração do volume cancelada.")
      Return
   Endif

   nPesoLiq := aPeso[1]
   nPesoBru := aPeso[2]

   dbSelectArea("CB0")
   CB0->(dbSetOrder(1))

   dbSelectArea("CB6")
   CB6->(dbSetOrder(1))

   dbSelectArea("CB8")
   CB8->(dbSetOrder(1)) // CB8_FILIAL+CB8_ORDSEP+CB8_ITEM+CB8_SEQUEN+CB8_PROD

   dbSelectArea("CB7")
   CB7->(dbSetOrder(1)) // CB7_FILIAL+CB7_ORDSEP

   dbSelectArea("SDC")
   SDC->(dbOrderNickname("_ETQ")) // DC_FILIAL+DC_ORIGEM+DC_PEDIDO+DC_ITEM+DC_PRODUTO

   //***********************************************************
   // Gero registro na tabela padrão CB6 - Volumes de Embalagem
   //***********************************************************
   cCodVol := CB6->(GetSX8Num("CB6","CB6_VOLUME"))
   ConfirmSX8()

   If CB6->(MsSeek( xFilial("CB6") + cCodVol ))
      cCodVol := CB6->(GetSX8Num("CB6","CB6_VOLUME"))
      ConfirmSX8()
   Endif

   CB6->(RecLock("CB6",.T.))
   CB6->CB6_FILIAL := xFilial("CB6")
   CB6->CB6_VOLUME := cCodVol
   CB6->CB6_PEDIDO := cPed
   CB6->CB6_TIPVOL := cEmb
   CB6->CB6_STATUS := "1" // ABERTO
   CB6->CB6_MVOL   := cVol
   CB6->CB6_MPLIQ  := nPesoLiq
   CB6->CB6_MPBRU  := nPesoBru
   CB6->(MsUnlock())

   // Gera etiqueta de VOLUME
   CBGrvEti('05',{cCodVol,cPed,"",""})

   // Grava log da etiqueta gerada pela função CBGrvEti()
   CB0->(CBLog("01",{CB0_CODPRO,CB0_QTDE,CB0_LOTE,CB0_MLOTE,CB0_LOCAL,CB0_LOCALI,CB0_NUMSEQ,"",CB0_CODETI,""}))

   For _i:=1 to Len(oGet:aCols)

      If oGet:aCols[_i,.SalEnd] > 0

         If !CB7->(MsSeek( xFilial("CB7") + oGet:aCols[_i,.OrdSep] ))
            TONE()
            Alert("Ordem de Separação não encontrada.")
            LOOP
         Endif

         If aScan(aAuxOrd, {|x| x == oGet:aCols[_i,.OrdSep] }) == 0

            //***********************************************************
            // Modifica status na CB7
            //***********************************************************
            RecLock("CB7", .F.)
            CB7->CB7_STATUS := "2"
            CB7->(MsUnLock())

            aADD(aAuxOrd, oGet:aCols[_i,.OrdSep])

         Endif

         //***********************************************************
         // Altera saldo ?separar na Ordem de Separação - CB8
         //***********************************************************
         //If CB8->(MsSeek( xFilial("CB8") + oGet:aCols[_i,.OrdSep] + oGet:aCols[_i,.Item] ))
         aHeader := {}
         aCols := {}

         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //?Monta o cabecalho                                            ?
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         dbSelectArea("SX3")
         dbSeek( "CB8" )
         While !Eof() .And. ( x3_arquivo == "CB8" )
            If X3USO(x3_usado) .And. cNivel >= x3_nivel
               AAdd(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,x3_tamanho, x3_decimal, x3_valid,x3_usado, x3_tipo, x3_arquivo, x3_context})
            EndIf
            dbSkip()
         EndDo

         lTst := .F.

         // Guardo aCols anterior
         //aCBkp := aClone(aCols)
         MontaCols(cSeekCB8)
         aColsOld := aClone(aCols)
         //aCols := aClone(aCBkp)

         CB8->(dbGoTo(_aRecs[_i]))

         If CB8->(RecNo()) == _aRecs[_i]

            RecLock("CB8", .F.)
            CB8->CB8_SALDOS -= oGet:aCols[_i,.SalEnd]
            MsUnLock()

            For _y:= 1 to len(_aItemInc)

               If _aItemInc[_y,2] == _i

                  //***********************************************************
                  // Gera registro na tabela de Produtos Separados - CB9
                  //***********************************************************
                  RecLock("CB9",.T.)
                  CB9->CB9_FILIAL := xFilial("CB9")
                  CB9->CB9_ORDSEP := oGet:aCols[_i,.OrdSep]
                  CB9->CB9_CODETI := _aItemInc[_y,1]
                  CB9->CB9_PROD   := CB8->CB8_PROD
                  CB9->CB9_CODSEP := CB7->CB7_CODOPE
                  CB9->CB9_ITESEP := CB8->CB8_ITEM
                  CB9->CB9_SEQUEN := CB8->CB8_SEQUEN
                  CB9->CB9_LOCAL  := CB8->CB8_LOCAL
                  CB9->CB9_LCALIZ := CB8->CB8_LCALIZ
                  CB9->CB9_NUMSER := _aItemInc[_y,3]
                  CB9->CB9_LOTECT := CB8->CB8_LOTECT
                  CB9->CB9_LOTSUG := CB8->CB8_LOTECT
                  CB9->CB9_SLOTSU := CB8->CB8_NUMLOT
                  CB9->CB9_PEDIDO := CB8->CB8_PEDIDO
                  CB9->CB9_VOLUME := cCodVol
                  CB9->CB9_QTESEP += _aItemInc[_y,4] //oGet:aCols[_i,.SalEnd]
                  CB9->CB9_STATUS := "1"  // Separado
                  CB9->CB9_MRECB8 := CB8->(RecNo())
                  CB9->(MsUnlock())

                  RecLock("CB8", .F.)
                  CB8->CB8_NUMSER := _aItemInc[_y,3]
                  MsUnLock()

                  If SDC->(MsSeek( xFilial("SDC") + "SC6" + CB8->CB8_PEDIDO + CB8->CB8_ITEM + CB8->CB8_PROD ))

                     While !SDC->(EoF()) .AND. xFilial("SDC") + "SC6" + CB8->CB8_PEDIDO + CB8->CB8_ITEM + CB8->CB8_PROD == ;
                        SDC->DC_FILIAL + SDC->DC_ORIGEM + SDC->DC_PEDIDO + SDC->DC_ITEM + SDC->DC_PRODUTO

                        If Empty(SDC->DC_MVOLUME)

                           RecLock("SDC", .F.)
                           //SDC->DC_NUMSERI := _aItemInc[_y,3]
                           SDC->DC_MVOLUME := cCodVol
                           MsUnLock()

                           EXIT

                        Endif

                        SDC->(dbSkip())
                     Enddo

                  Endif

               Endif

            Next _y

         Endif

      Endif

   Next _i

   lTst := .F.

   // MANUTENÇÃO DE EMPENHOS
   _AltEmp(aColsOld)


   _aItemInc := {}
   _cVolume := cVol

   For _i := 1 to Len(oGet:aCols)
      If oGet:aCols[_i,.SalEnd] <> oGet:aCols[_i,.QtdOri]
         lFim := .F.
      Endif
   Next

   _lLimpa := .F.

   if !empty(_cAviso)
      MsgInfo(_cAviso)
   endif

   If lFim
      if MsgYesNo("Separação finalizada, deseja gerar Nota Fiscal?")

         Processa({|_lEnd| _105FAT()} , "Gerando Nota Fiscal..." )
         Processa({|_lEnd|  _ImpEtq(cPed,cVol)} , "Gerando etiquetas..." )
      Else
         RecLock("CB7",.f.) //processo incluido para que seja feita a alteração do status da ordem de separação para faturamento futuro.
         CB7->CB7_STATPA := " "
         CB7->CB7_STATUS := "9" // Processo de Expedicao finalizado
         CB7->CB7_STATPA := " "
         CB7->CB7_DTFIMS := dDataBase
         CB7->CB7_HRFIMS := StrTran(Time(),":","")
         CB7->(MsUnLock())
      endif


   Endif

   oTButton2:Enable()
   _CargaItens(Alltrim(_cPedido),oGetDad1,_cVolume,.F.)
   _cVolFim := Soma1(_cVolume)

   If !_lLimpa
      oTGet2:SetFocus()
   Else
      //(lConf := .F., _aItemInc := {}, oDlg105:End())
      oTGet1:SetFocus()
   Endif



   //U_Semaforo(nLock)

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_VolPrev   ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Controle de navegação dos volumes.                                ³±?
//±±?         ?< Anterior                                                        ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _VolPrev(cPed,oGet,cVol)

   Local cOrdSep := ""

   _aItemInc := {}
   _aRecs := {}
   oGet:Enable()

   _cVolume := StrZero(Val(cVol)-1,6)
   _aDados := aClone(_InitDad(cPed,_cVolume))

   If Len(_aDados) == 0
      _aDados := aClone(_ExecSql(cPed))
   Endif

   oGet:aCols := {}
   oGet:aCols := _aDados

   //MsgInfo("Etiquetas VolPrev")
   //U_ShowArray(_aItemInc)

   oTButton1:Enable()
   oTButton2:Enable()

   If _cVolume == "000001"
      oTButton1:Disable()
   Endif

   If _cVolume == _cVolFim
      oTButton2:Disable()
   Endif

   If Len(_aDados) == 0
      oGet:aCols := {}
      oGet:Disable()
   Endif

   U__AtuBrow(oGet)
   oGet:oBrowse:Refresh()

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_VolNext   ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Controle de navegação dos volumes.                                ³±?
//±±?         ?> Próximo                                                         ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _VolNext(cPed,oGet,cVol)

   _cVolume := Soma1(cVol)

   _CargaItens(cPed,oGet,_cVolume,.F.)

   oTButton1:Enable()
   oTButton2:Enable()

   If _cVolume == _cVolFim
      oTButton2:Disable()
   Endif

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?ShowPeso   ?Autor ?Felipe S. Raota            ?Data ?21/01/15 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Mostra o Peso Total do Pedido.                                    ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function ShowPeso(cPed)

   Local cQry := ""
   Local aRet := {}
   Local cMsg := ""

   Local nPsLiq := 0
   Local nPsBru := 0
   Local nVolum := 0

   Local oDlgTot, oGetMemo

   If !Empty(cPed)

      cQry := " SELECT CB6.CB6_MVOL, SUM(CB6.CB6_SPLIQ) PESOLIQ, SUM(CB6.CB6_SPBRU) PESOBRU "
      cQry += " FROM " + RetSqlName("CB6") + " CB6 "
      cQry += " WHERE CB6.D_E_L_E_T_<>'*' "
      cQry += "   AND CB6.CB6_FILIAL = '"+xFilial("CB6")+"' "
      cQry += "   AND CB6.CB6_PEDIDO = '"+cPed+"' "
      cQry += " GROUP BY CB6.CB6_MVOL "
      cQry += " ORDER BY CB6.CB6_MVOL "

      aRet := aClone(U_Qry2Array(cQry))
      cMsg := ""

      _nPsLiq  := 0
      _nPsBru  := 0
      _nVolum  := 0

      For _i := 1 to Len(aRet)
         cMsg += aRet[_i,1] + "--->" + " Peso Liq. " + Transform(aRet[_i,2],"@e 99,999.9999") + " Peso Bru. " + Transform(aRet[_i,3],"@e 99,999.9999") + " | " + _cCRLF
         nPsLiq += aRet[_i,2]
         nPsBru += aRet[_i,3]
         nVolum++
      Next

      If (nPsLiq + nPsBru) > 0
         cMsg := "** Totais --->  " + "   Volumes: " + Transform(nVolum,"@e 9999") + ;
         "  |  Peso Liq. " + Transform(nPsLiq,"@e 99,999.9999") + ;
         "  |  Peso Bru. " + Transform(nPsBru,"@e 99,999.9999") + _cCRLF + _cCRLF +;
         cMsg
      Endif

      If Len(cMsg) > 0
         DEFINE MSDIALOG oDlgTot from 0, 0 to 400, 800 of oMainWnd pixel title "Peso do Pedido " + cPed
         @ 5, 5 get cMsg MEMO size (oDlgTot:nClientWidth / 2 - 10), (oDlgTot:nClientHeight / 2 - 40) WHEN .T. OBJECT oGetMemo // Se colocar when .F., nao tem barra de rolagem
         @ (oDlgTot:nClientHeight / 2 - 25), (oDlgTot:nClientWidth / 2 - 40) BMPBUTTON type 1 ACTION CLOSE(oDlgTot)
         oGetMemo:oFont := TFont():New ("Courier New", 7, 16)
         ACTIVATE MSDIALOG oDlgTot CENTER
      Endif

   Endif

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?LastVol    ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Busca último volume do Pedido de Venda.                           ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function LastVol(cPed)

   Local cRet := ""
   Local aRet := {}
   Local cQry := ""

   If Select("TRB") <> 0
      TRB->(dbCloseArea())
   Endif

   cQry := " SELECT TOP 1 CB6.CB6_MVOL
   cQry += " FROM "+RetSqlName("CB6")+" CB6
   cQry += " WHERE CB6.D_E_L_E_T_ = ' '
   cQry += "   AND CB6.CB6_FILIAL = '"+xFilial("CB6")+"'
   cQry += "   AND CB6.CB6_PEDIDO = '"+cPed+"'
   cQry += " ORDER BY CB6.CB6_MVOL DESC

   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB",.F.,.T.)

   If !TRB->(EoF())
      cRet := Soma1(TRB->CB6_MVOL)
   Else
      cRet := "000001"
   Endif

   TRB->(dbCloseArea())

   oTButton1:Enable()

   If _cVolume == "000001"
      oTButton1:Disable()
   Endif

Return cRet

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_CargaItens?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Efetua a busca do Itens ?Separar.                                ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _CargaItens(cPed,oGet,cVol,lLastVol)

   Local lRet    := .T.
   Local cQuery  := ""
   Local cTexto  := ""
   Local cQuery  := ""
   Local cOrdSep := ""
   Local lSep    := .T.

   oTButton2:Disable()

   _aItemInc := {}
   _aRecs := {}

   // Preenche com zeros o número do Pedido de Venda
   If Len(Alltrim(cPed)) <> 6
      cPed := StrZero(Val(cPed),6)
      _cPedido := cPed
      oTGet1:Refresh()
   Endif

   If lLastVol
      _cPedido := cPed
      cVol := LastVol(cPed)
      _cVolume := cVol
      _cVolFim := _cVolume
   Endif

   oGet:Enable()

   If lRet .AND. !Empty(cPed) .AND. cPed != "000000"

      dbSelectArea("SC5")
      SC5->(dbSetOrder(1))

      lRet := SC5->(MsSeek(xFilial("SC5") + cPed))

      If !lRet
         TONE()
         Aviso("Pedido","Pedido não encontrado", {"Ok"})

         lRet := .F.
      Else

         dbSelectArea("SA1")
         SA1->(dbSetOrder(1))

         dbSelectArea("SA4")
         SA4->(dbSetOrder(1))

         If !SA1->(MsSeek( xFilial("SA1") + SC5->C5_CLIENTE + SC5->C5_LOJACLI ))
            TONE()
            MsgAlert("Cliente não encontrado.")
            lRet := .F.
         Endif

         If !SA4->(MsSeek( xFilial("SA4") + SC5->C5_TRANSP ))
            TONE()
            MsgAlert("Transportadora não encontrada.")
            lRet := .F.
         Endif

         If lRet
            _cCliente := SA1->A1_COD + "/" + SA1->A1_LOJA + " - " + PadR(SA1->A1_NOME,60)
            _cCNPJ := SA1->A1_CGC
            _cMunic := SA1->A1_MUN
            _cUF := SA1->A1_EST
            _cTransp := SC5->C5_TRANSP
            _cNomTrans := SA4->A4_NOME
            _cVend     := SC5->C5_VEND1
            _cNomVend  := FBuscaCPO("SA3",1,xFilial("SA3") + _cVend, "A3_NOME")
         Endif

         _cAviso := SC5->C5_MAVISO

         // Verifica liberação Parcial do Pedido de Venda - S?por segurança

         If lRet

            dbSelectArea("SC9")
            SC9->(dbSetOrder(1))

            If SC9->(MsSeek( xFilial("SC9") + cPed ))

               While !SC9->(EoF()) .AND. SC9->(C9_FILIAL+C9_PEDIDO) == xFilial("SC9") + cPed

                  ///*If Empty(SC9->C9_ORDSEP)
                  //lRet := .F.
                  //TONE()
                  //MsgAlert("Este pedido possui itens com armazém não faturável ou sem Ordem de Separação. Verifique.")
                  //EXIT
                  //Endif*/

                  SC9->(dbSkip())
               Enddo

            Endif

         Endif

      Endif

   Endif


   If !lRet
      _aDados := {}
      oGet:aCols := _aDados
   Endif


   If lRet .AND. !Empty(cPed) .AND. cPed != "000000"

      // Tenta buscar informações do volume posicionado
      _aDados  := {}
      _aDados := aClone(_InitDad(cPed,_cVolume))

      // Caso não retorne nada, traz o que tem pendente de separação
      If Len(_aDados) == 0
         _aDados := aClone(_ExecSql(cPed))
      Endif

      oGet:aCols := _aDados

      //MsgInfo("Etiquetas CargaItens")
      //U_ShowArray(_aItemInc)

      If Len(_aDados) == 0
         oGet:aCols  := {}
         oGet:Disable()
      endif

   Else
      _aDados := {}
      oGet:aCols := _aDados
   Endif

   // Adicionado por Felipe S. Raota - 23/06/15
   oGet:oBrowse:nAt := 1

   U__AtuBrow(oGet)
   oGet:oBrowse:Refresh()

   If _cVolume == "000001"
      oTButton1:Disable()
   endif

   If !_lLimpa
      oTGet2:SetFocus()
   Else
      //(lConf := .F., _aItemInc := {}, oDlg105:End())
      oTGet1:SetFocus()
      _lLimpa := .F.
   Endif

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_ExecSql   ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Busca os dados pendentes de separação do Pedido de Venda.         ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _ExecSql(cPed)
   Local aRet := {}
   Local nX:= 0
   Local aSC5 := SC5->(GetArea())
   Local aSA2 := SA2->(GetArea())
   Local cQry := ""
   Local _cNomesep := ""

   If Select("TRB") <> 0
      TRB->(dbCloseArea())
   Endif


   cQry := " SELECT DISTINCT CB8_PEDIDO,CB8.CB8_FILIAL,CB7.CB7_ORDSEP, CB8.CB8_ITEM, CB8.CB8_PROD, SB1.B1_DESC, CB8.CB8_LOCAL, CB8.CB8_LCALIZ, CB8.CB8_SALDOS, CB8.CB8_QTDORI, 0 AS PESO, CB8.R_E_C_N_O_ AS RECCB8, CB8.CB8_NUMSER, CB8.CB8_LOTECT,CB8_NUMLOT" + _cCRLF
   cQry += " FROM "+RetSqlName("CB7")+" CB7 INNER JOIN "+RetSqlName("CB8")+" CB8 ON CB8.CB8_FILIAL = CB7.CB7_FILIAL AND CB8.CB8_ORDSEP = CB7.CB7_ORDSEP " + _cCRLF
   cQry += "                                INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_FILIAL = CB8.CB8_FILIAL AND SB1.B1_COD = CB8.CB8_PROD AND SB1.B1_FILIAL = CB7.CB7_FILIAL " + _cCRLF
   cQry += " WHERE CB7.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND CB7.CB7_STATUS = '0' " + _cCRLF
   cQry += "   AND CB8.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND SB1.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND CB7.CB7_FILIAL = '"+xFilial("CB7")+"' " + _cCRLF
   cQry += "   AND CB7.CB7_PEDIDO = '"+cPed+"' " + _cCRLF
   cQry += "   AND CB8.CB8_SALDOS > 0  " + _cCRLF
   cQry += " ORDER BY CB7.CB7_ORDSEP, SB1.B1_DESC " + _cCRLF

   //MemoWrite("C:\temp\qryCB8A.txt", cQry)

   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB",.F.,.T.)

   TRB->(dbGoTop())

   If !TRB->(EoF())

      SDB->(dbSetOrder(2)) // -- DB_FILIAL+DB_PRODUTO+DB_LOCAL+DB_LOTECTL+DB_NUMLOTE+DB_NUMSERI+DB_LOCALIZ+DB_NUMSEQ
      While !TRB->(EoF())

         aADD(aRet, Array(.TamVet))

         nLin := len(aRet)
         // -- verifica o operador que realizou a separação
         cQry := " SELECT DISTINCT *" + _cCRLF
         cQry += " FROM "+RetSqlName("SDB") + " SDB" + _cCRLF
         cQry += " WHERE " + _cCRLF
         cQry += " SDB.DB_FILIAL='"+ TRB->CB8_FILIAL+"'" + _cCRLF
         cQry += " AND SDB.D_E_L_E_T_=''" + _cCRLF
         cQry += " AND SDB.DB_PRODUTO='"+TRB->CB8_PROD+"'" + _cCRLF
         cQry += " AND SDB.DB_LOCAL='"+TRB->CB8_LOCAL+"'" + _cCRLF
         cQry += " AND SDB.DB_LOTECTL='"+TRB->CB8_LOTECT+"'" + _cCRLF
         cQry += " AND SDB.DB_DOC='"+TRB->CB8_PEDIDO+"'" + _cCRLF
         cQry += " AND SDB.DB_ENDDES ='SAIDA'" + _cCRLF

         dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB2",.F.,.T.)

         IF DCD->(MsSeek( xFilial('DCD') + TRB2->DB_RECHUM))
            //ALERT(2)
            _cNomesep := LEFT(DCD->DCD_NOMFUN,10) + "/"+dtoc(stod(TRB2->DB_DATA)) + " - "+ TRB2->DB_HRINI+ "/"+ dtoc(stod(TRB2->DB_DATAFIM)) + " - "+ TRB2->DB_HRFIM

         Endif

         aRet[nLin, .OrdSep] := TRB->CB7_ORDSEP
         aRet[nLin, .Item]   := TRB->CB8_ITEM
         aRet[nLin, .Prod]   := TRB->CB8_PROD
         aRet[nLin, .Desc]   := TRB->B1_DESC
         aRet[nLin, .Local]  := TRB->CB8_LOCAL
         aRet[nLin, .Ender]  := TRB->CB8_LCALIZ
         aRet[nLin, .SalEnd] := 0
         aRet[nLin, .QtdOri] := TRB->CB8_SALDOS
         aRet[nLin, .PesoL]  := TRB->PESO
         aRet[nLin, .Lote]   := TRB->CB8_NUMLOT
         aRet[nLin, .LoteP]  := TRB->CB8_LOTECT
         aRet[nLin, .NumSer] := TRB->CB8_NUMSER
         aRet[nLin, .NomFun] := _cNomesep
         aRet[nLin, .ColDel] := .F.

         aADD(_aRecs, TRB->RECCB8)

         TRB->(dbSkip())

         TRB2->(dbCloseArea())
      Enddo

   Endif

   TRB->(dbCloseArea())

   RestArea(aSC5)
   RestArea(aSA2)

Return aRet

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_InitDad   ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Busca os dados do volume posicionado.                             ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _InitDad(cPed,cVol)

   Local aRet := {}
   Local cQry := ""
   Local aDadRet := {}
   Local nLin := 0

   Local nPos := 0

   dbSelectArea("CB0")
   CB0->(dbSetOrder(1))

   If Select("TRB") <> 0
      TRB->(dbCloseArea())
   Endif

   cQry := " SELECT CB9.CB9_ORDSEP, CB9.CB9_ITESEP, CB9.CB9_PROD,CB9_LOTECT, SB1.B1_DESC, CB9.CB9_LOCAL, CB9.CB9_LCALIZ, CB9.CB9_QTESEP AS SALDO, CB9.CB9_QTESEP AS QTDORI, CB9.CB9_QTESEP * SB1.B1_PESBRU AS PESO, CB9.CB9_CODETI, CB9.CB9_MRECB8 AS RECCB8, CB9.CB9_NUMSER, CB9.CB9_LOTSUG " + _cCRLF
   cQry += " FROM "+RetSqlName("CB6")+" CB6 INNER JOIN "+RetSqlName("CB9")+" CB9 ON CB9.CB9_FILIAL = CB6.CB6_FILIAL AND CB9.CB9_VOLUME = CB6.CB6_VOLUME " + _cCRLF
   cQry += "                                INNER JOIN "+RetSqlName("SB1")+" SB1 ON SB1.B1_COD = CB9.CB9_PROD " + _cCRLF
   cQry += " WHERE CB6.CB6_FILIAL = '"+xFilial("CB6")+"' " + _cCRLF
   cQry += "   AND CB6.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND CB9.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND SB1.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND CB6.CB6_PEDIDO = '"+cPed+"' " + _cCRLF
   cQry += "   AND CB6.CB6_MVOL = '"+cVol+"' " + _cCRLF
   cQry += " ORDER BY CB9.CB9_ORDSEP, CB9.CB9_ITESEP " + _cCRLF

   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB",.F.,.T.)

   //MemoWrite("C:\temp\qryCB8B.txt", cQry)

   If !TRB->(EoF())

      While !TRB->(EoF())

         nPos := aScan(aRet, {|x| x[.OrdSep]+x[.Item]+x[.Prod]+x[.Local]+x[.Ender]+x[.NumSer] == TRB->CB9_ORDSEP + TRB->CB9_ITESEP + TRB->CB9_PROD + TRB->CB9_LOCAL + TRB->CB9_LCALIZ + TRB->CB9_NUMSER  })

         If nPos == 0

            aADD(aRet, Array(.TamVet))
            nLin := len(aRet)

            For _z:=1 to len(aRet[nLin])
               aRet[nLin,_z] := ""
            Next

            aRet[nLin, .OrdSep] := TRB->CB9_ORDSEP
            aRet[nLin, .Item]   := TRB->CB9_ITESEP
            aRet[nLin, .Prod]   := TRB->CB9_PROD
            aRet[nLin, .Desc]   := TRB->B1_DESC
            aRet[nLin, .Local]  := TRB->CB9_LOCAL
            aRet[nLin, .Ender]  := TRB->CB9_LCALIZ
            aRet[nLin, .LoteP]  := TRB->CB9_LOTECT
            aRet[nLin, .SalEnd] := TRB->SALDO
            aRet[nLin, .QtdOri] := TRB->QTDORI
            aRet[nLin, .PesoL]  := TRB->PESO
            aRet[nLin, .Lote]   := TRB->CB9_LOTSUG
            aRet[nLin, .NumSer] := TRB->CB9_NUMSER
            aRet[nLin, .ColDel] := .F.

            aADD(_aRecs, TRB->RECCB8)

         Else
            aRet[nPos, .SalEnd] += TRB->SALDO
            aRet[nPos, .QtdOri] += TRB->QTDORI
            aRet[nPos, .PesoL]  += TRB->PESO
         Endif

         If CB0->(MsSeek( xFilial("CB0") + TRB->CB9_CODETI ))
            aADD(_aItemInc, {TRB->CB9_CODETI, nLin, CB0->CB0_NUMSER, CB0->CB0_QTDE})
         Endif

         TRB->(dbSkip())
      Enddo

   Endif

   TRB->(dbCloseArea())

Return aRet

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_ImpEtqVol ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Busca os dados do volume posicionado.                             ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _ImpEtqVol(cPed,cVol)

   Local cQry := ""
   Local aEtq := {}

   // -- propriedades do array aVolume
   // -- 1- numero do volume formato aaa/bbb
   // -- 2- Cliente
   // -- 3- Transportadora
   // -- 4- Emissao
   // -- 5- Num Nota Fiscal
   // -- 6- Codigo de Barras
   // -- 7- Endereco cliente

   If Select("TRB") <> 0
      TRB->(dbCloseArea())
   Endif

   cQry := " SELECT CB6.CB6_VOLUME, CB6.CB6_NOTA, CB6.CB6_SERIE, CB6.CB6_MVOL, " + _cCRLF
   cQry += "     (SELECT MAX(CB6AUX.CB6_MVOL) FROM "+RetSqlName("CB6")+" CB6AUX WHERE CB6AUX.D_E_L_E_T_ = ' ' AND CB6AUX.CB6_FILIAL = CB6.CB6_FILIAL AND CB6AUX.CB6_PEDIDO = CB6.CB6_PEDIDO) AS VOLMAX, " + _cCRLF
   cQry += "     SF2.F2_CLIENTE, SF2.F2_LOJA, SA1.A1_NOME, SA1.A1_END, SA1.A1_MUN, SF2.F2_TRANSP, SA4.A4_NOME, SF2.F2_EMISSAO, " + _cCRLF
   cQry += "     CB0.CB0_CODETI " + _cCRLF
   cQry += " FROM "+RetSqlName("CB6")+" CB6 INNER JOIN "+RetSqlName("SF2")+" SF2 ON SF2.F2_FILIAL = CB6.CB6_FILIAL AND SF2.F2_DOC = CB6.CB6_NOTA AND SF2.F2_SERIE = CB6.CB6_SERIE " + _cCRLF
   cQry += "                                INNER JOIN "+RetSqlName("SA1")+" SA1 ON SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA " + _cCRLF
   cQry += "                                INNER JOIN "+RetSqlName("SA4")+" SA4 ON SA4.A4_COD = SF2.F2_TRANSP " + _cCRLF
   cQry += "                                 LEFT JOIN "+RetSqlName("CB0")+" CB0 ON CB0.CB0_FILIAL = CB6.CB6_FILIAL AND CB0.CB0_VOLUME = CB6.CB6_VOLUME
   cQry += " WHERE CB6.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND SF2.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND SA1.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND SA4.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND CB0.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND CB6.CB6_FILIAL = '"+xFilial("CB6")+"' " + _cCRLF
   cQry += "   AND CB6.CB6_PEDIDO = '"+cPed+"' " + _cCRLF
   cQry += " ORDER BY CB6.CB6_MVOL " + _cCRLF

   //MemoWrite("C:\temp\qryETQ.txt", cQry)

   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB",.F.,.T.)

   If !TRB->(EoF())

      While !TRB->(EoF())

         aADD(aEtq, { Right(TRB->CB6_MVOL,3) + "/" + Right(TRB->VOLMAX,3),;
         Left(TRB->A1_NOME,35),;
         TRB->F2_TRANSP + " - " + Left(TRB->A4_NOME,25),;
         DtoC(StoD(TRB->F2_EMISSAO)),;
         TRB->CB6_NOTA,;
         TRB->CB0_CODETI,;
         Left(TRB->A1_END,25),;
         Left(TRB->A1_MUN,35) })

         TRB->(dbSkip())
      Enddo

      U_FB002PCP(aEtq)

   Else
      TONE()
      MsgInfo("Não foi possível gerar as etiquetas, verifique a Nota Fiscal.")
   Endif

   TRB->(dbCloseArea())

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_ImpEtqVol ?Autor ?Felipe S. Raota            ?Data ?15/12/14 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descrição ?Busca os dados do volume posicionado.                             ³±?
//±±?         ?                                                                  ³±?
//±±?         ?                                                                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _ImpEtqPlt()

   Local cQry := ""
   Local aEtq := {}

   Local nRecTRB := 0
   Local nQtd := 0

   // propriedades do array aVolume
   //  1 - numero do volume formato aaa/bbb
   //  2 - Cliente
   //  3 - Codigo de Barras
   //  4 - Endereco cliente
   //  5 - Cidade - Pais
   //  6 - DDD + Telefone

   If Select("TRB") <> 0
      TRB->(dbCloseArea())
   Endif

   cQry := " SELECT CB6.CB6_VOLUME, CB6.CB6_NOTA, CB6.CB6_SERIE, CB6.CB6_MVOL, " + _cCRLF
   cQry += "     SF2.F2_DOC, SF2.F2_CLIENTE, SF2.F2_LOJA, SA1.A1_NREDUZ, SA1.A1_NOME, SA1.A1_DDD, SA1.A1_TEL, SA1.A1_END, SA1.A1_MUN, SA1.A1_PAIS, SYA.YA_DESCR, SF2.F2_TRANSP, SA4.A4_NOME, SF2.F2_EMISSAO, " + _cCRLF
   cQry += "     CB0.CB0_CODETI " + _cCRLF
   cQry += " FROM "+RetSqlName("CB6")+" CB6 INNER JOIN "+RetSqlName("SF2")+" SF2 ON SF2.F2_FILIAL = CB6.CB6_FILIAL AND SF2.F2_DOC = CB6.CB6_NOTA AND SF2.F2_SERIE = CB6.CB6_SERIE " + _cCRLF
   cQry += "                                INNER JOIN "+RetSqlName("SA1")+" SA1 ON SA1.A1_COD = SF2.F2_CLIENTE AND SA1.A1_LOJA = SF2.F2_LOJA " + _cCRLF
   cQry += "                                INNER JOIN "+RetSqlName("SA4")+" SA4 ON SA4.A4_COD = SF2.F2_TRANSP " + _cCRLF
   cQry += "                                INNER JOIN "+RetSqlName("SYA")+" SYA ON SYA.YA_CODGI = SA1.A1_PAIS " + _cCRLF
   cQry += "                                 LEFT JOIN "+RetSqlName("CB0")+" CB0 ON CB0.CB0_FILIAL = CB6.CB6_FILIAL AND CB0.CB0_VOLUME = CB6.CB6_VOLUME
   cQry += " WHERE CB6.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND SF2.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND SA1.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND SA4.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND CB0.D_E_L_E_T_ = ' ' " + _cCRLF
   cQry += "   AND CB6.CB6_FILIAL = '"+xFilial("CB6")+"' " + _cCRLF
   cQry += "   AND CB6.CB6_SPALLE = 'S' " + _cCRLF
   cQry += "   AND CB6.CB6_PEDIDO = '"+_cPedido+"' " + _cCRLF
   cQry += " ORDER BY CB6.CB6_VOLUME " + _cCRLF

   //MemoWrite("C:\temp\qryPLT.txt", cQry)

   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"TRB",.F.,.T.)

   TRB->(dbGoTop())
   If !TRB->(EoF())
      COUNT TO nRecTRB
   Endif
   TRB->(dbGoTop())

   If !TRB->(EoF())

      While !TRB->(EoF())

         nQtd++

         aADD(aEtq, { Alltrim(TRB->F2_DOC),; //TRB->CB6_VOLUME,;
         Left(TRB->A1_NOME,32),;
         TRB->CB0_CODETI,;
         Left(TRB->A1_END,25),;
         Alltrim(TRB->A1_MUN) + " - " + Alltrim(TRB->YA_DESCR),;
         TRB->A4_NOME,; //"("+Alltrim(TRB->A1_DDD)+")" + " " + Alltrim(TRB->A1_TEL),;
         StrZero(nQtd,3) + "/" + StrZero(nRecTRB,3)})

         TRB->(dbSkip())
      Enddo

      U_FB007PCP(aEtq)

   Else
      TONE()
      MsgInfo("Não foi possível gerar as etiquetas, verifique o Volume gerado.")
   Endif

   TRB->(dbCloseArea())

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?Semaforo ?Everson da C. Almeida      ?Data ?02/10/2013   ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB104FAT                                                          ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// Programa:  Semaforo
// Autor:     Robert Koch - TCX021
// Data:      30/10/2006
// Cliente:   Generico
// Descricao: Implementa semaforo via arquivo texto. Deve ser chamado passando-se
//            uma string de identificacao do processo a ser bloqueado ou o ID
//            (gerado pela propria funcao) para ser desbloqueado. Cuidado com a string
//            de identificacao, pois serah usada no nome do arquivo de lock.
//
//            Ex.:
//            user function teste ()
//               local _nLock := U_Semaforo ("TESTE_DE_LOCK")
//               // ... procedimentos ...
//               U_Semaforo (_nLock)
//            return
//
// Historico de alteracoes:
//


// --------------------------------------------------------------------------
User Function Sema(xParam)
   Local nHdl := 0
   Local sArq := ""
   Local sDados := ""
   Local nTamDado := 20
   Local lTenta := .T.
   Local sProcesso := ""

   // Se o parametro informado for do tipo caracter, entendo que seja a descricao/codigo
   // do processo a ser bloqueado. Usarei esse codigo na criacao do arquivo de bloqueio.
   // Se o parametro informado for do tipo numero, entendo que seja o 'handle' do
   // arquivo de lock criado na chamada anterior e que deverah, portanto, ser desbloqueado.
   If ValType (xParam) == "C"
      sProcesso = xParam
      sArq := "\semaforo\" + Procname () + "_" + alltrim (xParam) + ".lck"
   ElseIf ValType (xParam) == "N"
      FClose (xParam)
      Return 0
   Else
      MsgAlert ("Programa " + Procname () + " recebeu parametro incorreto da funcao " + Procname(1))
      Return 0
   Endif

   // Cria o arquivo, caso ainda nao exista.
   If !File(sArq)
      nHdl = FCreate(sArq)
      If nHdl == -1
         Alert("Erro na criacao do arquivo de semaforo " + sArq)
         Return 0
      Else
         FClose (nHdl)
      Endif
   Endif


   // Tenta abrir o arquivo para gravacao
   lTenta = .T.
   Do While lTenta
      nHdl = FOpen (sArq, FO_WRITE + FO_DENYWRITE)
      If nHdl == -1
         //            alert ("Nao consegui abrir para gravacao")
         nHdl = FOpen (sArq, FO_READ + FO_SHARED)
         If nHdl == -1
            TONE()
            MsgAlert ("Processo '" + sProcesso + "' bloqueado. Nao foi possivel abrir o arquivo de bloqueio para saber qual o usuario que esta bloqueando. Nome do arquivo: " + sArq)
            Return 0
         Else
            TONE()
            lTenta = MsgYesNo ("Processo '" + sProcesso + "' bloqueado." + chr (13) + chr (10) + chr (13) + chr (10) + ;
            "Usuario: " + alltrim (freadstr (nHdl, nTamDado)) + chr (13) + chr (10) + ;
            "Estacao: " + alltrim (fReadStr (nHdl, nTamDado)) + chr (13) + chr (10) + ;
            "Data/hora: " + alltrim (fReadStr (nHdl, nTamDado)) + chr (13) + chr (10) + chr (13) + chr (10) + ;
            "Deseja tentar novamente?")
            FClose (nHdl)
         endif
      else
         //            alert ("consegui abrir para gravacao")
         lTenta := .F.
         sDados := Padr(Left (cUserName,                      nTamDado), nTamDado, " ")
         sDados += Padr(Left (GetComputerName (),             nTamDado), nTamDado, " ")
         sDados += Padr(Left (DtoC (Date ()) + "-" + Time (), nTamDado), nTamDado, " ")
         sDados += Padr(Left (ProcName (1),                   nTamDado), nTamDado, " ")
         fWrite (nHdl, sDados)
         Return nHdl
      EndIf
   EndDo
Return 0

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_105FAT  ?Felipe S. Raota         ?Data ?12/12/2014       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Efetua faturamento.                                    ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _105FAT()

   Local aPvlNfs := {}
   Local aPedSep := {}
   Local cSerie  := GetMV("MV_ACDSERI")
   Local lExcNF  := GetMV("MV_CBEXCNF")=='1'
   Local aRegSD2
   Local aRegSE1
   Local aRegSE2
   Local lNFOK
   Local lSai := .F.
   Local nI
   Local cUltTipoExp := ""

   Local aOrdAux := {}

   Private nModulo := 4

   _lLimpa := .T.

   lMsErroAuto := .F.

   //Begin Transaction

   //Analisa()

   aADD(aPvlNfs,{})

   //MsgInfo("Libera PV")

   CB7->(dbSetOrder(2))
   If CB7->(MsSeek( xFilial("CB7") + _cPedido ))

      While !CB7->(EoF()) .AND. CB7->CB7_FILIAL + CB7->CB7_PEDIDO == xFilial("CB7") + _cPedido

         cOrdSep := CB7->CB7_ORDSEP

         If aScan(aOrdAux, {|x| x == cOrdSep}) == 0

            cUltTipoExp := CBUltExp(CB7->CB7_TIPEXP)

            Libera(aPvlNfs)

            aADD(aOrdAux, cOrdSep)

         Endif

         CB7->(dbSkip())
      Enddo

   Endif

   If len(aPvlNfs) == 0
      TONE()
      MsgAlert("Problema ao buscar itens liberados do Pedido de Venda.")
      MsUnLockAll()
      lSai := .T.
      //DisarmTransaction()
      BREAK
   EndIf

   //U_ShowArray(aPvlNfs)

   Pergunte("MT461A",.F.)

   If !lSai

      For nI:=1 To Len(aPvlNfs)

         cNota := ""

         If len(aPvlNfs[nI]) > 0

            //cNota := Processa({ || MaPvlNfs(aPvlNfs[nI],cSerie, .F., .F., .F., .T., .F., 0, 0, .T., .F.) } , "Gerando Nota Fiscal..." )
            cNota := MaPvlNfs(aPvlNfs[nI],cSerie, .F., .F., .F., .T., .F., 0, 0, .T., .F.)

            BEGIN TRANSACTION

               For _c:=1 to len(aOrdAux)
                  cOrdSep := aOrdAux[_c]
                  AtuCB0(cNota,cSerie,.F.,(nI==1))
               Next

            End transaction

            MsgInfo("Nota Fiscal gerada com sucesso: " + cNota)

         Else
            TONE()
            MsgAlert("Ocorreu um problema ao buscar itens liberados, verifique o status do Pedido de Venda.")
            EXIT
         Endif

      Next

   Endif

   If !InTransact() //Nao retirar
      dbUnLockAll()
   Endif

   If lMsErroAuto
      MostraErro()
   EndIf

   Reclock('CB7',.F.)
   CB7->CB7_STATUS := "5"  // gerado nota fiscal
   CB7->CB7_STATPA := " "  // Pausa
   CB7->CB7_STATPA := " "
   CB7->CB7_DTFIMS := dDataBase
   CB7->CB7_HRFIMS := StrTran(Time(),":","")
   CB7->(MsUnLock())

   MsUnLockAll()

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_GetPeso ?Felipe S. Raota         ?Data ?22/12/2014       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Permite informar o peso do volume gerado.              ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _GetPeso()

   Local aPergs := {}
   Local aRet   := {}
   Local nPL := 0 //CriaVar("CB6_SPLIQ")
   Local nPB := 0 //CriaVar("CB6_SPBRU")

   nPL := _nPesoL
   nPB := _nPesoL + _nPesoE

   aADD(aPergs, {1, "Peso Liquido", nPL, X3Picture(PADR("CB6_MPLIQ", 10, "")), "MV_PAR01 > 0",'', ".T.",60,.F.})
   aADD(aPergs, {1, "Peso Bruto",   nPB, X3Picture(PADR("CB6_MPBRU", 10, "")), "MV_PAR02 > 0",'', ".T.",60,.F.})

   //Parambox ( aParametros@cTitle@aRet [ bOk ] [ aButtons ] [ lCentered ] [ nPosX ] [ nPosy ] [ oDlgWizard ] [ cLoad ] [ lCanSave ] [ lUserSave ] ) --> aRet

   If ParamBox(aPergs, "Peso do Volume", aRet,,,,,,,,.F.,.F.)
      nPL := aRet[1]
      nPB := aRet[2]
   Else
      Return {}
   Endif

Return {nPL,nPB}

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_105FAT  ?Felipe S. Raota         ?Data ?12/12/2014       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Efetua faturamento.                                    ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _GeraNota()

   Local lOk := .T.

   dbSelectArea("CB8")
   CB8->(dbSetOrder(2))

   If CB8->(MsSeek( xFilial("CB8") + _cPedido ))

      While !CB8->(EoF()) .AND. CB8->CB8_FILIAL + CB8->CB8_PEDIDO == xFilial("CB8") + _cPedido

         If CB8->CB8_SALDOS <> 0
            lOk := .F.
            EXIT
         Endif

         CB8->(dbSkip())
      Enddo

   Else
      lOk := .F.
   Endif

   if !empty(_cAviso)
      MsgInfo(_cAviso)
   endif

   If lOk
      Processa({|_lEnd| _105FAT()} , "Gerando Nota Fiscal..." )
      Processa({|_lEnd| _ImpEtq(_cPedido,_cVolume)} , "Gerando etiquetas..." )
   Else
      TONE()
      MsgAlert("Pedido não est?pronto para geração da Nota Fiscal.")
   Endif

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_MntPallet  ?Felipe S. Raota         ?Data ?28/01/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Manutenção de Pallets                                  ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _MntPallet()

   // S?pode montar Pallet se o pedido j?foi faturado
   dbSelectArea("SD2")
   SD2->(dbSetOrder(8)) // D2_FILIAL+D2_PEDIDO+D2_ITEMPV

   If !SD2->(MsSeek( xFilial("SD2") + _cPedido ))
      TONE()
      MsgAlert("Pedido de Venda ainda não foi faturado.")
      Return
   Endif

   _MarkVol(SD2->D2_DOC, SD2->D2_SERIE)

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_MarkVol    ?Felipe S. Raota         ?Data ?28/01/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Manutenção de Pallets                                  ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _MarkVol(_cNfPlt, _cSerPlt)

   Local nX := 0
   Local oOk := LoadBitmap(GetResources(), "LBOK")
   Local oNo := LoadBitmap(GetResources(), "LBNO")
   Local _oOk := LoadBitmap(GetResources(), "ENABLE")
   Local _oNo  := LoadBitmap(GetResources(), "DISABLE")
   Local oQual, oDlg := NIL
   Local aVols := {}
   Local lCont := .T.
   Local cVar := ""

   Local lRunDblClick := .T.
   Local cCad    := "Selecionar Volumes"

   dbSelectArea("CB6")

   Do While lCont

      aVols := {}

      CB6->(dBOrderNickname("_MVOL")) // CB6_FILIAL+CB6_PEDIDO+CB6_MVOL
      If CB6->(MsSeek( xFilial("CB6") + _cPedido ))

         While !CB6->(EoF()) .AND. CB6->CB6_FILIAL + CB6->CB6_PEDIDO == xFilial("CB6") + _cPedido
            If CB6->CB6_SPALLE <> "S"
               aADD(aVols,{.F., CB6->CB6_MVOL, CB6->CB6_VOLUME, RTrim(Transform(CB6->CB6_SPBRU," @E 999999.9999")), CB6->CB6_MVOLPA})
            Endif
            CB6->(DbSkip())
         Enddo

      Endif

      If Len(aVols) > 0

         DEFINE MSDIALOG oDlg TITLE "Montagem de Pallets" From 5,0 To 31,73 OF oMainWnd

         @0.5, 0.3 TO 13.6, 30.0 LABEL "Selecionar Volumes" OF oDlg

         @1.0,.7 LISTBOX oQual VAR cVar Fields HEADER "",OemToAnsi("Volume"),OemToAnsi("Código"),OemToAnsi("Peso Bruto"), OemToAnsi("Pallet") SIZE 230,170 ON DBLCLICK(aVols := Troca(oQual:nAt, aVols), oQual:Refresh()) NOSCROLL
         oQual:SetArray(aVols)
         oQual:bLine := { || { IIF(aVols[oQual:nAt, 1], oOk, oNo),aVols[oQual:nAt, 2],aVols[oQual:nAt, 3],aVols[oQual:nAt, 4],aVols[oQual:nAt, 5] }}
         oQual:bHeaderClick := {|oObj,nCol| IIF(lRunDblClick .AND. nCol==1, aEval(aVols, {|e| e[1] := !e[1]}),Nil), lRunDblClick := !lRunDblClick, oQual:Refresh()}

         oButton := tButton():New( 10,246,'Gerar'    ,oDlg,{|| _GerPallet(aVols, _cNfPlt, _cSerPlt), lCont := .T. ,oDlg:End() },35,11,,,,.T.)
         oButton := tButton():New( 25,246,'Refazer'  ,oDlg,{|| _RefPallet(aVols, @oQual), lCont := .T. ,oDlg:End() },35,11,,,,.T.)

         oButton := tButton():New( 40,246,'Etiqueta' ,oDlg,{|| _ReImpEtq(aVols, @oQual), lCont := .T. ,oDlg:End() },35,11,,,,.T.)

         oButton := tButton():New(178,246,'Fechar'   ,oDlg,{|| lCont := .F. ,oDlg:End() },35,11,,,,.T.)

         ACTIVATE MSDIALOG oDlg

      Else
         TONE()
         Alert("Nenhum volume encontrado!")
      Endif

   Enddo

   DeleteObject(oOk)
   DeleteObject(oNo)

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?Troca     ?Felipe S. Raota         ?Data ?28/01/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Manutenção de Pallets                                  ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function Troca(nIt, aArray)

   aArray[nIt, 1]:= !aArray[nIt, 1]

Return(aArray)

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?MarkAll     ?Felipe S. Raota         ?Data ?28/01/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Manutenção de Pallets                                  ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function MarkAll(aArray)

   Local nY := 0

   For nY := 1 to len(aArray)
      aArray[nY, 1] := .T.
   Next

Return(aArray)

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_GerPallet  ?Felipe S. Raota         ?Data ?29/01/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Manutenção de Pallets                                  ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _GerPallet(aVols, _cNfPlt, _cSerPlt)

   Local nX := 0
   Local lMark := .F.
   Local cCodVol := ""

   If !MsgYesNo("Deseja gerar o Pallet para os volumes selecionados?")
      Return
   Endif

   dbSelectArea("SC5")
   SC5->(dbSetOrder(1))

   dbSelectArea("CB9")
   CB9->(dbSetOrder(4)) // CB9_FILIAL+CB9_VOLUME

   dbSelectArea("CB6")
   CB6->(dbSetOrder(1))

   For nX:=1 to len(aVols)

      If aVols[nX,._Mark]

         If !lMark

            If SC5->(MsSeek( xFilial("SC5") + _cPedido ))

               //********************************************************
               // Gero registro na tabela padrão CB6 - Volumes do Pallet
               //********************************************************
               cCodVol := CB6->(GetSX8Num("CB6","CB6_VOLUME"))
               ConfirmSX8()

               CB6->(RecLock("CB6",.T.))
               CB6->CB6_FILIAL := xFilial("CB6")
               CB6->CB6_VOLUME := cCodVol
               CB6->CB6_PEDIDO := _cPedido
               CB6->CB6_TIPVOL := ""
               CB6->CB6_STATUS := "1" // ABERTO
               CB6->CB6_MVOL   := ""
               CB6->CB6_NOTA   := _cNfPlt
               CB6->CB6_SERIE  := _cSerPlt
               CB6->CB6_SPLIQ  := 0
               CB6->CB6_SPBRU  := 0
               CB6->CB6_SPALLE := "S"
               CB6->(MsUnlock())

               // Gera etiqueta de VOLUME
               CBGrvEti('05',{cCodVol,_cPedido,"",""})

               // Grava log da etiqueta gerada pela função CBGrvEti()
               CB0->(CBLog("01",{CB0_CODPRO,CB0_QTDE,CB0_LOTE,CB0_SLOTE,CB0_LOCAL,CB0_LOCALI,CB0_NUMSEQ,"",CB0_CODETI,""}))

               lMark := .T.

            Endif

         Endif

         If CB9->(MsSeek( xFilial("CB9") + aVols[nX,._Vol] ))

            While !CB9->(EoF()) .AND. CB9->CB9_FILIAL + CB9->CB9_VOLUME == xFilial("CB9") + aVols[nX,._Vol]

               RecLock("CB9", .F.)
               CB9->CB9_SUBVOL := CB9->CB9_VOLUME
               CB9->CB9_VOLUME := cCodVol
               MsUnLock()

               CB9->(dbSkip())
            Enddo

         Endif

         If CB6->(MsSeek( xFilial("CB6") + aVols[nX,._Vol] ))

            RecLock("CB6", .F.)
            CB6->CB6_MVOLPA := cCodVol
            MsUnLock()

         Endif

      Endif

   Next

   If !lMark
      TONE()
      MsgInfo("Nenhum volume selecionado!")
   Else
      MsgInfo("Pallet gerado: " + Alltrim(cCodVol) + ".")
   Endif

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_RefPallet  ?Felipe S. Raota         ?Data ?29/01/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Manutenção de Pallets                                  ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _RefPallet(aVols, oQual)

   Local nX := 0
   Local nLinSel := oQual:nAt
   Local cPallet := aVols[nLinSel, ._Palle]
   Local aRecCB9 := {}

   If Empty(cPallet)
      TONE()
      MsgAlert("Volume selecionado não possui Pallet vinculado!")
      Return
   Endif

   If !MsgYesNo("Deseja refazer o Pallet: " + Alltrim(cPallet) + "?")
      Return
   Endif

   dbSelectArea("CB0")
   CB0->(dbOrderNickname("_VOLETQ")) // CB0_FILIAL+CB0_VOLUME

   dbSelectArea("CB9")
   CB9->(dbSetOrder(4)) // CB9_FILIAL+CB9_VOLUME

   dbSelectArea("CB6")
   CB6->(dbSetOrder(1))

   If CB9->(MsSeek( xFilial("CB9") + cPallet ))

      While !CB9->(EoF()) .AND. CB9->CB9_FILIAL + CB9->CB9_VOLUME == xFilial("CB9") + cPallet

         aADD(aRecCB9, CB9->(RecNo()))

         CB9->(dbSkip())
      Enddo

   Endif

   For nX:=1 to len(aRecCB9)

      CB9->(dbGoTo(aRecCB9[nX]))
      If CB9->(RecNo()) == aRecCB9[nX]

         RecLock("CB9", .F.)
         CB9->CB9_VOLUME := CB9->CB9_SUBVOL
         CB9->CB9_SUBVOL := ""
         MsUnLock()

      Endif

   Next

   For nX:=1 to len(aVols)

      If aVols[nX,._Palle] == cPallet

         // Refaz volume principal
         If CB6->(MsSeek( xFilial("CB6") + aVols[nX,._Vol] ))
            RecLock("CB6", .F.)
            CB6->CB6_MVOLPA := ""
            MsUnLock()
         Endif

      Endif

   Next

   // Remove volume (Pallet)
   If CB6->(MsSeek( xFilial("CB6") + cPallet ))
      RecLock("CB6", .F.)
      CB6->(dbDelete())
      MsUnLock()
   Endif

   // Remove etiqueta de Pallet
   If CB0->(MsSeek( xFilial("CB0") + cPallet ))
      RecLock("CB0", .F.)
      CB0->(dbDelete())
      CB0->(MsUnLock())
   Endif

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Função    ?_ReImpEtq  ?Felipe S. Raota         ?Data ?29/01/2015       ±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ?FB105FAT - Manutenção de Pallets                                  ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function _ReImpEtq(aVols, oQual)

   Local nX := 0
   Local nLinSel := oQual:nAt
   Local cPallet := aVols[nLinSel, ._Palle]
   Local aRecCB9 := {}

   If Empty(cPallet)
      TONE()
      MsgAlert("Volume selecionado não possui Pallet vinculado!")
      Return
   Endif

   If !MsgYesNo("Deseja reimprimir as etiquetas de Pallet?")
      Return
   Endif

   Processa({|_lEnd| _ImpEtqPlt()} , "Gerando etiquetas..." )

Return

///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±³Fun‡ao    ?Libera   ?Autor ?ACD                   ?Data ?07/03/05 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Descri‡ao ?Liberacao dos itens do pedido para a geracao da Nota       ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?SIGAACD                                                    ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
//*/
Static Function Libera(aPvlNfs,lEstorno,aItensDiverg)

   Local cSeeKCB9 := ""
   Local nItem  := 0
   Local   nX
   Local   nPrcVen  :=0
   Local   lContinua   := .f.
   Local   aEmp        :={}
   Local   aPedidos    :={}
   Local nMaxItens := GETMV("MV_NUMITEN")   //Numero maximo de itens por nota (neste caso por ordem de separacao)- by Erike
   Local   lACD168FLIB := .F.

   Default lEstorno    := .F.
   Default aItensDiverg:= {}

   nMaxItens := If(Empty(nMaxItens),99,nMaxItens)

   CB8->(DbSetOrder(1))
   CB8->(DbSeek(xFilial("CB8")+cOrdSep))
   While  CB8->(! Eof() .AND. CB8_FILIAL+CB8_ORDSEP==xFilial('CB8')+cOrdSep)
      If Ascan(aPedidos,{|x| x[1]+x[2]== CB8->(CB8_PEDIDO+CB8_ITEM)}) == 0
         aadd(aPedidos,{CB8->CB8_PEDIDO,CB8->CB8_ITEM})
      EndIf
      CB8->(DbSkip())
   EndDo

   ///*
   //CB8->(DbSetOrder(2))
   //CB8->(DbSeek(xFilial("CB8")+_cPedido))
   //While  CB8->(! Eof() .AND. CB8_FILIAL+CB8_PEDIDO==xFilial('CB8')+_cPedido)
   //If Ascan(aPedidos,{|x| x[1]+x[2]== CB8->(CB8_PEDIDO+CB8_ITEM)}) == 0
   //aadd(aPedidos,{CB8->CB8_PEDIDO,CB8->CB8_ITEM, CB8->CB8_ORDSEP})
   //EndIf
   //CB8->(DbSkip())
   //EndDo
   //*/
   //aPvlNfs  :={}
   //U_ShowArray(aPedidos)

   For nX:= 1 to len(aPedidos)

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
      //³Libera quantidade embarcada?
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
      SC5->(dbSetOrder(1)) //-- C5_FILIAL+C5_NUM
      SC5->(DbSeek(xFilial("SC5")+aPedidos[nx,1]))
      SC6->(DbSetOrder(1)) //-- C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
      SC6->(DbSeek(xFilial("SC6")+aPedidos[nx,1]+aPedidos[nx,2]))
      SC9->(DbSetOrder(1)) //-- C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO

      //cOrdSep := aPedidos[nX,3]
      //CB7->(DbSetOrder(1)) //-- CB7_ORDSEP
      //CB7->(DbSeek(xFilial("CB7")+cOrdSep))

      If !SC9->(DbSeek(xFilial("SC9")+aPedidos[nx,1]+aPedidos[nx,2]))
         If lEstorno
            Do While SC6->(!Eof() .and. C6_FILIAL+C6_NUM+C6_ITEM==xFilial("SC6")+aPedidos[nX,1]+aPedidos[nx,2])
               aEmp := CarregaEmpenho(lEstorno)
               nQtdLib := SC6->C6_QTDVEN
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //?LIBERA (Pode fazer a liberacao novamente caso com novos lotes?
               //?        caso possua)                                         ?
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

               RecLock('SC6')
               MaLibDoFat(SC6->(Recno()),nQtdLib,.T.,.T.,.F.,.F., .F.,.F., NIL,{||SC9->C9_ORDSEP := cOrdSep},aEmp,.T.)
               SC6->(DbSkip())
            EndDo
         EndIf
         Loop
      EndIf

      Do While SC6->(!Eof() .and. C6_FILIAL+C6_NUM+C6_ITEM==xFilial("SC6")+aPedidos[nx,1]+aPedidos[nx,2])

         If lEstorno
            nQtdLib := SC6->C6_QTDVEN
         Else
            nQtdLib := SC6->C6_QTDEMP
         EndIf

         lContinua:= .f.
         While SC9->(! Eof() .and. C9_FILIAL+C9_PEDIDO+C9_ITEM==xFilial("SC9")+SC6->(C6_NUM+C6_ITEM))
            If Empty(SC9->C9_NFISCAL) .and. SC9->C9_AGREG == CB7->CB7_AGREG
               lContinua:= .t.
               Exit
            EndIf
            SC9->(DbSkip())
         Enddo
         If !lContinua
            SC6->(DbSkip())
            Loop
         EndIf

         CB8->(DbSetOrder(2))
         If ! CB8->(DbSeek(xFilial("CB8")+SC6->(C6_NUM+C6_ITEM)))
            SC6->(DbSkip())
            Loop
         EndIf

         // Alterado por Felipe S. Raota - 30/06/15
         // Ajusta o lote conforme o que foi requisitado pela ordem de separação.
         ///*
         //If ExistBlock("ACD168FLIB")
         //// Ponto de entrada para forcar a liberacao de pedidos:
         //lACD168FLIB := (If(ValType((lACD168FLIB := ExecBlock("ACD168FLIB",.F.,.F.))) == "L",lACD168FLIB,.F.))
         //EndIf
         //*/

         lACD168FLIB := .T.

         //Esta validacao sera verdadeira se o produto tiver rastro e nao houver verficacao no momento da leitura
         //sendo assim sendo necessario estonar o SDC e gera outro conforme os itens lidos pelo coletor.
         //ou se o item do pedido estiver marcado com divergencia da leitura o mesmo devera ser estornado e sera
         //necessario liberar novamente sem o vinculo da ordem de separacao.
         If (RASTRO(SC6->C6_PRODUTO) .AND. CB8->CB8_CFLOTE <> "1" ) .or. !Empty(aItensDiverg) .or. lACD168FLIB

            aEmp := CarregaEmpenho(lEstorno) // Nao eh estorno
            SC9->(DbSeek(xFilial("SC9")+SC6->(C6_NUM+C6_ITEM)))
            While SC9->(! Eof() .and. C9_FILIAL+C9_PEDIDO+C9_ITEM==xFilial("SC9")+SC6->(C6_NUM+C6_ITEM))
               If ! Empty(SC9->C9_NFISCAL) .or. SC9->C9_AGREG # CB7->CB7_AGREG
                  SC9->(DbSkip())
                  Loop
               EndIf

               //SC9->(a460Estorna())  //estorna o que estava liberado no sdc e sc9
               SC9->(DbSkip())
            Enddo
            ///*
            //If !Empty(aItensDiverg)
            //// NAO LIBERA CREDITO NEM ESTOQUE...ITEM COM DIVERGENCIA APONTADA (MV_DIVERPV)
            //MaLibDoFat(SC6->(Recno()),0,.F.,.F.,.F.,.F., .F.,.F., NIL,{||SC9->C9_ORDSEP := Space(TamSx3("C9_ORDSEP")[1])},aEmp,.T.)
            //Else
            //// LIBERA NOVAMENTE COM OS NOVOS LOTES
            //MaLibDoFat(SC6->(Recno()),nQtdLib,.T.,.T.,.F.,.F., .F.,.F., NIL,{||SC9->C9_ORDSEP := cOrdSep},aEmp,.T.)
            //EndIf
            //*/

            aAreaC6 := SC6->(GetArea())

            DbSelectArea("SC6")
            RecLock("SC6",.F.)

            Begin Transaction
               // LIBERA NOVAMENTE COM OS NOVOS LOTES
               //MaLibDoFat(SC6->(Recno()),nQtdLib,.T.,.T.,.F.,.F., .F.,.F.)//,NIL,{||SC9->C9_ORDSEP := cOrdSep},aEmp,.T.)
            End Transaction

            SC6->(MsUnLock())

            RestArea(aAreaC6)

         EndIf

         SC9->(DbSetOrder(1))
         SC9->(DbSeek(xFilial("SC9")+SC6->(C6_NUM+C6_ITEM)))               //FILIAL+NUMERO+ITEM
         While SC9->(! Eof() .and. C9_FILIAL+C9_PEDIDO+C9_ITEM==xFilial("SC9")+SC6->(C6_NUM+C6_ITEM))

            If ! Empty(SC9->C9_NFISCAL) .or. SC9->C9_AGREG # CB7->CB7_AGREG .or. SC9->C9_ORDSEP # CB7->CB7_ORDSEP
               SC9->(DbSkip())
               Loop
            EndIf

            //-- So carrega pedidos para serem separados de produtos separados
            If cSeeKCB9 <> SC9->(xFilial("SC9")+C9_ORDSEP+C9_ITEM+C9_PRODUTO+C9_LOCAL)
               CB9->(DbSetOrder(6))
               cSeekCB9 := xFilial("CB9")+cOrdSep+SC9->(C9_ITEM+C9_PRODUTO+C9_LOCAL)
               If ! CB9->( DbSeek(cSeekCB9) )
                  SC9->( DbSkip() )
                  Loop
               EndIf
            EndIf

            SE4->(DbSetOrder(1))
            SE4->(DbSeek(xFilial("SE4")+SC5->C5_CONDPAG))
            SB1->(DbSetOrder(1))
            SB1->(DbSeek(xFilial("SB1")+SC6->C6_PRODUTO))              //FILIAL+PRODUTO
            SB2->(DbSetOrder(1))
            SB2->(DbSeek(xFilial("SB2")+SC6->(C6_PRODUTO+C6_LOCAL)))  //FILIAL+PRODUTO+LOCAL
            SF4->(DbSetOrder(1))
            SF4->(DbSeek(xFilial("SF4")+SC6->C6_TES) )                 //FILIAL+CODIGO

            nPrcVen := SC9->C9_PRCVEN

            If ( SC5->C5_MOEDA <> 1 )
               nPrcVen := a410Arred(xMoeda(nPrcVen,SC5->C5_MOEDA,1,dDataBase,8),"D2_PRCVEN")
            EndIf

            //If Empty(nItem) .Or. (nItem >=nMaxItens)
            // aadd(aPvlNfs,{})
            // nItem := 0
            //EndIf

            SC9->(aADD(aPvlNfs[Len(aPvlNfs)],;
            {C9_PEDIDO,;       // 01
            C9_ITEM   ,;     // 02
            C9_SEQUEN ,;     // 03
            C9_QTDLIB ,;     // 04
            nPrcVen   ,;     // 05
            C9_PRODUTO,;     // 06
            (SF4->F4_ISS=="S"),;   // 07
            SC9->(RecNo()),;    // 08
            SC5->(RecNo()),;    // 09
            SC6->(RecNo()),;    // 10
            SE4->(RecNo()),;    // 11
            SB1->(RecNo()),;    // 12
            SB2->(RecNo()),;    // 13
            SF4->(RecNo())}))    // 14
            nItem++
            SC9->(DbSkip())
         EndDo
         SC6->(DbSkip())
      Enddo
   Next
Return

///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
//±±³Funcao    ?CarregaEmpenho ?Autor ?Anderson Rodrigues  ?Data ?06/01/04³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
//±±³Descri‡ao ?Retorna os produtos realmente separados para atualizar o emp. ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±?Uso      ?SIGAACD                                                       ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//*/
Static Function CarregaEmpenho()
   Local aEmp:={}
   Local aEtiqueta:={}

   CB9->(DBSetOrder(11))
   CB9->(DbSeek(xFilial("CB9")+CB7->CB7_ORDSEP+SC6->C6_ITEM+SC6->C6_NUM))
   While CB9->(! Eof() .and. CB9_FILIAL+CB9_ORDSEP+CB9_ITESEP+CB9_PEDIDO == xFilial("SC9")+CB7->CB7_ORDSEP+SC6->C6_ITEM+SC6->C6_NUM)
      nPos :=ascan(aEmp,{|x| x[1]+x[2]+x[3]+x[4]+x[11] == CB9->(CB9_LOTECT+CB9_NUMLOT+CB9_NUMSER+CB9_LCALIZ+CB9_LOCAL)})
      If nPos ==0
         CB9->(aadd(aEmp,{CB9_LOTECT,CB9_NUMLOT,CB9_LCALIZ,CB9_NUMSER,CB9_QTESEP,ConvUM(CB9_PROD,CB9_QTESEP,0,2),,,,,CB9_LOCAL,0}))
      Else
         aEmp[nPos,5] +=CB9->CB9_QTESEP
      EndIf
      If ! Empty(CB9->CB9_CODETI)
         aEtiqueta := CBRetEti(CB9->CB9_CODETI,"01")
         If ! Empty(aEtiqueta)
            aEtiqueta[13]:= CB7->CB7_NOTA
            aEtiqueta[14]:= CB7->CB7_SERIE
            CBGrvEti("01",aEtiqueta,CB9->CB9_CODETI)
         EndIf
      EndIf
      CB9->(DBSkip())
   EndDo
Return aEmp

///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±³Fun‡ao    ?AtuCB0   ?Autor ?ACD                   ?Data ?03/03/05 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Descri‡ao ?Atualizacao das Etiquetas apos a geracao da Nota           ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?SIGAACD                                                    ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
//*/
Static Function AtuCB0(cNota,cSerie,lEstorna,lInfoNFs)

   Local aVolume := {}
   Local aRetCB0 := {}

   Local cCliFil := "" //GetMV("FB_CLIFIL")
   Local lRepFil := .F.
   Local nCmp := 0
   Local aAuxCB0 := {}

   Default lEstorna := .F.
   Default lInfoNFs := .T.

   SF2->(DbSetOrder(1))
   SF2->(DbSeek(xFilial("SF2")+PADR(cNota,TamSX3("F2_DOC")[1])+cSerie))

   lRepFil := .F.//Alltrim(cCliFil) == SF2->F2_CLIENTE

   dbSelectArea("SC9")
   SC9->(dbSetOrder(1)) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO

   dbSelectArea("CB0")
   CB0->(dbSetOrder(1)) // CB0_FILIAL+CB0_CODETI

   aAuxCB0 := Array(CB0->(FCount()))

   CB7->(DbSetOrder(1))
   CB7->(DbSeek(xFilial("CB7")+cOrdSep))

   CB6->(DBSetOrder(1))

   // soma a quantidade de volumes da ordem de separacao
   CB9->(DbSetOrder(1))
   CB9->(DBSeek(xFilial("CB9")+CB7->CB7_ORDSEP))
   While CB9->(!Eof() .and. xFilial("CB9")+CB7->CB7_ORDSEP == CB9_FILIAL+CB9_ORDSEP)

      If aScan(aVolume,CB9->CB9_VOLUME) == 0

         aADD(aVolume,CB9->CB9_VOLUME)

         If CB6->(DbSeek(xFilial("CB6")+CB9->CB9_VOLUME))

            RecLock('CB6')
            If !lEstorna
               If lInfoNFs
                  CB6->CB6_NOTA := cNota
                  CB6->CB6_SERIE:= cSerie
               Else
                  CB6->CB6_NOTA := ''
                  CB6->CB6_SERIE:= ''
               EndIf
            Else
               CB6->CB6_NOTA := ''
               CB6->CB6_SERIE:= ''
            EndIf
            CB6->(MsUnlock())
         EndIf

      EndIf

      If lRepFil

         If CB0->(MsSeek( xFilial("CB0") + CB9->CB9_CODETI ))

            For nCmp := 1 to CB0->(FCount())
               If CB0->(FieldName(nCmp)) == "CB0_FILIAL"
                  aAuxCB0[nCmp] := _cFilSP
               Else
                  aAuxCB0[nCmp] := &("CB0->"+CB0->(FieldName(nCmp)))
               Endif

            Next nCmp

            RecLock("CB0",.T.)

            For nCmp := 1 to len(aAuxCB0)
               CB0->(FieldPut(nCmp,aAuxCB0[nCmp]))
            Next

            MsUnLock()

         Endif

      Endif

      aRetCB0 := CBRetEti(CB9->CB9_CODETI,'01')
      If !Empty(aRetCB0)
         If ! lEstorna
            If lInfoNFs
               aRetCB0[13] := cNota
               aRetCB0[14] := cSerie
            Else
               aRetCB0[13] := ''
               aRetCB0[14] := ''
            EndIf
         Else
            aRetCB0[13] := ''
            aRetCB0[14] := ''
         EndIf
         CBGrvEti("01",aRetCB0,CB9->CB9_CODETI)
      EndIf
      CB9->(DbSkip())
   EndDo

   If !lEstorna

      SF2->(DbSetOrder(1))
      SF2->(DbSeek(xFilial("SF2")+PADR(cNota,TamSX3("F2_DOC")[1])+cSerie))
      //RecLock("SF2",.F.)
      // SF2->F2_VOLUME1 := Len(aVolume)   // grava quantidade de volumes na nota
      // SF2->F2_ESPECI1 := IIF(Len(aVolume)==1,"VOLUME","VOLUMES")
      //SF2->(MsUnlock())

      SD2->(DbSetOrder(3))
      If SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
         RecLock("SD2",.F.)
         While SD2->(! Eof()) .and. SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA ==;
            SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA

            If SC9->(MsSeek( xFilial("SC9") + SD2->D2_PEDIDO + SD2->D2_ITEMPV ))

               RecLock("SD2",.F.)
               SD2->D2_ORDSEP := SC9->C9_ORDSEP   // grava ordem de separacao
               SD2->(DbSkip())

            Endif

         Enddo
         SD2->(MsUnlock())
      Endif

      If lInfoNFs
         RecLock('CB7')
         CB7->CB7_NOTA := cNota
         CB7->CB7_SERIE:= cSerie
         CB7->CB7_VOLEMI:= " "
         CB7->CB7_NFEMIT:= " "
         CB7->(MsUnlock())
      EndIf
   Else
      RecLock('CB7')
      CB7->CB7_NOTA   := ""
      CB7->CB7_SERIE  := ""
      CB7->CB7_VOLEMI := " "
      CB7->CB7_NFEMIT := " "
      CB7->(MsUnlock())
   EndIf

Return





Static Function _AltEmp(aCOld)

   Local oDlg
   Local cSeekCB8 := xFilial("CB8") + CB7->CB7_ORDSEP
   Local nOpca := 0
   Local nI,nJ
   Local nPosDel:=0
   Local lAltEmp:=(CB7->CB7_ORIGEM $ '1|3')
   Local nDel
   Local lContinua := .T.

   Local aSize     := {}
   Local aInfo     := {}
   Local aObjects  := {}
   Local aObj      := {}
   Local aButtons  := {}

   Private oGet
   Private Altera  := .T.
   Private Inclui  := .F.
   Private aHeader := {}
   Private aCols   := {}
   Private aAcolsOri   := {}
   Private lAlterouEmp := .f.
   Private lDiverg     := .f.
   Private nItensCB8   := 0

   CB8->(DbSetOrder(1))
   If CB7->CB7_STATUS == "9" .or. ! CB8->( dbSeek( cSeekCB8 ) )
      MsgAlert( "Ordem de separacao concluida.", "Aviso" )
      Return
   EndIf

   RegToMemory("CB7")

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //?Monta o cabecalho                                            ?
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SX3")
   dbSeek( "CB8" )
   While !Eof() .And. ( x3_arquivo == "CB8" )
      If X3USO(x3_usado) .And. cNivel >= x3_nivel
         AAdd(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,x3_tamanho, x3_decimal, x3_valid,x3_usado, x3_tipo, x3_arquivo, x3_context})
      EndIf
      dbSkip()
   EndDo

   MontaCols(cSeekCB8)
   aColsOri := aClone(aCols)

   Begin Transaction

      //----------------------------------------------------------------------------------------------
      //Estorna as informacoes sobre a Ordem de Separacao nas tabelas do sistema caso itens deletados:
      //LimpaInfoOS()

      //--------------------------------------------
      //Estorna os empenhos de todos os itens da OS:
      //AutoGrLog("    MANUTENCAO AUTOMATICA DOS EMPENHOS")
      //AutoGrLog("-------------------------------------------")
      //AutoGrLog("Atualizações da Ordem de Separação: " + Alltrim (CB7->CB7_ORDSEP))
      //AutoGrLog("   *** EXCLUSÃO DOS EMPENHOS")
      //AutoGrLog(" ")

      If !ProcAtuEmp(aCOld,.t.)
         //AutoGrLog("Ocorreu um erro no estorno dos empenhos da OS!")
         //AutoGrLog("Processo abortado!")
         DisarmTransaction()
         Break
      EndIf

      //--------------------------------------------------------------------------------------
      //Deleta os itens da Ordem de Separacao e grava novos registros com base nas alteracoes:
      GravaCB8()

      //---------------------------------------
      //Refaz empenhos de todos os itens da OS:
      //AutoGrLog("   *** INCLUSÃO DOS EMPENHOS")
      //AutoGrLog(" ")

      If !ProcAtuEmp(aCols,.f.)
         //AutoGrLog("Ocorreu um erro no estorno dos empenhos da OS!")
         //AutoGrLog("Processo abortado!")
         DisarmTransaction()
         Break
      EndIf

      //AutoGrLog(" ")
      //AutoGrLog("Manutenção dos Lotes Finalizada.")
      //MostraErro()

      //Atualiza informacoes em CB7:
      AtuCB7()

   End Transaction

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±³Função    ³ProcAtuEmp?Autor ?        Totvs         ?Data ?20/05/09 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Descrição ?Rotina de empenho/estorno empenho sobre PV/OP              ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Sintaxe e ?Void ProcAtuEmp(aItensEmp,lEstorno)                        ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Parametros?aItensEmp = Array contendo os empenhos                     ³±?
//±±?         ?lEstorno  = Indica se empenho/estorno empenho              ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±?Uso      ?Generico                                                   ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?/
Static Function ProcAtuEmp(aItensEmp,lEstorno)

   // Parametros para a chamada da Funcao GravaEmp ------------------------------------------
   Local lEmpSB2  := .t.                          // Indica se Empenha Material no SB2
   Local lEmpSB8SBF := .t.                          // Indica se Empenha Material em SB8/SBF
   Local lCriaSDC  := .t.                          // Indica se cria Registro no SDC
   Local lGravaSD4   := (CB7->CB7_ORIGEM=="3")                // Indica se grava registro no SD4
   Local cOrigem     := If(CB7->CB7_ORIGEM=="1","SC6","SD3")  // Indica a Origem do Empenho (SC6,SD3...)

   Local cProduto  := ''      // Produto
   Local cLocal  := ''      // Armazem
   Local nQtd   := 0      // Quantidade Empenhada
   Local nQtd2UM  := 0      // Quantidade Empenhada na Segunda Unidade de Medida
   Local cLote   := ''      // Lote
   Local cNumLote  := ''      // Sub-Lote
   Local cLocaliza := ''      // Endereço
   Local cNumSerie := ''      // Numero de Serie
   Local cOp   := CB7->CB7_OP   // Codigo da OP
   Local cTrt   := ''      // Sequencia do Empenho / Liberacao do Pedido de Vendas
   Local cPedido  := CB7->CB7_PEDIDO // Pedido de vendas
   Local cItem   := ''        // Item do Pedido de Vendas
   Local cOpOrig  := ''      // OP Original
   Local dEntrega  := cTod("//")   // Data de Entrega do Empenho
   Local aTravas  := {}      // Array para Travamento dos Saldos, Se = {}, nao ha travamento
   Local lProj   := .f.        // Informa se e chamada da Projecao de Estoque
   Local lConsVenc := .t.     // Indica se considera lote vencido
   Local lEncerrOp := .f.       // Indica se Encerra Empenho de OP
   Local cIdDCF  := ''        // Identificador do DFC
   Local dVldLote  := cTod("//")   // Data de Validade do Lote
   //----------------------------------------------------------------------------------------

   Local msg1   := If(lEstorno,"   [Exclusao]","   [Inclusao]")
   Local msg2   := If(lEstorno,"   Exclusao do Empenho OK","   Inclusao do Empenho OK")
   Local nX     := 0
   Local aEmp   := {}

   For nX:= 1 to len(aItensEmp)

      cProduto :=GDFieldGet("CB8_PROD"  ,nX,,,aItensEmp)
      cItem  :=GDFieldGet("CB8_ITEM"  ,nX,,,aItensEmp)
      cLocal :=GDFieldGet("CB8_LOCAL" ,nX,,,aItensEmp)
      cLote  :=GDFieldGet("CB8_LOTECT" ,nX,,,aItensEmp)
      cNumLote :=GDFieldGet("CB8_NUMLOT" ,nX,,,aItensEmp)
      cLocaliz :=GDFieldGet("CB8_LCALIZ" ,nX,,,aItensEmp)
      cNumSer  :=GDFieldGet("CB8_NUMSER" ,nX,,,aItensEmp)
      nQtd  :=GDFieldGet("CB8_QTDORI" ,nX,,,aItensEmp)
      cTrt  :=GDFieldGet("CB8_SEQUEN" ,nX,,,aItensEmp)

      nQtd2UM  :=ConvUm(cProduto,nQtd,nQtd2UM,2)

      If ascan(aEmp,{|x| x[1]+x[2]+x[3]+x[4]+x[5] == cProduto+cItem+cLocal+cLote+cNumLote+cNumSer}) == 0
         aadd(aEmp,{cProduto,cItem,cLocal,cLote,cNumLote,cPedido,nQtd,nQtd2UM,cLocaliz,cNumSer,cTrt})
      Endif

   Next

   For nX:=1 to Len(aEmp)

      //AutoGrLog(msg1)
      //AutoGrLog("   Produto...: "+aEmp[nX,1])
      //AutoGrLog("   Item......: "+aEmp[nX,2])
      //AutoGrLog("   Quantidade: "+Alltrim(Str(aEmp[nX,7])))
      //AutoGrLog("   Armazem...: "+aEmp[nX,3])
      //AutoGrLog("   Lote......: "+aEmp[nX,4])
      //AutoGrLog("   Num.Serie.: "+aEmp[nX,10])
      If !Empty(cPedido)
         //AutoGrLog("   Pedido....: "+cPedido )
      Else
         //AutoGrLog("   Op........: "+cOp )
      Endif

      SB8->(DbSetOrder(3))
      If SB8->(DbSeek(xFilial("SB8") + aEmp[nX,1] + aEmp[nX,3] + aEmp[nX,4]))
         dVldLote := SB8->B8_DTVALID
      Endif

      GravaEmp(aEmp[nX,1],aEmp[nX,3],aEmp[nX,7],nQtd2UM,aEmp[nX,4],aEmp[nX,5],aEmp[nX,9],aEmp[nX,10],cOp,aEmp[nX,11],cPedido,aEmp[nX,2],cOrigem,cOpOrig,dEntrega,aTravas,lEstorno,lProj,lEmpSB2,lGravaSD4,lConsVenc,lEmpSB8SBF,lCriaSDC,lEncerrOp,cIdDCF)

      //AutoGrLog(msg2)
      //AutoGrLog("   ")

   Next

Return .t.

///*
//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
//±±³Função    ³MontaCols ?Autor ?Eduardo Motta         ?Data ?06/04/01 ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Descrição ?Funcao para montagem do aCols na GetDados                  ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Parametros?cSeekCB8 -> Chave de pesquisa no CB8                       ³±?
//±±?         ?oGet     -> objeto getdados a dar refresh (opcional)       ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Retorno   ?.T.                                                        ³±?
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
//±±³Uso       ?SIGAACD                                                    ³±?
//±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
//*/
Static Function MontaCols(cSeekCB8)
   Local nCnt,nUsado

   aCols := {}
   aRecno:={}

   nCnt := 0
   CB8->(DbSetOrder(1))
   CB8->( dbSeek( cSeekCB8 ) )
   While !CB8->( Eof() ) .And. cSeekCB8 == CB8->CB8_FILIAL + CB8->CB8_ORDSEP

      nCnt++
      nUsado := 0
      aadd(aCols,Array(Len(aHeader)+1))
      aadd(aRecno,CB8->(Recno()))
      dbSelectArea("SX3")
      dbSeek( "CB8" )

      While !Eof() .And. x3_arquivo == "CB8"
         If X3USO(x3_usado) .And. cNivel >= x3_nivel .And. AllTrim( x3_campo ) <> "CB8_ORDSEP"
            nUsado++
            If x3_context # "V"
               cField := X3_CAMPO
               dbSelectArea("CB8")
               aCols[ nCnt, nUsado ] := FieldGet( FieldPos( cField ) )
               dbSelectArea("SX3")
            ElseIf x3_context == "V"
               aCols[ nCnt, nUsado ] := CriaVar( AllTrim( x3_campo ) )
               // Processa Gatilhos
               EvalTrigger()
            Endif
         Endif

         aCols[ nCnt, nUsado + 1 ] := .f.

         dbSelectArea("SX3")
         dbSkip()

      EndDo

      dbSelectArea( "CB8" )
      dbSkip()

   EndDo

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ?GravaCB8        ºAutor  ?      Totvs          ?Data ? 20/05/09   º±?
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ?Gravacao dos registros no CB8                                       º±?
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaCB8()
   Local nX
   Local nJ

   CB8->(DBSetOrder(1))
   While CB8->(DbSeek(xFilial('CB8')+CB7->CB7_ORDSEP))
      CB8->(RecLock("CB8",.F.))
      CB8->(dbDelete())
      CB8->(MsUnLock())
   End
   For nX:=1 to Len(aCols)
      If GdDeleted(nX,aHeader,aCols)
         Loop
      EndIf
      ++nItensCB8
      CB8->(RecLock("CB8",.T.))
      CB8->CB8_FILIAL := xFilial("CB8")
      CB8->CB8_ORDSEP := CB7->CB7_ORDSEP
      For nJ := 1 to len(aHeader)
         If aHeader[nJ,10] == "V"
            Loop
         EndIf
         CB8->&(AllTrim(aHeader[nJ,2])) := aCols[nX,nJ]
      Next
      If !Empty(CB8->CB8_OCOSEP) .and. (CB8->CB8_SALDOS-CB8->CB8_QTECAN) > 0
         lDiverg := .t.
      Endif
      CB8->(MsUnlock())

      //Atualiza RecNO na CB9 após modificação.
      CB9->(dbSetOrder(12)) //CB9_FILIAL+CB9_ORDSEP+CB9_LOCAL+CB9_LCALIZ+CB9_PROD+CB9_LOTECT+CB9_NUMLOT+CB9_NUMSER
      If CB9->(MsSeek( CB8->(CB8_FILIAL + CB8_ORDSEP + CB8_LOCAL + CB8_LCALIZ + CB8_PROD + CB8_LOTECT + CB8_NUMLOT + CB8_NUMSER) ))

         While !CB9->(EoF()) .AND. CB8->(CB8_FILIAL + CB8_ORDSEP + CB8_LOCAL + CB8_LCALIZ + CB8_PROD + CB8_LOTECT + CB8_NUMLOT + CB8_NUMSER) == CB9->(CB9_FILIAL+CB9_ORDSEP+CB9_LOCAL+CB9_LCALIZ+CB9_PROD+CB9_LOTECT+CB9_NUMLOT+CB9_NUMSER)

            RecLock("CB9", .F.)
            CB9->CB9_MRECB8 := CB8->(RecNo())
            CB9->(MsUnLock())

            CB9->(dbSkip())
         Enddo

      Endif

   Next

Return

///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ?AtuCB7          ºAutor  ?      Totvs          ?Data ? 21/05/09   º±?
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDesc.     ?Atualiza as informacoes do Cabecalho da OS                          º±?
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuCB7()
   Local nPosSaldoS := Ascan(aHeader,{|x| UPPER(AllTrim(x[2]))=="CB8_SALDOS" })
   Local nPosDel    := Len(aHeader)+1
   Local lPreSep    := ("09*" $ CB7->CB7_TIPEXP)
   Local lOK        := .t.
   Local i

   For i:=1 to Len(aCols)
      If !aCols[i,nPosDel] .and. ! Empty(aCols[i,nPosSaldoS]) // Linha nao esta Deletada e o produto tem saldo a separar ...
         lOK:= .f.
         Exit
      Endif
   Next

   //alert("CHEGUEEEEEI")
   CB7->(RecLock( "CB7", .F. ))
   CB7->CB7_CODOPE := M->CB7_CODOPE
   CB7->CB7_DIVERG := If(lDiverg,"1"," ")
   CB7->CB7_NUMITE := nItensCB8

   If lOK // Nao tem nada pendente para separacao
      RecLock("CB7",.f.)
      If lPreSep
         CB7->CB7_STATPA := " "
         CB7->CB7_STATUS := "9" // Processo de Expedicao finalizado
      Else
         CB7->CB7_STATPA := "1"
         CB7->CB7_STATUS := "2"  // Processo de separacao finalizado
      EndIf
   Endif

   CB7->(MsUnLock())

Return
//*********************************************************
Static Function F3Srv   // seleciona servico
   local srvarea:=getarea()
   Private nOrdem    
   Private aBrowse:={}
   SetPrvt("oDlg1","oSay1","oBrw1","oBtn1","oBtn2","oCBox1")
   if !empty(_cPedido)
      // esta rotina só é executada se o operador não digitar o numro do pedido.
      return .t.
   endif   
   If Select("QCB7") <> 0
      DbSelectArea("QCB7")
	  DbCloseArea()
   EndIf
   b7qry:="SELECT CB7_PEDIDO, CB7_ORDSEP, A4_NOME, A1_NOME, C5_TRANSP, CB7_CLIENT"
   b7qry+=" FROM "+retsqlname("CB7")+" B7 "
   b7qry+=" LEFT JOIN "+retsqlname("SC5")+" C5 ON (C5_FILIAL='"+XFILIAL("SC5")+"' AND CB7_PEDIDO=C5_NUM AND C5.D_E_L_E_T_=' ')"
   b7qry+=" LEFT JOIN "+retsqlname("SA4")+" A4 ON (A4_FILIAL='"+XFILIAL("SA4")+"' AND C5_TRANSP=A4_COD AND A4.D_E_L_E_T_=' ')"
   b7qry+=" LEFT JOIN "+retsqlname("SA1")+" A1 ON (A1_FILIAL='"+XFILIAL("SA1")+"' AND C5_CLIENTE=A1_COD AND C5_LOJACLI=A1_LOJA AND A1.D_E_L_E_T_=' ')"
   b7qry+=" WHERE CB7_FILIAL='"+XFILIAL("CB7")+"' AND CB7_STATUS='0' AND B7.D_E_L_E_T_=' '"
   b7qry+="  ORDER BY A4_NOME, CB7_PEDIDO"
   b7qry:= ChangeQuery(b7qry)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,b7qry),"QCB7",.T.,.T.)
   dbgotop()
   aBrowse:={}
   do while !eof()
      aadd(aBrowse, {qcb7->CB7_PEDIDO, qcb7->CB7_ORDSEP, qcb7->A4_NOME, qcb7->A1_NOME, qcb7->C5_TRANSP, qcb7->CB7_CLIENT})
      dbskip()
   enddo
   DBSELECTAREA("QCB7")
   DBCLOSEAREA()
   IF LEN(ABROWSE)==0
      msgAlert("Não Existem Pedidos Aptos para Conferencia","AVISO")
      RETURN .T.
   ENDIF   
   //---------------------------
   oDlg1  := MSDialog():New( 092,232,600,1000,"Seleção de Serviço/Pedido",,,.F.,,,,,,.T.,,,.T. )
   //oSay1  := TSay():New( 004,096,{||"Ordem"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   //        TCBrowse():New( [ nRow ], [ nCol ], [ nWidth ], [ nHeight ], [ bLine ], [ aHeaders ]                                                     , [ aColSizes ]      , [ oWnd ], [ cField ], [ uValue1 ], [ uValue2 ], [ bChange ], [ bLDblClick ], [ bRClick ], [ oFont ], [ oCursor ], [ nClrFore ], [ nClrBack ], [ cMsg ], [ uParam20 ], [ cAlias ], [ lPixel ], [ bWhen ], [ uParam24 ], [ bValid ], [ lHScroll ], [ lVScroll ] )
   oCb7Brw:= TCBrowse():New(004      ,004      , 373       , 220        ,          , {"Pedido","Serviço","Transportadora","Cliente","CodTran", "CodCli"}, {20,20,50,50,20,20}, oDlg1   ,           ,            ,            ,            , {||}          ,            ,          ,            ,             ,             ,         ,.F.          ,           ,.T.        ,          , .F.         ,           ,             ,              )
   oCb7Brw:SetArray(aBrowse)
   oCb7Brw:bLine := {||{ aBrowse[oCb7Brw:nAt,01],;
  	 aBrowse[oCb7Brw:nAt,02],;
  	 aBrowse[oCb7Brw:nAt,03],;
  	 aBrowse[oCb7Brw:nAt,04],;
	 aBrowse[oCb7Brw:nAt,05],;
     aBrowse[oCb7Brw:nAt,06]} }
   oCb7Brw:bLDblClick := {|| RetCB7() }
   oBtn1  := TButton():New( 232,096,"OK",oDlg1,{||RetCB7()},037,012,,,,.T.,,"",,,,.F. )
   oBtn2  := TButton():New( 232,184,"CANCELA",oDlg1,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   //oCBox1 := TComboBox():New( 004,136,{|u| If(PCount()>0,nOrdem:=u,nOrdem)},{"Transportadora","Servico","Pedido"},072,010,oDlg1,,{||CrgSrv()},,CLR_BLACK,CLR_WHITE,.T.,,"",,,,,,,nOrdem )
   oDlg1:Activate(,,,.T.)
   restarea(srvarea)
Return .t.
//*********************************************************       
static function crgsrv  // da tela de seleção  // inativa em 05/05/19
   return
   if oCBox1==NIL
      b7Qry:=b7qry+"A4_NOME, CB7_ORDSEP"
   else     
      if oCbox1:nAt==1
         asort(aBrowse,,,{|a,b| a[3]<b[3]})
      elseif oCbox1:nAt==2
         asort(aBrowse,,,{|a,b| a[2]<b[2]})
      elseif oCbox1:nAt==3
         asort(aBrowse,,,{|a,b| a[1]<b[1]})
      endif   
   endif   
   if oCBox1<>NIL
      oCb7Brw:SetArray(aBrowse)
      oCb7Brw:oBrowse:Refresh()
   endif   
return                                                            
//*********************************************************            
static function RetCB7  // retorno da seleção  dblclik
   _cPedido:=aBrowse[oCb7Brw:nAt,01]
   oDlg1:End()
return .t.
//*********************************************************       
