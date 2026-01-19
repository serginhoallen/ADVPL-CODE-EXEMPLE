// ------------------------------------------------------------------------------                                                                    
// Desenvolvido por: Sérgio Ortória Simões                                       |                             
// Data: 10/12/2000                                                              |      
// Empresa: SOSYS BUSINESS INSIGHT                                               |                     
// Descrição: MarkBrowser para liberação de rotas no dia ou em dias especificos. |                                                                   
// ------------------------------------------------------------------------------



//Bibliotecas
#Include "Totvs.ch"
#Include "FWMVCDef.ch"

User Function MFAT024()
	Local aArea := FWGetArea()

	fMontaTela() //Chama o Markbrowser

	FWRestArea(aArea)
Return

Static Function fMontaTela()
	Local aArea         := GetArea()
	Local aCampos := {}
	Local oTempTable := Nil
	Local aColunas := {}
	Local cFontPad    := 'Tahoma'
	Local oFontGrid   := TFont():New(cFontPad,,-14)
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
	aAdd(aCampos, { 'OK',      'C', 2 , 0}) //Flag para marcação
	aAdd(aCampos, { 'A3_COD' , 'C', 3 , 0}) //Codigo
	aAdd(aCampos, { 'A3_NOME', 'C', 25, 0}) //Nome
	aAdd(aCampos, { 'A3_EMAIL','C', 20, 0}) //Email
	aAdd(aCampos, { 'A3_END' , 'C', 20, 0}) //Endereço

	//Cria a tabela temporária
	oTempTable:= FWTemporaryTable():New(cAliasTmp)
	oTempTable:SetFields( aCampos )
	oTempTable:Create()

	//Popula a tabela temporária
	Processa({|| fPopula()}, 'Processando...')

	//Adiciona as colunas que serão exibidas no FWMarkBrowse
	aColunas := fCriaCols()

	//Criando a janela
	DEFINE MSDIALOG oDlgMark TITLE 'Tela para Marcação de Rotas - SOSYS Business Insight' FROM 000, 000  TO nJanAltu, nJanLarg COLORS 0, 16777215 PIXEL
	//Dados
	oPanGrid := tPanel():New(001, 001, '', oDlgMark, , , , RGB(000,000,000), RGB(254,254,254), (nJanLarg/2)-1,     (nJanAltu/2 - 1))
	oMarkBrowse := FWMarkBrowse():New()
	oMarkBrowse:SetAlias(cAliasTmp)
	oMarkBrowse:SetDescription('Rotas Vendedores Palm Top')
	oMarkBrowse:DisableFilter()
	oMarkBrowse:DisableConfig()
	oMarkBrowse:DisableSeek()
	oMarkBrowse:DisableSaveConfig()
	oMarkBrowse:SetFontBrowse(oFontGrid)
	oMarkBrowse:SetFieldMark('OK')
	oMarkBrowse:SetTemporary(.T.)
	oMarkBrowse:SetColumns(aColunas)
	//oMarkBrowse:AllMark()
	oMarkBrowse:SetOwner(oPanGrid)
	oMarkBrowse:Activate()
	ACTIVATE MsDialog oDlgMark CENTERED

	//Deleta a temporária e desativa a tela de marcação
	oTempTable:Delete()
	oMarkBrowse:DeActivate()

	RestArea(aArea)
Return

Static Function MenuDef()
	Local aRotina := {}

	//Criação das opções/botões
	ADD OPTION aRotina TITLE 'Lib.Rotas'   ACTION 'u_librotas'     OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE 'Bloq.Rotas'  ACTION 'u_bloqrotas'    OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE 'Config.Dias' ACTION 'u_libsemana'    OPERATION 2 ACCESS 0
//	ADD OPTION aRotina TITLE 'Libera dia Espec.' ACTION 'u_libdiaesp'    OPERATION 2 ACCESS 0
Return aRotina

Static Function fPopula()
	Local cQryDados := ''
	Local nTotal := 0
	Local nAtual := 0

	//Query para buscar os vendedores disponiveis
	cQryDados += "SELECT A3_COD, A3_NOME, A3_EMAIL,A3_END "
	cQryDados += "FROM " +RetSqlName("SA3")+"  "
	cQryDados += "WHERE A3_NOME <> 'NAO HA' "
	cQryDados += "AND A3_NOME <> 'NAO HA.' "
	cQryDados += "AND A3_END <> '' "
	cQryDados += "ORDER BY A3_COD, A3_NOME, A3_EMAIL,A3_END "
	PLSQuery(cQryDados, 'QRYDADTMP')

	//Definindo o tamanho da régua
	DbSelectArea('QRYDADTMP')
	Count to nTotal
	ProcRegua(nTotal)
	QRYDADTMP->(DbGoTop())

	//Enquanto houver registros, adiciona na temporária
	While ! QRYDADTMP->(EoF())
		nAtual++
		IncProc('Analisando registro ' + cValToChar(nAtual) + ' de ' + cValToChar(nTotal) + '...')
		//Adiciona os campos a tabela temporaria
		RecLock(cAliasTmp, .T.)
		(cAliasTmp)->OK := Space(2)
		(cAliasTmp)->A3_COD   := QRYDADTMP->A3_COD
		(cAliasTmp)->A3_NOME  := QRYDADTMP->A3_NOME
		(cAliasTmp)->A3_EMAIL := QRYDADTMP->A3_EMAIL
		(cAliasTmp)->A3_END   := QRYDADTMP->A3_END

		(cAliasTmp)->(MsUnlock())

		QRYDADTMP->(DbSkip())
	EndDo
	QRYDADTMP->(DbCloseArea())
	(cAliasTmp)->(DbGoTop())
