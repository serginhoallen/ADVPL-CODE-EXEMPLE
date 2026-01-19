#INCLUDE "TOTVS.CH"          
#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: RESCISAO.PRW                                                              ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Guilherme Barrios - Sosys Business Insight            				##
// Data......: 28/01/2020                                                           ##
// Objetivo..: Envia um Json para fazer o desbloqueio ou não de uma conta com       ##
// as faturas de origem na SZY com status ZY_ENVIADO=0.				                ## 
// 																					##
// Fatura vencida é considerado E1_VENCTO da fatura mais 12 dias. 					##
// ###################################################################################

User Function ENVDESBLOQ()
	
	
	Local lParcial	 := .F. //Usado para saber se o pagamento foi parcial ou completo.
	Local lFat		 := .F. //Usado para saber se tem faturas vencidas em aberto. (Causa bloqueio de conta)
	Local lBlq		 := .F. //Usado para saber se a fatura paga está vencida ou não.
	Local aFaturas   := {}
	Local cErro 	 := ""
	Local cErrodeRet := ""
	Local nValImp, i := 0
	
	Private aHeadOut := {}
	Private cUniJson := ''
	Private oRest := FWRest():New("https://protheus-service.zenvia.com")

	ConOut("=====     ENVDESBLOQ - Iniciado     =====")
	PREPARE ENVIRONMENT EMPRESA '01' FILIAL '0101' TABLES 'SE1,SZY' MODULO 'FIN' // Inicia o environment por ser schedule no protheus.
	ConOut("== Conectou o Environment ==")
	
	//Pesquisa a fatura da SZY que não tenha sido baixada ZY_ENVIADO=0 e se pagou parcial ou não.
	IIF( Select('TMPSZY')  !=0, TMPSZY->(DbCLoseArea()  ), ) // Valida se Fatura é pré com prefixo <> 'BOL'
	cQuery := "SELECT ZY_NUM, ZY_ZENCTRO, ZY_VALOR, ZY_DATE, ZY_TIME, ZY_ENVIADO, E1_PREFIXO, E1_TIPO, E1_SALDO, E1_VALOR, E1_VALLIQ, E1_NUM, E1_VENCTO, E1_NFELETR  "
	cQuery += "FROM " + RetSQLName("SZY") + " ZY INNER JOIN " + RetSQLName("SE1") + " E1 ON ZY_ZENCTRO=E1_ZENCTRO AND ZY_NUM=E1_NUM "
	cQuery += "WHERE ZY.D_E_L_E_T_ = ' ' AND E1.D_E_L_E_T_ = ' ' AND E1.E1_FILIAL <> '06' AND ZY.ZY_ENVIADO = '0' AND E1_TIPO = 'NF' "
	cQuery += "ORDER BY ZY_DATE"
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSZY", .T., .T. )		
	
	If TMPSZY->(eof())
      	dbSelectArea("TMPSZY")
      	dbclosearea()     
      	return
    EndIf

	While TMPSZY->(!eof()) // Repete o processo pelo número de registros encontrados na SZY.
	      
		If Empty(Alltrim(TMPSZY->ZY_NUM))
			cErro+="Número do titulo esta em branco."	
		ElseIf Empty(Alltrim(TMPSZY->ZY_ZENCTRO))
			cErro+="Contrato esta em branco."
		ElseIf Empty(Alltrim(TMPSZY->ZY_TIME))
			cErro+="Horário está em branco."
		EndIf
		
		If !Empty(cErro)
			//+-------------------------------------------+
			//| Grava o processamento em uma tabela de LOG|
			//+-------------------------------------------+
			 U_ZENA010("",;											// Campos Chave
			 "DESBLOQUEIO",;										// Rotina executada
			 Date(),;												// Data da execucao
			 Time(),;												// Hora da execucao
			 cErro,;												// Mensagem resumida
			 cErro,;												// Mensagem detalhada
			 "DBL",;												// Tipo de operacao
			 "2",;													// Tipo de ocorrencia (1 = OK, 2 = Erro)
			 "") 													// Estrutura Json enviada na requisicao	
			cErro := ""
		Else
			// Pesquisa as faturas em aberto do contrato da fatura na SZY que estejam vencidas até a data atual.
			IIF( Select('TMPSE1')  !=0, TMPSE1->(DbCLoseArea()  ), ) 
			cQuery := "SELECT * FROM " + RetSQLName("SE1") + " WHERE D_E_L_E_T_ = ' ' AND E1_PREFIXO NOT IN ('BOL','IR-','CF-','PI-','CS-') "
			cQuery += "AND E1_ZENCTRO = '"+Alltrim(TMPSZY->ZY_ZENCTRO)+"' AND E1_NUM <> '"+TMPSZY->ZY_NUM+"' AND (E1_BAIXA = '' OR E1_SALDO>0) "
			cQuery += "AND E1_VENCTO<='"+Alltrim(DTOS(DaySub(date(),12)))+"' AND E1_TIPO = 'NF'"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPSE1", .T., .T. )
			
			If TMPSE1->(!eof()) //Verifica se tem faturas vencidas em aberto no contrato além da que foi paga.
				lFat := .T.
			Else
				lFat := .F.
			EndIf

			Asize ( aHeadOut , 0 ) // Limpa o Array para enviar um email por fatura
			Asize ( aFaturas , 0 )
			aHeadOut := {}
			aFaturas := {}
			cUniJson := ""
			cErrodeRet := ""
			cErro := ""

			nValImp := SE1->E1_CSLL+SE1->E1_COFINS+SE1->E1_PIS+SE1->E1_IRRF // Determina se o pagamento foi parcial ou não.
			If (TMPSZY->ZY_VALOR-nValImp) >= TMPSZY->E1_VALOR // Caso o pagamento seja completo ele não conta para bloquear a conta
				lParcial := .F.
				lBlq := .F.
			Else
				If TMPSZY->ZY_VALOR < TMPSZY->E1_VALOR - TMPSZY->E1_VALLIQ
					lParcial := .T.
					If DaySum(STOD(TMPSZY->E1_VENCTO),12) > Date() // Se o pag é parc. verifica se a fatura está vencida.
						lBlq := .F.
					Else
						lBlq := .T.
					Endif
				Else 
					lParcial := .F.
					lBlq := .T.
				EndIf 
			EndIf			

			IIF( Select('T_FAT')  !=0, T_FAT->(DbCLoseArea()  ), ) // Pega as informações das faturas em aberto e vencidas na SE1 para colocar no Json sem considerar os 12 dias.
			cQuery := " SELECT * FROM " + RetSQLName("SE1") + " WHERE D_E_L_E_T_ = ' ' AND E1_ZENCTRO = '"+Alltrim(TMPSZY->ZY_ZENCTRO)+"' "
			cQuery += "AND E1_NUM <> '"+TMPSZY->ZY_NUM+"' AND (E1_BAIXA = '' OR E1_SALDO > 0) AND E1_PREFIXO NOT IN ('BOL','IR-','CF-','PI-','CS-') "
			cQuery += "AND E1_VENCTO <= '"+DTOS(date())+"' AND E1_TIPO = 'NF'"
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "T_FAT", .T., .T. )
	
			While T_FAT->(!eof())
				aadd(aFaturas,{T_FAT->E1_NUM, Alltrim(T_FAT->E1_NFELETR), Alltrim(T_FAT->E1_ZENCTRO), Alltrim(Transform((T_FAT->E1_VALOR), "@E 999,999,999.99")), Alltrim(T_FAT->E1_LINKBOL), Alltrim(DTOC(STOD(T_FAT->E1_VENCTO)))})
	    		T_FAT->(dbskip())
			EndDo
	    
            //Pagamento parcial de uma fatura não vencida".	
	    	If lBlq == .F. .AND. lParcial == .T. .AND. lFat == .F.
		    	cUniJson := '{"NUMERO_CONTRATO" : "'+Alltrim(TMPSZY->ZY_ZENCTRO)
				cUniJson += '", "NUMERO_FATURA" : "'+TMPSZY->ZY_NUM
				cUniJson += '", "VALOR_TOTAL" : "'+Alltrim(Transform(TMPSZY->E1_VALOR, "@E 999,999,999.99"))
				cUniJson += '", "DESBLOQUEAR_CONTAS" : true, "PAGAMENTO_PARCIAL": true'
				cUniJson += ', "NUMERO_RPS" : "'+Alltrim(TMPSZY->E1_NFELETR)
				cUniJson += '", "VALOR_PAGO" : "'+Alltrim(Transform((TMPSZY->ZY_VALOR), "@E 999,999,999.99"))
				cUniJson += '", "DATA_RECEBIMENTO" : "'+Alltrim(DTOC(DATE()))
				cUniJson += '", "DATA_VENCIMENTO" : "'+Alltrim(DTOC(STOD(TMPSZY->E1_VENCTO)))
				cUniJson += '", "FATURAS_ABERTAS" : ['
				If len(aFaturas)>0
					For i:=1 to len(aFaturas)
						If i >= 2
			      			cUniJson += ","
			    		EndIf
			    		cUniJson += '{"NUMERO_FATURA" : "'+aFaturas[i][1]
			    		cUniJson += '", "NUMERO_RPS" : "'+aFaturas[i][2]
			    		cUniJson += '", "NUMERO_CONTRATO" : "'+aFaturas[i][3]
			    		cUniJson += '", "VALOR_TOTAL" : "'+aFaturas[i][4]
			    		If aFaturas[i][5]<>""
							cUniJson += '", "LINK _BOLETO" : "https://protheus-connector.zenvia.com/'+Substr(Alltrim(aFaturas[i][5]),AT( "w", aFaturas[i][5] ),999)
						Else
							cUniJson += '", "LINK _BOLETO" : "'+aFaturas[i][5]
						EndIf
							cUniJson += '", "DATA_VENCIMENTO" : "'+aFaturas[i][6]+'"}'					
					Next
				EndIf 			
				cUniJson += ']'
				cUniJson += '}'
			EndIf
	        //Pagamento parcial de uma fatura e vencida	
			If lBlq == .T. .AND. lFat == .F. .AND. lParcial == .T.
				cUniJson := '{"NUMERO_CONTRATO" : "'+Alltrim(TMPSZY->ZY_ZENCTRO)
				cUniJson += '","NUMERO_FATURA" : "'+TMPSZY->ZY_NUM
				cUniJson += '", "VALOR_TOTAL" : "'+Alltrim(Transform(TMPSZY->E1_VALOR, "@E 999,999,999.99"))
				cUniJson += '", "DESBLOQUEAR_CONTAS" : false, "PAGAMENTO_PARCIAL": true'
				cUniJson += ', "NUMERO_RPS" : "'+Alltrim(TMPSZY->E1_NFELETR)
				cUniJson += '", "VALOR_PAGO" : "'+Alltrim(Transform((TMPSZY->ZY_VALOR), "@E 999,999,999.99"))
				cUniJson += '", "DATA_RECEBIMENTO" : "'+Alltrim(DTOC(DATE()))
				cUniJson += '", "DATA_VENCIMENTO" : "'+Alltrim(DTOC(STOD(TMPSZY->E1_VENCTO)))
				cUniJson += '", "FATURAS_ABERTAS" :  ['
				If len(aFaturas)>0
					For i:=1 to len(aFaturas)
						If i >= 2
			      			cUniJson += ","
			    		EndIf
						cUniJson += '{"NUMERO_FATURA" : "'+aFaturas[i][1]
						cUniJson += '", "NUMERO_RPS" : "'+aFaturas[i][2]
						cUniJson += '", "NUMERO_CONTRATO" : "'+aFaturas[i][3]
						cUniJson += '", "VALOR_TOTAL" : "'+aFaturas[i][4]
						If aFaturas[i][5]<>""
							cUniJson += '", "LINK _BOLETO" : "https://protheus-connector.zenvia.com/'+Substr(Alltrim(aFaturas[i][5]),AT( "w", aFaturas[i][5] ),999)
						Else
							cUniJson += '", "LINK _BOLETO" : "'+aFaturas[i][5]
						EndIf
							cUniJson += '", "DATA_VENCIMENTO" : "'+aFaturas[i][6]+'"}'
					Next
				EndIf 			
				cUniJson += ']'
				cUniJson += '}'
			EndIf
	        //Pagamento completo de uma fatura vencida ou não vencida sem mais em aberto.			
			If lBlq == .F. .AND. lFat == .F. .AND. lParcial == .F.
				cUniJson := '{"NUMERO_CONTRATO" : "'+Alltrim(TMPSZY->ZY_ZENCTRO)
				cUniJson += '","NUMERO_FATURA" : "'+TMPSZY->ZY_NUM
				cUniJson += '", "VALOR_TOTAL" : "'+Alltrim(Transform(TMPSZY->E1_VALOR, "@E 999,999,999.99"))
				cUniJson += '", "DESBLOQUEAR_CONTAS" : true, "PAGAMENTO_PARCIAL": false'
				cUniJson += ', "NUMERO_RPS" : "'+Alltrim(TMPSZY->E1_NFELETR)
				cUniJson += '", "VALOR_PAGO" : "'+Alltrim(Transform((TMPSZY->ZY_VALOR), "@E 999,999,999.99"))
				cUniJson += '", "DATA_RECEBIMENTO" : "'+Alltrim(DTOC(DATE()))
				cUniJson += '", "DATA_VENCIMENTO" : "'+Alltrim(DTOC(STOD(TMPSZY->E1_VENCTO)))
				cUniJson += '", "FATURAS_ABERTAS" :  ['
				If len(aFaturas)>0
					For i:=1 to len(aFaturas)
						If i >= 2
			      			cUniJson += ","
			    		EndIf
						cUniJson += '{"NUMERO_FATURA" : "'+aFaturas[i][1]
						cUniJson += '", "NUMERO_RPS" : "'+aFaturas[i][2]
						cUniJson += '", "NUMERO_CONTRATO" : "'+aFaturas[i][3]
						cUniJson += '", "VALOR_TOTAL" : "'+aFaturas[i][4]
						If aFaturas[i][5]<>""
							cUniJson += '", "LINK _BOLETO" : "https://protheus-connector.zenvia.com/'+Substr(Alltrim(aFaturas[i][5]),AT( "w", aFaturas[i][5] ),999)
						Else
							cUniJson += '", "LINK _BOLETO" : "'+aFaturas[i][5]
						EndIf
							cUniJson += '", "DATA_VENCIMENTO" : "'+aFaturas[i][6]+'"}'
					Next
				EndIf 			
				cUniJson += ']'
				cUniJson += '}'
			EndIf
	        //Pagamento parcial de uma fatura vencida com faturas vencidas em aberto.			
			If lBlq == .T. .AND. lFat == .T. .AND. lParcial == .T.
				cUniJson := '{"NUMERO_CONTRATO" : "'+Alltrim(TMPSZY->ZY_ZENCTRO)
				cUniJson += '","NUMERO_FATURA" : "'+TMPSZY->ZY_NUM
				cUniJson += '", "VALOR_TOTAL" : "'+Alltrim(Transform(TMPSZY->E1_VALOR, "@E 999,999,999.99"))
				cUniJson += '", "DESBLOQUEAR_CONTAS" : false, "PAGAMENTO_PARCIAL": true'
				cUniJson += ', "NUMERO_RPS" : "'+Alltrim(TMPSZY->E1_NFELETR)
				cUniJson += '", "VALOR_PAGO" : "'+Alltrim(Transform((TMPSZY->ZY_VALOR), "@E 999,999,999.99"))
				cUniJson += '", "DATA_RECEBIMENTO" : "'+Alltrim(DTOC(DATE()))
				cUniJson += '", "DATA_VENCIMENTO" : "'+Alltrim(DTOC(STOD(TMPSZY->E1_VENCTO)))
				cUniJson += '", "FATURAS_ABERTAS" :  ['
				If len(aFaturas)>0
					For i:=1 to len(aFaturas)
						If i >= 2
			      			cUniJson += ","
			    		EndIf
						cUniJson += '{"NUMERO_FATURA" : "'+aFaturas[i][1]
						cUniJson += '", "NUMERO_RPS" : "'+aFaturas[i][2]
						cUniJson += '", "NUMERO_CONTRATO" : "'+aFaturas[i][3]
						cUniJson += '", "VALOR_TOTAL" : "'+aFaturas[i][4]
						If aFaturas[i][5]<>""
							cUniJson += '", "LINK _BOLETO" : "https://protheus-connector.zenvia.com/'+Substr(Alltrim(aFaturas[i][5]),AT( "w", aFaturas[i][5] ),999)
						Else
							cUniJson += '", "LINK _BOLETO" : "'+aFaturas[i][5]
						EndIf
							cUniJson += '", "DATA_VENCIMENTO" : "'+aFaturas[i][6]+'"}'
					Next
				EndIf 			
				cUniJson += ']'
				cUniJson += '}'
			EndIf
	        //Pagamento parcial de uma fatura não vencida com faturas vencidas em aberto.			
			If lBlq == .F. .AND. lFat == .T. .AND. lParcial == .T.
				cUniJson := '{"NUMERO_CONTRATO" : "'+Alltrim(TMPSZY->ZY_ZENCTRO)
				cUniJson += '","NUMERO_FATURA" : "'+TMPSZY->ZY_NUM
				cUniJson += '", "VALOR_TOTAL" : "'+Alltrim(Transform(TMPSZY->E1_VALOR, "@E 999,999,999.99"))
				cUniJson += '", "DESBLOQUEAR_CONTAS" : false, "PAGAMENTO_PARCIAL": true'
				cUniJson += ', "NUMERO_RPS" : "'+Alltrim(TMPSZY->E1_NFELETR)
				cUniJson += '", "VALOR_PAGO" : "'+Alltrim(Transform((TMPSZY->ZY_VALOR), "@E 999,999,999.99"))
				cUniJson += '", "DATA_RECEBIMENTO" : "'+Alltrim(DTOC(DATE()))
				cUniJson += '", "DATA_VENCIMENTO" : "'+Alltrim(DTOC(STOD(TMPSZY->E1_VENCTO)))
				cUniJson += '", "FATURAS_ABERTAS" :  ['
				If len(aFaturas)>0
					For i:=1 to len(aFaturas)
						If i >= 2
			      			cUniJson += ","
			    		EndIf
						cUniJson += '{"NUMERO_FATURA" : "'+aFaturas[i][1]
						cUniJson += '", "NUMERO_RPS" : "'+aFaturas[i][2]
						cUniJson += '", "NUMERO_CONTRATO" : "'+aFaturas[i][3]
						cUniJson += '", "VALOR_TOTAL" : "'+aFaturas[i][4]
						If aFaturas[i][5]<>""
							cUniJson += '", "LINK _BOLETO" : "https://protheus-connector.zenvia.com/'+Substr(Alltrim(aFaturas[i][5]),AT( "w", aFaturas[i][5] ),999)
						Else
							cUniJson += '", "LINK _BOLETO" : "'+aFaturas[i][5]
						EndIf
							cUniJson += '", "DATA_VENCIMENTO" : "'+aFaturas[i][6]+'"}'
					Next
				EndIf 			
				cUniJson += ']'
				cUniJson += '}'
			EndIf
	        //Pagamento completo de uma fatura não vencida ou vencida com faturas vencidas em aberto.
	        //(Caso seja pago só a última fatura)			
			If lBlq == .F. .AND. lFat == .T. .AND. lParcial == .F.
				cUniJson := '{"NUMERO_CONTRATO" : "'+Alltrim(TMPSZY->ZY_ZENCTRO)
				cUniJson += '","NUMERO_FATURA" : "'+TMPSZY->ZY_NUM
				cUniJson += '", "VALOR_TOTAL" : "'+Alltrim(Transform(TMPSZY->E1_VALOR, "@E 999,999,999.99"))
				cUniJson += '", "DESBLOQUEAR_CONTAS" : false, "PAGAMENTO_PARCIAL": false'
				cUniJson += ', "NUMERO_RPS" : "'+Alltrim(TMPSZY->E1_NFELETR)
				cUniJson += '", "VALOR_PAGO" : "'+Alltrim(Transform((TMPSZY->ZY_VALOR), "@E 999,999,999.99"))
				cUniJson += '", "DATA_RECEBIMENTO" : "'+Alltrim(DTOC(DATE()))
				cUniJson += '", "DATA_VENCIMENTO" : "'+Alltrim(DTOC(STOD(TMPSZY->E1_VENCTO)))
				cUniJson += '", "FATURAS_ABERTAS" :  ['
				If len(aFaturas)>0
					For i:=1 to len(aFaturas)
						If i >= 2
			      			cUniJson += ","
			    		EndIf
						cUniJson += '{"NUMERO_FATURA" : "'+aFaturas[i][1]
						cUniJson += '", "NUMERO_RPS" : "'+aFaturas[i][2]
						cUniJson += '", "NUMERO_CONTRATO" : "'+aFaturas[i][3]
						cUniJson += '", "VALOR_TOTAL" : "'+aFaturas[i][4]
						If aFaturas[i][5]<>""
							cUniJson += '", "LINK _BOLETO" : "https://protheus-connector.zenvia.com/'+Substr(Alltrim(aFaturas[i][5]),AT( "w", aFaturas[i][5] ),999)
						Else
							cUniJson += '", "LINK _BOLETO" : "'+aFaturas[i][5]
						EndIf
							cUniJson += '", "DATA_VENCIMENTO" : "'+aFaturas[i][6]+'"}'
					Next
				EndIf 			
				cUniJson += ']'
				cUniJson += '}'
			EndIf
	
			If TMPSZY->E1_PREFIXO == 'BOL' .AND. TMPSZY->E1_TIPO == 'BOL' // Boleto não envia
				cUniJson := '{}'
				DbSelectArea("SZY")
				DbSetOrder(2)
				If dbseek(xFilial("SZY")+TMPSZY->ZY_ZENCTRO+TMPSZY->ZY_NUM+TMPSZY->ZY_TIME)
					RecLock("SZY",.F.)
						SZY->ZY_ENVIADO := "1" // Fatura Bol não envia
						SZY->ZY_ERRO    := "Prefixo e Tipo = BOL não envia"
					MsUnLock()
					ConOut("=====     Resultado: = 1 = BOL nao envia     =====")
					SZY->(dbCloseArea())
				EndIf
			Else  
				oRest:SetPath("/invoice/payment/") 
				oRest:SetPostParams(cUniJson)
				aadd(aHeadOut,"Content-Type: application/json")
				ConOut("=====     Enviadno Fatura: " + TMPSZY->ZY_NUM + "     =====")
				If oRest:Post(aHeadOut) // Envia o Json
					DbSelectArea("SZY") // Preenche com o status enviado=1 a fatura que foi paga	
					DbSetOrder(2)	
					If dbseek(xFilial("SZY")+TMPSZY->ZY_ZENCTRO+TMPSZY->ZY_NUM+TMPSZY->ZY_TIME)
						RecLock("SZY",.F.)
							SZY->ZY_ENVIADO := "1" // Fatura enviada
							SZY->ZY_JSON    := cUniJson
						MsUnLock()
						ConOut("=====     Resultado: Enviado = 1    =====")
						SZY->(dbCloseArea())
					EndIf
				Else 
					cErrodeRet := (oRest:GetLastError())
					DbSelectArea("SZY")
					DbSetOrder(2)
					If dbseek(xFilial("SZY")+TMPSZY->ZY_ZENCTRO+TMPSZY->ZY_NUM+TMPSZY->ZY_TIME)
						RecLock("SZY",.F.)
							SZY->ZY_ENVIADO := "3" // Erro ao enviar Fatura
							SZY->ZY_JSON    := cUniJson // Json que seria enviado
							SZY->ZY_ERRO    := cErrodeRet
						MsUnLock()
						ConOut("=====     Resultado: = 3 = " + cErrodeRet + "     =====")
						SZY->(dbCloseArea())
					EndIf
				EndIf
			EndIf 
			IIF( Select('TMPSE1')  !=0, TMPSE1->(DbCLoseArea()  ), )
			IIF( Select('T_FAT')  !=0, T_FAT->(DbCLoseArea()  ), )
		EndIf
		TMPSZY->( dbskip() )
		Sleep( 2000 ) // Necessário para não sobrecarregar o envio.
	EndDo 
	IIF( Select('TMPSZY')  !=0, TMPSZY->(DbCLoseArea()  ), )
	ConOut("=====     ENVDESBLOQ - Finalizado     =====")
	Reset ENVIRONMENT
Return
