#Include "Totvs.ch"


User Function SACI008()
	Local aAreaAtu:=GetArea()
	Local aAreaSE1:=GetArea()
	Local aDadosTit
	Local cMensagem


	If AllTrim(SE1->E1_PREFIXO)=="PRE" 
		aDadosTit:={cEmpAnt, cFilAnt}
		AAdd(aDadosTit,SE1->(Recno()))
		AAdd(aDadosTit,cBanco)
		AAdd(aDadosTit,cAgencia)
		AAdd(aDadosTit,cConta)
		AAdd(aDadosTit,.F.)


		// cMensagem:= Startjob("U_GERASE1" ,GetEnvServer(),.T.,aDadosTit )
		cMensagem:= U_GERASE1(aDadosTit)

		If !Empty(cMensagem)
			Help(Nil, Nil, ProcName( 0 ), Nil, "Erro ao gerar o titulo RA"+CRLF+cMensagem, 1, 0, Nil, Nil, Nil, Nil, Nil, { "" })
		EndIf

	Endif
	RestArea(aAreaSE1)
	RestArea(aAreaAtu)

Return
