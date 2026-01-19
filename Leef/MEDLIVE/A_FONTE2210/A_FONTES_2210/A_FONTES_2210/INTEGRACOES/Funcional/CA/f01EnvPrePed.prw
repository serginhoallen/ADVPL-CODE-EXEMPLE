//{IX} ================================================================================
//{IX} 000005 = user function fcriarsp(cUANUM)  
//{IX} ================================================================================
#include 'protheus.ch'
#include 'topconn.ch'
//***********************************************************
//      Machado - Leef - 12/06/23
//***********************************************************
user function FCA001(cUANUM)  // metodo createGroupedOrder, envia pre pedido para funcional
   // Acionado por botao na T5
   local aToken    := u_TokenFid()
   local cUrl      := ''
   local cPath     := ''
   local cQry      := ""
   local nItem     := 0
   local aArea     := getarea()
   local lChamaLib := .f.
   private aHeader := {}
   private oresult
   private oRest
   private cFilSUB:=xfilial("SUB")
   private cFilSUA:=xfilial("SUA")
   private cFilSA1:=xfilial("SA1")
   private cFilSA3:=xfilial("SA3")
   private cFilSB1:=xfilial("SB1")
   //---------------------
   dbselectarea("SUA")
   dbsetorder(1)
   dbseek(cFilSUA+cUANUM)
   IF SUA->UA_STATINT>'003' .and. SUA->UA_STATINT<'900'
      if !isblind()
         alert("A cotacao "+cUANUM+" ja foi respondida e liberada. Cancele a resposta primeiro.")
      endif
      restarea(aArea)
      return
   ENDIF
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(cFilSA1+sua->ua_cliente+sua->ua_loja)
   //---------------------
   if aToken[1]
      cUrl  := supergetMv('LF_URLFUN',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFUN',,'/graphql')
      aAdd(aHeader,'Content-Type: application/json')
      aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
      //
      cPostQry := ''
      cPostQry := '{"query":"'
      cPostQry += '  mutation createGroupedOrder{'
      cPostQry += '    createGroupedOrder('
      cPostQry += '      client_identification: \"'+alltrim(sa1->a1_cgc)+'\"'
      cPostQry += '      wholesaler: \"' + alltrim(sm0->m0_cgc) +'\"'
      cPostQry += '      client_code: \"' + sua->ua_num+'\"'
      cPostQry += '      commercial_condition: \"' + space(5)+'\"'
      cPostQry += '      products: ['
      //--------------------------------------------
      cQry:="SELECT UA_FILIAL, UA_NUM, UA_CLIENTE, UA_LOJA, UB_PRODUTO, UB_QUANT, UB_DESC, B1_CODGTIN, UA_LABINT, B1_QE"
      cQry+=" FROM "+RetSqlName("SUA")+" UA"
      cQry+=" INNER JOIN "+RetSqlName("SUB")+" UB ON (UA_FILIAL=UB_FILIAL AND UA_NUM=UB_NUM AND UB.D_E_L_E_T_<>'*')"
      cQry+=" INNER JOIN "+RetSqlName("SB1")+" B1 ON (UB_FILIAL=B1_FILIAL AND UB_PRODUTO=B1_COD AND B1.D_E_L_E_T_<>'*')"
      cQry+=" WHERE UA_FILIAL='"+cFilSUA+"' AND UA_NUM='"+cUANUM+"' AND UA.D_E_L_E_T_<>'*'"// AND UA_STATINT=''"
      cQry+=" ORDER BY UB_ITEM"
      TCQUERY cQry NEW ALIAS "XSUA"
      //--------------------------------------------
      dbSelectArea('XSUA')
      dbgotop()
      while !XSUA->(eof())
         cPostQry += '  {'
         cPostQry += '    ean: \"' + allTrim(XSUA->B1_CODGTIN) + '\"'
         //cPostQry += '    industry_abbreviation: \"' + alltrim(SUA->UA_LABINT) + '\"'
         cPostQry += '    industry_abbreviation: \"' + XSUA->UA_LABINT + '\"'
         cPostQry += '    ordered_quantity: ' + cValToChar(XSUA->UB_QUANT/ XSUA->B1_QE)
         cPostQry += '    wholesaler_discount: ' + cValToChar(XSUA->UB_DESC)
         cPostQry += '  }'
         nitem:=nitem+1
         dbSelectArea('XSUA')
         dbSkip()
      enddo
      cPostQry += ' ]'  // products
      cPostQry += ' )'  // createGroupedOrder
      cPostQry += ' { '
      cPostQry += '  id '
      cPostQry += '  grouped_order_code '
      cPostQry += '  client_identification '
      cPostQry += '  wholesaler '
      cPostQry += '  client_code '
      cPostQry += '  commercial_condition '
      cPostQry += '  status '
      cPostQry += '  total_products '
      cPostQry += ' }'  // retornos
      cPostQry += ' }"' // mutation
      cPostQry += ' }'  // query
      memowrit("c:\temp\createGroupedOrder.txt", cPostQry)
      IF nItem==0
         dbSelectArea('XSUA')
         dbclosearea() 
         restarea(aArea)
         return nItem
      endif   
      oRest := fwRest():new(cUrl)
      oRest:setPath(cPath)
      oRest:setPostParams(cPostQry)
      lPost   := oRest:post(aHeader)
      cResult := oRest:getResult()
      oResult := jsonObject():new()
      oResult:fromJson(cResult)
      memowrite("c:\temp\createGroupedOrderRetorno.txt", cResult)
      if lPost
         if type('oResult["data"]["createGroupedOrder"]["grouped_order_code"]') == 'N'
            //----------------------------------------
            DbSelectArea("SUA")
            dbsetorder(1)
            dbseek(cFilSUA+cUANUM)
            reclock("SUA", .f.)
            SUA->UA_PEDINT := ALLTRIM(str(oResult["data"]["createGroupedOrder"]["grouped_order_code"]))
            SUA->UA_TIMEINT:= dtos(date())+" "+time()
            SUA->UA_MSGINT := oResult["data"]["createGroupedOrder"]["status"]
            SUA->UA_STATINT:='001'
            MsUnlock()
            if oResult["data"]["createGroupedOrder"]["status"]=='AWAITING_ORDER_INVOICE'
               //ja entrou liberada
               lChamaLib:=.t.
            endif            
            //----------------------------------------
            DbSelectArea("SUB")
            dbsetorder(1)
            dbseek(cFilSUB+cUANUM)
            do while !eof() .and. cUANUM==sub->ub_num
               reclock("SUB", .f.)
               sub->ub_statint:= '001'
               sub->ub_timeint:= dtos(date())+" "+time()
               sub->ub_msgint := 'Enviado, aguarda liberacao.'
               msunlock()
               dbskip()
            enddo
            //----------------------------------------
         endif
      else
         nItem:=-1
         alert("ERRO COMUNICACAO - Nao consegui enviar pre pedido")
         u_lfconout(replicate("-",80))
         u_lfconout("COTACAO "+zz5->zz5_ubnum+" ERRO POST PRPED")
         u_lfconout(oRest:getLastError())
         u_lfconout(cResult)
         u_lfconout(replicate("-",80))
      endif
      //
      dbSelectArea('XSUA')
      dbclosearea()      
   else
      alert("ERRO TOKEN FUNCIONAL")
      u_lfconout(replicate("-",80))
      u_lfconout("COTACAO "+cUANUM+" ERRO TOKEN")
      u_lfconout(replicate("-",80))      
   endif
   restarea(aArea)
   if lChamaLib
      // foi liberado na inclusao, chamo a rotina de liberacao para atualizar os status.
      u_FCA002(sua->ua_num)
   endif
return nItem
//******************************************************************
