//{IX} ================================================================================
//{IX} 000012 = user function schInv(aParam)     // execucao por schedule
//{IX} 000021 = user function criainv  // execucao por menu
//{IX} 000037 = user function fcriainv(cNumNota, cSerie, cCodCli, cLoja)  // envia dados da nota emitida
//{IX} ================================================================================
#include 'protheus.ch'
#include "topconn.ch"
//***********************************************************
// Machado - Leef - 25/09/22
//***********************************************************
user function FCA004AS(aParam)     // execucao por schedule
   private cAcesso  := ''
   default aParam := {'01','01'}
   if rpcSetEnv(aParam[1],aParam[2])
      u_FCA004()
      rpcClearEnv()
   endif
return
//***********************************************************
user function FCA004AM  // execucao por menu
   local aPergs := {}
   local cf2ODoc    := space(9)
   local cf2Oserie  := space(3)
   local cf2NDoc    := space(9)
   local cf2Nserie  := space(3)
   local cf2Cliente:= tsua->ua_cliente
   local cf2Loja   := tsua->ua_loja
   local aRet      := {}
   aAdd( aPergs ,{1,"Cliente"          ,cF2Cliente ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Loja"             ,cF2Loja    ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Nota Nova"        ,cF2NDoc    ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Serie Nova"       ,cF2NSerie  ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Nota Substituida" ,cF2ODoc    ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Serie Substituida",cF2OSerie  ,"@!",".t.",,'.T.',40,.T.})
   If ParamBox(aPergs ,"Substituicao de NF Na Funcional", @aRet)
      u_FCA004A(aret[1], aret[2], aret[3], aret[4], aret[5], aret[6] )
   endif
return
//***********************************************************
user function FCA004A(cCodCli, cLoja, cNewNot, cNewSer, cOldNot, cOldSer)  // envia substituicao de nota
   local invarea   := getarea()
   local cNota     := ""
   local cCliente  := ""
   local aToken    := {}
   local cCNPJ     := ""
   local cUrl      := ''
   local cPath     := ''
   local cEmissao  := ''
   local cPostQry  := ''
   local lPost     := .F.
   local cqry      := ""
   local cUBNUM    := ""
   local cf2emissao:=""
   local cFilSD2   := xfilial("SD2")
   local cFilSF2   := xfilial("SF2")
   local cFilSB1   := xfilial("SB1")
   local cFilSUA   := xfilial("SUA")
   local cFilSA1   := xFilial("SA1")
   local cLabs     := "'ABT','SAN'"
   private aHeader := {}
   private oContet
   private oresult
   private oRest
   //-----------------------------
   // UA_STATINT='005' sao cotacoes que ja geraram pedido de venda, podendo ter sido faturadas ou nao.
   // o chaveamento com F3_CODRSEF='100' garante que so pegue notas transmitidas e homologadas.
   cqry:="SELECT DISTINCT D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA, UB_NUM, A1_CGC"
   cqry+=" FROM "+retsqlname("SD2")+" D2"
   cqry+=" INNER JOIN "+retsqlname("SUB")+" UB ON (D2_FILIAL=UB_FILIAL AND D2_PEDIDO=UB_NUMPV AND UB.D_E_L_E_T_<>'*')"
   cqry+=" INNER JOIN "+retsqlname("SUA")+" UA ON (UB_FILIAL=UA_FILIAL AND UB_NUM=UA_NUM AND UA.D_E_L_E_T_<>'*' AND UA_MODINT='CA' AND UA_LABINT IN ("+cLabs+") AND UA_STATINT='006')"
   cqry+=" INNER JOIN "+retsqlname("SF3")+" F3 ON (D2_FILIAL=F3_FILIAL AND D2_DOC=F3_NFISCAL AND D2_SERIE=F3_SERIE AND D2_CLIENTE=F3_CLIEFOR AND F3_CODRSEF='100' AND F3.D_E_L_E_T_<>'*')"
   cqry+=" INNER JOIN "+retsqlname("SA1")+" A1 ON (A1_FILIAL='"+cFilSA1+"' AND D2_CLIENTE=A1_COD AND D2_LOJA=A1_LOJA AND A1.D_E_L_E_T_<>'*')"
   cqry+=" WHERE D2_FILIAL='"+cFilSD2+"'"
   //   
   cqry+=" AND D2_DOC='"+cNewNot+"'"
   cqry+=" AND D2_SERIE='"+cNewSer+"'"
   cqry+=" AND D2_CLIENTE='"+cCodCli+"'"
   cqry+=" AND D2_LOJA='"+cLoja+"'"
   cqry+=" AND D2.D_E_L_E_T_<>'*'"
   cqry+=" ORDER BY D2_SERIE, D2_DOC"
   TCquery cqry new alias "XSD2"
   dbgotop()
   if eof()
      if !isblind()
         alert("Nova Nota Nao Localizada ")
      endif  
      dbclosearea()
      restarea(invarea)
      return .f.
   endif
   //-----------------------------
   // forca atualizacao de status primeiro.
   U_FCA002(xsd2->ub_num) 
   dbselectarea("SUA")
   dbsetorder(1)
   dbseek(xFilial("SUA")+xsd2->ub_num)
   if alltrim(sua->ua_msgint)<>"Nota recebida"
      if !isblind()
         alert("Nenhuma Nota Enviada Para ser Cancelada ")
         msgalert(alltrim(sua->ua_msgint), "Status Atual")
      endif   
      dbselectarea("XSD2")
      dbclosearea()
      restarea(invarea)
      return .f.
   endif
   //-----------------------------
   aToken   := u_TokenFid()
   lPost    := aToken[1]
   //
   if aToken[1]
      cUrl  := supergetMv('LF_URLFUN',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFUN',,'/graphql')
      DBSELECTAREA( "XSD2" )
      dbgotop()
      do while !XSD2->(eof())
         //
         dbselectarea("SUA")
         dbsetorder(1)
         dbseek(xFilial("SUA")+xsd2->ub_num)
         //
         DBSELECTAREA( "SF2")
         dbsetorder(1) 
         dbseek(xFilial("SF2")+xsd2->D2_DOC+XSD2->D2_SERIE+xsd2->d2_cliente)
         //
         cUBNum   := XSD2->UB_NUM
         aHeader  := {}
         cNota    :=XSD2->D2_DOC
         cSerie   :=xsd2->D2_SERIE
         cCliente :=xsd2->D2_CLIENTE
         cLoja    :=xsd2->D2_LOJA
         cCNPJ    :=alltrim(xsd2->A1_CGC)
         //
         dbSelectArea('SF2')
         dbSetOrder(1)
         if dbSeek(cFilSF2 + cNota + cSerie + cCliente + cLoja)
            dbSelectArea('SD2')
            dbSetOrder(3)
            if dbSeek(cFilSD2 + cNota + cSerie + cCliente + cLoja)
               aAdd(aHeader,'Content-Type: application/json')
               aAdd(aHeader,'Authorization: Bearer '+  aToken[2])
               cf2emissao:=dtos(SF2->F2_EMISSAO)
               cEmissao := subStr(cF2EMISSAO,1,4) + '-' + subStr(cF2EMISSAO,5,2) + '-' + subStr(cF2EMISSAO,7,2)
               cPostQry := '{"query":"'
               cPostQry += '  mutation createGroupedInvoiceReversal{ '
               cPostQry += '  createGroupedInvoiceReversal( '
               cPostQry += '    grouped_order_id:'+alltrim(sua->ua_pedint)
               cPostQry += '      removed_invoices:['+alltrim(str(val(cOldNot),6,0))+']'
               cPostQry += '      new_invoices: [{ '
               cPostQry += '      date_time_processing:\"'+cemissao+' '+time()+'\" '
               cPostQry += '      invoice_issue_date:\"'+cemissao+'\" '
               cPostQry += '      invoice_number: '+alltrim(str(val(cNewNot),6,0))
               cPostQry += '      danfe:\"'+sf2->f2_chvnfe+'\" '
               cPostQry += '      invoice_value:'+alltrim(str(sf2->f2_valbrut,12,2))
               cPostQry += '      invoice_discount_value:0.00 '
               cPostQry += '      products_total_value:'+alltrim(str(sf2->f2_valmerc,12,2))
               cPostQry += '      invoice_products: ['
               dbSelectArea('SD2')
               do while !SD2->(eof()) .and. SD2->(D2_FILIAL + D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA) == cFilSD2 + cNota + cSerie + cCliente + cLoja
                  //
                  dbSelectArea('SB1')
                  dbSetOrder(1)
                  dbSeek(cFilSB1 + SD2->D2_COD)
                  //
                  cPostQry += '  {'
                  cPostQry += '  ean: \"'+alltrim(SB1->B1_CODGTIN)+'\", '
                  cPostQry += '  invoice_quantity: '+alltrim(str(sd2->d2_quant/SB1->B1_QE,12,0))+', '
                  cPostQry += '  percent_discount: '+alltrim(str(0,12,2))+', '
                  cPostQry += '  } '
                  dbSelectArea('SD2')
                  dbSkip()
               enddo
               cPostQry += '] }] )' // invoice_products  // new_invoices   // createGroupedInvoiceReversal
               cPostQry += ' {' 
               cPostQry += '   id '
               cPostQry += '   grouped_order_code '
               cPostQry += '   client_identification '
               cPostQry += '   commercial_condition '
               cPostQry += '   client_code '
               cPostQry += '   status '
               cPostQry += '   total_products '
               cPostQry += '   products { '
               cPostQry += '     ean '
               cPostQry += '     ordered_quantity '
               cPostQry += '   } '
               cPostQry += '   invoices { '
               cPostQry += '     processed_at '
               cPostQry += '     number '
               cPostQry += '     danfe '
               cPostQry += '     value '
               cPostQry += '     status '
               cPostQry += '     products{ '
               cPostQry += '       ean '
               cPostQry += '       invoice_quantity '
               cPostQry += '     } '
               cPostQry += '   } '
               cPostQry += ' } '
               cPostQry += '}"} '
            endif
            MEMOWRIT( "c:\temp\createGroupedInvoiceReversal.txt", cPostQry )
            oRest := fwRest():new(cUrl)
            oRest:setPath(cPath)
            oRest:setPostParams(cPostQry)
            lPost   := oRest:post(aHeader)
            cResult := oRest:getResult()
            oResult := jsonObject():new()
            oResult:fromJson(cResult)
            memowrite("c:\temp\createGroupedInvoiceReversalRetorno.txt", cResult)
            if lPost
               if type('oResult["status"]') <> 'U'
                  if oResult["createGroupedInvoiceReversal"]["status"]=='INVOICE_RECEIVED'
                     cMsgInt:="Nota recebida"
                     cMsgCod:="C05"
                     u_lfconout("Nota Enviada com sucesso "+cNota+"/"+cserie)
                     if !isblind()
                        alert("Nota Enviada com sucesso "+cNota+"/"+cserie)
                     endif   
                     dbSelectArea('SUA')
                     dbSetOrder(1)
                     if dbSeek(cFilSUA + xsd2->ua_num)
                        recLock('SUA',.F.)
                        SUA->UA_STATINT:='006'
                        SUA->UA_MSGINT :='NFe enviada '
                        SUA->UA_TIMEINT:=dtoc(date())+" "+time()
                        msUnlock()
                     endif
                  endif
               else
                  u_lfconout("Erro ao enviar nota "+cNota+"/"+cserie)
                  if !IsBlind()
                     alert("Erro ao enviar nota "+cNota+"/"+cserie)
                  endif   
               endif
            else
               if !IsBlind()
                  msgAlert("Nao Consegui Substituir a Nota Na Funcional", "Cotacao "+cUBNUM)
               endif
               u_lfconout('ERRO POST criaInv '+cUBNum)
               u_lfconout(oRest:getLastError())
               u_lfconout(cResult)
            endif
         endif
         DbSelectArea("XSD2")
         dbskip()
      ENDDO
      DbSelectArea("XSD2")
      dbclosearea()
   else
      u_lfconout("Falha no Token")
      if !IsBlind()
         alert("Falha no Token")
      endif   
   endif
   restarea(invarea)
return lPost
//***************************************************
