/*
Cadastro de Tabela de Preço
Programa: CVTABPRC
Analista: Alexandre Antunes de Lima
Sistema: Tabela de Preco
*/
#INCLUDE 'AP5MAIL.CH'
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TOPCONN.ch"

User Function CVTABPRC()

Private cCadastro := "Manutencao da Tabela de Preco"
Private aRotina   := {{"Pesquisar",    "AxPesqui"   ,0,1},;
{"Visualizar",   "U_RgCadCBa" ,0,2},;
{"Incluir",      "U_RgCadCBa" ,0,3},;
{"Alterar",      "U_RgCadCBa" ,0,4},;
{"Excluir",      "U_RgCadCBa" ,0,5},;
{"Conhecimento", "MsDocument" ,0,6},;
{"Legenda",      "U_LEGEND()" ,0,2,0,.F.} }

_cGrupo:="2"

dbSelectArea("SA3")
dbSetOrder(7)
dbSeek(xFilial("SA3")+RetCodUsr())

_cGrupo:=	SA3->A3_CVGRUPO

If AllTrim(Subs(cUsuario,7,15)) == "Administrador"
	_cGrupo := "1"
EndIf

dbSelectArea("SZC")

If _cGrupo == "3" 
	Set Filter to AllTrim(SZC->ZC_VEND) == AllTrim(SA3->A3_COD)
EndIf

DbGoTop()

cMarca := ' '
xCores := {{"!Empty(ZC_VEND)", "BR_VERDE"},;
		   {"Empty(ZC_VEND)" , "BR_VERMELHO"} }

mBrowse( 6, 10,22,75,("SZC") , , , , , ,xCores,,)

Set Filter to

Return

User Function RgCadCBa(cAlias,nReg,nOpc)
Local cChave     := ""
Local aAreaCall := GetArea()
Local cAlias     := "SZD"
Local i          := 0
Local xCadast    := ""
Local nOpt       := 1
Private vRadio   := {"Cadastro de Clientes", "Cadastro de Prospect" }
Private nRadio   := 1
Private aCGD     := {}                 // Coordenadas do objeto GetDados.
Private cLinOK   := "AllwaysTrue()"    // Funcao para validacao de uma linha da GetDados.
Private cAllOK   := "AllwaysTrue()"    // Funcao para validacao de tudo.
Private cIniCpos := "+ZD_ITEM"        // String com o nome dos campos que devem ser inicializados ao pressionar a seta para baixo.
Private nMax     := 999                // Nr. maximo de linhas na GetDados.
Private aHeader  := {}                 // Cabecalho das colunas da GetDados.
Private aCols    := {}                 // Colunas da GetDados.
Private aCopia   := {}                 // Cópia das Colunas da GetDados
Private nCount   := 0
Private bCampo   := {|nField| FieldName(nField)}
Private aAlt     := {}
Private nUsado   := 0
Private nLin
Private oDoc

//// Cria vetor aHeader.
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cAlias)

While SX3->X3_ARQUIVO == cAlias .And. !SX3->(EOF())
	If      AllTrim(SX3->X3_CAMPO) == "ZD_ITEM";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_CODPROD";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_DESCR";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_QUANT";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_MOEDA";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_DTFVIGE";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_DTAENT";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_COND";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_DESCOND";
		.OR. AllTrim(SX3->X3_CAMPO) == "ZD_HORA"
		AAdd(aHeader, {Trim(SX3->X3_TITULO) ,;
		SX3->X3_CAMPO   ,;
		SX3->X3_PICTURE ,;
		SX3->X3_TAMANHO ,;
		SX3->X3_DECIMAL ,;
		SX3->X3_VALID   ,;
		SX3->X3_USADO   ,;
		SX3->X3_TIPO    ,;
		SX3->X3_ARQUIVO ,;
		SX3->X3_VISUAL  })
		nUsado++
	Endif
	SX3->(dbSkip())
EndDo

