#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
User Function VED059x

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
//_cRet1 := M->C6_PRODUTO

//EXECBLOCK("VED031A")                                                                                                            

cNome := FunName()
public verifica := .T. 
_cRet := " "

if cNome = "MATA415"
	_cRet := M->CK_PRODUTO
	if M->CJ_TABELA == "111" .AND. M->CJ_DESC1 == 50.0
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+"3  "+M->CK_PRODUTO)
			MsgBox("Nao e possivel utilizar PRODUTO DE IMPORTACAO com DESCONTO 1 de 50%","ATENCAO","STOP")
			verifica := .F.
			_cRet := " "
		endif
	   else
	    	cQry := ""
	    	cQry += "SELECT COUNT(*) AS QTD FROM DA1010 WHERE D_E_L_E_T_ <> '*' "
	    	cQry += "AND DA1_FILIAL = '" + xFilial("DA1")+ "' AND DA1_CODTAB = '" + M->CJ_TABELA + "' AND DA1_CODPRO = '" + M->CK_PRODUTO + "' "
	    	cQry += "AND DA1_MOEDA = '" + str(M->CJ_MOEDA) + "' "

			If Select("QRY") <> 0
				dbSelectArea("QRY")
				dbCloseArea("QRY")
			Endif
			TCQUERY cQry NEW ALIAS "QRY" 	
	
			DbSelectArea("QRY")		    	
			
			if QRY->QTD == 0
		   		MsgBox("Produto não cadastrado na TABELA com esta MOEDA.","ATENCAO","STOP")		
		   		_cRet := " "
		   	endif 
			
	endif
elseif (cNome = "MATA410" .OR. cNome = "VED911" ).and.!IsInCallStack("MA410BOM")
	_cRet := M->C6_PRODUTO
	if M->C5_TABELA == "111" .AND. M->C5_DESC1 == 50.0
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+"3  "+M->C6_PRODUTO)
			MsgBox("Nao e possivel utilizar PRODUTO DE IMPORTACAO com DESCONTO 1 de 50%","ATENCAO","STOP")
			verifica := .F.
			_cRet := " "
		endif
	   else
	    	cQry := ""
	    	cQry += "SELECT COUNT(*) AS QTD FROM DA1010 WHERE D_E_L_E_T_ <> '*' "
	    	cQry += "AND DA1_FILIAL = '" + xFilial("DA1")+ "' AND DA1_CODTAB = '" + M->C5_TABELA + "' AND DA1_CODPRO = '" + M->C6_PRODUTO + "' "
	    	cQry += "AND DA1_MOEDA = '" + str(M->C5_MOEDA) + "' "

			If Select("QRY") <> 0
				dbSelectArea("QRY")
				dbCloseArea("QRY")
			Endif
			TCQUERY cQry NEW ALIAS "QRY" 	
	
			DbSelectArea("QRY")		    	
			
			if QRY->QTD == 0
		   		MsgBox("Produto não cadastrado na TABELA com esta MOEDA.","ATENCAO","STOP")		
		   		_cRet := " "
		   	endif		
	endif    
elseif cNome != "RPC" 
	_cRet := M->UB_PRODUTO
	if M->UA_TABELA == "111" .AND. M->UA_DESC1 == 50.0
		DbSelectArea("DA1")
		DbSetOrder(1)
		if DbSeek(xFilial("DA1")+"3  "+M->UB_PRODUTO)
			MsgBox("Nao e possivel utilizar PRODUTO DE IMPORTACAO com DESCONTO 1 de 50%","ATENCAO","STOP")
			verifica := .F.
			_cRet := " "
		endif
	else
	   	cQry := ""
	   	cQry += "SELECT COUNT(*) AS QTD FROM DA1010 WHERE D_E_L_E_T_ <> '*' "
	   	cQry += "AND DA1_FILIAL = '" + xFilial("DA1")+ "' AND DA1_CODTAB = '" + M->UA_TABELA + "' AND DA1_CODPRO = '" + M->UB_PRODUTO + "' "
	   	cQry += "AND DA1_MOEDA = '" + str(M->UA_MOEDA) + "' "

		If Select("QRY") <> 0
			dbSelectArea("QRY")
			dbCloseArea("QRY")
		Endif
		TCQUERY cQry NEW ALIAS "QRY" 	
	
		DbSelectArea("QRY")		    	
			
		if QRY->QTD == 0
	   		MsgBox("Produto não cadastrado na TABELA com esta MOEDA.","ATENCAO","STOP")		
	   		_cRet := " "
	   	endif		
	endif
endif
Return(_cRet)
