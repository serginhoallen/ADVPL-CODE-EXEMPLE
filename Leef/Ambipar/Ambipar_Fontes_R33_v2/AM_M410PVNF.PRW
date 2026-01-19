#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"

//***************************************************************************************
// PE M410PVNF - Consistir se o PV gerado é originado por contrato e se há outros 
// pedidos similares que possam ser aglutinados na mesma NF, apresentando mensagem
// de aviso ao usuário, dando opção de continuar ou não a geração da NF.
// EOB - Logithink - 01/02/2021
//*****************************************************************************
User Function M410PVNF
Local _aArea := GetArea()
Local nRegPed := PARAMIXB
Local cQuery := "", cEOL := Chr(13) + Chr(10)
Local lGerNF := .T.

If !EMPTY(SC5->C5_MDCONTR)
   // Verifica se existem pedidos em aberto do mesmo cliente + cond.pgto + ISS + Prestador + Contrato,
   // para avisar o usuário a possibilidade de aglutinação
   cQuery:="SELECT C5_NUM FROM "+RetSqlName("SC5")+ " SC5 "+ cEOL
   cQuery+="WHERE C5_FILIAL='"+SC5->C5_FILIAL+"' AND C5_CLIENTE='"+SC5->C5_CLIENTE+"' AND C5_LOJACLI="+ cEOL
   cQuery+="'"+SC5->C5_LOJACLI+"' AND C5_CONDPAG='"+SC5->C5_CONDPAG+"' AND C5_MUNPRES='"+SC5->C5_MUNPRES+"' "+ cEOL
   cQuery+="AND C5_ESTPRES='"+SC5->C5_ESTPRES+"' AND C5_MDCONTR='"+SC5->C5_MDCONTR+"' AND C5_INCISS="+ cEOL
   cQuery+="'"+SC5->C5_INCISS+"' AND C5_RECISS='"+SC5->C5_RECISS+"' AND C5_NOTA=' ' AND C5_BLQ = ' ' AND "+ cEOL
   cQuery+="R_E_C_N_O_ <> "+ALLTRIM(STR(nRegPed)) + " AND D_E_L_E_T_ = ' ' "

   dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"PEDS",.F.,.T.)
   If !PEDS->(Eof())
      cMsgAviso:= "Atenção! Foram encontrados os pedidos abaixo com os mesmos dados do pedido a ser faturado:" + cEOL 
      Do While !PEDS->(Eof())
         cMsgAviso += "Pedido: " + PEDS->C5_NUM + cEOL
         PEDS->(dbSkip())
      Enddo
      cMsgAviso+=cEOL + "Desta forma, não será possível realizar o faturamento deste pedido por esta rotina. "
      cMsgAviso+= "Favor acessar a rotina Documento de saída, a fim de aglutinar os pedidos, gerando uma NF "
      cMsgAviso+= "para cada contrato." + cEOL
      MsgInfo(cMsgAviso, "Pedido(s) para aglutinação")
      lGerNF := .F.
   EndIf
   PEDS->(dbCloseArea())
EndIf

RestArea(_aArea)

return lGerNF
