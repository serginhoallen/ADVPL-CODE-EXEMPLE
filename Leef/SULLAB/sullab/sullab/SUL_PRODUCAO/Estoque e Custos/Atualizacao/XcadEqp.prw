#INCLUDE "protheus.ch"

//+--------------------------------------------------------------------+
//| Descr. | Cadastro de Consumiveis Utilizando MODELO3() com 2tabelas |
//|        | SZA Cabecalho contendo Registro (codigo unico) e Cod.Eqp  |
//|        | SZ6 Itens consumiveis do Equipamento                      |
//+--------------------------------------------------------------------+

User Function XcadEqp()
	Private cCadastro      := "Consumiveis"
	Private aRotina      := {}
	Private cDelFunc      := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
	Private cAlias        := "SZA"
	//Private aCols		:= {}
	//Private aHeader		:= {}
	//Private cLinOk
	//Private cTudOk
	//Private nOpcE
	//Private nOpcG
	//Private cFieldOk
	Private _nPosCon,_nPosItem,_nPosDel  

	AADD(aRotina,{ "Pesquisa"	,"AxPesqui"     ,0,1})
	AADD(aRotina,{ "Visual" 	,"U_Mod3All"    ,0,2})
	AADD(aRotina,{ "Inclui" 	,"U_Mod3All"    ,0,3})
	AADD(aRotina,{ "Altera"    ,"U_Mod3All"    ,0,4})
	AADD(aRotina,{ "Exclui"    ,"U_Mod3All"    ,0,5})
	AADD(aRotina,{ "Copiar"    ,"U_Mod3All"    ,0,6})

	//aRotina   := { { "Pesquisar"    ,"AxPesqui" , 0, 1},;
	//                 { "Visualizar"   ,'ExecBlock("FASBVIS",.F.,.F.)' , 0, 2},;
	//                 { "Incluir"      ,"u_selten05" , 0, 3}}
	////               { "Alterar"      ,'ExecBlock("FASBALT",.F.,.F.)' , 0, 4},;
	////               { "Excluir"      ,'ExecBlock("FASBEXC",.F.,.F.)' , 0, 5} }  



	dbSelectArea(cAlias)
	dbSetOrder(1)
	mBrowse( 6,1,22,75,cAlias)

Return


