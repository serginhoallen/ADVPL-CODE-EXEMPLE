//{IX} ================================================================================
//{IX} 000031 = User Function MA410MNU()
//{IX} ================================================================================
// ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Modulo   : Ponto de Entrada
// Fonte    : MA410MNU
// Função   : MA410MNU
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Data     | 14/07/2015
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
// Autor    | Everson da Costa Almeida
// ---------------------------------------------------------------------------------------------------------------------------------------------------
// Descrição| Cria botão na enchoicebar da tela de inclusão do PV + tecla de atalho
// ---------------------------------------------------------------------------------------------------------------------------------------------------
//  Data    |          Autor/Descrição Melhorias
// ---------+-----------------------------------------------------------------------------------------------------------------------------------------
//27/01/16  + Nícolas Vartha Chinellato / Adicionado menu para rotina que gera arquivo de cancelamento Fidelize
// ---------------------------------------------------------------------------------------------------------------------------------------------------
#Include "Protheus.ch"
// MACHADO 05/05/21
User Function MA410MNU()
    // Paulo Soares 21/02/2023 
	AADD( aRotina, { "#Exclui item produto"   , "U_FB004TI()", 0, 6, 0, NIL } )
	AADD( aRotina, { "#Divergencia KEEP X PROTEUS"   , "U_ESTZ001()", 0, 6, 0, NIL } )
	AADD( aRotina, { "#Margem Lucro"   , "U_FB905FAT( 'SC5', '1' )", 0, 6, 0, NIL } )
	//Adicionado por Nícolas Vartha Chinellato
	AADD( aRotina, { "#Cancela Ped Fidelize", "U_FB917FAT()"    , 0 , 4, 0, NIL })
	//AADD( aRotina, { "#Pre Seleciona Lotes" , "U_Mac410(.T.)"   , 0 , 4, 0, NIL })  // Machado - 23/12/19
	//AAdd( aRotina, { "#Alterar Cab.Pedido *", "VIEWDEF.MLFATA10", 0 , 4, 0, NIL })  // 4-Alteracao  <<nao sei quem implementou mas nao funciona - machado 20/12/20
	AAdd( aRotina, { "#Alterar Cab.Pedido *", "U_altsc5()", 0 , 4, 0, NIL })  // 4-Alteracao  << nova implementação machado 20/12/20
	AADD( aRotina, { "#Altera Cond Pag."    , "U_Cond410()"     , 0 , 4, 0, NIL })  // Machado - 08/12/20
Return

user function altsc5
	local aCamposAl:={"C5_FILIAL","C5_NUM","C5_TRANSP","C5_TPFRETE","C5_PESOL","C5_PBRUTO","C5_VOLUME1","C5_ESPECI1","C5_MENNOTA","C5_MENNOT1","C5_MAVISO","C5_MAVISOF","C5_VEND1","C5_MNVEND","C5_OPERA","C5_MNOME"}
	local aCamposEx:={"C5_TRANSP","C5_TPFRETE","C5_PESOL","C5_PBRUTO","C5_VOLUME1","C5_ESPECI1","C5_MENNOTA","C5_MENNOT1","C5_MAVISO","C5_MAVISOF","NOUSER","C5_VEND1","C5_MNVEND","C5_OPERA","C5_MNOME"}
	local altarea:=getarea()
	if !Empty(C5_NOTA) .Or. C5_LIBEROK=='E' .And. Empty(C5_BLQ)	//Pedido Encerrado
		aCamposAl:={}
		aCamposEx:={}
		aCamposAl:={"C5_FILIAL","C5_NUM","C5_VEND1","C5_MNVEND","C5_OPERA","C5_MNOME"}
		aCamposEx:={"C5_VEND1","C5_MNVEND","C5_OPERA","C5_MNOME"}
		AxAltera( "SC5", SC5->(recno()), 4, aCamposEx, aCamposAl)
		restarea(altarea)
	else
		AxAltera( "SC5", SC5->(recno()), 4, aCamposEx, aCamposAl)
		restarea(altarea)
	endif
return
