//{IX} ================================================================================
//{IX} 000014 = user function TokenFid  // metodos da api para buscar o token necessario nas integracoes
//{IX} ================================================================================
#include 'protheus.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//return Array, [1] - Booleano, Indica se o metodo foi executado com sucesso ou nao<br>
//              [2] - Character, Token ou mensagem de erro da execucao do metodo
//***********************************************************
user function TokenFid  // metodos da api para buscar o token necessario nas integracoes
   local aRet     := {.T.,''}
   local lPost    := .T.
   local cResult  := ''
   local cPostQry := ''
   local cUrl     := supergetMv('LF_URLFUN',,'https://gateway-homologa.fidelize.com.br')
   local cPath    := supergetMv('LF_PATFUN',,'/graphql')
   local cUser    := supergetMv('LF_USRFUN',,'ti@medlive.com.br')
   local cPAss    := supergetMv('LF_PASFUN',,'')
   local aAreaTk  := getarea()
   local lNovo    := .f.
   private oRest
   private oResult
   private aHeader := {}
   //
   u_lfconout("Obtem TOKEN")
   //
   DbSelectArea("ZZ4")
   dbsetorder(1)  // filial+portal+validade
   if dbseek(xFilial("ZZ4")+"FUNCIONAL")
      if zz4->zz4_valid>dtos(date())+" "+time()
         cToken := alltrim(zz4->zz4_token)
         u_lfconout("Token de ZZ4 valido ate "+zz4->zz4_valid)
         aRet := {.T.,cToken}
         restarea(aAreaTk)
         return aRet
      endif   
   else
      lNovo:=.t.
   endif      
   //
   aAdd(aHeader,"Content-Type: application/json")
   aAdd(aHeader,"Content-Type: application/graphql")
   cPostQry += '{"query":"'
   cPostQry += '  mutation createToken'
   cPostQry += '    {'
   cPostQry += '      createToken'
   cPostQry += '      ('
   cPostQry += '        login:\"' + cUser + '\"'
   cPostQry += '       ,password:\"' + cPass + '\"'
   cPostQry += '      )'
   cPostQry += '      {token}'
   cPostQry += '    }"'
   cPostQry += '}'
   oRest := fwRest():new(cUrl)
   oRest:setPath(cPath)
   oRest:setPostParams(cPostQry)
   MEMOWRITE( "c:\temp\Gettoken.txt", cPostQry)
   lPost   := oRest:post(aHeader)
   cResult := oRest:getResult()
   oResult := jsonObject():new()
   oResult:fromJson(cResult)
   if lPost
      if type('oResult') == 'J'
         if type('oResult["data"]') == 'J'
            if type('oResult["data"]["createToken"]') == 'J'
               cToken := oResult["data"]["createToken"]["token"]
               u_lfconout("Token Obtido "+cToken)
               MEMOWRITE( "c:\temp\token.txt", cToken)
               RecLock("ZZ4", lNovo)
               if lNovo
                  ZZ4->ZZ4_FILIAL:=xFilial("ZZ4")
                  zz4->zz4_portal:="FUNCIONAL"
               endif
               zz4->zz4_valid:=dtos(date()+1)+" "+time()  // 24 hs
               zz4->zz4_token:=cToken
               MsUnlock()
               aRet := {.T.,cToken}
            endif
         endif
      endif
   else
      aRet := {.F.,oRest:getLastError()}
      u_lfconout('ERRO POST TOKEN')
   endif
return aRet
//*********************************************************
