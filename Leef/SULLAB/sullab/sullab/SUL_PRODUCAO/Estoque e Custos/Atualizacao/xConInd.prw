#INCLUDE "protheus.ch"
//+--------------------------------------------------------------------+
//| Descr. | Cadastro de Consumiveis Utilizando MODELO3() com 2tabelas |
//|        | SZB Cabecalho contendo Registro (codigo unico) e Cod.Eqp  |
//|        | SZ7 Itens consumiveis do Equipamento                      |
//+--------------------------------------------------------------------+

User Function xConInd()
	Private cCadastro      := "Consumo Indireto - Clientes "
	Private aRotina      := {}
	Private cDelFunc      := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
	Private cAlias           := "SZB"
	Private aCols		:= {}
	Private aHeader		:= {}
	Private cLinOk
	Private cTudOk
	Private nOpcE
	Private nOpcG
	Private cFieldOk
	Private _nPosCon,_nPosItem,_nPosDel  
	AADD(aRotina,{ "Pesquisa"	,"AxPesqui"     ,0,1})
	AADD(aRotina,{ "Visual" 	,"U_MD3_CI"    ,0,2})
	AADD(aRotina,{ "Inclui" 	,"U_MD3_CI"    ,0,3})
	AADD(aRotina,{ "Altera"    ,"U_MD3_CI"    ,0,4})
	AADD(aRotina,{ "Exclui"    ,"U_MD3_CI"    ,0,5})
	dbSelectArea(cAlias)
	dbSetOrder(1)
	mBrowse( 6,1,22,75,cAlias)
Return

