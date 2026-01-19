#INCLUDE "rwmake.ch"

User Function SF1100E()
	
	/*/
	ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
	±±ºPrograma  ³ SF1100E  º Autor ³ Eleandro Casagrandeº Data ³  Maio/2004  º±±
	±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºDescricao ³ Ponto de entrada exclusao nf de entrada                    º±±
	±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
	±±ºUso       ³ Especifico para Divibom                                    º±±
	±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
	±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
	ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/
	
	_aArea  := GetArea()
	_cNumnf := SF1->F1_DOC
	_cSernf := SF1->F1_SERIE
	_cForne := SF1->F1_FORNECE
	_cLjfor := SF1->F1_LOJA
	_cTipon := SF1->F1_TIPO
	
	If _cTipon == "D"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³No caso da exclusao da nota de devolucao     ³
		//³excluir o reg. gerado historico devolucao SZ2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SZ2")
		DbSetOrder(1)
		If dbseek(xFilial("SZ2")+_cNumnf+_cSernf+_cForne+_cLjfor)
			RecLock("SZ2",.F.)
			DbDelete()
			MsUnlock()
		Endif
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³tratamento para devolucao por contrato de bonificacao (estornar o saldo)
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_cNfOri := ""
		_cSrOri := ""
		dbselectarea("SD1")
		dbsetorder(1)
		if dbseek(xFilial("SD1") + _cNumnf + _cSernf + _cForne + _cLjfor )
			_cNfOri := sd1 -> d1_nfori
			_cSrOri := sd1 -> d1_seriori
		endif
		
		// procura o numero do contrato
		_cContr := ""
		dbselectarea("SF2")
		dbsetorder(1)
		if dbseek(xFilial("SF2") + _cNfOri + _cSrOri )
			_cContr := sf2 -> f2_ctrboni
		endif
		
		// retorna o saldo do contrato no valor da nota fiscal
		dbselectarea("SZR")
		dbsetorder(1)
		if dbseek(xFilial("SZR") + _cContr )
			reclock("SZR", .f. )
			
		
		
			szr -> zr_saldo := (szr -> zr_saldo - sf1 -> f1_valmerc)
			// situacao do contrato
			if szr -> zr_saldo < 0 .or. szr -> zr_saldo == 0
				szr -> zr_saldo := 0
				szr -> zr_situa := "2"  // pagto total
			elseif szr -> zr_saldo > 0 .and. szr -> zr_saldo < szr -> zr_total
				szr -> zr_situa := "3"  // pagto parcial
			elseif szr -> zr_saldo == szr -> zr_total
				szr -> zr_situa := "1"  // aberto
			endif
		
			msunlock()
		endif
		
		// deleta o registro gerado da bonificacao paga
		dbselectarea("SZS")
		dbsetorder(3)
		if dbseek(xFilial("SZS") + _cNfOri + _cSrOri )
			reclock("SZS", .f. )
			dbdelete()
			msunlock()
		endif
		
		//
		
	Endif
	
	RestArea(_aArea)
	
Return