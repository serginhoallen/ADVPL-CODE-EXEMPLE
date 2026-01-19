//{IX} ================================================================================
//{IX} 000020 = user function fcriainv(cNumNota, cSerie, cCodCli, cLoja)
//{IX} 000134 = static function getOrder(cPedido)
//{IX} ================================================================================
#include 'protheus.ch'
#include "topconn.ch"
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
user function criainv


RETURN
//***********************************************************
user function fcriainv(cNumNota, cSerie, cCodCli, cLoja)  // envia dados da nota emitida
   local invarea  := getarea()
   local cNota    := cNumNota
   local cCliente := cCodCli
   local aToken   := {}
   local cCNPJ    := posicione('SA1',3,xFilial('SA1') + cCliente + cLoja,'A1_CGC')
   local cUrl     := ''
   local cPath    := ''
   local cWCode   := ''
   local cEmissao := ''
   local cInd     := ''
   local cPostQry := ''
   local nOrder   := 0
   local lPost    := .F.
	local cqry     := ""
   private aHeader := {}
   private oContet
   private oresult
   private oRest
	//
	cqry:="SELECT DISTINCT D2_DOC, UB_NUM, ZZ5_ID, ZZ5_ORDER, ZZ5_WCODE, ZZ5_INDCOD"
	cqry+=" FROM SD2010 D2"
	cqry+=" INNER JOIN SUB010 UB ON (D2_FILIAL=UB_FILIAL AND D2_PEDIDO=UB_NUMPV AND UB.D_E_L_E_T_<>'*')"
	cqry+=" INNER JOIN ZZ5010 Z5 ON (UB_FILIAL=ZZ5_FILIAL AND UB_NUM=ZZ5_UBNUM AND ZZ5.D_E_L_E_T_<>'*')"
	cqry+=" WHERE D2_FILIAL='"+xFilial("SD2")+"'"
	cqry+=" AND D2_DOC='"+cNota+"'"
	cqry+=" AND D2_SERIE='"+cSerie+"'"
	cqry+=" AND D2_CLIENTE='"+cCliente+"'"
	cqry+=" AND D2_LOJA='"+cLoja+"'"
	cqry+=" AND D2.D_E_L_E_T_<>'*'"
	TCquery cqry new alias "XSD2"
	dbgotop()
	if eof()
	   dbclosearea()
		restarea(invarea)
		return
   endif		
   nOrder   := XSD2->ZZ5_ORDER
   cWCode   := XSD2->ZZ5_WCODE
   cInd     := XSD2->ZZ5_INDCOD
	dbclosearea()
   //
   aToken   := u_TokenFid()
	lPost    := aToken[1]
	//
   if aToken[1]
      dbSelectArea('SF2')
      dbSetOrder(1)
      if dbSeek(xFilial('SF2') + cNota + cSerie + cCliente + cLoja)
         dbSelectArea('SD2')
         dbSetOrder(3)
         if dbSeek(xFilial('SD2') + cNota + cSerie + cCliente + cLoja)
            cUrl  := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
            cPath := supergetMv('LF_PATFID',,'/graphql')
            aAdd(aHeader,'Content-Type: application/json')
            aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
            cEmissao := subStr(SF2->F2_EMISSAO,1,4) + '-' + subStr(SF2->F2_EMISSAO,5,2) + '-' + subStr(SF2->F2_EMISSAO,7,2) + '' + SF2->F2_HORNFE
            cPostQry := '{"query":"'
            cPostQry += '  mutation createInvoice'
            cPostQry += '    {'
            cPostQry += '      createInvoice'
            cPostQry += '        ('
            cPostQry += '          industry_code: \"' + alltrim(cInd) + '\"'
            cPostQry += '          order_code: ' + cValToChar(nOrder)
            cPostQry += '          wholesaler_code: \"' + cWCode +'\"'
            cPostQry += '          customer_code: \"' + cCNPJ +'\"'
            cPostQry += '          processed_at: \"' + cEmissao +'\"'
            cPostQry += '          invoice_released_on: \"' + cEmissao +'\"'
            cPostQry += '          invoice_code: \"' + cNota +'\"'
            cPostQry += '          invoice_value: ' + cValToChar(SF2->F2_VALBRUT) // VERIFICAR SE EH ESTE CAMPO OU F2_VALMERC
            cPostQry += '          invoice_discount: ' + cValToChar(SF2->F2_DESCONT)
            cPostQry += '          invoice_danfe_key: \"' + cChave +'\"'
            cPostQry += '          products:'
            cPostQry += '            ['
            while SD2->(eof()) .and. SD2->(D2_FILIAL + D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA) == xFilial('SD2') + cNota + cSerie + cCliente + cLoja
               dbSelectArea('SB1')
               dbSetOrder(1)
               if dbSeek(xFilial('SB1') + SD2->D2_COD)
                  cPostQry += '              {'
                  cPostQry += '                ean: \"' + SB1->B1_CODGTIN +'\"'
                  cPostQry += '                invoice_amount: ' + cValToChar(SD2->D2_QUANT)
                  cPostQry += '                unit_discount_percentage: ' + cValToChar(SD2->D2_DESC)
                  cPostQry += '                unit_discount_value:' + cValToChar(SD2->D2_DESCON)
                  cPostQry += '                unit_net_value:' + cValToChar(SD2->D2_TOTAL)
                  cPostQry += '              }'
               endif
               dbSelectArea('SD2')
               dbSkip()
            enddo
            cPostQry += '            ]'
            cPostQry += '        )'
            cPostQry += '      {'
            cPostQry += '        id'
            cPostQry += '        content'
            cPostQry += '        imported_at'
            cPostQry += '        outcome'
            cPostQry += '      }' /* retornos */
            cPostQry += '    }"' /* mutation createInvoice */
            cPostQry += '}'
         endif
         oRest := fwRest():new(cUrl)
         oRest:setPath(cPath)
         oRest:setPostParams(cPostQry)
         lPost   := oRest:post(aHeader)
         cResult := oRest:getResult()
         oResult := jsonObject():new()
         oResult:fromJson(cResult)
         if lPost
            if type('oResult["data"]["createInvoice"]["id"]') == 'N'
               cId := padL(cValToChar(oResult["data"]["createInvoice"]["id"]),tamSx3('ZZ5_ID')[1],'0')
               dbSelectArea('ZZ5')
               dbSetOrder(1)
               if dbSeek(xFilial('ZZ5') + cId)
                  recLock('ZZ5',.F.)
                  ZZ5->ZZ5_STATUS := 'NOTAE'
                  ZZ5->ZZ5_TIMENF := dToS(date()) +" "+left(time(),6)
                  msUnlock()
               endif
            endif
         else
            // revisar melhor maneira de comunicar ao usuario que ocorreu um erro no post
            conout(procname() + ' - ERRO POST')
            conout(procname() + ' - ' + oRest:getLastError())
            conout(procname() + ' - ' + cResult)
         endif
      endif
   endif
return lPost
//***************************************************
