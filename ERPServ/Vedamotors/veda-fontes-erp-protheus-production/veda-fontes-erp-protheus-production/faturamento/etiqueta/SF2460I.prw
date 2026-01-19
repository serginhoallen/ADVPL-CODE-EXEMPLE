#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SF2460I   ºAutor  ³Microsiga           º Data ³  04/08/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ PE apos gravacao da NF para complemento de informacoes da  º±±
±±º          ³ NF                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function SF2460I()
***********************
/* Alterado por Fabricio Cargnin em 26/08/2016 e colocado no PE M460FIM fora da transação


Local aSave		:=SaveArea1({"SF2","SD2","SC5","SC6","SC9"})
Local cQryUpd	:=""

SC5->(DBSetOrder(1))
SC5->(DBSeek(xFilial("SC5")+SD2->D2_PEDIDO))

Reclock("SF2",.F.)
SF2->F2_REDESP:=SC5->C5_REDESP
SF2->(MSUnlock())

SC9->(DBSetOrder(1))
SC9->(DBSeek(xFilial("SC9")+SD2->D2_PEDIDO))

While SC9->(!Eof()).and.SC9->(C9_FILIAL+C9_PEDIDO)== SD2->(D2_FILIAL+D2_PEDIDO)  //// PE na marcação dos itens do pedido de vendas para gravar status do pedido como Faturado (Caso item esteja bloqueado no estoque também considera como faturado)
  If SC9->C9_VDEXPST<>"F" .and. !Empty(SC9->C9_BLEST)
		Reclock("SC9",.F.)
		SC9->C9_VDEXPST:="F"
		SC9->(MSUnlock())
  Endif
  SC9->(DBSkip())
End

/// Registra a nota fiscal nos registros de separação de pedidos
/// Conforme verificado com Expedição, tudo que está liberado na Z06 é enviado para nota atual

cQryUpd:=" UPDATE "+RetSqlName("Z06")+" SET Z06_NF = '"+SD2->D2_DOC+"',  Z06_SERIE = '"+SD2->D2_SERIE+"' "
cQryUpd+=" WHERE Z06_FILIAL = '"+xFilial("Z06")+"' AND Z06_PEDIDO = '"+SD2->D2_PEDIDO+"' AND Z06_STATUS = 'L' AND Z06_NF='  ' AND D_E_L_E_T_<>'*' "

TCSQLExec(cQryUpd)

///


RestArea1(aSave)

//Chamada para rotina de impressao de etiqueta
U_C2FATG01()

RestArea1(aSave)

U_C2VD003(.F.)

RestArea1(aSave)
*/

Return

//Revisao 000 - FABRICIO EDUARDO RECHE - 18/10/2013 - 'Criacao'