User Function MD3_CI(cAlias,nReg,nOpcx)
	Local cTitulo := "Cadastro de Clientes de Consumo Indireto"
	Local cAliasE := "SZB"
	Local cAliasG := "SZ7"
	Local cLinOk := "AllwaysTrue()"
	Local cTudOk := "AllwaysTrue()"
	Local cFieldOk:= "AllwaysTrue()"
	Local nOpcE
	Local nOpcG
	Local aCposE := {}
	Local nUsado := 0 
	Local nX := 0

	Local _cSX3 	:= GetNextAlias()

	//+--------------------------------------------------------------+//| Opcoes de acesso para a Modelo 3 |//+--------------------------------------------------------------+
	cOpcao := "INCLUIR"
	Do Case
		Case nOpcx == 3  ; nOpcE := 3 ; nOpcG := 3 ; cOpcao:="INCLUIR"
		Case nOpcx == 4  ; nOpcE := 4 ; nOpcG := 4 ; cOpcao:="ALTERAR" 
		Case nOpcx == 2  ; nOpcE := 2 ; nOpcG := 2 ; cOpcao:="VISUALIZAR"
		Case nOpcx == 5  ; nOpcE := 5 ; nOpcG := 5 ; cOpcao:="EXCLUIR"
	EndCase
	DbSelectArea("SZB")
	DbSetOrder(1)
	if nOpcx == 3
		DbGotop()
	endif
	//+--------------------------------------------------------------+//| Cria variaveis M->????? da Enchoice |//+--------------------------------------------------------------+
	RegToMemory("SZB",(nOpcx==3))    
	aHeader:={}
	aCols:= {}


	/*dbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SZ7"))
	While SX3->(!Eof()).And.(SX3->x3_arquivo=="SZ7")
	If Alltrim(SX3->x3_campo)=="Z7_NUMERO"
	SX3->(dbSkip())
	Loop
	Endif
	If X3USO(SX3->x3_usado).And.cNivel>=SX3->x3_nivel
	nUsado:=nUsado+1
	Aadd(aHeader,{ TRIM(SX3->x3_titulo), SX3->x3_campo, SX3->x3_picture,;
	SX3->x3_tamanho, SX3->x3_decimal,"AllwaysTrue()",;
	SX3->x3_usado, SX3->x3_tipo, SX3->x3_arquivo, SX3->x3_context } )
	Endif
	SX3->(dbSkip())
	End*/

	//SX3
	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
	lOpen := Select(_cSX3) > 0
	If (lOpen)
		dbSelectArea(_cSX3)
		(_cSX3)->(dbSetOrder(1)) 
		(_cSX3)->(dbSeek("SZ7"))
		While ( !(_cSX3)->(Eof()) .And. &("(_cSX3)->X3_ARQUIVO") == "SZ7" )
			If Alltrim(&("(_cSX3)->x3_campo"))=="Z7_NUMERO"
				(_cSX3)->(dbSkip())
				Loop
			Endif
			If X3USO(&("(_cSX3)->x3_usado")).And.cNivel >= &("(_cSX3)->x3_nivel")
				nUsado:=nUsado+1
				Aadd(aHeader,{ TRIM(&("(_cSX3)->x3_titulo")), &("(_cSX3)->x3_campo"), &("(_cSX3)->x3_picture"),;
				&("(_cSX3)->x3_tamanho"), &("(_cSX3)->x3_decimal"),"AllwaysTrue()",;
				&("(_cSX3)->x3_usado"), &("(_cSX3)->x3_tipo"), &("(_cSX3)->x3_arquivo"), &("(_cSX3)->x3_context") } )
			Endif

			(_cSX3)->(DBSkip())
		EndDo
	Endif
	(_cSX3)->(dbCloseArea())


	If nOpcx==3 // Incluir   
		AADD(aCols,Array(nUsado+1))
		aCols[1,nUsado+1]:=.F.
		For nX:=1 to nUsado
			aCols[1,nX]:=CriaVar(aHeader[nX,2])
		Next
	Elseif nOpcx == 4 .or. nOpcx == 5 
		aCols:={}
		dbSelectArea("SZ7")
		SZ7->(dbSetOrder(1))
		SZ7->(dbSeek(xFilial()+SZB->ZB_NUMERO))
		While SZ7->(!eof()) .and. xFilial() == SZ7->Z7_FILIAL .And. ;
		SZ7->Z7_NUMERO == SZB->ZB_NUMERO
			AADD(aCols,Array(nUsado+1))
			For nX:=1 to nUsado
				If Upper(AllTrim(aHeader[nX,10])) != "V" // Campo Real
					aCols[Len(aCols),nX]:=FieldGet(FieldPos(aHeader[nX,2]))
				Else // Campo Virtual
					cCpo := AllTrim(Upper(aHeader[nX,2]))
					if cCpo == "Z7_NOMCLI"
						aCols[Len(aCols),nX] := GetAdvFVal("SA1","A1_NOME",xFilial("SA1")+SZ7->Z7_CODCLI,1,"DESCRICAO NAO ENCONTRADA!!")
					else
						aCols[Len(aCols),nX] := CriaVar(aHeader[nX,2])
					Endif
				Endif
			Next 
			aCols[Len(aCols),nUsado+1]:=.F.
			SZ7->(dbSkip())
		End
	Endif
	_nPosCon  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="Z7_CLIENTE" })
	_nPosItem := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="Z7_ITEM" })
	_nPosDel  := Len(aHeader) + 1
	If Len(aCols)>0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa a Modelo 3                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCposE := {}
		//      if nOpcx == 4
		//         lRetMod3 := Modelo3(cTitulo, cAliasE, cAliasG, aCposE, cLinOk, cTudOk, nOpcE, nOpcG,cFieldOk)
		//      else
		lRetMod3 := Modelo3(cTitulo, cAliasE, cAliasG, aCposE , cLinOk, cTudOk, nOpcE, nOpcG,cFieldOk,.T.)
		//      endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executar processamento                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRetMod3
			IF nOpcx==3
				SLBGRAVA(.T.)
			ELSEIF nOpcx==4
				SLBGRAVA(.F.)
			ELSEIF nOpcx == 5
				SLBEXCLUI()    
			ENDIF
		else  
			if nOpcx==3 .or. nOpcx==4
				RollbackSx8()
			endif     
		Endif
	Endif
Return 


