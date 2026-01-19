#include "rwmake.ch"
#include "protheus.ch"

User Function KLLA98()

	Local _aArea       := GetArea()
	Local oDlg
	Local cCliente     := Space(6)
	Local cLoja        := Space(2)
	Local dData        := CTOD("  /  /  ")

	dbSelectArea("SC6")
	dbSetOrder(1)
	dbSeek(FWxFilial("SC6")+SC5->C5_NUM,.F.)
	If SC6->(Found())
		cCliente := SC6->C6_CLI
		cLoja    := SC6->C6_LOJA
		dData    := SC6->C6_ENTREG
	Endif

	DEFINE MSDIALOG oDlg TITLE "Informe os Parametros" FROM 000,000 TO 180,600 PIXEL

	@ 010, 010 SAY "Informe o Codigo do Cliente" SIZE 120, 20 OF oDlg PIXEL
	@ 025, 010 SAY "Informe o Codigo da Loja"    SIZE 120, 20 OF oDlg PIXEL
	@ 010, 120 MSGET cCliente SIZE 55, 11 OF oDlg F3 "SA1" PIXEL PICTURE "@R 999999"
	@ 025, 120 MSGET cLoja SIZE 55, 11 OF oDlg F3 "C5LOJA" PIXEL PICTURE "@R 99"
	@ 040, 010 SAY "Informe a Data de embarque" SIZE 120, 20 OF oDlg PIXEL
	@ 040, 120 MSGET dData SIZE 55, 11 OF oDlg PIXEL PICTURE "99/99/99"

	DEFINE SBUTTON FROM 060, 160 TYPE 1 ACTION (nOpca := 1, oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 060, 220 TYPE 2 ACTION (nOpca := 2, oDlg:End()) ENABLE OF oDlg

	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpca == 1
		MudaCli(cCliente,cLoja,dData)
	EndIf

	RestArea(_aArea)
Return

Static Function MudaCli(cCliente,cLoja,dData)

	Local _cAlterar := GETMV("ES_CLIALT")
	Local aArea     := GetArea()
	Local aAreaSC6  := SC6->(GetArea())
	Local aAreaSC9  := SC9->(GetArea())

	Local lAltCli

	DBSelectArea("SA1")
	DBSetOrder(1)

	
	//Validação do Cliente
    /*
    Regra 1: Só é permitida a alteração de códigos de cliente dos clientes 000873 e 001233 para 010085
    Regra 2: Demais clientes permitidos alteração, pode ser realizado apenas alteração de Loja.
    */
	If  !dbSeek(FWxFilial("SA1")+cCliente+cLoja,.F.)
		MsgStop("Cliente selecionado não foi encontrado!")
		Return
	Endif

    If !(SC5->C5_CLIENTE $ _cAlterar)
		MsgStop("Este cliente não está na lista de clientes que podem alterar o código, Verifique!")
		Return
	EndIf

	lAltCli := (SC5->C5_CLIENTE <> cCliente .AND. SC5->C5_CLIENTE $ '000873/001233' .AND. cCliente  == '010085') .OR. (SC5->C5_CLIENTE == cCliente .AND. SC5->C5_LOJA <> cLoja)
    If !lAltCli
    	MsgInfo("É Permitida apenas alteração dos clientes '000873/001233' para 010085 ! Demais é Permitida apenas alteração da Loja","KLLA98 - Verifique")
		Return
	EndIf


	dbSelectArea("SC9")
	dbSetOrder(1)
	dbSeek(FWxFilial("SC9")+SC5->C5_NUM,.F.)

	Begin Transaction

		While SC9->(!Eof()) .and. SC9->C9_PEDIDO == SC5->C5_NUM

			If SC9->C9_BLEST == "10"
				MsgStop("Existem itens faturados deste pedido, impossível alterar o cliente!")
                DisarmTransaction()
				Break // Segue para o proximo comando apos o End Transaction
			EndIf

			If RecLock("SC9",.F.)
				SC9->C9_CLIENTE := cCliente
				SC9->C9_LOJA    := cLoja
				MsUnLock("SC9")
			EndIf

			dbSkip()
		End

		dbSelectArea("SC6")
		dbSetOrder(1)
		dbSeek(FWxFilial("SC6")+SC5->C5_NUM,.F.)

		While SC6->(!Eof()) .And. SC6->C6_NUM == SC5->C5_NUM

			If !Empty(SC6->C6_NOTA)
				MsgStop("Existem itens faturados deste pedido, impossível alterar o cliente!")
				Return
			EndIf

			If RecLock("SC6",.F.)
				SC6->C6_CLI    := cCliente
				SC6->C6_LOJA   := cLoja
				SC6->C6_ENTREG := dData
				MsUnLock("SC6")
			EndIf

			dbSkip()
		End

		If !Empty(SC5->C5_NOTA)
			MsgStop("Pedido já Faturado, impossível alterar o cliente!!")
			Return
		EndIf

		dbSelectArea("SC5")
		If RecLock("SC5",.F.)
			SC5->C5_CLIENTE := cCliente
			SC5->C5_LOJACLI := cLoja
			SC5->C5_CLIENT  := cCliente
			SC5->C5_LOJAENT := cLoja
			MsUnLock("SC5")
		EndIf

	End Transaction


	RestArea( aAreaSC9 )
	RestArea( aAreaSC6 )
	RestArea( aArea )

Return
