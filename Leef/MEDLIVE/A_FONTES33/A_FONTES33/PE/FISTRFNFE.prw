#Include 'Protheus.ch'

// -- autor: Alisson R. Teles
// -- data : 25 de junho de 2015
User Function FISTRFNFE()
	Local aTRB   := GetArea()
	Local isSaida:= AllTrim(cValToChar(mv_par01)) != '2'
	
	if isSaida
	    IF CFILANT=='0101'
		   aadd(aRotina,{'Etiqueta Volumes','U_FB602ACD("000001", SF2->F2_DOC, SF2->F2_SERIE, .T.)', 0 , 4,0,NIL})
		ELSEIF CFILANT=='0105'
		   aadd(aRotina,{'Etiqueta Volumes','U_FB602ACD("000015", SF2->F2_DOC, SF2->F2_SERIE, .T.)', 0 , 4,0,NIL})
		ENDIF   
	endIf
    aadd(aRotina,{'# Envia e-Mail(Danfe/XML/Boleto)','U_ENVEMAIL()', 0 , 4,0,NIL})
	aAdd( aRotina,{'Imprimir CCe','U_ltCCe()'        ,0,3,0,.F.})    // machado 05/11/21
	
	RestArea(aTRB)
Return

