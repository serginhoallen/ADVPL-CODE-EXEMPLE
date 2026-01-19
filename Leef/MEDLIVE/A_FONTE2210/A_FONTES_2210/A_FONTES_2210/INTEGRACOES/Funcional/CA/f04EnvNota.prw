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
user function FCA004S(aParam)     // execucao por schedule
   local cLock:="FCA004S"
   private cAcesso  := ''
   default aParam := {'01','0101'}
   If !LockByName(cLock,.F.,.F.)  // machado 16/07/23	
      u_lfconout(cLock+" ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
	   return .t.
	endif
   if rpcSetEnv(aParam[1],aParam[2])
      u_lfconout("INICIO")
      u_FCA004()
      rpcClearEnv()
      u_lfconout("--FIM--")
   endif
   UnLockByName(cLock, .F., .F.)// machado 16/07/23   
return
//***********************************************************
user function FCA004M  // execucao por menu
   local aPergs := {}
   local cf2Doc    := TSUA->C5_NOTA
   local cf2serie  := TSUA->C5_SERIE
   local cf2Cliente:= tsua->ua_cliente
   local cf2Loja   := tsua->ua_loja
   local aRet      := {}
   local cUANUM    := ""
   aAdd( aPergs ,{1,"Nota"   ,cF2Doc    ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Serie"  ,cF2Serie  ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Cliente",cF2Cliente,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Loja"   ,cF2Loja   ,"@!",".t.",,'.T.',40,.T.})
   If ParamBox(aPergs ,"Envio de NF Para Funcional", @aRet)
      cUANUM:=u_FCA004(aret[1], aret[2], aret[3], aret[4] )
   endif
return cUANUM
//***********************************************************
user function FCA004(cNumNota, cSerie, cCodCli, cLoja)  // envia dados da nota emitida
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
   local cFilSUB   := xfilial("SUB")
   local cFilSA1   := xFilial("SA1")
   local cLabs     := "'ABT','SAN'"
   local cUANUM    := ""
   local lEnvMan   := !isBlind()  // envio manual
   local aItens    := {}
   local ni        := 0
   local ne        := 0
   private aHeader := {}
   private oContet
   private oresult
   private oRest
   //-----------------------------
   cqry:="SELECT DISTINCT D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA, UB_NUM, A1_CGC, UA_STATINT, UA_NUM, D2_PEDIDO, F2_CHVNFE"
   cqry+=" FROM "+retsqlname("SD2")+" D2"
   cqry+=" INNER JOIN "+retsqlname("SUB")+" UB ON (D2_FILIAL=UB_FILIAL AND D2_PEDIDO=UB_NUMPV AND UB.D_E_L_E_T_<>'*')"
   cqry+=" INNER JOIN "+retsqlname("SUA")+" UA ON (UB_FILIAL=UA_FILIAL AND UB_NUM=UA_NUM AND UA.D_E_L_E_T_<>'*' AND UA_MODINT='CA' AND UA_LABINT IN ("+cLabs+")"
   if lEnvMan
      cqry+=" AND UA_STATINT<>'   ')"  // so nao pode estar em branco.
      // envios manuais nao avaliam STATINT pq a atualizacao do campo pode ter falhado em algum ponto.
      // assim, se tem nota, envia.
   else
      cqry+=" AND UA_STATINT='005')" // somente nao enviadas
   endif   
   cqry+=" INNER JOIN "+retsqlname("SA1")+" A1 ON (A1_FILIAL='"+cFilSA1+"' AND D2_CLIENTE=A1_COD AND D2_LOJA=A1_LOJA AND A1.D_E_L_E_T_<>'*')"
   cqry+=" INNER JOIN "+retsqlname("SF2")+" F2 on (D2_FILIAL=F2_FILIAL AND D2_DOC=F2_DOC AND D2_SERIE=F2_SERIE AND D2_CLIENTE=F2_CLIENTE AND F2.D_E_L_E_T_<>'*')"   
   cqry+=" WHERE D2_FILIAL='"+cFilSD2+"' AND D2_PEDIDO<>''"
   //   
   if cNumNota<>NIL
      cqry+=" AND D2_DOC='"+cNumNota+"'"
      cqry+=" AND D2_SERIE='"+cSerie+"'"
      cqry+=" AND D2_CLIENTE='"+cCodCli+"'"
      cqry+=" AND D2_LOJA='"+cLoja+"'"
   endif
   cqry+=" AND D2.D_E_L_E_T_<>'*'"
   cqry+=" ORDER BY D2_SERIE, D2_DOC"
   u_lfconout(cqry)
   TCquery cqry new alias "XSD2"
   dbselectarea("XSD2")
   dbgotop()
   if eof()
      dbclosearea()
      restarea(invarea)
      if !isblind()
         alert("Nota Não Localizada ou Não Homologada")
      endif
      u_lfconout("Sem Notas para transmitir")
      return cUANUM
   endif
   //-----------------------------
   // forca atualizacao de status primeiro.
   //U_FCA002(xsd2->ua_num) 
   /*
   dbselectarea("SUA")
   dbsetorder(1)
   dbseek(xFilial("SUA")+xsd2->ua_num)
   u_lfconout("sua->ua_msgint  "+sua->ua_msgint)
   if !lEnvMan
      if alltrim(sua->ua_msgint)<>"Aguardando a nota do pedido"
         if !isblind()
            alert("O Pedido AINDA nao esta aguardando nota na FUNCIONAL ")
            msgalert(alltrim(sua->ua_msgint), "Status Atual")
         endif 
         u_lfconout("cotacao "+xsd2->ua_num+" O Pedido AINDA nao esta aguardando nota na FUNCIONAL ")  
         dbselectarea("XSD2")
         dbclosearea()
         restarea(invarea)
         return cUANUM
      endif
   endif   
   */
   //-----------------------------
   aToken   := u_TokenFid()
   lPost    := aToken[1]
   //
   if aToken[1]
      cUrl  := supergetMv('LF_URLFUN',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFUN',,'/graphql')
      do while !XSD2->(eof())
         cUBNum   := padr(XSD2->UB_NUM,6)
         aHeader  := {}
         cNota    :=XSD2->D2_DOC
         cSerie   :=xsd2->D2_SERIE
         cCliente :=xsd2->D2_CLIENTE
         cLoja    :=xsd2->D2_LOJA
         cCNPJ    :=alltrim(xsd2->A1_CGC)
         IF !notaok(xsd2->f2_chvnfe)
            DbSelectArea("XSD2")
            dbskip()
            LOOP
         endif
         //
         dbselectarea("SUA")
         dbsetorder(1)
         dbseek(xFilial("SUA")+xsd2->ua_num)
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
               cPostQry += '  mutation createGroupedInvoice{'
               cPostQry += '    createGroupedInvoice('
               cPostQry += '      invoice_issue_date:\"'+cemissao+'\", '
               cPostQry += '      date_time_processing:\"'+cemissao+' '+time()+'\", '
               cPostQry += '      id: '+alltrim(sua->ua_pedint)+', '
               cPostQry += '      invoice_number: '+alltrim(str(val(cNota),9,0))+', '
               cPostQry += '      base_calculation_icms_tax_substitution: '+alltrim(str(sf2->f2_bricms,12,2))+', '
               cPostQry += '      base_calculation_icms: '+alltrim(str(sf2->f2_baseicm,12,2))+','
               cPostQry += '      danfe: \"'+sf2->f2_chvnfe+'\", '
               cPostQry += '      invoice_value: '+alltrim(str(sf2->f2_valbrut,12,2))+', '
               cPostQry += '      invoice_discount_value: '+alltrim(str(0,12,2))+', '
               cPostQry += '      icms_value_transferred: '+alltrim(str(0,12,2))+', '
               cPostQry += '      products_total_value: '+alltrim(str(sf2->f2_valmerc,12,2))+', '
               cPostQry += '      invoice_products: ['
               dbSelectArea('SD2')
               aItens:={}
               do while !SD2->(eof()) .and. SD2->(D2_FILIAL + D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA) == cFilSD2 + cNota + cSerie + cCliente + cLoja
                  dbSelectArea('SB1')
                  dbSetOrder(1)
                  dbSeek(cFilSB1 + SD2->D2_COD)
                  ne:=ascan(aItens,{|x| x[1]==SB1->B1_CODGTIN})
                  if ne==0
                     aadd(aItens, {SB1->B1_CODGTIN,   /*1*/;
                     sd2->d2_quant/SB1->B1_QE,   /*2*/;
                     0,   /*3*/;
                     0,   /*4*/;
                     sd2->d2_prcven*SB1->B1_QE,   /*5*/;
                     sd2->d2_baseicm,   /*6*/;
                     sd2->d2_bricms,   /*7*/;
                     sd2->d2_picm,   /*8*/;
                     sd2->d2_ipi,   /*9*/;
                     sd2->d2_valicm,   /*10*/;
                     sd2->d2_icmsret,   /*11*/;
                     0,   /*12*/;
                     sd2->d2_cf,   /*13*/;
                     sd2->d2_total,   /*14*/;
                     0,   /*15*/;
                     0      /*16*/})
                  else
                     aItens[ne][02]:=aItens[ne][02]+(sd2->d2_quant/SB1->B1_QE)   /*2*/
                     aItens[ne][06]:=aItens[ne][06]+sd2->d2_baseicm   /*6*/
                     aItens[ne][07]:=aItens[ne][07]+sd2->d2_bricms    /*7*/
                     aItens[ne][08]:=aItens[ne][08]+sd2->d2_picm      /*8*/
                     aItens[ne][09]:=aItens[ne][09]+sd2->d2_ipi       /*9*/
                     aItens[ne][10]:=aItens[ne][10]+sd2->d2_valicm    /*10*/
                     aItens[ne][11]:=aItens[ne][11]+sd2->d2_icmsret   /*11*/
                     aItens[ne][14]:=aItens[ne][14]+sd2->d2_total     /*14*/
                  endif
                  dbSelectArea('SD2')
                  dbSkip()
               enddo
               //
               FOR NI:=1 TO LEN(aItens)
                  cPostQry += '  {'
                  cPostQry += '  ean: \"'                +alltrim(    aItens[ni][01])+'\", '
                  cPostQry += '  invoice_quantity: '     +alltrim(str(aItens[ni][02],12,0))+', '
                  cPostQry += '  percent_discount: '     +alltrim(str(aItens[ni][03],12,2))+', '
                  cPostQry += '  unit_discount_price: '  +alltrim(str(aItens[ni][04],12,2))+', '
                  cPostQry += '  unit_net_price: '       +alltrim(str(aItens[ni][05],14,5))+', '
                  cPostQry += '  base_calculation_icms: '+alltrim(str(aItens[ni][06],12,2))+', '
                  cPostQry += '  base_calculation_icms_tax_substitution: '+alltrim(str(aItens[ni][07],12,2))+', '
                  cPostQry += '  percent_icms_aliquot: '  +alltrim(str(aItens[ni][08],12,2))+', '
                  cPostQry += '  percent_ipi_aliquot: '   +alltrim(str(aItens[ni][09],12,2))+', '
                  cPostQry += '  icms_value: '            +alltrim(str(aItens[ni][10],12,2))+', '
                  cPostQry += '  st_value: '              +alltrim(str(aItens[ni][11],12,2))+', '
                  cPostQry += '  icms_transferred_value: '+alltrim(str(aItens[ni][12],12,2))+', '
                  cPostQry += '  cfop: '                  +            aItens[ni][13]+', '
                  cPostQry += '  product_total_value: '+alltrim(str(   aItens[ni][14],12,2))+', '
                  cPostQry += '  percent_financial_discount: '+alltrim(str(     aItens[ni][15],12,2))+', '
                  cPostQry += '  percent_unit_financial_discount: '+alltrim(str(aItens[ni][16],12,2))+'  } '
               NEXT   
               //
               cPostQry += '] '
               cPostQry += ' icms_total_value_withheld: '+alltrim(str(sf2->f2_icmsret,12,2))+', '
               cPostQry += ' icms_total_value: '+alltrim(str(sf2->f2_valicm,12,2))+', '
               cPostQry += ' volume_quantity: '+alltrim(str(sf2->f2_volume1,12,0))+', '
               cPostQry += ' )'
               cPostQry += ' { '
               cPostQry += ' id '
               cPostQry += ' client_identification '
               cPostQry += ' wholesaler '
               cPostQry += ' client_code '
               cPostQry += ' commercial_condition '
               cPostQry += ' status '
               cPostQry += ' total_products    '
               cPostQry += ' } '
               cPostQry += ' } '
               cPostQry += '" }'
            endif
            u_lfconout("cPostqry")
            u_lfconout(cPostqry)
            MEMOWRIT( "c:\temp\createGroupedInvoice.txt", cPostQry )
            oRest := fwRest():new(cUrl)
            oRest:setPath(cPath)
            oRest:setPostParams(cPostQry)
            lPost   := oRest:post(aHeader)
            cResult := oRest:getResult()
            oResult := jsonObject():new()
            oResult:fromJson(cResult)
            u_lfconout("cResult")
            u_lfconout(cResult)
            memowrite("c:\temp\createGroupedInvoiceRetorno.txt", cResult)
            if lPost
               if "errors"$cResult
                  u_lfconout("Nota RECUSADA "+cNota+"/"+cserie)
                  if !isblind()
                     MSGalert(cResult, "Nota Recusada")
                  endif
               elseif type('oResult["data"]["createGroupedInvoice"]["status"]') <> 'U'
                  if oResult["data"]["createGroupedInvoice"]["status"]=='INVOICE_RECEIVED'
                     cMsgInt:="Nota Recebida "
                     cUASTATINT:="007"
                  else
                     cMsgInt:="Nota Transmitida "
                     cUASTATINT:="006"
                  endif   
                  u_lfconout(cMsgInt+cNota+"/"+cserie)
                  if !isblind()
                     alert(cMsgInt+cNota+"/"+cserie)
                  endif
                  dbSelectArea('SUA')
                  dbSetOrder(1)
                  if dbSeek(cFilSUA + xsd2->ua_num)
                     cUANUM:=sua->ua_num
                     recLock('SUA',.F.)
                     SUA->UA_STATINT:=cUASTATINT
                     SUA->UA_MSGINT :=cMsgInt
                     SUA->UA_TIMEINT:=dtoc(date())+" "+time()
                     msUnlock()
                  endif 
                  dbSelectArea('SUB')
                  dbSetOrder(1)
                  dbselectarea("XSD2")
                  dbgotop()
                  dbSelectArea('SUB')
                  dbSeek(cFilSUB + xsd2->uB_num)
                  do while !eof() .AND. sub->ub_num== xsd2->uB_num .and. cFilSUB==sub->ub_filial
                     if xsd2->D2_PEDIDO=sub->UB_NUMPV 
                        reclock("SUB", .f.)
                        sub->ub_statint:=cUASTATINT
                        msunlock()
                     endif   
                     dbskip()
                  enddo
               endif
            else
               if !IsBlind()
                  msgAlert("Nao Consegui Enviar Nota Para Funcional", "Cotacao "+cUBNUM)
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
return cUANUM
//***************************************************
static function notaok(cF2chvnfe)
   local cqry:="SELECT STATUS FROM SPED050 WHERE DOC_CHV='"+cF2chvnfe+"' ORDER BY R_E_C_N_O_"
   local lRet:= .f.
   tcquery cqry new alias "TSPD"
   dbgotop()
   do while !eof()
      if tspd->status==6
         lRet:=.t.
      elseif tspd->status==7
         lRet:=.f.   
      endif   
      dbskip()
   enddo
   dbselectarea("TSPD")
   dbclosearea()
return lRet
//***************************************************
