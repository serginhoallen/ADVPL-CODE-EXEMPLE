#Include 'Protheus.ch'
#Include 'RwMake.ch'
#Include 'Acda100.ch'
#Include 'Topconn.ch'
#Include 'tbiconn.ch'
#Include 'fileio.ch'

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB207FAT ³ Autor ³Diego Peruzzo                 ³ Data ³ 13/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³diego.peruzzo@totvs.com.br             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao que cria ordens de separacao por armazem                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function FB207FAT(cFil, cPedido)

	Local aArea			:= GetArea()
	Local aAreaSC9		:= SC9->(GetArea())
	Local aLoginImp 	:= {}
	
	// -- filtros para execucao de rotina de geracao de separacao
	Private nConfLote  := 1
	Private nEmbSimul  := 2 // Separacao com Embalagem Simultanea
	Private nEmbalagem := 2 // Embalagem
	Private nGeraNota  := 2 // Gera Nota
	Private nImpNota   := 2 // Imprime Nota
	Private nImpEtVol  := 2 // Imprime Etiquetas Oficiais de Volume
	Private nEmbarque  := 2 // Embarque
	Private nAglutPed  := 2 // Aglutina pedido
	Private nAglutArm  := 2 // Aglutina armazem
	private cSeparador := ""
	
	Private nHdl := 0
	Private _nHdl := 0
	
	Default cFil 	:= ""
	Default cPedido := ""

	cPedido := Left(cPedido,Len(SC9->C9_PEDIDO))

	// Gera Ordem de Separação
	GeraOrdSep(cFil, cPedido)
			
	RestArea(aAreaSC9)
	RestArea(aArea)
Return nil

/*
Geração da Ordem de Separação
*/

STATIC Function GeraOrdSep( cPedFil, cPedNum )

	Local nI
	Local cCodOpe   := ""
	Local aOrdSep	:= {}
	Local cArm		:= Space(2)
	Local cPedido	:= Space(6)
	Local cCliente	:= Space(6)
	Local cLoja		:= Space(2)
	Local cCondPag	:= Space(3)
	Local cLojaEnt	:= Space(2)
	Local cAgreg	:= Space(4)
	Local cOrdSep	:= Space(4)
	Local cTipExp	:= ""
	Local nPos      := 0
	Local lConsNumIt:= SuperGetMV("MV_CBCNITE",.F.,.T.) //Parametro que indica se deve ou nao considerar o conteudo do MV_NUMITEN
	Local lLocOrdSep:= .F.
	Local lImpr     := .F.
	Local lFinal	:= .T.

	Private lErroOS := .F.
	
