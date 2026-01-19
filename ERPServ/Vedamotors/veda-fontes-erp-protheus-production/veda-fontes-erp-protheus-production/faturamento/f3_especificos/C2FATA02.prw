#Include "Protheus.ch"

//Cadastro de Marcas (Cilindrada)
User Function C2FATA02()
	
	Private cCadastro := "Cadastro de Cilindrada"
	Private aRotina := {} 

	Public _cQual := "Z02" //Utilizada pela rotina de exclusão

	C2MENUDEF()

	DbSelectArea("Z02")
	DbGoTop()

	MBrowse(,,,,"Z02")

Return

Static Function C2MENUDEF()

	AADD(aRotina, {"Pesquisar"	, "AxPesqui", 0, 1 })
	AADD(aRotina, {"Visualizar"	, "AxVisual", 0, 2 })
	AADD(aRotina, {"Incluir"	, "AxInclui", 0, 3 })
	AADD(aRotina, {"Alterar"	, "AxAltera", 0, 4 })
	AADD(aRotina, {"Excluir"	, "axDeleta", 0, 5 })
	//AADD(aRotina, {"Excluir"	, "U_C2FATA04", 0, 5 })

Return


//Revisão 000 - FABRICIO E. RECHE - 10/09/2013 - 'Criação'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VED386      ºAutor  Willian Wamser    º Data ³  14/04/21    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada nos gatilhos p/ salvar dados da alteração º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function C2FT2Alt()

	/*Utilizado e todos os campos editaveis da tela*/

	M->Z02_DTHRAL:=U_DataHora()
	
Return U_DataHora()
