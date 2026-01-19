#INCLUDE "protheus.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "PARMTYPE.CH"

/*/{Protheus.doc} KLLA650
Ops de Corte - Geração de OPS x NEST
@type function
@author Rafael Scheibler
@since 17/02/2021
@version P12.1.25

@return null
/*/
User Function KLLA650()

Private cCadastro := "KLL - OPs de Corte"
Private aRotina   := {}
Private cDelFunc := "{ || AllwaysTrue() }"
Private cString := "ZZD"

Private nTam1	:= 130
Private nTam2	:= 132

Aadd(aRotina, { "Pesquisar" 	,"AxPesqui"  , 0, 1 } )
Aadd(aRotina, { "Visualizar"	,"U_KLLA650Vi", 0, 2 } )
Aadd(aRotina, { "Incluir"   	,"U_KLLA650In", 0, 3 } )
Aadd(aRotina, { "Alterar"   	,"U_KLLA650Al", 0, 4 } )
Aadd(aRotina, { "Excluir"   	,"U_KLLA650Ex", 0, 5 } )
Aadd(aRotina, { "Imprime OPs"   ,"U_KLLA650P", 0, 5 } )

dbSelectArea( cString )
dbSetOrder(1)

mBrowse( 6, 1, 22, 75, cString,,,,,,,,,,,,.T.,,)

Return


/*
Função que cria a interface de inclusão
*/
User Function KLLA650In(cAlias,nReg,nOpcx)

Local aArea     := GetArea()
Local aSize     := {}
Local aPosObj   := {}
Local aInfo     := {}
Local aObjects  := {}
Local nOpca	    := 0
Local _oDlg
Local _nX
Local i

Private _oGet

FillGetDados(nOPcx,"ZZE",1,/*cSeek*/,/*{|| &cWhile }*/,{||.T.},{"ZZE_NUM"},/*aYesFields*/,/*lOnlyYes*/,/*cQuery*/,/*bMontCols*/,.T.)

aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 050, .t., .t. } )
AAdd( aObjects, { 100, 050, .t., .t. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
RegToMemory("ZZD",.T.,.T.,.T.)

//ajuste tamanho 1/3 e 2/3 da tela
aPosObj[1][3] := nTam1 
aPosObj[2][1] := nTam2 

DEFINE MSDIALOG _oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias , nReg , nOpcx, , , , , aPosObj[1],,3,,,)
	_oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"U_I650LinOk","U_I650TudOk","+ZZE_ITEM",.T.,,,,,,,,"U_I650DelOk")
	_oDlg:lMaximized := .T.
	aCols[1][ aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_ITEM" } ) ] := "001"
ACTIVATE MSDIALOG _oDlg On INIT I650Bar( _oDlg,{||nOpca:=1,if(_oGet:TudoOk(),_oDlg:End(),nOpca := 0)},{||_oDlg:End()},nOpcx)

If nOpcA == 1
	Begin Transaction

		dbSelectArea("ZZD")
		RecLock("ZZD",.T.)
			ZZD->ZZD_FILIAL := xFilial("ZZD")
			ZZD->ZZD_NUM  	:= M->ZZD_NUM
			ZZD->ZZD_NEST  	:= M->ZZD_NEST
			ZZD->ZZD_CHAPA	:= M->ZZD_CHAPA
			ZZD->ZZD_PESOCH	:= M->ZZD_PESOCH
			ZZD->ZZD_DATA	:= M->ZZD_DATA
			ZZD->ZZD_USR	:= M->ZZD_USR
			ZZD->ZZD_DTINI1 := M->ZZD_DTINI1
			ZZD->ZZD_DTINI2 := M->ZZD_DTINI2
			ZZD->ZZD_DTINI3 := M->ZZD_DTINI3
			ZZD->ZZD_DTINI4 := M->ZZD_DTINI4
			ZZD->ZZD_DTINI5 := M->ZZD_DTINI5
			ZZD->ZZD_DTINI6 := M->ZZD_DTINI6
		ZZD->( MsUnLock() )

		nPosProduto := aScan(aHeader,{|x| AllTrim(x[2])=="ZZE_PRODUT"})

		dbSelectArea("ZZE")
		For _nX := 1 To Len( aCols )
			If !aCols[ _nX, Len( aHeader ) + 1 ] .and. !empty(aCols[_nX,nPosProduto])
				RecLock("ZZE",.T.)
					ZZE->ZZE_FILIAL := xFilial("ZZE")
					ZZE->ZZE_NUM 	:= M->ZZD_NUM
					ZZE->ZZE_ITEM   := aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_ITEM"   } ) ]
					ZZE->ZZE_PRODUT	:= aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_PRODUT"   } ) ]
					ZZE->ZZE_QUANT	:= aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_QUANT"   } ) ]
					ZZE->ZZE_PESOIT := aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_PESOIT"   } ) ]
				ZZE->( MsUnLock() )
			EndIf
		Next

	End Transaction

	If ( __lSx8 )
		ConfirmSx8() //Confirma a numeração do ZZD

		IF MSGYESNO( "Deseja gerar as Ops para os itens criados?", "GERAÇÃO DE OPS" )

			//Passo cada data de inicio para dentro de um array
			aDatas := xCargaDt(ZZD->(Recno()))

			DBSelectArea("ZZE")
			ZZE->(DBGotop())
			DBSEEK(xFilial("ZZE")+ZZD->ZZD_NUM)

			While ZZE->(!eof()) .AND. ZZE->ZZE_NUM == ZZD->ZZD_NUM

				//A partir daqui será criada a OP
				_cNumOP  := GetSx8Num("SC2","C2_NUM")
				_cItemOP := "01"

				DBSelectArea("SC2")
				DBSetOrder(1)
				DBseek(xFilial("SC2")+_cNumOp+'01'+'001'+' ')

				//Verificação para nao repetir nro de OP
				While Found()
					If ( __lSx8 )
						ConfirmSx8()
					EndIf
					// Se já existe essa numeração, deverá pegar um novo
					_cNumOP := GetSx8Num("SC2","C2_NUM")
					MsSeek(xFilial("SC2")+_cNumOP)
				EndDo

				//Para cada data - cria uma OP
				For i:=1 to len(aDatas)

					_cSequen := StrZero(i,3)
					Processa({|| xGeraOP(_cNumOP,_cItemOP,_cSequen,aDatas[i],ZZE->(Recno()))}, "Gerando OPs do produto " + ZZE->ZZE_PRODUT + " ...")

				Next i

				ZZE->(DBSkip())
			EndDo

		ENDIF

	EndIf
Else
	If ( __lSx8 )
		RollBackSx8()
	EndIf
EndIf

	RestArea(aArea)

Return(nOpca)

/*
Função que cria a interface de alteração
*/
User Function KLLA650Al(cAlias,nReg,nOpcx)

Local aArea     := GetArea()
Local aSize     := {}
Local aPosObj   := {}
Local aInfo     := {}
Local aObjects  := {}
Local nOpca	    := 0
Local _oDlg
Local _nX
Local i
Local x

Private _oGet
Private _cRef   := ""

FillGetDados(nOpcx,"ZZE",1,,,{||.T.},{"ZZE_NUM"},,,,{|| MontaCols()},.F.)

aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 050, .t., .t. } )
AAdd( aObjects, { 100, 050, .t., .t. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )
RegToMemory("ZZD",.F.,.F.)

//ajuste tamanho 1/3 e 2/3 da tela
aPosObj[1][3] := nTam1 
aPosObj[2][1] := nTam2 

DEFINE MSDIALOG _oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias , nReg , nOpcx, , , , , aPosObj[1],,3,,,)
	_oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"U_I650LinOk","U_I650TudOk","+ZZE_ITEM",.T.,,,,,,,,"U_I650DelOk")
	_oDlg:lMaximized := .T.
	_oGet:oBrowse:nAt := 1
	_oGet:ForceRefresh()
