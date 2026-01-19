#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FT300VLD  ºAutor ³ Cristiano Oliveira  ºData ³ 08/07/2019  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ ROTINA OPORTUNIDADES - VALIDA SE CAMPOS DO CENARIO ATUAL   º±±
±±º          ³ FORAM PREENCHIDOS PARA PERMITIR AVANCAR O ESTAGIO/EVOLUCAO º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SULLAB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FT300VLD()
           
	Local lRet := .T.
	   		
	// PERMITE CRIAR EM 20% OU DIRETAMENTE EM 40% E VALIDA O PREENCHIMENTO DOS CAMPOS OBRIGATORIOS PARA 40% (20% É X3_OBRIGAT PADRAO)
	If AD1->AD1_STAGE = "000001" .AND. M->AD1_STAGE > "000001"
		If M->AD1_STAGE == "000002"
		//	If EMPTY(M->AD1_TAMROT) .OR. EMPTY(M->AD1_DEQUIP) .OR. EMPTY(M->AD1_TEMPOC) .OR. EMPTY(M->AD1_TABPRE) .OR. EMPTY(M->AD1_MOTROC) // 20%
			If EMPTY(M->AD1_CODPRO) .OR. EMPTY(M->AD1_PRCATU) .OR. EMPTY(M->AD1_MODALI) .OR. EMPTY(M->AD1_ROTDEM) // 40%
				lRet := .F.
				MsgAlert("Campos de 40% devem ser preenchidos: EQP.SULLAB, TARGET PRICE, MODALIDADE E ROTINA DETALHADA")
			EndIf
		ElseIf M->AD1_STAGE > "000002"
			lRet := .F.
			MsgInfo("É necessário evoluir gradativamente.")			
		EndIf
	EndIf
	
	If AD1->AD1_STAGE = "000002" .AND. M->AD1_STAGE > "000002"
		If M->AD1_STAGE == "000003"				
			If EMPTY(AD1->AD1_NUMORC) .AND. EMPTY(M->AD1_NUMORC)
				lRet := .F.
				MsgAlert("Orçamento deve ser gerado para evoluir 60%")
			EndIf
		ElseIf M->AD1_STAGE > "000003"
			lRet := .F.
			MsgInfo("É necessário evoluir gradativamente.")
		EndIf
	EndIf
	/* #27450, Comentado o bloco, conforme solicitação da tarefa. Mauro - Solutio. 25/06/2020.
	If AD1->AD1_STAGE = "000003" .OR. AD1->AD1_STAGE = "000004"
		If M->AD1_STAGE == "000005"				
			If EMPTY(POSICIONE("AC9",2,'01  '+'AD1'+XFILIAL("AD1")+AD1->AD1_NROPOR,"AC9_CODOBJ"))
				lRet := .F.
				MsgAlert("A proposta comercial assinada deve ser anexada para evoluir 100%")
			EndIf
		EndIf
	EndIf
	*/
Return(lRet)