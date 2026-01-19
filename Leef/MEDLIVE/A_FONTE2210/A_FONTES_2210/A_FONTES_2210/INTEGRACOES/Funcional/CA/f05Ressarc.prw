//{IX} ================================================================================
//{IX} 000010 = user function FCA005S(aParam)     // execucao por schedule
//{IX} 000019 = user function FCA005(cUANUM)  // envia dados da nota emitida
//{IX} ================================================================================
#include 'protheus.ch'
#include "topconn.ch"
//***********************************************************
// Machado - Leef - 25/09/22
//***********************************************************
user function FCA005S(aParam)     // execucao por schedule
   local cLock:="FCA005S"
   default aParam := {'01','01'}
   If !LockByName(cLock,.F.,.F.)  // machado 16/07/23	
      u_lfconout(cLock+" ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
	   return .t.
	endif
   if rpcSetEnv(aParam[1],aParam[2])
      u_lfconout("INICIO")
      u_FCA005()
      rpcClearEnv()
      u_lfconout("--FIM--")
   endif
   UnLockByName(cLock, .F., .F.)// machado 16/07/23   
return
//***********************************************************
user function FCA005(cUANUM)  // envia dados da nota emitida
   local invarea   := getarea()
   local cNota     := ""
   local aToken    := {}
   local cUrl      := ''
   local cPath     := ''
   local cPostQry  := ''
   local lPost     := .F.
   local cqry      := ""
   local cFilSB1   := xfilial("SB1")
   local cFilSUB   := xfilial("SUB")
   local np
   local cMsg      := ""
   private aHeader := {}
   private oContet
   private oresult
   private oRest
   default cUANUM    := ""
   //-----------------------------
   cqry:="SELECT UB_FILIAL, UB_NUM, UA_PEDINT, D2_DOC"
   cqry+=" FROM "+retsqlname("SUB")+" UB"
   cqry+=" INNER JOIN "+retsqlname("SUA")+" UA ON (UB_FILIAL=UA_FILIAL AND UB_NUM=UA_NUM AND UA.D_E_L_E_T_<>'*' AND UA_STATINT='007')"  // nota enviada e aeita
   cqry+=" INNER JOIN "+retsqlname("SD2")+" D2 ON (UB_FILIAL=D2_FILIAL AND UB_NUMPV=D2_PEDIDO AND D2.D_E_L_E_T_<>'*')"
   cqry+=" WHERE UB_PRTINT='FUN'"
   cqry+=" AND UB_RESINT=0"
   cqry+=" AND UB_NUMPV<>''"
   if !empty(cUANUM)
      cqry+=" AND UB_NUM='"+cUANUM+"'"
   endif
   cqry+=" GROUP BY UB_FILIAL, UB_NUM, UA_PEDINT, D2_DOC"
   TCquery cqry new alias "XSD2"
   dbselectarea("XSD2")
   dbgotop()
   if eof()
      dbclosearea()
      restarea(invarea)
      if !isblind()
         alert("Sem Ressarcimentos pendentes")
      endif
      return cUANUM
   endif
   //-----------------------------
   aToken   := u_TokenFid()
   lPost    := aToken[1]
   //
   if aToken[1]
      cUrl  := supergetMv('LF_URLFUN',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFUN',,'/graphql')
      do while !XSD2->(eof())
         aHeader  := {}
         cNota    :=alltrim(str(val(XSD2->D2_DOC),9,0))
         u_lfconout("Consulta Ressarcimento FUN Cotacao "+xsd2->ub_num+" Id "+xsd2->ua_pedint+" Nota "+cNota)
         //
         aAdd(aHeader,'Content-Type: application/json')
         aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
         cPostQry := '{"query":"'
         cPostQry += '  query{'
         cPostQry += '    groupedInvoices('
         cPostQry += '      grouped_order_id: '+xsd2->ua_pedint+', '
         cPostQry += '      invoice_number: '+cNota+', '
         cPostQry += '      wholesaler_branch_code: \"'+alltrim(sm0->m0_cgc) +'\"'
         cPostQry += '    )'
         cPostQry += '    { '
         cPostQry += '      processed_at '
         cPostQry += '      issue_date '
         cPostQry += '      number '
         cPostQry += '      base_calculation_icms_tax_substitution '
         cPostQry += '      base_calculation_icms '
         cPostQry += '      danfe '
         cPostQry += '      value '
         cPostQry += '      discount_value '
         cPostQry += '      icms_value_transferred '
         cPostQry += '      products_total_value '
         cPostQry += '      status '
         cPostQry += '      icms_total_value_withheld '
         cPostQry += '      icms_total_value '
         cPostQry += '      volume_quantity '
         cPostQry += '      products{ '
         cPostQry += '        ean '
         cPostQry += '        reimbursement_value '
         cPostQry += '      } '
         cPostQry += '    } '
         cPostQry += '  }"}'
         MEMOWRIT( "c:\temp\RessarcGroupedInvoice.txt", cPostQry )
         oRest := fwRest():new(cUrl)
         oRest:setPath(cPath)
         oRest:setPostParams(cPostQry)
         lPost   := oRest:post(aHeader)
         cResult := oRest:getResult()
         oResult := jsonObject():new()
         oResult:fromJson(cResult)
         MEMOWRIT( "c:\temp\RessarcGroupedInvoiceRetorno.txt", cResult )
         if lPost
            if type('oResult["data"]["groupedInvoices"][1]["products"]') <> 'U'
               aProducts:=oResult["data"]["groupedInvoices"][1]["products"]
               for np:=1 to len(aProducts)
                   cEan:=aProducts[np]["ean"]
                   dbselectarea("SB1")
                   dbsetorder(17)  // B1_FILIAL+B1_CODGTIN                                                                                                                                            
                   dbseek(cFilSB1+cEan)
                   dbselectarea("SUB")
                   dbsetorder(7)   // UB_FILIAL+UB_NUM+UB_PRODUTO+UB_ITEM
                   dbseek(cFilSUB+xsd2->ub_num+sb1->b1_cod)
                   if found()
                      reclock("SUB", .f.)
                      sub->UB_RESINT:=aProducts[np]["reimbursement_value"]
                      msunlock()
                   else
                      u_lfconout("FUN Cotacao "+xsd2->ub_num+" Id "+xsd2->ua_pedint+" Nota "+cNota+" Produto "+sb1->b1_cod+" Ficou sem ressarcimento")
                   endif     
               NEXT
            else
               cMsg:="Erro DATA ao obter ressarcimento FUN Cotacao "+xsd2->ub_num+" Id "+xsd2->ua_pedint+" Nota "+cNota
               u_lfconout(cMsg)
               if !IsBlind()
                  alert(cMsg)
               endif
            endif
         else
            cMsg:="Erro POST ao obter ressarcimento FUN Cotacao "+xsd2->ub_num+" Id "+xsd2->ua_pedint+" Nota "+cNota
            if !IsBlind()
               Alert(cmsg)
            endif
            u_lfconout(cMsg)
            u_lfconout(oRest:getLastError())
            u_lfconout(cResult)
         endif
         DbSelectArea("XSD2")
         dbskip()
      ENDDO
      DbSelectArea("XSD2")
      dbclosearea()
   else
      u_lfconout("005 Falha no Token")
      if !IsBlind()
         alert("005 Falha no Token")
      endif
   endif
   restarea(invarea)
return cUANUM
//***************************************************
