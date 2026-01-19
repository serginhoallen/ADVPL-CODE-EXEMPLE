//{IX} ================================================================================
//{IX} 000020 = user function forderBx(aParam)     // execucao por schedule
//{IX} 000035 = static function orderBx   //executa o metodos orders para buscar os pedidos e o metodo setasimported
//{IX} 000071 = static function grvPedFid(aParam)  // grava os dados do cabec do pedido ZZ5
//{IX} 000131 = static function grvIteFid(cId,nOrder,aParam,cCodSUA,nItem)  //grava os dados dos itens do pedido ZZ6
//{IX} 000172 = static function importFid(cId,nOrder,cIndCod,cToken)  // metodo SetOrderAsImported para marcar os pedidos como importados
//{IX} 000225 = user function OrdersFid  // metodo orders para buscar os pedidos para importacao
//{IX} 000333 = user function FidSUA(cCgcCli)      // grava cabecario da cotaÃ§Ã£o SUA
//{IX} 000358 = user function FidSUB(cItem, cNum, cProduto, cDescPrd, nQuant, nVlrUnit)  // grava itens da cotaÃ§Ã£o SUB
//{IX} ================================================================================
#include 'protheus.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
//baixa os pedidos do portal para o protheus em lote
//executada por schedule
//grava SUA, SUB, ZZ5 e ZZ6
//aciona o SetOrderAsImported = para marcar os baixados pelo Order Ver Pag 16
//*******************************************
user function forderBx(aParam)     // execucao por schedule
   private cAcesso  := ''
   default aParam := {'01','01'}
   if rpcSetEnv(aParam[1],aParam[2])
      u_orderBx()
      rpcClearEnv()
   endif
return
//*************************************************************
user function orderBx   //executa o metodos orders para buscar os pedidos e o metodo setasimported
   local nPed      := 0
   local aPedidos  := {}
   local cToken    := ''
   local cErrorLog := ''
   local bErrorLog
   private aOrders := {}
   PRIVATE cFilSUA :=xfilial("SUA")
   PRIVATE cFilSUB :=xfilial("SUB")
   PRIVATE cFilZZ5 :=xfilial("ZZ5")
   PRIVATE cFilZZ6 :=xfilial("ZZ6")
   PRIVATE cFilSA1 :=xfilial("SA1")
   PRIVATE cFilSB1 :=xfilial("SB1")
   PRIVATE cFilSA3 :=xfilial("SA3")
   private mlvalcota:=getmv("ML_VALCOTA")
   u_lfconout(Replicate("-",80))
   aOrders  := OrdersFid()  // baixa as cotacoes
   if aOrders[1]
      aPedidos := aOrders[2]
      cToken   := aOrders[3]
      u_lfconout("Pedidos Retornados "+str(len(aPedidos)))
      for nPed := 1 to len(aPedidos)
         cId    := padL(cValToChar(aPedidos[nPed]['id']),tamSx3('ZZ5_ID')[1],'0')
         nOrder := aPedidos[nPed]['order_code']
         begin transaction
            bErrorLog := errorBlock({ |oError| cErrorLog := oError:description})
            begin sequence
               grvPedFid(aPedidos[nPed], cId, nOrder)  // grava os dados do cabec do pedido ZZ5
            end sequence
            if !empty(cErrorLog)
               ALERT(cErrorLog)
               disarmTransaction()
            else
               /* SetOrderAsImported */
               importFid(cId,nOrder,aPedidos[nPed]['industry_code'],cToken)
            endif
         end transaction
      next nPed
   endif
   u_lfconout("Fim da Baixa.")
   u_lfconout(Replicate("-",80))
   if !Isblind()
      alert("FIM da Baixa Cotações")
   endif   
