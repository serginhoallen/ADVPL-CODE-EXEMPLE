//{IX} ================================================================================
//{IX} 000056 = User Function FB103WS(cXmlFile,lAuto)   // importacao de cotacoes
//{IX} 000425 = Static Function trataErro(oErro)   // -- funcao de tratamento de erro
//{IX} 000438 = Static Function getXMLPE(oXML)   // -- captura informacoes extras do xml de cotacoes
//{IX} 000452 = user function TSDTVEN(dDtVen, cHrVen, nTsVenc )
//{IX} 000485 = User Function getClScl(cCGC,cCodProCli,z6origem)   // -- busca classe e subclasse de determinado produto
//{IX} ================================================================================
#Include "Protheus.ch"
#Include "TBICONN.CH"
#Include "TOPCONN.CH"
#include "fileio.ch"
#include "tryexception.ch"
#define EMAIL_WS GETMV("FB_EMWF")
#define PATH_XML GETMV("FB_FDXML")
//----------------------------
//FB103WS - TRS - Alisson R. Teles - Data ?03/06/15
//Download de cotações.
//Manutenção e otimizações
//Leef - Machado - 2022
//----------------------------
///*
//funcionamento desta rotina (analise machado 21/06/23)
//FB103WS/ u_getClScl(cCGC, oItem:_Codigo_Produto:TEXT,"B")
//procura amarração do codigo do produto no cliente na tabela SZ6 (Classe e SubClasse)
//
//FB107FAT
//dbselectarea("SB1")
//dbSetOrder(16) // novo indice na SB1 com classe + subclasse
//Obtem a ista de produtos do cadastro de produtos da classe e subclasse especificada
//
//para cada produto
//verifica se tem saldo saldoSB2()
//tendo saldo, verifica os saldos por lote SldPorLote()
//
//para cada lote, se a validade for maior que 30 dias (Z9_VALLOTE)
//adiciona o produto na lista de seleção
//
//para cada item da seleção, avalia os ultimos caracteres
//Right(AllTrim(aDados[nN, 1]), 1) != 'P'
//.And. Right(AllTrim(aDados[nN, 1]), 1) != 'C'
//.And. Right(AllTrim(aDados[nN, 1]), 2) != 'OL'
//.And. Right(AllTrim(aDados[nN, 1]), 2) != 'AV'
//.And. Right(AllTrim(aDados[nN, 1]), 1) != 'F'
//se for algum dos acima, não entra na resposta.
//
//o QUARTO elemento de cada item da seleção é o preço, compara e seleciona o menor preco.
//
//retorna para FB103WS.
//
//no FB103WS, de posse do codigo do produto "ganhador",
//calculo as faixas dele para adequar a proposta a faixa do cliente.
//o primeiro elemento de calcvals() é o preço sugerido para a faixa do cliente.
//
//e ai gravo na Z7/Z8.
//*/
User Function FB103WS(cXmlFile,lAuto)   // importacao de cotacoes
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
   local cZ8ROBO   := ""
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
   // -- faz parse no xml recebido
   //MEMOWRITE( "C:\TEMP\recebido"+cFilSZ7+".TXT", cXmlFile )
   oXml := XmlParser(cXmlFile, "_", @cError, @cWarning )
   //MEMOWRITE( "C:\TEMP\parseado"+cFilSZ7+".TXT", VARINFO("oxml", oXml,,.F.)   ) 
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
               oCabecalho := oPedidos[_nx]:_Cabecalho
               IF ValType(oPedidos[_nx]:_Itens_Requisicao:_Item_Requisicao) != "A"
                  oItens := {oPedidos[_nx]:_Itens_Requisicao:_Item_Requisicao}
               else
                  oItens := oPedidos[_nx]:_Itens_Requisicao:_Item_Requisicao
               endif
               // -- caso existam dados de cabec e de item
               if oCabecalho != Nil .and. oItens != Nil
                  lGrava := .T.
                  //-- codigo de cotacao bionexo
                  cCodBionexo := PADR(allTrim(oCabecalho:_Id_Pdc:TEXT),15)
                  dbSelectArea("SZ7")
                  dbSetorder(3) // FILIAL + CODBION
                  if DBSeek( xFilial('SZ7') + cCodBionexo+'B')
                     // -- se data e hora diferente entao altera
                     lSoma := .F.
                     if DTOC(SZ7->Z7_DTVENC) + ALLTRIM(SZ7->Z7_HRVENC) != ALLTRIM(oCabecalho:_Data_Vencimento:TEXT) + ;
                        ALLTRIM(oCabecalho:_Hora_Vencimento:TEXT)
                        //
                        cMsgAtu:="Era "+DTOC(SZ7->Z7_DTVENC) + ALLTRIM(SZ7->Z7_HRVENC) +" Passou para "+ALLTRIM(oCabecalho:_Data_Vencimento:TEXT) + ;
                        ALLTRIM(oCabecalho:_Hora_Vencimento:TEXT)
                        //
                        lContinua := rlock()
                        RecLock("SZ7", .F.)
                        SZ7->Z7_DTVENC := CtoD(ALLTRIM(oCabecalho:_Data_Vencimento:TEXT))
                        SZ7->Z7_HRVENC := ALLTRIM(oCabecalho:_Hora_Vencimento:TEXT)
                        SZ7->Z7_TSVENC := u_TSDTVEN(ctod(oCabecalho:_Data_Vencimento:TEXT), oCabecalho:_Hora_Vencimento:TEXT, nTsVenc )
                        SZ7->Z7_HRRESP :='V_Atu'
                        MsUnlock()
                        msUnlockAll()
                        u_lfconout("Cotacao (B) "+str(_nx,5,0)+ " : "+cCodBionexo+" Atualizada")
                        u_lfconout(cMsgAtu)
                        //------------------------
                        // 19/10/23 - machado apos reuniao - limpa status do Z8_ROBO para permitir novo envio se necessario
                        dbselectarea("SZ8")
                        dbsetorder(1)
                        dbseek(sz7->z7_filial+sz7->z7_cod)
                        do while !eof() .and. sz7->z7_filial==sz8->z8_filial .and. sz7->z7_cod==sz8->z8_cod
                           if sz8->Z8_ROBO=='NRS'  
                              RecLock("SZ8", .f.)
                              sz8->Z8_ROBO:="SIM"   // recoloca na fila
                              MsUnlock()
                           endif
                           dbskip()
                        enddo
                        //------------------------
                     endif
                     // -- nao perminte a gravacao pois sera alteracao e nao inclusao de cotacao
                     lGrava := .F.
                     cCodCot:=SZ7->Z7_COD
                  else
                     cCodCot := GetSxeNum("SZ7" ,"Z7_COD")
                     lSoma := .T.
                  endif
                  //
                  ca1rauto:=""
                  //
                  Begin Transaction
                     if lGrava
                        u_lfconout("Inicio inclusao cotacao BIONEXO "+cCodBionexo+" com numero "+cCodCot)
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
                              u_lfconout("Falhou no FB104WS (return)")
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
                        dbSelectArea("SZ7")
                        RecLock('SZ7', .T.)   // SZ7
                        SZ7->Z7_FILIAL  := xFilial("SZ7")   // machado 07/06/21 08:01
                        SZ7->Z7_COD     := cCodCot
                        SZ7->Z7_CODBION := oCabecalho:_Id_Pdc:TEXT     // -- codigo bionexo
                        SZ7->Z7_DESBION := oCabecalho:_Titulo_Pdc:TEXT    // -- Titulo Pdc
                        SZ7->Z7_DTVENC  := ctod(oCabecalho:_Data_Vencimento:TEXT)// -- Data de Vencimento
                        SZ7->Z7_HRVENC  := oCabecalho:_Hora_Vencimento:TEXT   // -- Hora de Vencimento
                        SZ7->Z7_TSVENC  := u_TSDTVEN(ctod(oCabecalho:_Data_Vencimento:TEXT), oCabecalho:_Hora_Vencimento:TEXT, nTsVenc )
                        SZ7->Z7_TPCLIEN := cTipo
                        SZ7->Z7_CLIENTE := cCliente
                        SZ7->Z7_LOJA    := cLoja
                        SZ7->Z7_UFCLI   := cEstado
                        SZ7->Z7_HOSPNOM := oCabecalho:_Nome_Hospital:TEXT  // -- Hospital Nome
                        SZ7->Z7_HOSCNPJ := cCGC                              // -- Hospital cnpj
                        SZ7->Z7_CONTATO := oCabecalho:_Contato:TEXT    // -- Contato
                        SZ7->Z7_CODPAG  := oCabecalho:_Id_Forma_Pagamento:TEXT // -- Condicao de pagamento
                        SZ7->Z7_DESCPAG := oCabecalho:_Forma_Pagamento:TEXT  // -- Condicao de pagamento
                        SZ7->Z7_OBSBIO  := oCabecalho:_Observacao:TEXT   // -- Observacao
                        SZ7->Z7_TERMO   := ""
                        SZ7->Z7_VALIDAD := SZ9->Z9_DVALID
                        SZ7->Z7_FATMIN  := nFatMin
                        SZ7->Z7_FRETE   := _cTpFrete
                        SZ7->Z7_COND    := SZ1->Z1_CODPAG
                        SZ7->Z7_PRZENTR := Z7PRZENTR    // CH 51426 MACHADO 23/02/21
                        SZ7->Z7_TIMBRE  := dtos(date())+left(time(),5)+if(isBlind()," S"," M")      //  machado 16/07/19   yyyymmddhh:mm S
                        SZ7->Z7_PROMO   := "X"  // marca cotações integradas usando faixa (03/10/19)
                        SZ7->Z7_ORIGEM  := "B"
                        //-----------------------
                        SZ7->Z7_LABINT  := 'BIO'
                        SZ7->Z7_PRTINT  := 'BIO'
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
                           if u_getClScl(cCGC, oItem:_Codigo_Produto:TEXT,"B")
                              _cProd  := ""
                              _cDesc  := ""
                              _cUM    := ""
                              _cClasse    := SZ6->Z6_CLASSE
                              _cSubClasse := SZ6->Z6_SUBCLAS
                              // -- chama rotina de melhor preco para valor
                              if len((_aProd := u_FB107FAT(_cClasse,_cSubClasse,_nQuant,cCgc, "B" )))>0
                                 //================================
                                 // Leef - Machado - 30/09/19 - chamado 43228
                                 // ver tambem fb108fat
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
                                 u_lfconout(oItem:_Sequencia:TEXT)
                                 u_lfconout(oItem:_Codigo_Produto:TEXT)
                                 u_lfconout(oItem:_Descricao_Produto:TEXT)
                                 u_lfconout("FB107FAT retornou ZERO para Classe="+_cClasse+" SubClasse="+_cSubClasse+" CNPJ="+cCgc+" Z8ROBO:=107")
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
                                 u_lfconout("ITEM IGNORADO - NAO IMPORTADO PARA SZ8")
                                 u_lfconout("Codigo....: "+oItem:_Codigo_Produto:TEXT)
                                 u_lfconout("Descricao.: "+oItem:_Descricao_Produto:TEXT)
                                 u_lfconout("Quantidade: "+oItem:_Quantidade:TEXT)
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
                                 SZ8->Z8_MARCA    := oItem:_Marca_Favorita:TEXT   //-- marca do produto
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
                  if lGrava
                     dbselectarea("SZ7")
                     dbsetorder(2)
                     dbseek(xFilial("SZ7")+cCodCot)
                     if found()
                        u_lfconout(cCodCot+" Gravacao Confirmada")
                     else
                        u_lfconout(cCodCot+" Gravacao FALHOU")
                     endif
                  endif   
                  u_lfconout(REPLICATE("-",80))
               endif
            END SEQUENCE
            if lAuto .and. lGrava
               // -- atualiza com ultima data de execucao
               putMV('MV_BIOTM',dToc(_xDate)+';'+_xTime+';'+'00:05:00')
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
   ////u_lfconout('erro erro erro')
   ////u_lfconout(oErro:Description)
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
      aADD(aRet,{oXML[_nCount]:_Data:TEXT,oXml[_nCount]:_Quantidade:TEXT})
   next _nCount
