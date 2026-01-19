#include "protheus.ch"
#include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ F240TDOK    ³ Autor ³ Diego Bueno        ³ Data ³ 02/06/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Gwaya            ³Contato ³ diego@gwaya.com                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ O ponto de entrada F240TDOK é utilizado para validações    ³±±
s±±³         ³ complementares dos títulos selecionados na geração do      ³±±
±±³          ³ borderô, será executado apenas se for confirmada.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL												          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³ SIGAFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Triunfo Concebra                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function F240TDOK()
Local lRet := .T.      
Local lContinua := .T.
Local aArea:=  GetArea()
Local aSA2 := SA2->( GetArea() )
Local peAliasSE2 := paramixb[2]
Local cMensagem  := ""
Local cEOL       := chr(13)+chr(10)
Local lValidaPAs := GetMV("MV_XF240PA",,.T.)

if Type("lGwF240TDOK") <> 'L'
	Public lGwF240TDOK := .F.	
endif

If /*lGwF240TDOK .And. */ ! Empty( paramixb[1] ) 

	While !(peAliasSE2)->(Eof()) 
         
		lContinua := .T.
//		cDadosTitulo := "Prefixo: "+(peAliasSE2)->E2_PREFIXO + " Titulo: "+(peAliasSE2)->E2_NUM+" Tipo: "+(peAliasSE2)->E2_TIPO+cEOL

		If (peAliasSE2)->E2_OK == paramixb[1] // Diego Bueno - 16/03/2017

			cDadosTitulo := " Título: " + (peAliasSE2)->E2_NUM+" Fornecedor: "+AllTrim(Posicione("SA2",1,xFilial("SA2")+(peAliasSE2)->E2_FORNECE+(peAliasSE2)->E2_LOJA,"A2_NOME"))+cEOL

			// Verifica P.A.s - Qualitor: 36646
			If lValidaPAs
				nSaldoEmPAs := fGetSaldoPAs( (peAliasSE2)->E2_FORNECE+(peAliasSE2)->E2_LOJA )
			
				if nSaldoEmPAs > 0

					cMensagem += cDadosTitulo + "Há saldo em adiantamento de R$ " + AllTrim(Transform(nSaldoEmPAs,"@E 999,999,999.99")) + " para o Fornecedor!"+cEOL+cEOL+"O bordero não será gerado!" //,"Codigo de Barras")
					lContinua := .F.
					
				endif
			
			endif

			if lGwF240TDOK .And. lContinua

				If cModPgto == '30' //Titulos mesmo Banco - banco favorecido igual ao banco pagador
				
					If Empty( (peAliasSE2)->E2_CODBAR ) 
						lContinua := .F.  
				    	cMensagem += cDadosTitulo + "Código de Barras nao informado no titulo!"+cEOL+cEOL //,"Codigo de Barras")			    		
					ElseIf Substr( (peAliasSE2)->E2_CODBAR,1,3) <> CPORT240
						lContinua := .F.  
				    	cMensagem += cDadosTitulo + "Banco contido no Código de Barras diferente do Banco "+CPORT240+"!"+cEOL+cEOL //,"Codigo do Banco")  			    		
					EndIf 
				                                                                          
				ElseIf cModPgto == '31' //Titulos Outros Bancos - banco favorecido diferente do banco pagador
				
					If Empty( (peAliasSE2)->E2_CODBAR )  
						lContinua := .F.  
					    cMensagem += cDadosTitulo + "Codigo de Barras não informado no titulo!"+cEOL+cEOL //,"Codigo de Barras") 			    
					ElseIf Substr( (peAliasSE2)->E2_CODBAR,1,3) == CPORT240
						lContinua := .F.  
				  		cMensagem += cDadosTitulo + "Banco contido no Código de Barras é igual ao Banco "+CPORT240+"!"+cEOL+cEOL //,"Codigo do Banco")  			    		
					EndIf 
				
				ElseIf cModPgto == '01' .Or. cModPgto == '43' //Credito em Conta Corrente (Mesmo titular)
				
					If !Empty( (peAliasSE2)->E2_CODBAR ) 
						
				    	if !MsgYesNo(cDadosTitulo+"Código de Barras informado no título! Confirma Modalidade de Pagamento?","Código de Barras Informado")  			    				    	
					    	cMensagem += cDadosTitulo + "Código de Barras informado no titulo!"+cEOL+cEOL
							lContinua := .F.  
						endif
				
					Endif
					
					if lContinua 
				
						// Se os dados do banco para pagamento estao preenchidos no titulo, prioriza dados do titulo	
						If !Empty((peAliasSE2)->E2_FORBCO) ; //.And. !Empty((peAliasSE2)->E2_FORAGE)  .And. !Empty((peAliasSE2)->E2_FAGEDV) 
								.And. !Empty((peAliasSE2)->E2_FORCTA) .And. !Empty((peAliasSE2)->E2_FCTADV)
							
							If (peAliasSE2)->E2_FORBCO <> CPORT240
							    cMensagem += cDadosTitulo + "O Banco "+(peAliasSE2)->E2_FORBCO+" informado no titulo é diferente do Banco "+CPORT240+cEOL+cEOL //,"Banco diferente") 
							endif
							
						Else // Se os dados do banco para pagamento estao preenchido no fornecedor
							
						   DBSelectArea("SA2")
						   DBSetOrder(1)
						   If SA2->(DBSeek(xFilial("SA2")+(peAliasSE2)->E2_FORNECE+(peAliasSE2)->E2_LOJA)) 
							   
							    If Empty(SA2->A2_BANCO) 						    	  
								    cMensagem += cDadosTitulo + "Banco não informado no castrado do Fornecedor "+SA2->A2_COD+"-"+SA2->A2_LOJA+" "+AllTrim(SA2->A2_NOME)+cEOL+cEOL //,"Banco não informado") 		    	
								ElseIf Empty(SA2->A2_AGENCIA) 
								    cMensagem += cDadosTitulo + "Agencia não informada no castrado do Fornecedor "+SA2->A2_COD+"-"+SA2->A2_LOJA+" "+AllTrim(SA2->A2_NOME)+cEOL+cEOL //,"Agencia não informada") 		    	
								ElseIf Empty(SA2->A2_NUMCON)                    
								    cMensagem += cDadosTitulo + "Numero da Conta Corrente não informada no castrado do Fornecedor "+SA2->A2_COD+"-"+SA2->A2_LOJA+" "+AllTrim(SA2->A2_NOME)+cEOL+cEOL//,"Conta não informada") 		    		   
							   	ElseIf SA2->A2_BANCO <> CPORT240                     
								    cMensagem += cDadosTitulo + "O Banco "+SA2->A2_BANCO+" informado no castrado do Fornecedor "+SA2->A2_COD+"-"+SA2->A2_LOJA+" "+AllTrim(SA2->A2_NOME)+" eh diferente do Banco "+CPORT240+cEOL+cEOL//,"Banco diferente") 
								Endif   
							
							Else                    
							    cMensagem += cDadosTitulo + "O Fornecedor "+ (peAliasSE2)->E2_FORNECE+"-"+(peAliasSE2)->E2_LOJA+" é invalido!"+cEOL+cEOL //,"Fornecedor Invalido")  				
							Endif
				   	
				   		Endif     
				
				    Endif
					//fim Credito em Conta Corrente (Mesmo titular)   
				
				ElseIf cModPgto == '03' .Or. cModPgto == '41' //Pagamento DOC/TED (Outro titular)
				
					If !Empty( (peAliasSE2)->E2_CODBAR )
						
				    	if !MsgYesNo("Código de Barras informado no titulo! Confirma Modalidade de Pagamento?","Código de Barras Informado")  			    		
					    	cMensagem += cDadosTitulo + "Código de Barras informado no titulo!"+cEOL+cEOL
							lContinua := .F.  
						endif
				
					Endif
					
					if lContinua
				
						// Se os dados do banco para pagamento estao preenchidos no titulo, prioriza dados do titulo	
						If !Empty((peAliasSE2)->E2_FORBCO) .And. !Empty((peAliasSE2)->E2_FORAGE) .And. !Empty((peAliasSE2)->E2_FAGEDV) ;
							.And. !Empty((peAliasSE2)->E2_FORCTA) .And. !Empty((peAliasSE2)->E2_FCTADV)
							
							If AllTrim((peAliasSE2)->E2_FORBCO) == AllTrim(CPORT240)
							    cMensagem += cDadosTitulo + "O Banco "+(peAliasSE2)->E2_FORBCO+" informado no titulo é o mesmo do Banco "+CPORT240+cEOL+cEOL //,"Mesmo Banco")   
							endif
							
						Else // Se os dados do banco para pagamento estao preenchido no fornecedor
							
						   DBSelectArea("SA2")
						   DBSetOrder(1)
						   If SA2->(DBSeek(xFilial("SA2")+(peAliasSE2)->E2_FORNECE+(peAliasSE2)->E2_LOJA)) 
							   
							    If Empty(SA2->A2_BANCO) 						    	           
								    cMensagem += cDadosTitulo + "Banco não informado no castrado do Fornecedor "+SA2->A2_COD+"-"+SA2->A2_LOJA+" "+AllTrim(SA2->A2_NOME)+cEOL+cEOL//,"Banco não informado") 		    	
								ElseIf Empty(SA2->A2_AGENCIA)              
								    cMensagem += cDadosTitulo + "Agência não informada no castrado do Fornecedor "+SA2->A2_COD+"-"+SA2->A2_LOJA+" "+AllTrim(SA2->A2_NOME)+cEOL+cEOL //,"Agencia não informada") 		    	
								ElseIf Empty(SA2->A2_NUMCON)
								    cMensagem += cDadosTitulo + "Número da Conta Corrente não informada no castrado do Fornecedor "+SA2->A2_COD+"-"+SA2->A2_LOJA+" "+AllTrim(SA2->A2_NOME)+cEOL+cEOL//,"Conta não informada") 		    		   
							   	ElseIf AllTrim(SA2->A2_BANCO) == AllTrim(CPORT240)
								    cMensagem += cDadosTitulo + "O Banco "+SA2->A2_BANCO+" informado no castrado do Fornecedor "+SA2->A2_COD+"-"+SA2->A2_LOJA+" "+AllTrim(SA2->A2_NOME)+" é o Mesmo do Banco "+CPORT240+cEOL+cEOL//,"Mesmo Banco") 
								Endif   
							
							Else
							    cMensagem += cDadosTitulo + "O Fornecedor "+	(peAliasSE2)->E2_FORNECE+"-"+(peAliasSE2)->E2_LOJA+" é inválido!"+cEOL+cEOL //,"Fornecedor Invalido")  				
							Endif
				   	
				   		Endif     
				
				    Endif
					//fim Pagamento DOC/TED (Outro titular)
				
				ElseIf cModPgto $ '11/13'//Pagamento de Concessionárias
					
					/*DBSelectArea("SA2")
					DBSetOrder(1)
					If SA2->(DBSeek(xFilial("SA2")+(peAliasSE2)->E2_FORNECE+(peAliasSE2)->E2_LOJA))
						If(SA2->A2_XCONCE <> '1')
							cMensagem += cDadosTitulo + "Título não é de uma concessionária!"
						EndIf
						
						If Empty( (peAliasSE2)->E2_CODBAR ) 
							lContinua := .F.  
							cMensagem += cDadosTitulo + "Código de Barras nao informado no titulo!"+cEOL+cEOL //,"Codigo de Barras")			    		
				    	ElseIf Substr( (peAliasSE2)->E2_CODBAR,1,3) <> CPORT240
				    		lContinua := .F.  
				    		cMensagem += cDadosTitulo + "Banco contido no Código de Barras diferente do Banco "+CPORT240+"!"+cEOL+cEOL //,"Codigo do Banco")  			    		
				    	EndIf				
					EndIf*/
				
				ElseIf lGwF240TDOK // Demais modalidades nao estao configuradas no CNAB A Pagar
			
						cMensagem += cDadosTitulo + "Modalidade de Pagamento não configurada para CNAB a Pagar!"+cEOL+cEOL //,"CNAB Nao Configurado") 	
			
				endif
			Endif
		Endif
			
		(peAliasSE2)->(DbSKip())

	End

	if ! Empty(cMensagem)        
	
		cMensagem := "Inconsistencia para a Modalidade de Pagamento "+cModPgto+" - "+AllTrim(Posicione("SX5",1,xFilial("SX5")+"58"+cModPgto,"X5_DESCRI"))+cEOL+cEOL+cMensagem
	
		Aviso("Titulos Inconsistentes",cMensagem,{"OK"},3)
		lRet := .f.
	endif
		
