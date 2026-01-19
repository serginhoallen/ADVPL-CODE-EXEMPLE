#INCLUDE "TOTVS.CH"

User Function XMLENV01()
Local aDest := PARAMIXB


	// Isso pra garantir que o CRM não vai mandar algum CNPJ em cliente do exterior
	// Já que teremos a transmissao automatica
	if SA1->A1_EST == "EX"

		aDest[4][1] := space( 14 )  // CNPJ
		aDest[4][7] := "9999999"    // COD_MUN
		aDest[4][10] := "00000000"	// CEP - Item 18 da planilha da Fabi!	
	
    endif

    // Array aProd - Valor Total de Deducoes - Zerado para não duplicar o valor na tag ValorDeducoes
    If aDest[1][1][29] > 0 
    	aDest[1][1][29] := 0
    EndIf
    
    // Pra mitigar o erro L37
    aDest[4][13] := " "

Return aDest
