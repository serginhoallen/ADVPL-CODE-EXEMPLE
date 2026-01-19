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
   local cUrl     := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
   local cPath    := supergetMv('LF_PATFID',,'/graphql')
   local cUser    := supergetMv('LF_USRFID',,'ti@medlive.com.br')
   local cPAss    := supergetMv('LF_PASFID',,'5k8oR1ir')
   private oRest
   private oResult
   private aHeader := {}
   u_lfconout("Obtem TOKEN")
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
               aRet := {.T.,cToken}
            endif
         endif
      endif
   else
      aRet := {.F.,oRest:getLastError()}
      u_lfconout('ERRO POST TOKEN')
   endif
return aRet