EndIf

RestArea(aSA2)
RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fGetSaldoPAs ºAutor ³ Diego Bueno     º Data ³  19/09/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Obtem o saldo atual de adiantamentos em aberto para o      º±±
±±º          ³ fornecedor.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Concebra                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fGetSaldoPAs(cForLoja)
Local aArea := GetArea()
Local nSaldo:= 0
Local cQry  := ""

Default cForLoja := ""

DbSelectArea("SA2")
DbSetOrder(1)
if SA2->(DbSeek(xFilial("SA2") + cForLoja ))

	cQry += " SELECT ISNULL(SUM(E2_SALDO),0) AS SALDO FROM " + RetSQLName("SE2") + " SE2 " 
	cQry += " 	INNER JOIN " + RetSQLName("SA2") + " SA2 ON E2_FILIAL = A2_FILIAL "
	cQry += " 		AND E2_FORNECE = A2_COD "
	cQry += " 		AND E2_LOJA = A2_LOJA "
	cQry += " 		AND SE2.D_E_L_E_T_ = SA2.D_E_L_E_T_ "
	cQry += " 	WHERE SE2.D_E_L_E_T_ <> '*' AND E2_SALDO > 0 "
	cQry += " 		AND ( E2_TIPO = 'PA' OR E2_TIPO = 'NDF') "
	cQry += " 		AND SA2.A2_CGC LIKE '" + SubStr(SA2->A2_CGC,1,8) + "%' "	
	
	//MemoWrite("C:\temp\F240TDOK.sql",cQry)

	cQry := ChangeQuery(cQry)

	if Select("TRB") > 0
		TRB->(DbCloseArea())
	endif

	TcQuery cQry New Alias "TRB"

	TcSetField("TRB","SALDO","N",17,2)

	dbSelectArea("TRB")
	TRB->(dbGoTop())
	nSaldo := TRB->SALDO
	TRB->(DbCloseArea())
	
EndIf
RestArea(aArea)
Return(nSaldo)