ACTIVATE MSDIALOG _oDlg On INIT I650Bar( _oDlg,{||nOpca:=1,if(_oGet:TudoOk(),_oDlg:End(),nOpca := 0)},{||_oDlg:End()},nOpcx)

	If nOpcA == 1
		Begin Transaction

			For _nX := 1 To Len( aCols )

				nPosItem	:= aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_ITEM" } )
				nPosOP		:= aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_OP" } )
				nPosProd	:= aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_PRODUT" } )

				_cItem   := aCols[ _nX, nPosItem ]
				_cOP     := alltrim(aCols[ _nX, nPosOP ])
				_cProdut := aCols[ _nX, nPosProd ]

				lDele := aCols[ _nX, Len( aHeader ) + 1 ]

				dbSelectArea("ZZE")
				dbSetOrder(1)
				ZZE->(DBGotop())

				//Achando altera
				IF ZZE->(DBSEEK(ZZD->ZZD_FILIAL+ZZD->ZZD_NUM+_cItem))

					IF !EMPTY(_cOP) .and. !lDele //NAO PODE SER ALTERADO
						aDatas := xCargaDt(ZZD->(Recno()))

						For i:=1 to len(aDatas)
							_cSequen := StrZero(i,3)

							//Procuro se há OP gerada para a data e se a data confere
							DBSelectArea("SC2")
							DBSetOrder(6) //C2_FILIAL+C2_NUM+C2_ITEM+C2_SEQUEN+C2_PRODUTO+C2_ITEMGRD
							IF DbSeek(xFilial("SC2")+_cOP+"01"+_cSequen+ZZE->ZZE_PRODUT)

								IF SC2->C2_DATPRI <> aDatas[i] .or. SC2->C2_DATPRF <> aDatas[i]
									Reclock("SC2",.f.)
										SC2->C2_DATPRF := aDatas[i]
										SC2->C2_DATPRI := aDatas[i]
									MsUnlock()
								ENDIF

								IF SC2->C2_QUANT <> ZZE->ZZE_QUANT
									MsgAlert("O item " + _cItem + " não pode ter sua quantidade alterada.","A T E N Ç Ã O")
								ENDIF
							
							ELSE //Foi criada data a mais ... 

								DBSelectArea("SC2")
								DBSetOrder(1)
								IF !DBseek(xFilial("SC2")+_cOP+'01'+_cSequen+' ')

									Processa({|| xGeraOP(ALLTRIM(ZZE->ZZE_OP),"01",_cSequen,aDatas[i],ZZE->(Recno()))}, "Gerando OPs do produto " + ZZE->ZZE_PRODUT + " ...")

								ELSE
									MsgAlert("Já existe uma OP com sequência destinada para esta data. Verifique!","A T E N Ç Ã O")
								ENDIF

							ENDIF

						Next i

						Loop //Final deste item da ZZE

					ELSEIF lDele
						MsgAlert("O item " + _cItem + " não pode ser excluído. Há OPs geradas!","A T E N Ç Ã O")
						Loop
					ENDIF

					//SEGUE ATUALIZANDO OS DADOS
					lDele := aCols[ _nX, Len( aHeader ) + 1 ]

					If lDele
						RecLock("ZZE",.F.)
							ZZE->( dbDelete() )
						ZZE->( MsUnLock() )
					Else
						RecLock("ZZE",.F.)
							ZZE->ZZE_FILIAL := xFilial("ZZE")
							ZZE->ZZE_NUM 	:= ZZD->ZZD_NUM
							ZZE->ZZE_ITEM   := aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_ITEM"   } ) ]
							ZZE->ZZE_PRODUT	:= aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_PRODUT"   } ) ]
							ZZE->ZZE_QUANT	:= aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_QUANT"   } ) ]
							ZZE->ZZE_PESOIT := aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_PESOIT"   } ) ]
						ZZE->( MsUnLock() )
					EndIf

				ELSE
					//ITENS ADICIONADOS POSTERIORMENTE 

					lDele := aCols[ _nX, Len( aHeader ) + 1 ]

					IF !lDele

						RecLock("ZZE",.T.)
							ZZE->ZZE_FILIAL := xFilial("ZZE")
							ZZE->ZZE_NUM 	:= ZZD->ZZD_NUM
							ZZE->ZZE_ITEM   := aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_ITEM"   } ) ]
							ZZE->ZZE_PRODUT	:= aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_PRODUT"   } ) ]
							ZZE->ZZE_QUANT	:= aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_QUANT"   } ) ]
							ZZE->ZZE_PESOIT := aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_PESOIT"   } ) ]
						ZZE->( MsUnLock() )
					ENDIF

				ENDIF
				
			Next

		End Transaction
		
		//Verifica se tem mais algum item para gerar Ops
		_lGeraResto := .f.
		For x:=1 to len(aCols)
			if EMPTY(aCols[ _nX, aScan( aHeader, {|o| AllTrim( Upper( o[ 2 ] ) ) == "ZZE_OP"   } ) ])
				_lGeraResto := .T.
			endif
		Next x

		IF _lGeraResto .and. MSGYESNO( "Deseja gerar as Ops para os itens possíveis?", "GERAÇÃO DE OPS" )

			//Carrega o arry com datas de início.
			aDatas := xCargaDt(ZZD->(Recno()))

			DBSelectArea("ZZE")
			ZZE->(DBGotop())
			DBSEEK(xFilial("ZZE")+ZZD->ZZD_NUM)

			While ZZE->(!eof()) .AND. ZZE->ZZE_NUM == ZZD->ZZD_NUM

				IF EMPTY(ZZE->ZZE_OP)

					//A partir daqui será criada a OP
					_cNumOP  := GetSx8Num("SC2","C2_NUM")
					_cItemOP := "01"

					DBSelectArea("SC2")
					DBSetOrder(1)
					DBseek(xFilial("SC2")+_cNumOp+'01'+'001'+' ')

					//Verificação para nao repetir nro de OP
					While Found()
						If ( __lSx8 )
							ConfirmSx8()
						EndIf
						// Se já existe essa numeração, deverá pegar um novo
						_cNumOP := GetSx8Num("SC2","C2_NUM")
						MsSeek(xFilial("SC2")+_cNumOP)
					EndDo

					//Para cada data - cria uma OP
					For i:=1 to len(aDatas)

						_cSequen := StrZero(i,3)
						Processa({|| xGeraOP(_cNumOP,_cItemOP,_cSequen,aDatas[i],ZZE->(Recno()))}, "Gerando OPs do produto " + ZZE->ZZE_PRODUT + " ...")

					Next i
					
				ENDIF

				ZZE->(DBSkip())
			EndDo

		ENDIF

	EndIf

	RestArea(aArea)

