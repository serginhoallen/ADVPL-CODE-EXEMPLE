//{IX} ================================================================================
//{IX} 000012 = user function schInv(aParam)     // execucao por schedule
//{IX} 000021 = user function criainv  // execucao por menu
//{IX} 000037 = user function fcriainv(cNumNota, cSerie, cCodCli, cLoja)  // envia dados da nota emitida
//{IX} ================================================================================
#include 'protheus.ch'
#include "topconn.ch"
//***********************************************************
//autor Jan Ravier - 19/07/2022
//      Machado - Leef - 25/09/22
//***********************************************************
user function schInv(aParam)     // execucao por schedule
   private cAcesso  := ''
   default aParam := {'01','01'}
   if rpcSetEnv(aParam[1],aParam[2])
      u_fcriainv()
      rpcClearEnv()
   endif
return
//***********************************************************
user function criainv  // execucao por menu
   local aPergs := {}
   local cf2Doc    := space(9)
   local cf2serie  := space(3)
   local cf2Cliente:= space(6)
   local cf2Loja   := space(2)
   local aRet      := {}
   aAdd( aPergs ,{1,"Nota"   ,cF2Doc    ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Serie"  ,cF2Serie  ,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Cliente",cF2Cliente,"@!",".t.",,'.T.',40,.T.})
   aAdd( aPergs ,{1,"Loja"   ,cF2Loja   ,"@!",".t.",,'.T.',40,.T.})
   If ParamBox(aPergs ,"Envio de NF Para Funcional", @aRet)
      u_fcriainv(aret[1], aret[2], aret[3], aret[4] )
   endif