User Function Mod3All(cAlias,nReg,nOpcx)
	Local cTitulo := "Cadastro de Consumiveis de Equipamentos"
	Local cAliasE := "SZA"
	Local cAliasG := "SZ6"
	Local cLinOk := "AllwaysTrue()"
	Local cTudOk := "AllwaysTrue()"
	Local cFieldOk:= "AllwaysTrue()"
	Local aButtons :={}        
	// Local nOpcE
	// Local nOpcG
	Local aCposE := {}
	Local nUsado := 0 
	Local nX := 0

	Local _cSX3 	:= GetNextAlias()
	// MsgStop("PAssou no MOD3all com nOpcx = " + str(nOpcx,1))

	//+--------------------------------------------------------------+//| Opcoes de acesso para a Modelo 3 |//+--------------------------------------------------------------+
	// Aadd(aButtons, {"FCopSZA", {|| U_FCopSZA()}, "Copiar...", "Copiar" , {|| .T.}} )
	// aAdd(aButtons, {"FORM", {||M->ZBL_SEUCAMPO := U_JPPORT3A()}, "Peso 2", "Peso 2"})
	cOpcao := "INCLUIR"
	Do Case
		Case nOpcx == 3  ; nOpcE := 3 ; nOpcG := 3 ; cOpcao:="INCLUIR"
		Case nOpcx == 4  ; nOpcE := 4 ; nOpcG := 4 ; cOpcao:="ALTERAR" 
		Case nOpcx == 2  ; nOpcE := 2 ; nOpcG := 2 ; cOpcao:="VISUALIZAR"
		Case nOpcx == 5  ; nOpcE := 5 ; nOpcG := 5 ; cOpcao:="EXCLUIR"
		Case nOpcx == 6  ; nOpcE := 3 ; nOpcG := 3 ; cOpcao:="COPIAR"
	EndCase
	DbSelectArea("SZA")
	DbSetOrder(1)
	SZA->ZA_NUMERO
	if nOpcx == 3
		DbGotop()
	endif
	//+--------------------------------------------------------------+//| Cria variaveis M->????? da Enchoice |//+--------------------------------------------------------------+
	RegToMemory("SZA",(nOpcx==3))    
	if nOpcx==6
		M->ZA_NUMERO:=GETSXENUM("SZA","ZA_NUMERO")                                                                                                    
	endif
	aHeader:={}
	aCols:= {}

	/* dbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SZ6"))
	While SX3->(!Eof()).And.(SX3->x3_arquivo=="SZ6")
	If Alltrim(SX3->x3_campo)=="Z6_NUMERO"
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
	End */

	OpenSXs(Nil,Nil,Nil,Nil,cEmpAnt,_cSX3,"SX3",Nil,.F.)
	lOpen := Select(_cSX3) > 0
	If (lOpen)
		dbSelectArea(_cSX3)
		(_cSX3)->(dbSetOrder(1)) 
		(_cSX3)->(dbSeek("SZ6"))
		While ( !(_cSX3)->(Eof()) .And. &("(_cSX3)->X3_ARQUIVO") == "SZ6" )
			If Alltrim(&("(_cSX3)->x3_campo"))=="Z6_NUMERO"
				(_cSX3)->(DBSkip())
				Loop
			Endif
			If X3USO(&("(_cSX3)->x3_usado")).And. cNivel>= &("(_cSX3)->x3_nivel")
				nUsado := nUsado+1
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
	Elseif nOpcx == 4 .or. nOpcx == 5 .or. nOpcx == 2 .or. nOpcx == 6  
		aCols:={}
		dbSelectArea("SZ6")
		SZ6->(dbSetOrder(1))
		SZ6->(dbSeek(xFilial()+SZA->ZA_NUMERO))
		While SZ6->(!eof()) .and. xFilial() == SZ6->Z6_FILIAL .And. ;
		SZ6->Z6_NUMERO == SZA->ZA_NUMERO
			AADD(aCols,Array(nUsado+1))
			For nX:=1 to nUsado
				If Upper(AllTrim(aHeader[nX,10])) != "V" // Campo Real
					aCols[Len(aCols),nX]:=FieldGet(FieldPos(aHeader[nX,2]))
				Else // Campo Virtual
					cCpo := AllTrim(Upper(aHeader[nX,2]))
					if cCpo == "Z6_CONDES"
						aCols[Len(aCols),nX] := GetAdvFVal("SB1","B1_DESC",xFilial("SB1")+SZ6->Z6_CODCON,1,"DESCRICAO NAO ENCONTRADA!!")
					else
						aCols[Len(aCols),nX] := CriaVar(aHeader[nX,2])
					Endif
				Endif
			Next 
			aCols[Len(aCols),nUsado+1]:=.F.
			SZ6->(dbSkip())

		End
	Endif
	_nPosCon  := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="Z6_CODCON" })
	_nPosItem := aScan(aHeader,{|x| AllTrim(Upper(x[2]))=="Z6_ITEM" })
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
			IF nOpcx==3 .or. nOpcx==6 .or. nOpcx==4
				// TESTA SE JA TEM O EQUIPAMENTO NA BASE
				IF nOpcx==3 .or. nOpcx==6 
					dbSelectArea("SZA")
					dbSetOrder(2)  // INDICE FILIAS+COD_EQP
					If dbSeek(xFilial()+M->ZA_CODEQP)
						MsgStop("Equipamento " + M->ZA_CODEQP + " já Tem consumiveis lançado! ") 
						Return 
					endif
					// TESTA SE JA TEM O EQUIPAMENTO NA BASE
				endif
				SLBGRAVA(nOpcx)
			ELSEIF nOpcx == 5
				SLBEXCLUI()    
			ENDIF
		else  
			if nOpcx==3 .or. nOpcx==4 .or. nOpcx==6
				RollbackSx8()
			endif     
		Endif
	Endif
Return 