Static Function SLBGRAVA(lNovo)
	Local nIt := 0
	dbSelectArea("SZB")
	if lNovo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao do Cabecalho - SZB  INCLUSAO                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SZB",.T.)
		SZB->ZB_FILIAL := xFilial()
		SZB->ZB_NUMERO := M->ZB_NUMERO
		SZB->ZB_CODCLI := M->ZB_CODCLI
		MsUnLock()
		ConfirmSx8()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao dos itens - SZ7 INCLUSAO                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nIt := 1 To Len(aCols)
			If !aCols[nIt,_nPosDel]
				dbSelectArea("SZ7")
				dbSetOrder(1)
				RecLock("SZ7",.T.)
				SZ7->Z7_FILIAL  := xFilial()
				SZ7->Z7_NUMERO  := M->ZB_NUMERO
				SZ7->Z7_CODCLI  := M->ZB_CODCLI
				SZ7->Z7_ITEM    := aCols[nIt,_nPosItem]
				SZ7->Z7_CLIENTE := aCols[nIt,_nPosCon]
				MsUnLock()
			Endif
		Next nIt
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao dos itens - SZ7  - ALTERACAO                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nIt := 1 To Len(aCols)
			If !aCols[nIt,_nPosDel]
				dbSelectArea("SZ7")
				SZ7->(dbSetOrder(3))
				If SZ7->(!dbSeek(xFilial()+M->ZB_NUMERO+aCols[nIt,_nPosItem]))
					RecLock("SZ7",.T.)
					SZ7->Z7_FILIAL  := xFilial()
					SZ7->Z7_NUMERO  := M->ZB_NUMERO
					SZ7->Z7_CODCLI  := M->ZB_CODCLI
					SZ7->Z7_ITEM    := aCols[nIt,_nPosItem]
					SZ7->Z7_CLIENTE := aCols[nIt,_nPosCon]
					MsUnLock()
				Else
					RecLock("SZ7",.F.)
					SZ7->Z7_CLIENTE := aCols[nIt,_nPosCon]
					MsUnLock()
				Endif
			Else
				dbSelectArea("SZ7")
				SZ7->(dbSetOrder(3))
				If SZ7->(dbSeek(xFilial()+M->ZB_NUMERO+aCols[nIt,_nPosItem]))
					RecLock("SZ7",.F.)
					dbDelete()
					MsUnLock()
					//dbSelectArea("SX2")
					//SX2->(dbSeek("SZ7"))
					//RecLock("SX2",.F.)
					//SX2->X2_DELET := SX2->X2_DELET + 1
					//MsUnLock()
				Endif
			Endif
		Next nIt
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Renumera os itens do cadastro                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nNumIt := 1
		dbSelectArea("SZ7")
		SZ7->(dbSetOrder(1))
		SZ7->(dbSeek(xFilial("SZ7")+SZB->ZB_NUMERO))
		While SZ7->(!EOF()) .And. xFilial("SZ7") == SZ7->Z7_FILIAL .And. SZ7->Z7_NUMERO == SZB->ZB_NUMERO
			RecLock("SZ7",.F.)
			SZ7->Z7_ITEM := StrZero(nNumIt,2)
			nNumIt       := nNumIt + 1
			MsUnLock()
			SZ7->(dbSkip())
		EndDo
	endif
	dbSelectArea("SZB")
Return

Static Function SLBEXCLUI
	Local _nIt := 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui os itens                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For _nIt := 1 To Len(aCols)
		dbSelectArea("SZ7")
		dbSetOrder(4)
		If dbSeek(xFilial()+M->ZB_NUMERO+aCols[_nIt,_nPosCon])
			RecLock("SZ7",.F.)
			dbDelete()
			MsUnLock()
			//dbSelectArea("SX2")
			//dbSeek("SZ7")
			//RecLock("SX2",.F.)
			//SX2->X2_DELET := SX2->X2_DELET + 1
			//MsUnLock()
		Endif
	Next _nIt
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui o cabecalho                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SZB")
	dbSetOrder(1)
	If dbSeek(xFilial()+M->ZB_NUMERO)
		RecLock("SZB",.F.)
		dbDelete()
		MsUnLock()
		//dbSelectArea("SX2")
		//dbSeek("SZB")
		//RecLock("SX2",.F.)
		//SX2->X2_DELET := SX2->X2_DELET + 1
		//MsUnLock()
	Endif
return