////
//// Inlcuir
////
If nOpc == 3
	
	//// Pega os Campos para os GETS
	dDtOrca := dDAtaBase      //// Data da Manutencao da Tabela de Preco
	cCodCli := SPACE(6)    //// Codigo do Cliente
	cLojCli := SPACE(2)    //// Loja do Cliente
	cNomCli := SPACE(40)   //// Nome Cliente
	cObs    := SPACE(200) //// Observacoes
	cUrs    := SPACE(40)    //// Usuario
	cCodVen := SPACE(6)    // Codigo do Vendedor
	cNomVen := SPACE(40)   // Nome do Vendedor
	cUSER   := Subst(cUsuario,7,15)+" "+Dtoc(Date())+" "+Left(Time(),5)+" INC"

	AAdd(aCols,   Array(Len(aHeader)+1))
	
	//// aCols[1]  (Na inclusao, so aCols[1])
	For i := 1 To Len(aHeader)
		aCols[1][i]   := CriaVar(aHeader[i][2])
	Next
	//// Inicializa a ultima coluna para o controle da GetDados: deletado ou nao.
	aCols[1][Len(aHeader)+1]   := .F.
	aCopia := aClone(aCols[1])
	
	//// ALTERAR ou EXCLUIR
Else

	dbSelectArea("SA1")
	dbSeek(xFilial("SA1")+SZC->ZC_CLIENTE+SZC->ZC_LOJA)
	dbSelectArea("SA3")
	dbSetOrder(1)
	dbSeek(xFilial("SA3")+AllTrim(SZC->ZC_VEND))

	dbSelectArea("SZC")		
	////Incializa Variaveis
	dDtOrca  := dDataBase   //// Data do Orcamento
	cCodCli  := SZC->ZC_CLIENTE  //// Codigo do Cliente
	cLojCli  := SZC->ZC_LOJA  //// Loja do Cliente
//	cNomCli  := SZC->ZC_NOME   //// Nome Cliente
	cNomCli  := SA1->A1_NREDUZ   //// Nome Cliente
	cObs     := SZC->ZC_OBS      //// Observacoes
	cCodVen  := SZC->ZC_VEND
//	cNomVen  := SZC->ZC_NOMVEND
	cNomVen  := SA3->A3_NREDUZ	// Nome do Vendedor
	cUSER   := Subst(cUsuario,7,15)+" "+Dtoc(Date())+" "+Left(Time(),5)+" ALT"

	//// Posiciona no primeiro registro da tabela "SZD"
	(cAlias)->(DbGoTop())
	
	//// Pesquisa os registros na tabela
	DbSelectArea(cAlias)
	DbSetOrder(1)
	DbSeek(xFilial(cAlias)+cCodCli+cLojCli)
	
	//// Inicia o looping de registros
	While !EOF() .And. SZD->(ZD_FILIAL+ZD_CLIENTE+ZD_LOJA) == xFilial("SZC")+SZC->(ZC_CLIENTE+ZC_LOJA)
		
		//// Como cada elemento de aCols sempre contera um elemento a mais que o aHeader,
		//// adiciona em aCols um ARRAY com o "num.elementos de aHeader + 1"
		AAdd(aCols,   Array(Len(aHeader)+1))
		nLin := Len(aCols)
		
		//// Preenche a linha que foi criada com os dados contidos na tabela.
		For i := 1 To Len(aHeader)
			If aHeader[i][10] == "R" // Campo é real.
				aCols[nLin][i] := FieldGet(FieldPos(aHeader[i][2])) // Carrega o conteudo do campo.
			Else
				//// A funcao CriaVar(), lê as definicoes no dic. dados e carrega a variavel de acordo com
				//// o Inicializador-Padrao, que, se nao foi definido, assume conteudo vazio.
				aCols[nLin][i] := CriaVar(aHeader[i][2], .T.)
			EndIf
		Next
		
		//// Inicializa a ultima coluna para o controle da GetDados: deletado ou nao.
		aCols[nLin][Len(aHeader)+1] := .F.
		
		//// Captura o posicionamento das colunas
		nPos1  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_CODPROD"})	    ////Item
		nPos2  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_DESCR"})	////Codigo da Funcao
		nPos3  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_QUANT"})	////Descricao da funcao
		nPos4  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_MOEDA"})	////Codigo da Cidade
		nPos5  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_DTFVIGE"})	////Nome Cidade
		nPos6  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_DTAENT"})	    ////Qtd"}) de Postos
		nPos7  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_COND"})	////% Adicional Sobre Piso
		nPos8  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_DESCOND"})	////Periculosidade
		nPos9  := aScan(aHeader,{|x| Upper(AllTrim(x[2]))=="ZD_HORA"})	////Premio de Assiduidade
		
		//// Inicializa os valores para cada suas colunas
		aCols[nLin][nPos1]  := SZD->ZD_CODPROD 	    ////Item
		aCols[nLin][nPos2]  := SZD->ZD_DESCR 	////Codigo da Funcao
		aCols[nLin][nPos3]  := SZD->ZD_QUANT 	////Descricao da funcao
		aCols[nLin][nPos4]  := SZD->ZD_MOEDA 	////Codigo da Cidade
		aCols[nLin][nPos5]  := SZD->ZD_DTFVIGE 	////Nome Cidade
		aCols[nLin][nPos6]  := SZD->ZD_DTAENT	    ////Qtd  de Postos
		aCols[nLin][nPos7]  := SZD->ZD_COND 	////% Adicional Sobre Piso
		aCols[nLin][nPos8]  := SZD->ZD_DESCOND 	////Periculosidade
		aCols[nLin][nPos9]  := SZD->ZD_HORA 	////Premio de Assiduidade
		
		//// Guarda o numero dos registros para controle da gravacao.
		AAdd(aAlt, Recno())
		DbSelectArea(cAlias)
		(cAlias)->(DbSkip())
	EndDo
