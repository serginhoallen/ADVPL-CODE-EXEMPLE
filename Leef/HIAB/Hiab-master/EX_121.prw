//{IX} ================================================================================
//{IX} 000007 = User FUnction EXEC121()
//{IX} ================================================================================
#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TbiConn.ch"
#include "Topconn.ch"
User FUnction EXEC121()
   Local aCabec := {}
   Local aItens := {}
   Local aLinha := {}
   Local nOpc   := 4    // 3 - Inclusao, 4 - Alteração, 5 - Exclusão
   local cquery := ""
   local nomec7 :=retsqlname("SC7")
   local nomeB1 :=retsqlname("SB1")
   local filsC2 :=xfilial("SC2")
   local usuario:=retcodusr()
   PRIVATE lMsErroAuto := .F.
   //
   if usuario<>'000307'  // somente usuario leef.pm
      return 
   endif
   alert("exec 121")
   //
   cquery:="SELECT C7_NUM, C7_EMISSAO, C7_FORNECE, C7_LOJA, C7_COND, C7_CONTATO, C7_FILENT, C7_NOME "
   cquery+=" ,C7_ITEM, C7_PRODUTO, C7_QUANT, C7_PRECO, C7_TOTAL, C7_IPI, C7.R_E_C_N_O_ AS C7RECNO, C7_OP, C7_IPI"
   cquery+=" ,B1_IPI, B1_TIPO"
   cquery+=" FROM "+nomec7+" C7"
   cquery+=" INNER JOIN "+nomeb1+" B1 ON (SUBSTRING(C7_FILIAL,1,2)=B1_FILIAL AND C7_PRODUTO=B1_COD AND B1.D_E_L_E_T_<>'*' AND C7_IPI<>B1_IPI)"
   cquery+=" WHERE C7_QUJE<C7_QUANT"
   cquery+=" AND C7_ENCER=' ' AND C7_RESIDUO=' '"
   cquery+=" AND C7_FILIAL='"+xFilial("SC7")+"'"
   cquery+=" AND C7_EMISSAO<'20220505'"
   //
   //cquery+=" AND C7_NUM='026726'"
   //
   cquery+=" AND C7.D_E_L_E_T_=' '"
   cquery+=" AND B1_TIPO NOT IN ('BN','DE','GG','MO')"
   cquery+=" ORDER BY C7_NUM, C7_ITEM"
   conout(cquery)
   tcquery cquery new alias xsc7
   dbgotop()
   COUNT TO nsc7
   dbgotop()
   alert("Serao tratados "+str(nsc7)+" registros.")
   nOpc := 4
   ConOut("[EXEC121] "+replicate("-",80))
   ConOut("[EXEC121] "+"Serao tratados "+str(nsc7)+" registros.")
   do while !eof()
      c2quje:=0
      if !empty(xsc7->c7_op)
         DbSelectArea("SC2")
         dbsetorder(1)  // filial+num+item+sequen
         dbseek(filsc2+xsc7->c7_op)
         c2quje:=sc2->c2_quje
      endif
      dbSelectArea("XSC7")
      if c2quje>0
         ConOut("[EXEC121] antes do skip = "+xsc7->c7_num+" Item : "+xsc7->c7_item+" Produto : "+xsc7->c7_produto+" OP ENCERRADA")
         dbSelectArea("XSC7")
         dbskip()
         ConOut("[EXEC121] depois do skip = "+xsc7->c7_num+" Item : "+xsc7->c7_item+" Produto : "+xsc7->c7_produto)
         ConOut("[EXEC121] "+replicate("-",80))
         LOOP
      endif
      c7num :=xsc7->c7_num
      aCabec:={}
      aItens:= {}
      aadd(aCabec,{"C7_NUM"     ,xsc7->c7_num})
      aadd(aCabec,{"C7_EMISSAO" ,xsc7->c7_emissao})
      aadd(aCabec,{"C7_FORNECE" ,xsc7->c7_fornece})
      aadd(aCabec,{"C7_LOJA"    ,xsc7->c7_loja})
      aadd(aCabec,{"C7_COND"    ,xsc7->c7_cond})
      aadd(aCabec,{"C7_CONTATO" ,xsc7->c7_contato})
      aadd(aCabec,{"C7_FILENT"  ,xsc7->c7_filent})
      dbSelectArea("XSC7")
      do while !XSC7->(eof()) .and. c7num==xsc7->c7_num
         aLinha := {}
         aadd(aLinha,{"C7_ITEM"    ,xsc7->c7_item   ,Nil})
         aadd(aLinha,{"C7_PRODUTO" ,xsc7->c7_produto,Nil})
         aadd(aLinha,{"C7_QUANT"   ,xsc7->c7_quant  ,Nil})
         aadd(aLinha,{"C7_PRECO"   ,xsc7->c7_preco  ,Nil})
         aadd(aLinha,{"C7_TOTAL"   ,xsc7->c7_total  ,Nil})
         aadd(aLinha,{"C7_REC_WT"  ,xsc7->C7RECNO   ,Nil})
         aadd(aLinha,{"C7_IPI"     ,xsc7->b1_ipi    ,Nil})
         IF empty(xsc7->c7_nome)
            aadd(aLinha,{"C7_NOME"    ,alltrim(str(xsc7->c7_ipi)),Nil})
         endif   
         aAdd(aLinha,{"LINPOS"     ,"C7_ITEM"       ,xsc7->c7_item})
         aAdd(aLinha,{"AUTODELETA" ,"N"            ,Nil})
         conout("[EXEC121] "+"C7_NUM "+xsc7->c7_num+" C7_ITEM "+xsc7->c7_item+" C7_PRODUTO "+xsc7->c7_produto+" de "+alltrim(str(xsc7->c7_ipi))+" para "+alltrim(str(xsc7->b1_ipi)))
         aadd(aItens,aLinha)
         dbSelectArea("XSC7")
         dbskip()
      enddo  
      MSExecAuto({|a,b,c,d,e| MATA120(a,b,c,d,e)},1,aCabec,aItens,nOpc,.F.)
      If !lMsErroAuto
         ConOut("[EXEC121] Alterado PC: "+c7num)
      Else
         ConOut("[EXEC121] Erro na alteracao! "+c7num)
         MostraErro()
         lMsErroAuto:=.F.
      EndIf
      //ConOut("[EXEC121] depois do skip = "+xsc7->c7_num+" Item : "+xsc7->c7_item+" Produto : "+xsc7->c7_produto)
      ConOut("[EXEC121] "+replicate("-",80))
      dbSelectArea("XSC7")
      if eof()
         exit
      endif   
   enddo
   dbSelectArea("XSC7")
   dbclosearea()
   ConOut("[EXEC121] fim do processo")
   alert("fim do processo")
Return
