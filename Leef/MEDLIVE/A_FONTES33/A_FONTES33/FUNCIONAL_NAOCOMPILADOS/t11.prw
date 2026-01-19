//{IX} ================================================================================
//{IX} 000030 = User Function t11(pCota, pItem, pCodIte, pCli, pLoj, PPPK, PUFCLI, pQuant)  // Tela 11 - Inclusao/alteracao de Itens  (B)                   // FONTE C:\MACHADO
//{IX} 000328 = static function crgt11A(pCota, pItem, pCodIte)   // carrega dados do produto para alteração
//{IX} 000358 = static function crgt11I(pCod)   // carrega dados do produto para inclusao
//{IX} 000396 = static function crgprd(pCli, pLoj, pPrd)  // obtem estoque e historico do produto
//{IX} 000505 = static function buscat11   // busca produto
//{IX} 000647 = user function valst(pIniciar, pccli, pcloj, pProd)  // calcula substituição tributária pro item
//{IX} 000698 = User function qrysaida(pcod)   // verifica itens no endereço SAIDA
//{IX} 000714 = static function rebusc(azdados)  // trata o podezero
//{IX} 000724 = user function rebusc2(azdados)
//{IX} 000759 = static function clctot(pX)  // calcula o total do item e valida valores
//{IX} 000811 = static function grvSUB  // inclui os itens na cotação (tab. temp)
//{IX} 000991 = user Function PrcEsp(pRLog)  // Autorização para Preço Especial (C)
//{IX} 001022 = user function tblanv
//{IX} 001030 = STATIC Function TBLANVN  //rotina de importação da tabela SZA para Z07
//{IX} 001126 = Static Function MMNew(pCCli,pCLoj)   // retorna preços por faixa.
//{IX} 001239 = static function mmpdv // valores pra serem usados na planilha PDV (FB107FAT)
//{IX} 001254 = static function mmmrg  // valores utilizados no caluclo da margem (FB904TMK)
//{IX} 001269 = user function calcvals(pnovo, pT11, pprod, pccli, pcloj, PPPK, PUFCLI)   // calcula total, margem e disponivel
//{IX} 001466 = user function ppktocli(puf)  // converte prospect em cliente padrao pelo UF
//{IX} 001481 = USER FUNCTION Z8PRCU  // gatilho Z8_PROD 004
//{IX} ================================================================================
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#include "TOTVS.ch"
#Include "TopConn.ch"
#DEFINE ENTER CHR(13)+CHR(10)
User Function t11(pCota, pItem, pCodIte, pCli, pLoj, PPPK, PUFCLI, pQuant)  // Tela 11 - Inclusao/alteracao de Itens  (B)                   // FONTE C:\MACHADO
   // Leef Tecnologia - Paulo Machado - Dezembro/2018
   // -----------------------------------------------//
   // A chamada pode ser feita direta no calcvals, que retorna o sugerido sem interface
   //        ->>primeiro item é o preço sugerido padrao
   // Ou pelo T11 que retorna o selecionado com interface.
   //        ->>primeiro item é o preço informado pelo usuario
   Local nBOpc       := GD_INSERT+GD_DELETE+GD_UPDATE
   Local cFunBkp     := FunName()
   local t11area     := getarea()
   Local aHeadOld    := IIF(Type("aHeader") != "U",aHeader,nil)
   Private fxrett11  := {0,      0,     0,    0, 0, 0, 0, 0,     0,         0,     0,      "",     0,       0,    0,        , ""    , 0}
   //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16      17
   //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod, dispon
   //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c     , n
   Private CFORCA_A  := SUPERGETMV( "ML_PRECO_A", .F., "")  // CHAMADO 45390
   Private LFVLCURTA := UPPER(ALLTRIM(supergetmv("LF_VLCURTA",.F.,"")))
   Private MVLJECOMQ := getmv("MV_LJECOMQ")  // tabela de preco padrao.  (003)
   Private MVESTICM  := getmv("MV_ESTICM")   // ALIQUOTAS DE ICM POR UF
   Private aHeadT11  := {}
   Private aColT11   := {}
   Private abHist    := {}
   Private aDDB8     := {}
   Private cbnCota   := pcota
   // cbncota contem o numero da cotação (SUA) quando chamado pelo T5 pq ele trabalha com varias ao mesmo tempo
   // ou a expressão 'BIO' quando chamado do FB108FAT pq ele foca apenas uma de cada vez ( o ponteiro SZ7 está posicionado)
   Private cbitem    := pitem
   private pProd     := pcodite
   Private pCCli     := pcli
   Private pCLoj     := ploj
   Private cBAlvo    := Space(30)
   Private cBDescri  := space(100)
   Private cBItClien := '000001'
   Private cBTabPr   := Space(10)
   Private nBLucro   := 0
   Private nbPresp   := 0
   Private nbPrMax   := 0
   Private nbPrAnv   := 0
   Private nbPrMin   := 0
   Private nBPrUniVen:= 0
   Private nBQuantid := 0
   Private nBTotal   := 0
   Private nbPrMinCad:= 0
   Private nGetSt    := 0
   Private nB5QEL    := 0
   Private nZZ6Quant := 0
   Private nPrcST    := 0
   Private filSB1    := xFilial("SB1")
   Private filDA0    := xFilial("DA0")
   Private filSB8    := xFilial("SB8")
   Private filSB2    := xFilial("SB2")
   Private filSA1    := xFilial("SA1")
   Private filSUA    := xFilial("SUA")
   Private filSUB    := xFilial("SUB")
   Private filSF4    := xFilial("SF4")
   Private filZ07    := xFilial("Z07")
   Private filSB5    := xFilial("SB5")
   Private filSUS    := xFilial("SUS")
   Private t11mgmax  := 0  // margens para caluclo de preço minimo e maximo. B1_MPTABE
   Private t11mgmin  := 0  //                                                B1_MPTABA
   Private t11Inclui :=.t.
   Private cTes      :=""
   Private cGreen    :=LoaDbitmap( GetResources(), "BR_VERDE" )
   Private cRed      :=LoaDbitmap( GetResources(), "BR_VERMELHO" )
   PRIVATE t11aDsp   :=0
   Private t11memcalc:={}   // armazena dados dos calculos de precos
   Private t11memmrg :={}   // armazena dados dos calculos de margens
   Private cAvisos   := ""
   Private natela    := ""    // para controle se houve alteração de item
   private xppk      :=pppk
   private xufc      :=pufcli
   Private CANCELADO := .T.   // se fechou no X
   Private quantBIO  := 0
   Private lValidaM  := .t.  // se deve validar multiplo
   Private BioAtiva  := .f.  // se a cotação bionexo está ativa.
   Private cZ7Origem := ""
   Private lt11when  := .t.
   Private lZZ5      := .f.
   Private cZZ5ID    := ""
   // --------------------------------
   // variaveis para retorno consulta padrão T11F3 do campo Z8_PROD
   Public _cRetProd := ""
   Public _nRetPrc  := 0
   // --------------------------------
   Default pQuant   := 0
   If pQuant>0
      nBQuantid:=pQuant
      quantbio :=pquant
   endif
   // --------------------------------
   DbSelectArea("ZZ5") // verifica se a cotação ja ainda pode ser alterada
   DbSetOrder(2)       // filial+ubnum
   if dbseek(xfilial("ZZ5")+pcota)
      lT11When:=empty(zz5->zz5_status)
      lZZ5    :=.t.        // indica que deve respeitar os valores da ZZ5
      cZZ5ID  :=zz5->zz5_id
   ELSE
      DbSelectArea("SUA")
      DbSetOrder(1) // filial + num
      dbseek(filSUA+pcota)
      lT11When:=empty(sua->ua_bioconf)
   ENDIF
   // --------------------------------
   IF PPPK=="P"  // PROSPECT
      // substitui o prospect por um cliente valido para fins de calculo e validações
      ACLILOJ:=U_PPKTOCLI(PUFCLI)
      PCCLI:=ACLILOJ[1]
      PCLOJ:=ACLILOJ[2]
   ENDIF
   //---------------------------------
   SetPrvt("oBDlg1","oBSay1","oBSay2","oBSay3","oBSay4","oBSay5","oBSay6","oBSay7","oBSay8","oBSay9","oBSay10","oBSay11")
   SetPrvt("oBSBox1","oBGet1","oBBtn1","oBGet2","oBGet3","oBGet4","oBGet5","oBGet6","oBGet7","oBGet8","oBGet9","oBGet10")
   SetPrvt("oBBtn3", "obBrw1")
   //
   SetFunName("T11")
   //
   if (cbncota$'BIO/APO')  // VEIO DO APOIO OU BIONEXO, COTACAO ESTA POSICIONADA
      cZ7Origem:=sz7->z7_origem  // "A/B"
      if ((MSDATE()< SZ7->Z7_DTVENC .or. (MSDATE()==SZ7->Z7_DTVENC .and. Left(Time(),5)<SZ7->Z7_HRVENC)))
         bioativa:=.t.
         lValidaM:=.f.
      else
         bioativa:=.f.
         lValidaM:=.t.
      endif
   ELSE
      if !empty(SUA1->UACODBION) // chamada pelo T5 do CCN
         DbSelectArea("SX5")
         dbsetorder(1)  // filial+tabela+chave
         dbseek(xFilial("SX5")+"1Z"+sua->UA_MORIGEM)
         cZ7Origem:=left(sx5->x5_descri,1)  // "A/B"
         dbselectarea("SZ7")
         dbsetorder(3)  // filial+codBION+origem
         dbseek(xFilial("SZ7")+SUA1->UACODBION+cZ7Origem)
         if ((MSDATE()< SZ7->Z7_DTVENC .or. (MSDATE()==SZ7->Z7_DTVENC .and. Left(Time(),5)<SZ7->Z7_HRVENC)))
            bioativa:=.t.
            lValidaM:=.f.
         else
            bioativa:=.f.
            lValidaM:=.t.
         endif
      endif
   endif
   //
   dbselectarea("SA1")
   dbsetorder(1)  // filial+codigo
   dbseek(filSA1+pCCli+pCLoj)
   if !empty(sa1->a1_tabela)
      MVLJECOMQ:=sa1->a1_tabela     // ASSUME A TABELA DO CLIENTE.
   ENDIF
   //
   t11inclui:=empty(cbitem)  // se o item estiver em branco, é inclusao
   if !T11inclui  .and. !(cbncota$'BIO/APO') // se não for inclusão posiciona SUB e SUB5
      // posiciona na SUB
      dbselectarea("SUB")
      dbsetorder(1)  // filial+num+item+produto
      dbseek(filSUB+cbnCota+cbitem+pProd)
      // posiciona na SUB5
      dbselectarea("SUB5")
      dbsetorder(1)  // item
      dbseek(cbitem)
   endif
   if !ISINCALLSTACK("LOCPROD")        // f3 do bionexo
      _cRetProd := &(ReadVar())
   endif
   if T11inclui  .and. (cbncota$'BIO/APO')  // f3 do bionexo
      c5TpVndn:='01'
      maxitcli:=0
      n5ValCur:=0
      cbalvo  :=pprod
      lpode0  :=.f.
   endif
   //
   SetKey( 27, { || oBDlg1:End() } )
   //
   obFont1  := TFont():New( "Courier New",0,-11,,.F.,0,,400,.F.,.F.,,,,,, )
   oBFont2  := TFont():New( "MS Sans Serif",0,-13,,.T.,0,,700,.F.,.F.,,,,,, )
   //                                  671
   oBDlg1   := MSDialog():New( 141,300,721,1198,"TELA T11 - Inclusão/Alteração de Itens - 31/01/23 - "+CBNCOTA,,,.F.,,CLR_BLACK,CLR_WHITE,,,.T.,,,.T. )
   oBSay1   := TSay():New( 004,008,{||"Localizar"}   ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   if !(cbncota$'BIO/APO')
      oBSay1bio:= TSay():New( 004,356,{||"UA1:"+SUA1->UACODBION+" UA:"+SUA->UA_CODBION}   ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,045,008)
   endif
   oBDscPrd := TSay():New( 024,008,{||""}            ,oBDlg1,,oBFont2,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,372,008)
   oBSay2   := TSay():New( 040,312,{||"Histórico"}   ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBSay3   := TSay():New( 152,008,{||"Seq. Cliente"},oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBSay4   := TSay():New( 152,040,{||"Quantidade"}  ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBSay5   := TSay():New( 152,077,{||"Preco Unit Vend"},oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,040,008)
   oBSay6   := TSay():New( 152,136,{||"Preco Min"}   ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBSay7   := TSay():New( 152,184,{||"Preco Max"}   ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBSay9   := TSay():New( 152,236,{||"ANVISA"}      ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBSay8   := TSay():New( 152,284,{||"Preco Especial"},oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,044,008)
   oBSay10  := TSay():New( 152,356,{||"Total"}       ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBSay11  := TSay():New( 152,404,{||"Lucro(%)"}    ,oBDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   obSay14  := TSay():New( 172,008,{||"Qtd.Emb.Lei."},obDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   obSayZ6  := TSay():New( 172,044,{||"Qtd.Cotada  "},obDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   obSaySt  := TSay():New( 172,356,{||"ST"}          ,obDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   oBSay16  := TSay():New( 172,392,{||"Preco + ST"}  ,obDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,032,008)
   //
   //obSay12     := TSay():New( 000,344,{||""},obDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,096,008)
   obPanel1 := TPanel():New( 200,004,"",obDlg1,,.F.,.F.,,,436,016,.T.,.F. )
   obCodBar := TSay():New( 004,004,{||"Cod.Barra:"},obPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,080,008)
   obSay13  := TSay():New( 004,136,{||"Vld.Reg.:"},obPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,056,008)
   obSay15  := TSay():New( 004,356,{||"Disponivel Agora:"},obPanel1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,075,008)
   oBGet1   := TGet():New( 012,008,{|u| If(PCount()>0,cBAlvo:=u,cBAlvo)}        ,oBDlg1,196,008,'@!'              ,{||BuscaT11()}       ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||!lZZ5},.F.,.F.,,!t11inclui,.F.,"","cBAlvo",,)
   //
   oBGet2   := TGet():New( 160,008,{|u| If(PCount()>0,cBItClien:=u,cBItClien)}  ,oBDlg1,028,008,'999999'          ,{||!empty(cBItClien)},CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.F.                                ,.F.,"","cBItClien",,)
   // readonly quando chamado do FB108FAT ou quando cotação ainda ativa.
   oBGet3   := TGet():New( 160,040,{|u| If(PCount()>0,nBQuantid:=u,nBQuantid)}  ,oBDlg1,035,008,'@E 99,999,999'   ,{||ClcTot(1)}        ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,((cbncota$'BIO/APO') .or. bioativa),.F.,"","nBQuantid",,)
   oBGet4   := TGet():New( 160,077,{|u| If(PCount()>0,nBPrUniVen:=u,nBPrUniVen)},oBDlg1,045,008,'@E 999,999.9999' ,{||ClcTot(2)}        ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||nZZ6Quant==0},.F.,.F.,,.F.                                ,.F.,"","nBPrUniVen",,)
   oBGet5   := TGet():New( 160,136,{|u| If(PCount()>0,nbPrMin:=u,nbPrMin)}      ,oBDlg1,045,008,'@E 999,999.9999' ,                     ,CLR_BLACK ,CLR_YELLOW,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.                                ,.F.,"","nbPrMin",,)
   oBGet6   := TGet():New( 160,184,{|u| If(PCount()>0,nbPrMax:=u,nbPrMax)}      ,oBDlg1,045,008,'@E 999,999.9999' ,                     ,CLR_BLACK ,CLR_YELLOW,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nbPrMax",,)
   //
   oBGet8   := TGet():New( 160,236,{|u| If(PCount()>0,nbPrAnv:=u,nbPrAnv)}      ,oBDlg1,045,008,'@E 999,999.9999' ,                     ,CLR_BLACK ,CLR_YELLOW,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nbPrAnv",,)
   //
   oBGet7   := TGet():New( 160,284,{|u| If(PCount()>0,nbPresp:=u,nbPresp)}      ,oBDlg1,045,008,'@E 999,999.9999' ,                     ,CLR_BLACK ,CLR_YELLOW,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nbPresp",,)
   oBGet9   := TGet():New( 160,356,{|u| If(PCount()>0,nBTotal:=u,nBTotal)}      ,oBDlg1,045,008,'@E 999,999.99'   ,                     ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nBTotal",,)
   oBGet10  := TGet():New( 160,404,{|u| If(PCount()>0,nBLucro:=u,nBLucro)}      ,oBDlg1,033,008,'@E 999.99'       ,                     ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nBLucro",,)
   oGet1    := TGet():New( 180,008,{|u| If(PCount()>0,nB5QEL:=u,nB5QEL)}        ,obDlg1,032,008,'@E 99,999'       ,                     ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nB5QEL",,)
   oGetZ6   := TGet():New( 180,044,{|u| If(PCount()>0,nzz6Quant:=u,nZZ6Quant)}  ,obDlg1,032,008,'@E 99,999'       ,                     ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nZZ6Quant",,)
   obGetST  := TGet():New( 180,356,{|u| If(PCount()>0,nGetST:=u,nGetST)}        ,obDlg1,032,008,'@E 999,999.99'   ,                     ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nGetST",,)
   obGet2p  := TGet():New( 180,392,{|u| If(PCount()>0,nPrcST:=u,nPrcST)}        ,obDlg1,045,008,'@E 999,999.99'   ,                     ,CLR_BLACK ,CLR_WHITE ,,,,.T.,"",,{||lt11when}        ,.F.,.F.,,.T.,.F.,"","nPrcST",,)
   oBBtn2   := TButton():New( 176,128,"OK"     ,oBDlg1,{||grvSUB()}      ,037,012,,,,.T.,,"",,,,.F. )
   oBBtn3   := TButton():New( 176,192,"Fechar" ,oBDlg1,{||oBDlg1:End()}  ,037,012,,,,.T.,,"",,,,.F. )
   oBBtn4   := TButton():New( 176,256,"Prc.ESP",oBDlg1,{||u_PrcEsp(.f.)} ,037,012,,,,.T.,,"",,,,.F. )
   oBBtnmmc := TButton():New( 012,356,"MemPDV ",oBDlg1,{||MmPDV()}       ,037,012,,,,.T.,,"",,,,.F. )
   oBBtnmmm := TButton():New( 024,356,"MemMRG ",oBDlg1,{||MmMRG()}       ,037,012,,,,.T.,,"",,,,.F. )
   //
   Aadd(aHeadT11,{"Validade" ,"Ok"    ,"@BMP"   , 1,0,"","","C","",""})
   Aadd(aHeadT11,{"Lote"     ,"B8_LOTECTL","@!"             ,38,0,"","","C","",""})
   Aadd(aHeadT11,{"Validade" ,"B8_DTVALID",""               ,08,0,"","","D","",""})
   Aadd(aHeadT11,{"Quantid. ","B8SALDO"   ,"@E 99,999,999"  ,12,2,"","","N","",""})
   aColT11:={{SPACE(aHeadT11[3][4]), ctod(""), 0, 0,.F.}}
   oBBrw1   := MsNewGetDados():New(048,008,148,308,nBOpc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',oBDlg1,aHeadT11,aColT11)
   obLBox1  := TListBox():New( 048,312,,abHist,128,100,,obDlg1,,CLR_BLACK,CLR_WHITE,.T.,,,obFont1,"",,,,,,, )
   //                                                                                  lar alt
   obMGet1  := TMultiGet():New( 216,004,{|u| If(PCount()>0,cAvisos:=u,cAvisos)},obDlg1,436,066,,,CLR_BLACK,CLR_WHITE,,.T.,"",,,.F.,.F.,.T.,,,.F.,,  )
   if t11Inclui
      maxitcli :=maxitcli+1
      cBItClien:= padl(maxitcli,6,'0')
      if (cbncota$'BIO/APO')
         buscat11()
      endif
   ELSE
      if (cbncota$'BIO/APO')
         lCancel:=.f.
         crgt11I(pprod)
         crgprd(pCCli, pCLoj, pprod)
         cTES:= MaTesInt( 2, "01", pCCli, pCLoj, "C", pProd )
         u_calcvals(.f., .T., pProd, pCCli, pCLoj, xppk, xufc )
      else
         // se alteração, carrega dados da cotação.
         crgT11A(cbncota, cbitem, pProd)
         crgprd(pCCli, pCLoj, pProd)
         dbselectarea("SB1")
         dbsetorder(1)  // filial+cod
         dbseek(filSB1+pProd)
         u_calcvals(.f., .t., pProd,pCCli,pCLoj, xppk, xufc)
      endif
   endif
   CursorArrow()
   oBDlg1:Activate(,,,.T.)
   //*****************************************************************************************
   SetFunName(cFunBkp)
   restarea(t11area)
   //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16
   //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod
   //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c
   if t11inclui .and. (cbncota$'BIO/APO')
      if cancelado
         //se >0 retorna zero pois foi cancelado e nao deve ser alterado na FB108FAT
         //mas se -1, indica que desistiu de cotar, entao retorna -1 pra FB108FAT que será tratado lá.
         if nBPrUniVen>0
            nBPrUniVen:=0
         endif
      endif
   endif
   fxrett11[1] :=nBPrUniVen  // retorna o selecionado
   fxrett11[13]:=nBLucro
   fxrett11[14]:=nbPresp
   IF ValType(aHeadOld) == "A"
      aHeader := aHeadOld
   Endif
   if t11inclui .and. (cbncota$'BIO/APO')
      if fwisinCallStack("LOCPROD")// quando usar F5
         return fxrett11
      ELSE                         // quando usar F3
         _cRetProd   :=FXRETT11[16]
         GdFieldPut("Z8_PRCUNIT" ,nBPrUniVen)
         GdFieldPut("Z8_MPLUCRO" ,nBLucro)
         GdFieldPut("Z8_PRCESP"  ,nbPresp)
         return .t.       // retorna apenas o codigo PELO F3
      ENDIF
   else
      return fxrett11  // retorna o array com todos dados.
   endif
Return .t.
//*****************************************
static function crgt11A(pCota, pItem, pCodIte)   // carrega dados do produto para alteração
   dbselectarea("SB1")
   dbsetorder(1)  // filial+cod
   dbseek(filSB1+pCodIte)
   cBAlvo      := sb1->b1_cod
   cBDescri    := sb1->b1_desc
   obCodBar:SetText("Cod.Barra: "+sb1->b1_CODGTIN)
   obSay13:SetText("Vld.Reg.: "+dtoc(SB1->B1_MVALIDA))
   nGetSt      := 0
   nPrcSt      := 0
   natela      :=cbAlvo
   cBTabPr     := MVLJECOMQ
   oBDscPrd:SetText( cBDescri)
   if (cbncota$'BIO/APO')
      //nBQuantid   :=
      //nBPrUniVen  :=
   else
      cBItClien   := PADL(ALLTRIM(SUB5->UBITEMPC),6,'0')
      nBLucro     := SUB5->UBMPLUCRO
      nbPresp     := if(SUB5->UBPRESP=="S", SUB5->UBVRUNIT, 0)
      nBPrUniVen  := SUB5->UBVRUNIT
      nBQuantid   := SUB5->UBQUANT
      nBTotal     := SUB5->UBVLRITEM
   endif
   //
   // campo informativo
   nZZ6Quant:=posicione("ZZ6",1,xFilial("ZZ6")+sua->ua_codbion+sb1->b1_codgtin,"ZZ6_QUANT")
   //
Return
//*****************************************
static function crgt11I(pCod)   // carrega dados do produto para inclusao
   static oldalvo
   nZZ6Quant:=0
   if !empty(pCod) .or. (cbncota$'BIO/APO')
      dbselectarea("SB1")
      dbsetorder(1)  // filial+cod
      dbseek(filSB1+pCod)
      cBAlvo      := sb1->b1_cod
      pProd       := sb1->b1_cod
      cBDescri    := sb1->b1_desc
      cBTabPr     := MVLJECOMQ
      nBLucro     := 0
      nbPresp     := 0
      if oldalvo==NIL
         oldalvo:=""
      endif
      if (cbncota$'BIO/APO')
         nBQuantid   := QuantBIO
      else
         nBQuantid   := sb1->b1_qe
         nBPrUniVen  := 0
      endif
      nBTotal     := 0
      nGetSt      := 0
      nPrcSt      := 0
      obCodBar:SetText("Cod.Barra: "+sb1->b1_CODGTIN)
      obSay13:SetText("Vld.Reg.: "+dtoc(SB1->B1_MVALIDA))
      oBDscPrd:SetText( cBDescri)
      natela:=cbAlvo
      //
      nB5QEL:=posicione("SB5",1, filsb5+pcod,"B5_QEL")
      if (cbncota$'BIO/APO') .and. oldalvo<>cbalvo
         U_vz8prod(cbalvo)
         oldalvo:=cbalvo
      endif
   endif
return .t.
//*****************************************
static function crgprd(pCli, pLoj, pPrd)  // obtem estoque e historico do produto
   local cQuery:=""
   Local cCorV
   local xarea:=getarea()
   cAvisos:=""
   aDDB8 :={}
   abHist:={"Data       Preco Venda   Faturado"}
   if empty(pprd)
      return .t.
   endif
   //
   cQuery+="SELECT B1_DESC, B1_TIPO, B1_MCODF, B8_PRODUTO, B8_LOTECTL, CAST(B8_DTVALID AS DATETIME) AS B8VALID, B8_SALDO-B8_EMPENHO-B8_QACLASS AS B8SALDO"+ENTER
   cQuery+=" FROM "+RetSqlName("SB1")+" B1  (NOLOCK) "+ENTER
   cQuery+=" INNER JOIN "+RetSqlName("SB8")+" B8  (NOLOCK)  ON (B8_FILIAL='" +filSB8+"' AND B8_PRODUTO='"+pPrd+"' AND B8.D_E_L_E_T_=' ')"+ENTER
   cQuery+=" WHERE B1_FILIAL='" +filSB1+"' AND B1_COD='"+pPrd+"' AND B1.D_E_L_E_T_=' '" +ENTER
   cQuery+=" AND B8_DTVALID>='"+dtos(date())+"'"+ENTER
   cQuery+=" AND B8_SALDO-B8_EMPENHO-B8_QACLASS>0"+ENTER
   cQuery+=" AND B8_LOCAL='01'"+ENTER
   cQuery+=" ORDER BY B8_DTVALID "+ENTER
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"XSB8",.T.,.T.)
   dbgotop()
   do while !eof()
      //se hoje+ValidCurta > Validade então é verde
      if empty(LFVLCURTA)   // 07/08/20
         cCorV:=cGreen
      else
         IF xsb8->B1_TIPO$LFVLCURTA
            If  (date()+n5valCur) <= xsb8->b8valid .OR. n5valcur==0
               cCorV:=cGreen
            Else
               cCorV:=cRed
            EndIf
         else
            cCorV:=cGreen
         endif
      endif
      aadd(aDDB8, {cCorV,xsb8->b8_lotectl, xsb8->b8valid, xsb8->b8saldo, .f.})
      dbskip()
   enddo
   dbselectarea("XSB8")
   dbclosearea()
   //  historico
   cQuery:=""
   cQuery+="SELECT TOP 20 UB_PRODUTO, UB_VRUNIT, CASE UB_NUMPV WHEN '' THEN 'Nao' ELSE 'Sim' END AS FATUR, UA_EMISSAO"+ENTER
   cQuery+=" FROM "+RetSqlName("SUB")+" UB  (NOLOCK) "+ENTER
   cQuery+=" INNER JOIN "+RetSqlName("SUA")+" UA  (NOLOCK) ON (UB_FILIAL=UA_FILIAL AND UB_NUM=UA_NUM AND UA.D_E_L_E_T_=' ' AND UA_CLIENTE='"+pCli+"' AND UA_LOJA='"+pLoj+"')"+ENTER
   cQuery+=" WHERE UB_FILIAL='"+filSUB+"' AND UB_PRODUTO='"+pPrd+"' AND UB.D_E_L_E_T_=' '"+ENTER
   cQuery+=" ORDER BY UA_EMISSAO DESC"+ENTER
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"XSUB",.T.,.T.)
   dbgotop()
   //
   do while !eof()
      aadd(abHist, dtoc(stod(xsub->ua_emissao))+" R$ "+transform(xsub->ub_vrunit,"@E 999,999.9999")+" "+xsub->fatur)
      dbskip()
   enddo
   dbselectarea("XSUB")
   dbclosearea()
   //
   DBSELECTAREA("SB1")
   DBSETORDER(1)
   DBSEEK(FILSB1+PPRD)
   // CHAMADO 50915
   if !sua->ua_prospec
      if posicione("SA1",1,filsa1+pcli+ploj,"A1_OSSNES")=="S"
         //if Ascan({'047   ','00267 ','00268 ','00268 ','00353 ','00365 ','005261'},sb1->b1_mcodf)>0 //(Nestle)
         if Ascan({'00096 ', '004365'},sb1->b1_mcodf)>0 //(3M) 15/12/20
            Msgbox("Condição especial para este cliente com produtos 3M.", "CONSULTE CONDIÇÃO DIFERENCIADA DE PREÇOS", "ALERT")
         endif
      endif
      if posicione("SA1",1,filsa1+pcli+ploj,"A1_ASPEN")=="S"  // CLIENTE COM RESTRICAO ASPEN.
         // Leef - Machado - ch 62612 - 31/01/23
         if Ascan({'041', '00005'},alltrim(sb1->b1_mcodf))>0
            Msgbox("NAO COTAR ASPEN PARA O CLIENTE. CONSULTE A GESTAO", "RESTRICAO ASPEN", "ALERT")
         endif
      endif
   endif
   // validade do registro ANVISA
   If !Empty(SB1->B1_MVALIDA)
      If ! Empty(SB1->B1_REGMS)
         If msDate() > SB1->B1_MVALIDA
            Alert("Produto com problema no Registro!")
            if empty(cAvisos)
               cAvisos:="Produto com problema no Registro!"+ENTER
            else
               cAvisos:=cAvisos+"Produto com problema no Registro!"+ENTER
            endif
         EndIf
      endif
   endif
   if !ISINCALLSTACK("LOCPROD")        // f3 do bionexo
      // observacoes do cadastro de produto
      cMsg := AllTrim( SB1->B1_MAVISO )
      If !Empty( cMsg )
         MsgInfo( cMsg, "Atenção!! (t11)" )
         if empty(cAvisos)
            cAvisos:=cMsg+ENTER
         else
            cAvisos:=cAvisos+cMsg+ENTER
         endif
      Endif
      if !empty(pprd)
         StaticCall(FB902TMK,VALDCOM,"TMK",PCCLI,if( sua->ua_prospec,"P", PCLOJ), PPRD)    // VALIDAÇÕES COMERCIAIS - 27/03/19
      endif
   endif
   restarea(xarea)
return
//*****************************************
static function buscat11   // busca produto
   Local nOpc      := GD_INSERT+GD_DELETE+GD_UPDATE
   local cQuery    := ""
   Local azDados   := {}
   local lCancel   :=.t.
   Private azCoBrw1:= {}
   Private azHoBrw1:= {}
   if !T11Inclui
      // apenas novos itens tem processo de consulta.
      return .f.
      CursorArrow()
   endif
   if empty(cbAlvo)
      CursorArrow()
      return .f.
   endif
   IF !(cbncota$'BIO/APO')
      dbselectarea("SUB5")
      dbsetorder(3) // produto
      if dbseek(cbAlvo)
         msgAlert("Item "+SUB5->UBITEM,"Produto Já Está Cotado")
         dbsetorder(1)
         return .f.
      endif
      dbsetorder(1)
   endif
   //   limpatela
   nbPrUniVen:=0
   nbPrMin   :=0
   nbPrMax   :=0
   nbPrAnv   :=0
   nbPresp   :=0
   cTabPr    :=""
   nbTotal   :=0
   nbLucro   :=0
   nGetSt    := 0
   nPrcSt    := 0
   IF !(cbncota$'BIO/APO')
      nbQuantid :=0
      oBDscPrd:SetText("")
      obCodBar:SetText("Cod.Barra: ")
      obSay15:SetText("Disponivel Agora: ")
      obSay13:SetText("Vld.Reg.: ")
   endif
   //
   // lPrivado é declarada em T5 e indica o segmento do cliente.
   //
   CursorWait()
   //
   cbAlvo:=strtran(cbAlvo, "'", "codinvalido")  // evita sql injection
   cbAlvo:=strtran(cbAlvo, '"', "codinvalido")
   //
   cQuery:="SELECT B1_DESC, B1_COD "+CRLF
   cQuery+=" FROM "+RetSqlName("SB1")+" B1  (NOLOCK) "+CRLF
   cQuery+=" WHERE B1_COD='"+alltrim(cbAlvo)+"' AND B1.D_E_L_E_T_=' ' AND B1_FILIAL='"+filSB1+"'"+CRLF
   if lPrivado
      cQuery+=" AND NOT (B1_COD LIKE '%P')"+CRLF
   endif
   cQuery+=" AND B1_MSBLQL<>'1'"+CRLF
   cQuery+=" GROUP BY B1_DESC, B1_COD"+CRLF
   cQuery+=" ORDER BY B1_DESC"+CRLF
   cQuery:= ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SB1B",.T.,.T.)
   dbgotop()
   //
   IF eof()
      dbclosearea()
      cQuery:="SELECT B1_DESC, B1_COD "+CRLF
      cQuery+=" FROM "+RetSqlName("SB1")+" B1  (NOLOCK) "+CRLF
      cQuery+=" WHERE B1_DESC LIKE '%"+alltrim(cbAlvo)+"%' AND B1.D_E_L_E_T_=' ' AND B1_FILIAL='"+filSB1+"'"+CRLF
      if lPrivado
         //Incluida validação B1_MTISS (fhelfer - 27/05/2021)
         //cQuery+=" AND NOT (B1_COD LIKE '%P' AND SB1->B1_MTISS = 'N')"+CRLF
         cQuery+=" AND NOT (B1_COD LIKE '%P')"+CRLF
      endif
      cQuery+=" AND B1_MSBLQL<>'1'"+CRLF
      cQuery+=" GROUP BY B1_DESC, B1_COD"+CRLF
      cQuery+=" ORDER BY B1_DESC"+CRLF
      cQuery:= ChangeQuery(cQuery)
      DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SB1B",.F.,.T.)
      dbgotop()
      //
      if rebusc(azDados)
         SetPrvt("ozDlg1","ozBrw1","ozBtn1","ozBtn2")
         //        t,  l, b, r                 927,336
         //ozDlg1 := MSDialog():New( 111,075,611,1122,"Busca Produto",,,.F.,,,,,,.T.,,,.T. )
         ozDlg1 := MSDialog():New( 111,007,611,1354,"Busca Produto",,,.F.,,,,,,.T.,,,.T. )
         // cria header
         DbSelectArea("SX3")
         DbSetOrder(2)
         DbSeek("B1_COD")
         Aadd(azHoBrw1,{Trim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
         DbSeek("B1_DESC")
         Aadd(azHoBrw1,{Trim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,"","",SX3->X3_TIPO,"",""})
         Aadd(azHoBrw1,{"Disponivel","SALDO","@E 999,999,999.99" ,12,2,"","","N","",""})
         Aadd(azHoBrw1,{"Preço"     ,"PRCVND","@E 999,999.9999",14,5,"","","N","",""})
         Aadd(azHoBrw1,{"ANVISA "   ,"PRCVND","@E 999,999.9999",14,5,"","","N","",""})
         Aadd(azHoBrw1,{"FIXO   "   ,"PRCVND","@E 999,999.9999",14,5,"","","N","",""})
         Aadd(azHoBrw1,{"Faixa A"   ,"PRCVND","@E 999,999.9999",14,5,"","","N","",""})
         Aadd(azHoBrw1,{"Faixa B"   ,"PRCVND","@E 999,999.9999",14,5,"","","N","",""})
         Aadd(azHoBrw1,{"Faixa C"   ,"PRCVND","@E 999,999.9999",14,5,"","","N","",""})
         Aadd(azHoBrw1,{"Faixa D"   ,"PRCVND","@E 999,999.9999",14,5,"","","N","",""})
         Aadd(azHoBrw1,{"Faixa E"   ,"PRCVND","@E 999,999.9999",14,5,"","","N","",""})
         // inicializa acols
         Aadd(azCoBrw1,Array(12))
         azCoBrw1[1][01] := CriaVar(azHoBrw1[1][2])
         azCoBrw1[1][02] := CriaVar(azHoBrw1[2][2])
         azCoBrw1[1][03] := 0
         azCoBrw1[1][04] := 0
         azCoBrw1[1][05] := 0
         azCoBrw1[1][06] := 0
         azCoBrw1[1][07] := 0
         azCoBrw1[1][08] := 0
         azCoBrw1[1][09] := 0
         azCoBrw1[1][10] := 0
         azCoBrw1[1][11] := 0
         azCoBrw1[1][12] := .F.
         //
         ozCBox1:= TCheckBox():New( 004,008,"Mostra Zerados",{|u| If(PCount()>0,lPode0:=u,lPode0)},ozDlg1,048,008,,{||ReBusc(azDados),ozbrw1 :SetArray(azDados,.T.),ozbrw1 :oBrowse:Refresh()},,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
         ozBrw1 := MsNewGetDados():New(020,004,216,670,nOpc,'AllwaysTrue()','AllwaysTrue()','',{},0,99,'AllwaysTrue()','','AllwaysTrue()',ozDlg1,azHoBrw1,azCoBrw1 )
         ozBtn1 := TButton():New( 220,228,"OK"    ,ozDlg1,{||lCancel:=.f.,crgt11I(ozBrw1:aCols[ozBrw1:oBrowse:nAt][1]),crgprd(pCCli, pCLoj, ozBrw1:aCols[ozBrw1:oBrowse:nAt][1]),  ozDlg1:End()},037,012,,,,.T.,,"",,,,.F. )
         ozBtn2 := TButton():New( 220,308,"Cancel",ozDlg1,{||ozDlg1:End()}                       ,037,012,,,,.T.,,"",,,,.F. )
         ozbrw1 :SetArray(azDados,.T.)
         ozbrw1 :oBrowse:Refresh()
         ozDlg1 :Activate(,,,.T.)
      endif
      //
   else
      lCancel:=.f.
      crgt11I(SB1B->b1_cod)
      crgprd(pCCli, pCLoj, SB1B->b1_cod)
   ENDIF
   dbselectarea("SB1B")
   dbclosearea()
   cTES:= MaTesInt( 2, "01", pCCli, pCLoj, "C", pProd )
   CursorArrow()
   if !lCancel
      // calculos de preços e margens
      u_calcvals(.t., .T., pProd, pCCli, pCLoj, xppk, xufc )
   endif
return .t.
//*****************************************
user function valst(pIniciar, pccli, pcloj, pProd)  // calcula substituição tributária pro item
   local nret :=0
   Local cTipo:=0
   local filsb1:=xfilial("SB1")
   local filsa1:=xfilial("SA1")
   default pIniciar:=.t.  // se deve iniciar mafisini e finalizar
   //-------------------------------------
   if pIniciar
      cTipo := Posicione("SA1",1,filsa1+ pccli + pcloj,"A1_TIPO")
      MaFisIni(pccli,;                      // 01 - Codigo Cliente/Fornecedor
      pcloj,;                                 // 02 - Loja do Cliente/Fornecedor
      "C",;                                    // 03 - C:Cliente , F:Fornecedor
      "N",;                                    // 04 - Tipo da NF
      cTipo,;                                  // 05 - Tipo do Cliente/Fornecedor
      MaFisRelImp("MT100", {"SF2", "SD2"}),;   // 06 - Relacao de Impostos que suportados no arquivo
      ,;                                       // 07 - Tipo de complemento
      ,;                                       // 08 - Permite Incluir Impostos no Rodape .T./.F.
      "SB1",;                                  // 09 - Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
      "MATA461")                               // 10 - Nome da rotina que esta utilizando a funcao
   else
      MaFisClear()
   endif
   //-------------------------------------
   dbselectarea("SB1")
   dbsetorder(1)
   DbSeek(filsb1+pProd)
   cTes := MaTesInt(2,c5TpVndn,pccli,pcloj,"C",SB1->B1_COD)
   MaFisAdd(pProd,;       // 01 - Codigo do Produto                    ( Obrigatorio )
   cTes       ,;             // 02 - Codigo do TES                        ( Opcional )
   nBQuantid ,;              // 03 - Quantidade                           ( Obrigatorio )
   nBPrUniven,;              // 04 - Preco Unitario                       ( Obrigatorio )
   0              ,;         // 05 - Desconto
   ""           ,;           // 06 - Numero da NF Original                ( Devolucao/Benef )
   ""             ,;         // 07 - Serie da NF Original                 ( Devolucao/Benef )
   0,;                       // 08 - RecNo da NF Original no arq SD1/SD2
   0,;                       // 09 - Valor do Frete do Item               ( Opcional )
   0,;                       // 10 - Valor da Despesa do item             ( Opcional )
   0,;                       // 11 - Valor do Seguro do item              ( Opcional )
   0,;                       // 12 - Valor do Frete Autonomo              ( Opcional )
   nbTotal,;                 // 13 - Valor da Mercadoria                  ( Obrigatorio )
   0,;                       // 14 - Valor da Embalagem                   ( Opcional )
   SB1->(RecNo()),;          // 15 - RecNo do SB1
   0)                        // 16 - RecNo do SF4
   //-------------------------------------
   nRet:=     MAFISRET(1,'IT_VALSOL')
   nRet:=nret+MAFISRET(1,'IT_VALIV3')
   if pIniciar
      MaFisEnd()
   endif
return nret
//*****************************************
User function qrysaida(pcod)   // verifica itens no endereço SAIDA
   local quant:=0
   local bfarea:=getarea()
   local cqry:="SELECT SUM(BF_QUANT) AS QTD FROM "+retsqlname("SBF")+" BF  (NOLOCK) "+CRLF
   cqry+=" WHERE BF_LOCALIZ='SAIDA' AND D_E_L_E_T_=' ' AND BF_LOCAL='01' AND BF_PRODUTO='"+pcod+"'"+CRLF
   cQry:= ChangeQuery(cQry)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"XSBF",.T.,.T.)
   dbgotop()
   if !eof()
      quant:=xsbf->qtd
   endif
   dbselectarea("XSBF")
   dbclosearea()
   restarea(bfarea)
return quant
//*****************************************
static function rebusc(azdados)  // trata o podezero
   dbselectarea("SB1B")
   dbgotop()
   if eof()
      alert("Nenhum Item Encontrado  !")
      return .f.
   endif
   Processa( {|| U_REBUSC2(AZDADOS) }, "Aguarde...", "Carregando Itens e Preços..",.F.)
return .t.
//*****************************************
user function rebusc2(azdados)
   local vprc
   Local xSaldo
   local filsb2:=xfilial("SB2")
   // posiciona no cliente
   dbSelectArea( "SA1" )
   dbSetOrder( 1 )
   MsSeek( filSA1 + pCCli+ pCLoj )
   dbselectarea("SB1B")
   dbgotop()
   ProcRegua(100)
   azDados:={}
   do while !eof()
      IncProc()
      dbSelectArea("SB2")
      dbSetOrder(1) // filial+cod+local
      dbSeek(filsb2+SB1B->b1_cod+"01")
      xSaldo :=SaldoSB2()
      if xSaldo>0 .or. (xSaldo<=0 .and. lPode0)
         // OBTEM PRECO SUGERIDO
         vprc:= u_calcvals(.t.,.f., SB1B->b1_cod, pCCli,pCLoj, xppk, xufc)
         //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15
         //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, B1
         //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n  , n
         aadd(azDados, {SB1B->b1_cod, left(SB1B->b1_desc,90), xSaldo , vprc[1], vprc[11], vprc[15], vprc[4], vprc[5], vprc[6], vprc[7], vprc[8], .f.})
      endif
      dbselectarea("SB1B")
      dbskip()
   enddo
   if len(azdados)==0
      alert("Nenhum Item Encontrado  !")
      lret:=.f.
   endif
return .t.
//*****************************************
static function clctot(pX)  // calcula o total do item e valida valores
   // ativado noa valids de preo uni e quantid e no botão OK
   local qtsug:=0
   nBPrUniVen:=round(nbPrUniVen,4)
   nbPrMax   :=round(nbPrMax,4)
   nbPrMin   :=round(nbPrMin,4)
   nbPresp   :=round(nbPresp,4)
   nbPrAnv   :=round(nbPrAnv,4)
   if nBPrUniVen==0 .and. (cbncota$'BIO/APO')
      nBPrUniVen:=-1
      cancelado :=.t.
      oBDlg1:End()
   elseif nBPrUniVen<>0
      if px==2
         // para calculo do lucro chamo a rotina FM904TMK já implementada
         cTES   := MaTesInt( 2, "01", pCCli, pCLoj, "C", pProd )
         nBLucro:= U_FB904TMK( "FB501TMK", "1", 1, pProd, nBPrUniVen, nBQuantid, cTES, dDataBase, pCCli, pCLoj )
         fxrett11[13]:=nblucro
         if (nBPrUniVen==nbPresp .or. nBPrUniVen>=nbPrMin)    // chamado 47568 - 26/03/2020
            // ok
         else
            if !ISINCALLSTACK("LOCPROD")        // f3 do bionexo
               msgalert("Preco Fora das Faixas !","Atenção")
            endif
            //return .F.
         endif
         if nBPrUniVen>nbPrAnv   // proibido a partir de 26/09/20 (nBPrUniVen<>nbPresp .and. nBPrUniVen>nbPrAnv)
            msgalert("Preco Acima do ANVISA !","Atenção")
            return .f.
         endif
      endif
      if (cbncota$'BIO/APO') .or. !lValidaM
         // nao valida quantidade nem multiplo nem estoque quando chamado do FB108FAT
         // ou quando chamado do T5 para cotação ativa
      else
         If nBQuantid % SB1->B1_QE <> 0
            qtsug:=int(nBQuantid/SB1->B1_QE)+1
            qtsug:=qtsug*SB1->B1_QE
            MsgStop( "Quantidade digitada não é multiplo de B1_QE = " + cValToChar( SB1->B1_QE ) + "!" + CRLF + "Quantidades sugeridas " + alltrim(str(qtsug)), "Atenção!!![T11]" )
            return .f.
         endif
         If (t11aDsp < nBQuantid) .and. pX==1
            msgalert("Quantidade superior ao disponível em estoque !","Atenção")
         EndIf
      endif
      nBTotal:=nBQuantid*nBPrUniven
      nGetSt:=u_valst(.t.,pccli,pcloj,pProd)
      nGetSt:=u_valst(.t.,pccli,pcloj,pProd)  // segunda
      nPrcST:=nbTotal+nGetSt
   endif
return .t.
//*****************************************
static function grvSUB  // inclui os itens na cotação (tab. temp)
   Local aDadosCfo := {}
   Local cCfop     :=""
   local novoitem  :=""
   local a1clasven :="E"
   local filsuB    :=xfilial("SUB")
   local filsZ8    :=xfilial("SZ8")
   local filsz7    :=xfilial("SZ7")
   local ccnarea   :=getarea()
   if (nBQuantid<=0 .or. nBPrUniVen<=0) .and. !lZZ5
      // cotacoes ZZ5 podem ter quantidade zerada.
      return .t.
   endif
   if (nBPrUniVen==nbPresp .or. nBPrUniVen>=nbPrMin) //.and. nBPrUniVen<=nbPrMax
      If (nBPrUniVen>nbPrAnv)
         // chamado 51174 PROIBIDO>ANVISA
         alert("PREÇO ACIMA DA ANVISA NAO E PERMITIDO !")
         RETURN .F.
      EndIf
   elseif round(nBPrUniVen,4)==round(nbPrMinCad,4)
      // ok preco do produto
   else
      IF (cbncota$'BIO/APO')
         // ok nao valida margens nem preco minimo
      elseif (nbPrMinCad>0 .and. nBPrUniVen<nbPrMinCad)
         msgalert("PREÇO ABAIXO DO MINIMO CADASTRADO","B1_MPRCMIN="+transform(nbPrMinCad,"@E 999,999.9999"))    // 10/10/19 cleiton/machado skype
         return .t.
      else
         a1clasven:=posicione("SA1",1,filSA1 + pCCli+ pCLoj,"A1_CLASVEN")
         // chamado 48048
         // Clientes A: Até o (-2) não peça senha no item, somente no fechamento da cotação;
         // Clientes B: Até o (0) não peça senha no item, somente no fechamento da cotação;
         // Clientes C: Até o (1) não peça senha no item, somente no fechamento da cotação;
         if       (nBLucro>= -2.00 .and. (a1clasven=="A" .or. SB1->B1_TIPO$CFORCA_A))
            // ok
         elseif   (nBLucro>=  0.00 .and. a1clasven=="B")
            // ok
         elseif   (nBLucro>=  1.00 .and. a1clasven=="C")
            // ok
         else
            IF !(cbncota$'BIO/APO')
               msgalert("Margem Abaixo Do Mímimo da Faixa.", "Use Preço Especial")
            ENDIF
            RETURN .F.
         endif
      endif
   endif
   cancelado:=.f.
   //=============================================
   IF (cbncota$'BIO/APO')
      // AO INVEZ DE GRAVAR, RETORNA O ARRAY DE CALCVALS
      oBDlg1:End()
      RETURN
   ENDIF
   //=============================================
   IF empty(SUB5->UBNUMPV)
      if val(cBItClien)<=0
         msgalert("Informe o Item na Cotação do Cliente ! ","Aviso")
         return .t.
      endif
      dbSelectArea("SF4")
      dbSetOrder(1)
      IF EMPTY(cTes)
         cTES   := MaTesInt( 2, "01", pCCli, pCLoj, "C", pProd )
      endif
      dbSetOrder(1)
      dbSelectArea("SF4")
      DBSeek(filSF4+ cTes)
      IF FOUND()
         dbselectarea("SA1")
         DbSetOrder(1)
         DBSeek(filSA1 + pCCli + pCLoj)
         IF FOUND()
            AAdd(aDadosCfo,{"OPERNF","S"})
            AAdd(aDadosCfo,{"TPCLIFOR",SA1->A1_TIPO    })
            AAdd(aDadosCfo,{"UFDEST"  ,SA1->A1_EST     })
            AAdd(aDadosCfo,{"INSCR"   ,SA1->A1_INSCR   })
            AAdd(aDadosCfo,{"CONTR"   ,SA1->A1_CONTRIB })
            cCfop := MaFisCfo( ,SF4->F4_CF,aDadosCfo )
         EndIf
      Else
         msgalert("Não existe TES cadastrada com o seguinte código: " + cTES,"Erro Para Cliente :"+pccli+"/"+pcloj)
         return .t.
      EndIf
      DBselectarea("SB1")
      dbsetorder(1)
      dbseek(filSB1+pProd)
      dbselectarea("SUB5")
      dbgobottom()
      novoitem:=soma1(SUB5->UBITEM)
      if t11inclui       //Se inclui, vai para o final da SUB5 e adiciona novo item
         reclock("SUB5",.t.)
         SUB5->UBITEM  :=novoitem
         SUB5->UBNUM   :=CBNCOTA
      ELSE
         dbseek(cbitem)
         reclock("SUB5",.f.)
      ENDIF
      SUB5->UBITEMPC :=PADL(ALLTRIM(cBItClien),6,'0')
      SUB5->UBPRODUTO:=pProd
      SUB5->UBDESCR  :=SB1->B1_DESC
      SUB5->UBCF     :=cCfop
      SUB5->UBTES    :=cTES
      SUB5->UBUM     :=SB1->B1_UM
      SUB5->UBQUANT  :=nBQuantid
      SUB5->UBVRUNIT :=nBPrUniVen
      SUB5->UBVLRITEM:=(nBQuantid*nBPrUniVen)+nGetST
      SUB5->UBMPLUCRO:=nbLucro
      SUB5->UBPRESP  :=if(nbPresp>0,"S","N")
      SUB5->UBST     :=nGetST
      msunlock()
      //Diognes Itens SUB
      dbselectarea("SUB")
      dbsetorder(1) // filial+num+item+produto
      dbseek(filSUB+cbnCota+cbitem+pProd)
      if found()
         reclock("SUB",.f.)
      else
         reclock("SUB",.t.)
         SUB->UB_FILIAL:=filSUB
         SUB->UB_ITEM  :=novoitem
         SUB->UB_NUM   :=c5Codigo
      endif
      SUB->UB_ITEMPC :=PADL(ALLTRIM(cBItClien),6,'0')
      SUB->UB_PRODUTO:=pProd
      SUB->UB_CF     :=cCfop
      SUB->UB_TES    :=cTES
      SUB->UB_DTVALID:=SB1->B1_MVALIDA
      SUB->UB_UM     :=SB1->B1_UM
      SUB->UB_QUANT  :=nBQuantid
      SUB->UB_VRUNIT :=nBPrUniVen
      SUB->UB_VLRITEM:=(nBQuantid*nBPrUniVen)+nGetST
      SUB->UB_MPLUCRO:=nbLucro
      SUB->UB_PRESP  :=if(nbPresp>0,"S","N")
      SUB->UB_ST     :=nGetSt
      msunlock()
      //-------------
      // leef - machado - 30/07/20
      // atualiza cotações no CCN->BIONEXO
      // SUB->SZ8
      if !empty(sub->ub_seqbio) .and. bioativa
         pUANUM    :=SUA1->UANUM
         pUACODBION:=SUA1->UACODBION
         //posiciona na cotação bio
         dbselectarea("SZ7")
         dbsetorder(3)  // filial+codBION
         dbseek(filsz7+PUACODBION)
         Z8COD:=SZ7->Z7_COD
         // Apenas cotações ativas sofrem atualização
         dbselectarea("SZ8")
         dbsetorder(1)  // filial+cod+SEQ
         dbseek(filsz8+z8cod+sub->ub_seqbio)
         if found()
            z8desc:=sz8->z8_desc
            if sz8->z8_prod<>SUB->UB_PRODUTO
               z8desc:=posicione("SB1",1,filsb1+SUB->UB_PRODUTO,"B1_DESC")
            endif
            reclock("SZ8",.f.)
            sz8->z8_prod   :=SUB->UB_PRODUTO
            sz8->z8_desc   :=z8desc
            sz8->z8_quant  :=SUB->UB_QUANT  // quantidade nunca deve ser alterada
            sz8->z8_prcunit:=SUB->UB_VRUNIT
            sz8->z8_total  :=SUB->UB_VLRITEM
            sz8->z8_mplucro:=SUB->UB_MPLUCRO
            sz8->z8_prcesp :=IF(SUB->UB_PRESP=='S',SUB->UB_VRUNIT,0)
            msunlock()
         else
            //se nao tem na z8 nao pode ter na ub
            //dbselectarea("SUB")              nova regra a partir de 21/09/2020 cleiton
            //reclock("SUB",.f.)               cotações BIO vencidas podem sofrer inclusão pelo CCN
            //dbdelete()                       COMO ELE SÓ CHEGA AQUI SE ELA ESTIVER VENCIDA E ESTANDO VENCIDA NÃO PRECISO
            //msunlock()                       ATUALIZAR, APENAS GRAVO O CCN.
            //alert("Este registro foi deletado pois não se encontra na cotação Bionexo !")
         endif
      endif
   endif
   restarea(ccnarea)
   oBDlg1:End()
return
//*****************************************
user Function PrcEsp(pRLog)  // Autorização para Preço Especial (C)
   // Leef Tecnologia - Douglas - Agosto/2022
   // -----------------------------------------------
   Local lRet:=.f.
   Private popCampo := .f.  // se popula campo
   Private cCSenha  := Space(8)
   Private nCAutoriz
   Private nCMotivo
   Private nCPrEsp  := 0
   Default pRLOg    := .f.   // se espera retorno logico (não atribui campos)
   SetPrvt("oCDlg1","oCSay1","oCSay2","oCSay3","oCSay4","oCBtn1","oCBtn2","oCGet1","oCGet3","oCCBox1","oCCBox2")
   popcampo:=!prlog
   if ISINCALLSTACK("LOCPROD")        // f3 do bionexo
      alert("Preco Especial Somente pelo CCN")
      return .t.
   endif
   if popcampo
      IF !empty(SUB5->UBNUMPV)
         msgAlert("Item já tem pedido.","Aviso")
         return .t.
      endif
   endif
   If u_vsenha1(pRLog,"Item: "+cbitem + " - "+"Cód.: "+Alltrim(pProd) +" Preco especial De   "+CValToChar(nBPrUniVen) +"  Para   ",0,@nCPrEsp,'CRM')
      nBPrUniVen:= nCPrEsp
      nbPresp   := nCPrEsp
   ENDIF
   if popcampo
      clctot(2)  // recalcula valores
   endif
Return lRet
//****************************************************************
user function tblanv
   If !MsgYesNo('Atualizar a tabela Z07 baseado na SZA ?')
      alert("Nada foi feito !")
      return .t.
   endif
   Processa({|| TBLANVN()}, "Atualizando...")
return
//****************************************************************
STATIC Function TBLANVN  //rotina de importação da tabela SZA para Z07
   // chamado 47826 - machado 29/04/20
   local cqry     :=""
   local filz07   :=xfilial("Z07")
   local czaean   :=""
   local az07perce:={0,12,17,17.5,18,20}
   local az07campo:={"Z07_PF00", "Z07_PF12", "Z07_PF17", "Z07_PF175", "Z07_PF18", "Z07_PF20"}
   local cz07campo:=""
   local az07valor:={0,0,0,0,0,0}
   local nz07pos  :=0
   local cerro    :=""
   local nerro    :=0
   Local nTotal   :=0
   Local nAtual   :=0
   local z07      :=0
   LOCAL cHoje    :=dtoc(date())
   //A TABELA SZA CONTEM APENAS ANVISA CUJO CADASTRO EXISTE EM SB1 CONFORME FB902FAT
   //SZA            Z07
   //ZA_EAN      -> Z07_EAN1 ou Z07_EAN2 ou Z07_EAN3
   //ZA_VALOR    =  PMC nao é utilizado pela Z07
   //ZA_VALPF    -> Z07_PF?? (??=ZA_PERCENT)
   //zera campos na Z07 pois ela pode estar populada com mais registros que a SZA de uma carga anterior
   cqry:="UPDATE "+retsqlname("Z07")+" SET "
   cqry+=" Z07_CNPJ='', Z07_PFSIMP=0, Z07_PF00=0, Z07_PF12=0, Z07_PF17=0, Z07_PF17A=0, Z07_PF175=0, Z07_PF175A=0, Z07_PF18=0, Z07_PF18A=0, Z07_PF20=0"
   TCSQLExec(cQry)
   dbselectarea("Z07")
   dbsetorder(1)  // filial+ean1
   dbselectarea("SZA")
   dbsetorder(1)
   dbgotop()
   nTotal:=lastrec()
   ProcRegua(nTotal)
   do while !eof()
      nAtual++
      IncProc("Importanto registro " + cValToChar(nAtual) + " de " + cValToChar(nTotal) + "...")
      czaean:=sza->za_ean
      if empty(czaean)
         dbskip()
         loop
      endif
      dbselectarea("Z07")
      dbseek(filz07+sza->za_ean)
      if !found()
         reclock("Z07",.t.)
         z07->z07_filial:=filz07
         z07->z07_ean1  :=sza->za_ean
         msunlock()
      endif
      // pre carga de valores para diminuir o IO
      dbselectarea("SZA")
      az07valor :={0,0,0,0,0,0}
      cerro:=""
      do while !eof() .and. czaean==sza->za_ean
         nz07pos:=ascan(az07perce, sza->za_percent)
         if nz07pos==0
            cerro:=sza->za_ean
            nerro:=nerro+1
         else
            az07valor[nz07pos]:=sza->za_valpf
         endif
         dbskip()
      enddo
      if !empty(cerro)
         If MsgYesNo("Erro na Importação do EAN : "+cerro+" ABORTAR ?")
            msgalert("ANVISA Z07 CORROMPIDO - Refaça o processo assim que possivel","Atualização Interrompida")
            exit
         endif
      endif
      dbselectarea("Z07")
      reclock("Z07",.f.)
      z07->z07_cnpj:=cHoje
      for z07:=1 to len(az07valor)
         cz07campo:="Z07->"+az07campo[z07]
         &(cz07campo):=az07valor[z07]
      next
      msunlock()
      dbselectarea("SZA")
   enddo
   dbselectarea("SZA")
   dbgotop()
   dbselectarea("Z07")
   dbgotop()
   if nerro==0
      alert("Atualização Finalizada !")
   else
      msgalert("Corrija e refaça o processo assim que possivel","HOUVERAM ERROS")
   endif
return
//****************************************************
//static function strtoval(psNum)   // formata numero 123,45 para 123.45
//   local snum
//   local vnum
//   snum:=strtran(psnum,",",".")
//   vnum:=val(snum)
//return vnum
//*************************************
Static Function MMNew(pCCli,pCLoj)   // retorna preços por faixa.
   Local aRet
   Local aArray      := {}
   Local nX          := 0
   Local nPos        := 0
   Local nPreco      := 0
   Local aPlanilhas  := {}
   Local aPlanilhaB  := {} //para considerar credito presumido e produtos gen?icos
   Local nI
   Local _xi
   Local p13
   local cb1cod      :=sb1->b1_cod
   local filsb1      :=xfilial("SB1")
   Private cArqMemo  := ""
   Private lDirecao  := .T.
   Private nQualCusto:= 1
   Private cProg     := "R430"
   Private aMarge    :={}
   t11memcalc:={}  // zera memoria de calculo
   if MaFisFound()
      MaFisEnd()
   endif
   dbselectarea("SB1")
   dbsetorder(1)
   dbseek(filsb1+cb1cod)
   cTes := MaTesInt(2,"01",pCCli,pCLoj,"C",SB1->B1_COD)
   // -- inicio de calculo fiscal
   p13:=IF(lProspect,pCCli+pCLoj,"")
   MaFisIni( pCCli,;             // 1-Codigo Cliente/Fornecedor
   pCLoj,;          // 2-Loja do Cliente/Fornecedor
   "C",;           // 3-C:Cliente , F:Fornecedor
   "N",;           // 4-Tipo da NF
   sa1->a1_tipo,;    // 5-Tipo do Cliente/Fornecedor
   Nil,;           // 6-Relacao de Impostos que suportados no arquivo
   Nil,;           // 7-Tipo de complemento
   Nil,;           // 8-Permite Incluir Impostos no Rodape .T./.F.
   Nil,;           // 9-Alias do Cadastro de Produtos - ("SBI" P/ Front Loja)
   "MATA461",;             // 10-Nome da rotina que esta utilizando a funcao
   Nil,;           // 11-Tipo de documento
   Nil,;                // 12-Especie do documento
   p13)   // 13- Codigo e Loja do Prospect
   //
   MaFisAdd( SB1->B1_COD,;       // 01-Codigo do Produto ( Obrigatorio )
   cTes,;           // 02-Codigo do TES ( Opcional )
   nbQuantid,;         // 03-Quantidade ( Obrigatorio )
   nbPrUniVen,;         // 04-Preco Unitario ( Obrigatorio )
   0,;        // 05-Valor do Desconto ( Opcional )
   "",;          // 06-Numero da NF Original ( Devolucao/Benef )
   "",;       // 07-Serie da NF Original ( Devolucao/Benef )
   0,;          // 08-RecNo da NF Original no arq SD1/SD2
   0,;           // 09-Valor do Frete do Item ( Opcional )
   0,;           // 10-Valor da Despesa do item ( Opcional )
   0,;           // 11-Valor do Seguro do item ( Opcional )
   0,;           // 12-Valor do Frete Autonomo ( Opcional )
   Round(nbQuantid*nbPrUniVen,4),;  // 13-Valor da Mercadoria ( Obrigatorio )
   0)
   //
   aTab := {{},{}}
   aTab2 := {{},{}}
   If SB1->B1_MFPRECO == "2"//pre? standard
      aPlanilhas := StrToKarr( GetMV( "FS_PLANIL2" ), ";" )
      aPlanilhaB := StrToKarr( GetMV( "FS_PLANB2" ), ";" )
   Else //ultimo preco  ou default
      aPlanilhas := StrToKarr( GetMV( "FS_PLANILH" ), ";" )
      aPlanilhaB := StrToKarr( GetMV( "FS_PLANB" ), ";" )
   Endif
   For nI := 1 To Len( aPlanilhas )
      AADD( aTab[01], aPlanilhas[nI] )
   Next
   For nI := 1 To Len( aPlanilhaB )
      AADD( aTab2[01], aPlanilhaB[nI] )
   Next
   aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
   aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
   aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
   aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
   aADD(aTab[02],Transform(0,"@e 99,999,999.99999"))
   aADD(aTab2[02],Transform(0,"@e 99,999,999.9999"))
   aADD(aTab2[02],Transform(0,"@e 99,999,999.9999"))
   aADD(aTab2[02],Transform(0,"@e 99,999,999.99999"))
   aADD(aTab2[02],Transform(0,"@e 99,999,999.99999"))
   aADD(aTab2[02],Transform(0,"@e 99,999,999.99999"))
   aRet:=array(Len(aTab[01]))
   afill(aRet,0)
   For _xi := 1 to Len(aTab[01])
      aArray := {}
      nX     := 0
      nPos   := 0
      nPreco := 0
      lDirecao   := .T.
      nQualCusto := 1
      cProg      := "R430"
      Pergunte("MTC010",.F.)
      dbselectarea("SB1")
      dbsetorder(1)
      dbseek(filsb1+cb1cod)
      cArqMemo := aTab[01,_xi]
      aArray   := u_MC010Forma("SB1",SB1->(RecNo()),98, nil, nil, .F. )  // FB107FAT
      If ValType(aArray) <> "A"
         aArray := {}
      Endif
      // -- preco final
      nPos  := aScan(aArray,{|x| "@" $ x[03] })
      If nPos > 0
         nPreco := aArray[nPos,6]
      EndIf
      aRet[_xi]:= nPreco
   Next
   if MaFisFound()
      MaFisEnd()
   endif
Return aRet
//******************************************************************
static function mmpdv // valores pra serem usados na planilha PDV (FB107FAT)
   local cmmpdv:=""
   local nmmpdv
   if len(t11memcalc)==0 .or. !AdmOk
      alert("Sem dados para apresentar")
   else
      for nmmpdv:=1 to len(t11memcalc)
         if !empty(t11memcalc[nmmpdv])
            cmmpdv:=cmmpdv+t11memcalc[nmmpdv]+ENTER
         endif
      next
      msgalert(cmmpdv, "Valores para Planilha PDV")
   endif
return .t.
//******************************************************************
static function mmmrg  // valores utilizados no caluclo da margem (FB904TMK)
   local cmmmrg:=""
   local nmmmrg
   if len(t11memmrg)==0 .or. !AdmOk
      alert("Sem dados para apresentar")
   else
      for nmmmrg:=1 to len(t11memmrg)
         if !empty(t11memmrg[nmmmrg])
            cmmmrg:=cmmmrg+t11memmrg[nmmmrg]+ENTER
         endif
      next
      msgalert(cmmmrg, "Calculo da Margem")
   endif
return .t.
//******************************************************************
user function calcvals(pnovo, pT11, pprod, pccli, pcloj, PPPK, PUFCLI)   // calcula total, margem e disponivel
   local ehmedic   := .f.
   Local b1conv    := 1
   LOCAL cFaixas   := "ABCDE"
   Local CFORCA_A  := SUPERGETMV( "ML_PRECO_A", .F., "")  // CHAMADO 45390
   LOCAL nFx       := 1
   Local inifx     := 0
   local fimfx     := 0
   Local suger     := 0
   local aminmax   := {0,0}
   local msdeson   := ""
   local filsb1    := xfilial("SB1")
   local filsb2    := xfilial("SB2")
   local filsa1    := xfilial("SA1")
   local cvalarea  := getarea()
   local cforcaa   := ""
   //local nbPrMinCad:=0
   local fxRet     := {}
   Private lProspect:= .f. // propesct sera sempre falso pois sera convertido em cliente padrão para efeito de calculo
   Default pT11     := .f. // .t. se foi chamado de T11
   MVESTICM  :=getmv("MV_ESTICM")
   if pnovo .AND. !PT11
      nbPrUniVen:=0
      nbPresp   :=0
      nBQUANTID :=0
   endif
   //******************************************************************
   // posiciona no cliente
   a1clasven :="E"
   IF PPPK=="P"  // PROSPECT
      ACLILOJ:=U_PPKTOCLI(PUFCLI)
      PCCLI:=ACLILOJ[1]
      PCLOJ:=ACLILOJ[2]
   ENDIF
   dbSelectArea( "SA1" )
   dbSetOrder( 1 )
   dbSeek(filSA1 + pCCli+ pCLoj )
   if found()
      a1clasven:=SA1->A1_CLASVEN
   endif
   //
   //******************************************************************
   // posiciona no produto
   dbSelectArea( "SB1" )
   dbSetOrder( 1 )
   dbSeek(filSb1 + pProd )
   ehmedic   := (!EMPTY(sb1->b1_codgtin)) // cfe renata via skype 14/07/20  //(sb1->b1_tipo$"ME/ON")
   b1conv    := sb1->b1_ediconv
   nbPrMinCad:= round(sb1->b1_mprcmin,4)
   aMinMax   := MMNew(pCCli,pCLoj)    // <<<<<<<<<<<    calculo dos precos conforme faixas
   nbPrAnv   := u_anvisa(pProd, pccli, pcloj )
   cavisos   := cavisos+"ANVISA : "+transform(nbPrAnv,"@E 999,999.9999")+if(nfx==fimfx,"]","")
   //
   //******************************************************************
   // define os precos basicos (minimo e maximo cfe faixa)
   if A1CLASVEN=="A" .OR. SB1->B1_TIPO$CFORCA_A     // 1-3    POLITICA COMERCIAL A PARTIR DE 30/06/19 - THIAGO + CHAMADO 45390
      if SB1->B1_TIPO$CFORCA_A
         cforcaa:=SB1->B1_TIPO
      endif
      inifx:=1
      fimfx:=3
      suger:=2
   elseif A1CLASVEN=="B"
      inifx:=2
      fimfx:=4
      suger:=3
   else
      inifx:=3
      fimfx:=5
      suger:=4
   endif
   nbPrAnv := round(nbPrAnv,4)
   nbPrMin := round(aminmax[inifx],4)
   nbPrMax := round(aminmax[fimfx],4)
   if pnovo .or. nBPrUniven<=0
      nBPrUniven:= round(aMinMax[suger],4)
   endif
   //******************************************************************
   // quadro de avisos
   if type("cAvisos")=="U"   // cAvisos é utilizada somente pela T11.
      cAvisos:=""
   endif
   cavisos:=cavisos+"   Cliente: "+sa1->a1_cod+"/"+SA1->A1_LOJA+"/"+SA1->A1_EST+ENTER
   if SB1->B1_TIPO$CFORCA_A
      cavisos:=cavisos+"FORCA 'A' (B1_TIPO="+sb1->b1_tipo+")"+ENTER
   endif
   for nfx:=1 to 5
      cavisos:=cavisos+if(nfx=inifx,"[","")+"Faixa "+substr(cFaixas,nfx,1)+": "+transform(aMinMax[nfx],"@E 999,999.9999")+if(nfx==fimfx,"]","")+"    "
   next
   if !empty(msdeson)
      cavisos:=cavisos+ENTER+msdeson+"=ANVISA PF 0%"
   endif
   cavisos:=cavisos+ENTER+"Preco Máximo (E): "+transform(aMinMax[5],"@E 999,999.9999")
   cavisos:=cavisos+ENTER+replicate("*",20)
   cavisos:=cavisos+ENTER+"A1_GRPTRIB="+alltrim(sa1->A1_GRPTRIB)+" B1_GRTRIB="+alltrim(sb1->B1_GRTRIB)
   if nbPrMinCad>0
      cavisos:=cavisos+ENTER+"Preco Estipulado em B1_MPRCMIN : "+transform(nbPrMinCad,"@E 999,999.9999")
   endif
   //******************************************************************
   //******************************************************************
   //******************************************************************
   // -----------------------------------------------------------------------------------------------------------------------
   // regras de precos  a partir de 28/04/21 ch 53687
   // faixas <  cadastro < especial < anvisa
   // cleiton informa que o cadastro MINIMO, portanto o preco pode ser superior ao do cadastro desde que limitado ao ANVISA.
   // Faixas não podem ser INFERIORES ao do cadastro.
   // Entre cadastro e anvisa tudo pode
   // o especial é so para o caso de preco ser menor que cadastro e/ou menor que faixa A
   // -----------------------------------------------------------------------------------------------------------------------
   // nbPrAnv    = preco anvisa
   // nbPrMinCad = preco informado no cadastro
   // nbPrMin    = preco minimo cfe faixa
   // nbPrMax    = preco maximo cfe faixa
   // nbPresp    = preco especial
   //-------------------------------------------------
   // DEFINE O MAXIMO
   if nbPrAnv<999999              // ch 53687 = se tem anvisa, anvisa é o teto
      if nbPrAnv<nbPrMax          // anvisa menor que maximo
         nbPrMax:=nbPrAnv         // entao o maximo passa a ser o anvisa
      endif
   endif
   //-------------------------------------------------
   // DEFINE O MINIMO
   if nbPrMinCad>0               // tem preco definido no cadastro
      nbPrMin:=nbPrMinCad     // entao minimo atual passa a ser o do cadastro
   endif
   //-------------------------------------------------
   // REVISA O ATUAL
   if nBPrUniven>nbPrMax        // se preco atual estiver maior que o máximo
      if nbPrAnv==nbPrMax       // e o maximo for o anvisa
         nBPrUniven:=nbPrMax    // assume o maximo
      endif
   endif
   if nBPrUniven<nbPrMin        // se preco atual menor que o minimo
      if nbPresp>0 .and. nbPresp<nbPrMax .and. nbPresp<nbPrMin    // se tem especial e for menor que o minimo
         nBPrUniven:= nbPresp                                     // preco atual passa a ser o especial
      else
         //nBPrUniven:=nbPrMin                                      // senao preco atual passa a ser o minimo // 12052021 cleiton pede pra nao trocar. validar no fim
      endif
   endif
   // revisa o anvisa
   if nBPrUniven>nbPrAnv
      nBPrUniven:=nbPrAnv
   endif
   if pnovo
      if nBPrUniven<nbPrMin        // se preco atual menor que o minimo em itens novos
         nBPrUniven:=nbPrMin
      endif
   endif
   //******************************************************************
   //******************************************************************
   //******************************************************************
   // calculo de lucro
   cTES      := MaTesInt( 2, "01", pCCli, pCLoj, "C", pProd )
   nBLucro   := U_FB904TMK( "FB501TMK", "1", 1, pProd, nBPrUniVen, nBQuantid, cTES, dDataBase, pCCli, pCLoj)
   dbselectarea("SB2")
   dbsetorder(1)  // filil+cod+local
   dbseek(filSB2+pProd+'01')
   t11aDsp:=SaldoSB2()
   //******************************************************************
   // atulizacao de tela
   if pt11
      // atualiza tela e variaveis do T11
      nBTotal   := nBQuantid*nBPrUniven
      obbrw1:SetArray(aDDB8,.T.)
      obbrw1:oBrowse:Refresh()
      obLBox1:SetArray(abHist)
      obLBox1:GoTop()
      dbselectarea("SB2")
      dbsetorder(1)  // filil+cod+local
      dbseek(filSB2+pProd+'01')
      t11aDsp:=SaldoSB2()
      obSay15:SetText("Disponivel Agora: "+transform(t11aDsp,"@E 9,999,999"))
      nGetSt:=u_valst(.t.,pccli,pcloj,pProd)
      nGetSt:=u_valst(.t.,pccli,pcloj,pProd)  // repete, a primeira vez tem um delay e pode dar resultado errado.
      nPrcST:=nbTotal+nGetSt
   endif
   //******************************************************************
   // retorno da funcao (blind)
   //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16    , 17
   //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod, dispon
   //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c     , n
   fxRet:={nBPrUniven, nbPrMin, nbPrMax, ;
   round(aminmax[1],4),;
   round(aminmax[2],4),;
   round(aminmax[3],4),;
   round(aminmax[4],4),;
   round(aminmax[5],4), SA1->A1_CLASVEN, inifx, nbPrAnv, cforcaa, nBLucro, nbPresp, nbPrMinCad, sb1->b1_cod, t11aDsp}
   //fxRet    é o retorno de calcvals (LOCAL em calcvals) quando chamado direto
   //fxrett11 é o retorno de t11      (PRIVATE em T11)
   fxrett11:=aclone(fxret)  // prepara o retorno de t11 caso seja chamado pela função principal
   if !pt11
      restarea(cvalarea)
      return fxRet
   endif
return .t.
//*****************************************
user function ppktocli(puf)  // converte prospect em cliente padrao pelo UF
   local pUfs   :=21
   local ppkarea:=getarea()
   local aUfs:={"",'AC','AL','AP','AM','BA','CE','DF','ES','GO','MA','MT','MS','MG','PA','PB','PR','PE','PI','RJ','RN','RS','RO','RR','SC','SP','SE','TO'}
   // lojas         02   03   04   05   06   07   08   09   10   11   12   13   14   15   16   17   18   19   20   21   22   23   24   25   26   27   28
   //------------------------------------------
   local CodCli:='000001'// cliente padrão para orçamento (RS)
   local Lojcli:='22'    // cliente padrão para orçamento (RS)
   pUfs:=ascan(aufs, puf)
   IF pUfs>0
      lojcli:=padl(pufs,2,'0')
   endif
   restarea(ppkarea)
return {codcli,lojcli}
//*****************************************
USER FUNCTION Z8PRCU  // gatilho Z8_PROD 004
   LOCAL ARET:={}
   LOCAL NVU :=0
   local oldhd:=aheader
   local oldcl:=acols
   ARET:=u_calcvals(.t.,.f.,M->Z8_PROD, SZ7->Z7_CLIENTE,SZ7->Z7_LOJA, SZ7->Z7_TPCLIEN, SZ7->Z7_UFCLI)
   NVU:=ARET[1]
   aheader:=oldhd
   acols  :=oldcl
RETURN NVU
//*****************************************
