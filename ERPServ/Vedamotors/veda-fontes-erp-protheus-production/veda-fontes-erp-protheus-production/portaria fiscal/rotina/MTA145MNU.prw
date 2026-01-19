
User Function MTA145MNU()

	Local nPos := 0
	
	If Upper(AllTrim(FunName())) == "MATA145"
	
		nPos := aScan(aRotina, {|arr| Upper(AllTrim(arr[1])) == "HOMOLOGAR" })
		
		If nPos > 0
			aDel(aRotina, nPos)
			aSize(aRotina, Len(aRotina)-1)
		EndIf     
		
		AADD(aRotina,{"Romaneio de Recebimento","U_C2RELATO",0,Len(aRotina)})
	
	EndIf

Return   

//Revisão 000 - FABRICIO E. RECHE - 01/08/2013 - Criação                  
//Revisão 001 - FABRICIO E. RECHE - 21/02/2014 - Adicionado relatório de romaneio de recebimento no "Acoes Relacionadas"