Static Function SLBGRAVA(nOpcx)
	Local nIt := 0
	dbSelectArea("SZA")
	if nOpcx==3 .or. nOpcx==6
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao do Cabecalho - SZA  INCLUSAO                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// if nOpcx==6
		//    M->ZA_NUMERO:=GETSXENUM("SZA","ZA_NUMERO")                                                                                                    
		//endif
		RecLock("SZA",.T.)
		SZA->ZA_FILIAL := xFilial()
		SZA->ZA_NUMERO := M->ZA_NUMERO
		SZA->ZA_CODEQP := M->ZA_CODEQP
		MsUnLock()
		ConfirmSx8(.T.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao dos itens - SZ6 INCLUSAO                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nIt := 1 To Len(aCols)
			If !aCols[nIt,_nPosDel]
				dbSelectArea("SZ6")
				dbSetOrder(1)
				RecLock("SZ6",.T.)
				SZ6->Z6_FILIAL := xFilial()
				SZ6->Z6_NUMERO := M->ZA_NUMERO
				SZ6->Z6_CODEQP := M->ZA_CODEQP
				SZ6->Z6_ITEM   := aCols[nIt,_nPosItem]
				SZ6->Z6_CODCON := aCols[nIt,_nPosCon]
				MsUnLock()
			Endif
		Next nIt
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravacao dos itens - SZ6  - ALTERACAO                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nIt := 1 To Len(aCols)
			If !aCols[nIt,_nPosDel]
				dbSelectArea("SZ6")
				SZ6->(dbSetOrder(3))
				If SZ6->(!dbSeek(xFilial()+M->ZA_NUMERO+aCols[nIt,_nPosItem]))
					RecLock("SZ6",.T.)
					SZ6->Z6_FILIAL := xFilial()
					SZ6->Z6_NUMERO := M->ZA_NUMERO
					SZ6->Z6_CODEQP := M->ZA_CODEQP
					SZ6->Z6_ITEM   := aCols[nIt,_nPosItem]
					SZ6->Z6_CODCON := aCols[nIt,_nPosCon]
					MsUnLock()
				Else
					RecLock("SZ6",.F.)
					SZ6->Z6_CODCON := aCols[nIt,_nPosCon]
					MsUnLock()
				Endif
			Else
				dbSelectArea("SZ6")
				SZ6->(dbSetOrder(3))
				If SZ6->(dbSeek(xFilial()+M->ZA_NUMERO+aCols[nIt,_nPosItem]))
					RecLock("SZ6",.F.)
					dbDelete()
					MsUnLock()
					//dbSelectArea("SX2")
					//SX2->(dbSeek("SZ6"))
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
		dbSelectArea("SZ6")
		SZ6->(dbSetOrder(1))
		SZ6->(dbSeek(xFilial("SZ6")+SZA->ZA_NUMERO))
		While SZ6->(!EOF()) .And. xFilial("SZ6") == SZ6->Z6_FILIAL .And. SZ6->Z6_NUMERO == SZA->ZA_NUMERO
			RecLock("SZ6",.F.)
			SZ6->Z6_ITEM := StrZero(nNumIt,3)
			nNumIt       := nNumIt + 1
			MsUnLock()
			SZ6->(dbSkip())
		EndDo
	endif
	dbSelectArea("SZA")
Return

Static Function SLBEXCLUI
	Local _nIt := 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui os itens                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For _nIt := 1 To Len(aCols)
		dbSelectArea("SZ6")
		dbSetOrder(4)
		If dbSeek(xFilial()+M->ZA_NUMERO+aCols[_nIt,_nPosCon])
			RecLock("SZ6",.F.)
			dbDelete()
			MsUnLock()
			//dbSelectArea("SX2")
			//dbSeek("SZ6")
			//RecLock("SX2",.F.)
			//SX2->X2_DELET := SX2->X2_DELET + 1
			//MsUnLock()
		Endif
	Next _nIt
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui o cabecalho                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SZA")
	dbSetOrder(1)
	If dbSeek(xFilial()+M->ZA_NUMERO)
		RecLock("SZA",.F.)
		dbDelete()
		MsUnLock()
		//dbSelectArea("SX2")
		//dbSeek("SZA")
		//RecLock("SX2",.F.)
		//SX2->X2_DELET := SX2->X2_DELET + 1
		//MsUnLock()
	Endif
return


//Função padrão de inclusão de dados em tela
//  AADD(aRotina,{ "Copiar"    ,"U_FCopSZA()",0,6})


User Function FCopSZA()

	AxInclui("SZA",SZA->(Recno()), 3,, "U_IniCSZA",,,.F.,,,,,,.T.,,,,,)

Return Nil

//Função para carregamento dos campos em variáveis de memória
User Function IniCSZA()

	Local bCampo 	:= { |nCPO| Field(nCPO) }
	Local nCountCpo	:= 0

	//Abre a Tabela de Cadastro de Consumiveis
	DbSelectArea("SZA")

	//Executa o laço de todos os campos da Tabela Consumiveis(SZA)
	For nCountCpo := 1 TO SZA->(FCount())

		If (AllTrim(FieldName( nCountCpo )) <> "ZA_NUMERO")

			//Inputa o valor do campo posicionado, na variável de memória
			M->&(EVAL(bCampo, nCountCpo)) := FieldGet(nCountCpo)

		EndIf

	Next nCountCpo

Return Nil



