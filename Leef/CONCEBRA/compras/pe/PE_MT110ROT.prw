/*__________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ MT110ROT  ¦ Autor ¦      ¦ Data ¦ 2019/07/11	              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦Adiciona mais opções no aRotina  							  ¦¦¦ 
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Localizacao¦Function MATA110 - Função da Solicitação de Compras.		  ¦¦¦
¦¦+------------+----------------------------------------------------------¦¦¦
¦¦¦Em que ponto¦No inico da rotina e antes da execução da Mbrowse da SC	  ¦¦¦
¦¦¦ utilizado para adicionar mais opções no aRotina. Eventos              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦Concebra                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
*/
/*aRotina
Esse array contém as opções disponíveis para o usuário e as respectivas funções que serão executadas quando o usuário selecionar a opção. Ele deve ser declarado antes de se chamar a função mBrowse.
Este array deve ter a seguinte estrutura:
[n][1]  -->  Título da rotina que será exibido no menu
[n][2]  -->  Nome da função que será executada
[n][3]  -->  Parâmetro reservado. Deve ser sempre 0 (zero)
[n][4]  -->  Número da operação que a função executará. As alternativas são:

1=Pesquisa
2=Visualização
3=Inclusão
4=Alteração
5=Exclusão
6=Alteração sem a permissão para incluir novas linhas. É válido apenas para os objetos GetDados e GetDb.
[n][5]  -->  Esse elemento é opcional. Quando informado, deve conter o número da configuração do arquivo de acessos do Protheus (sigamat.acs), que indica se o usuário terá acesso a essa opção.

Ao definir as funções no array aRotina, caso o nome da função não seja especificado com os parênteses, “()”, a mBrowse passará as seguintes variáveis de controle como parâmetros:

cAlias = Nome da área de trabalho definida para a mBrowse;
nReg  = Número (Recno) do registro posicionado na mBrowse;
nOpc  = Posição da opção utilizada na mBrowse, de acordo com a ordem da função no array aRotina.

Segue um exemplo com as funções básicas:
AADD(aRotina, { “Pesquisar”, “AxPesqui”, 0, 1 })
AADD(aRotina, { “Visualizar”, “AxVisual”  , 0, 2 })
AADD(aRotina, { “Incluir”      , “AxInclui”   , 0, 3 })
AADD(aRotina, { “Alterar”     , “AxAltera”  , 0, 4 })
AADD(aRotina, { “Excluir”     , “AxDeleta” , 0, 5 })
A opção das funções no array aRotina define o conteúdo de uma variável de controle, que será repassada para as funções chamadas a partir da mBrowse, convencionada como nOpc. Desta forma, para manter o padrão da aplicação ERP Protheus, a ordem a ser seguida na definição do aRotina é:

Pesquisar
Visualizar
Incluir
Alterar
Excluir
Livre
*/

User Function MT110ROT
	local gwRotina := {}
	local lPAxPED := getMv("MV_XPAXPED",,.F.)
	gwRotina := aClone(aRotina)

	//Validacoes PA x Pedido de Compra
	if(lPAxPED )
		aAdd( gwRotina, { 'Log Aprovacao', 'u_fSC1tela()',0,2} )
	endif
	

return gwRotina
