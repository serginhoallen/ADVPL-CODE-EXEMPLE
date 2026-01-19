//{IX} ================================================================================
//{IX} 000005 = user function fcriarsp(cUANUM)  // metodo createResponse, envia notificacao de pedido aceito
//{IX} ================================================================================
#include 'protheus.ch'
#include 'topconn.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
user function fcriarsp(cUANUM)  // metodo createResponse, envia notificacao de pedido aceito
   // Acionado por botao na T5
   local aToken    := u_TokenFid()
   local cUrl      := ''
   local cPath     := ''
   local cQry      := ""
   local nItem     := 0
   local aArea     := getarea()
   private aHeader := {}
   private oresult
   private oRest
   private cFilZZ5:=xfilial("ZZ5")
   private cFilZZ6:=xfilial("ZZ6")
   private cFilSUB:=xfilial("SUB")
   private cFilSUA:=xfilial("SUA")
   if aToken[1]
      cUrl  := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFID',,'/graphql')
      aAdd(aHeader,'Content-Type: application/json')
      aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
      //
      dbselectarea("ZZ5")
      dbsetorder(2)  // filial+ubnum
      dbseek(cFilZZ5+cUANUM)
      //
      cInd     := ZZ5->ZZ5_INDCOD
      nOrder   := ZZ5->ZZ5_ORDER
      cCNPJ    := ZZ5->ZZ5_CNPJML
      cId      := ZZ5->ZZ5_ID
      cPostQry := ''
      cPostQry := '{"query":"'
      cPostQry += ' mutation createResponse'
      cPostQry += ' {'
      cPostQry += ' createResponse'
      cPostQry += ' ('
      cPostQry += ' industry_code: \"' + alltrim(cInd) + '\"'
      cPostQry += ' order_code: ' + cValToChar(nOrder)
      cPostQry += ' wholesaler_code: \"' + cCNPJ +'\"'
      cPostQry += ' processed_at: \"' + strTran(fwTimeStamp(3),'T',' ') + '\"'
      cPostQry += ' products:'
      cPostQry += ' ['
      //--------------------------------------------
      cQry:="SELECT ZZ6_EAN, ZZ6_MONIT, UB_QUANT, ZZ6_VBRUTO, ZZ6_DESCON, ZZ6_VUNIT, UB_VRUNIT, UB_VLRITEM, UB_COTCLI, UB_PRDCLI, ZZ6_INDCON "
      cQry+=" FROM "+RetSqlName("ZZ6")+" Z6"
      cQry+=" INNER JOIN "+RetSqlName("SUB")+" UB ON (ZZ6_FILIAL=UB_FILIAL AND ZZ6_ID=UB_COTCLI AND ZZ6_PRODUT=UB_PRODUTO AND UB.D_E_L_E_T_<>'*')"
      cQry+=" WHERE ZZ6_FILIAL='"+cFilZZ6+"' AND ZZ6_ID='"+CID+"' AND Z6.D_E_L_E_T_<>'*'"
      TCQUERY cQry NEW ALIAS "XZZ6"
      //--------------------------------------------
      dbSelectArea('XZZ6')
      dbgotop()
      nItem := 0
      while !XZZ6->(eof())
         nItem++
         cEan   := XZZ6->ZZ6_EAN
         cMonit := iif(XZZ6->ZZ6_MONIT = '1','true','false')
         if nItem > 1
            cPostQry += ','
         endif
         cPostQry += '  {'
         cPostQry += '    ean: \"' + allTrim(cEan) + '\"'
         cPostQry += '    industry_consideration: \"' + XZZ6->ZZ6_INDCON + '\"'
         cPostQry += '    monitored: ' + cMonit
         cPostQry += '    response_amount: ' + cValToChar(XZZ6->UB_QUANT)
         cPostQry += '    unit_discount_percentage: ' + cValToChar(XZZ6->ZZ6_DESCON)
         cPostQry += '    unit_discount_value: ' + cValToChar((XZZ6->UB_VRUNIT*XZZ6->ZZ6_DESCON)/100)
         cPostQry += '    unit_net_value: ' + cValToChar(XZZ6->UB_VRUNIT)
         cPostQry += '  }'
         dbSelectArea('XZZ6')
         dbSkip()
      enddo
      cPostQry += ' ]'
      cPostQry += ' )'
      cPostQry += ' {'
      cPostQry += '   id'
      cPostQry += '   order_code'
      cPostQry += '   content'
      cPostQry += ' }'
      cPostQry += ' }"'
      cPostQry += ' }'
      memowrit("c:\temp\CreateResponse.txt", cPostQry)
      IF nItem==0
         dbSelectArea('XZZ6')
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
      memowrite("c:\temp\CreateResponseRetorno.txt", cResult)
      if lPost
         if type('oResult["data"]["createResponse"]["order_code"]') == 'N'
            dbselectarea("ZZ5")
            dbsetorder(2)  // filial+ubnum
            dbseek(cFilZZ5+cUANUM)
            recLock('ZZ5',.F.)
            ZZ5->ZZ5_STATUS := 'RESPO'
            zz5->ZZ5_TIMERE := dtos(date())+" "+time()
            msUnlock()
            //----------------------------------------
            DbSelectArea("SUA")
            dbsetorder(1)
            dbseek(cFilSUA+cUANUM)
            reclock("SUA", .f.)
            SUA->UA_STATINT:=ZZ5->ZZ5_INDCOD
            MsUnlock()
            //----------------------------------------
            dbselectarea("SUB")
            DBORDERNICKNAME("COTCLI")  // filial+cotcli+prdcli
            dbSelectArea('XZZ6')
            dbgotop()
            do while !XZZ6->(eof())
               dbselectarea("SUB")
               if dbseek(cFilSUB+xzz6->ub_cotcli+xzz6->ub_prdcli)
                  reclock("SUB", .f.)
                  sub->ub_statint:=ZZ5->ZZ5_INDCOD
                  MsUnlock()
               endif
               dbSelectArea('XZZ6')
               dbskip()
            enddo
         endif
      else
         nItem:=-1
         alert("ERRO COMUNICACAO - Nao consegui responder a cotacao")
         u_lfconout(replicate("-",80))
         u_lfconout("COTACAO "+zz5->zz5_ubnum+" ERRO POST resposta")
         u_lfconout(oRest:getLastError())
         u_lfconout(cResult)
         u_lfconout(replicate("-",80))
      endif
      //
      dbSelectArea('XZZ6')
      dbclosearea()      
   else
      alert("ERRO TOKEN - Nao consegui responder a cotacao")
      u_lfconout(replicate("-",80))
      u_lfconout("COTACAO "+zz5->zz5_ubnum+" ERRO TOKEN")
      u_lfconout(replicate("-",80))      
   endif
   restarea(aArea)
return nItem
//******************************************************************