Return


Static Function fCriaCols()
	Local nAtual       := 0
	Local aColunas := {}
	Local aEstrut  := {}
	Local oColumn

	//Adiciona os campos a estrutura
	aAdd(aEstrut, { 'A3_COD  '  , 'Codigo'  , 'C',  3 ,   0,  ''})
	aAdd(aEstrut, { 'A3_NOME '  , 'Nome'    , 'C', 25 ,  0 , ''})
	aAdd(aEstrut, { 'A3_EMAIL'  , 'E-mail'  , 'C', 20 ,  0 , ''})
	aAdd(aEstrut, { 'A3_END  '  , 'Endereço', 'C', 20 ,  0 , ''})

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



User Function librotas() //Função para identificar se vai liberar as rotas

	local nLib1 := .F.
	local cLib1 := "Libera"
//	local nLib2 := .F.
//	local cLib2 := "Libdiaesp"

	nLib1 := FWAlertYesNo("Deseja liberar as rotas?", "Liberação de rotas")

	If nLib1
		Processa({|| fProcessa(cLib1)}, 'Lierando Rotas...') //Chama a função de lib/bloq rotas
	Endif

	//nLib2 := FWAlertYesNo("Deseja liberar as rotas em dias especificos?", "Liberação de rotas")

	//If nLib2
	//	Processa({|| fProcessa(cLib2)}, 'Lierando Rotas em dias especificos...') //Chama a função de lib/bloq rotas
	//Endif


Return
User Function bloqrotas() //Função para identificar se vai bloquear as rotas

	local nBloq1 := .F.
	local cBloq1  := "Bloqueia"
	local cBloq2  := "Bloqdiaesp"
	local nBloq2 := .F.

	nBloq1 := FWAlertYesNo("Deseja bloquear as rotas?", "Bloquear de rotas")

	If nBloq1
		Processa({|| fProcessa(cBloq1)}, 'Bloqueando Rotas...') //Chama a função de lib/bloq rotas
	Endif

	nBloq2 := FWAlertYesNo("Deseja bloquear os dias liberados?", "Bloquear de rotas")

	If nBloq2
		Processa({|| fProcessa(cBloq2)}, 'Bloqueando dias...') //Chama a função de lib/bloq rotas
	Endif

Return
Static Function fProcessa(cRet)
	Local aArea     := FWGetArea()
	Local cMarca    := oMarkBrowse:Mark()
	Local nAtual    := 0
	Local nX        := 0
	Local nTotMarc  := 0
	Local aVend     := {}

	//Se posiciona na tabela temporaria
	DbSelectArea(cAliasTmp)
	(cAliasTmp)->(DbGoTop()) //Se posiciona no primeiro registro
	While ! (cAliasTmp)->(EoF())

		If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
			nTotMarc++
			aadd(aVend ,(cAliasTmp)->A3_COD) //Coloca os vendedores marcados no array
		EndIf

		(cAliasTmp)->(DbSkip())

	EndDo

	For nX := 1 to Len(aVend)
		nAtual++
		IncProc('Analisando registro ' + cValToChar(nAtual) + ' de ' + cValToChar(nTotMarc) + '...')

		DbSelectArea("ZRU") //Se poisiciona na tabela de liberação de rotas
		DbSetOrder(2)
		if dbseek(xfilial("ZRU")+aVend[nX])

			// Verifica se o usuario quer liberar ou bloquear as rotas
			if cRet == "Libera"
				RecLock("ZRU", .F.)
				ZRU->ZRU_LBROTA := "S"
				MsUnlock()
			endif

			//if cRet == "Libera"
			//	RecLock("ZRU", .F.)
			//	ZRU->ZRU_LBROTA := "S"
			//	MsUnlock()
			//endif

			if cRet == "Bloqueia"
				RecLock("ZRU", .F.)
				ZRU->ZRU_LBROTA := "N"
				MsUnlock()
			endif

			if cRet == "Bloqdiaesp"
				RecLock("ZRU", .F.)
				ZRU->ZRU_LBROTD := "N"
				MsUnlock()
			endif

		endif

	Next

	FWAlertSuccess("Operação conluida!", "Aviso!")

	FWRestArea(aArea)

Return

