#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#INCLUDE "MSOLE.CH" 
#INCLUDE "FATR600.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FATR600     ³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de documentos via integracao com WORD.				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum					 									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FATR600()

Local aArea			:= GetArea()						//Guarda area atual
Local cPais			:= Criavar("AG4_PAIS")				//Pais selecionado
Local cIdioma		:= Criavar("AG4_IDIOMA")			//Idiona selecionado
Local cCodigo		:= SPACE(len(AG1->AG1_CODIGO))		//Codigo do modelo selecionado
Local aComponente	:= {}								//Array para os componentes do modelo selecionado
Local oObrigat 											//Objeto utilizado no Tree  (Obrigatorio)
Local oOpcSelec   										//Objeto utilizado no Tree  (Opcional Selecionado)
Local oOpcNSelec 										//Objeto utilizado no Tree  (Opcional nao selecionado)
Local oTree												//Objeto para o Tree do aComponentes

Define MSDialog oDlg Title STR0001 From 000,000 To 425,450 Of oMainWnd Pixel //"Impressão de Modelo - Integração com Word"

@ 07,015  	Say STR0008 PIXEL //"Pais"
@ 06,040  	MSGET cPais	Picture "@!" F3 "SYA" Valid ExistCpo( "SYA", cPais ) When(IIF(Empty(Alltrim(cPais)),.T.,.F.)) PIXEL

@ 07,072    Say STR0009 pixel //"Idioma"
@ 06,090  	MSGET cIdioma Picture "@!" F3 "F8" Valid ExistCpo( "SX5","F8" + cIdioma ) When(IIF(Empty(Alltrim(cIdioma)),.T.,.F.)) PIXEL

@ 21,015  	SAY STR0003		PIXEL //"Modelo"
@ 19,040  	MSGET cCodigo	Picture "@!" F3 "AG1MOD"  Valid (ExistCpo("AG1",M->cCodigo,1) .AND. MsgRun(STR0004,STR0016,{||R600Tree(cCodigo,@aComponente,cPais,cIdioma,oTree)})) When(IIF(Empty(Alltrim(cCodigo)),.T.,.F.)) PIXEL //"Carregando modelo ..."
@ 19,070   	MSGET Posicione("AG1", 01, xFilial("AG1")+cCodigo, "AG1_DESCRI") When .F.  Size 135,10 PIXEL

///--- tree
oTree := DbTree():New(060,015,190,210,oDlg,{||R600MudaStatus(aComponente,@oTree:GetCargo(),oTree),oTree:Refresh()},,.T.,.F.)

///--- legenda
oObrigat 	:= TBitmap():New(003,002,008,008,"br_vermelho",,.F.,oDlg)
@ 42,026 	SAY STR0005		PIXEL //"Item Obrigatorio"

oOpcSelec	:= TBitmap():New(003,009,008,008,"br_azul",,.F.,oDlg)
@ 42,082  	SAY STR0006		PIXEL //"Opcional Selecionado"

oOpcNSelec 	:= TBitmap():New(003,017,008,008,"br_cinza",,.F.,oDlg)
@ 42,148  	SAY STR0007	PIXEL //"Opcional nao selecinado"

///--- botoes
DEFINE SBUTTON oBtnV1 FROM 195,140 TYPE 1 ENABLE OF oDlg ACTION (R600Impressao(aComponente,cIdioma,cCodigo),oDlg:End(),RestArea(aArea))
DEFINE SBUTTON oBtnV2 FROM 195,180 TYPE 2 ENABLE OF oDlg ACTION (RestArea(aArea),oDlg:End())

Activate MSDialog oDlg Centered

RestaRea( aArea )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R600Tree    ³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta TREE contento a estrutura de impressa do modelo		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodigo	   - Modelo selecionado				 				³±±
±±³			 ³ aComponente - Array contendo os componentes da proposta		³±±
±±³			 ³ cPais	   - Pais informado				 					³±±
±±³			 ³ cIdioma     - Idiona informado								³±±
±±³			 ³ oTree	   - Objeto contento o Tree							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R600Tree(cCodigo,aComponente,cPais,cIdioma,oTree)

Local nItemArray	:= 0
Local cProcessa		:= "2"

aComponente:={}

