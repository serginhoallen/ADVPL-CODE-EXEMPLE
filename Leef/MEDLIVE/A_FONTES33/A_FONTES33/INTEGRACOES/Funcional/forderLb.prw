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
   RpcSetType(3)
   if rpcSetEnv(aParam[1],aParam[2])
      u_orderSt()
      rpcClearEnv()
   endif
return aRet
//***************************************
user function orderSt  // metodo order para localizar os pedidos liberados e marcar como liberados para faturamento
   // pode ser disparado via menu
   local aToken    := u_TokenFid()
   local cAliasTMP := getNextAlias()
   local cUrl      := ''
   local cPath     := ''
   local nLibs     := 0
   local cFilSUB   := xFilial("SUB")
   local cFilZZ5   := xFilial("ZZ5")
   LOCAL aOrdArea  := getarea()
   private aHeader := {}
   if aToken[1]
      beginSql alias cAliasTMP
         select * from %table:ZZ5% ZZ5 where ZZ5_FILIAL = %xFilial:ZZ5% and ZZ5_STATUS = 'RESPO' and %notdel%
      endsql
      dbSelectArea(cAliasTmp)
      dbGoTop()
      if (cAliasTmp)->(eof())
         nLibs:=-1
      else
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
                     cId := (cAliasTmp)->ZZ5_ID
                     dbSelectArea('ZZ5')
                     dbSetOrder(1)
                     if dbSeek(cFilZZ5 + cId)
                        recLock('ZZ5',.F.)
                        ZZ5->ZZ5_STATUS := 'LIBER'
                        msUnlock()
                        nLibs++
                        DbSelectArea("SUA")
                        DbSetOrder(1)  // filial+num
                        if dbseek(zz5->zz5_filial+zz5->zz5_ubnum)
                           reclock("SUA",.f.)
                           SUA->UA_BIOCONF:=DTOS(DATE())+TIME()
                           SUA->UA_STATINT:=''
                           MsUnlock()
                        endif   
                        //-----------------------------
                        dbselectarea("SUB")
                        dbsetorder(1)  // FILIAL + NUM
                        dbseek(cFilSUB+zz5->zz5_ubnum)
                        do while !eof() .and. sub->ub_num==zz5->zz5_ubnum
                           reclock("SUB", .f.)
                           sub->ub_statint:=""
                           MsUnlock()
                           dbskip()
                        enddo
                     endif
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
            dbSelectArea(cAliasTmp)
            dbSkip()
         enddo
      endif
      dbSelectArea(cAliasTmp)
      dbCloseArea()
      if !IsBlind()
         if nLibs>=0
            Alert(str(nLibs,3,0)+" Cotacoes Liberadas")
         else
            alert("Nenhuma cotacao esta aguardando liberacao")
         endif
      endif   
   else
      u_lfconout('ERRO TOKEN na baixa de liberações')  
      if !IsBlind()
         Alert('ERRO TOKEN na baixa de liberações')
      endif
   endif
   restarea(aOrdArea)
return
//****************************************************************
