#include "Protheus.ch"

User Function AJU_TRACK()

	aCertifi := {}
	// Busca os Certificados
	cQuery := " SELECT XYZ.*, CONVERT( CHAR(10), CONVERT( DATETIME, XYZ.IIRTN_PositionTime, 103), 103)    as DataCertificado "
	cQuery += " FROM ReturnMessage_IIRTN XYZ "
	cQuery += "	WHERE " //IIRTN_MCTADDRES = '" + Trim(DA3->DA3_IDAUTR) + "'"  
	//cQuery += "  And Substring(IIRTN_TEXT,1,1) = '_' "     
	cQuery += "  Substring(IIRTN_TEXT,1,1) = '_' "     
	cQuery += "  And IIRTN_IMPSIGA Is Null "     
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRABA",.F.,.T.)                       
	DbGoTop()
	While !Eof()
	
		If ( nScan := ( Ascan( aCertifi, { |X| X[1] == TRABA->IIRTN_AccountNumber .and. X[2] == TRABA->IIRTN_MctAddres .and. X[3] == TRABA->IIRTN_GRMN } ))) == 0
	
			// Desmembra o texto do registro do autotrack
			aTexto := U_DesmText( TRABA->IIRTN_Text, "_" )
			
			x := 1
			x := 1
			x := 1
			// HJJ2146  
			// aTexto :=  U_DesmText ( "_243618_92647023000291_400_0_20" , "_" ) 
			//
			// 1) NRO CERTIFICADO
			// 2) CNPJ ou CPF DO FORNECEDOR
			// 3) QUANTIDADE DE LITROS (INTEIRO)
			// 4  VALOR INTEIRO
			// 5) VALOR DECIMAL
			
			// aCertifi
			// Elemento 01 = Campo 1 da Chave
			// Elemento 02 = Campo 2 da Chave
			// Elemento 03 = Campo 3 da Chave
			// Elemento 04 = Numero do Certificado
			// Elemento 05 = CNPJ ou CPF do Fornecedor
			// Elemento 06 = Quantidade de Litros (Inteiro)
			// Elemento 07 = Valor Unitário
			// Elemento 08 = Data do Certificado
	
			aAdd ( aCertifi, {  TRABA->IIRTN_AccountNumber,;
								TRABA->IIRTN_MctAddres ,;
							 	TRABA->IIRTN_GRMN ,;
							 	aTexto[1][1],;
							 	aTexto[2][1],;
							 	Val(aTexto[3][1]),;
							 	(((Val(aTexto[4][1])*100) + Val(aTexto[5][1]))/100),;
							 	STOD( SUBSTR(TRABA->DataCertificado,7,4) + SUBSTR(TRABA->DataCertificado,4,2) + SUBSTR(TRABA->DataCertificado,1,2) );
							 })
	
		EndIf
		
		DbSelectArea("TRABA") 
		DbSkip()
	EndDo
	DbSelectArea("TRABA")
	DbCloseArea()
	

	nCont := 0
	For nI := 1 To Len( aCertifi )
	
		If aCertifi[nI,8] <= CtoD("04/06/2010")
	
			//Update na tabela
			cUpDate := " UPDATE ReturnMessage_IIRTN "
			cUpDate += " SET	IIRTN_IMPSIGA	=	'S' "
			cUpDate += " WHERE IIRTN_AccountNumber = " + Trim(Str(aCertifi[nI][1]))
			cUpDate += "   AND IIRTN_MctAddres     = " + Trim(Str(aCertifi[nI][2]))
			cUpDate += "   AND IIRTN_GRMN          = " + Trim(Str(aCertifi[nI][3]))
			TcSqlExec(cUpDate)                                                          
			nCont += 1
		EndIf		
	Next
	                  
	
	If nCont > 0
		alert("certificados baixados: " + cvaltochar(nCont) )
	EndIf
	
RETURN	
