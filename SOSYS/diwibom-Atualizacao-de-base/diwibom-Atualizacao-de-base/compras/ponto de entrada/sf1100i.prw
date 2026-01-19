#include "rwmake.ch"
#include "topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ SF1100I  ³ Autor ³ Eleandro Casagrande   ³ Data ³ Mai/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada apos gravacao do SF1 (nota fiscal entrada)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Utilizacao³ Especifico para Divibom                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 15.08.06 ³ Eleandro      ³tratamento para contrato de bonificacao     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function SF1100I()
	
	Local _aAmb    := U_SalvaAmb()
	Local _aArea   := getarea()
	
	Local _cNumnf  := SF1->F1_DOC
	Local _cSernf  := SF1->F1_SERIE
	Local _cFornf  := SF1->F1_FORNECE
	Local _cLojnf  := SF1->F1_LOJA
	Local _dDatnf  := SF1->F1_EMISSAO
	Local _cTipnf  := SF1->F1_TIPO
	Local xNumMov  := SF1->F1_CODMOVI
	Local _cNomcli := fBuscaCpo("SA1",1,xFilial("SA1")+_cFornf+_cLojnf,"A1_NOME")
	
	If _cTipnf == "D" .And. SD1->D1_DESCRI != "CONSERVADORA"
		
		// nota fiscal de devolucao (saidas)
		_aAreaSZ2 := GetArea()
		DbSelectarea("SZ2")
		DbSetOrder(1)
		if dbseek(xFilial("SZ2")+_cNumnf+_cSernf+_cFornf+_cLojnf)
			_cMotnf := SZ2->Z2_MOTIVO
			RecLock("SZ2",.F.)
		else
			_cMotnf := space(60)
			RecLock("SZ2",.T.)
		endif
		
		//20170511 - alteração na tela de motivo
		@ 200,100 TO 350, 500 DIALOG oDlg1 TITLE "Informe o motivo da devolucao"
		
		cComboDev := "  "
		cComboTro := "  "
		aItenDev:= CarregaX5("ZY")
		aItenTro:= CarregaX5("ZX")
								
		@ 005 ,005 Say "Motivo Devolucao"
		@ 005 ,050 COMBOBOX cComboDev ITEMS aItenDev SIZE 120, 010
		@ 015 ,005 Say "Motivo Troca"
		@ 015 ,050 COMBOBOX cComboTro ITEMS aItenTro SIZE 120, 010 
		
		@ 030,005 Say "Outros : "
		@ 030,050 GET _cMotnf PICTURE "@!" SIZE 120,20
		@ 045,110 BMPBUTTON TYPE 1 ACTION Close(oDlg1)
		ACTIVATE DIALOG oDlg1 CENTERED
		
		SZ2->Z2_NFISCAL := _cNumnf
		SZ2->Z2_SERIE   := _cSernf
		SZ2->Z2_CLIENTE := _cFornf
		SZ2->Z2_LOJA    := _cLojnf
		SZ2->Z2_NOMCLI  := _cNomcli
		SZ2->Z2_DATA    := _dDatnf
		//SZ2->Z2_MOTIVO  := _cMotnf
		
		SZ2->Z2_OUTROS := _cMotnf
		//20170511 - grava outros motivos
		If !Empty(cComboDev)
			SZ2->Z2_CODMOT := cComboDev
			SZ2->Z2_MOTIVO  :=  FBuscaCpo("SX5",1,xFilial("SX5")+"ZY"+cComboDev,"X5_DESCRI")
		Endif
		
		If !Empty(cComboTro)
			SZ2->Z2_CODTROC := cComboTro
			SZ2->Z2_MOTIVO  := FBuscaCpo("SX5",1,xFilial("SX5")+"ZX"+cComboTro,"X5_DESCRI")
		Endif
		
		MsUnlock("SZ2")
		RestArea(_aAreaSZ2)
		
		
	EndIf
	
	// -----------------------------------------------------------------------
	// tratamento para devolucao por contrato de bonificacao (estornar o saldo)
	//201507116 - estorno do saldo foi reativado para as situacoes de devolucao de bonificao.
	//quanto existir uma troca de nota, nao deve fazer o estorno do saldo do contrato de bonificacao
	_lEstContr := .F.
	_cNfOri := ""
	_cSrOri := ""
	_aAreaSD1 := GetArea()
	dbselectarea("SD1")
	dbsetorder(1)
	if dbseek(xFilial("SD1") + _cNumnf + _cSernf + _cFornf + _cLojnf )
		_cNfOri := sd1 -> d1_nfori
		_cSrOri := sd1 -> d1_seriori
		_lEstContr := fBuscaCpo("SF4",1,xFilial("SF4")+SD1->D1_TES,"F4_ESTCONT") == "S"
	endif
	RestArea(_aAreaSD1)
	
	
	
	// ----------------------------
	// procura o numero do contrato
	_cContr := ""
	_aAreaSF2 := GetArea()
	dbselectarea("SF2")
	dbsetorder(1)
	if dbseek(xFilial("SF2") + _cNfOri + _cSrOri)
		_cContr := sf2 -> f2_ctrboni
	endif
	RestArea(_aAreaSF2)
	
	// ---------------------------------------------------
	// retorna o saldo do contrato no valor da nota fiscal
	if !empty(_cContr)
		
		_aAreaSZR := GetArea()
		dbselectarea("SZR")
		dbsetorder(1)
		if dbseek(xFilial("SZR") + _cContr )
			If SZR->ZR_IMPORTA = 'S' //20150716 - caso tenha sido criado na importação do pedido, deve remover o contrato.
				reclock("SZR", .f. )
					//SZR->ZR_MOTIVO := "DELETADO - PE SF1100I "+SZR->ZR_MOTIVO
					//20160721 - alterado para deixa apenas o status
					SZR->ZR_SITUA  := "4"
					SZR->ZR_SALDO   := 0
				MsUnlock()
				
				/*reclock("SZR", .f. )
					DbDelete()
				MsUnlock()*/
			ElseIf _lEstContr //estorno apenas se nao for troca de nota
				reclock("SZR", .f. )
				szr->zr_saldo := (szr->zr_saldo + sf1->f1_valmerc)
				// situacao do contrato
				if szr -> zr_saldo < 0 .or. szr -> zr_saldo == 0
					szr -> zr_saldo := 0
					szr -> zr_situa := "2"  // pagto total
				elseif szr -> zr_saldo > 0 .and. szr -> zr_saldo < szr -> zr_total
					szr -> zr_situa := "3"  // pagto parcial
				elseif szr -> zr_saldo == szr -> zr_total
					szr -> zr_situa := "1"  // aberto
				endif
				msunlock("SZR")
			Endif
			
			
		endif
		
		
		RestArea(_aAreaSZR)
		
		// --------------------------------------------
		// deleta o registro gerado da bonificacao paga
		_aAreaSZS := GetArea()
		dbselectarea("SZS")
		dbsetorder(3)
		if dbseek(xFilial("SZS") + _cNfOri + _cSrOri )
			reclock("SZS", .f. )
			dbdelete()
			msunlock("SZS")
		endif
		RestArea(_aAreaSZS)
		
	endif



