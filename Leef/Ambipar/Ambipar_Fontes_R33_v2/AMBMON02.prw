#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH" 
#INCLUDE "FWBROWSE.CH"

/*
* Funcao			: AMBMON02 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 26/08/2015
* Descrição			: Cadastro de Permissão de Filial para o Usuário do Portal do Monitor de NF
* Observacoes		: 
*/     
USER FUNCTION AMBMON02()  
	Local aCores 		:= {}
	Local nI			:=	0     
    
	Private aRotina 	:= {}
	Private aLegenda	:=	{}
	Private cCadastro	:=	'Permissão Filial vs Usuário Portal Monitor de NF'
	Private bView		:=	{ || AxVisual("ZA4",ZA4->(Recno()),2)  }
	Private bAlter		:=	{ || AxAltera("ZA4",ZA4->(Recno()),4)  }
	
	aRotina := 	{	{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
					{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
					{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
					{	"Alterar"          , "AxAltera"			, 0 , 4 }}
					
	dbSelectArea('ZA4')
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,'ZA4' /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)  	
RETURN()