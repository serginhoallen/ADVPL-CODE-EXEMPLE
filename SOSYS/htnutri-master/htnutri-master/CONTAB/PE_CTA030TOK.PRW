#Include 'Protheus.ch'

User Function CTA030TOK()

Local nOpc := PARAMIXB
Local nField := 0

Local lRet := .F.  // retornando FALSE sempre continua com as demais validacoes e  gravacao

//If MsgYesNo("Deseja Abandonar a Validação / Gravação e voltar a editar o formulário ? ", "Abandonar")
If INCLUI
	cFilEmp := cFilAnt
	//   M->CTT_CUSTO := CTT->CTT_CUSTO
	// copia o registro atual
	DbSelectArea("CTT")
	For nField := 1 To FCount()
		&("v"+fieldname(nfield)):= &("M->"+fieldname(nfield)) //fieldget(nField)
	Next
	vctt_desc01 := m->ctt_desc01
	
	dbSelectArea("SM0")
	dbSetOrder(1)
    SM0->(DbGoTop()) // Sosys - Sempre inicia posicionado na primeira filial
	While !sm0->(eof())
		If cFilEmp == AllTrim(sm0->m0_codfil)
			sm0->(dbskip())
			loop
		Endif
		// insere novo registro
		DbSelectArea("CTT")
		RecLock('CTT',.T.)
		For nField := 1 To FCount()
			If Alltrim(fieldname(nfield)) == "CTT_FILIAL"
				CTT->CTT_FILIAL := sm0->m0_codfil
			Else
				var:=&("v"+fieldname(nfield))
				fieldput(nfield, var)
			Endif
		Next
		msunlock()
		sm0->(dbskip())
	End
	
EndIf

Return( lRet )
