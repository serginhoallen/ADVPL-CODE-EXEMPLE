//{IX} ================================================================================
//{IX} 000005 = user function fcriarsp(cUANUM)  // metodo createResponse, envia notificacao de pedido aceito
//{IX} ================================================================================
#include 'protheus.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
user function fcriarsp(cUANUM)  // metodo createResponse, envia notificacao de pedido aceito
   // Acionado por botao na T1
   local aToken    := u_TokenFid()
   local cUrl      := ''
   local cPath     := ''
   private aHeader := {}
   private oContet
   private oresult
   private oRest
   private filzz5:=xfilial("ZZ5")
   private filzz6:=xfilial("ZZ6")
   if aToken[1]
      cUrl  := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFID',,'/graphql')
      aAdd(aHeader,'Content-Type: application/json')
      aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
      //
      dbselectarea("ZZ5")
      dbsetorder(2)  // filial+ubnum
      dbseek(filzz5+cUANUM)
      //
      cInd     := ZZ5->ZZ5_INDCOD
      nOrder   := ZZ5->ZZ5_ORDER
      cCNPJ    := ZZ5->ZZ5_CNPJML
      cId      := ZZ5->ZZ5_ID
      cPostQry := '{"query":"'
      cPostQry += '  mutation createResponse'
      cPostQry += '    {'
      cPostQry += '      createResponse'
      cPostQry += '        ('
      cPostQry += '          industry_code: \"' + alltrim(cInd) + '\"'
      cPostQry += '          order_code: ' + cValToChar(nOrder)
      cPostQry += '          wholesaler_code: \"' + cCNPJ +'\"'
      cPostQry += '          processed_at: \"' + strTran(fwTimeStamp(3),'T',' ') + '\"'
      cPostQry += '          products:'
      cPostQry += '            ['
      dbSelectArea('ZZ6')
      dbSetOrder(1)
      if dbSeek(filzz6 + cId)
         nItem := 0
         while !ZZ6->(eof()) .and. ZZ6->ZZ6_FILIAL + cValToChar(ZZ6->ZZ6_ID) == filzz6 + cId
            nItem++
            cEan   := ZZ6->ZZ6_EAN
            cMonit := iif(ZZ6->ZZ6_MONIT = '1','true','false')
            if nItem > 1
               cPostQry += '           ,'
            endif
            cPostQry += '            {'
            cPostQry += '              ean: \"' + allTrim(cEan) + '\"'
            cPostQry += '              industry_consideration: \"' + allTrim(cInd) + '\"'
            cPostQry += '              monitored: ' + cMonit
            cPostQry += '              response_amount: ' + cValToChar(1)
            cPostQry += '              unit_discount_percentage: ' + cValToChar(0)
            cPostQry += '              unit_discount_value: ' + cValToChar(0)
            cPostQry += '              unit_net_value: ' + cValToChar(100)
            cPostQry += '            }'
            dbSelectArea('ZZ6')
            dbSkip()
         enddo
      endif
      cPostQry += '            ]'
      cPostQry += '        )'
      cPostQry += '      {'
      cPostQry += '        order_code'
      cPostQry += '        content'
      cPostQry += '      }' /* retornos */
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
         if type('oResult["data"]["createResponse"]["content"]') <> 'U'
            oContent := jsonObject():new()
            oContent:fromJson(oResult['data']['createResponse']['content'])
         endif
         if type('oResult["data"]["createResponse"]["id"]') == 'N'
            if cId = padL(cValToChar(oResult["data"]["createResponse"]["id"]),tamSx3('ZZ5_ID')[1],'0')
               dbSelectArea('ZZ5')
               dbSetOrder(1)
               if dbSeek(xFilial('ZZ5') + cId)
                  recLock('ZZ5',.F.)
                  ZZ5->ZZ5_STATUS := 'RESPO'
                  zz5->ZZ5_TIMERE := dtos(date())+" "+time()
                  msUnlock()
               endif
            endif
         endif
      else
         alert("Erro no CreateResponse")
         conout(procname() + ' - ERRO POST')
         conout(procname() + ' - ' + oRest:getLastError())
         conout(procname() + ' - ' + cResult)
      endif
   endif
return
