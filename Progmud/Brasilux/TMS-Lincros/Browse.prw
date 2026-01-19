// ------------------------------------------------------------------------------                                                                    
// Desenvolvido por: Sérgio Ortória Simões                                       |                             
// Data: 05/02/2025                                                              |      
// Empresa: Progmud                                                              |                     
// Descrição: MarkBrowser para liberação de Pedidos ao TMS.                      |                                                                   
// ------------------------------------------------------------------------------
//Bibliotecas
#Include "Totvs.ch"
#Include "FWMVCDef.ch"


User Function PVTMS()

	Local aArea := FWGetArea()
	Local aArea      := GetArea()
	Local aCampos    := {}
	Local oTempTable := Nil
	Local aColunas   := {}
	Local cFontPad   := 'Tahoma'
	Local oFontGrid  := TFont():New(cFontPad,,-14)
	//Janela e componentes
	Private oDlgMark
	Private oPanGrid
	Private oMarkBrowse
	Private cAliasTmp := GetNextAlias()
	Private aRotina   := MenuDef()
	//Tamanho da janela
	Private aTamanho := MsAdvSize()
	Private nJanLarg := aTamanho[5]
	Private nJanAltu := aTamanho[6]

	//Adiciona as colunas que serão criadas na temporária
	aAdd(aCampos, { 'OK',         'C', 2 , 0})
	aAdd(aCampos, { 'C5_FILIAL' , 'C', 8 , 0})
	aAdd(aCampos, { 'C5_NUM' ,    'C', 15 , 0})
	aAdd(aCampos, { 'C5_TIPO' ,   'C', 10, 0})
	aAdd(aCampos, { 'A1_NOME',    'C', 45, 0})
	aAdd(aCampos, { 'A1_CNAE',    'C',  9, 0})
	aAdd(aCampos, { 'C5_TRANSP',  'C', 20, 0})
	aAdd(aCampos, { 'C5_LIBEROK', 'C',  2, 0})
	aAdd(aCampos, { 'C5_NOTA',    'C', 15, 0})
	aAdd(aCampos, { 'C5_EMISSAO', 'D', 8 , 0})
	aAdd(aCampos, { 'C5_VOLUME1', 'C', 8 , 0})
	aAdd(aCampos, { 'C5_PBRUTO ', 'C', 8 , 0})
	aAdd(aCampos, { 'C5_VOLUME2', 'C', 8 , 0})
	aAdd(aCampos, { 'C5REC',      'N', 20 , 0})
	aAdd(aCampos, { 'C5_TPFRETE', 'C', 8  , 0})
	aAdd(aCampos, { 'C5_ENVTMS', 'C', 8  , 0})
	aAdd(aCampos, { 'C5_RETTMS', 'C', 8  , 0})
	aAdd(aCampos, { 'C5_ERRTMS', 'C', 8  , 0})

	//Cria a tabela temporária
	oTempTable:= FWTemporaryTable():New(cAliasTmp)
	oTempTable:SetFields( aCampos )
	oTempTable:Create()

	//Popula a tabela temporária
	fPopula()

	//Adiciona as colunas que serão exibidas no FWMarkBrowse
	aColunas := fCriaCols()

	aSeek := {}
	cCampoAux := "C5_NUM"
	aAdd(aSeek,{GetSX3Cache(cCampoAux, "X3_TITULO"), {{"", GetSX3Cache(cCampoAux, "X3_TIPO"), GetSX3Cache(cCampoAux, "X3_TAMANHO"), GetSX3Cache(cCampoAux, "X3_DECIMAL"), AllTrim(GetSX3Cache(cCampoAux, "X3_TITULO")), AllTrim(GetSX3Cache(cCampoAux, "X3_PICTURE"))}} } )

	//Criando a janela

	oMarkBrowse := FWMarkBrowse():New()
	oMarkBrowse:SetAlias(cAliasTmp)
	oMarkBrowse:SetDescription('Pedido de Venda - TMS')
	oMarkBrowse:AddLegend( "ALLTRIM(C5_LIBEROK) == 'S' .AND. Empty(C5_NOTA) .AND. ALLTRIM(C5_ENVTMS) == 'N' .AND. alltrim(C5_RETTMS) == 'N' .AND. Alltrim(C5_ERRTMS) == 'N'" , "YELLOW","Pedido liberado para envio TMS")
	oMarkBrowse:AddLegend( "ALLTRIM(C5_LIBEROK) == 'S' .AND. Empty(C5_NOTA) .AND. ALLTRIM(C5_ENVTMS) == 'S' .AND. alltrim(C5_RETTMS) == 'N' .AND. Alltrim(C5_ERRTMS) == 'N'" , "BLUE" , "Pedido enviado para envio TMS")
	oMarkBrowse:AddLegend( "ALLTRIM(C5_LIBEROK) == 'S' .AND. Empty(C5_NOTA) .AND. ALLTRIM(C5_ENVTMS) == 'S' .AND. alltrim(C5_RETTMS) == 'S' .AND. Alltrim(C5_ERRTMS) == 'N'" , "GREEN", "Pedido retornou do TMS")
	oMarkBrowse:AddLegend( "ALLTRIM(C5_LIBEROK) == 'S' .AND. Empty(C5_NOTA) .AND. ALLTRIM(C5_ENVTMS) == 'S' .OR. ALLTRIM(C5_ENVTMS) == 'N' .AND. alltrim(C5_RETTMS) == 'N' .OR.  alltrim(C5_RETTMS) == 'S' .AND. Alltrim(C5_ERRTMS) == 'S'" , "RED"  , "Pedido com erro, verificar log")
	//oMarkBrowse:AddLegend( "ALLTRIM(C5_LIBEROK) == 'S' .AND. Empty(C5_NOTA) .AND. ALLTRIM(C5_ENVTMS) == 'N' .AND. alltrim(C5_RETTMS) == 'N' .OR.  alltrim(C5_RETTMS) == 'S' .AND. Alltrim(C5_ERRTMS) == 'S'" , "RED"  , "")
	oMarkBrowse:DisableFilter()
	oMarkBrowse:DisableConfig()
	oMarkBrowse:DisableSeek()
	oMarkBrowse:SetUseFilter(.T.)
	oMarkBrowse:DisableSaveConfig()
	oMarkBrowse:SetFontBrowse(oFontGrid)
	oMarkBrowse:SetFieldMark('OK')
	oMarkBrowse:SetTemporary(.T.)
	oMarkBrowse:SetColumns(aColunas)
	oMarkBrowse:SetOwner(oPanGrid)
	oMarkBrowse:Activate()

	//Deleta a temporária e desativa a tela de marcação
	oTempTable:Delete()
	oMarkBrowse:DeActivate()

	RestArea(aArea)

