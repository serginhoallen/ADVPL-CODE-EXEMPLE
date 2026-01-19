#Include "Protheus.ch"
#Include "RWMAKE.CH"

User Function LP1708()

	Local cConta := "" 

	dbselectarea("SE2")
	dbsetorder(1)

	If Type('cCodRet') <> 'C'
		If SE2->(dbseek(xFilial("SE2") + PADR( "", TAMSX3("E2_PREFIXO")[1] ) + PADR( SD1->D1_DOC, TAMSX3("E2_NUM")[1] ) + PADR( "", TAMSX3("E2_PARCELA")[1] )))
			While SE2->(!eof())
				If SD1->D1_FORNECE==SE2->E2_FORNECE .AND. SE2->E2_TIPO==PADR( "NF", TAMSX3("E2_TIPO")[1] )
					IF SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ "1708"
					    cConta := "2010406"
					ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ "8045"
					    cConta := "2010407"
					ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ "3280"
					    cConta := "2010404"
					ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ "0473"
					    cConta := "2010405"        
		    		ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ "0422"
		    		    cConta := "2010405" 
					ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ '0561'
						cConta := "2010401"
					ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ '3562'
						cConta := "2010402"
					ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ '0588'
						cConta := "2010403"
					ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ '9385'
						cConta := "2010422"
					ElseIf SD1->D1_VALIRR<>0 .AND. ALLTRIM(SE2->E2_CODRET) $ '0481'
						cConta := "2010405"
					ElseIf SD1->D1_VALIRR<>0 .AND. Empty(SE2->E2_CODRET)
					    cConta := "2010406"
					EndIf
				EndIf 
				SE2->(dbskip())
			EndDo
		EndIf
		SE2->( dbCloseArea() )
	Else 
		IF SD1->D1_VALIRR<>0 .AND. cCodRet $ "1708"
		    cConta := "2010406"
		ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ "8045"
		    cConta := "2010407"
		ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ "3280"
		    cConta := "2010404"
		ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ "0473"
		    cConta := "2010405"        
    	ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ "0422"
    	    cConta := "2010405" 
		ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ '0561'
			cConta := "2010401"
		ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ '3562'
			cConta := "2010402"
		ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ '0588'
			cConta := "2010403"
		ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ '9385'
			cConta := "2010422"
		ElseIf SD1->D1_VALIRR<>0 .AND. cCodRet $ '0481'
			cConta := "2010405"
		ElseIf SD1->D1_VALIRR<>0 .AND. Empty(cCodRet)
		    cConta := "2010406"
		EndIf
	EndIf 
Return(cConta)
