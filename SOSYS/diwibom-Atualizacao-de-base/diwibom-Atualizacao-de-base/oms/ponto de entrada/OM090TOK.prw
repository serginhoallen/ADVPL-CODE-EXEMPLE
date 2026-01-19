


// DESATIVADO, validação movida para o fonte OMSA090 (MVC)

//Voltou a funcionar no Protheus 12.1.16 - Reativado
User Function OM090TOK()

Local lRet := .T.

Local aArea := GetArea()
//If MsgYesNo("Ajustar cadastro de frequencia?","Atenção") 
                     
	cPerg := "AJUFRQ    "
	  
	U_GravaSX1(cPerg, "01", DA7_ROTA)
	             
	//U_AJUFRQ(.F.)//não mostrar pergunta
	U_AJUFRQ(DA7_ROTA, "     ")//não mostrar pergunta
			

//Endif
RestArea(aArea)

Return lRet