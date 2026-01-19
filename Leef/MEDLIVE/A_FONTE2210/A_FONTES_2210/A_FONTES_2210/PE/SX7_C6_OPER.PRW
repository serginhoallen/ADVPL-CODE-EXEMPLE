#INCLUDE "PROTHEUS.CH"
USER FUNCTION GATC6OPER
   // machado - Leef - Gatilho C6_OPER SEQ 001
   // evita o erro Variable Does Not Exist bRefresh
   // https://www.supeerp.com.br/forum/display_topic_threads.asp?ForumID=1&TopicID=54854&PagePosition=1
   // https://www.helpfacil.com/FORUM/display_printer_threads.asp?ForumID=1&TopicID=43552
   // deixou de ser chamada em 01/06/23 as 10:25 pois corrigi o gatilho cfe
   // documentação  https://tdn.totvs.com/display/public/PROT/MaTesInt+-+Processamento+de+TES+Inteligente
   // ch 65944 - Machado 
   // a correcao acima deu problema para preencher o C6_CF, entao esta correção voltou a ser usada em
   // 02/06/23 as 15:00 hs
   // ch 66387 - 26/06/23 - Machado
   // identificada falha na obtenção do produto via m->c6_produto. criei q variavel cC6Produto epegeui o codigo da aCols.
   // testado por renata.
   local cTES:= ""
   local nLocProd:= aScan(aHeader, {|x| x[2] == 'C6_PRODUTO'})
   local cC6Produto:=acols[n][nLocProd]
   Private bRefresh:={||}
   //cTES:=MaTesInt(2,,M->C5_CLIENT,M->C5_LOJAENT,If(M->C5_TIPO$'DB',"F","C"),M->C6_PRODUTO,"C6_TES")
   cTES:=MaTesInt(2,,M->C5_CLIENT,M->C5_LOJAENT,If(M->C5_TIPO$'DB',"F","C"),cC6PRODUTO,"C6_TES")
Return cTES