// analisar a pergunta '00-Separacao,01-Separacao/Embalagem,02-Embalagem,03-Gera Nota,04-Imp.Nota,05-Imp.Volume,06-embarque,07-Aglutina Pedido,08-Aglutina Local,09-Pre-Separacao'
	If nEmbSimul == 1 // Separacao com Embalagem Simultanea
		cTipExp := "01*"
	Else
		cTipExp := "00*" // Separacao Simples
	EndIF
	If nEmbalagem == 1 // Embalagem
		cTipExp += "02*"
	EndIF
	If nGeraNota == 1 // Gera Nota
		cTipExp += "03*"
	EndIF
	If nImpNota == 1 // Imprime Nota
		cTipExp += "04*"
	EndIF
	If nImpEtVol == 1 // Imprime Etiquetas Oficiais de Volume
		cTipExp += "05*"
	EndIF
	If nEmbarque == 1 // Embarque
		cTipExp += "06*"
	EndIF
	If nAglutArm == 1 // Aglutina armazem
		cTipExp +="08*"
	EndIf
	If nConfLote == 1 // confere lote
		cTipExp +="10*"
	EndIf
	If nAglutPed == 1 // Aglutina pedido
		cTipExp +="11*"
	EndIf

	SBF->(DBSetOrder(2)) // -- BF_FILIAL+BF_PRODUTO+BF_LOCAL+BF_LOTECTL+BF_NUMLOTE+BF_PRIOR+BF_LOCALIZ+BF_NUMSERI
	SC5->(DbSetOrder(1))
	SC6->(DbSetOrder(1))
	SDC->(DbSetOrder(1))
	CB7->(DbSetOrder(2))
	CB8->(DbSetOrder(2))
	DCF->(DbSetOrder(2))

	lLocOrdSep := .F.
	
	//ConOut("Gerando OS")
	
	SC9->(DbSetOrder(1))
	SC9->(MsSeek( cPedFil + cPedNum ))

	While !SC9->(Eof()) .and. SC9->(C9_FILIAL+C9_PEDIDO) == cPedFil + cPedNum

		SB1->(MsSeek( xFilial("SB1") + SC9->C9_PRODUTO ))

		cCodOpe	 := CB1->CB1_CODOPE
	
		If !Empty(SC9->(C9_BLEST+C9_BLCRED+C9_BLOQUEI))
			//ConOut("ERRO1")
			lErroOS := .T.
			SC9->(DbSkip())
			Loop
		EndIf
	
		IF SC9->C9_BLWMS != "05" .and. DCF->(MsSeek(xFilial("DCF") + SC9->C9_SERVIC + PADR(SC9->C9_PEDIDO,Len(DCF->DCF_DOCTO)) + PADR(SC9->C9_ITEM,Len(DCF->DCF_SERIE)) + SC9->C9_CLIENTE + SC9->C9_LOJA + SC9->C9_PRODUTO  ) ) .and.  DCF->DCF_STSERV != '2' 
			lFinal := .F.
			//ConOut("ERRO2")
			SC9->(DbSkip())
			Loop
		Endif
		
		// neste caso a base tem sc9,sc5 e nao tem sc6,, problema de incosistencia de base
		If !SC6->(DbSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_PRODUTO))
			//ConOut("ERRO3")
			lErroOS := .T.
			SC9->(DbSkip())
			Loop
		EndIf
	
		If !("08*" $ cTipExp)  // gera ordem de separacao por armazem
			cArm := SC6->C6_LOCAL //SB1->B1_LOCCOL
		Else  // gera ordem de separa com todos os armazens
			cArm := Space(2)
		EndIf
		If "11*" $ cTipExp //AGLUTINA TODOS OS PEDIDOS DE UM MESMO CLIENTE
			cPedido := Space(6)
		Else   // Nao AGLUTINA POR PEDIDO
			cPedido := SC9->C9_PEDIDO
		EndIf
		If "09*" $ cTipExp // AGLUTINA PARA PRE-SEPARACAO
			cPedido  := Space(6) // CASO SEJA PRE-SEPARACAO TEM QUE CONSIDERAR TODOS OS PEDIDOS
			cCliente := Space(6)
			cLoja    := Space(2)
			cCondPag := Space(3)
			cLojaEnt := Space(2)
			cAgreg   := Space(4)
		Else   // NAO AGLUTINA PARA PRE-SEPARACAO
			cCliente := SC6->C6_CLI
			cLoja    := SC6->C6_LOJA
			cCondPag := SC5->C5_CONDPAG
			cLojaEnt := SC5->C5_LOJAENT
			cAgreg   := SC9->C9_AGREG
		EndIf

		If Localiza(SC9->C9_PRODUTO)
			If ! SDC->( dbSeek(xFilial("SDC")+SC9->C9_PRODUTO + SC9->C9_LOCAL + "SC6"+SC9->C9_PEDIDO+SC9->C9_ITEM+SC9->C9_SEQUEN))
				//ConOut("ERRO5")
				SC9->(DbSkip())
				Loop
			EndIf
		EndIf

		If !lLocOrdSep
		
			lLocOrdSep := .T.
			CB7->(DbSetOrder(2))
			IF !CB7->(MsSeek(xFilial("CB7") + cPedido )) .or. (CB7->(Found()) .and. CB7->CB7_STATUS $ "9/5") //9 é finalizado e 5 é nota fiscal gerada
				// -- GERA NOVO CABEÇALHO
				CB7->(RecLock("CB7",.T.))
				CB7->CB7_FILIAL := xFilial( "CB7" )
				CB7->CB7_ORDSEP := GetSX8Num( "CB7", "CB7_ORDSEP" )
				CB7->CB7_PEDIDO := cPedido
				CB7->CB7_CLIENT := cCliente
				CB7->CB7_LOJA   := cLoja
				CB7->CB7_COND   := cCondPag
				CB7->CB7_LOJENT := cLojaEnt
				CB7->CB7_LOCAL  := cArm
				CB7->CB7_DTEMIS := dDataBase
				CB7->CB7_HREMIS := Time()
				CB7->CB7_STATUS := "3"
				CB7->CB7_CODOPE := cCodOpe
				CB7->CB7_PRIORI := "1"
				CB7->CB7_ORIGEM := "1"
				CB7->CB7_TIPEXP := cTipExp
				CB7->CB7_TRANSP := SC5->C5_TRANSP
				CB7->CB7_AGREG  := cAgreg
				CB7->(MsUnlock())
				ConfirmSX8()
			endif
			
			cOrdSep := CB7->CB7_ORDSEP
			
			//ConOut("Filial: " + xFilial( "CB7" ) + " - Pedido:" + cPedNum + " - Operador: " + cCodOpe + " - Ordem Speracao: " + cOrdSep)
		
			aADD(aOrdSep,CB7->CB7_ORDSEP)
		EndIf
	
		CB8->(DbSetOrder(1))
		CB8->(RecLock("CB8",!CB8->(MsSeek(xFilial("CB8") + CB7->CB7_ORDSEP + SC9->C9_ITEM + SC9->C9_SEQUEN + SC9->C9_PRODUTO))))
		CB8->CB8_FILIAL := xFilial("CB8")
		CB8->CB8_ORDSEP := CB7->CB7_ORDSEP
		CB8->CB8_ITEM   := SC9->C9_ITEM
		CB8->CB8_PEDIDO := SC9->C9_PEDIDO
		CB8->CB8_PROD   := SC9->C9_PRODUTO
		CB8->CB8_LOCAL  := SC9->C9_LOCAL
		CB8->CB8_QTDORI := SC9->C9_QTDLIB
		CB8->CB8_SALDOS := SC9->C9_QTDLIB
	
		If ! "09*" $ cTipExp .AND. nEmbalagem == 1
			CB8->CB8_SALDOE := SC9->C9_QTDLIB
		EndIf
		
		IF Empty(SC9->C9_ENDPAD)
			CB8->CB8_LCALIZ := "SAIDA"
		else
			CB8->CB8_LCALIZ := SC9->C9_ENDPAD
		endif
		
		CB8->CB8_NUMSER := SC9->C9_NUMSERI
		CB8->CB8_SEQUEN := SC9->C9_SEQUEN
		CB8->CB8_LOTECT := SC9->C9_LOTECTL
		CB8->CB8_NUMLOT := SC9->C9_NUMLOTE
		CB8->CB8_CFLOTE := If("10*" $ cTipExp,"1"," ")
		CB8->CB8_TIPSEP := If("09*" $ cTipExp,"1"," ")
		CB8->(MsUnLock())
		
		//Atualizacao do controle do numero de itens a serem impressos
		RecLock("CB7",.F.)
		CB7->CB7_NUMITE++
		CB7->(MsUnLock())
	
		RecLock("SC9",.F.)
		SC9->C9_ORDSEP := CB7->CB7_ORDSEP
		MsUnlock()

		lImpr := .T.
			
		SC9->( DbSkip() )
	EndDo

	If lFinal
		CB7->(DbSetOrder(1))
		For nI := 1 to len(aOrdSep)
			If CB7->(DbSeek(xFilial("CB7")+aOrdSep[nI]))
				CB7->(RecLock("CB7"))
				CB7->CB7_STATUS := "0"  // nao iniciado
				CB7->(MsUnlock())
			Endif
		Next
	Endif

	//END TRANSACTION

Return nil
