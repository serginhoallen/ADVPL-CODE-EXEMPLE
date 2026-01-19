//{IX} ================================================================================
//{IX} 000004 = user function SE5FI080  // email se nao foi usado NDF
//{IX} ================================================================================.
user function SE5FI080  // email se nao foi usado NDF
   // machado - leef - 18/11/19
   // Esse ponto de entrada está localizado na função A050DupPag (Atualização de títulos a pagar);
   // seu objetivo é efetuar atualizações no SE2.
   // -------------------------------------------------------
   local valndf     :=u_avisaNDF(se2->e2_fornece, se2->e2_loja,1)
   local areamail   :=getarea()
   local ListEm     :=""
   Local cAccount   := Alltrim(GetMV("MV_RELACNT"))  // "gt.relatorios.protheus@gmail.com" //
   Local assunto
   Local corpo
   private filzla   :=xfilial("ZLA")
   p1:=paramixb[1]
   p2:=paramixb[2]
   if valndf<=0
      restarea(areamail)
      return p1
   endif
   dbSelectArea('ZLA')
   dbgotop()
   while !(EOF())
      IF ZLA->ZLA_CODIGO=='002' .and. zla->zla_filial==filzla
         ListEm := listem+alltrim(ZLA->ZLA_EMAIL)+";"
      endif
      dbskip()
   enddo
   listem:=strtran(listem,";;",";")             // previne erros de concatenação
   listem:=left(listem,len(alltrim(listem))-1)  // tira o ultimo ;
   //
   //listem:="machado@leef.com.br"
   //
   assunto:="NDFs Não utilizados em Pagamento a Fornecedor"
   corpo:='<!DOCTYPE html><html><head><meta charset="UTF-8"/><title>Document</title></head><body>'
   corpo:=corpo+replicate("-",80)+"<br>"
   corpo:=corpo+"Filial : "+se2->e2_filial+"-"+FWFilialName()+"<br>"
   corpo:=corpo+replicate("-",80)+"<br>"
   corpo:=corpo+"Fornecedor : "+sa2->a2_cod+"-"+sa2->a2_nome+"<br>"
   corpo:=corpo+"Titulo Pago"+"<br>"
   corpo:=corpo+replicate("-",80)+"<br>"
   corpo:=corpo+"Prefixo.: "+se2->e2_prefixo+"<br>"
   corpo:=corpo+"Numero..: "+se2->e2_num+"<br>"
   corpo:=corpo+"Parcela.: "+se2->e2_parcela+"<br>"
   corpo:=corpo+"Valor...: "+transform(se2->e2_valor,"@E 99,999,999.99")+"<br>"
   corpo:=corpo+"<br>"
   corpo:=corpo+"Saldo de NDFs : "+transform(valndf, "@E 99,999,999.99")+"<br>"
   corpo:=corpo+replicate("-",80)+"<br>"
   corpo:=corpo+"<br>"
   corpo:=corpo+"Este email é enviado automaticamente para os destinatários do grupo 002"+"<br>"
   corpo:=corpo+"Tabela ZLA"+"<br>"
   corpo:=corpo+"</body></html>"
   //StaticCall(RELPONTOE, ENVIAMAIL,cAccount, cPassword, cServer, cAccount, ListEm, assunto, corpo)
   StaticCall(RELIRREG, ENVMAIL, cAccount, ListEm, "", "", assunto, corpo, "")
   restarea(areamail)
return p1
