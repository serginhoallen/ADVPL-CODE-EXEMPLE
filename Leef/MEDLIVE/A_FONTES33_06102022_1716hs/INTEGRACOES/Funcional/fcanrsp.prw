//{IX} ================================================================================
//{IX} 000006 = user function fcanrsp(cCotacao) // Envia cancelamento de resposta para o portal
//{IX} 000086 = static function getOrder(cCotacao)
//{IX} ================================================================================
#include 'protheus.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
user function canrsp   // Envia cancelamento de resposta para o portal - chamada pelo menu

return
//***********************************************************
user function fcanrsp(cCotacao) // Envia cancelamento de resposta para o portal
   local canarea  :=getarea()
   local aToken   := u_TokenFid()
   local nOrder   := 0
   local cWBCode  := ''
   local cInd     := ''
	local cId      := ''
   local cEan     := ''
   local cPostQry := ''
   local cUrl     := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
   local cPath    := supergetMv('LF_PATFID',,'/graphql')
   local lPost    := aToken[1]
   private aHeader := {}
   private oContet
   private oresult
   private oRest
   if aToken[1]
	   //
	   DBSELECTAREA("ZZ5")
		dbsetorder(2)  // filial+ubnum
		dbseek(xFilial("ZZ5")+cCotacao)
		cId    := ZZ5->ZZ5_ID
	   nOrder := ZZ5->ZZ5_ORDER
      cWBCode:= ZZ5->ZZ5_WBCOD
      cInd   := ZZ5->ZZ5_INDCOD
		//
      cPostQry := '{"query":"'
      cPostQry += '  mutation createCancellation'
      cPostQry += '    {'
      cPostQry += '      createCancellation'
      cPostQry += '        ('
      cPostQry += '          order_code: ' + cValToChar(nOrder)
      cPostQry += '          industry_code: \"' + alltrim(cInd) + '\"'
      cPostQry += '          wholesaler_code: \"' + cWBCode +'\"'
      cPostQry += '          products:'
      cPostQry += '            ['
      dbSelectArea('ZZ6')
      dbSetOrder(1)
      if dbSeek(xFilial('ZZ6') + cId)
         while !ZZ6->(eof()) .and. ZZ6->ZZ6_FILIAL + cValToChar(ZZ6->ZZ6_ID) == xFilial('ZZ6') + cId
            cEan := ZZ6->ZZ6_EAN
            cPostQry += '            {'
            cPostQry += '              ean: \"' + allTrim(cEan) + '\"'
            cPostQry += '            }'
            dbSelectArea('ZZ6')
            dbSkip()
         enddo
      endif
      cPostQry += '            ]'
      cPostQry += '        )'
      cPostQry += '      {'
      cPostQry += '        id'
      cPostQry += '        content'
      cPostQry += '        imported_at'
      cPostQry += '        outcome'
      cPostQry += '      }' /* retornos */
      cPostQry += '    }"' /* mutation createCancellation */
      cPostQry += '}'
      aAdd(aHeader,'Content-Type: application/json')
      aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
      oRest := fwRest():new(cUrl)
      oRest:setPath(cPath)
      oRest:setPostParams(cPostQry)
      lPost   := oRest:post(aHeader)
      cResult := oRest:getResult()
      oResult := jsonObject():new()
      oResult:fromJson(cResult)
      if lPost
         ///* nao faz nada. nao tem campo pra dizer que foi cancelado e nem campo de data e hora do cancelamento */
         if type('oResult["data"]["createCancellation"]["id"]') == 'N'
            cId := padL(cValToChar(oResult["data"]["createCancellation"]["id"]),tamSx3('ZZ5_ID')[1],'0')
         endif
			DBSELECTAREA("ZZ5")
			reclock("ZZ5", .f.)
			zz5->ZZ5_STATUS:=''
			msunlock()
      else
         // revisar melhor maneira de comunicar ao usuario que ocorreu um erro no post
         conout(procname() + ' - ERRO POST')
         conout(procname() + ' - ' + oRest:getLastError())
         conout(procname() + ' - ' + cResult)
      endif
   endif
	restarea(canarea)
return lPost