EndIf

// Coordenadas do objeto GetDados.
aCGD := {100,1,300,633}

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 000,000 To 040,160 of oMainWnd
@ 21,015 Say   "Data : "  Pixel
@ 20,030 MsGet dDtOrca   Picture "@D" When .F. Size 025,008 Pixel

//// Verifica se e Cliente ou Prospect
@ 36,015 Say   "Cod. Cliente  :"    Pixel
@ 35,050 MsGet cCodCli F3 "SA1"  Valid NaoVazio(cCodCli) .AND. _BuscaCli() Picture "999999"    Size 020,008 Pixel //When nOpc == 3 Size 020,008 Pixel
@ 35,095 MsGet cLojCli Pixel When .T. Size 005,008 Pixel
@ 35,110 MsGet cNomCli Pixel When .F. Size 285,008 Pixel

@ 052,015 Say   "Vendedor :"  Pixel
@ 051,050 MsGet ocCodVen VAR cCodVen F3 "SA3" Valid NaoVazio(cCodVen) .AND. _BuscaVend() Picture  "@!" Size 025,008 Pixel //When nOpc == 3 Size 025,008 Pixel
@ 051,095 MsGet ocNonVen VAR cNomVen  When .F. Size 150,008 Pixel

@ 67,015 Say "Observacoes :" Pixel
@ 66,095 Get oObs   Var cObs Size 300,008 Pixel//When nOpc == 3 Size 300,008 Pixel

@ 80,015 Say "Usuario :" Pixel
@ 80,095 MsGet ocUser Var cUser When .F. Size 150,008 Pixel

oGetDados := MSGetDados():New(aCGD[1],aCGD[2],aCGD[3],aCGD[4],nOpc,cLinOk,cAllOk,cIniCpos,.T.,,nMax,,,,,oDlg)

oGetDados:Refresh()

Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpca:=2,If(oGetDados:TudoOk(),oDlg:End(),nOpcA:=1)},{||nOpc:=0,oDlg:End()}) CENTERED

//// Testa as opções do menu acionada e valida as funções correspondentes
If Len(aCols) > 0
	If nOpc == 3     // Inclusao
		If MsgYesNo("Confirma a gravacao dos dados?", cCadastro)
			Processa({||FK007I()}, cCadastro, "Gravando os dados, aguarde...")
		Endif
	ElseIf nOpc == 4 // Alteracao
		If MsgYesNo("Confirma a alteracao dos dados?", cCadastro)
			Processa({||FK007A(cAlias)}, cCadastro, "Alterando os dados, aguarde...")
		EndIf
	ElseIf nOpc == 5 // Exclusao
		If MsgYesNo("Confirma a exclusao dos dados?", cCadastro)
			Processa({||FK007E(cAlias)}, cCadastro, "Excluindo os dados, aguarde...")
		EndIf
		//// Cancelou o lancamento do orcamento
	ElseIf nOpc == 0
		//// Restaura o ultimo numero de registo nos SXs da vida
		RollBackSX8()
	EndIf
EndIf

RestArea(aAreaCall)
Return Nil


////
//// Botao Incluir
////
STATIC FUNCTION FK007I(cComB)
Private cCadastro := "Manutenção de Orçamentos Comercial"
Private cDelFunc  := ".T."
Private cString   := "SZC"

cOpcao:="INCLUIR"; nOpcE:=3; nOpcG:=3
RegToMemory("SZC",(cOpcao=="INCLUIR"))

