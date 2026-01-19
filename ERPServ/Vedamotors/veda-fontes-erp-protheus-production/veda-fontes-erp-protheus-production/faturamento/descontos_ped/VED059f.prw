#INCLUDE "rwmake.ch"

User Function VED059f

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºDescricao ³ VALIDACAO MOEDA NA DIGITACAO DO PEDIDO                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Sigafat                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


cNome := FunName()
_cRet := " "
if cNome = "MATA415"   
	_cRet := M->CK_PRODUTO
	DbSelectArea("DA1")
	DbSetOrder(1)
	if DbSeek(xFilial("DA1")+M->CJ_TABELA+M->CK_PRODUTO)
		if DA1->DA1_MOEDA <> M->CJ_MOEDA
			MsgBox("A Moeda utilizado no Orcamento e diferente da Tabela Preco.","ATENCAO","STOP")
			_cRet := " "
		endif
	else
		MsgBox("Produto nao Encontrado na Tabela de Preco utilizada.","ATENCAO","STOP")
		_cRet := " "
	endif         
elseif cNome = "MATA410" .OR. cNome = "VED911" 
	_cRet := M->C6_PRODUTO       
	DbSelectArea("DA1")
	DbSetOrder(1)
	if DbSeek(xFilial("DA1")+M->C5_TABELA+M->C6_PRODUTO)
		if DA1->DA1_MOEDA <> M->C5_MOEDA
			MsgBox("A Moeda utilizado no Pedido e diferente da Tabela Preco.","ATENCAO","STOP")
			_cRet := " " 
		endif
	else
		MsgBox("Produto nao Encontrado na Tabela de Preco utilizada.","ATENCAO","STOP")
		_cRet := " "
	endif 
elseif cNome != "RPC" 
	_cRet := M->UB_PRODUTO       
	DbSelectArea("DA1")
	DbSetOrder(1)
	if DbSeek(xFilial("DA1")+M->UA_TABELA+M->UB_PRODUTO)
		if DA1->DA1_MOEDA <> M->UA_MOEDA
			MsgBox("A Moeda utilizado no Pedido e diferente da Tabela Preco.","ATENCAO","STOP")
			_cRet := " " 
		endif
	else
		MsgBox("Produto nao Encontrado na Tabela de Preco utilizada.","ATENCAO","STOP")
		_cRet := " "
	endif 		
endif  

Return(_cRet)
