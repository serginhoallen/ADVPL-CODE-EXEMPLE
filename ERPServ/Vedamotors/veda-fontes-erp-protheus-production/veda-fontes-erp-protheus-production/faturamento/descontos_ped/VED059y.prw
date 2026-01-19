#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
User Function VED059y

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
cRet := " "

if cNome = "MATA415"         

	cRet := M->CK_PRODUTO   
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+M->CJ_CLIENTE+M->CJ_LOJA)

	if SA1->A1_B2B == "1" .AND.  M->CJ_TABELA <> "60 "
	
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+"60 "+M->CK_PRODUTO)
			MsgBox("Produto esta na Promocao. Utilize a Tabela 60.","STOP")
			cRet := " "
		endif 
	else
		if SA1->A1_B2B == "2" .AND.  M->CJ_TABELA <> "61 "
	
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"61 "+M->CK_PRODUTO)
				MsgBox("Produto esta na Promocao. Utilize a Tabela 61.","STOP")
				cRet := " "
			endif	  		
		endif
	endif

elseif cNome = "MATA410" .OR. cNome = "VED911" .OR.cNome = "MATA416"
	
	cRet := M->C6_PRODUTO              
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+M->C5_CLIENTE+M->C5_LOJACLI)

	if SA1->A1_B2B == "1" .AND.  M->C5_TABELA <> "60 "
	
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+"60 "+M->C6_PRODUTO)
			MsgBox("Produto esta na Promocao. Utilize a Tabela 60.","STOP")
			cRet := " "
		endif 
	else
		if SA1->A1_B2B == "2" .AND.  M->C5_TABELA <> "61 "
	
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"61 "+M->C6_PRODUTO)
				MsgBox("Produto esta na Promocao. Utilize a Tabela 61.","STOP")
				cRet := " "
			endif	  		
	    endif
	endif
ElseIf cNome != "RPC"

	cRet := M->UB_PRODUTO    
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	DbSeek(xFilial("SA1")+M->UA_CLIENTE+M->UA_LOJA)

	if SA1->A1_B2B == "1" .AND.  M->UA_TABELA <> "60 "
	
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+"60 "+M->UB_PRODUTO)
			MsgBox("Produto esta na Promocao. Utilize a Tabela 60.","STOP")
			cRet := " "
		endif 
	 else
		if SA1->A1_B2B == "2" .AND.  M->UA_TABELA <> "61 "
	
			DbSelectArea("DA1")
			DbSetOrder(1)
			if DbSeek(xFilial("DA1")+"61 "+M->UB_PRODUTO)
				MsgBox("Produto esta na Promocao. Utilize a Tabela 61.","STOP")
				cRet := " "
			endif	  		
		endif
	endif

endif

Return(cRet)