Return(nOpca)

/*
Função que cria a interface de visualização
*/
User Function KLLA650Vi(cAlias,nReg,nOpcx)

Local _oDlg
Private	aHeader := {}
Private aCols   := {}

FillGetDados(nOpcx,"ZZE",1,,,,{"ZZE_NUM"},,,,{|| MontaCols() },.F.,,,,,,)

aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 050, .t., .t. } )
AAdd( aObjects, { 100, 050, .t., .t. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ajuste tamanho 1/3 e 2/3 da tela
aPosObj[1][3] := nTam1 
aPosObj[2][1] := nTam2 

DEFINE MSDIALOG _oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias, nReg, nOpcx, , , , , aPosObj[1],,3,,,)
	MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,,,"",,,,,,,,,,,)
	_oDlg:lMaximized := .T.
ACTIVATE MSDIALOG _oDlg On INIT I650Bar( _oDlg,{||_oDlg:End()},{||_oDlg:End()},nOpcx)

Return( nOpcx )

/*
Função que cria a interface de exclusão
*/
User Function KLLA650Ex(cAlias,nReg,nOpcx)

Local _oDlg
Local nOpca	    := 0
Local _nNum     := ""
Local lPermite  := .f.
Local lApagou	:= .f.

Private	aHeader := {}
Private aCols   := {}

