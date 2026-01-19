#INCLUDE "TBICONN.CH"
#INCLUDE "Protheus.Ch"
#INCLUDE 'totvs.ch'
#INCLUDE 'topconn.ch'

// ###################################################################################
// -------------------------------------------------------------------------------- ##
// Fonte: SBORNUM.PRW                                                               ##
// Tipo......: (X) Programa  ( ) Gatilho  ( ) Ponto de Entrada  	                ##
// -------------------------------------------------------------------------------- ##
// Autor.....: Sosys Business Insight            									##
// Data......: 27/02/2020                                                           ##
// Objetivo..: Busca titulos candidatos ao bordero do Santander e Itau.				##
// 			   Ordem: SBORNUM > so_bcall  > so_sfina150 || NewBaixa					##
// Executa duas vezes, a primeira para o Santander e a segunda para o Itau.			##
// ###################################################################################

User Function SBORNUM()

    Local cSQuery   := ""
    Local cNumBor   := ""
    Local cPort     := ""
    Local cAgen     := ""
    Local cConta    := ""
    Local cSitua    := "1"
    Local cPortOld  := ""
    Local cAgenOld  := ""
    Local cContaOld := ""
    Local cSituaOld := ""
    
    Local dEmisDe   := ""
    Local dVencIni  := ""
    Local dVencFim  := ""
    
    Local lF060BOR	:= ExistBlock("F060BOR")
    Local lF060SEA2 := ExistBlock("F060SEA2")
    Local bBCAL 	:= .F. 
    Local bGerado 	:= .F.
    Local nBanco	:= 0

	ConOut("=== Gera Bordero - INICIO ===")
    For nBanco := 1 to 4 // Executa uma vez para cada banco
    	bBCAL := .F.   // Redefinidos para validar o segundo banco
		bGerado := .F.
		Do Case
    		Case nBanco == 1
    			ConOut("Gerando Bordero para Santander")
    		Case nBanco == 2
    			ConOut("Gerando Bordero para Itau")
			Case nBanco == 3
				ConOut("Gerando Bordero para Caixa")
			Case nBanco == 4
				ConOut("Gerando Bordero para Banco do Brasil")
			Case nBanco == 5
				ConOut("Gerando Bordero para Itau - TotalVoice")
    	EndCase
    	
		dEmisDe := '20200101' // E1_EMISSAO a partir de?
		
	    dVencIni  := cValToChar(year(date())) // Inicial
	    dVencIni  += "01"
	    dVencIni  += "01"       
	
	    dVencFim  := cValToChar(year(date()) + 1) // Final
	    dVencFim  += cValToChar(month(date()))
	    dVencFim  += cValToChar(day(date()))
	    
		Conout("Vencimento inicial: " + dVencIni)
		Conout("Vencimento final: " + dVencFim)

		If nBanco == 3 
			cHour := VAL(SubStr( Time(), 1, 2 )) // Resultado apenas horas 

			If (cHour < 8) .or. (cHour > 18)   
				Conout("Validação de horario para remessa da caixa . Horario permitido 8h as 18h ")
				Loop
			Endif
		endif
	
	    Do case
	    	Case nBanco == 1 // Conta do Santander
	    		cPort       := "033"
	    		cAgen       := "0079 "
	    		cConta      := "29000507  "
	    		ConOut("Conta Santander: Banco: " + cPort + " Agencia: " + cAgen + " Conta: " + cConta)
	    	Case nBanco == 2 // Conta do Itau
	    		cPort       := "341"
	    		cAgen       := "0579 "
	    		cConta      := "22504     "
	    		ConOut("Conta Itau: Banco: " + cPort + " Agencia: " + cAgen + " Conta: " + cConta)
			Case nBanco == 3 // Conta Caixa
	    		cPort       := "104"
	    		cAgen       := "2515 "
	    		cConta      := "2034      "
	    		ConOut("Conta Caixa: Banco: " + cPort + " Agencia: " + cAgen + " Conta: " + cConta)
			Case nBanco == 4 // Conta Banco do Brasil
				cPort       := "001"
	    		cAgen       := "4121 "
	    		cConta      := "5269      "
	    		ConOut("Conta BB: Banco: " + cPort + " Agencia: " + cAgen + " Conta: " + cConta)
			Case nBanco == 5 // Conta Itau TotalVoice
				cPort       := "341"
	    		cAgen       := "7444 "
	    		cConta      := "16856     "
	    		ConOut("Conta Caixa: Banco: " + cPort + " Agencia: " + cAgen + " Conta: " + cConta)
	    EndCase
	    
		RPCSetType(3)
		RpcSetEnv('01', '0101  ', 'Admin')

		//Do Case 
		//	Case nBanco < 5
		//		RPCSetType(3)
		//		RpcSetEnv('01', '0101  ', 'Admin')
		//	Case nBanco == 5
		//		RPCSetType(3)
		//		RpcSetEnv('01', '0601  ', 'Admin')
		//EndCase 
	   
	    IF lF060BOR // numero de bordero para utilizar
			cNumBor := ExecBlock("F060BOR",.f.,.f.)
		Else
			cNumBor := Soma1(GetMV("MV_NUMBORR"),6)
			cNumBor := Replicate("0",6-Len(Alltrim(cNumBor)))+Alltrim(cNumBor)
			While !MayIUseCode("SE1"+xFilial("SE1")+cNumBor)  //verifica se esta na memoria, sendo usado 
				cNumBor := Soma1(cNumBor) // busca o proximo numero disponivel
			EndDo
		Endif
		
	    IIF( Select('TMPBORL')  !=0, TMPBORL->(DbCLoseArea()  ), ) 
	    cSQuery  := "SELECT R_E_C_N_O_ RECNO,E1_NUM, E1_PARCELA, E1_PREFIXO, E1_SITUACA, "
	    cSQuery  += "E1_TIPO, E1_FILORIG, E1_PORTADO, E1_AGEDEP, E1_CONTA, "
		cSquery  += "CONVERT(VARCHAR(8000),CONVERT(BINARY(8000),E1_ZPIX)) AS E1_ZPIX "
	    cSQuery  += "FROM " + RetSqlName("SE1") + " SE1 "
	    cSQuery  += " WHERE E1_FILIAL = '" + xFilial("SE1") + "' " 
	    cSQuery  += "AND E1_TIPO IN ('NF','BOL') "
	    cSQuery  += "AND LTRIM(E1_NUMBOR) = '' " 		// numero de bordero vazio
	    cSQuery  += "AND LTRIM(E1_IDCNAB) = '' " 		// numero de cnab vazio
	    cSQuery  += "AND E1_EMISSAO >= '" + dEmisDe + "' "
	    cSQuery  += "AND E1_VENCREA between '" + dVencIni + "' "
	    cSQuery  += "AND '" + dVencFim + "' "
	    cSQuery  += "AND LTRIM(E1_NUMBCO) <> '' " 		// nosso numero nao pode ser vazio
	    cSQuery  += "AND E1_SALDO > 0 "  				// saldo em aberto
	    cSQuery  += "AND E1_MOEDA = '1' "
	    cSQuery  += "AND E1_PORTADO = '" + cPort + "' "
		cSQuery  += "AND D_E_L_E_T_ <> '*' "  			// nao deletado
	
		Conout("Query SBORNUM: " + cSQuery)
	    dbUseArea(.T., "TOPCONN", TCGenQry(,,cSQuery), "TMPBORL", .F., .T.) 
		DbSelectArea("TMPBORL") 
		
	    WHILE TMPBORL->(!EOF())
			If AllTrim(TMPBORL->E1_ZPIX) == ''
	        	Conout("4 - Bordero gerado para titulo: " + TMPBORL->E1_NUM)
	        	cPortOld  := TMPBORL->E1_PORTADO
	        	cAgenOld  := TMPBORL->E1_AGEDEP
	        	cContaOld := TMPBORL->E1_CONTA
	        	cSituaOld := TMPBORL->E1_SITUACA

	        	// GRAVA O TITULO NA SEA
	        	RecLock("SEA",.T.)
		    	    SEA->EA_FILIAL  := xFilial()
		    	    SEA->EA_NUMBOR  := cNumBor
		    	    SEA->EA_DATABOR := dDataBase
		    	    SEA->EA_PORTADO := cPort
		    	    SEA->EA_AGEDEP  := cAgen
		    	    SEA->EA_NUMCON  := cConta
		    	    SEA->EA_NUM 	:= TMPBORL->E1_NUM
		    	    SEA->EA_PARCELA := TMPBORL->E1_PARCELA
		    	    SEA->EA_PREFIXO := TMPBORL->E1_PREFIXO
		    	    SEA->EA_TIPO	:= TMPBORL->E1_TIPO
		    	    SEA->EA_CART	:= "R"
		    	    SEA->EA_SITUACA := cSitua
		    	    SEA->EA_SITUANT := cSituaOld
		    	    SEA->EA_FILORIG := TMPBORL->E1_FILORIG
		    	    SEA->EA_PORTANT := cPortOld
		    	    SEA->EA_AGEANT  := cAgenOld
		    	    SEA->EA_CONTANT := cContaOld
	        	If lF060SEA2
	        	    ExecBlock("F060SEA2",.f.,.f.)
	        	Endif
	        	MsUnlock()
	        	FKCOMMIT()

	        	// ALTERA TITULO NA SE1 PELO RECNO PEGADO NO FILTRO ACIMA
	        	dbSelectArea("SE1")
	        	dbGoto(TMPBORL->RECNO)
	        	    RecLock("SE1",.F.)
		    	        SE1->E1_PORTADO := cPort
		    	        SE1->E1_AGEDEP  := cAgen
		    	        SE1->E1_SITUACA := cSitua
		    	        SE1->E1_NUMBOR  := cNumBor
		    	        SE1->E1_DATABOR := dDataBase
		    	        SE1->E1_MOVIMEN := dDataBase
		    	        SE1->E1_CONTA	:= cConta
	        	//DDA - Debito Direto Autorizado
	        	If SE1->E1_OCORREN $ "53/52"
	        	    Reclock("SE1")
	        	    	SE1->E1_OCORREN := "01"
	        	    MsUnlock()
	        	ElseIf Empty(SE1->E1_OCORREN)
					Reclock("SE1")
	        	    	SE1->E1_OCORREN := "01"
	        	    MsUnlock()
				Endif

	        	MsUnlock()
	        	FKCOMMIT()
				bGerado := .T.
			EndIf 
			TMPBORL->(dbSkip())
	    ENDDO
	    
		TMPBORL->( dbCloseArea() ) 
	   
		If bGerado
		    // ATUALIZA NO PARAMETRO O NUMERO DE BORDERO UTILIZADO
		    PutMv("MV_NUMBORR",cNumBor)
		     
		    // CHAMA GERAÇÃO DE ARQUIVO                                                                     
			bBCAL := U_SO_BCALL(nBanco, cPort)
			                     
			if bBCAL
				conout("=== Finalizado com sucesso. BORDERO ===" )
				
			else
				conout("=== Erro ao chamar ou durante processo de SO_BCALL ===")
			endif
		Else
			conout("=== Nenhum arquivo gerado ===")
	    EndIf
		Reset Environment
		ConOut('Reset Environment')
	Next nBanco
    ConOut ("===  Gera Bordero - Fim  ===")
	
Return