Return Nil


Static Function MenuDef()
	Local aRotina := {}

	//Adicionando opcoes do menu
	aAdd(aRotina, {"Visualizar"       , "u_VISUALPED"  , 0, 2})
	aAdd(aRotina, {"Cria Pré-Nota"    , "u_ENVPEDTMS()", 0, 3})
	aAdd(aRotina, {"Unificar Pré-Nota", "u_UNIPEDTMS()", 0, 4})
	aAdd(aRotina, {"Alterar"          , "u_ALTPED"     , 0, 5})
	aAdd(aRotina, {"Excluir Pré-Nota" , "u_EXCPEDTMS"  , 0, 6})
	aAdd(aRotina, {"Ultimo Status Pré-Nota" , "u_STATPEDTMS"  , 0, 7})
	aAdd(aRotina, {"Importar Coleta Pedido" , "u_criaroc"  , 0, 8})

Return aRotina

Static Function fPopula()
	Local cQryDados := ''
	Private cTipfret := ""
	Private cTipC5 := ""

	//Query para buscar os vendedores disponiveis
	cQryDados += "SELECT C5_FILIAL, C5_NUM, C5_TIPO,  A1_NOME, A1_CNAE,  C5_TRANSP,C5_LIBEROK, C5_NOTA, C5_EMISSAO, C5_VOLUME1, C5_PBRUTO, C5_VOLUME2,C5_TPFRETE,C5_ENVTMS, C5_RETTMS, C5_ERRTMS,C5.R_E_C_N_O_ AS C5REC  "
	cQryDados += " FROM " +RetSqlName("SC5")+" C5  "
	cQryDados += " INNER JOIN " +RetSqlName("SA1")+" A1 ON (C5_CLIENTE = A1_COD)   "
	cQryDados += " WHERE C5_LIBEROK = 'S' "
	cQryDados += " AND C5_NOTA = '' "
	cQryDados += " AND C5_EMISSAO >= '20241201' "
	cQryDados += " ORDER BY C5_FILIAL,C5_NUM,  A1_NOME, A1_CNAE,  C5_TRANSP,C5_LIBEROK, C5_NOTA, C5_EMISSAO, C5_VOLUME1, C5_PBRUTO, C5_VOLUME2,C5_TPFRETE,C5_ENVTMS, C5_RETTMS, C5_ERRTMS"
	PLSQuery(cQryDados, 'QRYDADTMP')
	//Definindo o tamanho da régua
	DbSelectArea('QRYDADTMP')
	QRYDADTMP->(DbGoTop())

	//Enquanto houver registros, adiciona na temporária
	While ! QRYDADTMP->(EoF())
		//Adiciona os campos a tabela temporaria
		if QRYDADTMP->C5_TPFRETE == "F"
			cTipfret := "FOB"
		endif
		if QRYDADTMP->C5_TPFRETE == "C"
			cTipfret := "CIF"
		endif
		if QRYDADTMP->C5_TPFRETE == "T"
			cTipfret := "Terceiros"
		endif
		if QRYDADTMP->C5_TPFRETE == "R"
			cTipfret := "Remetente"
		endif
		if QRYDADTMP->C5_TPFRETE == "D"
			cTipfret := "Destinatario"
		endif
		if QRYDADTMP->C5_TPFRETE == "S"
			cTipfret := "Sem frete"
		endif

		if QRYDADTMP->C5_TIPO == "N"
			cTipC5 := "Normal"
		endif

		if QRYDADTMP->C5_TIPO == "D"
			cTipC5 := "Dev.Compras"
		endif

		if QRYDADTMP->C5_TIPO == "C"
			cTipC5 := "Compl. Preços"
		endif

		if QRYDADTMP->C5_TIPO == "P"
			cTipC5 := "Compl. IPI"
		endif

		if QRYDADTMP->C5_TIPO == "I"
			cTipC5 := "Compl. ICMS"
		endif

		if QRYDADTMP->C5_TIPO == "B"
			cTipC5 := "Apres.Fornec p/Benef"
		endif

		RecLock(cAliasTmp, .T.)
		(cAliasTmp)->OK := Space(2)
		(cAliasTmp)->C5_FILIAL   := QRYDADTMP->C5_FILIAL
		(cAliasTmp)->C5_NUM      := QRYDADTMP->C5_NUM
		(cAliasTmp)->C5_TIPO     := cTipC5
		(cAliasTmp)->A1_NOME     := QRYDADTMP->A1_NOME
		(cAliasTmp)->A1_CNAE     := QRYDADTMP->A1_CNAE
		(cAliasTmp)->C5_TRANSP   := QRYDADTMP->C5_TRANSP
		(cAliasTmp)->C5_LIBEROK  := QRYDADTMP->C5_LIBEROK
		(cAliasTmp)->C5_NOTA     := QRYDADTMP->C5_NOTA
		(cAliasTmp)->C5_EMISSAO  := QRYDADTMP->C5_EMISSAO
		(cAliasTmp)->C5_VOLUME1  := cValToChar(QRYDADTMP->C5_VOLUME1)
		(cAliasTmp)->C5_PBRUTO   := cValToChar(QRYDADTMP->C5_PBRUTO)
		(cAliasTmp)->C5_VOLUME2  := cValToChar(QRYDADTMP->C5_VOLUME2)
		(cAliasTmp)->C5_TPFRETE  := cTipfret
		(cAliasTmp)->C5REC       := QRYDADTMP->C5REC
		(cAliasTmp)->C5_ENVTMS   := QRYDADTMP->C5_ENVTMS
		(cAliasTmp)->C5_RETTMS   := QRYDADTMP->C5_RETTMS
		(cAliasTmp)->C5_ERRTMS   := QRYDADTMP->C5_ERRTMS

		(cAliasTmp)->(MsUnlock())

		QRYDADTMP->(DbSkip())
	EndDo

	(cAliasTmp)->(DbGoTop())