FillGetDados(nOpcx,"ZZE",1,,,,{"ZZE_NUM"},,,,{|| MontaCols() },.F.,,,,,,)

aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 050, .t., .t. } )
AAdd( aObjects, { 100, 050, .t., .t. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ajuste tamanho 1/3 e 2/3 da tela
aPosObj[1][3] := nTam1 
aPosObj[2][1] := nTam2 

DEFINE MSDIALOG _oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias, nReg, nOpcx, , , , , aPosObj[1],,3,,,)
	MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,,,"",,,,,,,,,,,)
	_oDlg:lMaximized := .T.
ACTIVATE MSDIALOG _oDlg On INIT I650Bar( _oDlg,{||nOpca:=1,_oDlg:End()},{||_oDlg:End()},nOpcx)

If nOpca == 1
	Begin Transaction

		dbSelectArea("ZZD")
		_cNum	  := ZZD->ZZD_NUM
		_cFilial  := ZZD->ZZD_FILIAL

		lPermite := x650TemOP(ZZD->ZZD_NUM)
		
		IF lPermite
			//Apago registro ZZD
			RecLock("ZZD",.F.)
				ZZD->( dbDelete() )
				lApagou := .t.
			ZZD->( MsUnLock() )

			dbSelectArea("ZZE")
			dbSetOrder(1)
			dbSeek( xFilial("ZZE") + _nNum )

			While !ZZE->( Eof() ) .And. ZZE->ZZE_FILIAL == _cFilial .AND. ZZE->ZZE_NUM == _cNum
				RecLock("ZZE",.F.)
					ZZE->( dbDelete() )
				ZZE->( MsUnLock() )

				ZZE->( dbSkip() )
			End
		ENDIF

	End Transaction
EndIf

if lApagou
	MsgInfo("Registro excluído com sucesso!","I N F O")
endif

Return( nOpcx )

/*
Cria opções no menu Ações Relacionadas
*/
Static Function I650Bar(_oDlg,bOk,bCancel,nOpc)

Local aButtons   := {}

//AAdd( aButtons, { "S4WB004N", { || FUNCAO() }, "TITULO", "TITULO" } )

Return (EnchoiceBar(_oDlg,bOK,bcancel,,aButtons))

/*
Valida cada linha do acols - DESATIVADA TEMPORARIAMENTE
*/
User Function I650LinOk()

Local lRet      := .t.

Return lRet

/*
Valida toda a tela (se for necessário)
*/
User Function I650TudOk

Local lRet := .t.
Local nPeso := M->ZZD_PESOCH
Local i
Local nTotP := 0
Local nPosPeso := aScan(aHeader,{|x| AllTrim(x[2])=="ZZE_PESOIT"})

	For i:=1 to len(aCols)

		if !aCols[i,Len(aHeader)+1]
			nTotP := nTotP + aCols[i,nPosPeso]
		endif

	Next i

if nTotP <> nPeso
	MsgAlert("Peso dos itens não confere com peso da chapa informada.","A T E N Ç Ã O")
	lRet := .f.
endif

Return lRet

/*
Valida a exclusão da linha
*/
User Function I650DelOk()

Local nPosOP := aScan(aHeader,{|x| AllTrim(x[2])=="ZZE_OP"})
Local lRet   := .t.

	//Não permite excluir a primeira linha
	IF lRet .and. _oGet:oBrowse:nAt == 1
		MsgAlert("A primeira linha é a referência e não pode ser deletada!","A T E N Ç Ã O")
		Return .f.
	ENDIF

	//Não permite excluir se hover OP gerada
	IF lRet .and. !empty(aCols[_oGet:oBrowse:nAt,nPosOp])
		MsgAlert("Registro possui OP gerada e não pode ser excluído.","A T E N Ç Ã O")
		Return .f.
	ENDIF

