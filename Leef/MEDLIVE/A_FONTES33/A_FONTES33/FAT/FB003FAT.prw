#Include 'Protheus.ch'

User Function FB003FAT()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB003FAT ³ Autor ³ Claudio H. Ferreira	       ³ Data ³ 22/12/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS              ³Contato ³ claudio.henrique@totvs.com.br         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro da tabela de COntrole da Integração.                     ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medlive                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/



	Local cAlias := "SZH"

	Private cCadastro := OemToAnsi("Controle de Integração")
	Private aRotina := {}
	Private aObjects  := {}
	private _cFornece :=  _cLojaFor := ""
		    	
// Objetos das rotinas de Inclusao, Alteracao, Exclusao e Visualização
	AAdd( aObjects, { 100,  60, .T., .T. } )
	AAdd( aObjects, { 100,  40, .T., .T. } )

	AADD( aRotina, {"Pesquisar"  ,"AxPesqui"  , 0, 1 } )
	AAdd( aRotina, { "Visualizar","AxVisual"  , 0, 2 } )
	AAdd( aRotina, { "Legenda"  ,"u_FBCORLEG(.F.)"  , 0, 5 } )
	AAdd( aRotina, { "Reprocessa","u_fTelaRep"  , 0, 6 } )

	dbSelectArea(cAlias)
	dbSetOrder(1)
	
	mBrowse(6,1,22,75,cAlias,,,,,, u_FBCORLEG(.t.))
	
	
Return

// -- monta tela de Reprocessamento de arquivos
User Function fTelaRep()
	Local aTRB    := GetArea()
	Local cTitulo := "Reprocessamento de Arquivos EDI"
    Local _nX := 0
	Private oOk := LoadBitmap(GetResources(), "LBOK")
	Private oNo := LoadBitmap(GetResources(), "LBNO")
	Private cPathArq:= "\Integracao\Download\Processados\"
	Private aPathArq:= DIRECTORY(cPathArq+'*', "")
	Private oDlg   := Nil
	Private oList  := Nil
	Private aListFl:= {}

	for _nX := 1 to len(aPathArq)
		AAdd(aListFl,{.F.,aPathArq[_nx,1]})
	next 


	// -- tela inicio 
	DEFINE MSDIALOG oDlg TITLE cTitulo  From 00,00 To 380,600 OF oMainWnd PIXEL

	// -- desenvolvimento de grade com arquivos
	@ 012, 004 LISTBOX oList FIELDS HEADER "","Arquivos" SIZE 295, 160 OF oDlg  PIXEL ON DBLCLICK(aListFl := Troca(oList:nAt, aListFl), oList:Refresh()) 
	oList:setArray(aListFl)
	oList:bLine:= {|| {IIF(aListFl[oList:nat,1],oOk,oNo),aListFl[oList:nat,2]}}
	oList:SetFocus()

	oTButton1 := TButton():New( 175, 215, "&Reprocessar"			    ,oDlg,{||   Processa({|| Reproc() },'Reprocessando Arquivos ...')  } ,40,12,,,.F.,.T.,.F.,,.F.,,,.F. )
	oTButton2 := TButton():New( 175, 260, "&Cancelar"			    ,oDlg,{|| oDlg:End()},40,12,,,.F.,.T.,.F.,,.F.,,,.F. )

	// -- tela final 
	ACTIVATE MSDIALOG oDlg CENTERED

	RestArea(aTRB)
Return Nil

Static Function Reproc()
	local nCount := 0
    Local _nX:= 0
	for _nX:= 1 to len (aListFl)
		if aListFl[_nX,1]
			cArq 	 := cPathArq + aListFl[_nX,2]
			cDestino := "\Integracao\Download\" +  aListFl[_nX,2]
	
			If __CopyFile(upper(cArq), upper(cDestino))
				FRenameEx(cDestino,upper(cDestino))
				FErase(cArq)
				nCount++
			EndIf
		endif
	next _nX

	
	aPathArq:= DIRECTORY(cPathArq+'*', "")
	aListFl := {}

	for _nX := 1 to len(aPathArq)
		AAdd(aListFl,{.F.,aPathArq[_nx,1]})
	next 

	oList:setArray(aListFl)
	oList:bLine:= {|| {IIF(aListFl[oList:nat,1],oOk,oNo),aListFl[oList:nat,2]}}

	oList:Refresh()

	msginfo('Total de '+ cValToChar(nCount) + ' de arquivos reencaminhados!')

Return Nil


Static Function Troca(nIt, aArray)
	
	aArray[nIt,1] := ! aArray[nIt,1]

Return aArray


// Monta array de cores e legenda do browse.
User function FBCORLEG (_lRetCores)

	local _aCores := {	{"ZH_STATUS == '01'" ,'BR_VERDE'}, ;
						{"ZH_STATUS == '02'" ,'BR_CINZA'}, ;
						{"ZH_STATUS == '03'" ,'BR_AMARELO'}, ;
						{"ZH_STATUS == '04'" ,'BR_LARANJA'}, ;
						{"ZH_STATUS == '05'" ,'BR_AZUL'}, ;
						{"ZH_STATUS == '06'" ,'BR_VIOLETA'}, ;
						{"ZH_STATUS == '07'" ,'BR_PINK'}, ;
						{"ZH_STATUS == '08'" ,'BR_PRETO'}, ;
						{"ZH_STATUS == '09'" ,'BR_VERDE_ESCURO'}, ;
						{"ZH_STATUS == '10'" ,'BR_VERMELHO'},;
						{"ZH_STATUS == '11'" ,'BR_BRANCO'},;
						{"ZH_STATUS == '12'" ,'BR_MARRON'},;
						{"ZH_STATUS == '13'" ,'BR_CANCEL'}}

	if ! _lRetCores
		BrwLegenda (cCadastro, "Legenda",;
		{	{"BR_VERDE",  		"Arquivo Importado"}, ;
			{"BR_CINZA", 		"Orcamento Gerado"}, ;
			{"BR_AMARELO", 		"Pedido Gerado"}, ;
			{"BR_LARANJA", 		"Pedido Rejeitado"}, ;
			{"BR_AZUL",    		"NF Gerada"},;
			{"BR_VIOLETA", 		"NF Enviada (FTP)"}, ;
			{"BR_PINK",    		"Protocolo PV Recebido"},;
			{"BR_PRETO",    	"Protocolo NF Recebido"},;
			{"BR_VERDE_ESCURO", "Pedido Rejeitado Fidelize"},;
			{"BR_VERMELHO",    	"Nota Rejeitada Fidelize"},;
			{"BR_BRANCO",    	"NF Devolvida"},;
			{"BR_MARRON",    	"Orçamento Não Gerado"},; 
			{"BR_CANCEL",    	"Erro FTP"}})

	else
		return _aCores
	endif

Return