Return .T.

Static Function fCriaCols()
	Local nAtual       := 0
	Local aColunas := {}
	Local aEstrut  := {}
	Local oColumn

	//Adiciona os campos a estrutura
	aAdd(aEstrut, { 'C5_FILIAL '  , 'Filial'        , 'C',   8 ,  0 , ''})
	aAdd(aEstrut, { 'C5_NUM    '  , 'Pedido'        , 'C',   3 ,  0 , ''})
	aAdd(aEstrut, { 'C5_TIPO   '  , 'TipoCli'       , 'C',  15 ,  0 , ''})
	aAdd(aEstrut, { 'A1_NOME'     , 'Cliente'       , 'C',  45 ,  0 , ''})
	aAdd(aEstrut, { 'A1_CNAE'     , 'Cliente CNAE'  , 'C',   9 ,  0 , ''})
	aAdd(aEstrut, { 'C5_TRANSP '  , 'Transportadora', 'C',  20 ,  0 , ''})
	aAdd(aEstrut, { 'C5_EMISSAO ' , 'Emissao'       , 'D',   8 ,  0 , ''})
	aAdd(aEstrut, { 'C5_VOLUME1 ' , 'Volume'        , 'C',   8 ,  0 , ''})
	aAdd(aEstrut, { 'C5_PBRUTO  ' , 'Peso'          , 'C',   8 ,  0 , ''})
	aAdd(aEstrut, { 'C5_VOLUME2 ' , 'Cubagem'       , 'C',   8 ,  0 , ''})
	aAdd(aEstrut, { 'C5_TPFRETE ' , 'Tipo Frete'    , 'C',   6 ,  0 , ''})

	//Percorrendo todos os campos da estrutura
	For nAtual := 1 To Len(aEstrut)
		//Cria a coluna
		oColumn := FWBrwColumn():New()
		oColumn:SetData(&('{|| ' + cAliasTmp + '->' + aEstrut[nAtual][1] +'}'))
		oColumn:SetTitle(aEstrut[nAtual][2])
		oColumn:SetType(aEstrut[nAtual][3])
		oColumn:SetSize(aEstrut[nAtual][4])
		oColumn:SetDecimal(aEstrut[nAtual][5])
		oColumn:SetPicture(aEstrut[nAtual][6])

		//Adiciona a coluna
		aAdd(aColunas, oColumn)
	Next
