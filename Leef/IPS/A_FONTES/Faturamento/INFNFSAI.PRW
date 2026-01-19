//{IX} ================================================================================
//{IX} 000026 = User Function CmpNFS(pNota, pSerie, pCliente, pLoja, pSaida)
//{IX} 000282 = static function grvDec
//{IX} 000356 = static function grvcd6
//{IX} 000457 = Static Function FLmpMsg()
//{IX} 000476 = Static Function FGrava()
//{IX} 000534 = Static Function ValMenNt ( nVal )
//{IX} 000617 = Static Function MHoBrw1()
//{IX} 000647 = Static Function MCoBrw1()
//{IX} 000657 = static function BrwFill(lDecen)
//{IX} 000762 = static function posient
//{IX} ================================================================================
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
// Leef Tecnologia - Paulo Machado - 11/09/18
// Interface para complementação de pedidos de venda, tabelas CD6 e CDL
// A lógica e regra de negocio PARA GRAVAÇÃO DA PRIMEIRA ABA FOI IMPORTADA DE IPS009.PRW (desativado).
// Alterada interface e rotinas relacionadas com a nova funcionalidade, que antes gravada o SC5
// (antes da nota) e passa a gravar o SF2. (após a nota)
// notas de saida serie 1, notas de netrada serie 2
// Para: IPS - Leandro Pereira.
// Leef Tecnologia - Paulo Machado - 12/12/18
// Implementado complementos para notas de entrada.
// Adequação da interface para diferentes tipos de nota.
// -----------------------------------------------------------
User Function CmpNFS(pNota, pSerie, pCliente, pLoja, pSaida)
   Local nOpc := GD_UPDATE
   Private aCoBrw1 := {}
   Private aHoBrw1 := {}
   Private noBrw1  := 0
   Private _Nome          := AllTrim( SubStr( cUsuario , 7 , 15 ) )
   Private _CodTra        := Space(06)
   Private _Transp        := Space(50)
   Private _Motoris       := Space(50)
   Private _Placa         := Space(10)
   Private _Placa1        := Space(10)
   Private _Placa2        := Space(10)
   Private _CRV           := Space(15)
   Private _RG            := Space(11)
   Private oMens01        := Nil
   Private _Mens01        := Space(TamSX3("C5_MENNOTA")[1])
   Private _Mens01A       := Space(125) //Space(TamSX3("C5_MENNOTA")[1])
   Private oMens02        := Nil
   Private _Mens02A       := Space(125) //Space(TamSX3("C5_MENNOTA")[1])
   Private oMens03        := Nil
   Private _Mens03A       := Space(125) //Space(TamSX3("C5_MENNOTA")[1])
   Private oMens04        := Nil
   Private _Mens04A       := Space(125) //Space(TamSX3("C5_MENNOTA")[1])
   Private _Aferica       := Space(10)
   Private _LeiAmbi       := 0
   Private _Leigrau       := 0
   Private _Densida       := 0
   Private _Fatorr        := 0
   Private _Laudo         := Space(10)
   Private _Tempera       := 0
   Private _PesoB         := 0
   Private _Pesol         := 0
   Private _LeiAmbi1      := 0
   Private _Leigrau1      := 0
   Private _Densida1      := 0
   Private _Fatorr1       := 0
   Private _PesoB1        := 0
   Private _Pesol1        := 0
   Private cHora          :=space(4)
   Private cUfPlaca       :=space(2)
   Private cUfCons        :=space(2)
   Private cNota
   Private cSerie
   Private cCliente
   Private cLoja
   Private decser:=Space(3)
   Private decini:=Space(9)
   Private decfim:=Space(9)
   Private cCodCli:=""
   Private cNomeCli:=""
   Private lSaida:=.t.
   Private filF1 :=xfilial("SF1")
   Private filF2 :=xfilial("SF2")
   Private filF3 :=xfilial("SF3")
   Private filD1 :=xfilial("SD1")
   Private filD2 :=xfilial("SD2")
   Private filC5 :=xfilial("SC5")
   Private filC6 :=xfilial("SC6")
   Private filCD6:=xfilial("CD6") // complemento de combustiveis
   Private filCDL:=xfilial("CDL") // complemento de exportação
   Private filA1 :=xfilial("SA1") // clientes
   Private filA2 :=xfilial("SA2") // fornecedores
   Private aCd6  := {}
   if pNota<>NIL
      cNota   :=pNota
      cSerie  :=pSerie
      cCliente:=pCliente
      cLoja   :=pLoja
      lSaida  :=pSaida
   else
      nOp:=Aviso("Complemento de Nota","Qual Nota Complementar ?",{"De Saida", "De Entrada"})
      if nop==0
         return .t.
      endif
      lSaida:=(nOp==1)
      if lSaida
         if !ConPad1(,,,"SF2")
            return .t.
         endif
         cNota   :=SF2->F2_DOC
         cSerie  :=SF2->F2_SERIE
         cCliente:=SF2->F2_CLIENTE
         cLoja   :=SF2->F2_LOJA
      else
         if !ConPad1(,,,"SF1")
            return .t.
         endif
         cNota   :=SF1->F1_DOC
         cSerie  :=SF1->F1_SERIE
         cCliente:=SF1->F1_FORNECE
         cLoja   :=SF1->F1_LOJA
      endif
   endif
   // posiciona ponteiros
   if lSaida
      cd6tpmov:="S"
      dbselectarea("SF2")
      dbsetorder(1)  // filial+doc+serie+cliente+loja
      dbseek(filF2+cnota+cserie+ccliente+cloja)
      dbselectarea("SA1")
      dbsetorder(1)  // filial+cod
      dbseek(fila1+sf2->f2_cliente)
      cCodCli :=cCliente+"/"+cLoja
      cNomeCli:=sa1->a1_nome
      dbselectarea("SD2")
      dbsetorder(3)  // filial+doc+serie+cliente+loja
      dbseek(filD2+cnota+cserie+ccliente+cloja)
      dbselectarea("SC5")
      dbsetorder(1)  // filial+num
      dbseek(filC5+sd2->d2_pedido)
      DbSelectArea("SA4")
      DbGotop()
      DbSetOrder(1)
      If DbSeek(Xfilial("SA4") + SC5->C5_Transp)
         _Transp := SA4->A4_NOME
      Endif
      _CodTra    := SC5->C5_Transp
      _Motoris   := Sc5->c5_motoris  // motorista
      _Placa     := Sc5->c5_placa    // Placa do caminhao
      _Placa1    := Sc5->c5_placa1   // Placa do caminhao
      _Placa2    := Sc5->c5_placa2   // Placa do caminhao
      _CRV       := Sc5->c5_CRV      // numero CRV
      _RG        := Sc5->c5_RG       // numero RG
      _Aferica   := Sc5->c5_Aferica
      _LeiAmbi   := Sc5->c5_LeiAmbi
      _Leigrau   := Sc5->c5_Leigrau
      _Densida   := sc5->c5_Densida
      _Fatorr    := Sc5->c5_Fatorr
      _Laudo     := Sc5->c5_LAUdo
      _Tempera   := Sc5->c5_tempera
      _PesoL     := Sc5->c5_PesoL
      _PesoB     := Sc5->c5_Pbruto
      // Mensagem da Nota
      If !Empty(Sc5->c5_MENNOTA)
         _Mens01A := substr(Sc5->c5_MENNOTA , 001, 125)
         _Mens02A := substr(Sc5->c5_MENNOTA , 126, 125)
      EndIF
      // Mensagem da Nota 2
      If !Empty(Sc5->c5_MENNOT2)
         _Mens03A := substr(Sc5->c5_MENNOT2 , 1, 125)
         _Mens04A := substr(Sc5->c5_MENNOT2 , 126, 125)
      EndIF
   else
      cd6tpmov:="E"
      decser:=cserie
      decini:=cnota
      PosiEnt()  // posiciona ponteiros para entrada
   endif
   cufemb     :=sm0->m0_estcob
   clocemb    :=sm0->m0_cidcob
   SetPrvt("oDlg1","oFld1","oSay1","oSay2","oSay3","oSay4","oSay5","oSay6","oSay7","oSay8","oSay9","oSay10")
   SetPrvt("oSay12","oSay13","oSay14","oSay15","oGet1","oGet2","oGet3","oGet4","oGet5","oGet6","oGet7","oGet8")
   SetPrvt("oGet10","oGet11","oGet12","oGet13","oGet14","oGet15","oGet16","oGet17","oGet18","oGet19","oGet20")
   SetPrvt("oBtn1","oBtn3","oBtn2","oBtn4","oBtn5")
   SetPrvt("oBrw1")
   //
   aAlter:= {"CD6_VOLUME","CD6_PBRUTO","CD6_PLIQUI","CD6_CODANP"}
   oDlg1      := MSDialog():New( 092,232,637,1145,"Complemento de Nota Fiscal de "+if(lSaida,"Saida","Entrada"),,,.F.,,,,,,.T.,,,.T. )
   oPanel1    := TPanel():New( 004,004,"",oDlg1,,.F.,.F.,,,424,030,.T.,.F. )
   oSay1      := TSay():New( 004,012,{||"Nota Fiscal"},oPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay2      := TSay():New( 004,150,{||"Cli/For"}    ,oPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oGet1      := TGet():New( 004,048,{|u|If(PCount()>0,cNota:=u,cNota)}      ,oPanel1,028,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNota",,)
   oGet2      := TGet():New( 004,080,{|u|If(PCount()>0,cSerie:=u,cSerie)}    ,oPanel1,016,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cSerie",,)
   oGet3      := TGet():New( 004,174,{|u|If(PCount()>0,cCodCli:=u,cCodCli)}  ,oPanel1,036,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cCodCli",,)
   oGet4      := TGet():New( 004,214,{|u|If(PCount()>0,cNomeCli:=u,cNomeCli)},oPanel1,172,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","cNomeCli",,)
   oFld1      := TFolder():New( 028,004,{"Pedido/NF","Combustivel","Decendial"},{} ,oDlg1,,,,.T.,.F.,440,230,)
   //
   oSay3      := TSay():New( 012,008,{||"Transportadora"}    ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   if lSaida
      oSay4   := TSay():New( 024,008,{||"Motorista"}         ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay5   := TSay():New( 036,008,{||"CRV"}               ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   endif
   oSay6      := TSay():New( 048,008,{||"Placas"}            ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   if lSaida
      oSay7   := TSay():New( 060,008,{||"Afericao"}          ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay8   := TSay():New( 072,008,{||"Temperatura"}       ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay9   := TSay():New( 084,008,{||"Fator"}             ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay10  := TSay():New( 096,008,{||"Laudo"}             ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay11  := TSay():New( 108,008,{||"Peso Bruto"}        ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay12  := TSay():New( 120,008,{||"Loc Emb"},oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay13  := TSay():New( 132,008,{||"Mensagem Para Nota"},oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,068,008)
      //
      oSay14  := TSay():New( 024,146,{||"RG"}                ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,016,008)
      oSay15  := TSay():New( 060,146,{||"Leit.Ambiente"}     ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay16  := TSay():New( 072,146,{||"Densidade"}         ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay17  := TSay():New( 084,146,{||"Leit. 20c"}         ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   endif
   oSay18     := TSay():New( 108,146,{||"Peso Liquido"}      ,oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   if lSaida
      oSay19  := TSay():New( 120,146,{||"UF Emb"},oFld1:aDialogs[1],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      //
   endif
   oGet5      := TGet():New( 012,056,{|u| If(PCount()>0,_CodTra:=u,_CodTra)}  ,oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"SA4","_CodTra",,)
   oGet6      := TGet():New( 012,124,{|u| If(PCount()>0,_Transp:=u,_Transp)}  ,oFld1:aDialogs[1],200,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.T.,.F.,"","_Transp",,)
   if lSaida
      oGet7   := TGet():New( 024,056,{|u| If(PCount()>0,_motoris:=u,_motoris)},oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_motoris",,)
      oGet8   := TGet():New( 024,192,{|u| If(PCount()>0,_rg:=u,_rg)}          ,oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_rg",,)
      oGet9   := TGet():New( 036,056,{|u| If(PCount()>0,_crv:=u,_crv)}        ,oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_crv",,)
   endif
   oGet10     := TGet():New( 048,056,{|u| If(PCount()>0,_placa:=u,_placa)}    ,oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_placa",,)
   if lSaida
      oGet11  := TGet():New( 048,124,{|u| If(PCount()>0,_placa1:=u,_placa1)}  ,oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_placa1",,)
      oGet12  := TGet():New( 048,192,{|u| If(PCount()>0,_placa2:=u,_placa2)}  ,oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_placa2",,)
      oGet13  := TGet():New( 060,056,{|u| If(PCount()>0,_aferica:=u,_aferica)},oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_aferica",,)
      oGet14  := TGet():New( 060,192,{|u| If(PCount()>0,_leiambi:=u,_leiambi)},oFld1:aDialogs[1],060,008,'@E 999,999,999.999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_leiambi",,)
      oGet15  := TGet():New( 072,056,{|u| If(PCount()>0,_tempera:=u,_tempera)},oFld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_tempera",,)
      oGet16  := TGet():New( 072,192,{|u| If(PCount()>0,_densida:=u,_densida)},oFld1:aDialogs[1],060,008,'@E 999.9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_densida",,)
      oGet17  := TGet():New( 084,056,{|u| If(PCount()>0,_fatorr:=u,_fatorr)}  ,oFld1:aDialogs[1],060,008,'@E 999.9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_fatorr",,)
      oGet18  := TGet():New( 084,192,{|u| If(PCount()>0,_leigrau:=u,_leigrau)},oFld1:aDialogs[1],060,008,'@E 999,999,999.999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_leigrau",,)
      oGet19  := TGet():New( 096,056,{|u| If(PCount()>0,_laudo:=u,_laudo)}    ,oFld1:aDialogs[1],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_laudo",,)
      oGet20  := TGet():New( 108,056,{|u| If(PCount()>0,_pesob:=u,_pesob)}    ,oFld1:aDialogs[1],060,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_pesob",,)
   endif
   oGet21     := TGet():New( 108,192,{|u| If(PCount()>0,_pesol:=u,_pesol)}    ,oFld1:aDialogs[1],060,008,'@E 999,999,999.99',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","_pesol",,)
   if lSaida
      oGet22  := TGet():New( 120,056,{|u| If(PCount()>0,clocemb:=u,clocemb)}  ,oFld1:aDialogs[1],060,008,'@!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","clocemb",,)
      oGet23  := TGet():New( 120,168,{|u| If(PCount()>0,cufemb:=u,cufemb)}    ,oFld1:aDialogs[1],016,008,'!!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cufemb",,)
      oMens01 := TGet():New( 144,008,{|u| If(PCount()>0,_mens01a:=u,_mens01a)},oFld1:aDialogs[1],424,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"MM4","_mens01a",,)
      oMens02 := TGet():New( 156,008,{|u| If(PCount()>0,_mens02a:=u,_mens02a)},oFld1:aDialogs[1],424,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"MM4","_mens02a",,)
      oMens03 := TGet():New( 168,008,{|u| If(PCount()>0,_mens03a:=u,_mens03a)},oFld1:aDialogs[1],424,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"MM4","_mens03a",,)
      oMens04 := TGet():New( 180,008,{|u| If(PCount()>0,_mens04a:=u,_mens04a)},oFld1:aDialogs[1],424,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"MM4","_mens04a",,)
      //
   endif
   oSay20     := TSay():New( 016,016,{||"Hora"}      ,oFld1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay21     := TSay():New( 016,084,{||"UF Placa"}  ,oFld1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oSay22     := TSay():New( 016,156,{||"UF Consumo"},oFld1:aDialogs[2],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   //
   oGetch     := TGet():New( 016,036,{|u| If(PCount()>0,chora:=u,chora)}      ,oFld1:aDialogs[2],036,008,'9999',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","chora",,)
   oGetup     := TGet():New( 016,116,{|u| If(PCount()>0,cufplaca:=u,cufplaca)},oFld1:aDialogs[2],024,008,'!!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cufplaca",,)
   oGetuc     := TGet():New( 016,192,{|u| If(PCount()>0,cufcons:=u,cufcons)}  ,oFld1:aDialogs[2],024,008,'!!',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","cufcons",,)
   //
   if !lSaida
      oSay23     := TSay():New( 024,072,{||"COMPLEMENTO DE NOTAS DECENDIAIS"},oFld1:aDialogs[3],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,112,008)
      oSay24     := TSay():New( 048,068,{||"Sére das Notas :"},oFld1:aDialogs[3],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
      oSay25     := TSay():New( 060,068,{||"Do Número :"},oFld1:aDialogs[3],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oSay26     := TSay():New( 072,068,{||"Até o Número :"},oFld1:aDialogs[3],,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
      oGet24     := TGet():New( 048,128,{|u| If(PCount()>0,decser:=u,decser)}  ,oFld1:aDialogs[3],028,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","decser",,)
      oGet25     := TGet():New( 060,128,{|u| If(PCount()>0,decini:=u,decini)}  ,oFld1:aDialogs[3],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","decini",,)
      oGet26     := TGet():New( 072,128,{|u| If(PCount()>0,decfim:=u,decfim)}  ,oFld1:aDialogs[3],060,008,'',,CLR_BLACK,CLR_WHITE,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","decfim",,)
   endif
   //
   MHoBrw1()
   MCoBrw1()
   oBrw1      := MsNewGetDados():New(032,002,180,440,nOpc,'AllwaysTrue()','AllwaysTrue()','',aAlter,0,99,'AllwaysTrue()','','AllwaysTrue()',oFld1:aDialogs[2],aHoBrw1,aCoBrw1 )
   if lSaida
      oBtn1   := TButton():New( 192,060,"Limpar"    ,oFld1:aDialogs[1],{||FLmpMsg()}  ,037,012,,,,.T.,,"",,,,.F. )
   endif
   oBtn2      := TButton():New( 192,200,"Gravar PED"         ,oFld1:aDialogs[1],{||FGrava()}   ,037,012,,,,.T.,,"",,,,.F. )
   oBtn3      := TButton():New( 192,200,"Gravar CD6"         ,oFld1:aDialogs[2],{||GrvCd6()}   ,037,012,,,,.T.,,"",,,,.F. )
   oBtn4      := TButton():New( 260,140,"Sair"               ,oDlg1            ,{||oDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
   if !lSaida
      oBtn5   := TButton():New( 096,088,"Grava CD6 Decendial",oFld1:aDialogs[3],{||GrvDec()}   ,072,012,,,,.T.,,"",,,,.F. )
   endif
   BrwFill(.f.)
   oDlg1:Activate(,,,.T.)
Return
// *****************************************************
static function grvDec
   local ni:=val(decini)
   local nf:=val(decfim)
   local nn
   local cn   := ""
   local nfok
   if .not. MsgNoYes( "Confirma Geração do CD6 ?", "Ação em Lote" )
      return.t.
   endif
   dbselectarea("SF3")
   dbsetorder(5) // filial+serie+nfiscal+cliefor
   for nn:=ni to nf
      cn:=padl(nn,6,"0")
      dbselectarea("SF3")
      dbseek(filf3+decser+cn)
      nfok:=.f.
      do while filf3==sf3->f3_filial .and. decser==sf3->f3_serie .and. cn==alltrim(sf3->f3_nfiscal) .and. !eof()
         if sf3->f3_formul=="S"
            cNota    :=sf3->f3_nfiscal
            cSerie   :=sf3->f3_serie
            cCliente :=sf3->f3_cliefor
            cLoja    :=sf3->f3_loja
            posient()
            nPosItem  :=1
            nPosCod   :=2
            nPosVolume:=3
            nPosPbruto:=4
            nPosPliqui:=5
            nPosCodAnp:=6
            nPosDesAnp:=7
            a_Cd6:=BrwFill(.T.)
            dbselectarea("CD6")
            dbsetorder(1)  // filial+tpmov+serie+doc+clifor+loja+item+cod
            for ni:=1 to len(a_cd6)
               dbseek(filCd6+cd6tpmov+cSerie+cNota+cCliente+cLoja+a_cd6[ni][nPosItem]+a_cd6[ni][nPosCod])
               if found()
                  alert("A NF "+cn+" Já Tem Complemento no CD6 !")
               else
                  reclock("CD6",.t.)
                  CD6->CD6_FILIAL:=filCD6
                  CD6->CD6_TPMOV :=cd6tpmov
                  CD6->CD6_DOC   :=cNota
                  CD6->CD6_SERIE :=cSerie
                  CD6->CD6_CLIFOR:=cCliente
                  CD6->CD6_LOJA  :=cLoja
                  CD6->CD6_ITEM  :=a_cd6[ni][nPosItem]
                  CD6->CD6_COD   :=a_cd6[ni][nPosCod]
                  CD6->CD6_TRANSP:=_CodTra
                  CD6->CD6_HORA  :=cHora
                  CD6->CD6_VOLUME:=a_cd6[ni][nPosVolume]
                  CD6->CD6_PBRUTO:=a_cd6[ni][nPosPbruto]
                  CD6->CD6_PLIQUI:=a_cd6[ni][nPosPliqui]
                  CD6->CD6_CODANP:=a_cd6[ni][nPosCodAnp]
                  CD6->CD6_DESANP:=a_cd6[ni][nPosDesAnp]
                  CD6->CD6_PLACA :=_Placa
                  CD6->CD6_UFPLAC:=IF(EMPTY(cUfPlaca),"RS", cUfPlaca)
                  CD6->CD6_UFCONS:=IF(EMPTY(cUfCons) ,"RS", cUfCons)
                  CD6->CD6_SDOC  :=cSerie
                  msunlock()
               endif
            next
            nfok:=.t.
            exit
         endif
         dbskip()
      enddo
      if !nfok
         alert("A NF "+cn+" Não foi localizada para Complemento !")
      endif
   next
   alert("Complementos Executados !")
   oDlg1:End()
return .t.
// *****************************************************
static function grvcd6
   LOCAL cd6ok:=.f.
   if lSaida
      IF  !empty(SF2->F2_chvnfe)
         Alert("Nota Transmitida não pode ser alterada !!")
         Return .t.
      endif
   ELSE
      IF  !empty(SF1->F1_chvnfe)
         Alert("Nota Transmitida não pode ser alterada !!")
         Return .t.
      endif
   ENDIF
   // grava CD6 e CDL (quando EX) - Leef - 12/09/18
   nPosCod   :=Ascan(aHoBrw1,{|x|Alltrim(x[2])=="CD6_COD"       })
   nPosItem  :=Ascan(aHoBrw1,{|x|Alltrim(x[2])=="CD6_ITEM"      })
   nPosVolume:=Ascan(aHoBrw1,{|x|Alltrim(x[2])=="CD6_VOLUME"    })
   nPosPbruto:=Ascan(aHoBrw1,{|x|Alltrim(x[2])=="CD6_PBRUTO"    })
   nPosPliqui:=Ascan(aHoBrw1,{|x|Alltrim(x[2])=="CD6_PLIQUI"    })
   nPosCodAnp:=Ascan(aHoBrw1,{|x|Alltrim(x[2])=="CD6_CODANP"    })
   nPosDesAnp:=Ascan(aHoBrw1,{|x|Alltrim(x[2])=="CD6_DESANP"    })
   dbselectarea("CD6")
   dbsetorder(1)  // filial+tpmov+serie+doc+clifor+loja+item+cod
   for ni:=1 to len(oBrw1:acols)
      dbseek(filCd6+cd6tpmov+cSerie+cNota+cCliente+cLoja+oBrw1:acols[ni][nPosItem]+oBrw1:acols[ni][nPosCod])
      if found()
         reclock("CD6",.f.)
         CD6->CD6_TRANSP:=_CodTra
         CD6->CD6_HORA  :=cHora
         CD6->CD6_VOLUME:=oBrw1:acols[ni][nPosVolume]
         CD6->CD6_PBRUTO:=oBrw1:acols[ni][nPosPbruto]
         CD6->CD6_PLIQUI:=oBrw1:acols[ni][nPosPliqui]
         CD6->CD6_CODANP:=oBrw1:acols[ni][nPosCodAnp]
         CD6->CD6_DESANP:=oBrw1:acols[ni][nPosDesAnp]
         CD6->CD6_PLACA :=_Placa
         CD6->CD6_UFPLAC:=cUfPlaca
         CD6->CD6_UFCONS:=cUfCons
      else
         reclock("CD6",.t.)
         CD6->CD6_FILIAL:=filCD6
         CD6->CD6_TPMOV :=cd6tpmov
         CD6->CD6_DOC   :=cNota
         CD6->CD6_SERIE :=cSerie
         CD6->CD6_CLIFOR:=cCliente
         CD6->CD6_LOJA  :=cLoja
         CD6->CD6_ITEM  :=oBrw1:acols[ni][nPosItem]
         CD6->CD6_COD   :=oBrw1:acols[ni][nPosCod]
         CD6->CD6_TRANSP:=_CodTra
         CD6->CD6_HORA  :=cHora
         CD6->CD6_VOLUME:=oBrw1:acols[ni][nPosVolume]
         CD6->CD6_PBRUTO:=oBrw1:acols[ni][nPosPbruto]
         CD6->CD6_PLIQUI:=oBrw1:acols[ni][nPosPliqui]
         CD6->CD6_CODANP:=oBrw1:acols[ni][nPosCodAnp]
         CD6->CD6_DESANP:=oBrw1:acols[ni][nPosDesAnp]
         CD6->CD6_PLACA :=_Placa
         CD6->CD6_UFPLAC:=cUfPlaca
         CD6->CD6_UFCONS:=cUfCons
         CD6->CD6_SDOC  :=cSerie
      endif
      msunlock()
      cd6ok:=.t.
   next
   if cd6ok
      alert("Nota "+cnota+" Atualizada em CD6 !")
   endif
   if lSaida
      if sf2->f2_est=="EX" .and. lSaida
         dbselectarea("CDL")
         dbsetorder(2)  // filial+doc+serie+cliente+loja+itemnf
         for ni:=1 to len(oBrw1:acols)
            dbseek(filCDL+cNota+cSerie+cCliente+cLoja+oBrw1:acols[ni][nPosItem])
            if found()
               reclock("CDL",.f.)
               CDL->CDL_UFEMB :=cUfEmb
               CDL->CDL_LOCEMB:=cLocEmb
            else
               reclock("CDL",.t.)
               CDL->CDL_FILIAL:=filCDL
               CDL->CDL_DOC   :=cNota
               CDL->CDL_SERIE :=cSerie
               CDL->CDL_ESPEC :="SPED"
               CDL->CDL_CLIENT:=cCliente
               CDL->CDL_LOJA  :=cLoja
               CDL->CDL_DTDE  :=sf2->f2_emissao
               CDL->CDL_DTREG :=sf2->f2_emissao
               CDL->CDL_DTCHC :=sf2->f2_emissao
               CDL->CDL_DTAVB :=sf2->f2_emissao
               CDL->CDL_EMIEXP:=sf2->f2_emissao
               CDL->CDL_ITEMNF:=oBrw1:acols[ni][nPosItem]
               CDL->CDL_PRODNF:=oBrw1:acols[ni][nPosCod]
               CDL->CDL_SDOC  :=cSerie
               CDL->CDL_UFEMB :=cUfEmb
               CDL->CDL_LOCEMB:=cLocEmb
            endif
            msunlock()
         next
         alert("Tabela CDL Atualizada !")
      endif
   endif
return
// *****************************************************
Static Function FLmpMsg()
   if lSaida
      if !empty(SF2->F2_chvnfe)
         Alert("Nota Transmitida não pode ser alterada !!")
         Return .t.
      endif
      _Mens01A := space(125)
      _Mens02A := _Mens01A
      _Mens03A := _Mens01A
      _Mens04A := _Mens01A
      ObjectMethod(oMens01, "Refresh()")
      ObjectMethod(oMens02, "Refresh()")
      ObjectMethod(oMens03, "Refresh()")
      ObjectMethod(oMens04, "Refresh()")
   else
      alert("Mensagens não sao gravadas em notas de entrada.")
   endif
Return
// *****************************************************
Static Function FGrava()
   if lSaida
      if !empty(SF2->F2_chvnfe)
         Alert("Nota Transmitida não pode ser alterada !!")
         Return .t.
      endif
      // certifica-se que o ponteiro esta corretamente posicionado
      dbselectarea("SF2")
      dbsetorder(1)  // filial+doc+serie+cliente+loja
      dbseek(filF2+cnota+cserie+ccliente+cloja)
      dbselectarea("SD2")
      dbsetorder(3)  // filial+doc+serie+cliente+loja
      dbseek(filD2+cnota+cserie+ccliente+cloja)
      dbselectarea("SC5")
      dbsetorder(1)  // filial+num
      dbseek(filC5+sd2->d2_pedido)
      dbselectarea("SF2")
      reclock("SF2",.f.)
      sf2->f2_transp :=_CodTra
      SF2->F2_MENNOTA:= AllTrim(_Mens01A) +" "+ AllTrim(_Mens02A)
      msunlock()
      DbSelectArea("SC5")
      Reclock("SC5",.F.)
      Sc5->c5_Motoris   :=_Motoris
      Sc5->c5_Placa     :=_Placa
      Sc5->c5_Placa1    :=_Placa1
      Sc5->c5_Placa2    :=_Placa2
      Sc5->c5_crv       :=_Crv
      Sc5->c5_RG        :=_RG
      Sc5->c5_MENNOTA   := AllTrim(_Mens01A) +" "+ AllTrim(_Mens02A)
      Sc5->c5_MENNOT2   := AllTrim(_Mens03A) +" "+ AllTrim(_Mens04A)
      Sc5->c5_Aferica   :=_Aferica
      Sc5->c5_LeiAmbi   :=_LeiAmbi
      Sc5->c5_Leigrau   :=_Leigrau
      sc5->c5_Densida   :=_Densida
      Sc5->c5_Fatorr    :=_Fatorr
      Sc5->c5_LAUdo     :=_LAUdo
      Sc5->c5_tempera   :=_tempera
      Sc5->c5_PesoL     :=_PesoL
      sc5->c5_Pbruto    :=_Pesob
      SC5->C5_Transp    :=_CodTra
      MsUnlock()
   else
      if !empty(SF1->F1_chvnfe)
         Alert("Nota Transmitida não pode ser alterada !!")
         Return .t.
      endif
      // certifica-se que o ponteiro esta corretamente posicionado
      dbselectarea("SF1")
      dbsetorder(1)  // filial+doc+serie+cliente+loja
      dbseek(filF1+cnota+cserie+ccliente+cloja)
      sf1->f1_transp:=_CodTra
      sf1->f1_placa :=_Placa    // Placa do caminhao
      sf1->f1_pesol :=_PesoL
   endif
   alert("Dados gravados !")
Return
// *****************************************************
Static Function ValMenNt ( nVal )
   Local aArea    := GetArea()
   Local lReturn  := .f.
   If nVal == 1
      If !Empty(_Mens01A)
         _Mens01X := _Mens01A
         If !Empty(substr(_Mens01X, 001, 125))
            _Mens01A := substr(_Mens01X, 001, 125)
         EndIf
         If !Empty(substr(_Mens01X, 126, 125))
            _Mens02A := substr(_Mens01X, 126, 125)
         EndIf
         If !Empty(substr(_Mens01X, 251, 125))
            _Mens03A := substr(_Mens01X, 251, 125)
         EndIf
         If !Empty(substr(_Mens01X, 376, 125))
            _Mens04A := substr(_Mens01X, 376, 125)
         EndIf
         _Mens01A := PADR(_Mens01A,500)
         _Mens02A := PADR(_Mens02A,500)
         _Mens03A := PADR(_Mens03A,500)
         _Mens04A := PADR(_Mens04A,500)
         ObjectMethod(oMens01, "Refresh()")
         ObjectMethod(oMens02, "Refresh()")
         ObjectMethod(oMens03, "Refresh()")
         ObjectMethod(oMens04, "Refresh()")
         _Mens01X := ""
         lReturn  := .T.
      EndIf
   EndIf
   If nVal == 2
      If !Empty(_Mens02A)
         _Mens01X := _Mens02A
         If !Empty(substr(_Mens01X, 001, 125))
            _Mens02A := substr(_Mens01X, 001, 125)
         EndIf
         If !Empty(substr(_Mens01X, 126, 125))
            _Mens03A := substr(_Mens01X, 126, 125)
         EndIf
         If !Empty(substr(_Mens01X, 251, 125))
            _Mens04A := substr(_Mens01X, 251, 125)
         EndIf
         _Mens02A := PADR(_Mens02A,500)
         _Mens03A := PADR(_Mens03A,500)
         _Mens04A := PADR(_Mens04A,500)
         ObjectMethod(oMens02, "Refresh()")
         ObjectMethod(oMens03, "Refresh()")
         ObjectMethod(oMens04, "Refresh()")
         _Mens01X := ""
         lReturn  := .T.
      EndIf
   EndIf
   If nVal == 3
      If !Empty(_Mens03A)
         _Mens01X := _Mens03A
         If !Empty(substr(_Mens01X, 001, 125))
            _Mens03A := substr(_Mens01X, 001, 125)
         EndIf
         If !Empty(substr(_Mens01X, 126, 125))
            _Mens04A := substr(_Mens01X, 126, 125)
         EndIf
         _Mens03A := PADR(_Mens03A,500)
         _Mens04A := PADR(_Mens04A,500)
         ObjectMethod(oMens03, "Refresh()")
         ObjectMethod(oMens04, "Refresh()")
         _Mens01X := ""
         lReturn  := .T.
      EndIf
   EndIf
   If nVal == 4
      If !Empty(_Mens04A)
         _Mens01X := _Mens04A
         If !Empty(substr(_Mens01X, 001, 125))
            _Mens04A := substr(_Mens01X, 001, 125)
         EndIf
         _Mens04A := PADR(_Mens04A,500)
         ObjectMethod(oMens04, "Refresh()")
         _Mens01X := ""
         lReturn  := .T.
      EndIf
   EndIf
Return ( lReturn )
// *****************************************************
Static Function MHoBrw1()
   //Monta aHeader da MsNewGetDados - Leef 11/09/18
   Local aCpoGDa:= {"CD6_ITEM","CD6_COD","CD6_VOLUME","CD6_PBRUTO","CD6_PLIQUI","CD6_CODANP","CD6_DESANP"}
   Local nX
   noBrwD2 :=Len(aCpoGDa)
   DbSelectArea("SX3")
   DbSetOrder(2) // Campo
   // cria aHead
   For nX := 1 to noBrwD2
      DbSeek(aCpoGDa[nX])
      if found()
         //inclui caracteristicas baseado no SX3
         Aadd(aHoBrw1              /*00   exemplos  */ ,;
         { AllTrim(X3Titulo())   /*01   "titulo"  */,;
         SX3->X3_CAMPO    /*02   "campo"   */,;
         SX3->X3_PICTURE   /*03   "@!"      */,;
         SX3->X3_TAMANHO   /*04   10        */,;
         SX3->X3_DECIMAL   /*05   0         */,;
         ""                      /*06   valid     */,;
         ""        /*07   ""        */,;
         SX3->X3_TIPO    /*08   "C"       */,;
         SX3->X3_F3      /*09   ""        */,;
         ""        /*10   ""      ?  */})
      else
         //inclui caracteristicas manualmente
         Aadd(aHoBrw1, {"","","",0,0,"","","","","","","","",""})
      endif
   next
Return
// *****************************************************
Static Function MCoBrw1()
   //Monta aCols da MsNewGetDados - Leef 11/09/18
   Local aAux := {}
   Aadd(aCoBrw1,Array(noBrw1+1))
   For nI := 1 To noBrw1
      aCoBrw1[1][nI] := CriaVar(aHoBrw1[nI][2])
   Next
   aCoBrw1[1][noBrw1+1] := .F.
Return
// *****************************************************
static function BrwFill(lDecen)
   // Obtem dados do CD6 (se houver). - Leef 11/09/18
   // caso não existam, utiliza os dados de SD2.
   // -----------------------------------------------
   LOCAL cQuery
   Local vVol
   Local vBru
   Local vLiq
   cQuery:="SELECT CD6_HORA AS CD6HORA, CD6_ITEM AS CD6ITEM, CD6_COD AS CD6COD, CD6_VOLUME AS CD6VOLUME, CD6_PBRUTO AS CD6PBRUTO, CD6_PLIQUI AS CD6PLIQUI"
   cQuery+=" ,CD6_CODANP AS CD6CODANP, CD6_DESANP AS CD6DESANP, CD6_UFPLAC AS CD6UFPLAC, CD6_UFCONS AS CD6UFCONS"
   cQuery+=" ,B1_PESO AS B1PESO, B1_PESBRU AS B1PESBRU,B1_CODSIMP AS B1CODSIMP"
   if lSaida
      cQuery+=" ,D2_QUANT AS D2QUANT"
   else
      cQuery+=" ,D1_QUANT AS D2QUANT"
   endif
   cQuery+=" ,ZA_DESCRI AS ZADESCRI"
   cQuery+=" FROM "+RetSqlName("CD6")+" CD6"
   cQuery+=" INNER JOIN "+RetSqlName("SB1")+" B1 ON (B1_FILIAL='"+xFilial("SB1")+"' AND CD6_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
   if lSaida
      cQuery+=" INNER JOIN "+RetSqlName("SD2")+" D2 ON (D2_FILIAL='"+xFilial("SD2")+"' AND CD6_DOC=D2_DOC AND CD6_ITEM=D2_ITEM AND CD6_COD=D2_COD AND CD6_CLIFOR=D2_CLIENTE AND D2.D_E_L_E_T_=' ')"
   else
      cQuery+=" INNER JOIN "+RetSqlName("SD1")+" D1 ON (D1_FILIAL='"+xFilial("SD1")+"' AND CD6_DOC=D1_DOC AND CD6_ITEM=D1_ITEM AND CD6_COD=D1_COD AND CD6_CLIFOR=D1_FORNECE AND D1.D_E_L_E_T_=' ')"
   endif
   cQuery+=" LEFT JOIN "+RetSqlName("SZA")+" ZA ON (B1_CODSIMP=ZA_CODIGO AND ZA.D_E_L_E_T_=' ')"
   cQuery+=" WHERE CD6_FILIAL='"+xFilial("CD6")+"'"
   cQuery+=" AND CD6_DOC='"     +cNota+"'"
   cQuery+=" AND CD6_SERIE='"   +cSerie+"'"
   cQuery+=" AND CD6_CLIFOR='"  +cCliente+"'"
   cQuery+=" AND CD6_LOJA='"    +cLoja+"'"
   cQuery+=" AND CD6.D_E_L_E_T_=' '"
   cQuery+=" ORDER BY CD6_ITEM"
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCD6",.T.,.T.)
   dbgotop()
   IF EOF()
      // NÃO TEM CD6 CRIADO AINDA, IMPORTA DADOS DA NOTA (SD1/SD2)
      dbselectarea("TCD6")
      dbclosearea("TCD6")
      if lSaida
         cQuery:="SELECT '' AS CD6HORA, D2_ITEM AS CD6ITEM, D2_COD AS CD6COD, 0 AS CD6VOLUME, 0 AS CD6PBRUTO, 0 AS CD6PLIQUI, D2_QUANT AS D2QUANT"
         cQuery+=" ,'' AS CD6CODANP, '' AS CD6DESANP, '' AS CD6UFPLAC, '' AS CD6UFCONS"
         cQuery+=" ,B1_PESO AS B1PESO, B1_PESBRU AS B1PESBRU,B1_CODSIMP AS B1CODSIMP"
         cQuery+=" ,ZA_DESCRI AS ZADESCRI"
         cQuery+=" FROM "+RetSqlName("SD2")+" D2"
         cQuery+=" INNER JOIN "+RetSqlName("SB1")+" B1 ON (B1_FILIAL='"+xFilial("SB1")+"' AND D2_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
         cQuery+=" LEFT JOIN "+RetSqlName("SZA")+" ZA ON (B1_CODSIMP=ZA_CODIGO AND ZA.D_E_L_E_T_=' ')"
         cQuery+=" WHERE D2_FILIAL='"+xFilial("CD6")+"'"
         cQuery+=" AND D2_DOC='"     +cNota+"'"
         cQuery+=" AND D2_SERIE='"   +cSerie+"'"
         cQuery+=" AND D2_CLIENTE='" +cCliente+"'"
         cQuery+=" AND D2_LOJA='"    +cLoja+"'"
         cQuery+=" AND D2.D_E_L_E_T_=' '"
         cQuery+=" ORDER BY D2_ITEM"
      else
         cQuery:="SELECT '' AS CD6HORA, D1_ITEM AS CD6ITEM, D1_COD AS CD6COD, 0 AS CD6VOLUME, 0 AS CD6PBRUTO, 0 AS CD6PLIQUI, D1_QUANT AS D2QUANT"
         cQuery+=" ,'' AS CD6CODANP, '' AS CD6DESANP, '' AS CD6UFPLAC, '' AS CD6UFCONS"
         cQuery+=" ,B1_PESO AS B1PESO, B1_PESBRU AS B1PESBRU,B1_CODSIMP AS B1CODSIMP"
         cQuery+=" ,ZA_DESCRI AS ZADESCRI"
         cQuery+=" FROM "+RetSqlName("SD1")+" D1"
         cQuery+=" INNER JOIN "+RetSqlName("SB1")+" B1 ON (B1_FILIAL='"+xFilial("SB1")+"' AND D1_COD=B1_COD AND B1.D_E_L_E_T_=' ')"
         cQuery+=" LEFT JOIN "+RetSqlName("SZA")+" ZA ON (B1_CODSIMP=ZA_CODIGO AND ZA.D_E_L_E_T_=' ')"
         cQuery+=" WHERE D1_FILIAL='"+xFilial("CD6")+"'"
         cQuery+=" AND D1_DOC='"     +cNota+"'"
         cQuery+=" AND D1_SERIE='"   +cSerie+"'"
         cQuery+=" AND D1_FORNECE='" +cCliente+"'"
         cQuery+=" AND D1_LOJA='"    +cLoja+"'"
         cQuery+=" AND D1.D_E_L_E_T_=' '"
         cQuery+=" ORDER BY D1_ITEM"
      endif
      cQuery:= ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TCD6",.T.,.T.)
      dbgotop()
   ENDIF
   //memowrite("c:\temp\cd6.txt", cquery)
   cHora   :=if(EMPTY(TCD6->CD6HORA)  , LEFT(TIME(),2)+SUBSTR(TIME(),4,2),TCD6->CD6HORA)
   cUfPlaca:=if(EMPTY(TCD6->CD6UFPLAC), "  "                             ,TCD6->CD6UFPLAC)
   cUfCons :=if(EMPTY(TCD6->CD6UFCONS), "  "                             ,TCD6->CD6UFCONS)
   aCd6    := {}
   While !Eof()
      // tamanho do array e sempre numero de campos + 1.5
      // O ultimo campo sempre .f. que indica que a linha nao esta deletada.
      vvol:=if(TCD6->CD6VOLUME==0    , TCD6->D2QUANT               , TCD6->CD6VOLUME)
      vbru:=if(TCD6->CD6PBRUTO==0    , TCD6->D2QUANT*TCD6->B1PESBRU, TCD6->CD6PBRUTO)
      vliq:=if(TCD6->CD6PLIQUI==0    , TCD6->D2QUANT*TCD6->B1PESO  , TCD6->CD6PLIQUI)
      vcan:=if(empty(TCD6->CD6CODANP), TCD6->B1CODSIMP             , TCD6->CD6CODANP)
      vdan:=if(empty(TCD6->CD6DESANP), TCD6->ZADESCRI              , TCD6->CD6DESANP)
      aadd(aCd6,{TCD6->CD6ITEM, TCD6->CD6COD, vvol, vbru, vliq, vcan, vdan,.f.})
      dbSkip()
   Enddo
   dbselectarea("TCD6")
   dbclosearea("TCD6")
   if lDecen
      return aCd6
   else
      //Setar array do aCols do Objeto.
      oBrw1:SetArray(aCd6,.T.)
      //Atualizo as informacoes no grid
      oBrw1:oBrowse:Refresh()
      ObjectMethod(oGetch, "Refresh()")  // cHora
      ObjectMethod(oGetup, "Refresh()")  // cUfPlaca
      ObjectMethod(oGetuc, "Refresh()")  // cUfCons
   endif
return .t.
// *****************************************************
static function posient
   dbselectarea("SF1")
   dbsetorder(1)  // filial+doc+serie+fornece+loja
   dbseek(filF1+cnota+cserie+ccliente+cloja)
   dbselectarea("SA2")
   dbsetorder(1)  // filial+cod
   dbseek(fila2+sf1->f1_fornece)
   cCodCli :=cCliente+"/"+cLoja
   cNomeCli:=sa2->a2_nome
   dbselectarea("SD1")
   dbsetorder(3)  // filial+doc+serie+cliente+loja
   dbseek(filD1+cnota+cserie+ccliente+cloja)
   DbSelectArea("SA4")
   DbGotop()
   DbSetOrder(1)
   If DbSeek(Xfilial("SA4") + SC7->C7_Transp)
      _Transp := SA4->A4_NOME
   Endif
   _CodTra    := sf1->f1_transp
   _Placa     := sf1->f1_placa    // Placa do caminhao
   _PesoL     := sf1->f1_pesol
return .t.
// *****************************************************
