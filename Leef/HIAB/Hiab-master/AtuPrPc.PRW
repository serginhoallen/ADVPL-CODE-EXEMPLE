#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#DEFINE CRLF CHR(13)+CHR(10)
user function AtuPrPC
   //---------------------------------------------
   // Leef - Machado - 18/02/2021
   // Atualiza preco unitario nos pedidos de compra nao liberados
   // Chamada em Outras Acoes da tabela de preco
   // via CM010MNU - AIA Posicionada
   //---------------------------------------------
   local qry
   local pcarea:=getarea()
   local nomfor:=""
   Private filaia:=xFilial("AIA")
   Private filaib:=xFilial("AIB")
   Private filsc7:=xFilial("SC7")
   Private filsa2:=xFilial("SA2")
   Private filsb1:=xFilial("SB1")
   nomfor:=posicione("SA2",1,filsa2+aia->aia_codfor+aia->aia_lojfor,"A2_NREDUZ")
   //-------------------------------------
   if !MsgNoYes("Fornecedor : "+aia->aia_codfor+" "+nomfor+" ?","Atualizar Pedidos de Compra De ?")
      Return
   endif   
   if !MsgNoYes("Esta rotina atualizara os precos nos pedidos de compra NAO LIBERADOS.","Confirma ?")
      Return
   endif   
   // seleciona pedidos nao liberados do fornecedor
   qry:="SELECT C7_NUM,C7_ITEM,C7_PRODUTO,C7_QUANT,C7_PRECO,C7_EMISSAO, C7_COND, C7_FILENT, C7_CODTAB "+CRLF
   qry+=" FROM "+RETSQLNAME("SC7")+" C7 "+CRLF
   qry+=" INNER JOIN "+RETSQLNAME("SB1")+" B1 ON (B1_FILIAL='"+filsb1+"' AND B1_COD=C7_PRODUTO AND B1_MSBLQL<>'1' AND B1.D_E_L_E_T_=' ')"+CRLF
   qry+=" WHERE C7_FILIAL='"+FILSC7+"' AND C7_FORNECE='"+aia->aia_codfor+"' AND C7_LOJA='"+aia->aia_lojfor+"'"+CRLF
   qry+=" AND C7_CONAPRO<>'L' AND C7_ENCER=' ' AND C7_QUJE=0 AND C7.D_E_L_E_T_=' ' AND C7_RESIDUO<>'S'"+CRLF
   qry+=" AND C7_CODTAB='"+aia->aia_codtab+"'"
   qry+=" ORDER BY C7_NUM, C7_ITEM"+CRLF
   //memowrite("c:\temp\qatuprpc.txt", qry)
   TCQUERY qry NEW ALIAS 'XSC7'
   dbgotop()
   Processa( {|| AtuPrc01() }, "Aguarde...", "Atualizando Pedidos de Compra..",.F.)
   dbselectarea("XSC7")
   dbclosearea()
   restarea(pcarea)
Return
//*****************************************************
static function AtuPrc01   
   local nTotal:=0
   local nopc  :=4
   local c7num :=""
   local acabec:={}
   local alinha:={}
   local aitens:={}
   local chave :=aia->aia_filial+aia->aia_codfor+aia->aia_lojfor
   local pedaj :=0
   Private lMsErroAuto:=.f.
   dbselectarea("XSC7")
   dbgotop()
   Count To nTotal
   ProcRegua(nTotal)
   dbgotop()
   do while !eof()
      IncProc() 
      c7num :=xsc7->C7_NUM
      acabec:={}
      aitens:={}
      aadd(aCabec,{"C7_NUM"    ,c7num          })
      aadd(aCabec,{"C7_FORNECE",aia->aia_codfor})
      aadd(aCabec,{"C7_LOJA"   ,aia->aia_lojfor})
      aadd(aCabec,{"C7_EMISSAO",stod(xsc7->c7_emissao)})
      aadd(aCabec,{"C7_COND"   ,xsc7->c7_cond  })
      aadd(aCabec,{"C7_CONTATO","AUTO" })
      aadd(aCabec,{"C7_FILENT" ,xsc7->c7_filent})
      do while !eof() .and. c7num==xsc7->C7_NUM
         // pesquisa em AIB para ver se trocou o preco
         dbselectarea("AIB")
         dbsetorder(2)  // filial+codfor+lojfor+codtab+codpro
         dbseek(chave+XSC7->C7_CODTAB+xsc7->c7_produto)
         if found() .and. xsc7->c7_preco<>aib->aib_prccom
            aLinha := {}
            aadd(aLinha,{"C7_ITEM"   ,xsc7->c7_item   ,Nil})
            aadd(aLinha,{"C7_PRODUTO",xsc7->c7_produto,Nil})
            aadd(aLinha,{"C7_PRECO"  ,aib->aib_prccom,Nil})
            aadd(aLinha,{"C7_TOTAL"  ,xsc7->c7_quant*aib->aib_prccom ,Nil})
            aAdd(aLinha,{"LINPOS"    ,"C7_ITEM" ,xsc7->c7_item})
            aAdd(aLinha,{"AUTDELETA" ,"N" ,Nil})
            aadd(aItens,aLinha)
         endif
         dbselectarea("XSC7")
         dbskip()
      enddo   
      if len(aitens)>0
         MSExecAuto({|a,b,c,d,e| MATA120(a,b,c,d,e)},1,aCabec,aItens,nOpc,.F.)
         If lMsErroAuto
            alert("Erro na alteracao!","Pedido "+c7num)
            MostraErro()
         else
            pedaj:=pedaj+1   
         EndIf
      endif
      dbselectarea("XSC7")
   enddo
   alert("Foram ajustados "+str(pedaj,3,0)+" pedidos.")
Return
//*****************************************************   
