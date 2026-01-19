#INCLUDE "rwmake.ch"

User Function VED906()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED906 º Autor  Adriano³                       º Data ³  07/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Travar a inclusão de um pedido para clientes de municípios que não podem ser protestados.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Faturamento                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

_NomePrg  := funname()//410 415  
  
_cRet := ""
if _NomePrg = "MATA415"
	If EMPTY(M->CJ_LOJA)
		Return(_cRet)
	EndIf
	_cRet := M->CJ_CLIENTE 
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+M->CJ_CLIENTE+M->CJ_LOJA ,.T.)
	if SA1->A1_PROTEST = "2"
		MsgBox("ESTE CLIENTE NÃO PODE SER PROTESTADO VERIFIQUE OS PAGAMENTOS DO MESMO","AP6","INFO")
	endif
elseif _NomePrg = "MATA410" .OR. _NomePrg = "VED911"   
	If EMPTY(M->C5_LOJACLI)
		Return(_cRet)
	EndIf
	_cRet := M->C5_CLIENTE 
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+M->C5_CLIENTE+M->C5_LOJACLI ,.T.)
	if SA1->A1_PROTEST = "2"
		MsgBox("ESTE CLIENTE NÃO PODE SER PROTESTADO VERIFIQUE OS PAGAMENTOS DO MESMO","AP6","INFO")
	endif
elseif _NomePrg != "RPC" 
	If EMPTY(M->UA_LOJA)
		Return(_cRet)
	EndIf
	_cRet := M->UA_CLIENTE 
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+M->UA_CLIENTE+M->UA_LOJA ,.T.)
	if SA1->A1_PROTEST = "2"
		MsgBox("ESTE CLIENTE NÃO PODE SER PROTESTADO VERIFIQUE OS PAGAMENTOS DO MESMO","AP6","INFO")
	endif		
endif   
 
Return(_cRet)