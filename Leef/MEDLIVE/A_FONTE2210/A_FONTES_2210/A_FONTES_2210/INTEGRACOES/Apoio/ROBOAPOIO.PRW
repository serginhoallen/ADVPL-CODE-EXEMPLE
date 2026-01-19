//{IX} ================================================================================
//{IX} 000008 = User Function RoboApoio(aParam)  // Schedule resposta autom APOIO
//{IX} 000066 = static function RApoCcn(cZ7COD)  // copia para CCN - result=CCN/RSP
//{IX} 000205 = static function setaz8(cZ7COD,cZ8Robo)
//{IX} ================================================================================
#include "TOTVS.CH"
#include "TOPCONN.CH"
User Function RoboApoio(aParam)  // Schedule resposta autom APOIO
   // CH 66928 - Leef - Machado - 17/08/2023
   local cQuery  := ""
   local cLock   := ""                         // 12345678901234567
   local cVencMin:= dtos(date()-1)+" "+time()  // 20230817 11:18:00"
   local cAgora  := dtos(date())+" "+time()    // 20230817 11:18:00"
   Private cFilSZ7
   Private nTsVenc
   cLock    := 'ROBOAPO'+aParam[1]+aParam[2]
   u_lfconout(replicate("=",80))
   u_lfconout("INICIO ROBO RESP AUTOM APOIO Empresa/Filial "+aParam[1]+aParam[2])
   cLock:= "ROBOAPOIO"+alltrim(aParam[1])+alltrim(aParam[2])
   If !LockByName(cLock,.F.,.F.)
      u_lfconout("ROBO RESP AUTOM APOIO ja em uso-Processo interrompido para "+aParam[1]+aParam[2]+" ->RETURN")
      return .t.
   endif
   RpcSetType(3)
   lMac:=RpcSetEnv(aParam[1],aParam[2],,,"FAT")
   //---------------------------------------
   cFilSZ7:=xFilial("SZ7")
   nTsVenc:=getmv("LF_TSVENC")
   //cVencmin:=substr(cVencmin,01,4)+"-"+substr(cVencmin,05,2)+"-"+substr(cVencmin,07,2)+substr(cVencmin,09,9)+".000"
   cVencMin:=u_TSDTVEN(date()-1, time(), 0 )
   cAgora  :=u_TSDTVEN(date(), time(), 0       )
   //---------------------------------------
   cQuery:="SELECT Z7_COD, Z7_CODBION, Z7_TSVENC"+CRLF
   cQuery+=" FROM "+retsqlname("SZ7")+" Z7 "+CRLF
   cQuery+=" INNER JOIN "+retsqlname("SZ8")+" Z8 ON (Z7_FILIAL=Z8_FILIAL AND Z7_COD=Z8_COD AND Z8_PROD<>'' "+CRLF
   cQuery+="    AND Z8_ROBO='SIM' AND Z8.D_E_L_E_T_<>'*')"+CRLF
   cQuery+=" WHERE Z7_FILIAL='"+xFilial("SZ7")+"' AND Z7_TSVENC>='"+cVencmin+"' AND Z7_TSVENC<='"+cAgora+"'"+CRLF
   cQuery+="    AND Z7_PRTINT='APO' AND Z7.D_E_L_E_T_<>'*'  AND Z7_VEND1=''"+CRLF
   cQuery+=" GROUP BY Z7_COD, Z7_CODBION, Z7_TSVENC"+CRLF
   cQuery+=" ORDER BY Z7_COD"
   u_lfconout(cQuery)
   tcquery cquery new alias "QSZ7"
   dbgotop()
   if eof()
      u_lfconout("Nenhuma cotacao apta para resposta automatica.")   
   else
      COUNT TO nZ7Cot
      dbgotop()
      u_lfconout(str(nZ7Cot,4,0)+" cotacoes aptas para resposta automatica.")      
   endif
   do while !eof()
      dbselectarea("SZ7")
      dbsetorder(2)
      dbseek(cFilSZ7+QSZ7->Z7_COD)
      if !found() 
         u_lfconout("Respondendo "+QSZ7->Z7_COD+" Vencimento "+QSZ7->Z7_TSVENC)   
         dbselectarea("QSZ7")
         dbskip()
         LOOP
      endif   
      if empty(sz7->z7_cond)
         reclock("SZ7", .f.)
         sz7->z7_cond:='008'  // cleiton via whats em 18/08/23
         msunlock()
      endif
      if !("RBC -"$sz7->z7_obs)
         // cleiton via whats em 18/08/23
         reclock("SZ7", .f.)
         sz7->z7_obs:= alltrim(sz7->z7_obs)+" RBC - Contato Comercial: (51) 3718-7600 | E-mail: comercialmedlive@medlive.com.br | ATENCAO: Pedido sujeito a analise"+;
         " do financeiro. Em casos de urgencia, favor entrar em contato. Prazo de entrega cotado em dias uteis nao corridos!"
         msunlock()
      endif
      u_lfconout("Respondendo "+QSZ7->Z7_COD+" Vencimento "+QSZ7->Z7_TSVENC)
      lRet:=U_FA105WS(QSZ7->Z7_COD,,.T.)  // envia resposta
      if lRet
         u_lfconout("Respondida "+QSZ7->Z7_COD)
         dbselectarea("SZ7")
         dbsetorder(2)
         dbseek(cFilSZ7+QSZ7->Z7_COD)
         RApoCcn(QSZ7->Z7_COD)  // copia para o CCN
         //CCN=respondido e copiado pro CCN
         //RSP=respondido mas nao copiado pro CCN
      else
         //ERR=erro ao enviar resposta
         u_lfconout("NAO Respondida "+QSZ7->Z7_COD)
         setaz8(QSZ7->Z7_COD,'ERR')
      endif
      dbselectarea("QSZ7")
      dbskip()
   enddo
   dbclosearea()
   u_lfconout("FIM ROBO RESP AUTOM APOIO Empresa/Filial "+aParam[1]+aParam[2])
   u_lfconout(replicate("=",80))