If 	Empty(cCodigo) .or. Empty(cPais) .or. Empty(cIdioma)
	Return (.T.)
Endif

oTree:Reset() 			//Limpar a tree
oTree:BeginUpdate() 	//Iniciar Inclusao de itens

oTree:AddTree(PADR(STR0001,TAMSX3("AG3_DESCRI")[1]),.T.,"MENUDOWN","MENURIGHT",,,"!") //"Impressão de Proposta Comercial"

DbSelectArea("AG2")
DbSetOrder(1)
MsSeek(xFilial("AG2")+cCodigo)

cComp  	:=	AG2->AG2_COMPPR //Componente Capitulo
cCompAs	:=  AG2->AG2_COMPAS //Componente Item

DbSelectArea("AG3")
DbSetOrder(1)
MsSeek(xFilial("AG3")+AG2->AG2_COMPPR)

cCompPrDs 	:=AG3->AG3_DESCRI// Descricao do componente capitulo

MsSeek(xFilial("AG3")+AG2->AG2_COMPAS)

cCompAsDs 	:=  AG3->AG3_DESCRI //Descricao do componente item

DbSelectArea("AG4")
DbSetorder(2)

If 	MsSeek(xFilial("AG4")+cCompAs+cPais+cIdioma)
	cRotina 	:=  AG4->AG4_FUNCAO //Rotina que ira realizar a integracao com word
	cAtualiza	:=  AG4->AG4_ATUALI //Se atualiza o documento via web
Else
	oTree:EndTree()
	oTree:EndUpdate()
	Return .F.
Endif

If 	Empty(AG4->AG4_VLDCOM)
	cProcessa:=AG2->AG2_OBRIGA
Else 
	cProcessa:=&(AllTrim(AG4->AG4_VLDCOM))
Endif

If 	cProcessa <> "3"

	nItemArray:=1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estrutura do aComponente:    ³
	//³------------------------------³
	//³01 Cod Capitulo               ³
	//³02 Nm Capitulo                ³
	//³03 Nm Componente              ³
	//³04 Obrigat                    ³
	//³05 DocWord                    ³
	//³06 cCargo                     ³
	//³07 Vai para o Dot?[.T./.F.]   ³
	//³08 Rotina que aciona macros   ³
	//³09 Quantidade Niveis do doc   ³
	//³10 Quantidade SubNiveis do doc³
	//³11 Incrementa Cap [1|2]       ³
	//³12 Atualiza o doc via web     ³
	//³13 Cod Componente associado   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aComponente,{cComp,cCompPrDs,cCompAsDs,cProcessa,alltrim(AG4->AG4_DOCWOR),chr(nItemArray+33),iif(cProcessa=="1",.T.,.F.),AllTrim(cRotina),AG4->AG4_NIVEL,AG4->AG4_SUBNIV,AG2->AG2_INCCAP,cAtualiza,cCompAs})
	
	///-> Alimenta 1.o item da Tree
	oTree:AddTree(aComponente[nItemArray][2],.T.,"MENUDOWN","MENURIGHT",,,"!")
	oTree:AddTreeItem(aComponente[nItemArray][3],,R600Status(aComponente,aComponente[nItemArray][6]),chr(nItemArray+33))
Endif

cComp   	:=	AG2->AG2_COMPPR

AG2->(DbSkip())

