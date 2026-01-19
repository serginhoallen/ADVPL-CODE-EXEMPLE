//{IX} ================================================================================
//{IX} 000011 = user function FCA002S(aParam) // chamada por schedule.
//{IX} 000021 = user function FCA002(cUANUM)  // metodo groupedOrder para localizar os pedidos liberados
//{IX} ================================================================================
#include 'protheus.ch'
#include 'topconn.ch'
//***********************************************************
// Machado - Leef - 12/06/23
// obtem liberações/criticas para pedidos FUNCIONAL modalidade 'CA'
//***********************************************************
user function FCA002S(aParam) // chamada por schedule.
   local cLock:="FCA002S"
   private cAcesso  := ''
   default aParam := {'01','0101'}
   If !LockByName(cLock,.F.,.F.)  // machado 16/07/23	
      u_lfconout(cLock+" ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
	   return .t.
	endif
   RpcSetType(3)
   if rpcSetEnv(aParam[1],aParam[2])
      u_lfconout("INICIO")
      u_FCA002()
      rpcClearEnv()
      u_lfconout("--FIM--")
   endif
   UnLockByName(cLock, .F., .F.)// machado 16/07/23   
return
//***************************************
user function FCA002(cUANUM)  // metodo groupedOrder para localizar os pedidos liberados
   // pode ser disparado via menu
   local aToken    := u_TokenFid()
   local cUrl      := ''
   local cPath     := ''
   local nLibs     := 0
   local cFilSUB   := xFilial("SUB")
   local cFilSUA   := xFilial("SUA")
   local cFilSB1   := xFilial("SB1")
   LOCAL aF002     := getarea()
   local cQry      := ""
   local cStatus   := ""
   local cMsgCod   := ""
   local cMsgInt   := ""
   local aOrdPrds  := {}
   local aOrdCanc  := {}
   local nn        := 0
   local aCodMl    := {}
   local nCodML    := 0
   default cUANUM  := ""
   private aHeader := {}
   /*
   if !isblind()
      if !empty(cUANUM)
         DBSELECTAREA( "SUA" )
         dbsetorder(1)
         dbseek(cFilSUA+cUANUM)
         if sua->ua_statint>'004'
            alert("cotacao ja tem itens faturados, nao pode ser atualizada")
            restarea(aF002)
            return
         endif
         if !(sua->ua_statint$'001/003')
            lforcaAtu:=MSGYESNO( 'Cotacao Nao Aguarda Aprovacao', 'Forcar Atualizacao ?')
         endif
      endif
   endif      
   */
   if aToken[1]
      cqry:="SELECT UA_FILIAL, UA_NUM, UA_PEDINT, UA_LABINT"
      cqry+=" FROM "+retsqlname("SUA")+" UA"
      cqry+=" WHERE UA_FILIAL='"+cFilSUA+"' AND UA.D_E_L_E_T_<>'*'"
      cqry+=" AND UA_MODINT='CA'"
      cqry+=" AND UA_LABINT IN ('ABT','SAN')"
      if isblind()
         cqry+=" AND UA_STATINT IN ('001','003','006','901')"  // AGUARDA LIB, CONF NOTA E CONF CANC
      endif   
      if !empty(cUANUM)
         cqry+=" AND UA_NUM='"+cUANUM+"'"
      endif
      cqry+=" ORDER BY UA_NUM"
      //
      tcquery cqry new alias "XSUA"
      dbGoTop()
      if XSUA->(eof())
         nLibs:=-1
      else
         cUrl  := supergetMv('LF_URLFUN',,'https://gateway-homologa.fidelize.com.br')
         cPath := supergetMv('LF_PATFUN',,'/graphql')
         aAdd(aHeader,'Content-Type: application/json')
         aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
         while !XSUA->(eof())
            cPostQry := '{"query":"'
            cPostQry += 'query groupedOrder{ '
            cPostQry += 'groupedOrder( '
            cPostQry += 'id: '+xsua->ua_pedint
            cPostQry += ') { '
            cPostQry += 'id '
            cPostQry += 'client_identification '
            cPostQry += 'wholesaler '
            cPostQry += 'client_code '
            cPostQry += '  commercial_condition '
            cPostQry += '  status '
            cPostQry += '  total_products '
            cPostQry += ' products '
            cPostQry += ' { '
            cPostQry += '   ean '
            cPostQry += '   ordered_quantity '
            cPostQry += '   wholesaler_discount '
            cPostQry += '   order_discount '
            cPostQry += '   unit_net_price '
            cPostQry += '   industry_order_code '
            cPostQry += '   product_reason '
            cPostQry += '   industry_abbreviation '
            cPostQry += '   product_reason_detail '
            cPostQry += ' } '
            cPostQry += 'responses { '
            cPostQry += ' status '
            cPostQry += ' processed_at '
            cPostQry += ' order_motive '
            cPostQry += ' total_value '
            cPostQry += ' discount_value '
            cPostQry += ' products { '
            cPostQry += '   ean '
            cPostQry += '   response_quantity '
            cPostQry += '   percent_discount '
            cPostQry += '   unit_discount_price '
            cPostQry += '   unit_net_price '
            cPostQry += '   product_status '
            cPostQry += '   product_reason '
            cPostQry += '   monitored '
            cPostQry += '   wholesaler_reason '
            cPostQry += '   importation_outcome '
            cPostQry += ' } '
            cPostQry += '} '
            cPostQry += ' invoices { '
            cPostQry += '   processed_at '
            cPostQry += '   status '
            cPostQry += '   issue_date '
            cPostQry += '   number '
            cPostQry += '   danfe '
            cPostQry += '   value '
            cPostQry += '   discount_value '
            cPostQry += '   products_total_value '
            cPostQry += ' products { '
            cPostQry += '   product_status '
            cPostQry += '   ean '
            cPostQry += '   invoice_item_id '
            cPostQry += '   invoice_quantity '
            cPostQry += '   percent_discount '
            cPostQry += '   reimbursement_value '
            cPostQry += '   importation_outcome '
            cPostQry += '   batches { '
            cPostQry += '     quantity '
            cPostQry += '     identification '
            cPostQry += '     due_date '
            cPostQry += '   } '
            cPostQry += ' } '
            cPostQry += ' } '
            cPostQry += ' cancellations { '
            cPostQry += '   status '
            cPostQry += '   products { '
            cPostQry += '     ean '
            cPostQry += '     status '
            cPostQry += '     importation_outcome '
            cPostQry += '   } '
            cPostQry += ' } '
            cPostQry += '} '
            cPostQry += '} '
            cPostQry += ' " } '
            //--------------
            memowrit("c:\temp\GroupedOrder.txt", cPostQry)
            oRest := fwRest():new(cUrl)
            oRest:setPath(cPath)
            oRest:setPostParams(cPostQry)
            lPost   := oRest:post(aHeader)
            cResult := oRest:getResult()
            oResult := jsonObject():new()
            oResult:fromJson(cResult)
            memowrit("c:\temp\GroupedOrderRetorno.txt", cResult)
            if lPost
               if type('oResult["data"]["groupedOrder"]["status"]') <> 'U'
                  aOrdPrds:=oResult["data"]["groupedOrder"]["products"]
                  aOrdCanc:={}
                  if type('oResult["data"]["groupedOrder"]["cancellations"][1]["products"]') <> 'U'
                     aOrdCanc:=oResult["data"]["groupedOrder"]["cancellations"][1]["products"]
                  endif
                  cStatus:=alltrim(oResult['data']['groupedOrder']['status'])
                  cMsgInt:=""
                  cMsgCod:=""
                  cUASTATINT:=""
                  cUABIOCONF:=""
                  if     cStatus=='AWAITING PROCESSING'
                     cMsgInt:="Aguardando processamento"
                     cMsgCod:="C00"
                  elseif cStatus=='PROCESSING'
                     cMsgInt:="Processando"
                     cMsgCod:="C01"
                  elseif cStatus=='PROCESSED'
                     cMsgInt:="Processado"
                     cMsgCod:="C02"
                  elseif cStatus=='AWAITING_ORDER_RESPONSE'
                     cMsgInt:="Aguardando o Retorno do pedido"
                     cMsgCod:="C03"
                  elseif cStatus=='AWAITING_ORDER_INVOICE'
                     cMsgInt:="Aguardando a nota do pedido"
                     cMsgCod:="C04"
                     cUASTATINT:="004"
                     cUABIOCONF:=dtos(date())+time()
                  elseif cStatus=='INVOICE_RECEIVED'
                     cMsgInt:="Nota recebida"
                     cMsgCod:="C05"
                     cUASTATINT:="007"
                  elseif cStatus=='AWAITING_CANCELLATION_PROCESSING'
                     cMsgInt:="Aguardando processamento do cancelamento"
                     cMsgCod:="C06"
                  elseif cStatus=='PROCESSING_CANCELLATION'
                     cMsgInt:="Cancelamento sendo processado"
                     cMsgCod:="C07"
                  elseif cStatus=='CANCELLED'
                     cMsgInt:="Pedido cancelado"
                     cMsgCod:="C08"
                     cUASTATINT:="902"
                  elseif cStatus=='REJECTED'
                     cMsgInt:="Pedido rejeitado"
                     cMsgCod:="C09"
                     cUASTATINT:="999"
                  endif
                  DbSelectArea("SUA")
                  DbSetOrder(1)  // filial+num
                  if dbseek(cFilSUA+XSUA->UA_NUM)
                     if SUA->UA_STATINT<>cUASTATINT
                        reclock("SUA",.f.)
                        SUA->UA_BIOCONF:=cUABIOCONF
                        SUA->UA_STATINT:=cUASTATINT
                        SUA->UA_MSGINT :=cMsgInt
                        SUA->UA_TIMEINT:=dtos(date())+" "+time()
                        MsUnlock()
                        IF cUASTATINT=="004"
                           nLibs:=nLibs+1
                        ENDIF   
                     endif   
                     //-----------------------------
                     for nn:=1 to len(aOrdPrds)
                        cMsgInt:=""
                        jItem:=aOrdPrds[nn]
                        if type("jItem['product_reason']")<>"U"
                           cMsgInt:=aOrdPrds[nn]['product_reason']
                        endif
                        lAceito:=.f.
                        if cMsgInt=='AWAITING_PROCESSING'
                           cMsgInt:="Aguardando processamento"
                           cMsgCod:="I01"
                           lAceito:=.T.
                        elseif cMsgInt=='ORDER_CREATED_ON_INDUSTRY_OL_PORTAL'
                           cMsgInt:="Pedido criado no portal da Industria"
                           cMsgCod:="I02"
                           lAceito:=.T.
                        elseif cMsgInt=='NO_RESPONSE_FROM_INDUSTRY_OL_PORTAL'
                           cMsgInt:="Sem resposta no portal da Industria"
                           cMsgCod:="I03"
                        elseif cMsgInt=='PRODUCT_DOES_NOT_BELONG_TO_OL_FIDELIZE'
                           cMsgInt:="Produto nao existe na OL Funcional"
                           cMsgCod:="I04"
                        elseif cMsgInt=='PRODUCT_DOES_NOT_BELONG_TO_SELECTED_INDUSTRY'
                           cMsgInt:="Produto nao existe na Industria selecionada"
                           cMsgCod:="I05"
                        elseif cMsgInt=='PRODUCT_NOT_RELEASED_ON_COMMERCIAL_CONDITION'
                           cMsgInt:="Produto nao existe na condicao comercial"
                           cMsgCod:="I06"
                        elseif cMsgInt=='COMMERCIAL_POLICIES_NOT_AVAILABLE_FOR_ORDER_CONDITIONS'
                           cMsgInt:="Política comercial nao disponível para a condicao"
                           cMsgCod:="I07"
                        elseif cMsgInt=='COMMERCIAL_POLICIES_NOT_FOUND_FOR_PRODUCT_ON_INDUSTRY_OL_PORTAL'
                           cMsgInt:="Nenhuma politica comercial encontrada para o produto"
                           cMsgCod:="I08"
                        elseif cMsgInt=='WHOLESALER_DISCOUNT_REQUIRED'
                           cMsgInt:="Desconto requerido"
                           cMsgCod:="I09"
                        elseif cMsgInt=='WHOLESALER_DISCOUNT_OUT_OF_RANGE'
                           cMsgInt:="Desconto fora de alcance"
                           cMsgCod:="I10"
                        elseif cMsgInt=='PRODUCT_DISABLED_ON_INDUSTRY_OL_PORTAL'
                           cMsgInt:="Produto desabilitado no portal da Industria"
                           cMsgCod:="I11"
                        elseif cMsgInt=='CLIENT_NOT_FOUND_ON_INDUSTRY_OL_PORTAL'
                           cMsgInt:="Cliente nao encontrado no portal da Industri"
                           cMsgCod:="I12"
                        elseif cMsgInt=='WHOLESALER_BRANCH_NOT_AVAILABLE_FOR_ORDER_CONDITIONS'
                           cMsgInt:="Nenhuma cond. comercial liberada p/a filial do distribuidor"
                           cMsgCod:="I13"
                        elseif cMsgInt=='WHOLESALER_BRANCH_NOT_ALLOWED_TO_INDUSTRY'
                           cMsgInt:="Filial nao existe na industria"
                           cMsgCod:="I14"
                        elseif cMsgInt=='PRODUCTS_NOT_AVAILABLES'
                           cMsgInt:="Produto nao disponivel"
                           cMsgCod:="I15"
                        elseif cMsgInt=='ERROR_ADDING_PRODUCT_TO_ORDER'
                           cMsgInt:="Erro ao adicionar produto no pedido"
                           cMsgCod:="I16"
                        elseif cMsgInt=='ERROR_SENDING_ORDER'
                           cMsgInt:="Erro ao enviar pedido"
                           cMsgCod:="I17"
                        elseif cMsgInt=='DISCOUNT_OUT_OF_PERMITED_RANGE'
                           cMsgInt:="Desconto fora do permitido"
                           cMsgCod:="I18"
                        elseif cMsgInt=='DUPLICATE_ORDER_ON_INDUSTRY_OL_PORTAL'
                           cMsgInt:="Pedido duplicado"
                           cMsgCod:="I19"
                           lAceito:=.T.
                        else
                           cMsgInt:="Status Não Identificado "+cMsgInt
                           cMsgCod:="I99"
                        endif
                        //--------------
                        dbselectarea("SB1")
                        dbsetorder(17) // filial+codgtin
                        DBSEEK(cfilSB1+jItem['ean'])
                        //---------------------------------------------------------------------------------
                        // tratamento para quando tiver mais de um codigo com mesmo GTIN - Machado 03/10/23
                        aCodMl:={}
                        nCodML:=0
                        do while !eof() .and. alltrim(sb1->b1_codgtin)== alltrim(jItem['ean'])
                           aadd(aCodML, sb1->b1_cod)
                           dbskip()
                        enddo
                        for nCodMl:=1 to len(aCodMl)
                           dbselectarea("SUB")
                           dbsetorder(7)  // filial+num+produto
                           if dbseek(cFilSUB+sua->ua_num+aCodMl[nCodMl])
                              dbselectarea("SB1")
                              dbsetorder(1) 
                              DBSEEK(cfilSB1+sub->ub_produto) 
                              exit
                           endif
                        next
                        //---------------------------------------------------------------------------------
                        // para calculo do lucro chamo a rotina FM904TMK já implementada
                        if cMsgCod=='I02'
                           pCCli     := sa1->a1_cod
                           pCLoj     := sa1->A1_LOJA
                           pProd     := sb1->b1_cod
                           nbPrUniVen:= aOrdPrds[nn]['unit_net_price']
                           nbPrUniVen:= nbPrUniVen/sb1->b1_qe
                           nbQuantid := sub->UB_QUANT
                           cTES   := MaTesInt( 2, "01", pCCli, pCLoj, "C", pProd )
                           nBLucro:= U_FB904TMK( "FB501TMK", "1", 1, pProd, nBPrUniVen, nBQuantid, cTES, dDataBase, pCCli, pCLoj )
                        endif
                        dbselectarea("SUB")
                        MsUnlock()
                        DBORDERNICKNAME("PRODUTO")
                        dbseek(cFilSUB+sua->ua_num+sb1->b1_cod)
                        if reclock("SUB", .f.)
                           lapagar:=.f.
                           if len(aOrdCanc)>0
                              for nCodMl:=1 to len(aOrdCanc)
                                  if alltrim(sb1->b1_codgtin)==aOrdCanc[nCodMl]["ean"]
                                     if aOrdCanc[nCodMl]["importation_outcome"]=="Cancelamento parcial realizado com sucesso"
                                        lApagar:=.t.
                                        exit
                                     ENDIF   
                                  endif   
                              next
                           endif
                           if lApagar
                              dbdelete()
                           elseIF empty(SUA->UA_STATINT)
                              sub->ub_statint:= ""
                              sub->ub_msgint := sua->ua_msgint
                              sub->ub_bioconf:= ""
                           ELSE
                              if lAceito
                                 sub->ub_statint:=sua->ua_statint
                              else
                                 sub->ub_statint:=''  //produto nao foi aceito pelo portal
                              endif   
                              sub->ub_msgint := cMsgInt
                              sub->ub_timeint:= dtos(date())+" "+time()
                              if cMsgCod=='I02'
                                 sub->ub_bioconf:= dtos(date())+time()
                                 sub->ub_VRUNIT := nbPrUniVen
                                 sub->ub_vlritem:= nbPrUniVen*sub->UB_QUANT
                                 sub->ub_mplucro:= nBLucro
                              ENDIF   
                           endif
                           MsUnlock()
                        else
                           if !isblind()
                              alert("não foi possivel atualizar SUB")
                           endif   
                        endif   
                     next
                  endif
               endif
            else
               if !isblind()
                  msgalert(oRest:getLastError(), "ERRO")
                  msgalert(cResult, "ERRO")
               endif
               u_lfconout('ERRO POST')
               u_lfconout(oRest:getLastError())
               u_lfconout(cResult)
            endif
            dbSelectArea("XSUA")
            dbSkip()
         enddo
      endif
      dbSelectArea("XSUA")
      dbCloseArea()
      if !IsBlind()
         //if nLibs>=0
         //   Alert(str(nLibs,3,0)+" Cotacoes Liberadas")
         //else
         //   alert("Nenhuma cotacao esta aguardando liberacao")
         //endif
      endif
   else
      u_lfconout('ERRO TOKEN na baixa de liberacões')
      if !IsBlind()
         Alert('ERRO TOKEN na baixa de liberacões')
      endif
   endif
   restarea(aF002)
return
//****************************************************************
