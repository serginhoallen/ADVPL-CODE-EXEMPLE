#Include 'Protheus.ch'
#Include 'rwmake.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M460FIM      º Autor ³ Bruno Silva        º Data ³  21/12/15º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUnidade  TRS     	   º Contato ³ bruno.fernando@totvs.com.br        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³PE para customizacoes na NFe de Saida                       º±±
±±?       	                                         	                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico para TNH                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºAnalista  ³ Data	   ³Manutencao Efetuada                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º          ³  /  /   ³                                                  º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function M460FIM()
	Local _aArea := GetArea()
	Local _lRet  := .T.

	// Chama Tela dos Dados Adicionais, se não for chamado pelo schedule
	If ! 'SCHEDULE' $ Upper(Alltrim(GetEnvServer()))
		_DadosAdic()
	EndIf

	RestArea(_aArea)
Return(_lRet)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da funcao _DadosAdic()               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function _DadosAdic()
	Local cRotina   := FunName()
	Local _cNota    := SF2->F2_DOC
	Local _cSerie   := SF2->F2_SERIE
	Local _cTransp  := SF2->F2_TRANSP
	Local _cTrOld  := SF2->F2_TRANSP
	Local _nQuant1  := SF2->F2_VOLUME1
	Local _nPesBru  := SF2->F2_PBRUTO
	Local _nPesLiq  := SF2->F2_PLIQUI
	Local _cEspeci1 := SF2->F2_ESPECI1
	Local _cMarca  	:= ""
	Local _nNumer   := 0
	Local _cPlaca   := SF2->F2_PLACA
	Local _cUfPlaca := SF2->F2_UFPLACA
	Local _cMenExp  := IIF(Empty(SF2->F2_TMENEXP), Posicione("SC5",7, xFilial("SC5") + _cNota + _cSerie, "C5_MENNOTA"),;
	SF2->F2_TMENEXP)
	Local _cMenEx2  := SF2->F2_TMENEX2
	Local _cMenEx3  := SF2->F2_TMENEX3

	// Exportacao
	Local cFatCom    := SF2->F2_TFATCOM
	Local cNavio     := SF2->F2_TNAVIO
	Local cRE        := SF2->F2_TRE
	Local cPorOri    := SF2->F2_TPORORI
	Local cPorDest   := SF2->F2_TPORDES
	Local cContainer := SF2->F2_TCONTAI
	Local cLacre     := SF2->F2_TLACRE
	Local cTara      := SF2->F2_TTARA
	Local cPlCarreta := SF2->F2_TPLACAR
	Local cPlCavalo  := SF2->F2_TPLACAV
	Local cMotorista := SF2->F2_TMOTORI
	Local cMsgMerc   := SF2->F2_TMSGMER

	Local lSair	   := .F.
	Local nLin

	Private cLocCarreg := SF2->F2_TLOCCAR

	//alert(cRotina)
	_cMarca  	:= SF2->F2_TMARCA
	_nNumer     := SF2->F2_TNUMCXA
	While .T.
		lSair := .F.
		nLin := 10

		If SF2->F2_EST == "EX"
			@ 000, 000 TO 600, 680 DIALOG oDlg1 TITLE "Dados Complementares - NF " + SF2->F2_DOC
		Else
			@ 000, 000 TO 360, 700 DIALOG oDlg1 TITLE "Dados Complementares - NF " + SF2->F2_DOC
		EndIf
		@ nLin , 005 SAY "Transportadora"
		@ nLin , 055 GET _cTransp   	PICTURE "@!" VALID ExistCpo("SA4",_cTransp) .OR. EMPTY(_cTransp) F3("SA4") SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "Qtde Volumes"
		@ nLin , 055 GET _nQuant1   	PICTURE "@E 999999" 									SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "Peso Bruto "
		@ nLin , 055 GET _nPesBru    PICTURE "@E 999,999.999" 						        SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "Peso Líquido "
		@ nLin , 055 GET _nPesLiq    PICTURE "@E 999,999.999" 							    SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "Especie "
		@ nLin , 055 GET _cEspeci1  PICTURE "@!" 	VALID !Empty(_cEspeci1)			SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "Marca "
		@ nLin , 055 GET _cMarca  	PICTURE "@!" 											SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "Numeração "
		@ nLin , 055 GET _nNumer   	PICTURE "@!"                                        	SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "Placa Veículo "
		@ nLin , 055 GET _cPlaca     	PICTURE "@!"								SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "UF Placa "
		@ nLin , 055 GET _cUfPlaca   	PICTURE "@!" 										SIZE  53, 11
		nLin += 12
		@ nLin , 005 SAY "Mensagem Extra "
		@ nLin , 055 GET _cMenExp    PICTURE "@!" 		    	                            SIZE  260, 11
		nLin += 12
		@ nLin , 005 SAY "Mensagem Extra 2"
		@ nLin , 055 GET _cMenEx2    PICTURE "@!" 		 	                                SIZE  260, 11
		nLin += 12
		@ nLin , 005 SAY "Mensagem Extra 3"
		@ nLin , 055 GET _cMenEx3    PICTURE "@!" 			                                SIZE  260, 11

		nLin += 18

		// Dados para exportação
		If SF2->F2_EST == "EX"
			@ nLin, 005 SAY Replicate('-',62) + " Dados para Exportação " + Replicate('-',62)
			nLin += 12
			@ nLin, 005 SAY "Fatura"
			@ nLin, 025 GET cFatCom    PICTURE "@!" SIZE  60, 11
			@ nLin, 115 SAY "Navio"
			@ nLin, 135 GET cNavio     PICTURE "@!" SIZE  110, 11
			nLin += 12
			@ nLin, 005 SAY "RE"
			@ nLin, 025 GET cRE        PICTURE "@!" SIZE  100, 11
			nLin += 12
			@ nLin, 005 SAY "Porto Origem"
			@ nLin, 045 GET cPorOri    PICTURE "@!" SIZE  130, 11
			nLin += 12
			@ nLin, 005 SAY "Porto Destino"
			@ nLin, 045 GET cPorDest   PICTURE "@!" SIZE  130, 11
			nLin += 12
			@ nLin, 005 SAY "Container Nro"
			@ nLin, 045 GET cContainer PICTURE "@!" SIZE  80, 11
			@ nLin, 145 SAY "Lacre"
			@ nLin, 165 GET cLacre     PICTURE "@!" SIZE  60, 11
			@ nLin, 235 SAY "Tara"
			@ nLin, 250 GET cTara      PICTURE "@!" SIZE  60, 11
			nLin += 12
			@ nLin, 005 SAY "Placa Carreta"
			@ nLin, 045 GET cPlCarreta PICTURE "@!" SIZE  50, 11
			@ nLin, 115 SAY "Placa Cavalo"
			@ nLin, 150 GET cPlCavalo  PICTURE "@! SIZE  50, 11
			nLin += 12
			@ nLin, 005 SAY "Nome Motorista"
			@ nLin, 045 GET cMotorista PICTURE "@!" SIZE  200, 11
			nLin += 12
			@ nLin, 005 SAY "Local Carregamento"
			@ nLin, 055 GET cLocCarreg PICTURE "@!" SIZE  240, 11 F3("LOCCAR") Valid LocCarr()
			nLin += 12
			@ nLin, 005 SAY "Mens. Mercadoria"
			@ nLin, 055 GET cMsgMerc   PICTURE "@!" SIZE  240, 11
			nLin += 18
		EndIf

		@ nLin, 055 BMPBUTTON TYPE 1 ACTION ( lSair := .T. , oDlg1:End() )

		ACTIVATE DIALOG oDlg1 CENTERED

		If _nQuant1 == 0
			If !MsgNoYes("Deseja emitir esta NF sem informar o número de Volumes?")
				Loop
			EndIf
		EndIf

		If _cTrOld !=_cTransp
			If !MsgNoYes("Deseja alterar o fornecedor da nota de Saída?")
				Loop
			EndIf
		EndIf

		IF lSair
			Exit
		EndIf
	EndDo



	dbSelectArea("SF2")
	RecLock("SF2",.F.)

	SF2->F2_TRANSP  := _cTransp
	SF2->F2_VOLUME1 := _nQuant1
	SF2->F2_ESPECI1 := _cEspeci1
	SF2->F2_PBRUTO  := _nPesBru
	SF2->F2_PLIQUI  := _nPesLiq
	SF2->F2_PLACA	:= _cPlaca
	SF2->F2_UFPLACA	:= _cUfPlaca
	SF2->F2_TMENEXP := _cMenExp
	SF2->F2_TMENEX2 := _cMenEx2
	SF2->F2_TMENEX3 := _cMenEx3
	SF2->F2_TMARCA  := _cMarca
	SF2->F2_TNUMCXA := _nNumer

	If SF2->F2_EST == "EX"
		SF2->F2_TFATCOM := cFatCom
		SF2->F2_TNAVIO := cNavio
		SF2->F2_TRE     := cRE
		SF2->F2_TPORORI := cPorOri
		SF2->F2_TPORDES := cPorDest
		SF2->F2_TCONTAI := cContainer
		SF2->F2_TLACRE := cLacre
		SF2->F2_TTARA := cTara
		SF2->F2_TPLACAR := cPlCarreta
		SF2->F2_TPLACAV := cPlCavalo
		SF2->F2_TMOTORI := cMotorista
		SF2->F2_TLOCCAR	:= cLocCarreg
		SF2->F2_TMSGMER := cMsgMerc
	EndIf

	MsUnlock()

Return


Static Function LocCarr()

	Local cEndLoc := ""

	dbSelectArea("SA2")
	SA2->(dbSetOrder(1))
	If SA2->(dbSeek( xFilial("SA2") + cLocCarreg ))
		cEndLoc += Alltrim(SA2->A2_NOME) + ", "
		cEndLoc += "CNPJ: " + Transform(SA2->A2_CGC, PesqPict("SA2","A2_CGC")) + ", "
		cEndLoc += "IE: "+ Alltrim(SA2->A2_INSCR) + ", "
		cEndLoc += Alltrim(SA2->A2_END) + ", "
		If ! Empty(SA2->A2_NR_END)
			cEndLoc += "N: "+ Alltrim(SA2->A2_NR_END) + ", "
		EndIf
		cEndLoc += Alltrim(SA2->A2_MUN)
		cLocCarreg := cEndLoc
	EndIf

Return .T.

