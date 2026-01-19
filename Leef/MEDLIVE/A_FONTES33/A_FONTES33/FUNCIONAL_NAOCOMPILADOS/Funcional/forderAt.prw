//{IX} ================================================================================
//{IX} 000009 = User function orderAt  // atualiza status dos pedidos já baixados
//{IX} ================================================================================
#include 'protheus.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
user function forderAt(aParam) // chamada por schedule.
   private cAcesso  := ''
   default aParam := {'01','01'}
   RpcSetType(3)
   if rpcSetEnv(aParam[1],aParam[2])
      u_orderAt()
      rpcClearEnv()
   endif
return aRet
//***********************************************************
User function orderAt  // atualiza status dos pedidos já baixados
   local aToken      := u_TokenFid() /* busco o token */
   local lPost       := .T.
   local cResult     := ''
   local cPostQry    := ''
   local cUrl        := ''
   local cPath       := ''
   local cFilZZ5     := xfilial("ZZ5")
   local cdIni       := dtos(date())
   local cDFim       := dtos(date())
   private oRest
   private oResult
   private aHeader := {}
   private aOrders := {}
   if aToken[1]
      cUrl  := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFID',,'/graphql')
      aAdd(aHeader,'Content-Type: application/json')
      aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
      //
      beginSql alias "XZZ5"
         select *
         from %table:ZZ5% ZZ5 where ZZ5_FILIAL = %xFilial:ZZ5%
         and ZZ5_TIMEIN>= %exp:cDini% AND  ZZ5_TIMEIN<= %exp:cDFim%
         and %notdel%
      endsql
      dbSelectArea("XZZ5")
      dbGoTop()
      //
      do while !eof()
         cPostQry := '{"query":"'
         cPostQry += '  query order'
         cPostQry += '    {'
         cPostQry += '      order'
         cPostQry += '        ('
         cPostQry += '          industry_code: \"' + xzz5->zz5_indcod+ '\"'
         cPostQry += '          order_code: ' + cValToChar(xzz5->zz5_order)
         cPostQry += '        )'
         cPostQry += '        {' /* retornos */
         cPostQry += '          id'
         cPostQry += '          status'
         cPostQry += '          order_code'
         cPostQry += '        }' /* retornos */
         cPostQry += '    }"' /* query orders */
         cPostQry += '}'
         MEMOWRITE( "c:\temp\OrderAt.txt", cPostQry )
         oRest := fwRest():new(cUrl)
         oRest:setPath(cPath)
         oRest:setPostParams(cPostQry)
         lPost   := oRest:post(aHeader)
         cResult := oRest:getResult()
         oResult := jsonObject():new()
         oResult:fromJson(cResult)
         if lPost
            nrid:=oResult["data"]["order"]["id"]
            crid:=padl(nrid,10,'0')
            crst:=oResult["data"]["order"]["status"]
            nror:=oResult["data"]["order"]["order_code"]
            DbSelectArea("ZZ5")
            DbSetOrder(1)
            dbseek(cFilZZ5+crid)
            RECLOCK("ZZ5", .F.)
            czz5status:=zz5->zz5_status
            if     crst=="CANCELLED"
               zz5->zz5_status:="CANCE" 
            elseif crst=="AWAITING_INVOICE"
               zz5->zz5_status:="LIBER"
            elseif crst=="AWAITING_RESPONSE"
               zz5->zz5_status:=""
            elseif crst=="INVOICE_RECEIVED
               zz5->zz5_status:="NOTAE"
            elseif crst=="REJECTED"
               zz5->zz5_status:="CANCE"
            endif
            MsUnlock()
            if czz5status<>zz5->zz5_status
               avisaop(zz5->zz5_id, czz5status, zz5->zz5_status)
            endif
         else
            conout(procname() + ' - ERRO POST')
            conout(procname() + ' - ' + oRest:getLastError())
            conout(procname() + ' - ' + cResult)
         endif
         dbSelectArea("XZZ5")
         dbskip()
      ENDDO
      dbSelectArea("XZZ5")
      DBCLOSEAREA(  )
   endif
   alert("Feito !")
return
//*************************************************
static function avisaop(cId, cEra, cFicou)
   alert(cid+":"+cera+"->"+cficou)
return
//*************************************************