Return lRet

/*
Monta o array aCols com os itens na visualização, exclusão e alteração
*/
Static Function MontaCols()

	aCols := {}

	DBSelectArea("ZZE")
	DBSetOrder(1)
	if DBSeek( xFilial("ZZE") + ZZD->ZZD_NUM )

		While !ZZE->( Eof() ) .And. ZZE->ZZE_FILIAL + ZZE->ZZE_NUM == xFilial("ZZE") + ZZD->ZZD_NUM

			_cDescri	:= POSICIONE('SB1',1,xFilial('SB1') + ZZE->ZZE_PRODUT ,'SB1->B1_DESC')

			AADD(aCols, {ZZE->ZZE_ITEM,;
						ZZE->ZZE_PRODUT,;
						_cDescri,;
						ZZE->ZZE_QUANT,;
						ZZE->ZZE_PESOIT,;
						ZZE->ZZE_OP,;
						"ZZE",;
						ZZE->(Recno()),;
						.F.})

			ZZE->( dbSkip() )
		End
	ELSE

		//Campos
		__cProduto		:= SPACE(TamSX3("B1_COD")[1])
		__cDescricao	:= SPACE(TamSX3("B1_DESC")[1])
		__nQuant		:= 0
		__nPeso			:= 0
		__cOP			:= SPACE(TamSX3("D4_OP")[1])

		AADD(aCols,{"001",;
		            __cProduto,;
					__cDescricao,;
					__nQuant,;
					__nPeso,;
					__cOP,;
					"ZZE",;
					0,;
					.F.})

	ENDIF

Return

//Validacao campo produto na ZZE - 
User Function K650VLDP()

Local lRet := .t.

	DbSelectArea("SG1")
	DBSetOrder(1) //G1_FILIAL+G1_COD+G1_COMP+G1_TRT
	IF !SG1->(DBSeek(xFilial("SG1")+M->ZZE_PRODUT+M->ZZD_CHAPA))
		MsgAlert("Produto não contém esta chapa em sua estrutura. Verifique!","A T E N Ç Ã O")
		lRet := .f.
	ENDIF

Return lRet


//Gatilho personalizado para o campo Quantidade e Peso do Item (traz da SG1)
User Function A650Trig()

Local nRet 		  := 0
Local nPosProduto := aScan(aHeader,{|x| AllTrim(x[2])=="ZZE_PRODUT"})
Local cProduto

	cProduto := aCols[_oGet:oBrowse:nAt,nPosProduto]

	DBSelectArea("SG1")
	DBSetOrder(1)
	SG1->(DBSeek(xFilial("SG1")+cProduto+M->ZZD_CHAPA))
	
	nRet := SG1->G1_QUANT * M->ZZE_QUANT

Return nRet


//Rotina que verifica se há OP criada - para permitir exclusão
Static Function x650TemOP(cNumero)

Local lRet    := .f.
Local cQuery  := "SELECT COUNT(*) AS COUNT FROM ZZE010 WHERE ZZE_OP <> ' ' AND D_E_L_E_T_ <> '*' AND ZZE_NUM = '"+cNumero+"' "
Local _cAlias := GetNextAlias()

	//Faz contagem de quantos registros geraram OP
	DbUseArea( .T., "TOPCONN", TcGenQry( Nil, Nil, cQuery ), _cAlias , .F., .F. )

	DBSelectArea(_cAlias)
	(_cAlias)->(DBGotop())

	lRet := (_cAlias)->COUNT == 0

	(_cAlias)->(DbCloseArea())

	if !lRet
		MsgAlert("Este NEST gerou Ops e não pode ser excluído!","A T E N Ç Ã O")
	endif

Return lRet


//Geração da Ordem de Producao
Static Function xGeraOP(_cNumOP,_cItemOP,_cSequen,_dDataI,nRecno)

Local aColsC2 :={}
Local aAreaZZE  := ZZE->( GetArea() )

