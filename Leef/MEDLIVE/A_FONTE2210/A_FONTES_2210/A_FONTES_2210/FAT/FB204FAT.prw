#Include 'Protheus.ch'

User Function FB204FAT()
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FB204FAT ³ Autor ³ Claudio Henrique Ferreira   ³ Data ³ 18/06/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Unidade   ³ TRS                										         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela de manutenção de Bloqueios comerciais                        ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para cliente Medilar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³  Data  ³ Manutencao Efetuada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³  /  /  ³                                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
	Local cAlias := "SZE"
	Local aCores := {}
	Private cCadastro := OemToAnsi("Cadastro de Bloqueios Comerciais")
	Private aRotina := {}
	Private aObjects  := {}
	private _cFornece :=  _cLojaFor := ""
		
// Objetos das rotinas de Inclusao, Alteracao, Exclusao e Visualização
	AAdd( aObjects, { 100,  60, .T., .T. } )
	AAdd( aObjects, { 100,  40, .T., .T. } )

	AADD( aRotina, {"Pesquisar"  ,"AxPesqui"  , 0, 1 } )
	AAdd( aRotina, { "Visualizar","AxVisual"  , 0, 2 } )
	AAdd( aRotina, { "Incluir"  ,"AxInclui"  , 0, 3 } )
	AAdd( aRotina, { "Alterar"	 ,"AxAltera"  , 0, 4 } )
	AAdd( aRotina, { "Excluir"  ,"AxDeleta"  , 0, 5 } )


	dbSelectArea(cAlias)
	dbSetOrder(1)
		
	mBrowse(6,1,22,75,cAlias)
	
Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a Funcao                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
User Function FB204MNT(cAlias,nReg,_nOpcx)
	Private _nOpc := _nOpcx
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNotFields  := {}
	AADD(aNotFields,"ZE_FABRIC" )
	AADD(aNotFields,"ZE_LOJFABR" )


	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("SZE")
	nUsado  := 0
	aHeader := {}
	aCols   := {}
	Do While !Eof() .And. SX3->X3_ARQUIVO == "SZE"
		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_CONTEXT <> "V" .And. ( aScan( aNotFields, Upper( AllTrim( X3_CAMPO ) ) ) == 0 )
			AADD(aHeader, {   AllTrim(X3Titulo()),;
				SX3->X3_CAMPO,;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
			nUsado++
		EndIf
		DbSelectArea("SX3")
		DbSkip()
	Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If _nOpcx == 3     // Inclusao
		AADD(aCols,Array(nUsado+1))
		For nX := 1 To nUsado
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
		Next nX
		aCols[Len(aCols)][nUsado+1] := .F.
	Else         // Alteracao
		DbSelectArea("SZE")     // Restricoes das Marcacoes
		xChv := (xFilial()+SZE->ZE_FABRIC + SZE->ZE_LOJFABR)
		DbSetOrder(1)
		DbSeek(xChv)
		Do While !Eof() .And. SZE->ZE_FILIAL+SZE->ZE_FABRIC + SZE->ZE_LOJFABR == xChv
			AADD(aCols,Array(nUsado+1))
			For nX := 1 To nUsado
				If ( aHeader[nX,10] !=  "V" )
					aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX,2]))
				Else
					aCols[Len(aCols)][nX] := CriaVar(aHeader[nX,2],.T.)
				EndIf
			Next nX
			aCols[Len(aCols)][nUsado+1] := .F.
			DbSelectArea("SZE")
			DbSkip()
		Enddo
		DbSeek(xChv)
	Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Cabecalho do Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If _nOpcx == 3     // Inclusao

		_cFornece 	:= criavar("ZE_FABRIC")
		_cLojaFor 	:= criavar("ZE_LOJFABR")
	
	Else              // Alteracao
		DbSelectArea("SZE")     // Restricoes das Marcacoes
		_cFornece 	:= SZE->ZE_FABRIC
		_cLojaFor 	:= SZE->ZE_LOJFABR
	Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis do Rodape do Modelo 2                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//_nTot := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulo da Janela                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ'ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitulo:="Cadastro de Bloqueios Comerciais"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aC:={}
