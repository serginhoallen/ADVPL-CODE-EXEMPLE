//{IX} ================================================================================
//{IX} 000034 = User Function FB103WS(cXmlFile,lAuto)   // importacao de cotacoes
//{IX} 000307 = Static Function trataErro(oErro)   // -- funcao de tratamento de erro
//{IX} 000320 = User Function getClScl(cCGC,cCodProCli)   // -- busca classe e subclasse de determinado produto
//{IX} 000326 = Static Function getXMLPE(oXML)   // -- captura informacoes extras do xml de cotacoes
//{IX} ================================================================================
#Include "Protheus.ch"
#Include "TBICONN.CH"
#Include "TOPCONN.CH"
#include "fileio.ch"
#include "tryexception.ch"
#define EMAIL_WS GETMV("FB_EMWF")
#define PATH_XML GETMV("FB_FDXML")
///*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
//±±³Programa  ³ FB103WS  ³ Autor ³ Alisson R. Teles            ³ Data ³ 03/06/15  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Unidade   ³ TRS              ³Contato ³ alisson.teles@totvs.com.br            ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Descricao ³ Programa que ira fazer a importacao de cotacoes em sistema protheu³±±
//±±³          ³s                                                                  ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
//±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
//±±³          ³  /  /  ³                                                          ³±±
//±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
// MACHADO 05/05/21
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
   local _nm
   local _ny
   local _nx
   Private n := 1
   Private lSoma     := .T.
   Private lContinua := .F.
   PRIVATE FILSB1:=XFILIAL("SB1")
   PRIVATE FILSA1:=XFILIAL("SA1")
   default _xDate    := date()
   default _xTime    := time()
   default lAuto     := .T.
   // -- faz parse no xml recebido
   oXml := XmlParser(cXmlFile, "_", @cError, @cWarning )
   if oXml != Nil
      oPedidos := oXml:_Pedidos:_Pedido
      if oPedidos != Nil
         // -- valida o objeto com prdidos para sempre retornar um array
         if valType(oPedidos) != 'A'
            oPedidos := {oXml:_Pedidos:_Pedido}
         endif
         // -- percorre os pedidos para importacao
         CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"Serao tratadas "+alltrim(str(len(oPedidos)))+" cotacoes")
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
                  cCodApoio := PADR(allTrim(oCabecalho:_Id_Pdc:TEXT),10)
                  CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"Cotacao "+str(_nx,5,0)+" : "+cCodApoio)
                  dbSelectArea("SZ7")
                  SZ7->(dbSetorder(3))
                  lSeek  := .T.
                  // -- procura por cotacao                  
                  dbselectarea("SZ7")
                  if DBSeek( xFilial("SZ7")+ cCodApoio+"A")
                     CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----Atualizada")
                     // -- se data e hora diferente entao altera
                     lSoma := .F.
                     if  SZ7->(DTOC(Z7_DTVENC)+ ALLTRIM(Z7_HRVENC)) != ALLTRIM(oCabecalho:_Data_Vencimento:TEXT)
                        lContinua := rlock()
                        RecLock("SZ7", .F.)
                        SZ7->Z7_DTVENC := CtoD(ALLTRIM(oCabecalho:_Data_Vencimento:TEXT))
                        SZ7->Z7_HRVENC := ALLTRIM(SubStr(oCabecalho:_Data_Vencimento:TEXT, 11, 9))
                        MsUnlock()
                        msUnlockAll()
                     endif
                     // -- nao perminte a gravacao pois sera alteracao e nao inclusao de cotacao
                     lGrava := .F.
                  else
                     CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----nao achou "+cCodApoio+"A")
                     cCodCot := GetSxeNum("SZ7" ,"Z7_COD")
                     CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----Incluida com o numero "+cCodCot)
                     lSoma := .T.
                  endif
                  Begin Transaction
                     if lGrava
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
                           if !u_FB104WS(cCgc,@cCliente,@cLoja)
                              CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----Falhou no FB104WS (return)")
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
                              if empty(cEstado)
                                 CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"Prospect com UF em branco "+cCgc+" em FB103WS[140] Cotacao "+cCodCot)
                              Endif
                           else
                              CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"Prospect "+cCgc+" Nao localizado em FB103WS[140] Cotacao "+cCodCot)
                              return
                           endif   
                        else
                           cCliente := SA1->A1_COD
                           cLoja    := SA1->A1_LOJA
                           cCGC     := SA1->A1_CGC
                           cNome    := SA1->A1_NOME
                           cTipo    := "C"
                           cEstado  := SA1->A1_EST
                        endif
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
                        RecLock("SZ7",lSeek)   // SZ7
                        SZ7->Z7_FILIAL  := xFilial("SZ7")   // machado 07/06/21 08:01
                        SZ7->Z7_COD     := cCodCot
                        SZ7->Z7_CODBION := oCabecalho:_Id_Pdc:TEXT     // -- codigo bionexo
                        SZ7->Z7_DESBION := oCabecalho:_Titulo_Pdc:TEXT    // -- Titulo Pdc
                        //dd/MM/yyyy HH:mm
                        //1234567890123456
                        SZ7->Z7_DTVENC  := ctod(oCabecalho:_Data_Vencimento:TEXT)// -- Data de Vencimento
                        SZ7->Z7_HRVENC  := SubStr(oCabecalho:_Data_Vencimento:TEXT, 12, 5)+":00"   // -- Hora de Vencimento
                        SZ7->Z7_TPCLIEN := cTipo
                        SZ7->Z7_CLIENTE := cCliente
                        SZ7->Z7_LOJA    := cLoja
                        SZ7->Z7_UFCLI   := cEstado
                        SZ7->Z7_HOSPNOM := oCabecalho:_Nome_Hospital:TEXT  // -- Hospital Nome
                        SZ7->Z7_HOSCNPJ := cCGC                              // -- Hospital cnpj
                        SZ7->Z7_CONTATO := oCabecalho:_Contato:TEXT    // -- Contato
                        SZ7->Z7_CODPAG  := "" // -- Condicao de pagamento
                        SZ7->Z7_DESCPAG := ""  // -- Condicao de pagamento
                        SZ7->Z7_OBSBIO  := oCabecalho:_Condicoes:TEXT   // -- Observacao
                        SZ7->Z7_TERMO   := ""
                        SZ7->Z7_VALIDAD := SZ9->Z9_DVALID
                        SZ7->Z7_FATMIN  := nFatMin
                        SZ7->Z7_FRETE   := _cTpFrete
                        SZ7->Z7_COND    := ""
                        //SZ7->Z7_DESCOND := ""
                        SZ7->Z7_ORIGEM := "A"
                        // -- campo novo para data de entrega
                        SZ7->Z7_PRZENTR := Z7PRZENTR    // CH 51426 MACHADO 23/02/21
                        SZ7->Z7_TIMBRE  :=dtos(date())+left(time(),5)+if(isBlind()," S"," M")      //  machado 16/07/19   yyyymmddhh:mm S
                        SZ7->Z7_PROMO   :="X"  // marca cotações integradas usando faixa (03/10/19)
                        MSUnlock()
                        // -- varre informacoes de itens
                        CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----Inicio Incluindo Itens "+time())
                        if len(oItens)==0
                            CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----------Sem itens pra incluir")
                        endif
                        niteminc:=0
                        for _nY := 1 to len(oItens)
                           oItem := oItens[_nY]
                           _nPreco:= 0
                           _cProd := ""
                           _cDesc := ""
                           _cUM   := ""
                           _nQuant:= val(oItem:_Quantidade:TEXT)
                           // -- se encontrar classe e subclasse, busca produto senao gera com produto pendente
                           if u_getApoioClScl(cCGC, oItem:_Codigo_Produto:TEXT)
                              CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----------entrou u_getApoioClScl")
                              _cProd  := ""
                              _cDesc  := ""
                              _cUM    := ""
                              _cClasse    := SZ6->Z6_CLASSE
                              _cSubClasse := SZ6->Z6_SUBCLAS
                              // -- chama rotina de melhor preco para valor
                              if len((_aProd := u_FB107FAT(_cClasse,_cSubClasse,_nQuant,cCgc, "A")))>0
                                 CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----------voltou de u_FB107FAT")
                                 //================================
                                 // Leef - Machado - 30/09/19 - chamado 43228
                                 // ver tambem fA108fat
                                 // o fb107fat ja retorna o valor mais baixo dentre os itens da mesma classe do cotado
                                 // no entando usa a faixa E fixa. A solicitação pede que ofereça o preço de acordo com a faixa do cliente
                                 // variaveis utilizadas pelo calcvals()
                                 filsb1    :=xfilial("SB1")
                                 filsa1    :=xfilial("SA1")
                                 filz07    :=xfilial("Z07")
                                 MVESTICM  :=getmv("MV_ESTICM")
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
                                 CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----------passou por u_calcvals")
                                 _aProd[04]:=afxprecos[1]
                                 //================================
                                 _cProd := _aProd[1]
                                 _cDesc := _aProd[2]
                                 _cUM   := _aProd[3]
                                 _nPreco:= _aProd[4]
                              else
                                 cStatus:= "1"
                                 CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"Sem Produto para Classe/Sub/Cgc = "+_cClasse+"/"+_cSubClasse+"/"+cCgc)
                              endif
                           else
                              CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+" Sem Classe para CGC/Produto= "+cCGC+"/"+oItem:_Codigo_Produto:TEXT)
                              cStatus:= "1"
                           endif
                           if lGrava
                              DBSELECTAREA("SB1")
                              DBSETORDER(1)
                              DBSEEK(FILSB1+_cProd)
                              DBSELECTAREA("SA1")
                              DBSETORDER(1)
                              DBSEEK(FILSA1+cCliente+cLoja)
                              vmplucro:=U_FB904TMK( "FB103WS", "1", 1, _cProd, _nPreco, _nQuant, NIL, Date(), cCliente, cLoja )
                              // -- grava tabela ("SZ8")
                              dbselectarea("SZ8")   //SZ8
                              RecLock("SZ8",.T.)
                              SZ8->Z8_FILIAL   := xFilial("SZ8")  // machado 07/06/21 08:02.
                              SZ8->Z8_COD      := SZ7->Z7_COD  //-- cod. cotacao
                              SZ8->Z8_SEQ      := oItem:_Sequencia:TEXT    //-- sequencia item cotacao
                              SZ8->Z8_PRODBIO  := oItem:_Codigo_Produto:TEXT   //-- cod. prod. bionexo
                              SZ8->Z8_DESCBIO  := oItem:_Descricao_Produto:TEXT  //-- descri. prod. bionexo
                              SZ8->Z8_CODART   := oItem:_Id_Artigo:TEXT    //-- descri. prod. bionexo
                              SZ8->Z8_PROD     := _cProd        //-- cod. prod. medilar
                              SZ8->Z8_DESC     := _cDesc        //-- descri. prod. medilar
                              SZ8->Z8_QUANT    := _nQuant        //-- quantidade
                              SZ8->Z8_PRCUNIT  := _nPreco        //-- PRECO unitario
                              SZ8->Z8_TOTAL    := _nQuant * _nPreco     //-- PRECO total
                              SZ8->Z8_UM       := _cUM        //-- unidade de medida
                              SZ8->Z8_UMBIO    := oItem:_Unidade_Medida:TEXT   //-- unidade de medida bionexo
                              if type("oItem:_Marca_Favorita:TEXT")<>"U"
                                 SZ8->Z8_MARCA    := oItem:_Marca_Favorita:TEXT   //-- marca do produto
                              endif   
                              //-- calculo de lucro
                              SZ8->Z8_MPLUCRO := vmplucro
                              MSUnlock()
                              niteminc:=niteminc+1
                              // -- gravacao de itens em tabela de programados
                              //-- captura dados de possiveis prazos de entrega
                              IF (XmlChildEx(oItem,'_PROGRAMACAO_ENTREGA')<> Nil)
                                 _aAuxProd := getXMLPE(oItem:_Programacao_Entrega)
                              else
                                 _aAuxProd := {}
                              endIf
                              // -- grava itens programados em tabela de itens programados para posterior vizualizacao
                              for _nM := 1 to len(_aAuxProd)
                                 // -- grava tabela ("SZ8")
                                 dbselectarea("SZF")
                                 RecLock("SZF",.T.)
                                 // -- !(SZF->(msSeek(xFilial("SZF") + SZ8->(Z8_COD")+ Z8_SEQ"))+ oItem:_Codigo_Produto:TEXT)))
                                 SZF->ZF_FILIAL   := xFilial("SZF")        //-- filial
                                 SZF->ZF_COD      := SZ7->Z7_COD  //-- cod. cotacao
                                 SZF->ZF_SEQ      := oItem:_Sequencia:TEXT    //-- sequencia item cotacao
                                 SZF->ZF_PRODBIO  := oItem:_Codigo_Produto:TEXT   //-- cod. prod. bionexo
                                 SZF->ZF_DTENTR   := ctod(_aAuxProd[_nM,1])    //-- Datas de entrega
                                 SZF->ZF_QUANT    := val(_aAuxProd[_nM,2])       //-- Quantidade
                                 MsUnlock()
                              next _nM
                           endIf
                        next _nY
                        if niteminc==0
                           CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----Finaliza inclusao de itens  FALHOU "+time())
                        else   
                           CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----Finaliza inclusao de itens OK "+time())
                        endif   
                        if lSoma
                           ConfirmSX8()
                        endif
                        // -- grava status da cotacao
                        dbselectarea("SZ7")
                        RecLock("SZ7",.F.)
                        SZ7->Z7_STATUS    := "1"  // cStatus
                        // -- marca cotacao como manual
                        SZ7->Z7_IMPORT := "S"
                        // -- marca cotacao como manual
                        SZ7->Z7_UPLOAD := "N"
                        MsUnlock()
                        if niteminc==0
                           CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----Inclusao FALHOU  <<<<<<<<<<<<<")
                        else   
                           CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+"-----Inclusao com sucesso "+time())
                        endif   
                     endif
                  End Transaction
               endif
            END SEQUENCE
            if lAuto
               // -- atualiza com ultima data de execucao
               putMV('MV_APOTM',dToc(_xDate)+';'+_xTime+';'+'00:05:00')
               CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+" MV_APOTM="+dToc(_xDate)+';'+_xTime)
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
   CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+'erro erro erro')
   CONOUT("[APOIO FA103WS]"+padl(procline(),4,'0')+oErro:Description)
   DISARMTRANSACTION()
   // -- desfaz codigo automatico
   if lSoma
      ConfirmSX8()
   endif
   lGrava := .F.
   //grvMVTime()
   BREAK
Return Nil
// //*********************************************
// User Function getClSclApoio(cCGC,cCodProCli)   // -- busca classe e subclasse de determinado produto
//    dbSelectArea("SZ6")
//    dbSetOrder(2)
//    lRet := DBSeek(xFilial("SZ6")+ cCGC+ alltrim(cCodProCli))
// Return  lRet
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
      aADD(aRet,{oXML[_nCount]:_Data:TEXT,oXml[_nCount]:_Quantidade:TEXT})
   next _nCount
Return aRet
//*********************************************
User Function getApoioClScl(cCGC,cCodProCli)   // -- busca classe e subclasse de determinado produto
   dbSelectArea("SZ6")
   dbSetOrder(2)
   lRet := DBSeek(xFilial("SZ6")+ cCGC+ alltrim(cCodProCli)+"A")
Return  lRet