return
//************************************
static function RApoCcn(cZ7COD)  // copia para CCN - result=CCN/RSP
   // leef - machado - 17/08/2023
   // gera SZ7 -> CCN    // SZ7->SUA  SZ8->SUB
   // use apenas no roboapoio.prw
   //-------------------------------------------
   local filsua :=xfilial("SUA")
   local filsuB :=xfilial("SUB")
   local filsZ8 :=xfilial("SZ8")
   local filsA1 :=xfilial("SA1")
   local filsUS :=xfilial("SUS")
   local filsB1 :=xfilial("SB1")
   local filSA3 :=xfilial("SA3")
   local cFilSZ7:=xfilial("SZ7")
   local cVendedor:="000204"  // ROBO COMERCIAL/ROBOCOM
   local uanum  :=""
   local ultitem:="00"
   local itemtot:=0
   local ccnarea:=getarea()
   //
   dbselectarea("SZ7")
   dbsetorder(2)
   dbseek(cFilSZ7+cZ7Cod)
   //
   // ja passa a cotação pro robo
   // acha vendedor
   dbSelectArea("SA3")
   dbSetOrder(1)  // filial+cod
   dbSeek(filsa3+cVendedor)
   //
   dbselectarea("SZ7")
   reclock("SZ7",.f.)
   sz7->z7_vend1  :=SA3->A3_COD
   sz7->z7_usuario:=sa3->a3_NREDUZ
   MSUNLOCK()
   // verifica se ja está no CCN
   DbSelectArea("SUA")
   Dbsetorder(14)  // filial+codbio
   dbseek(FILSUA+sz7->z7_codBION)
   If found()
      if sua->UA_VEND=='000204'
         u_lfconout("Ja presente na SUA como "+sua->ua_num+" no vendedor "+sua->UA_VEND)
         setaz8(cZ7COD,'CCN')
         RESTAREA(CNNAREA)
         return
      else
         u_lfconout("Ja presente na SUA como "+sua->ua_num+" no vendedor "+sua->UA_VEND)
         setaz8(cZ7COD,"RSP")
         RESTAREA(CNNAREA)
         return
      endif
   endif
   //posiciona no cliente
   dbselectarea("SA1")
   dbsetorder(1)
   dbseek(filsa1+sz7->z7_cliente+sz7->z7_loja)
   //posiciona nos prospects
   dbselectarea("SUS")
   dbsetorder(1)
   dbseek(filsus+sz7->z7_cliente+sz7->z7_loja)
   // grava SUA
   uanum:=GetSXENum("SUA", "UA_NUM")
   ConfirmSx8()
   dbselectarea("SUA")
   reclock("SUA",.t.)
   SUA->UA_FILIAL := filSUA
   SUA->UA_NUM    := uanum
   sua->ua_codbion:= sz7->z7_codBION
   SUA->UA_EMISSAO:= dDatabase
   SUA->UA_VEND   := sa3->a3_cod
   SUA->UA_MVEND  := sa3->A3_NOME
   SUA->UA_CLIENTE:= sz7->z7_cliente
   SUA->UA_LOJA   := sz7->z7_loja
   SUA->UA_MORIGEM:= '09'  // apoio ver SX5 1Z
   SUA->UA_PROSPEC:= (SZ7->Z7_TPCLIEN=='P')
   SUA->UA_DTLIM  := SZ7->Z7_DTVENC+2
   SUA->UA_VEND2  := if(SZ7->Z7_TPCLIEN=='P' .or. empty(SA1->A1_VEND2),"000127",SA1->A1_VEND2)
   SUA->UA_VOPE   := sa3->a3_cod
   if (SZ7->Z7_TPCLIEN=='C')
      SUA->UA_MVLCURT:=SA1->A1_MDIAVLT
   ENDIF
   SUA->UA_PRTINT :='APO'
   SUA->UA_LABINT :='APO'
   SUA->UA_STATINT:='003'
   MSUNLOCK()
   //
   u_lfconout("UA incluida "+uanum)
   //inclui itens
   dbselectarea("SZ8")
   dbsetorder(1)  // filial+cod+seq
   dbseek(filsz8+sz7->z7_cod)
   ultitem:='00'
   do while !eof() .and. sz7->z7_cod==sz8->z8_cod .and. sz7->z7_filial=sz8->z8_filial
      if !empty(sz8->z8_prod)
         DBselectarea("SB1")
         dbsetorder(1)
         dbseek(filSB1+sz8->z8_prod)
         //-------------------
         dbselectarea("SUB")
         novoitem:=soma1(ultitem)
         ultitem :=novoitem
         reclock("SUB",.t.)
         SUB->UB_FILIAL:=filSUB
         SUB->UB_ITEM  :=novoitem
         SUB->UB_NUM   :=uanum
         SUB->UB_CODBIO:=sz8->z8_COD
         SUB->UB_SEQBIO:=sz8->z8_seq
         SUB->UB_COTCLI:=SZ7->Z7_CODBION
         SUB->UB_PRDCLI:=SZ8->Z8_PRODBIO
         SUB->UB_ITEMPC :=PADL(ALLTRIM(sz8->z8_seq),6,'0')
         SUB->UB_PRODUTO:=sz8->z8_prod
         SUB->UB_DTVALID:=SB1->B1_MVALIDA
         SUB->UB_UM     :=SB1->B1_UM
         SUB->UB_QUANT  :=sz8->z8_quant
         SUB->UB_VRUNIT :=sz8->z8_prcunit
         SUB->UB_VLRITEM:=sz8->z8_quant*sz8->z8_prcunit
         SUB->UB_MPLUCRO:=sz8->z8_mplucro
         SUB->UB_PRESP  :=if(sz8->z8_prcunit==sz8->z8_prcesp,"S","N")
         SUB->UB_PRTINT :='APO'
         SUB->UB_LABINT :='APO'
         SUB->UB_STATINT:=if(sz8->z8_robo=='SIM','001','')
         SUB->UB_MODINT :="RAU"
         msunlock()
         u_lfconout("Item incluido "+sz8->z8_prod)
         itemtot:=itemtot+1
         dbselectarea("SZ8")
         RECLOCK( "SZ8", .f.)
         sz8->z8_robo:='CCN'
         msunlock()
      endif
      dbselectarea("SZ8")
      dbskip()
   enddo
   u_lfconout("Itens incluidos "+str(itemtot))
   reclock("SUA",.f.)
   SUA->UA_MNITECL:=itemtot
   msunlock()
   restarea(ccnarea)
