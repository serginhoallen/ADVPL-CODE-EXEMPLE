//{IX} ================================================================================
//{IX} 000005 = user function fcriarsp(cUANUM)  
//{IX} ================================================================================
#include 'protheus.ch'
#include 'topconn.ch'
//***********************************************************
//      Machado - Leef - 12/06/23
//***********************************************************
user function FCA003A(cUANUM, cUBPRODUTO)  // metodo CreatedGroupedCancellation - Cancelamento do pedido
   // Acionado por botao na T5
   local aToken    := u_TokenFid()
   local cUrl      := ''
   local cPath     := ''
   local cQry      := ""
   local nItem     := 0
   local aArea     := getarea()
   local lResp     := .f.
   private aHeader := {}
   private oresult
   private oRest
   private cFilSUB:=xfilial("SUB")
   private cFilSUA:=xfilial("SUA")
   private cFilSA1:=xfilial("SA1")
   private cFilSA3:=xfilial("SA3")
   private cFilSB1:=xfilial("SB1")
   default cUBPRODUTO:=""
   //-----------------------------
   // forca atualizacao de status primeiro.
   U_FCA002(cUANUM) 
   dbselectarea("SUA")
   dbsetorder(1)
   dbseek(cFilSUA+cUANUM)
   if !(SUA->UA_STATINT$"001,003,004,005,901,999")
      if !isblind()
         msgalert("Status atual improprio para candelamento"+chr(13)+chr(10)+"so pode cancelar 001,003,004,005,901 ou 999  ", "Status Atual "+SUA->UA_STATINT)
      endif   
      restarea(aArea)
      return -1
   endif
   //---------------------
   // Envio de cancelamento de pedido para 001,003,004,005,901,999
   // aguarda lib, lib, nota nao env, canc nao conf e rejeitado
   cqry:="SELECT UB_NUM, UB_PRODUTO, UB.R_E_C_N_O_ AS UBREC, B1_CODGTIN FROM "+retsqlname("SUB")+" UB"
   cqry+=" INNER JOIN "+retsqlname("SB1")+" B1 ON (UB_FILIAL=B1_FILIAL AND UB_PRODUTO=B1_COD AND B1.D_E_L_E_T_<>'*')"
   cqry+=" WHERE UB_FILIAL='"+cFilSUB+"' AND UB_NUM='"+cUANUM+"' AND UB.D_E_L_E_T_<>'*'"
   if !empty(cubproduto)
      cqry+=" AND UB_PRODUTO='"+cubproduto+"'"
   endif
   cqry+=" ORDER BY UB_PRODUTO"
   tcquery cqry new alias "XSUB"
   dbgotop()
   if eof()
      dbclosearea()
      restarea(aArea)
      return -1
   endif
   //-----------------------------
   if aToken[1]
      cUrl  := supergetMv('LF_URLFUN',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFUN',,'/graphql')
      aAdd(aHeader,'Content-Type: application/json')
      aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
      //
      cPostQry := ''
      cPostQry := '{"query":"'
      cPostQry += '  mutation createGroupedCancellation{ '
      cPostQry += '  createGroupedCancellation( '
      cPostQry += '    id: '+alltrim(sua->ua_pedint)
      cPostQry += '    products: ['
      dbselectarea("XSUB")
      dbgotop()
      do while !eof()
         cPostQry += '{ ean:\"'+ALLTRIM(xsub->b1_codgtin)+'\" }'
         dbskip()
      enddo   
      cPostQry += ' ] ) { id status } } " }' 
      memowrit("c:\temp\createGroupedCancellation.txt", cPostQry)
      oRest := fwRest():new(cUrl)
      oRest:setPath(cPath)
      oRest:setPostParams(cPostQry)
      lPost   := oRest:post(aHeader)
      cResult := oRest:getResult()
      oResult := jsonObject():new()
      oResult:fromJson(cResult)
      memowrite("c:\temp\createGroupedCancellationRetorno.txt", cResult)
      if lPost
         if "errors"$cResult
            if !isblind()
               alert("Cancelamento de pedido enviado")
            endif
         elseif "data"$cResult
            //----------------------------------------
            //atualiza status dos itens da cotacao
            dbselectarea("XSUB")
            dbgotop()
            do while !eof()
               dbselectarea("SUB")
               dbgoto(xsub->ubrec)
               reclock("SUB", .f.)
               sub->ub_statint:='901'
               sub->ub_timeint:= dtos(date())+" "+time()
               sub->ub_msgint := oResult["data"]["createGroupedCancellation"]["status"]                       
               MsUnlock()
               dbselectarea("XSUB")
               dbskip()
            enddo  
            //----------------------------------------
            //verifica se ainda tem itens respondidos
            dbselectarea("SUB")
            dbsetorder(1)
            dbseek(cFilSUB+cUAMNUM)
            do while !eof() .and. sub->ub_num=cUANUM
               if sub->ub_statint$'001/003/004'
                  lResp:=.t.
               endif
               dbskip()
            enddo   
            //----------------------------------------
            //atualiza o cabecario
            DbSelectArea("SUA")
            dbsetorder(1)
            dbseek(cFilSUA+cUANUM)
            reclock("SUA", .f.)
            SUA->UA_STATINT:= '901'
            SUA->UA_MSGINT := 'Canc Pedid Enviado'
            SUA->UA_TIMEINT:= dtos(date())+time()
            MsUnlock()
            //----------------------------------------
         endif
         if !isblind()
            alert("Cancelamento de pedido enviado")
         endif
      else
         nItem:=-1
         alert("ERRO COMUNICACAO - Nao consegui cancelar o pedido")
         u_lfconout(replicate("-",80))
         u_lfconout("COTACAO "+zz5->zz5_ubnum+" ERRO POST PRPED")
         u_lfconout(oRest:getLastError())
         u_lfconout(cResult)
         u_lfconout(replicate("-",80))
      endif
      //
      dbSelectArea('XSUB')
      dbclosearea()      
   else
      alert("ERRO TOKEN FUNCIONAL")
      u_lfconout(replicate("-",80))
      u_lfconout("COTACAO "+cUANUM+" ERRO TOKEN")
      u_lfconout(replicate("-",80))      
   endif
   restarea(aArea)
return nItem
//******************************************************************