// aC[n,1] = Nome da Variavel Ex.:"cCliente"
// aC[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aC[n,3] = Titulo do Campo
// aC[n,4] = Picture
// aC[n,5] = Validacao
// aC[n,6] = F3
// aC[n,7] = Se campo e' editavel .t. se nao .f.

	AADD(aC,{"_cFornece" 	,{15,005} ,"Fornecedor"  ,"@!06"		,' ',"SA2",	IIF(_nOpcx==3,.T.,.F.)})
	//AADD(aC,{"_cLojaFor" 	,{15,120} ,"Loja"  		 ,"@!02"		,'',"", 	IIF(_nOpcx==3,.T.,.F.)})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Rodape do Modelo 2         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aR:={}
// aR[n,1] = Nome da Variavel Ex.:"cCliente"
// aR[n,2] = Array com coordenadas do Get [x,y], em Windows estao em PIXEL
// aR[n,3] = Titulo do Campo
// aR[n,4] = Picture
// aR[n,5] = Validacao
// aR[n,6] = F3
// aR[n,7] = Se campo e' editavel .t. se nao .f.
//AADD(aR,{"_cDesc" ,{185,005} ,"Descricao"               ,"@!"              ,,.F.,.F.})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com coordenadas da GetDados no modelo2                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCGD   := {060,2,175,393}
	aCordw := {115,2,516,800}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes na GetDados da Modelo 2                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_cLinhaOk  := "AllwaysTrue()"
	_cTudoOk   := "AllwaysTrue()"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRetMod2:=Modelo2(cTitulo,aC,aR,aCGD,_nOpcx,_cLinhaOk,_cTudoOk,,,,999999,aCordw)

	If lRetMod2 .And. (_nOpcx == 3 .Or. _nOpcx == 4)  // Incluiu,Alterou e Confirmou
	
		aRegNo    := {}
		lGravou   := .F.
		lTravou   := .T.
		nX        := 0
		nY        := 0
		nUsado    := Len(aHeader)
		bCampo    := {|nCPO| Field(nCPO) }
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda os registro para reaproveita-los                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF (_nOpcx == 4)
			DbSelectArea("SZE")     // Restricoes das Marcacoes
			xChv := (xFilial() + SZE->ZE_FABRIC + SZE->ZE_LOJFABR)
			DbSetOrder(1)
			DbSeek(xChv)
			Do While !Eof() .And. SZE->ZE_FILIAL+SZE->ZE_FABRIC + SZE->ZE_LOJFABR == xChv
				IF (_nOpcx == 4)
					AADD(aRegNo,Recno())
				endif
				DbSelectArea("SZE")
				DbSkip()
			Enddo
		endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os itens                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aCols)
			lTravou := .F.
			If nX <= Len(aRegNo)
				DbSelectArea("SZE")
				DbGoTo(aRegNo[nX])
				RecLock("SZE",.F.)
				lTravou := .T.
			EndIf
			If ( !aCols[nX][nUsado+1] )
				If !lTravou
					RecLock("SZE",.T.)
				EndIf
				For nY := 1 to Len(aHeader)
					If aHeader[nY][10] <> "V"
						SZE->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
					EndIf
				Next nY
			
				SZE->ZE_FILIAL  := xFilial("SZE")
				SZE->ZE_FABRIC := _cFornece
				SZE->ZE_LOJFABR := _cLojaFor
			
				MsUnLock()
				lGravou := .T.
			Else
				If lTravou
					SZE->(DbDelete())
				EndIf
			EndIf
			MsUnLock()
		Next nX
	
	Elseif lRetMod2 .And. _nOpcx == 5      // Excluiu e Confirmou
	
		DbSelectArea("SZE")     // Restricoes das Marcacoes
		DbSetOrder(1)
		For l:=1 To Len(aCols)
			If DbSeek(xFilial("SZE")+_cFornece+_cLojaFor)
				RecLock("SZE",.F.)
				DbDelete()
				MsUnLock()
			Endif
		Next
	
	Endif

	SysRefresh()

Return(.T.)


/*
Preenche a loja do fornecedor.
*/

User Function _ValForn()
	Local _lRet := .T.

	_cLojaFor := FBuscaCPO ("SA2",1,xFilial("SA2") + _cFornece,"A2_LOJA")

	IF ExistCpo("SZE", _cFornece + _cLojaFor)
		MsgAlert("Ja existem dados para esse fornecedor. Inclusao nao disponivel.")
		lRet := .F.
	ENDIF


Return _lRet