Private lMsErroAuto := .F.

DBSelectArea("ZZE")
ZZE->(DBGotop())
ZZE->(DBGOTO(nRecno))

_cProdut := ZZE->ZZE_PRODUT
_nQuant  := ZZE->ZZE_QUANT
_nPesoIt := ZZE->ZZE_PESOIT

	//Atualiza barra mensagem
	IncProc("OP " + _cNumOP + _cItemOP + _cSequen)

_cObs := "OP Corte - NUM:" + ALLTRIM(ZZD->ZZD_NUM) + " NEST:" + ALLTRIM(ZZD->ZZD_NEST)

DBSelectArea("SB1")
DBSetOrder(1)
SB1->(DBGotop())

SB1->(DBSeek(xFilial("SB1")+_cProdut))

aAdd(aColsC2,{"C2_NUM"		,_cNumOP			,NIL})
aAdd(aColsC2,{"C2_ITEM"		,_cItemOP			,NIL})
aAdd(aColsC2,{"C2_SEQUEN"	,_cSequen			,NIL})
aAdd(aColsC2,{"C2_QUANT"	,_nQuant			,NIL})
aAdd(aColsC2,{"C2_QUJE"		,0					,NIL})
aAdd(aColsC2,{"C2_PRODUTO"	,_cProdut			,NIL})
aAdd(aColsC2,{"C2_DATPRF"	,_dDataI			,NIL}) //DATA ENTREGA
aAdd(aColsC2,{"C2_DATPRI"	,_dDataI			,NIL}) //DATA INICIO PREVISTO
aAdd(aColsC2,{"C2_UM"		,SB1->B1_UM			,NIL})
aAdd(aColsC2,{"C2_OBS"		,_cObs				,NIL})
aAdd(aColsC2,{"C2_LOCAL"	,SB1->B1_LOCPAD		,NIL})
aAdd(aColsC2,{"C2_PRIOR"	,"500"				,NIL})
aAdd(aColsC2,{"C2_PROGRAM"	,"KLLA650"			,NIL})
aAdd(aColsC2,{"AUTEXPLODE"  ,"S"				,NIL})

MSExecAuto({|x,y| mata650(x,y)},aColsC2,3) //Inclusao
If lMsErroAuto
	RollBackSX8()
	MostraErro()
	MsgAlert("Erro na Inclusão da OP número - "+_cNumOP+" para o produto - "+_cProdut)
Else

	IF EMPTY(ZZE->ZZE_OP)
		Reclock("ZZE",.f.)
			ZZE->ZZE_OP := _cNumOP //Grava só o NUMERO da OP - sem ITEM e sem SEQ
		MsUnLock()
	ENDIF

Endif

RestArea(aAreaZZE)

Return


//Funcão para validacao de Data de Entrega
User Function K650VLDD()

Local lRet := .t.

	IF M->ZZE_DTENTR < dDataBase
		MsgAlert("Datas do passado não são admitidas.","A T E N Ç Ã O")
		Return .f.
	ENDIF

Return lRet


//Função que retorna array com datas de inicio:
Static Function xCargaDt(nRecno)

Local aRet := {}

	IF !EMPTY(M->ZZD_DTINI1)
		aadd(aRet,M->ZZD_DTINI1)
	ENDIF

	IF !EMPTY(M->ZZD_DTINI2)
		aadd(aRet,M->ZZD_DTINI2)
	ENDIF

	IF !EMPTY(M->ZZD_DTINI3)
		aadd(aRet,M->ZZD_DTINI3)
	ENDIF

	IF !EMPTY(M->ZZD_DTINI4)
		aadd(aRet,M->ZZD_DTINI4)
	ENDIF

	IF !EMPTY(M->ZZD_DTINI5)
		aadd(aRet,M->ZZD_DTINI5)
	ENDIF

	IF !EMPTY(M->ZZD_DTINI6)
		aadd(aRet,M->ZZD_DTINI6)
	ENDIF

Return aRet