User function libsemana()

	Private lCDia1 := .F.
	Private lCDia2 := .F.
	Private lCDia3 := .F.
	Private lCDia4 := .F.
	Private lCDia5 := .F.
	Private lCDia6 := .F.
	Private lCDia7 := .F.

// Cria a tela Checkbox para seleção de dias que o vendedor pode sair da rota

	SetPrvt("oDlg1","oSay1","oCDia1","oCDia2","oCDia3","oCDia4","oCDia5","oCDia6","oCDia7","oBtn1","oBtn2")

	oDlg1      := MSDialog():New( 267,473,532,944,"Semana - Palm Top",,,.F.,,,,,,.T.,,,.T. )
	oSay1      := TSay():New( 008,068,{||"Selecione os dias para liberar sempre"},oDlg1,,,.F.,.F.,.F.,.T.,CLR_BLACK,CLR_WHITE,096,008)
	oCDia1     := TCheckBox():New( 032,044,"Domingo",{|u| If(PCount()>0,lCDia1:=u,lCDia1)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCDia2     := TCheckBox():New( 049,045,"Segunda-feira",{|u| If(PCount()>0,lCDia2:=u,lCDia2)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCDia3     := TCheckBox():New( 065,045,"Terça-feira",{|u| If(PCount()>0,lCDia3:=u,lCDia3)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCDia4     := TCheckBox():New( 032,125,"Quinta-feira",{|u| If(PCount()>0,lCDia5:=u,lCDia5)},oDlg1,048,009,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCDia5     := TCheckBox():New( 081,045,"Quarta-feira",{|u| If(PCount()>0,lCDia4:=u,lCDia4)},oDlg1,048,011,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCDia6     := TCheckBox():New( 065,125,"Sabado",{|u| If(PCount()>0,lCDia7:=u,lCDia7)},oDlg1,048,008,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oCDia7     := TCheckBox():New( 045,125,"Sexta-feira",{|u| If(PCount()>0,lCDia6:=u,lCDia6)},oDlg1,048,011,,,,,CLR_BLACK,CLR_WHITE,,.T.,"",, )
	oBtn1      := TButton():New( 096,128,"Ok",oDlg1,{||Ajustdia()},040,016,,,,.T.,,"",,,,.F. )
	oBtn2      := TButton():New( 096,177,"Cancelar",oDlg1,{||oDlg1:End()},040,016,,,,.T.,,"",,,,.F. )

	oDlg1:Activate(,,,.T.)

Return

Static function Ajustdia()
	local cDiaSem := ""
	local cMarca  := oMarkBrowse:Mark()
	local nOk     := .F.
	local nX      := 1
	Local nAtual    := 0
	Local nTotMarc  := 0
	Local aVend     := {}

	//Verifica se o usuario realmente quer alterar as rotas antes de alterar
	nOk := FWAlertYesNo("Deseja alterar as rotas nos dias para os vendedores selecionados?", "Liberação de dias")

	if nOk
		//Verifica os dias que foram selecionados
		if lCDia1
			cDiaSem := "1" + ";"
		endif
		if lCDia2
			cDiaSem += "2" +";"
		endif
		if lCDia3
			cDiaSem += "3" + ";"
		endif
		if lCDia4
			cDiaSem += "4" + ";"
		endif
		if lCDia5
			cDiaSem += "5" + ";"
		endif
		if lCDia6
			cDiaSem += "6" + ";"
		endif
		if lCDia7
			cDiaSem += "7" + ";"
		endif

		cDiaSem := SubStr(cDiaSem , 1, len(cDiaSem)-1) //Remove a ultima virgula

		DbSelectArea(cAliasTmp)
		(cAliasTmp)->(DbGoTop())
		While ! (cAliasTmp)->(EoF())
			If oMarkBrowse:IsMark(cMarca) //Verifica se o registro esta marcado
				nTotMarc++
				aadd(aVend ,(cAliasTmp)->A3_COD) //Coloca os vendedores marcados no array
			EndIf
			(cAliasTmp)->(DbSkip())
		EndDo

		For nX := 1 to Len(aVend)
			nAtual++
			IncProc('Analisando registro ' + cValToChar(nAtual) + ' de ' + cValToChar(nTotMarc) + '...')

			DbSelectArea("ZRU") //Se poisiciona na tabela de liberação de rotas
			DbSetOrder(2)
			if dbseek(xfilial("ZRU")+aVend[nX])
				RecLock("ZRU", .F.)
				ZRU->ZRU_DIAROT := cDiaSem //Coloca os dias da semana que o vendedor pode sair da rota
				ZRU->ZRU_LBROTD := "S" //Coloca os dias da semana que o vendedor pode sair da rota
				MsUnlock()
			endif

		Next

		FWAlertSuccess("Operação conluida!", "Aviso!")

	elseif !nOk
		FWAlertError("Operação cancelada!", "Aviso!")
		oDlg1:End()
		return .F.
	endif

return


