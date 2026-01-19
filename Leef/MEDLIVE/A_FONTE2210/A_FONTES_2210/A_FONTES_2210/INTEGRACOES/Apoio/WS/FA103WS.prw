//{IX} ================================================================================
//{IX} 000020 = User Function FA103WS(cXmlFile,lAuto)   // importacao de cotacoes
//{IX} 000410 = Static Function trataErro(oErro)   // -- funcao de tratamento de erro
//{IX} 000423 = Static Function getXMLPE(oXML)   // -- captura informacoes extras do xml de cotacoes
//{IX} ================================================================================
#Include "Protheus.ch"
#Include "TBICONN.CH"
#Include "TOPCONN.CH"
#include "fileio.ch"
#include "tryexception.ch"
#define EMAIL_WS GETMV("FB_EMWF")
#define PATH_XML GETMV("FB_FDXML")
//----------------------------
//FA103WS - MedLive - Felipe, baseado no
//FB103WS - TRS - Alisson R. Teles - Data ?03/06/15
//Download de cotações.
//Manutenção e otimizações
//Leef - Machado - 2022
//----------------------------
User Function FA103WS(cXmlFile,lAuto)   // importacao de cotacoes
   Local aTRB     := GetArea()
   Local bError    := ErrorBlock( { |oError| trataErro( oError ) } )
   Local oXml     := Nil
   Local oPedidos := Nil
   Local oCabecalho:= Nil
   Local oItens    := Nil
   Local cError  := ""
   Local cWarning := ""
   Local lGrava    := .T.
   Local cCliente  := ""
   Local cLoja     := ""
   Local cCGC      := ""
   Local cNome     := ""
   Local cTipo     := ""
   Local cStatus   := "1"
   local _ny
   local _nx
   local ca1rauto  :=""
   local cFilSZ7   :=xFilial("SZ7")
   Local lfufrauto :=alltrim(getmv("LF_UFRAUTO"))  // ufs habilitadas para resposta automatica.
   LOCAL cLFFXRAUTO:=alltrim(SUPERGETMV("LF_FXRAUTO", .F., "A"))      // Leef Sérgio = ch: 66087 -> Faixa fixa (-2%) para respostas do robô
   Private n := 1
   Private lSoma     := .T.
   Private lContinua := .F.
   PRIVATE FILSB1 :=XFILIAL("SB1")
   PRIVATE FILSB5 :=XFILIAL("SB5")
   PRIVATE FILSA1 :=XFILIAL("SA1")
   Private nTsVenc:=getmv("LF_TSVENC")
   default _xDate    := date()
   default _xTime    := time()
   default lAuto     := .T.
   nTsVenc:=getmv("LF_TSVENC")   // 06/09/22 por algum motivo não está achando o parametro na primeira leitura em alguns casos.
   nTsVenc:=getmv("LF_TSVENC")   // faco mais 2x para garantir que o parametro seja carregado.
   // -- faz parse no xml recebido
   oXml := XmlParser(cXmlFile, "_", @cError, @cWarning )
   if oXml != Nil
      dbselectarea("SZ7")
      //
      oPedidos := oXml:_Pedidos:_Pedido
      if oPedidos != Nil
         // -- valida o objeto com prdidos para sempre retornar um array
         if valType(oPedidos) != 'A'
            oPedidos := {oXml:_Pedidos:_Pedido}
         endif
         // -- percorre os pedidos para importacao
         u_lfconout("Serao tratadas "+alltrim(str(len(oPedidos)))+" cotacoes")
         for _nx:= 1 to len(oPedidos)
            BEGIN SEQUENCE
               // -- carrega dados de cabecalho e grade de itens
               oCabecalho := oPedidos[_nx]:_CABECALHO
               IF ValType(oPedidos[_nx]:_ITENS:_ITEM) != "A"
                  oItens := {oPedidos[_nx]:_ITENS:_ITEM}
               else
                  oItens := oPedidos[_nx]:_ITENS:_ITEM
               endif
               // -- caso existam dados de cabec e de item
               if oCabecalho != Nil .and. oItens != Nil
                  lGrava := .T.
                  //-- codigo de cotacao apoio
                  cCodApoio := PADR(allTrim(oCabecalho:_Id_Pdc:TEXT),15)
                  dbSelectArea("SZ7")
                  dbSetorder(3) // FILIAL + CODBION
                  if DBSeek( xFilial("SZ7")+ cCodApoio+"A")
                     // -- se data e hora diferente entao altera
                     lSoma := .F.
                     if DTOC(SZ7->Z7_DTVENC)+ ALLTRIM(SZ7->Z7_HRVENC) != ALLTRIM(oCabecalho:_Data_Vencimento:TEXT)
                        lContinua := rlock()
                        //                          1         2
                        //                 12345678901234567890
                        //<Data_Vencimento>08/06/2022 16:00:00</Data_Vencimento>
                        RecLock("SZ7", .F.)
                        SZ7->Z7_DTVENC := ctod(left(oCabecalho:_Data_Vencimento:TEXT,10))
                        SZ7->Z7_HRVENC := SubStr(oCabecalho:_Data_Vencimento:TEXT, 12, 8)
                        SZ7->Z7_TSVENC := u_TSDTVEN(ctod(left(oCabecalho:_Data_Vencimento:TEXT,10)), SubStr(oCabecalho:_Data_Vencimento:TEXT, 12, 8),nTsVenc)
                        z7ObsBio:=""
                        if type("oCabecalho:_Condicoes:TEXT")<>"U"
                           if !empty(oCabecalho:_Condicoes:TEXT)
                              z7ObsBio:=z7ObsBio+" (1) "+oCabecalho:_Condicoes:TEXT
                           endif
                        endif
                        if type("oCabecalho:_Observacao:TEXT")<>"U"
                           if !empty(oCabecalho:_Observacao:TEXT)
                              z7ObsBio:=z7ObsBio+" (2) "+oCabecalho:_Observacao:TEXT
                           endif
                        endif
                        SZ7->Z7_OBSBIO  := z7ObsBio
                        MsUnlock()
                        msUnlockAll()
                        u_lfconout("Cotacao (A) "+str(_nx,5,0)+ " : "+cCodApoio+" Atualizada")
                     else
                        u_lfconout("Cotacao "+str(_nx,5,0)+" : "+cCodApoio+" NAO ATUALIZADA")
                     endif
                     // -- nao perminte a gravacao pois sera alteracao e nao inclusao de cotacao
                     lGrava := .F.
                  else
                     cCodCot := GetSxeNum("SZ7" ,"Z7_COD")
                     lSoma := .T.
                  endif
                  //
                  ca1rauto:=""
                  //
                  Begin Transaction
                     if lGrava
                        u_lfconout("Inicio inclusao cotacao APOIO "+cCodApoio+" com numero "+cCodCot)
                        // -- guarda cgc do possivel cliente
                        cCGC := oCabecalho:_CNPJ_Hospital:TEXT
                        cCGC := strTran(cCGC,".","")
                        cCGC := strTran(cCGC,"/","")
                        cCGC := strTran(cCGC,"-","")
                        // -- posiciona no cadastro de cliente
                        dbSelectArea("SA1")
                        dbSetOrder(3)
                        // -- se nao encontrar em cadastro de cliente procura em cadastro de prospect
                        dbselectarea("SA1")
                        if ! DBSeek( xFilial("SA1")+ allTrim(cCGC))
                           if !u_FA104WS(cCgc,@cCliente,@cLoja)
                              //u_lfconout("Falhou no FA104WS (return)")
                              return
                           endif
                           dbselectarea("SUS")   // CH 52426 MACHADO 12/03/21 - forca posicionamento e validacao do prospect
                           dbsetorder(4)         // filial+cgc
                           dbseek(xFilial("SUS")+cCgc)
                           if found()
                              cCliente := SUS->US_COD
                              cLoja    := SUS->US_LOJA
                              cCGC     := SUS->US_CGC
                              cNome    := SUS->US_NOME
                              cTipo    := "P"
                              cEstado  := SUS->US_EST
                              ca1rauto := "SIM"  // todo prospect tem resposta automatica.
                              if empty(cEstado)
                                 u_lfconout("Prospect com UF em branco CNPJ="+cCgc+" Cotacao="+cCodCot)
                              Endif
                           else
                              u_lfconout("Prospect CNPJ="+cCgc+" Nao localizado Cotacao="+cCodCot)
                              return
                           endif
                        else
                           cCliente := SA1->A1_COD
                           cLoja    := SA1->A1_LOJA
                           cCGC     := SA1->A1_CGC
                           cNome    := SA1->A1_NOME
                           cTipo    := "C"
                           cEstado  := SA1->A1_EST
                           ca1rauto := SA1->A1_RAUTO
                        endif
                        //
                        if empty(ca1rauto)
                           ca1rauto := "NAO"
                        endif
                        //
                        if !empty(lfufrauto)
                           if ca1rauto=="SIM"
                              if !(cEstado$lfufrauto)
                                 ca1rauto := "est"  // 30/08/22
                              endif
                           endif
                        endif
                        //
                        if cFilSZ7<>'0101'
                           ca1rauto := "fil"  // 24/06/23 robo so para matriz
                        endif
                        //
                        nFatMin  := 0
                        _cTpFrete:= ""
                        Z7PRZENTR:= 2  // CH 52426 MACHADO 23/02/21
                        // -- rotina de faturamento minimo
                        dbselectarea("SZ3")
                        if DBSeek(xFilial("SZ3")+ cEstado)
                           nFatMin  := SZ3->Z3_VLRMIN
                           _cTpFrete:= SZ3->Z3_TPFRETE
                           Z7PRZENTR:= SZ3->Z3_PRZENTR
                        endIf
                        //                          1         2
                        //                 12345678901234567890
                        //<Data_Vencimento>08/06/2022 16:00:00</Data_Vencimento>
                        z7ObsBio:=""
                        dbSelectArea("SZ7")
                        RecLock('SZ7', .T.)   // SZ7
                        SZ7->Z7_FILIAL  := xFilial("SZ7")
                        SZ7->Z7_COD     := cCodCot
                        SZ7->Z7_CODBION := oCabecalho:_Id_Pdc:TEXT     // -- codigo apoio
                        SZ7->Z7_DESBION := oCabecalho:_Titulo_Pdc:TEXT    // -- Titulo Pdc
                        SZ7->Z7_DTVENC := ctod(left(oCabecalho:_Data_Vencimento:TEXT,10))
                        SZ7->Z7_HRVENC := SubStr(oCabecalho:_Data_Vencimento:TEXT, 12, 8)
                        SZ7->Z7_TSVENC := u_TSDTVEN(ctod(left(oCabecalho:_Data_Vencimento:TEXT,10)), SubStr(oCabecalho:_Data_Vencimento:TEXT, 12, 8),nTsVenc)
                        SZ7->Z7_TPCLIEN := cTipo
                        SZ7->Z7_CLIENTE := cCliente
                        SZ7->Z7_LOJA    := cLoja
                        SZ7->Z7_UFCLI   := cEstado
                        SZ7->Z7_HOSPNOM := oCabecalho:_Nome_Hospital:TEXT  // -- Hospital Nome
                        SZ7->Z7_HOSCNPJ := cCGC                              // -- Hospital cnpj
                        SZ7->Z7_CONTATO := oCabecalho:_Contato:TEXT    // -- Contato
                        SZ7->Z7_CODPAG  := "" // -- Condicao de pagamento
                        SZ7->Z7_DESCPAG := ""  // -- Condicao de pagamento
                        if type("oCabecalho:_Condicoes:TEXT")<>"U"
                           if !empty(oCabecalho:_Condicoes:TEXT)
                              z7ObsBio:=z7ObsBio+" (1) "+oCabecalho:_Condicoes:TEXT
                           endif
                        endif
                        if type("oCabecalho:_Observacao:TEXT")<>"U"
                           if !empty(oCabecalho:_Observacao:TEXT)
                              z7ObsBio:=z7ObsBio+" (2) "+oCabecalho:_Observacao:TEXT
                           endif
                        endif
                        SZ7->Z7_OBSBIO  := z7ObsBio
                        SZ7->Z7_TERMO   := ""
                        SZ7->Z7_VALIDAD := SZ9->Z9_DVALID
                        SZ7->Z7_FATMIN  := nFatMin
                        SZ7->Z7_FRETE   := _cTpFrete
                        SZ7->Z7_COND    := ""
                        SZ7->Z7_PRZENTR := Z7PRZENTR    // CH 51426 MACHADO 23/02/21
                        SZ7->Z7_TIMBRE  :=dtos(date())+left(time(),5)+if(isBlind()," S"," M")      //  machado 16/07/19   yyyymmddhh:mm S
                        SZ7->Z7_PROMO   :="X"  // marca cotações integradas usando faixa (03/10/19)
                        SZ7->Z7_ORIGEM  :="A"
                        //-----------------------
                        SZ7->Z7_LABINT  := 'APO'
                        SZ7->Z7_PRTINT  := 'APO'
                        //-----------------------
                        MSUnlock()
                        // -- varre informacoes de itens
                        u_lfconout("SZ7 gravada Cotacao "+sz7->z7_cod)
                        if len(oItens)==0
                           u_lfconout("Sem itens pra incluir")
                        endif
                        niteminc:=0
                        filsb1    :=xfilial("SB1")
                        filsa1    :=xfilial("SA1")
                        filz07    :=xfilial("Z07")
                        MVESTICM  :=getmv("MV_ESTICM")
                        for _nY := 1 to len(oItens)
                           oItem := oItens[_nY]
                           _nPreco:= 0
                           _cProd := ""
                           _cDesc := ""
                           _cUM   := ""
                           _nQuant:= val(oItem:_Quantidade:TEXT)
                           // -- se encontrar classe e subclasse, busca produto senao gera com produto pendente
                           cZ8ROBO :=ca1rauto
                           if u_getClScl(cCGC, oItem:_Codigo_Produto:TEXT,"A")
                              _cProd  := ""
                              _cDesc  := ""
                              _cUM    := ""
                              _cClasse    := SZ6->Z6_CLASSE
                              _cSubClasse := SZ6->Z6_SUBCLAS
                              // -- chama rotina de melhor preco para valor
                              if len((_aProd := u_FB107FAT(_cClasse,_cSubClasse,_nQuant,cCgc, "A")))>0
                                 //================================
                                 // Leef - Machado - 30/09/19 - chamado 43228
                                 // ver tambem fA108fat
                                 // o fb107fat ja retorna o valor mais baixo dentre os itens da mesma classe do cotado
                                 // no entando usa a faixa E fixa. A solicitação pede que ofereça o preço de acordo com a faixa do cliente
                                 // variaveis utilizadas pelo calcvals()
                                 nbPrUniVen:=0
                                 nBPrEsp   :=0
                                 cbcodite  :=_aProd[01]
                                 enter     :=CHR(13)+CHR(10)
                                 NBQUANTID :=0
                                 //                    1       2      3     4  5  6  7  8      9          10     11      12      13       14    15          16
                                 //array de retorno sugerido,minimo,maximo, A ,B ,C ,D ,E , FAIXACLI  , INIFX, anvisa, cforcaa, margem, prcesp, b1_mprcmin, b1_cod
                                 //                    n       n      n     n  n  n  n  n   A1_CLASVEN    n     n        C       n         n    n           c
                                 // o calcval() me retorna o preço sugerido para a faixa do cliente.
                                 aFxPrecos:=u_calcvals(.t., .f., CBCODITE,cCliente,cLoja, cTipo, cEstado)    // ver t11.prw
                                 //================================
                                 _cProd := _aProd[1]
                                 _cDesc := _aProd[2]
                                 _cUM   := _aProd[3]
                                 //------------------------------------------------------
                                 DBSELECTAREA("SB5")
                                 DBSETORDER(1)
                                 DBSEEK(FILSB5+_cProd)
                                 IF ca1rauto=="SIM"
                                    cZ8ROBO:=SB5->B5_RAUTO
                                 endif
                                 if cZ8ROBO=="SIM"
                                    if empty(cLFFXRAUTO)
                                       _aProd[04]:= afxprecos[5]  // B padrao
                                    else
                                       nFxRob:=At(cLFFXRAUTO,'   ABCDE')
                                       if nFxRob==0
                                          nFxRob:=5
                                       endif
                                       _aProd[04]:= afxprecos[nFxRob]  // conforme parametro
                                    endif
                                 else
                                    _aProd[04]:= afxprecos[1]   // sugerido para faixa do cliente
                                 ENDIF
                                 _aProd[04]:= max(_aProd[04], afxprecos[2])  // nunca pode ser menor que o minimo
                                 _nPreco:= _aProd[04]
                                 //-----------------------------------------------------
                              else
                                 cStatus:= "1"
                                 //u_lfconout("FB107FAT retornou ZERO para Classe="+_cClasse+" SubClasse="+_cSubClasse+" CNPJ="+cCgc)
                                 if ca1rauto=="SIM"
                                    cZ8ROBO:='107'
                                 endif
                              endif
                           else
                              cStatus:= "1"
                              if ca1rauto=="SIM"
                                 cZ8ROBO:='cla'
                              endif
                           endif
                           if lGrava
                              DBSELECTAREA("SB1")
                              DBSETORDER(1)
                              DBSEEK(FILSB1+_cProd)
                              //
                              DBSELECTAREA("SB5")
                              DBSETORDER(1)
                              DBSEEK(FILSB5+_cProd)
                              //
                              DBSELECTAREA("SA1")
                              DBSETORDER(1)
                              DBSEEK(FILSA1+cCliente+cLoja)
                              vmplucro:=U_FB904TMK( "FB103WS", "1", 1, _cProd, _nPreco, _nQuant, NIL, Date(), cCliente, cLoja )
                              // -- grava tabela ("SZ8")
                              IF _nQuant>9999999   // valor maximo do campo 9999999.9999  // 08/06/2022
                                 //u_lfconout(replicate("*",40))
                                 //u_lfconout("ITEM IGNORADO - NAO IMPORTADO PARA SZ8")
                                 //u_lfconout("Codigo....: "+oItem:_Codigo_Produto:TEXT)
                                 //u_lfconout("Descricao.: "+oItem:_Descricao_Produto:TEXT)
                                 //u_lfconout("Quantidade: "+oItem:_Quantidade:TEXT)
                                 //u_lfconout("Classe....: "+_cClasse )
                                 //u_lfconout("SubClasse.: "+_cSubClasse )
                                 //u_lfconout("Cod ML....: "+_cProd)
                                 //u_lfconout("Desc ML...: "+_cDesc)
                                 //u_lfconout(replicate("*",40))
                              else
                                 dbselectarea("SZ8")   //SZ8
                                 RecLock("SZ8",.T.)
                                 SZ8->Z8_FILIAL   := xFilial("SZ8")  // machado 07/06/21 08:02.
                                 SZ8->Z8_COD      := SZ7->Z7_COD  //-- cod. cotacao
                                 SZ8->Z8_SEQ      := oItem:_Sequencia:TEXT    //-- sequencia item cotacao
                                 SZ8->Z8_PRODBIO  := oItem:_Codigo_Produto:TEXT   //-- cod. prod. apoio
                                 SZ8->Z8_DESCBIO  := oItem:_Descricao_Produto:TEXT  //-- descri. prod. apoio
                                 SZ8->Z8_CODART   := oItem:_Id_Artigo:TEXT    //-- descri. prod. apoio
                                 SZ8->Z8_PROD     := _cProd        //-- cod. prod. medilar
                                 SZ8->Z8_DESC     := _cDesc        //-- descri. prod. medilar
                                 SZ8->Z8_QUANT    := _nQuant        //-- quantidade
                                 SZ8->Z8_PRCUNIT  := _nPreco        //-- PRECO unitario
                                 SZ8->Z8_TOTAL    := _nQuant * _nPreco     //-- PRECO total
                                 SZ8->Z8_UM       := _cUM        //-- unidade de medida
                                 if type("oItem:_Unidade_Medida:TEXT")<>"U"
                                    SZ8->Z8_UMBIO := oItem:_Unidade_Medida:TEXT   //-- unidade de medida apoio
                                 endif
                                 if type("oItem:_Marca_Favorita:TEXT")<>"U"
                                    SZ8->Z8_MARCA := oItem:_Marca_Favorita:TEXT   //-- marca do produto
                                 endif
                                 SZ8->Z8_MPLUCRO  := vmplucro
                                 SZ8->Z8_ROBO     := cZ8ROBO
                                 SZ8->Z8_TSRECAL  := ''
                                 MSUnlock()
                                 niteminc:=niteminc+1
                              endif
                           endIf
                        next _nY
                        if niteminc==0
                           u_lfconout("Inclusao de itens FALHOU para cotacao "+sz7->z7_cod)
                        else
                           u_lfconout("Inclusao de itens OK para cotacao "+sz7->z7_cod)
                        endif
                        if lSoma
                           ConfirmSX8()
                        endif
                        // -- grava status da cotacao
                        dbselectarea('SZ7')
                        RecLock('SZ7',.F.)
                        SZ7->Z7_STATUS := "1"  // cStatus   // -- marca cotacao como manual
                        SZ7->Z7_IMPORT := "S"
                        SZ7->Z7_UPLOAD := "N"
                        MsUnlock()
                     endif
                  End Transaction
                  dbselectarea("SZ7")
                  dbsetorder(2)
                  dbseek(xFilial("SZ7")+cCodCot)
                  if found()
                     u_lfconout(cCodCot+" Gravacao Confirmada")
                  else
                     u_lfconout(cCodCot+" Gravacao FALHOU")
                  endif
                  U_LFCONOUT(REPLICATE("-",80))
               endif
            END SEQUENCE
            if lAuto
               // -- atualiza com ultima data de execucao
               putMV('MV_APOTM',dToc(_xDate)+';'+_xTime+';'+'00:05:00')
            endif
         next
      endIf
   endif
   ErrorBlock(bError)
   dbselectarea("SZ7")
   dbCloseArea()
   dbselectarea("SZ8")
   dbCloseArea()
   RestArea(aTRB)
Return Nil
//*********************************************
Static Function trataErro(oErro)   // -- funcao de tratamento de erro
   //u_lfconout('erro erro erro')
   //u_lfconout(oErro:Description)
   DISARMTRANSACTION()
   // -- desfaz codigo automatico
   if lSoma
      ConfirmSX8()
   endif
   lGrava := .F.
   //grvMVTime()
   BREAK
Return Nil
//*********************************************
Static Function getXMLPE(oXML)   // -- captura informacoes extras do xml de cotacoes
   Local aRet := {}
   Local _nCount  := 0
   if (valType(oXML) == 'O')
      oXML := {oXML}
   elseif (valType(oXML) == 'U')
      oXML := {}
   endIf
   // -- adiciona nome variavel e valor a array de retorno
   For _nCount:= 1 to len(oXML)
      aADD(aRet,{oXML[_nCount]:_Data:TEXT,oXml[_nCount]:_Quantidade_Entrega:TEXT})
   next _nCount
Return aRet
//*********************************************
