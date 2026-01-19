//{IX} ================================================================================
//{IX} 000015 = user function forderSt(aParam) // chamada por schedule.
//{IX} 000024 = static function orderSt  // metodo order para localizar os pedidos liberados e marcar como liberados para faturamento
//{IX} ================================================================================
#include 'protheus.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
user function forderSt(aParam) // chamada por schedule.
   private cAcesso  := ''
   default aParam := {'01','01'}
   if rpcSetEnv(aParam[1],aParam[2])
      u_orderSt()
      rpcClearEnv()
   endif
return aRet
//***************************************
user function orderSt  // metodo order para localizar os pedidos liberados e marcar como liberados para faturamento
   local aToken    := u_TokenFid()
   local cAliasTMP := getNextAlias()
   local cUrl      := ''
   local cPath     := ''
   private aHeader := {}
   if aToken[1]
      beginSql alias cAliasTMP
         select * from %table:ZZ5% ZZ5 where ZZ5_FILIAL = %xFilial:ZZ5% and ZZ5_STATUS = 'RESPO' and %notdel%
      endsql
      dbSelectArea(cAliasTmp)
      dbGoTop()
      if !(cAliasTmp)->(eof())
         cUrl  := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
         cPath := supergetMv('LF_PATFID',,'/graphql')
         aAdd(aHeader,'Content-Type: application/json')
         aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
         while !(cAliasTmp)->(eof())
            cInd     := (cAliasTmp)->ZZ5_INDCOD
            nOrder   := (cAliasTmp)->ZZ5_ORDER
            cPostQry := '{"query":"'
            cPostQry += '  query order'
            cPostQry += '    {'
            cPostQry += '      order'
            cPostQry += '        ('
            cPostQry += '          industry_code: \"' + cInd + '\"'
            cPostQry += '          order_code: ' + cValToChar(nOrder) + ''
            cPostQry += '        )'
            cPostQry += '      {'
            cPostQry += '        id'
            cPostQry += '        status'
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
               if type('oResult["data"]["order"]["status"]') <> 'U'
                  if alltrim(oResult['data']['order']['status']) == 'AWAITING_INVOICE'
                     if type('oResult["data"]["setOrderAsImported"]["id"]') == 'N'
                        cId := padL(cValToChar(oResult["data"]["setOrderAsImported"]["id"]),tamSx3('ZZ5_ID')[1],'0')
                        dbSelectArea('ZZ5')
                        dbSetOrder(1)
                        if dbSeek(xFilial('ZZ5') + cId)
                           recLock('ZZ5',.F.)
                           ZZ5->ZZ5_STATUS := 'LIBER'
                           msUnlock()
                        endif
                     endif
                  endif
               endif
            else
               conout(procname() + ' - ERRO POST')
               conout(procname() + ' - ' + oRest:getLastError())
               conout(procname() + ' - ' + cResult)
            endif
            dbSelectArea(cAliasTmp)
            dbSkip()
         enddo
      endif
      dbSelectArea(cAliasTmp)
      dbCloseArea()
   endif
return