return
//***********************************************************
user function fcriainv(cNumNota, cSerie, cCodCli, cLoja)  // envia dados da nota emitida
   local invarea   := getarea()
   local cNota     := ""
   local cCliente  := ""
   local aToken    := {}
   local cCNPJ     := ""
   local cUrl      := ''
   local cPath     := ''
   local cWCode    := ''
   local cEmissao  := ''
   local cInd      := ''
   local cPostQry  := ''
   local nOrder    := 0
   local lPost     := .F.
   local cqry      := ""
   local cUBNUM    := ""
   local cf2emissao:=""
   local cFilSD2   := xfilial("SD2")
   local cFilSF2   := xfilial("SF2")
   local cFilSB1   := xfilial("SB1")
   local cFilZZ6   := xfilial("ZZ6")
   local cFilZZ5   := xfilial("ZZ5")
   local cFilSA1   := xFilial("SA1")
   local cZZ5ID    := ""
   private aHeader := {}
   private oContet
   private oresult
   private oRest
   //
   cqry:="SELECT DISTINCT D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA, UB_NUM, ZZ5_ID, ZZ5_ORDER, ZZ5_WCODE, ZZ5_INDCOD, A1_CGC"
   cqry+=" FROM "+retsqlname("SD2")+" D2"
   cqry+=" INNER JOIN "+retsqlname("SUB")+" UB ON (D2_FILIAL=UB_FILIAL AND D2_PEDIDO=UB_NUMPV AND UB.D_E_L_E_T_<>'*')"
   cqry+=" INNER JOIN "+retsqlname("ZZ5")+" Z5 ON (UB_FILIAL=ZZ5_FILIAL AND UB_NUM=ZZ5_UBNUM AND Z5.D_E_L_E_T_<>'*' AND ZZ5_STATUS='PEDID')"
   cqry+=" INNER JOIN "+retsqlname("SF3")+" F3 ON (D2_FILIAL=F3_FILIAL AND D2_DOC=F3_NFISCAL AND D2_SERIE=F3_SERIE AND D2_CLIENTE=F3_CLIEFOR AND F3_CODRSEF='100' AND F3.D_E_L_E_T_<>'*')
   cqry+=" INNER JOIN "+retsqlname("SA1")+" A1 ON (A1_FILIAL='"+cFilSA1+"' AND D2_CLIENTE=A1_COD AND D2_LOJA=A1_LOJA AND A1.D_E_L_E_T_<>'*')"
   cqry+=" WHERE D2_FILIAL='"+cFilSD2+"'"
   if cNumNota<>NIL
      cqry+=" AND D2_DOC='"+cNota+"'"
      cqry+=" AND D2_SERIE='"+cSerie+"'"
      cqry+=" AND D2_CLIENTE='"+cCliente+"'"
      cqry+=" AND D2_LOJA='"+cLoja+"'"
   endif
   cqry+=" AND D2.D_E_L_E_T_<>'*'"
   TCquery cqry new alias "XSD2"
   dbgotop()
   if eof()
      dbclosearea()
      restarea(invarea)
      return .f.
   endif
   aToken   := u_TokenFid()
   lPost    := aToken[1]
   //
   if aToken[1]
      cUrl  := supergetMv('LF_URLFID',,'https://gateway-homologa.fidelize.com.br')
      cPath := supergetMv('LF_PATFID',,'/graphql')
      do while !XSD2->(eof())
         cZZ5ID   := padl(XSD2->ZZ5_ID,10,'0')
         nOrder   := XSD2->ZZ5_ORDER
         cWCode   := XSD2->ZZ5_WCODE
         cInd     := padr(XSD2->ZZ5_INDCOD,3)
         cUBNum   := padr(XSD2->UB_NUM,6)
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
               cEmissao := subStr(cF2EMISSAO,1,4) + '-' + subStr(cF2EMISSAO,5,2) + '-' + subStr(cF2EMISSAO,7,2) + ' ' + SF2->F2_HORA+":00"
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
               cPostQry += '          invoice_code: \"' + alltrim(XSD2->D2_DOC) +'\"'
               cPostQry += '          invoice_value: ' + cValToChar(SF2->F2_VALBRUT) // VERIFICAR SE EH ESTE CAMPO OU F2_VALMERC
               cPostQry += '          invoice_discount: ' + cValToChar(SF2->F2_DESCONT)
               cPostQry += '          invoice_danfe_key: \"' + SF2->F2_CHVNFE +'\"'
               cPostQry += '          products:'
               cPostQry += '            ['
               dbSelectArea('SD2')
               do while !SD2->(eof()) .and. SD2->(D2_FILIAL + D2_DOC + D2_SERIE + D2_CLIENTE + D2_LOJA) == cFilSD2 + cNota + cSerie + cCliente + cLoja
                  //
                  dbSelectArea('SB1')
                  dbSetOrder(1)
                  dbSeek(cFilSB1 + SD2->D2_COD)
                  //
                  DbSelectArea("ZZ6")
                  DbSetOrder(1)  // filial+id+ean
                  dbseek(cFilZZ6+ cZZ5ID + SB1->B1_CODGTIN )
                  cPostQry += '              {'
                  cPostQry += '                ean: \"' + alltrim(SB1->B1_CODGTIN) +'\"'
                  cPostQry += '                invoice_amount: ' + cValToChar(SD2->D2_QUANT)
                  cPostQry += '                unit_discount_percentage: ' + cValToChar(zz6->zz6_descon)
                  cPostQry += '                unit_discount_value:' + cValToChar((zz6->zz6_vbruto*zz6->zz6_descon)/100)
                  cPostQry += '                unit_net_value:' + cValToChar(SD2->D2_TOTAL)
                  cPostQry += '              }'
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
            MEMOWRIT( "c:\temp\criainv.txt", cPostQry )
            oRest := fwRest():new(cUrl)
            oRest:setPath(cPath)
            oRest:setPostParams(cPostQry)
            lPost   := oRest:post(aHeader)
            cResult := oRest:getResult()
            oResult := jsonObject():new()
            oResult:fromJson(cResult)
            if lPost
               if type('oResult["id"]') <> 'U'
                  u_lfconout("Nota Enviada com sucesso "+cNota+"/"+cserie)
                  if !isblind()
                     alert("Nota Enviada com sucesso "+cNota+"/"+cserie)
                  endif   
                  dbSelectArea('ZZ5')
                  dbSetOrder(1)
                  if dbSeek(cFilZZ5 + cZZ5ID)
                     recLock('ZZ5',.F.)
                     ZZ5->ZZ5_STATUS := 'NOTAE'
                     ZZ5->ZZ5_TIMENF := dToS(date()) +" "+left(time(),6)
                     msUnlock()
                  endif
               else
                  u_lfconout("Erro ao enviar nota "+cNota+"/"+cserie)
                  if !IsBlind()
                     alert("Erro ao enviar nota "+cNota+"/"+cserie)
                  endif   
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
return lPost
//***************************************************