Return aColunas


User Function ENVPEDTMS()
	Local aArea     := FWGetArea()
	Local cMarca    := oMarkBrowse:Mark()
	Local nTotMarc  := 0
	Local aAreaC5   := SC5->(GetArea())
	static oJson   := JsonObject():New() As Object
	Private lContinua    := .F.
	Static cC5Ped    := ""
	Static cC5Fil    := ""
	Static dC5EMI    := ""
	Static nC5REC    := 0
	Static cJson    := ""

	DbSelectArea(cAliasTmp)
	(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
	While ! (cAliasTmp)->(EoF())

		If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
			nTotMarc++
			cC5Ped := (cAliasTmp)->C5_NUM
			dC5EMI := (cAliasTmp)->C5_EMISSAO
			nC5REC := (cAliasTmp)->C5REC
			cC5Fil := (cAliasTmp)->C5_FILIAL
		EndIf

		(cAliasTmp)->(DbSkip())

	EndDo

	if nTotMarc > 0
		if FWAlertYesNo("Deseja envia o Pedido para o TMS?", "Enviar pedido ao TMS")
			if !Empty(cC5Ped) .AND. nTotMarc == 1
				DbSelectArea('SC5')
				SC5->(DbSetOrder(2))
				if SC5->(dbSeek(alltrim(cC5Fil)+dtos(dC5EMI)+cC5Ped))
					cFilant  := alltrim(cC5Fil)
					nReg :=  SC5->(RecNo())
					lContinua := u_POSTTMS(cC5Fil,cC5Ped,lContinua)

					if !lContinua
						return .F.
					else
						DbSelectArea(cAliasTmp)
						(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
						While ! (cAliasTmp)->(EoF())

							If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
								// busca o protocolo na SC5 LEMBRA AMANHA!
								DbSelectArea("SC5")
								DbSetOrder(1)
								SC5->(DbSeek(alltrim(cC5Fil)+cC5Ped))
								cJson := SC5->C5_PROTCMS
								if "CONFIRMADO" $ cJson
									(cAliastmp)->C5_LIBEROK:= 'S'
									(cAliastmp)->C5_ENVTMS := 'S'
									(cAliastmp)->C5_RETTMS := 'N'
									(cAliastmp)->C5_ERRTMS := 'N'
								else
									(cAliastmp)->C5_ENVTMS := 'S'
									(cAliastmp)->C5_ERRTMS := 'S'
								EndIf
							EndIf

							(cAliasTmp)->(DbSkip())

						EndDo

					EndIf

				EndIf
			EndIf

			IF  nTotMarc > 1
				FWAlertWarning("Você só pode selecionar um pedido para enviar", "Atenção")
			Endif

			RestArea(aAreaC5)
			RestArea(aArea)
		else
			Alert("Pedido não enviado")
		endif
	else
		FWAlertWarning("Você deve selecionar um pedido para enviar", "Atenção")
	endif


	RestArea(aAreaC5)
	RestArea(aArea)
Return .T.

User Function UNIPEDTMS()
	Local aArea     := FWGetArea()
	Local cMarca    := oMarkBrowse:Mark()
	Local nTotMarc  := 0
	Local aAreaC5   := SC5->(GetArea())
	Static cC5Ped    := ""
	Static cC5Fil    := ""
	Static dC5EMI    := ""
	Static nC5REC    := 0

	DbSelectArea(cAliasTmp)
	(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
	While ! (cAliasTmp)->(EoF())

		If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
			nTotMarc++
			cC5Ped := (cAliasTmp)->C5_NUM
			dC5EMI := (cAliasTmp)->C5_EMISSAO
			nC5REC := (cAliasTmp)->C5REC
			cC5Fil := (cAliasTmp)->C5_FILIAL
		EndIf

		(cAliasTmp)->(DbSkip())

	EndDo

	IF  nTotMarc == 0
		FWAlertWarning("Você deve selecionar dois ou mais pedidos para unificar", "Atenção")
	endif
	IF  nTotMarc == 1
		FWAlertWarning("Você deve selecionar mais de um pedido para unificar", "Atenção")
	Endif

	IF  nTotMarc > 1
		if FWAlertYesNo("Deseja unificar o Pedido para o TMS?", "Unificar pedido no TMS")
			FWAlertWarning("Em processo de validação com a Lincros ainda.", "Atenção")
		endif
	endif
	RestArea(aAreaC5)
return .T.


User Function EXCPEDTMS()
	Local aArea     := FWGetArea()
	Local cMarca    := oMarkBrowse:Mark()
	Local nTotMarc  := 0
	Local aAreaC5   := SC5->(GetArea())
	Static cC5Ped    := ""
	Static cC5Fil    := ""
	Static dC5EMI    := ""
	Static nC5REC    := 0



	DbSelectArea(cAliasTmp)
	(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
	While ! (cAliasTmp)->(EoF())

		If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
			nTotMarc++
			cC5Ped := (cAliasTmp)->C5_NUM
			dC5EMI := (cAliasTmp)->C5_EMISSAO
			nC5REC := (cAliasTmp)->C5REC
			cC5Fil := (cAliasTmp)->C5_FILIAL
		EndIf

		(cAliasTmp)->(DbSkip())

	EndDo
	if nTotMarc > 0
		if FWAlertYesNo("Deseja excluir o Pedido no o TMS?", "Excluir pedido ao TMS")
			if !Empty(cC5Ped) .AND. nTotMarc == 1
				DbSelectArea('SC5')
				SC5->(DbSetOrder(2))
				if SC5->(dbSeek(alltrim(cC5Fil)+dtos(dC5EMI)+cC5Ped))
					cFilant  := alltrim(cC5Fil)
					nReg :=  SC5->(RecNo())
					oJson := U_EXCPOSTMS(cC5Fil,cC5Ped)
					DbSelectArea(cAliasTmp)
					(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
					While ! (cAliasTmp)->(EoF())

						If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
							if !(oJson['status']  $ "ERRO")
								(cAliastmp)->C5_LIBEROK:= 'S'
								(cAliastmp)->C5_ENVTMS := 'N'
								(cAliastmp)->C5_RETTMS := 'N'
								(cAliastmp)->C5_ERRTMS := 'N'
							else
								(cAliastmp)->C5_ERRTMS := 'S'
							EndIf
						EndIf

						(cAliasTmp)->(DbSkip())

					EndDo

					//oMarkbrowser:refresh()

				EndIf
			EndIf

			IF  nTotMarc > 1
				FWAlertWarning("Você só pode selecionar um pedido para excluir", "Atenção")
			Endif

			RestArea(aAreaC5)
			RestArea(aArea)
		else
			Alert("Pedido não enviado")
		endif
	else
		FWAlertWarning("Você deve selecionar um pedido para excluir", "Atenção")
	endif

	RestArea(aAreaC5)
	RestArea(aArea)
Return .T.


User Function ALTPED()
	Local aArea     := FWGetArea()
	Local cMarca    := oMarkBrowse:Mark()
	Local nTotMarc  := 0
	Local aAreaC5   := SC5->(GetArea())
	Local cC5Ped    := ""
	Local cC5Fil   := ""
	Local nC5REC    := 0
	Local nReg      := 0

	DbSelectArea(cAliasTmp)
	(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
	While ! (cAliasTmp)->(EoF())

		If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
			nTotMarc++
			cC5Ped := (cAliasTmp)->C5_NUM
			dC5EMI := (cAliasTmp)->C5_EMISSAO
			nC5REC := (cAliasTmp)->C5REC
			cC5Fil := (cAliasTmp)->C5_FILIAL
		EndIf

		(cAliasTmp)->(DbSkip())

	EndDo

	if !Empty(cC5Ped) .AND. nTotMarc == 1

		DbSelectArea('SC5')
		SC5->(DbSetOrder(2))
		if SC5->(dbSeek(alltrim(cC5Fil)+dtos(dC5EMI)+cC5Ped))
			cFilant  := alltrim(cC5Fil)
			MatA410(Nil, Nil, Nil, Nil, "A410Altera")
		endif

	EndIf

	IF  nTotMarc > 1
		FWAlertWarning("Você só pode selecionar um pedido para alterar", "Atenção")
	Endif

	IF  nTotMarc == 0
		FWAlertWarning("Você deve selecionar um pedido para alterar", "Atenção")
	Endif

	RestArea(aAreaC5)
	RestArea(aArea)
Return .T.


User Function VISUALPED()
	Local aArea     := FWGetArea()
	Local cMarca    := oMarkBrowse:Mark()
	Local nTotMarc  := 0
	Local aAreaC5   := SC5->(GetArea())
	Local cC5Ped    := ""
	Local nC5Rec    := 0
	Local nReg      := 0
	Private cCadastro := "Alteração do Pedido de Venda"

	DbSelectArea(cAliasTmp)
	(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
	While ! (cAliasTmp)->(EoF())

		If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
			nTotMarc++
			cC5Ped := (cAliasTmp)->C5_NUM
			dC5EMI := (cAliasTmp)->C5_EMISSAO
			nC5REC := (cAliasTmp)->C5REC
		EndIf

		(cAliasTmp)->(DbSkip())

	EndDo

	if !Empty(cC5Ped) .AND. nTotMarc == 1
		DbSelectArea('SC5')
		SC5->(DbSetOrder(1))
		SC5->(DbGoTo(nC5REC))
		MatA410(Nil, Nil, Nil, Nil, "A410Visual")
	EndIf

	IF  nTotMarc > 1
		FWAlertWarning("Você só pode selecionar um pedido para visualizar", "Atenção")
	Endif

	IF  nTotMarc == 0
		FWAlertWarning("Você deve selecionar um pedido para visualizar", "Atenção")
	Endif

	RestArea(aAreaC5)
	RestArea(aArea)
Return .T.


user Function STATPEDTMS()

	Local aArea     := FWGetArea()
	Local cMarca    := oMarkBrowse:Mark()
	Local nTotMarc  := 0
	Local aAreaC5   := SC5->(GetArea())
	Static cC5Ped    := ""
	Static cC5Fil    := ""
	Static dC5EMI    := ""
	Static cLOGSTAT    := ""
	Static nC5REC    := 0



	DbSelectArea(cAliasTmp)
	(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
	While ! (cAliasTmp)->(EoF())

		If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
			nTotMarc++
			cC5Ped := (cAliasTmp)->C5_NUM
			dC5EMI := (cAliasTmp)->C5_EMISSAO
			nC5REC := (cAliasTmp)->C5REC
			cC5Fil := (cAliasTmp)->C5_FILIAL
		EndIf

		(cAliasTmp)->(DbSkip())

	EndDo
	if nTotMarc > 0
		if !Empty(cC5Ped) .AND. nTotMarc == 1
			DbSelectArea('SC5')
			SC5->(DbSetOrder(2))
			if SC5->(dbSeek(alltrim(cC5Fil)+dtos(dC5EMI)+cC5Ped))

				cLOGSTAT := SC5->C5_PROTCMS

				IF !empty(C5_PROTCMS )
					FWAlertInfo(alltrim(C5_PROTCMS), "Ultimo Status")
				endif

				IF empty(C5_PROTCMS)
					FWAlertWarning("Pedido não possui status, possivelmente não enviado ainda!", "Atenção!")
				endif

			ENDIF

			IF nTotMarc = 0
				FWAlertWarning("Você deve selecionar um pedido para visualizar o status", "Atenção")
			ENDIF

		endif
	endif



return .T.


user Function criaroc()

	FWAlertSuccess("Validada a OC do pedido no TMS, fretes importados","TMS -> Protheus Sucesso")
	FWAlertError("informações do TMS divergentes, confira os erros no campo Log TMS","TMS -> Protheus Error")

return .t.
