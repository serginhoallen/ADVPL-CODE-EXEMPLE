#include 'totvs.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT097GRV     º Autor ³ Bruno Silva        º Data ³  01/06/16º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ P.E. Inicio do processo de da Funcao MaAlcDoc.              ±± 
±±?       	   Liberação/Estorno de aprovação de alçadas.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para Stadtbus                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼ ±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

// Inicio do processo de da Funcao MaAlcDoc - Liberação/Estorno de aprovação de alçadas

User Function MT097GRV()

	Local _aArea   := GetArea()
	Local aDoc     := PARAMIXB[1]
	Local dDataRef := PARAMIXB[2] 
	Local nOper    := PARAMIXB[3]
	Local cDocSF1  := PARAMIXB[4] 
	Local lResiduo := PARAMIXB[5]
	Local lRet     := .T.	

	Local cDocto	:= aDoc[1]
	Local cTipoDoc	:= aDoc[2]
	Local nValDcto	:= aDoc[3]
	Local cAprov   := If(aDoc[4]==Nil,"",aDoc[4])
	Local cUsuario := If(aDoc[5]==Nil, SCR->CR_USER ,aDoc[5])
	Local cGrupo   := If(aDoc[6]==Nil,"",aDoc[6])
			
	/*
	nOper == 1  // Inclusao do Documento
	nOper == 2  // Transferencia da Alcada para o Superior
	nOper == 3  // Exclusao do documento
	nOper == 4  // Aprovacao do documento
	nOper == 5  // Estorno da Aprovacao
	nOper == 6  // Bloqueio manual
	*/
	
	//Estorno, Exclusao e Tipo = PC
	If ((nOper == 5 .Or. nOper == 3) .And. cTipoDoc == "PC")
		dbSelectArea("SCS")
		SCS->(dbSetOrder(1)) // CS_COD + CS_DATA		
		// Grava o saldo atual de todos os aprovadores pra garantir
		SCS->(dbGoTop())
		While ! SCS->(EOF()) 									
			RecLock("SCS", .F.)
			SCS->CS_SSLDATU := SCS->CS_SALDO
			MsUnlock()				
			//u_avisaSCS(scs->cs_filial, scs->cs_aprov, scs->cs_data, scs->cs_saldo) // machado 49559 16/12/20
			SCS->(dbSkip())
		EndDo
	EndIf
	
	If nOper == 3 .and. cTipoDoc == "PC" // Exclusao do documento
		
		// Nesse caso preciso retirar de todos os aprovadores, exceto o ultimo, o saldo do documento
		// pois o processo padrao vai devolver o saldo de todos		
		dbSelectArea("SAK")
		SAK->(dbSetOrder(1))
		dbSelectArea("SCR")
		SCR->(dbSetOrder(1))
		SCR->(dbSeek(xFilial("SCR") + cTipoDoc + cDocto))	
		While !SCR->(Eof()) .And. SCR->CR_FILIAL + SCR->CR_TIPO + SCR->CR_NUM == xFilial("SCR") + cTipoDoc + cDocto
			If SCR->CR_STATUS == "03"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Reposiciona o usuario aprovador.               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SAK")
				SAK->(dbSeek(xFilial("SAK") + SCR->CR_LIBAPRO))
				dbSelectArea("SAL")
				SAL->(dbSetOrder(3))
				SAL->(dbSeek(xFilial("SAL") + cGrupo + SAK->AK_COD))
				If SAL->AL_LIBAPR == "A"
					dbSelectArea("SCS")
					SCS->(dbSetOrder(2))
					If SCS->(dbSeek(xFilial("SCS") + SAK->AK_COD + DTOS(MaAlcDtRef(SCR->CR_LIBAPRO,SCR->CR_DATALIB,SCR->CR_TIPOLIM))))
						If ! U_LastAprov(SCR->CR_FILIAL,SCR->CR_NUM,SCR->CR_NIVEL )
							RecLock("SCS",.F.)
							//SCS->CS_SALDO := SCS->CS_SALDO - SCR->CR_VALLIB
							SCS->CS_SSLDATU := SCS->CS_SALDO - SCR->CR_VALLIB
							MsUnlock()
							//u_avisaSCS(scs->cs_filial, scs->cs_aprov, scs->cs_data, scs->cs_ssldatu) // machado 49559 16/12/20
						EndIf	
					EndIf
				EndIf
			EndIf
			SCR->(dbSkip())
		EndDo
	EndIf	
	
	RestArea(_aArea)
					
Return lRet 

