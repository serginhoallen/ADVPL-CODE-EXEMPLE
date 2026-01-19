#INCLUDE "rwmake.ch"

User Function Exerc13()
Private cCadastro := "Cadastro de Produtos"
Private aRotina := { {"Pesquisar"	,"AxPesqui"		,0,1} ,;
					 {"Visualizar"	,"AxVisual"		,0,2} ,;
					 {"Incluir"		,"AxInclui"		,0,3} ,;
					 {"Alterar"		,"AxAltera"		,0,4} ,;
					 {"Excluir"		,"AxDeleta"		,0,5} ,;
					 {"Legenda"		,"u_Legenda()"	,0,6} }

Private cDelFunc := ".T."     // Validacao para a exclusao. Pode-se utilizar ExecBlock

aCores := {	{"B1_PRV1 == 0","BR_VERMELHO"},;
			{"B1_PRV1 > 0 .And. B1_PRV1 <= 100","BR_LARANJA"},;
			{"B1_PRV1 > 100 .And. B1_PRV1 <= 200","BR_AZUL"},;
			{"B1_PRV1 > 200","BR_VERDE"}}

dbSelectArea("SB1")
dbSetOrder(1)
/*
mBrowse(nLinha1, nColuna1, nLinha2, nColuna2, cAlias, aFixe, cCpo, nPar, cCor, n Opc)
Parâmetros
nLinha1 - Número da linha inicial
nColuna1 - Número da coluna inicial
nLinha2 - Número da linha final
nColuna2 - Número da coluna final
cAlias - Alias do arquivo
aFixe - Array contendo os campos fixos (a serem mostrados em primeiro
lugar no browse)
cCpo - Campo a ser tratado. Quando vazio, muda a cor da linha
nPar - Parâmetro obsoleto
cCor - Função que retorna um valor lógico, muda a cor da linha
nOpc - Define qual opção do aRotina que será utilizada no double click 
*/

mBrowse( 6,1,22,75,"SB1",,,,,6,aCores)
Return

User Function Legenda()
BrwLegenda(cCadastro,"Valores", { {"BR_VERMELHO","Preço não informado"},;
								  {"BR_LARANJA","Preço > 0 e <= 100" },;
								  {"BR_AZUL","Preço > 100 e <= 200" },;
								  {"BR_VERDE","Preço > 200" }} )
Return .T.