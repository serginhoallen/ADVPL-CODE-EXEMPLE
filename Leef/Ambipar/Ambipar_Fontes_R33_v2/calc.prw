#Include 'Protheus.ch'

User Function calc() //LP 650/001 E 655/007
	Local nRet := 0

	If SF4->F4_DUPLIC=="S" .and. !SF4->F4_CODIGO$ "051,017,038,053,481".and. !SD1->D1_RATEIO$"1"//.AND. !ALLTRIM(SF4->F4_CF)$"1653;2653" 
		nRet := SD1->(D1_TOTAL+D1_VALIPI+D1_VALFRE+D1_SEGURO+D1_DESPESA) - IIf(SF4->F4_PISCRED=="1",SD1->(D1_VALIMP5+D1_VALIMP6),0) - IIf(SF4->F4_CREDICM=="S",SD1->D1_VALICM,0)
	EndIf

Return nRet  



User Function calc2()  //LP 651/001 E  656/001   //23/04/18 não estamos mais usando, foi alterado LP conforme necessidade, validado por M. Flavia
	Local nRet := 0

	IF !SD1->D1_TES$"051".AND.SD1->D1_TIPO<>"D".AND.(SF4->F4_PISCOF)$"1/3".and.SF4->F4_PISCRED=="1".AND.SF4->F4_ATUATF=="N"
		nRet := SD1->((D1_TOTAL-D1_VALIMP5-D1_VALIMP6-SD1->D1_VALICM)/100*SDE->DE_PERC,SDE->DE_CUSTO1)
	EndIf

Return nRet


User Function calc3()  //LP 650/023 E 655/029
	Local nRet := 0

	If SF4->F4_DUPLIC=="S" .AND. SF4->F4_CODIGO == "051" .and. !SD1->D1_RATEIO$"1"
		nRet := SD1->(D1_TOTAL+D1_VALIPI+D1_VALFRE+D1_SEGURO+D1_DESPESA) - IIf(SF4->F4_PISCRED=="1",SD1->(D1_VALIMP5+D1_VALIMP6),0) - IIf(SF4->F4_CREDICM=="S",SD1->D1_VALICM,0) 
  		EndIf 
		
Return nRet


User Function calc4()   //LP 651/002 E 656/002
	Local nRet := 0

	If SF4->F4_DUPLIC=="S" .AND. SF4->F4_CODIGO == "051" .and. SD1->D1_RATEIO$"1"
  		nRet := SD1->((D1_TOTAL-D1_VALIMP5-D1_VALIMP6-SD1->D1_VALICM)/100*SDE->DE_PERC,SDE->DE_CUSTO1) 
  		EndIf 
		
Return nRet

User Function calc5() //LP 650/024 E 655/019
	Local nRet := 0

	If SF4->F4_DUPLIC=="N" .and. !SF4->F4_CODIGO$ "051,017,038,053,481".and. !SD1->D1_RATEIO$"1"//.AND. !ALLTRIM(SF4->F4_CF)$"1653;2653" 
		nRet := SD1->(D1_TOTAL+D1_VALIPI+D1_VALFRE+D1_SEGURO+D1_DESPESA) - IIf(SF4->F4_PISCRED=="1",SD1->(D1_VALIMP5+D1_VALIMP6),0) - IIf(SF4->F4_CREDICM=="S",SD1->D1_VALICM,0)
	EndIf

Return nRet  