If Len(aCols) > 0
	RecLock("SZC",.T.)
	SZC->ZC_FILIAL   := xFilial("SZC") //// Filial do Sistema
	SZC->ZC_CLIENTE  := cCodCli        //// Codigo do Cliente
	SZC->ZC_LOJA  := cLojCli        //// Loja do Cliente
	SZC->ZC_NOME   := cNomCli        //// Nome Cliente
	SZC->ZC_OBS	   := cObs           //// Observacoes
	SZC->ZC_VEND  := cCodVen        //// Codigo do Vendedor
	SZC->ZC_NOMVEND  := cNomVen        //// Nome do Vendedor
	SZC->ZC_USER  := cUser        //// Nome do Vendedor	
	MsUnLock()
	
	For nItem := 1 to Len(aCols)
		RecLock("SZD", .T.)
		SZD->ZD_FILIAL	:= xFilial("SZD")        ////Filial do Sistema
		SZD->ZD_CLIENTE := cCodCli
		SZD->ZD_LOJA    := cLojCli
		SZD->ZD_CODPROD := aCols[nItem,1]        ////Item
		SZD->ZD_DESCR	:= aCols[nItem,2]        ////Codigo da Funcao
		SZD->ZD_QUANT	:= aCols[nItem,3]        ////Descricao da funcao
		SZD->ZD_MOEDA	:= aCols[nItem,4]        ////Codigo da Cidade
		SZD->ZD_DTFVIGE	:= aCols[nItem,5]        ////Nome Cidade
		SZD->ZD_DTAENT	:= aCols[nItem,6]        ////Qtd. de Postos
		SZD->ZD_COND	:= aCols[nItem,7]        ////% Adicional Sobre Piso
		SZD->ZD_DESCOND	:= aCols[nItem,8]        ////Periculosidade
		SZD->ZD_HORA	:= aCols[nItem,9]        ////Premio de Assiduidade
		MsUnlock()
	Next
EndIf
//// Fim da Inclusao
Return


////
//// Alteracao do Orcamento
////
STATIC FUNCTION FK007A(cAlias, cComB)
Local i
Local y
Local nNrCampo

//// Grava as Alteracoes da Cabeca do orcamento
RecLock("SZC",.F.)
SZC->ZC_FILIAL   := xFilial("SZC") //// Filial do Sistema
//SZC->ZC_CLIENTE  := cCodCli        //// Codigo do Cliente
//SZC->ZC_LOJA  := cLojCli        //// Loja do Cliente
SZC->ZC_NOME   := cNomCli        //// Nome Cliente
SZC->ZC_OBS	   := cObs           //// Observacoes
SZC->ZC_VEND  := cCodVen        //// Codigo do Vendedor
SZC->ZC_NOMVEND  := cNomVen        //// Nome do Vendedor
SZC->ZC_USER  := cUser        //// Nome do Vendedor
MsUnLock()


ProcRegua(Len(aCols))
DbSelectArea(cAlias)
DbSetOrder(1)
For i := 1 To Len(aCols)
	If i <= Len(aAlt) // aAlt contem os Recno() dos registros originais, pois pode ter incluídos novos registros
		DbSelectArea(cAlias)
		DbGoTo(aAlt[i]) // Posiciona no registro.
		If aCols[i][Len(aHeader)+1] // A linha esta deletada.
			RecLock(cAlias, .F.)
			(cAlias)->(dbDelete())
			(cAlias)->(MSUnlock())
		Else
			RecLock(cAlias, .F.)
			For y := 1 To Len(aHeader)
				nNrCampo := FieldPos(Trim(aHeader[y][2]))
				FieldPut(nNrCampo, aCols[i][y])
			Next
			(cAlias)->(MSUnlock())
		EndIf
	Else // Foram incluidas novas linhas
		If !aCols[i][Len(aHeader)+1]
			RecLock(cAlias, .T.)
			SZD->ZD_FILIAL:= xFilial("SZD")
			SZD->ZD_CLIENTE  := cCodCli        //// Codigo do Cliente
			SZD->ZD_LOJA  := cLojCli        //// Loja do Cliente
			For y := 1 To Len(aHeader)
				nNrCampo := FieldPos(Trim(aHeader[y][2]))
				FieldPut(nNrCampo, aCols[i][y])
			Next
			MSUnlock()
		EndIf
	EndIf
Next

Return Nil