Return aRet
//*********************************************
user function TSDTVEN(dDtVen, cHrVen, nTsVenc )  // retorno YYYY-MM-DD HH:MM:00.000
   // 07/11/23 tsdtven originalmente só desconta os minutos
   // modifiquei para que tbm SOME, mas par aisso deve mandar o nTsVenc negativo.
   // ficou ao contratrio eu sei, nao me xingue.
   //------------------------------
   local cTs   :=""
   local cDtVen:=dtos(dDtVen)
   local cano  :=substr(cDtVen,1,4)
   local cmes  :=substr(cDtVen,5,2)
   local cdia  :=substr(cDtVen,7,2)
   local chor  :=substr(cHrVen,1,2)
   local cmin  :=substr(cHrVen,4,2)
   local nhor  :=val(chor)
   local nmin  :=val(cmin)
   //
   //------------------------------------
   if nTsVenc<0   // acrescenta os minutos
      nmin:=nmin-nTsVenc
      if nmin>=60
         nmin:=nmin-60
         nhor:=nhor+1
      ENDIF
      if nhor>24
         nhor:=0
         dDtVen:=dDtVen+1
      endif
   else // reduz os minutos no vencimento para dar tempo pro robo de resposta automatica
      nmin:=nmin-nTsVenc
      if nmin<0
         nmin:=60+nmin
         nhor:=nhor-1
      ENDIF
      if nhor<0
         nhor:=23
         dDtVen:=dDtVen-1
      endif
   endif   
   cDtVen:=dtos(dDtVen)
   cano  :=substr(cDtVen,1,4)
   cmes  :=substr(cDtVen,5,2)
   cdia  :=substr(cDtVen,7,2)
   chor  :=padl(nhor,2,'0')
   cmin  :=padl(nmin,2,'0')
   cHrVen:=chor+':'+cmin
   //------------------------------------
   cTs:=cAno+"-"+cMes+"-"+cDia+" "+left(cHrVen,5)+":00.000"
return cTs
//*********************************************
User Function getClScl(cCGC,cCodProCli,z6origem)   // -- busca classe e subclasse de determinado produto
   local z6cgc     :=""
   local z6prodcli :=""
   default z6origem:=""
   dbSelectArea("SZ6")
   dbSetOrder(2)  // filial+cgc+prodcli+origm
   z6cgc    :=padr(cCGC      ,len(sz6->z6_cgc))
   z6prodcli:=padr(cCodProCli,len(sz6->z6_prodcli))
   lRet := DBSeek(xFilial("SZ6")+z6cgc+z6prodcli+z6origem)
Return  lRet
//*********************************************
