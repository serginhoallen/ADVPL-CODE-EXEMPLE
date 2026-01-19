#include "totvs.ch"
User Function CTBENT(cRet)
	Local aArea := GetArea()
	Local cResp    := ""   
	//Local cDoc     := SD2->(D2_FILIAL+D2_DOC+D2_SERIE)
	//Local cCliente := SD2->(D2_CLIENTE+D2_LOJA)
	//Local cProduto := SD2->D2_COD
	Local lFound   := .f.

	If Upper(AllTrim(SF2->F2_ESPECIE)) <> 'CTE' 
		If cRet == "CC" .AND. !EMPTY (SD2->D2_CCUSTO) 
			cResp := SD2->D2_CCUSTO  
			lFound := .t.
		ElseIf cRet == "IT" .AND. !EMPTY (SD2->D2_ITEMCC)
			cResp := SD2->D2_ITEMCC 
			lFound := .t.
		ElseIf cRet == "CL" .AND. !EMPTY (SD2->D2_CLVL)
			cResp := SD2->D2_CLVL  
			lFound := .t.			
		Endif
	Else
		IF SD2->D2_TIPO <> "C"
			BeginSql Alias "ZZ"
				Select DTC_CODPRO
				From %Table:DTC%
				Where %Notdel% and DTC_FILORI=%xFilial:DTC% and DTC_DOC = %Exp:SD2->D2_DOC% and DTC_SERIE = %Exp:SD2->D2_SERIE% and DTC_FILORI = %EXP:SD2->D2_FILIAL% 
			EndSql
			lFound := Posicione("SA7",1,xFilial("SA7")+SD2->(D2_CLIENTE+D2_LOJA)+ZZ->DTC_CODPRO,"!Eof()")
			ZZ->(DbCloseArea())
			RestArea(aArea)
			If lFound 
				If cRet == "CC" .AND. !EMPTY (SA7->A7_XCC)
					cResp := SA7->A7_XCC
				ElsEif cRet == "IT" .and. !EMPTY (SA7->A7_XITCTA)
					cResp := SA7->A7_XITCTA
				ElsEif cRet == "CL" .AND. !EMPTY (SA7->A7_XCLVL)		
					cResp := SA7->A7_XCLVL
				Else
					lFound := .f.
				Endif
			Endif
		ELSEIF SD2->D2_TIPO == "C"
			BeginSql Alias "ZZ"
				Select DTC_CODPRO
				From %Table:DTC%
				Where %Notdel% and DTC_FILORI=%xFilial:DTC% and DTC_DOC = %Exp:SD2->D2_NFORI% and DTC_SERIE = %Exp:SD2->D2_SERIORI% and DTC_FILORI = %EXP:SD2->D2_FILIAL% 
			EndSql
			lFound := Posicione("SA7",1,xFilial("SA7")+SD2->(D2_CLIENTE+D2_LOJA)+ZZ->DTC_CODPRO,"!Eof()")
			ZZ->(DbCloseArea())
			If lFound 
				If cRet == "CC" .AND. !EMPTY (SA7->A7_XCC)
					cResp := SA7->A7_XCC
				ElsEif cRet == "IT" .and. !EMPTY (SA7->A7_XITCTA)
					cResp := SA7->A7_XITCTA
				ElsEif cRet == "CL" .AND. !EMPTY (SA7->A7_XCLVL)		
					cResp := SA7->A7_XCLVL
				Else
					lFound := .f.
				Endif
			Endif
		Endif
	Endif
	If !lFound
		BeginSql Alias "ZZ"
			Select *
			From %Table:ZZ1%
			Where %NotDel% and ZZ1_FILIAL = %Exp:SD2->D2_FILIAL% and ZZ1_RECDES='R'
		EndSql
		If ZZ->(!Eof())
			If cRet == "CC"
				cResp := ZZ->ZZ1_CCUSTO  
			ElseIf cRet == "IT"
				cResp := ZZ->ZZ1_ITEM 
			ElseIf cRet == "CL"
				cResp := ZZ->ZZ1_CLASSE   	
			Endif
		Endif
		ZZ->(DbCloseArea())
	Endif	
	RestArea(aArea)
Return cResp 