While cCodigo == AG2->AG2_COD .and. AG2->(!Eof())
	
	DbSelectArea("AG3")
	DbSetOrder(1)
	MsSeek(xFilial("AG3")+AG2->AG2_COMPPR)
	
	cCompPrDs 	:=AG3->AG3_DESCRI// Descricao do componente capitulo
	
	MsSeek(xFilial("AG3")+AG2->AG2_COMPAS)
	
	cCompAsDs 	:=  AG3->AG3_DESCRI //Descricao do componente item
	
	DbSelectArea("AG4")
	DbSetorder(2)
	
	If 	MsSeek(xFilial("AG4")+AG2->AG2_COMPAS+cPais+cIdioma)
		cRotina 	:=  AG4->AG4_FUNCAO //Rotina que ira realizar a integracao com word
		cAtualiza	:=  AG4->AG4_ATUALI //Se atualiza o documento via web
	Else
		oTree:EndTree()
		oTree:EndUpdate()
		//"Este modelo não está disponível para impressao nesse PAIS/IDIOMA. Tradução não encontrada para: "####"Atencao"
		MsgAlert(STR0012 + cCompAsDs, STR0002)
	Endif
	
	cCompPr		:=  AG2->AG2_COMPPR
	cCompAs		:=	AG2->AG2_COMPAS
	
	If 	Empty(AG4->AG4_VLDCOM)
		cProcessa:=AG2->AG2_OBRIGA
	Else 
		cProcessa:=&(AllTrim(AG4->AG4_VLDCOM))
	Endif

	If 	cProcessa <> "3"

		nItemArray++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura do aComponente:    ³
		//³------------------------------³
		//³01 Cod Capitulo               ³
		//³02 Nm Capitulo                ³
		//³03 Nm Componente              ³
		//³04 Obrigat                    ³
		//³05 DocWord                    ³
		//³06 cCargo                     ³
		//³07 Vai para o Dot?[.T./.F.]   ³
		//³08 Rotina que aciona macros   ³
		//³09 Quantidade Niveis do doc   ³
		//³10 Quantidade SubNiveis do doc³
		//³11 Incrementa Cap [1|2]       ³
		//³12 Atualiza o doc via web     ³
		//³13 Cod Componente associado   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
		//Adiciona cada Item do BD de modelo para o Array
		aadd(aComponente,{cCompPr,cCompPrDs,cCompAsDs,cProcessa,alltrim(AG4->AG4_DOCWOR),chr(nItemArray+33),iif(cProcessa=="1",.T.,.F.),AllTrim(cRotina),AG4->AG4_NIVEL,AG4->AG4_SUBNIV,AG2->AG2_INCCAP,cAtualiza,cCompAs})
		//Se o componente capitulo for diferente, encerra o capitulo atual da tree e abre um novo
		If 	cComp<> AG2->AG2_COMPPR
			If 	nItemArray > 1
				oTree:EndTree()
			Endif
			oTree:AddTree(aComponente[nItemArray][2],.T.,"MENUDOWN","MENURIGHT",,,"!")
		Endif
		
		// Adiciona Item no capitulo
		oTree:AddTreeItem(aComponente[nItemArray][3],,R600Status(aComponente,aComponente[nItemArray][6]),chr(nItemArray+33))
	Endif
	
	cComp := AG2->AG2_COMPPR
	AG2->(DbSkip())
	
Enddo

oTree:EndTree()
oTree:EndUpdate()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R600Tree    ³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Status do componente											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aComponente - Array contendo os componentes do modelo		³±±
±±³			 ³ oTree	   - Objeto contento o Tree							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R600Status(aComponente,cItens)

Local cRetorno	:= ""
Local nPos		:= Ascan(aComponente,{|x|x[6]==cItens})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do aComponente:    ³
//³------------------------------³
//³01 Cod Capitulo               ³
//³02 Nm Capitulo                ³
//³03 Nm Componente              ³
//³04 Obrigat                    ³
//³05 DocWord                    ³
//³06 cCargo                     ³
//³07 Vai para o Dot?[.T./.F.]   ³
//³08 Rotina que aciona macros   ³
//³09 Quantidade Niveis do doc   ³
//³10 Quantidade SubNiveis do doc³
//³11 Incrementa Cap [1|2]       ³
//³12 Atualiza o doc via web     ³
//³13 Cod Componente associado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cItens == "!" .or. cItens == " " .or. nPos == 0
	Return Iif (nFunc == 1,NIL,cRetorno)
ElseIf aComponente[nPos][4]=="1"
	Return ("br_vermelho") //-> Bitmap do Componente obrigatorio
ElseIf aComponente[nPos][4]=="2" .and. aComponente[nPos][7]== .F.
	Return("br_cinza")  //-> Bitmap do componente opcional não selecionado
ElseIf aComponente[nPos][4]=="2" .and. aComponente[nPos][7]== .T.
	Return ("br_azul")//-> Bitmap do componente opcional selecionado
Else
	//-> Se tiver alguma coisas diferente no BD, o bitmap sera de componente nao selecionado,
	//	porem nao conseguira selecionar o componente
	Return ("br_cinza") 
Endif

