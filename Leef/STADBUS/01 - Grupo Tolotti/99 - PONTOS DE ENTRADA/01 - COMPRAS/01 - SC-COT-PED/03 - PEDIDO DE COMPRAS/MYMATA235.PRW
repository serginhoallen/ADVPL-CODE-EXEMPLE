#Include 'Protheus.ch'
#Include "TopConn.ch"
// --------------------------------------------------------------
// Encapsulamento da MATA235 para contornar o bug do Protheus que gera SCR para pedidos com residuo. 
// Leef - Machado - 10/06/20 - Chamado 48095
// Chamado TOTVS 8979769 - Não resolvido.
// --------------------------------------------------------------
User function mymt235
   local qry
   local crsjustif:="Apagado por MYMT235 em "+dtoc(date())+" "+time()
   Iw_MsgBox("Chamada Personalizada Para Remover SCR Após Eliminar Residuos","MYMT235-ELIMINAR RESIDUOS","INFO")
   MATA235()
   // verifica se foram gerados SCR pra nao perder tempo
   qry:="SELECT CR_FILIAL, CR_NUM" 
   qry+=" FROM "+retsqlname("SCR")+" CR "
   qry+=" INNER JOIN "+RETSQLNAME("SC7")+" C7 ON (CR_FILIAL=C7_FILIAL AND CR_NUM=C7_NUM AND C7.D_E_L_E_T_=' ' AND C7_RESIDUO='S' AND C7_ENCER='E')"
   qry+=" WHERE CR_DATALIB='' AND CR_FILIAL='"+XFILIAL("SCR")+"'"
   qry+=" AND CR.D_E_L_E_T_=' '"
   TCQUERY Qry NEW ALIAS 'MT235'
   DBGOTOP()
   if empty(mt235->CR_NUM) .or. eof()
      Iw_MsgBox("Não foi necessario limpar SCR","Tudo OK","INFO")
      dbclosearea()
   else 
      dbclosearea()
      Iw_MsgBox("O processo levará alguns minutos, clique OK para continuar","Limpeza necessária", "INFO")
      cursorWait()  
      qry:="UPDATE "+retsqlname("SCR")+" SET D_E_L_E_T_='*', CR_SJUSTIF='"+crsjustif+"'"
      qry+=" FROM "+retsqlname("SCR")+" CR "
      qry+=" INNER JOIN "+RETSQLNAME("SC7")+" C7 ON (CR_FILIAL=C7_FILIAL AND CR_NUM=C7_NUM AND C7.D_E_L_E_T_=' ') "
      qry+=" WHERE CR_DATALIB='' AND CR_FILIAL='"+XFILIAL("SCR")+"'"
      qry+=" AND CR.D_E_L_E_T_=' ' AND C7_RESIDUO='S' AND C7_ENCER='E'"
      TCSQLExec(Qry)
      CursorArrow()
      alert("Limpeza concluida.")
   endif   
Return 