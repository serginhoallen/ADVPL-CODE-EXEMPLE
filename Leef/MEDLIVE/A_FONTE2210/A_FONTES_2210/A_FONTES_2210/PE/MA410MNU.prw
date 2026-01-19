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

	AADD( aRotina, { "#Exclui item produto"   , "U_FB004TI()", 0, 6, 0, NIL } )
	//AADD( aRotina, { "#Divergencia KEEP X PROTEUS"   , "U_ESTZ001()", 0, 6, 0, NIL } )

	if SuperGetMV("MV_SPARK",.F.) //BLOCO INLCUIDO POR: Carlos Galimberti - 08/04/22

	//	aAdd(aRotina,{ OemToAnsi("WMS - Transportadora") ,"AXALTERA('SC5',SC5->(RECNO()),4,,{'C5_TRANSP','C5_PESOL','C5_PBRUTO'})",0,4,0 ,NIL} )		//Altera dados apos envio do WMS.
		aAdd(aRotina,{ OemToAnsi("WMS - Status") ,"U_SPKGETSTATUS(cFilAnt+SC5->C5_NUM,,.T.,,,.T.)",0,4,0 ,NIL} )		//Obtem status da WMS item a item
		aAdd(aRotina,{ OemToAnsi("WMS - Sincroniza") ,"FWMsgRun( , {|| U_SPKSTATUS()},'integração WMS','Sincronizando Status...'  )",0,4,0 ,NIL} )		//Grava status no pedido de vendas.
		aAdd(aRotina,{ OemToAnsi("Alterar FCI") ,"FWMsgRun( , {|| U_SPKFA200ALT()},'','Informações Adic./FCI (Exportação)...'  )",0,4,0 ,NIL} )		//Grava status no pedido de vendas.
	endif

	AADD( aRotina, { "#Margem Lucro"   , "U_FB905FAT( 'SC5', '1' )", 0, 6, 0, NIL } )
	//Adicionado por Nícolas Vartha Chinellato
	AADD( aRotina, { "#Cancela Ped Fidelize", "U_FB917FAT()"    , 0 , 4, 0, NIL })
	//AADD( aRotina, { "#Pre Seleciona Lotes" , "U_Mac410(.T.)"   , 0 , 4, 0, NIL })  // Machado - 23/12/19
	//AAdd( aRotina, { "#Alterar Cab.Pedido *", "VIEWDEF.MLFATA10", 0 , 4, 0, NIL })  // 4-Alteracao  <<nao sei quem implementou mas nao funciona - machado 20/12/20
	AAdd( aRotina, { "#Alterar Cab.Pedido *", "U_altsc5()", 0 , 4, 0, NIL })  // 4-Alteracao  << nova implementação machado 20/12/20
	AADD( aRotina, { "#Altera Cond Pag."    , "U_Cond410()"     , 0 , 4, 0, NIL })  // Machado - 08/12/20
Return

user function altsc5
	local aCamposAl:={"C5_FILIAL","C5_NUM","C5_TIPOCLI","C5_TRANSP","C5_TPFRETE","C5_PESOL","C5_PBRUTO","C5_VOLUME1","C5_ESPECI1","C5_MENNOTA","C5_MENNOT1","C5_MAVISO","C5_MAVISOF","C5_VEND1","C5_MNVEND","C5_OPERA","C5_MNOME","C5_ESTRAT"}
	local aCamposEx:={"C5_TRANSP","C5_TIPOCLI","C5_TPFRETE","C5_PESOL","C5_PBRUTO","C5_VOLUME1","C5_ESPECI1","C5_MENNOTA","C5_MENNOT1","C5_MAVISO","C5_MAVISOF","NOUSER","C5_VEND1","C5_MNVEND","C5_OPERA","C5_MNOME","C5_ESTRAT"}

	local altarea:=getarea()
	if !Empty(C5_NOTA) .Or. C5_LIBEROK=='E' .And. Empty(C5_BLQ)	//Pedido Encerrado
		aCamposAl:={}
		aCamposEx:={}
		aCamposAl:={"C5_FILIAL","C5_NUM","C5_VEND1","C5_MNVEND","C5_OPERA","C5_MNOME"}
		aCamposEx:={"C5_VEND1","C5_MNVEND","C5_OPERA","C5_MNOME","C5_ESTRAT"}
		AxAltera( "SC5", SC5->(recno()), 4, aCamposEx, aCamposAl)
		restarea(altarea)
	else
		AxAltera( "SC5", SC5->(recno()), 4, aCamposEx, aCamposAl)
		restarea(altarea)
	endif
return

/*
Função para validar se é permitido alterar o campo C5_ESTRAT no cabecalho de Pedidos de Vendas
Chamada : X3_WHEN do campo C5_ESTRAT
*/
User Function AltEstrat()
Local lRet := .f. 	   as Logical
Local cLF_ALTSTR := "" as String 

cLF_ALTSTR := SuperGETMV("LF_ALTESTR",.f.)
if Ascan(UsrRetGrp(PswChave(RetCodUsr()),RetCodUsr()),{|x| alltrim(x) = cLF_ALTSTR }) > 0
   lRet := .t.
endif


Return lRet