//Atualiza Tree
oTree:Refresh() 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R600MudaStatus³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Muda o status do componente.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aComponente - Array contendo os componentes do modelo		  ³±±
±±³			 ³ cItens	   - Item do Tree posicionando						  ³±±
±±³			 ³ oTree	   - Objeto contento o Tree							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R600MudaStatus(aComponente,cItens,oTree)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do aComponente:    ³
//³------------------------------³
//³01 Cod Capitulo               ³
//³02 Nm Capitulo                ³
//³03 Nm Componente              ³
//³04 Obrigat                    ³
//³05 DocWord                    ³
//³06 cCargo                     ³
//³07 Vai para o Dot?[.T./.F.]   ³
//³08 Rotina que aciona macros   ³
//³09 Quantidade Niveis do doc   ³
//³10 Quantidade SubNiveis do doc³
//³11 Incrementa Cap [1|2]       ³
//³12 Atualiza o doc via web     ³
//³13 Cod Componente associado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nPos:=Ascan(aComponente,{|x|x[6]==cItens})

If 	cItens == "!" .or. cItens == " "
	//-> Se for capitulo, ou houver dados errados no BD, não fara nada
	Return
ElseIf 	aComponente[nPos][4]=="1"
	//-> Se for item obrigatorio, chumbar que o componente ira para o Doc, mesmo que ja estaja marcado
	aComponente[nPos][7]:= .T.
ElseIf 	aComponente[nPos][7]== .F. .and. aComponente[nPos][4]=="2"
	//-> troca componente opcional de desmarcado para marcado
	aComponente[nPos][7]:= .T.
	//-> muda bitmap de desmarcado para marcado
	oTree:ChangeBMP("br_azul","br_azul")
	oTree:Refresh()
ElseIf aComponente[nPos][7]== .T. .and. aComponente[nPos][4]=="2"
	//-> troca componente opcional de marcado para desmarcado
	aComponente[nPos][7]:= .F.
	//-> muda bitmap de marcado para desmarcado
	oTree:ChangeBMP("br_cinza","br_cinza")
	oTree:Refresh()
Else
	//-> caso haja erro no cadastro, o componente nao ira para o dot e permanecera desmarcado
	aComponente[nPos][7]:= .F.
	oTree:ChangeBMP("br_cinza","br_cinza")
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R600Impressao ³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza a impressao do modelo (DOT) selecionado.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum					 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R600Impressao(aComponente,cIdioma,cCodigo)

Local aArea			:= GetArea()													//Aguarda area atual
Local hWord 		:= Nil															//Conexao com o Word
Local cPathOri		:= AllTrim(SuperGetMv("MV_PATWORD"))							//Diretorio que esta todos componentes ( c:\wordstd )
Local cPathFinal 	:= AllTrim(SuperGetMv("MV_PATTERM"))							//Diretorio que sera gravado o documento final ( c:\wordtmp )
Local cPathServer	:= Alltrim(SuperGetMv("MV_DOCAR"))								//Diretorio que estao os DOTS originais ("\Sigaadv\WORD\DOC_AR\")
Local cDotMacros	:= Alltrim(SuperGetMv("MV_NOMEDOT",,"MacroPadrao.DOT"))		//Documento WORD contendo todas as macro usadas na impressao do modelo
Local lFR600Val		:= ExistBlock("FR600VAL") 										//Ponto de entrada para validacao de usuario
Local lRet600Val	:= .T. 															//Trata o retorno do ponto de entrada

Private cNomeWord	:= STR0010														// Nome do arquivo Word gerado
                    
If	!File(cPathServer+cDotMacros)
	//"Modelo do WORD :"###"" usado na integração não encontrado no servidor. Impressão cancelada !"###"Atenção"
	MsgAlert(STR0013+cDotMacros+STR0014,STR0002) //""###"Atenção"
	Return NIL
Endif

If	lFR600Val
	//Passa por parametro o numero da proposta comercial
	lRet600Val := ExecBlock( "FR600VAL",.F.,.F.)	
	If 	ValType(lRet600Val) <> "L"
		lRet600Val := .T.
	EndIf
Endif

If	!lRet600Val 
	Return(.T.)	
Endif