//20141103 - grava qual é o usuário que gerou a nota
If SF1->(FieldPos('F1_USRIMP')) > 0
	RecLock("SF1",.f.)
	SF1->F1_USRIMP := __CUSERID // 20141023 - grava no nota qual era o usuário que faturou a nota para poder filtra na impressão
	MsUnlock()
Endif



//20150128 - VERIFICAÇÃO DE CALCULCAR AUTOMATICO RATEIO - DE_VALOR
//DE_FILIAL+DE_DOC+DE_SERIE+DE_FORNECE+DE_LOJA+DE_ITEMNF+DE_ITEM
DbSelectArea("SDE")
DbSetOrder(1)
If DbSeek(xFilial("SDE")+_cNumnf+_cSernf+_cFornf+_cLojnf)
	_nTotal := 0
	While !Eof() .and. SDE->DE_DOC == _cNumnf .and. SDE->DE_SERIE == _cSernf
		
		Reclock("SDE" , .F.)
		SDE->DE_VALOR = Round(SF1->F1_VALMERC * (SDE->DE_PERC/100), 2)
		_nTotal += SDE->DE_VALOR
		MsUnlock()
		
		SDE->(DbSkip())
	Enddo
	
	
	
Endif

U_SalvaAmb(_aAmb)

RestArea(_aArea)

return


Static Function CarregaX5(_cTabela)

Local aArray := {} //Para retornar para um combobox

aADD(aArray, "  " )
DbSelectArea("SX5")
DbSetOrder(1)
DbSeek(xFilial("SX5")+_cTabela,.T.)
Do While !Eof() .And. SX5->X5_FILIAL==xFilial("SX5") .And. SX5->X5_TABELA == _cTabela
	
	
	aADD(aArray, Alltrim(SX5->X5_CHAVE) + "=" + Alltrim(SX5->X5_DESCRI))
	
	DbSelectArea("SX5")
	DbSkip()
Enddo

Return aArray