////
//// Bota Excluir
////
STATIC FUNCTION FK007E(cAlias)
Local cCod := ""
cCod := SZC->ZC_CLIENTE+SZC->ZC_LOJA

ProcRegua(Len(aCols))

//// Apaga a Cabeca do Orcamento
RecLock("SZC",.F.)
DbDelete()
MsUnLock()

//// Apaga os Itens do Orcamento
DbSelectArea(cAlias)
DbSetOrder(1)
DbSeek(xFilial(cAlias)+cCod)
While !EOF() .And. SZD->(ZD_FILIAL+ZD_CLIENTE+ZD_LOJA) == xFilial(cAlias)+cCod
	IncProc()
	RecLock(cAlias, .F.)
	DbDelete()
	MsUnlock()
	DbSelectArea(cAlias)
	DbSkip()
EndDo

//// Fim da Exclusao do Orcamento
Return Nil

////
//// Legenda do Orcamento
////
User Function Legend()
xCores2	:= {{ 'BR_VERDE'   , "Com Vendedor" 	},;
{ 'BR_VERMELHO', "Sem Vendedor" 	}}
BrwLegenda("Posição da Tabela de Preco","Legenda",xCores2)
Return()


//// Validar Campos em Brancos
Static Function VALIDAGR(nRet)
Local nRet1     := "" //// Variavel de validacao
Local nCont1 := 0

//// Varre todas as Linhas do Get.
For nCont1 := 1 To Len(acols)
	
	
	//// Testa se a Linha esta deletada, se estiver pega a proxima
	//// Posicao 10 e a coluna do delete .F. = Normal / .T. = Deleteada
	If aCols[nCont1,47] = .T.
		Loop
	Endif
	
	
	//// Validacao dos campos
	nRet1 := ""
	
	//// Verifica se Digitou o cliente
	If AllTrim(cCodCli) = ""
		MsgAlert("Digite o codigo do Cliente !")
		nRet1 := "N"
		Return(nRet1)
	Endif
	
	//// Verifica a Quantiade de dias ou meses de Validade do orcamento
	If AllTrim(cQtdPer) = ""
		MsgAlert("Digite a quantide de Dias ou Meses de validade do Orcamento !")
		nRet1 := "N"
		Return(nRet1)
	Endif
	
	//// Testa se digitou a Funcao
	If AllTrim(aCols[nCont1, 2]) = ""
		MsgAlert("Selecione uma funcao para o orcamento!")
		nRet1 := "N"
		Return(nRet1)
	Endif
	
	//// Testa se digitou a Cidade
	If AllTrim(aCols[nCont1, 4]) = ""
		MsgAlert("Selecione uma cidade para o orcamento!")
		nRet1 := "N"
		Return(nRet1)
	Endif
	
	//// Testa se digitou a Qtd. Postos
	If aCols[nCont1, 6] = 0
		MsgAlert("Digite a Quantidade de Postos  para o orcamento!")
		nRet1 := "N"
		Return(nRet1)
	Endif
	
	//// Testa se digitou a Escala para o Posto
	If AllTrim(aCols[nCont1, 10]) = ""
		MsgAlert("Selecione a escala para o Posto do orcamento!")
		nRet1 := "N"
		Return(nRet1)
	Endif
	
	//// Testa se digitou o Vestuario
	nRet1 := "X"
	If aCols[nCont1, 18] = "F"
		nRet1 := ""
	ElseIf aCols[nCont1, 18] = "T"
		nRet1 := ""
	ElseIf aCols[nCont1, 18] = "P"
		nRet1 := ""
	Endif
	If nRet1 <> ""
		MsgAlert("Selecione um tipo de vestuario para os funcionarios do posto!")
		nRet1 := "N"
		Return(nRet1)
	Endif
	
	//// Se selecionou um equipamento verifica se digitou a quantidade
	If AllTrim(aCols[nCont1, 21]) <> ""
		If aCols[nCont1, 23] = 0
			MsgAlert("Digite a quantidade de equipamentos para o posto!")
			nRet1 := "N"
			Return(nRet1)
		Endif
	Endif
	
	If nRet1 <> ""
		Return()
	Endif
	
Next
//// Fim da validacao
Return(nRet1)

Static Function _BuscaCli()

cNomCli:= SA1->A1_NREDUZ

Return(cNomCli)

Static Function _BuscaVend()

cNomVen:= SA3->A3_NREDUZ

Return(cNomCli)