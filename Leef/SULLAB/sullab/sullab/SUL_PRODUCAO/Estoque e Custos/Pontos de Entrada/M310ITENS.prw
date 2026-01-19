#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH" 

User Function M310ITENS()
Local cProg := PARAMIXB[1]
Local aItens := PARAMIXB[2]
// u_zArrToTxt(aItens, .T., "\spool\aItensm310itens.txt")
If cProg == 'MATA410'    
//   MsgAlert("m310itens NO RETORNO DO MATA410 - PEDIDOS ")
Endif
Return(aItens)


