#Include "TOTVS.ch"
#include 'parmtype.ch'
#include "tbiconn.ch"

/*
	@type  Function
	@author Márcio
	@since 13/072021
	@version version 1.0
*/
 
User Function mt010grvz()

	Local aArea  := GetArea()
	Local xa     := 1
	Local aDados := {}

	if nLeadTime > 0
		// FWAlertSuccess("Mensagem de sucesso", "Gravando os dados na SA5.")
		// CEMPANT
		//PREPARE ENVIRONMENT EMPRESA CNUMEMP FILIAL CFILANT TABLES 'AIA,SA5'  MODULO 'COM'
	//	PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" TABLES 'AIA,SA5' MODULO 'COM'

//		cResp := FWAlertYesNo("", "Atualizar todas as tabelas deste fornecedor?")

		For xa := 1 to Len(aCols)
			aDados    := {}
			cCodigo   := acols[xa,2]
			cDescPro  := acols[xa,3]
			dbSelectArea("SA5") ; dbSetOrder(2) // FILIAL PRODUTO FORNEC LOJA 
			//DbOrderNickName("TABLEEF") // 16
			dbgotop()
			cChvTab  := xFilial("SA5") + cCodigo + M->AIA_CODFOR + M->AIA_LOJFOR //+ M->AIA_CODTAB
			//cChave   := xFilial("SA5") + cCodigo + M->AIA_CODFOR + M->AIA_LOJFOR
			aTabelas := {}
		   // Aadd(aTabelas,M->AIA_CODTAB)
				if DbSeek(cChvTab) //, .T. ) 
 					/*while SA5->(A5_FILIAL + A5_PRODUTO + A5_FORNECE + A5_LOJA) == cChave .and. !eof()
						Aadd(aTabelas,SA5->A5_CODTAB) // == M->AIA_CODTAB
						DbSkip()
					end	
					For xtb := 1 to Len(aTabelas)
						cChvTab  := xFilial("SA5") + cCodigo + M->AIA_CODFOR + M->AIA_LOJFOR + aTabelas[xtb]
						if DbSeek(cChvTab)  // se existir altera se não inclui		  */
					U_gravaA5(.F.)
				else
					U_gravaA5(.T.)
				endif
				/*	Next
				else	
					U_gravaA5(.T.)									
			
				endif	*/
		Next
		//RESET ENVIRONMENT
	endif
	RestArea(aArea)
Return
//------------------------------------------------------
User Function gravaA5(opi)
	
	if opi
		//DbOrderNickName("TABLEEF")
		RecLock("SA5",.t.)
		SA5->A5_FILIAL  := xFilial("SA5")
		SA5->A5_PRODUTO := cCodigo       
		SA5->A5_NOMPROD := cDescPro      
		SA5->A5_FORNECE := M->AIA_CODFOR 
		SA5->A5_NOMEFOR := M->AIA_NOMFOR 
		SA5->A5_LOJA    := M->AIA_LOJFOR
		SA5->A5_CODTAB  := M->AIA_CODTAB 	 
		//SA5->A5_DSCTAB  := M->AIA_DESCRI 	- VER CAMPO
		//SA5->A5_CODPRF  := ""123456"         			  // CODIGO PROD NO FORNEC
		SA5->A5_PE      := nLeadTime     	  // ?
		SA5->A5_LEAD_T  := nLeadTime     	 
		SA5->A5_TIPE    := "2"           	  
		SA5->A5_SITU    := "B"                // ?
		SA5->A5_COND01  := M->AIA_CODPAG 
		//SA5->A5_STATUS" , "" ,         Nil})
		SA5->A5_DTRIAI  := M->AIA_DATDE   
		SA5->A5_VALRIAI := M->AIA_DATATE  
		SA5->A5_LOTEMIN := 1             
		SA5->A5_TOLEDIF := 3   
		
	else
		RecLock("SA5",.f.)
		SA5->A5_CODTAB  := M->AIA_CODTAB 
		SA5->A5_PE      := nLeadTime     	  // ?
		SA5->A5_LEAD_T  := nLeadTime     
		MsunLock()	 
	endif		

Return
/*
			SA5->A5_PRODUTO", cCodigo       
			SA5->A5_NOMPROD", cDescPro      
			SA5->A5_FORNECE", M->AIA_CODFOR 
			SA5->A5_NOMEFOR", M->AIA_NOMFOR 
			SA5->A5_NOMERED", M->AIA_NOMFOR 
			SA5->A5_LOJA"   , M->AIA_LOJFOR 
			SA5->A5_CODTAB" , M->AIA_CODTAB 	 
			SA5->A5_DSCTAB" , M->AIA_DESCRI 	 
			SA5->A5_CODPRF" , "123456"             // CODIGO PROD NO FORNEC
			SA5->A5_PE"     , nLeadTime     	  // ?
			SA5->A5_LEAD_T" , nLeadTime     	 
			SA5->A5_TIPE"   , "2"           	  
			SA5->A5_SITU"   , "B"              // ?
			SA5->A5_COND01" , M->AIA_CODPAG 
			//SA5->A5_STATUS" , "" ,         Nil})
			SA5->A5_DTRIAI" , M->AIA_DATDE   
			SA5->A5_VALRIAI", M->AIA_DATATE  
			SA5->A5_LOTEMIN", 1             
			SA5->A5_TOLEDIF", 3             

			//dbSelectArea("SA5") ; dbSetOrder(?)
			// If DbSeek(SA5) // se existir altera se não inclui
			//    cAcao == "A"

				cAcao := "I"
			
			IF cAcao == "I"
				cMsg := "Registro incluido com sucesso!"
				MSExecAuto({|x,y| Mata060(x,y)},aDados,3) //Inclusao
			ELSEIF cAcao == "A"
				cMsg := "Registro alterado com sucesso!"
				MSExecAuto({|x,y| Mata060(x,y)},aDados,4) //Aletaracao  	
			//ELSEIF ::_acao == "E"
				//	cMsg := "Registro apagado com sucesso!"
				//MSExecAuto({|x,y| Mata060(x,y)},aDados,5) //Exclusao  	  	
			ENDIF
	*/