return
//************************************
static function setaz8(cZ7COD,cZ8Robo)
   local cFilSZ8:=xFilial("SZ8")
   local aAreaZ8:=getarea()
   dbselectarea("SZ8")
   dbsetorder(1)
   dbseek(cFilSZ8+cZ7COD)
   do while !eof() .and. cZ7Cod==sz8->z8_cod .and. cFilSZ7=sz8->z8_filial
      reclock("SZ8", .f.)
      sz8->z8_robo:=cZ8Robo
      msunlock()
      dbskip()
   enddo
   restarea(aAreaZ8)
return
//************************************
User Function FilaRauto
   LOCAL cquery := ""
   local cfilsz7   :=xfilial("SZ7")
   local aFields  :={}
   Local aHead    := {}
   //
   Local dVende   := Date()
   Local dVenAte  := Date()
   Local cCotMl   := Space(Len(sz7->z7_cod))
   Local cCotBio  := Space(Len(sz7->z7_codbion))
   local aParambox:= {}
   local aRet     := {}
   local nTipo    := 0
   local cPort    := ""
   //
   Private cCadastro := "COTACOES NA FILA DO ROBO DE RESP AUTOMATICA - "
   Private aRotina := {}
   //
   aAdd( aParamBox, { 2, "Portal",      cPort, {"APO=APOIO", "SIN=SINTESE"},090, ".T.", .F.})
   AADD( aParamBox, { 1, "Vencimento de " , dVenDe , "@!", "", "", "", 50, .T. } )
   AADD( aParamBox, { 1, "Vencimento Ate ", dVenAte, "@!", "", "", "", 50, .T. } )
   AADD( aParamBox, { 1, "Cotacao ML"  , cCotMl , "@!", "", "", "", 50, .F. } )
   AADD( aParamBox, { 1, "Cotacao ", cCotBio, "@!", "", "", "", 50, .F. } )
   aAdd( aParamBox ,{ 3, "Abrangencia :"  ,1,{"Respondidas", "A Responder","Problematicas", "Era e Nao Foram"},100,"",.F.})
   If ParamBox(aParamBox, "Monitor de Resp Automatica", @aRet)
      nPort   := aRet[01]
      dVenDe  := aRet[02]
      dVenAte := aRet[03]
      cCotML  := aRet[04]
      cCotBio := aRet[05]
      nTipo   := aRet[06]
   Else
      return
   Endif
   if nPort=="APO"
      cZ7PrtInt:="APOIO"
   elseif nPort=="SIN"
      cZ7PrtInt:="SINTESE"
   endif
   cCadastro:=cCadastro+cZ7PrtInt
   //
   if nTipo==1
      // ULTIMAS RESPONDIDAS
      cQuery:="SELECT Z7_COD AS CODBIO "
      cQuery+=" , Z7_COD, Z7_CODBION, Z7_DTVENC, Z7_HRVENC, Z7_CLIENTE, Z7_LOJA, Z7_HOSPNOM, Z7_UFCLI, Z7_TIMBRE, Z7_TSVENC "
      cQuery+=" , Z8_PROD, Z8_DESC, Z8_QUANT, Z8_PRCUNIT, Z8_MPLUCRO, Z8_TSRECAL, Z8_ROBO "
      cQuery+=" , UA_NUM, UA_BIOCONF"
      cQuery+=" FROM "+retsqlname("SZ7")+" Z7"
      cQuery+="  INNER JOIN "+retsqlname("SZ8")+" Z8 ON (Z7_FILIAL=Z8_FILIAL AND Z7_COD=Z8_COD AND Z8.D_E_L_E_T_<>'*' AND Z8_PROD<>'' AND (Z8_ROBO='CCN' OR Z8_ROBO='RSP'))"
      cQuery+="  LEFT JOIN "+retsqlname("SUA")+" UA ON (Z7_FILIAL=UA_FILIAL AND Z7_CODBION=UA_CODBION AND UA.D_E_L_E_T_<>'*')"
      cQuery+="  WHERE Z7_DTVENC>='"+dtos(dvende)+"' AND Z7_DTVENC<='"+dtos(dvenate)+"'"
      cQuery+="  AND Z7_PRTINT='"+left(cZ7PrtInt,3)+"' AND Z7_FILIAL='"+cFilSZ7+"'"
      if !empty(cCotML)
         cQuery+="  AND Z7_COD='"+cCotMl+"'"
      endif
      if !empty(cCotBio)
         cQuery+="  AND Z7_CODBION='"+cCotBio+"'"
      endif
      cQuery+="  ORDER BY Z7_TSVENC, Z7_CODBION"
   elseif nTipo==2
      // NA FILA PARA RESPONDER
      cQuery:="SELECT Z7_COD, Z7_CODBION, Z7_DTVENC, Z7_HRVENC, Z7_CLIENTE, Z7_LOJA, Z7_HOSPNOM, Z7_UFCLI, Z7_TIMBRE, Z7_TSVENC "
      cQuery+=" , Z8_PROD, Z8_DESC, Z8_QUANT, Z8_PRCUNIT, Z8_MPLUCRO, Z8_TSRECAL, Z8_ROBO "
      cQuery+=" FROM "+retsqlname("SZ7")+" Z7"
      cQuery+="  INNER JOIN "+retsqlname("SZ8")+" Z8 ON (Z7_FILIAL=Z8_FILIAL AND Z7_COD=Z8_COD AND Z8.D_E_L_E_T_<>'*' AND Z8_PROD<>'' AND Z8_ROBO='SIM')"
      cQuery+="  LEFT JOIN "+retsqlname("SUA")+" UA ON (Z7_FILIAL=UA_FILIAL AND Z7_CODBION=UA_CODBION AND UA.D_E_L_E_T_<>'*')"
      cQuery+="  WHERE Z7.D_E_L_E_T_<>'*' AND Z7_DTVENC>='"+dtos(dvende)+"' AND Z7_DTVENC<='"+dtos(dvenate)+"'"
      cQuery+="  AND Z7_PRTINT='"+left(cZ7PrtInt,3)+"' AND Z7_FILIAL='"+cFilSZ7+"'"
      if !empty(cCotML)
         cQuery+="  AND Z7_COD='"+cCotMl+"'"
      endif
      if !empty(cCotBio)
         cQuery+="  AND Z7_CODBION='"+cCotBio+"'"
      endif
      cQuery+="  ORDER BY Z7_TSVENC, Z7_CODBION"
   elseif nTipo==3
      // COM PROBLEMA ROBO='ERR' OU ROBO='---'
   elseif nTipo==4
      // ERAM E NAO FORAM, A1_RAUTO='SIM', B5_RAUTO='SIM', A1_EST$LF_UFRAUTO MAS UB_ROBO$'   ,NAO'
   endif
   TcQuery cquery new alias "QRSP"
   oTempTable := FWTemporaryTable():New( "TRB")
   //
   aadd(aFields,{"Z7COD"    ,"C",06,0})
   aadd(aFields,{"Z7CODBION","C",10,0})
   aadd(aFields,{"Z7DTVENC ","D",08,0})
   aadd(aFields,{"Z7HRVENC" ,"C",05,0})
   aadd(aFields,{"Z7CLIENTE","C",06,0})
   aadd(aFields,{"Z7LOJA"   ,"C",02,0})
   aadd(aFields,{"Z7UFCLI"  ,"C",02,0})
   aadd(aFields,{"Z7HOSPNOM","C",30,0})
   aadd(aFields,{"Z8PROD"   ,"C",15,0})
   aadd(aFields,{"Z8DESC"   ,"C",30,0})
   aadd(aFields,{"Z8QUANT"  ,"N",12,4})
   aadd(aFields,{"Z8PRCUNIT","N",12,6})
   aadd(aFields,{"Z8MPLUCRO","N",11,4})
   aadd(aFields,{"Z7TIMBRE" ,"C",15,0})
   aadd(aFields,{"Z8TSRECAL","C",15,0})
   aadd(aFields,{"UANUM"    ,"C",06,0})
   aadd(aFields,{"UABIOCONF","C",20,0})
   //
   oTemptable:SetFields( aFields )
   oTempTable:AddIndex("1", {"Z7DTVENC", "Z7HRVENC","Z7CODBION"} )
   oTempTable:AddIndex("2", {"Z7CODBION"} )
   oTempTable:AddIndex("3", {"Z7COD"} )
   oTempTable:AddIndex("4", {"Z7UFCLI","Z7DTVENC", "Z7HRVENC","Z7CODBION"} )
   oTempTable:Create()
   DBSELECTAREA( "QRSP" )
   dbgotop()
   do while !qrsp->(eof())
      DbSelectArea("TRB")
      RecLock("TRB",.t.)
      trb->Z7COD    :=QRSP->z7_cod
      trb->Z7CODBION:=QRSP->z7_codbion
      trb->Z7DTVENC :=STOD(QRSP->z7_dtvenc)
      trb->Z7HRVENC :=QRSP->z7_hrvenc
      trb->Z7CLIENTE:=QRSP->z7_cliente
      trb->Z7LOJA   :=QRSP->z7_loja
      trb->Z7HOSPNOM:=QRSP->z7_hospnom
      trb->Z7TIMBRE :=QRSP->z7_timbre
      trb->Z7UFCLI  :=QRSP->z7_ufcli
      trb->Z8PROD   :=QRSP->z8_prod
      trb->Z8DESC   :=QRSP->z8_desc
      trb->Z8QUANT  :=QRSP->z8_quant
      trb->Z8PRCUNIT:=QRSP->z8_prcunit
      trb->Z8MPLUCRO:=QRSP->z8_mplucro
      trb->Z8TSRECAL:=QRSP->z8_tsrecal
      if ntipo==1
         trb->UANUM    :=qrsp->UA_NUM
         trb->UABIOCONF:=qrsp->UA_BIOCONF
      endif
      MsUnlock()
      dbselectarea("QRSP")
      dbskip()
   enddo
   DbSelectArea("QRSP")
   dbclosearea()
   DbSelectArea("TRB")
   dbgotop()
   //             T�tulo,            Campo,           Tipo, Tamanho,           Decimal, Picture
   AAdd( aHead, { "Cod ML"     , {|| trb->Z7COD }    ,"C", 06   , 0, "" } )
   AAdd( aHead, { "Cod Bionexo", {|| trb->Z7CODBION },"C", 10   , 0, "" } )
   AAdd( aHead, { "Dt Vencim"  , {|| trb->Z7DTVENC } ,"D", 08   , 0, "" } )
   AAdd( aHead, { "Hr Vencim"  , {|| trb->Z7HRVENC } ,"C", 05   , 0, "" } )
   AAdd( aHead, { "Cod Cli"    , {|| trb->Z7CLIENTE },"C", 06   , 0, "" } )
   AAdd( aHead, { "Loja"       , {|| trb->Z7LOJA   } ,"C", 02   , 0, "" } )
   AAdd( aHead, { "UF"         , {|| trb->Z7UFCLI  } ,"C", 02   , 0, "" } )
   AAdd( aHead, { "Nome"       , {|| trb->Z7HOSPNOM },"C", 30   , 0, "" } )
   AAdd( aHead, { "Produto"    , {|| trb->Z8PROD   } ,"C", 15   , 0, "" } )
   AAdd( aHead, { "Descricao"  , {|| trb->Z8DESC   } ,"C", 30   , 0, "" } )
   AAdd( aHead, { "Quantid"    , {|| trb->Z8QUANT   },"N", 12   , 4, "@e 999,999.9999" } )
   AAdd( aHead, { "Vlr.Unit"   , {|| trb->Z8PRCUNIT} ,"N", 12   , 6, "@e 9,999.999999" } )
   AAdd( aHead, { "Margem"     , {|| trb->Z8MPLUCRO },"N", 11   , 4, "@e 999,999.9999" } )
   AAdd( aHead, { "Inc no Prt" , {|| trb->Z7TIMBRE } ,"C", 15   , 0, "" } )
   AAdd( aHead, { "Ult.Atu Prc", {|| trb->Z8TSRECAL },"C", 15   , 0, "" } )
   AAdd( aHead, { "CodCot CCN" , {|| trb->UANUM    } ,"C", 06   , 0, "" } )
   AAdd( aHead, { "Liberacao"  , {|| trb->UABIOCONF },"C", 20   , 0, "" } )
   AAdd( aRotina,{"Visualizar","AxVisual",0,2})
   //
   //aFiltro:={}
   //for nn:=1 to len(ahead)
   //   aadd(aFiltro, {aFields[nn,1],aHead[nn,1],aFields[nn,2], aFields[nn,3],aFields[nn,4], aHead[nn,6]})
   //next
   //
   MBrowse(,,,,"TRB",aHead,,,,,,"","")
   DbSelectArea("TRB")
   dbclosearea()
   oTempTable:Delete()
Return
//************************************