//"Verificando documentos na estaçãoo..."###"Aguarde"
Processa({|| R600Dots(aComponente,cPathOri,cPathFinal,cPathServer,cDotMacros)},STR0015,STR0016,.F.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria link com o WORD ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWord := OLE_CreateLink("TMSOLEWORD97")

OLE_SetProperty(hWord,oleWdWindowState,"MAX" )
OLE_SetProperty(hWord,oleWdVisible,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reune componentes que farao parte do documento final ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R600IniDoc(@hWord,cPathOri,cDotMacros,aComponente)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Numera os capitulos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R600Numera(aComponente,hWord)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa os programas que alimentam as DOCVARIABLE e MACROS para tabelas. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R600Macros(aComponente,hWord)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os campos de DocVariable ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_UpDateFields(hWord)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva o documento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_SaveAsFile(hWord,cPathFinal+cNomeWord,,,.F.,oleWdFormatDocument)

MsgInfo(cNomeWord+STR0017+cPathFinal,STR0002) //" salva no diretório:"###"Atenção"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o link com o WORD³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWord := OLE_CloseLink()

RestArea(aArea) //Restaura a area

Return cPathFinal+cNomeWord+".doc"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R600IniDoc	³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Reune os componentes que farao parte do documento final		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ hWord 		- Conexao com WORD								  ³±±
±±³			 ³ cPathOri	   	- Diretorio que esta todos componentes			  ³±±
±±³			 ³ cDotMacros	- Documento WORD contendo todas as macro 		  ³±±
±±³			 ³ aComponente	- Array contendo os componentes do modelo		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R600IniDoc(hWord,cPathOri,cDotMacros,aComponente)

Local i
Local nComponente	:= 0
Local cCapitulo		:= " "

Ole_NewFile(hWord,cPathOri+cDotMacros)

Ole_SetDocumentVar(hWord,'cDiretorio',alltrim(cPathOri)) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do aComponente:    ³
//³------------------------------³
//³01 Cod Capitulo               ³
//³02 Nm Capitulo                ³
//³03 Nm Componente              ³
//³04 Obrigat                    ³
//³05 DocWord                    ³
//³06 cCargo                     ³
//³07 Vai para o Dot?[.T./.F.]   ³
//³08 Rotina que aciona macros   ³
//³09 Quantidade Niveis do doc   ³
//³10 Quantidade SubNiveis do doc³
//³11 Incrementa Cap [1|2]       ³
//³12 Atualiza o doc via web     ³
//³13 Cod Componente associado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For i := 1 To Len(aComponente)

	If	!Empty(alltrim(aComponente[i][5])) .and. aComponente[i][7]==.T.
		
		nComponente++
		OLE_SetDocumentVar(hWord,'cComponente'+alltrim(str(nComponente)),ALLTRIM(aComponente[i][5]))
		
		IF 	I==1
			OLE_SetDocumentVar(hWord,'nAltCap'+alltrim(str(nComponente)),"0")
		Else
			If 	aComponente[ i,1 ] != cCapitulo
				cCapitulo 	:= alltrim( aComponente[ i ,1 ] )
				OLE_SetDocumentVar(hWord,'nAltCap'+alltrim(str(nComponente)),"1")
			Else
				OLE_SetDocumentVar(hWord,'nAltCap'+alltrim(str(nComponente)),"0")
			EndIf
		Endif
		
	Endif
	
Next i

Ole_SetDocumentVar(hWord,'nComponente',alltrim(str(nComponente)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Macro para passar um array com nome dos dots ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_ExecuteMacro(hWord,"AlimentaArray")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Macro para juntar os componentes que irao para o documento final³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_ExecuteMacro(hWord,"Insere_Componente")

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R600Dots	 	³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a existencia dos DOTS na estacao de trabalho 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aComponente	- Array contendo os componentes do modelo		  ³±±
±±³			 ³ cPathOri	   	- Diretorio que esta todos componentes			  ³±±
±±³			 ³ cPathFinal	- Diretorio que sera gravado o modelo final 	  ³±±
±±³			 ³ cPathServer	- Diretorio que estao os DOTS originais			  ³±±
±±³			 ³ cDotMacros	- Documento WORD contendo todas as macro 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R600Dots(aComponente,cPathOri,cPathFinal,cPathServer,cDotMacros)

Local i
Local nPosLocal:=0
Local nPosServer:=0
nHandle := fCreate(cPathOri+"TESTE")

If nHandle <> -1 // Testa para ver se consegue ou nao criar o arquivo
	fClose(nHandle)
	fErase(cPathOri+"TESTE") // apaga o arquivo de teste de gravacao
Else
	If	MAKEDIR(cPathOri)!= 0
//		Aviso(STR0001,STR0026+cPathOri+STR0027,{"OK"}) //"Inconsistencia"###"Nao foi possivel criar diretorio "###".Finalizando ..."
		return nil
	EndIf
EndIf

nHandle := fCreate(cPathFinal+"TESTE")

If nHandle <> -1 // Testa para ver se consegue ou nao criar o arquivo
	fClose(nHandle)
	fErase(cPathFinal+"TESTE") // apaga o arquivo de teste de gravacao
Else
	If	MAKEDIR(cPathFinal)!= 0
//		Aviso(STR0001,STR0026+cPathFinal+STR0027,{"OK"}) //"Inconsistencia"###"Nao foi possivel criar diretorio "###".Finalizando ..."
		return nil
	EndIf
EndIf


//->Carrega os modelo de documento existentes no Server
aDocServer:=Directory(cPathServer+"*.DOT")
//->Carrega os modelo de documento existentes na maquina do usuario
aDocLocal:=Directory(cPathOri+"*.dot")

// Ordena os arrays de modelos de documentos por ordem de nome
aSort(aDocServer,,,{|x,y| UPPER(x[1]) < UPPER(y[1])})
aSort(aDocLocal,,, {|x,y| UPPER(x[1]) < UPPER(y[1])})

///-> Varre todos os componentes do modelo verificando se existe o modelo na maquina do usario
//	   e se os modelos estao iguais aos que estao no servidos,
//		exceto os que estiverem marcado no cadastro de componente(AG3) para nao atualizar.
ProcRegua(len(aComponente))

For i:=1 to len(aComponente)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Estrutura do aComponente:    ³
	//³------------------------------³
	//³01 Cod Capitulo               ³
	//³02 Nm Capitulo                ³
	//³03 Nm Componente              ³
	//³04 Obrigat                    ³
	//³05 DocWord                    ³
	//³06 cCargo                     ³
	//³07 Vai para o Dot?[.T./.F.]   ³
	//³08 Rotina que aciona macros   ³
	//³09 Quantidade Niveis do doc   ³
	//³10 Quantidade SubNiveis do doc³
	//³11 Incrementa Cap [1|2]       ³
	//³12 Atualiza o doc via web     ³
	//³13 Cod Componente associado   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	IncProc(aComponente[i][3])
	nPosLocal:=aScan(aDocLocal,{|x|alltrim(x[1])==Upper(alltrim(aComponente[i][5]))+".DOT"})
	nPosServer:=aScan(aDocServer,{|x|alltrim(x[1])==Upper(alltrim(aComponente[i][5]))+".DOT"})
	if nPosServer <=0
		MsgStop(Upper(alltrim(aComponente[i][5]))+".DOT"+ STR0011 ) //" não encontrado no servidor."
	Endif
	if aComponente[i][12] <> "2" .and. nPosLocal == 0 
		__CopyFile( cPathServer+alltrim(aComponente[i][5])+".DOT" , cPathOri+alltrim(aComponente[i][5])+".DOT" )
	Elseif aComponente[i][12] <> "2" .and. nPosServer > 0 .and. (aDocLocal[nPosLocal][2] != aDocServer[nPosServer][2].or. aDocLocal[nPosLocal][3] != aDocServer[nPosServer][3] .or. aDocLocal[nPosLocal][4] != aDocServer[nPosServer][4])
		__CopyFile( cPathServer+alltrim(aComponente[i][5])+".DOT" , cPathOri+alltrim(aComponente[i][5])+".DOT" )	
	Endif
Next

__CopyFile( cPathServer+cDotMacros , cPathOri+cDotMacros  ) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R600Numera	³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Numera os capitulos											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aComponente - Array contendo os componentes do modelo		  ³±±
±±³			 ³ hWord	   - Conexao com WORD								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R600Numera(aComponente,hWord)

Local nCapitulo	:= 0
Local nItem		:= 0
Local nSubitem	:= 0
Local cCapitulo	:= ""
Local nx1
Local nx2
Local nx3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do aComponente:    ³
//³------------------------------³
//³01 Cod Capitulo               ³
//³02 Nm Capitulo                ³
//³03 Nm Componente              ³
//³04 Obrigat                    ³
//³05 DocWord                    ³
//³06 cCargo                     ³
//³07 Vai para o Dot?[.T./.F.]   ³
//³08 Rotina que aciona macros   ³
//³09 Quantidade Niveis do doc   ³
//³10 Quantidade SubNiveis do doc³
//³11 Incrementa Cap [1|2]       ³
//³12 Atualiza o doc via web     ³
//³13 Cod Componente associado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nx1 := 1 to Len( aComponente )
	
	lMarcado 	:= acomponente[nx1,7]
	cIncrementa := alltrim( acomponente[nx1,11] )
	
	///--- verifica componente
	If !lMarcado
		Loop
	Endif
	
	///--- incrementa capitulo
	If 	aComponente[ nx1,1 ] != cCapitulo .and. cIncrementa == "1"
		nCapitulo 	++
		nItem		:= 0
		cCapitulo 	:= alltrim( aComponente[ nx1 ,1 ] )
	EndIf
	
	///--- atribui codigo componente
	cComponente	:= alltrim (aComponente[ nx1,13 ] )
	
	///--- criacao de variaveis -> P99 CAPITULO
	cVWordCap 	:= cComponente
	cConteudo	:= alltrim (str( nCapitulo ) )
	Ole_SetDocumentVar(hWord,cVWordCap,cConteudo+" - ")
	
	nCItem 		:= aComponente[ nx1 , 9 ]
	nCSubitem	:= aComponente[ nx1 , 10 ]
	
	///--- criacao de variaveis -> P99.9 ITEM
	For nx2 := 1 To nCItem
		
		nItem 		++
		cVWordItem	:= cComponente + '.' + alltrim (str( nx2 ) )
		cConteudo	:= alltrim( str( nCapitulo ) )+ '.' + alltrim( str( nItem ) )
		Ole_SetDocumentVar(hWord,cVWordItem,cConteudo+" - ")
		nSubItem	:= 0
		
		///--- criacao de variaveis -> P99.9 ITEM
		For nx3 := 1 To nCSubItem
			
			nSubItem 		++
			cVWordSubItem	:= cComponente + '.' + alltrim( str( nx2 ) ) + '.' + alltrim( str( nx3 ) )
			cConteudo		:= alltrim( str( nCapitulo ) ) + '.' + alltrim( str( nItem ) ) + '.' + alltrim( str( nSubitem ) )
			
			Ole_SetDocumentVar(hWord,cVWordSubItem,cConteudo+" - ")
			
		Next nx3
		
	Next nx2
	
Next nx1

return  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R600Macros	³ Autor ³Eduardo Gomes Junior   ³ Data ³ 30/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa os programas que alimentam as DOCVARIABLE e MACROS 	  ³±±
±±³			 ³ para tabelas 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aComponente - Array contendo os componentes do modelo		  ³±±
±±³			 ³ hWord	   - Conexao com WORD								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R600Macros(aComponente,hWord)

Local nfuncao:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do aComponente:    ³
//³------------------------------³
//³01 Cod Capitulo               ³
//³02 Nm Capitulo                ³
//³03 Nm Componente              ³
//³04 Obrigat                    ³
//³05 DocWord                    ³
//³06 cCargo                     ³
//³07 Vai para o Dot?[.T./.F.]   ³
//³08 Rotina que aciona macros   ³
//³09 Quantidade Niveis do doc   ³
//³10 Quantidade SubNiveis do doc³
//³11 Incrementa Cap [1|2]       ³
//³12 Atualiza o doc via web     ³
//³13 Cod Componente associado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nfuncao:=1 To Len(aComponente)
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o nome do doc nao estiver em branco, estiver marcado para ir para o WORD e tiver 	  ³
	//³nome de rotina no campo AG2_FUNCAO.													  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(alltrim(aComponente[nfuncao][5])) .AND. aComponente[nfuncao][7] == .T. .AND. !Empty(alltrim(aComponente[nfuncao][8]))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa a funcao informada no campo AG4_FUNCAO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ExecBlock(aComponente[nfuncao][8],.F.,.F.,{hWord} )
		
	Endif
	
Next nfuncao

Return