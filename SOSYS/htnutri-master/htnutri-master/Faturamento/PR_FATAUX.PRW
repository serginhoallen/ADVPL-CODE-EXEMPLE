//{HT} ================================================================================
//{HT} 000004 = User Function CLRWMS
//{HT} ================================================================================
User Function CLRWMS
   Alert("Esta rotina remove qualquer bloqueio WMS na SC9 nesta empresa.")
   cQuery := "SELECT C9_FILIAL, C9_PEDIDO, C9_ITEM, C9_SEQUEN, C9_PRODUTO"
   cQuery += " FROM  SC9010 "
   cQuery += " WHERE C9_FILIAL='"+xFILIAL('SC9')+"'"
   cQuery += " AND C9_BLWMS<>' '"
   cQuery += " AND D_E_L_E_T_=' '"
   cQuery := ChangeQuery(cQuery)
   DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TWMS",.T.,.T.)
   Dbselectarea("TWMS")
   Dbgotop()
   DO WHILE !EOF()
      dbselectarea("SC9")
      dbsetorder(1)
      dbseek(twms->c9_filial+twms->c9_pedido+twms->c9_item+twms->c9_sequen+twms->c9_produto)
      if found()
         reclock("SC9",.f.)
         sc9->c9_blwms:=""
         msunlock()
         alert("Desbloqueado : "+twms->c9_pedido)
      endif
      Dbselectarea("TWMS")
      dbskip()
   ENDDO
   alert("OK, processo concluído !")
   Dbselectarea("TWMS")
   dbclosearea()
RETURN .T.