return
//*************************************************************
static function grvPedFid(aParam, cId, nOrder)  // grava os dados do cabec do pedido ZZ5
   local cCgcCli := ''
   local cCodSUA := ''
   local nItem   := 0
   local aItens  := {}
   private aPedido := aParam
   if type("aPedido['customer_code']") == 'C'
      cCgcCli := aPedido['customer_code']
   endif
	//-----------------------------------
   cCodSUA := U_FidSua(cCgcCli, cId)  // grava os dados do cabec do pedido SUA
   if empty(cCodSUA)
      // Se nao gerou SUA, eu desarmo a transacao
      u_lfconout("Nao gerou SUA "+cCgcCli+" "+cId)
      u_lfconout("DisarmTransaction")
      disarmTransaction()
      return
   endif
	//-----------------------------------
   dbSelectArea('ZZ5')
   DbSetOrder(2)  // filial+ ubnum
   if dbseek(cfilZZ5+cCodSUA)
      u_lfconout("Atualiza ZZ5 "+cfilZZ5+"-"+cCodSUA)
      recLock('ZZ5',.F.)
   else
      u_lfconout("Novo ZZ5 "+cfilZZ5+"-"+cCodSUA)
      recLock('ZZ5',.T.)
      ZZ5->ZZ5_FILIAL := cFilZZ5
      ZZ5->ZZ5_ID     := cId
      ZZ5->ZZ5_ORDER  := nOrder
      ZZ5->ZZ5_CNPJCL := cCgcCli
      ZZ5->ZZ5_UBNUM  := cCodSUA
      ZZ5->ZZ5_TIMEIN := dToS(date()) +" "+time()
   endif 
   ZZ5->ZZ5_INDCOD := iif(type("aPedido['industry_code']") == 'C'                 ,aPedido['industry_code'],'')
   ZZ5->ZZ5_CNPJML := iif(type("aPedido['distribution_center_code']") == 'C'      ,aPedido['distribution_center_code'],'')
   ZZ5->ZZ5_PRFMG  := iif(type("aPedido['profit_share_margin']") == 'N'           ,aPedido['profit_share_margin'],0)
   ZZ5->ZZ5_FRREG  := iif(type("aPedido['is_free_good_discount']") == 'L'         ,iif(aPedido['is_free_good_discount'],'1','2'),'')
   ZZ5->ZZ5_RECALC := iif(type("aPedido['recalculates_discount']") == 'L'         ,iif(aPedido['recalculates_discount'],'1','2'),'')
   ZZ5->ZZ5_TPCLI  := iif(type("aPedido['customer_code_type']") == 'C'            ,aPedido['customer_code_type'],'')
   ZZ5->ZZ5_VORD   := iif(type("aPedido['sends_either_value_or_discount']") == 'L',iif(aPedido['sends_either_value_or_discount'],'1','2'),'')
   ZZ5->ZZ5_ONLYD  := iif(type("aPedido['sends_only_discount']") == 'L'           ,iif(aPedido['sends_only_discount'],'1','2'),'')
   ZZ5->ZZ5_WBCOD  := iif(type("aPedido['wholesaler_branch_code']") == 'C'        ,aPedido['wholesaler_branch_code'],'')
   ZZ5->ZZ5_WCODE  := iif(type("aPedido['wholesaler_code']") == 'C'               ,aPedido['wholesaler_code'],'')
   if type("aPedido['status']") = 'C'
      if alltrim(aPedido['status']) == 'AWAITING_INVOICE'
         u_lfconout("Baixou LIBERADA")
         ZZ5->ZZ5_STATUS := 'LIBER'
      endif
   endif
   msUnlock()
   if type("aPedido['products']") == 'U'
      // Se nao tem itens, eu desarmo a transacao
      u_lfconout(cId+" sem itens - DISARMTRANSACTION")
      disarmTransaction()
   else
      aItens := aPedido['products']
      for nItem := 1 to len(aItens)
		   //----------------------------------- 
         grvIteFid(cId,nOrder,aItens[nItem],cCodSUA,nItem)    //grava os dados dos itens do pedido ZZ6
			//-----------------------------------
      next nItem
   endif
