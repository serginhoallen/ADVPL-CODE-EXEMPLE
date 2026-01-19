//{IX} ================================================================================
//{IX} 000006 = user function fcanrsp(cCotacao) // Envia cancelamento de resposta para o portal
//{IX} 000086 = static function getOrder(cCotacao)
//{IX} ================================================================================
#include 'protheus.ch'
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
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
   local cFilZZ5  := xFilial("ZZ5")
   local cFilZZ6  := xFilial("ZZ6")
   local cFilSUA  := xFilial("SUA")
   local cFilSUB  := xFilial("SUB")
   local lRet     := .f.
   private aHeader := {}
   private oContet
   private oresult
   private oRest
   default cCotacao:=sua->ua_num
   if aToken[1]
      //
      dbselectarea("ZZ5")
      dbsetorder(2)  // filial+ubnum
      dbseek(cFilZZ5+cCotacao)
      //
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
      cPostQry += '          wholesaler_branch_code: \"' + cWBCode +'\"'
      cPostQry += '          products:'
      cPostQry += '            ['
      dbSelectArea('ZZ6')
      dbSetOrder(1)  // filial + id
      if dbSeek(xFilial('ZZ6') + cId)
         while !ZZ6->(eof()) .and. ZZ6->ZZ6_FILIAL + cValToChar(ZZ6->ZZ6_ID) == cFilZZ6 + cId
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
      memowrit("c:\temp\createCancellation.txt", cPostQry)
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
         if type('oResult["data"]["createCancellation"]["id"]') == 'N'
            cId := padL(cValToChar(oResult["data"]["createCancellation"]["id"]),tamSx3('ZZ5_ID')[1],'0')
         endif
         u_lfconout(replicate("-",80))
         u_lfconout("CANCELAMENTO DE RESPOSTA - COTACAO "+zz5->zz5_ubnum)
         u_lfconout("   Havia sido respondida em "+zz5->zz5_timere)
         u_lfconout(replicate("-",80))
         //
         dbselectarea("ZZ5")
         dbsetorder(2)  // filial+ubnum
         dbseek(cFilZZ5+cCotacao)
			reclock("ZZ5", .f.)
			zz5->ZZ5_STATUS:='CANCE'
         //zz5->zz5_timere:=''
			msunlock()
         //----------------------------------------
         DbSelectArea("SUA")
         dbsetorder(1)
         dbseek(cFilSUA+cCotacao)
         reclock("SUA", .f.)
         SUA->UA_STATINT:=''
         MsUnlock()
         //----------------------------------------
         dbselectarea("SUB")
         dbsetorder(1)  // FILIAL + NUM
         dbseek(cFilSUB+cCotacao)
         do while !eof() .and. sub->ub_num==cCotacao
            reclock("SUB", .f.)
            sub->ub_statint:=""
            MsUnlock()
            dbskip()
         enddo
         alert("Resposta Cancelada !")
         lRet:=.t.
      else
         // revisar melhor maneira de comunicar ao usuario que ocorreu um erro no post
         alert("ERRO COMUNICACAO - Nao consegui cancelar a resposta")
         u_lfconout(replicate("-",80))
         u_lfconout("COTACAO "+zz5->zz5_ubnum+" ERRO POST cancelamento de resposta")
         u_lfconout(oRest:getLastError())
         u_lfconout(cResult)
         u_lfconout(replicate("-",80))
      endif
   else   
      alert("ERRO TOKEN - Nao consegui cancelar a resposta")
      u_lfconout(replicate("-",80))
      u_lfconout("COTACAO "+zz5->zz5_ubnum+" ERRO TOKEN")
      u_lfconout(replicate("-",80))   
   endif
	restarea(canarea)
return lRet
//********************************************************
