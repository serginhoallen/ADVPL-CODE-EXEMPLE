//{IX} ================================================================================
//{IX} 000015 = user function forderAt(cInd,nOrder) // consultar pedido individualmente e atualizar tabelas
//{IX} 000052 = static function orderAt(cInd,nOrder)
//{IX} ================================================================================
#include 'protheus.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
user function orderAt   // consultar pedido individualmente e atualizar tabelas - chamado pelo menu


return
//***********************************************************
user function forderAt(cInd,nOrder) // consultar pedido individualmente e atualizar tabelas
   local nPed      := 0
   local aPedidos  := {}
   local cToken    := ''
   local cErrorLog := ''
   local bErrorLog
   private aOrders  := orderAt(cInd,nOrder)
   if aOrders[1]
      aPedidos := aOrders[2]
      cToken   := aOrders[3]
      for nPed := 1 to len(aPedidos)
         cId    := padL(cValToChar(aPedidos[nPed]['id']),tamSx3('ZZ5_ID')[1],'0')
         nOrder := padL(cValToChar(aPedidos[nPed]['order_code']),tamSx3('ZZ5_ORDER')[1],'0')
         begin transaction
            bErrorLog := errorBlock({ |oError| cErrorLog := oError:description})
            begin sequence
               u_grvPedFid(aPedidos[nPed])
            end sequence
            if !empty(cErrorLog)
               disarmTransaction()
            else
               ///* SetOrderAsImported */
               u_importFid(cId,nOrder,aPedidos[nPed]['industry_code'],cToken)
            endif
         end transaction
      next nPed
   endif
return
///*/ {Protheus.doc} procOrder
//Funcao processa o metodo order para buscar um pedido especifico para importacao
//@type function
//@version 1.0
//@author Jan Ravier
//@since 19/07/2022
//@param cIndCod, character, Contem o codigo da industria
//@param nOrder, character, Contem o numero da ordem
///*/
static function orderAt(cInd,nOrder)
   local aRet        := {.T.,'',''}
   local aToken      := u_TokenFid() /* busco o token */
   local lPost       := .T.
   local cResult     := ''
   local cPostQry    := ''
   local cUrl        := ''
   local cPath       := ''
   private oRest
   private oResult
   private aHeader := {}
   private aOrders := {}
   if aToken[1]
      cUrl  := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFID',,'/graphql')
      aAdd(aHeader,'Content-Type: application/json')
      aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
      cPostQry := '{"query":"'
      cPostQry += '  query order'
      cPostQry += '    {'
      cPostQry += '      order'
      cPostQry += '        ('
      cPostQry += '          industry_code: \"' + cInd + '\"'
      cPostQry += '          order_code: ' + cValToChar(nOrder)
      cPostQry += '        )'
      cPostQry += '        {' /* retornos */
      cPostQry += '          id'
      cPostQry += '          status'
      cPostQry += '          order_code'
      cPostQry += '          industry_code'
      cPostQry += '          customer_code'
      cPostQry += '          customer_alternative_code'
      cPostQry += '          customer_email'
      cPostQry += '          distribution_center_code'
      cPostQry += '          wholesaler_branch_code'
      cPostQry += '          wholesaler_code'
      cPostQry += '          order_payment_term'
      cPostQry += '          scheduled_delivery_order'
      cPostQry += '          commercial_condition_code'
      cPostQry += '          customer_order_code'
      cPostQry += '          profit_share_margin'
      cPostQry += '          is_free_good_discount'
      cPostQry += '          recalculates_discount'
      cPostQry += '          customer_code_type'
      cPostQry += '          indicator'
      cPostQry += '          salesman_code'
      cPostQry += '          sends_either_value_or_discount'
      cPostQry += '          sends_only_discount'
      cPostQry += '          additional_information'
      cPostQry += '          products'
      cPostQry += '            {'
      cPostQry += '               ean'
      cPostQry += '               amount'
      cPostQry += '               discount_percentage'
      cPostQry += '               net_value'
      cPostQry += '               monitored'
      cPostQry += '               payment_term'
      cPostQry += '               gross_value'
      cPostQry += '            }' /* products */
      cPostQry += '        }' /* retornos */
      cPostQry += '    }"' /* query orders */
      cPostQry += '}'
      oRest := fwRest():new(cUrl)
      oRest:setPath(cPath)
      oRest:setPostParams(cPostQry)
      lPost   := oRest:post(aHeader)
      cResult := oRest:getResult()
      oResult := jsonObject():new()
      oResult:fromJson(cResult)
      if lPost
         if type('oResult["data"]["order"]') == 'J'
            aAdd(aOrders,oResult['data']['order'])
            aRet    := {.T.,aOrders,aToken[2]}
         endif
      else
         aRet := {.F.,oRest:getLastError()}
         conout(procname() + ' - ERRO POST')
         conout(procname() + ' - ' + oRest:getLastError())
         conout(procname() + ' - ' + cResult)
      endif
   endif
return aRet