return
//*************************************************************
static function grvIteFid(cId,nOrder,aParam,cCodSUA,nItem)  //grava os dados dos itens do pedido ZZ6
   local cProduto := ''
   local cDescPrd := ''
   local cEan     := ''
   private aItem := aParam
   //
   cEan     := iif(type("aItem['ean']") = 'C',aItem['ean'],'')
   dbselectarea("SB1")
   dbsetorder(17) // filial+codgtin
   if DBSEEK(cfilSB1+cEan)
      cProduto := sb1->b1_cod
      cDescPrd := sb1->b1_desc
      //
      if !empty(cCodSUA)
   	   //-----------------------------------
         u_FidSUB(strZero(nItem,tamSx3('UB_ITEM')[1]), cCodSUA, cProduto, cDescPrd, iif(type("aItem['amount']") = 'N',aItem['amount'],0), iif(type("aItem['net_value']") = 'N',aItem['net_value'],0), cId)   // grava itens da cotacao SUB
		   //-----------------------------------
      endif
      dbSelectArea('ZZ6')
      DbSetOrder(2)  // FILIAL+ID+PRODUT
      if dbseek(cFilZZ6+cId+cProduto)
         u_lfconout("Atualiza ZZ6 "+cFilZZ6+cId+cProduto)
         recLock('ZZ6',.F.)
      else
         recLock('ZZ6',.T.)
         ZZ6->ZZ6_FILIAL := cFilZZ6
         ZZ6->ZZ6_ID     := cId
         ZZ6->ZZ6_ORDER  := nOrder
         ZZ6->ZZ6_EAN    := cEan
         ZZ6->ZZ6_PRODUT := cProduto
      endif   
      ZZ6->ZZ6_VBRUTO := iif(type("aItem['gross_value']") = 'N'        ,aItem['gross_value'],0)
      ZZ6->ZZ6_QUANT  := iif(type("aItem['amount']") = 'N'             ,aItem['amount'],0)
      ZZ6->ZZ6_DESCON := iif(type("aItem['discount_percentage']") = 'N',aItem['discount_percentage'],0)
      ZZ6->ZZ6_VUNIT  := iif(type("aItem['net_value']") = 'N'          ,aItem['net_value'],0)
      ZZ6->ZZ6_MONIT  := iif(type("aItem['monitored']") = 'L'          ,iif(aItem['monitored'],'1','2'),'')
      msUnlock()
   endif   
return
//*************************************************************
static function importFid(cId,nOrder,cIndCod,cToken)  // metodo SetOrderAsImported para marcar os pedidos como importados
   local aRet     := {.T.,''}
   local lPost    := .T.
   local cResult  := ''
   local cPostQry := ''
   local cUrl     := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
   local cPath    := supergetMv('LF_PATFID',,'/graphql')
   private oRest
   private oResult
   private aHeader := {}
   aAdd(aHeader,'Content-Type: application/json')
   aAdd(aHeader,"Content-Type: application/graphql")
   aAdd(aHeader,'Authorization: Bearer '+  cToken)
   cPostQry += '{"query":"'
   cPostQry += '  mutation setOrdersAsImported'
   cPostQry += '    {'
   cPostQry += '        setOrderAsImported'
   cPostQry += '        ('
   cPostQry += '          id: ' + cValToChar(val(cId)) + ''
   cPostQry += '          order_code: ' + cValToChar(nOrder) + ''
   cPostQry += '          industry_code: \"FAB\"'
   cPostQry += '        )'
   cPostQry += '        {id}'
   cPostQry += '    }"'
   cPostQry += '}'
   memowrite("c:\temp\setorderasimported.txt", cPostQry)
   oRest := fwRest():new(cUrl)
   oRest:setPath(cPath)
   oRest:setPostParams(cPostQry)
   lPost   := oRest:post(aHeader)
   cResult := oRest:getResult()
   oResult := jsonObject():new()
   oResult:fromJson(cResult)
   if lPost
      if type('oResult["data"]["setOrderAsImported"]["id"]') == 'N'
         if oResult["data"]["setOrderAsImported"]["id"] == val(cId)
            u_lfconout("SetOrderAsImported "+cId)
         endif
      endif
   else
      aRet := {.F.,oRest:getLastError()}
      if !IsBlind()
         msgalert(oRest:getLastError(), "Erro no SetOrderAsImported")
         alert(cResult)
      ENDIF
      u_lfconout("Erro no SetOrderAsImported")
      u_lfconout(oRest:getLastError())
      u_lfconout(cResult)
   endif
