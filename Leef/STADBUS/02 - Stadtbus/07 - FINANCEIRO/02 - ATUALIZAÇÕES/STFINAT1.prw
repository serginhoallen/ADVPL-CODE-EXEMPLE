// #########################################################################################
// Projeto: 02 - Stadtbus
// Modulo : 07 - Financeiro
// Fonte  : STFINAT1.prw
// -----------+-------------------+---------------------------------------------------------
// Data       | Autor             | Descricao
// -----------+-------------------+---------------------------------------------------------
// 26/03/2020 | dario.junior      | Manutenção cadastro de cobradores (SZ2)
// -----------+-------------------+---------------------------------------------------------

#include "protheus.ch"
#include "vkey.ch"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} STFINAT1
Manutenção de dados em SZ2-COBRADORES.
Função para manutenção da tabela SZ2 - Cadastro de Cobradores
@author    dario.junior
@version   11.3.9.201806061959
@since     26/03/2020
/*/
//------------------------------------------------------------------------------------------

/*------------------------------------------------------------------------------------------
Notas sobre aRotina.
A lista multidimensional aRotina contém as definicoes das opcoes dísponiveis ao usuario.
Cada elemento indica uma opção e possue o formato:
private aRotina := {;
{<DESCRICAO>,<ROTINA>,0,<TIPO>}[,...];
}
Onde:
<DESCRICAO> - Descricao da opcao do menu
<ROTINA>    - Rotina a ser executada. Deve estar entre aspas duplas e pode ser
uma das funcoes pre-definidas do sistema (AXPESQUI, AXVISUAL, AXINCLUI, AXALTERA e
AXDELETA) ou a chamada de um EXECBLOCK. Ao utilizar a funcao AXDELETA, deve-se
declarar a variavel CDELFUNC, contendo uma expressao logica que define se o usuario
pode ou nao excluir o registro. Exemplos:
private cDelFunc := 'ExecBlock("TESTE")'
Ou
private cDelFunc := '.T.'
Ao utilizar chamada de EXECBLOCKs, as aspas simples devem estar SEMPRE por fora.
<TIPO>      - Identifica o tipo de rotina que sera executada. Podendo ser:
1, identifica rotina de pesquisa (não permite alterações)
3, identifica rotina de inclusao, esta sera chamada continuamente ao final do
processamento, ate o acionamento de <ESC>
4, identifica rotina de alteração, geralmente ao se usar uma chamada de EXECBLOCK

A declaracao padrão de aRotina (abaixo), fará com que MBROWSE comporte-se como AXCADASTRO.
private cDelFunc  := ".T."
private aRotina := {;
{ "Pesquisar"    ,"AxPesqui" , 0, 1},;
{ "Visualizar"   ,"AxVisual" , 0, 2},;
{ "Incluir"      ,"AxInclui" , 0, 3},;
{ "Alterar"      ,"AxAltera" , 0, 4},;
{ "Excluir"      ,"AxDeleta" , 0, 5};
}

Notas sobre a função MBROWSE.
Sintaxe: mBrowse(<nLin1>,<nCol1>,<nLin2>,<nCol2>,<Alias>,<aCampos>,<cCampo>)
Onde:
>nLin1>,...,<nCol2> - Coordenadas dos cantos aonde o browse sera exibido.
Para seguir o padrao da AXCADASTRO use sempre 6,1,22,75.
Na plataforma Windows, o browse sera exibi do sempre na janela ativa. Caso nenhuma
esteja ativa no momento, ele sera exibido na janela do proprio SIGAADV.
>Alias>                  - Alias do arquivo a ser exibido.
>aCampos>                - Lista multidimensional com os campos a serem exibidos
no browse. Se nao informado, todos os campos definidos no dicionario de dados serão
exibidos. Para arquivos de trabalho, faz-se obrigatório.
Cada elemento, indica uma coluna e possue o formato:
private aCampos := {
{<CAMPO>,<DESCRICAO>}[,...];
}
Onde:
<CAMPO>           - Nome do campo
<DESCRICAO>       - Título da coluna
<cCampo>                  - Nome do campo (entre aspas) que sera usado como ""flag"".
Se o campo estiver preenchido, o registro ficara em destaque.
------------------------------------------------------------------------------------------*/

user function STFINAT1()
//-- variáveis -------------------------------------------------------------------------

//Trabalho/apoio
local aCampos := {}
local cCampo := ""

//Indica a permissão ou não para a operação (pode-se utilizar 'ExecBlock')
private cDelFunc := ".T." // Operacao: EXCLUSAO
private cCadastro := "COBRADORES" //Título das operações
private aRotina := {} //Opçoes de operações

//-- procedimentos ---------------------------------------------------------------------
aAdd(aRotina, {"Pesquisar", "AxPesqui", 0, 1 })
aAdd(aRotina, {"Visualizar", "AxVisual", 0, 2 })
aAdd(aRotina, {"Incluir", "AxInclui", 0, 3 })
aAdd(aRotina, {"Alterar", "AxAltera", 0, 4 })
aAdd(aRotina, {"Excluir", "AxDeleta", 0, 5 })

aAdd(aCampos, {"Matricula do Cobrador", "Z2_MAT"})
aAdd(aCampos, {"Nome do Cobrador", "Z2_NOME"})
aAdd(aCampos, {"Cod.Cobrador na Rodosoft", "Z2_CDRODOS"})

chkFile("SZ2")
dbSelectArea("SZ2")
SZ2->(dbSetOrder(1))

mBrowse( 6, 1, 22, 75, "SZ2",aCampos)

//-- encerramento ----------------------------------------------------------------------

return

//-------------------------------------------------------------------------------------------
// Gerado pelo assistente de código do TDS tds_version em 26/03/2020 as 08:13:45
//-- fim de arquivo--------------------------------------------------------------------------