return aRet
//*************************************************************
static function OrdersFid  // metodo orders para buscar os pedidos para importacao
   local aRet        := {.T.,'',''}
   local aToken      := u_TokenFid() /* busco o token */
   local lPost       := .T.
   local cResult     := ''
   local cPostQry    := ''
   local cUrl        := ''
   local cPath       := ''
   local nRetroativo := 0
   private oRest
   private oResult
   private aHeader := {}
   private aOrders := {}
   if aToken[1]
      cUrl        := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
      cPath       := supergetMv('LF_PATFID',,'/graphql')
      nRetroativo := supergetMv('LF_RETFID',,90) /* Dias troativos para busca dos pedidos para importacao */
      aAdd(aHeader,'Content-Type: application/json')
      aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
      begin_date := left(fwTimeStamp(3,date()-nRetroativo),10)
      end_date   := left(fwTimeStamp(3),10)
      cPostQry += '{"query":"'
      cPostQry += '  query orders'
      cPostQry += '    {'
      cPostQry += '      orders'
      cPostQry += '        ('
      cPostQry += '          current_page:1'
      cPostQry += '          per_page:10'
      cPostQry += '          imported:false'
      // cPostQry += '          status: \ORDER_NOT_IMPORTED\'
      cPostQry += '          industry_code: \"FAB\"'
      cPostQry += '          filter:'
      cPostQry += '            {'
      cPostQry += '              begin_date:\"' + begin_date + '\"'
      cPostQry += '              end_date:\"' + end_date + '\"'
      cPostQry += '            }' /* filter */
      cPostQry += '        )' /* orders */
      cPostQry += '      {' /* retornos */
      cPostQry += '        total'
      cPostQry += '        per_page'
      cPostQry += '        current_page'
      cPostQry += '        from'
      cPostQry += '        to'
      cPostQry += '        last_page'
      cPostQry += '        has_more_pages'
      cPostQry += '        data'
      cPostQry += '          {'
      cPostQry += '            id'
      cPostQry += '            status'
      cPostQry += '            order_code'
      cPostQry += '            industry_code'
      cPostQry += '            customer_code'
      cPostQry += '            customer_alternative_code'
      cPostQry += '            customer_email'
      cPostQry += '            distribution_center_code'
      cPostQry += '            wholesaler_branch_code'
      cPostQry += '            wholesaler_code'
      cPostQry += '            order_payment_term'
      cPostQry += '            scheduled_delivery_order'
      cPostQry += '            commercial_condition_code'
      cPostQry += '            customer_order_code'
      cPostQry += '            profit_share_margin'
      cPostQry += '            is_free_good_discount'
      cPostQry += '            recalculates_discount'
      cPostQry += '            customer_code_type'
      cPostQry += '            indicator'
      cPostQry += '            salesman_code'
      cPostQry += '            sends_either_value_or_discount'
      cPostQry += '            sends_only_discount'
      cPostQry += '            additional_information'
      cPostQry += '            products'
      cPostQry += '              {'
      cPostQry += '                 ean'
      cPostQry += '                 amount'
      cPostQry += '                 discount_percentage'
      cPostQry += '                 net_value'
      cPostQry += '                 monitored'
      cPostQry += '                 payment_term'
      cPostQry += '                 gross_value'
      cPostQry += '              }' /* products */
      cPostQry += '          }' /* data */
      cPostQry += '      }' /* retornos */
      cPostQry += '    }"' /* query orders */
      cPostQry += '}'
      memowrite("c:\temp\Orders.txt", cPostQry)
      oRest := fwRest():new(cUrl)
      oRest:setPath(cPath)
      oRest:setPostParams(cPostQry)
      lPost   := oRest:post(aHeader)
      cResult := oRest:getResult()
      oResult := jsonObject():new()
      oResult:fromJson(cResult)
      if lPost
         if type('oResult["data"]["orders"]') == 'J'
            if type('oResult["data"]["orders"]["data"]') == 'A'
               aOrders := oResult["data"]["orders"]["data"]
               aRet    := {.T.,aOrders,aToken[2]}
            endif
         endif
      else
         aRet := {.F.,oRest:getLastError()}
         if !IsBlind()
            alert("ERRO COMUNICACAO - Nao consegui baixar cotacoes")
         endif   
         u_lfconout("ERRO POST baixa cotacao fOrderBx")
         u_lfconout(oRest:getLastError())
         u_lfconout(cResult)
      endif
   else
      if !IsBlind()
         alert("ERRO TOKEN - Nao consegui baixar cotacoes - fOrderBx")
      endif   
      u_lfconout("ERRO TOKEN - Nao consegui baixar cotacoes - fOrderBx")
   endif
return aRet
//************************************************
user function FidSUA(cCgcCli, cId)      // grava cabecario da cotacao SUA
   local cRet := ''
   LOCAL uavend:='000167'
   dbSelectArea('SA1')
   dbSetOrder(3)
   if !dbSeek(cFilSA1 + cCgcCli)
      u_lfconout("Cliente Não Encontrado "+cCgcCli)
      RETURN cRet
   ENDIF
   dbselectarea("SUA")
   DbOrderNickName("CODBION")  // filial+ua_codbion+ua_cliente
   if dbseek(cFilSUA+cId+sa1->a1_cod)
      cRet:= SUA->UA_NUM
      u_lfconout("Atualiza SUA "+cRet+" "+cFilSUA+cId+sa1->a1_cod)
   else
      cRet:= getSXENum('SUA','UA_NUM')
      u_lfconout("Novo SUA "+cRet+" "+cFilSUA+cId+sa1->a1_cod)
      recLock('SUA',.T.)
      SUA->UA_FILIAL  := cFilSUA
      SUA->UA_NUM     := cRet
      SUA->UA_CODBION := cId
      SUA->UA_EMISSAO := date()
      SUA->UA_VEND    := uavend
      SUA->UA_MVEND   := posicione("SA3",1,cFilSA3+uavend,"A3_NOME")
      SUA->UA_CLIENTE := SA1->A1_COD
      SUA->UA_LOJA    := SA1->A1_LOJA
      SUA->UA_MORIGEM := '10'  // OUTROS - SX5 TABELA 1Z
      SUA->UA_PROSPEC := .f.
      SUA->UA_VEND2   := if(empty(SA1->A1_VEND2),"000127",SA1->A1_VEND2)
      SUA->UA_VOPE    := uavend
      SUA->UA_MVLCURT := SA1->A1_MDIAVLT
      SUA->UA_DTLIM   := date()+mlvalcota
      msUnlock()
   endif
return cRet
//************************************************
user function FidSUB(cItem, cNum, cProduto, cDescPrd, nQuant, nVlrUnit, cId)  // grava itens da cotacao SUB
   dbselectarea("SUB")
   DbOrderNickName("COTCLI")  // filial+cotcli+prdcli
   if !dbseek(cFilSUB+cId+cProduto)
      u_lfconout("Novo SUB "+cFilSUB+cId+cProduto)      
      recLock('SUB',.T.)
      SUB->UB_FILIAL := cFilSUB
      SUB->UB_COTCLI := cId
      SUB->UB_PRDCLI := cProduto
      SUB->UB_ITEM   := cItem
      SUB->UB_NUM    := cNum
      SUB->UB_PRODUTO:= cProduto
      SUB->UB_DTVALID:= SB1->B1_MVALIDA
      SUB->UB_PRESP  := "N"
      SUB->UB_DTVALID:= SB1->B1_MVALIDA
      SUB->UB_UM     := SB1->B1_UM
      SUB->UB_ITEMPC := cItem
   else
      u_lfconout("Atualiza SUB "+cFilSUB+cId+cProduto)         
      recLock('SUB',.F.)
   endif   
   SUB->UB_QUANT  := nQuant
   SUB->UB_QTSOL  := nQuant
   SUB->UB_VRUNIT := nVlrUnit
   SUB->UB_VLRITEM:= nQuant * nVlrUnit
   msUnlock()
return
//************************************************
