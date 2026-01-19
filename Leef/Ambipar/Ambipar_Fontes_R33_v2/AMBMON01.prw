#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH" 
#INCLUDE "FWBROWSE.CH"

/*
* Funcao			: AMBMON01 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 26/08/2015
* Descrição			: Cadastro de Usuário para o Portal do Monitor de NF
* Observacoes		: 
*/     
USER FUNCTION AMBMON01()  
	Local aCores 		:= {}
	Local	nI				:=	0     
    
	Private aRotina 	:= {}
	Private aLegenda	:=	{}
	Private cCadastro	:=	'Usuários Portal Monitor de NF'
	Private bView		:=	{ || AxVisual("ZA3",ZA3->(Recno()),2)  }
	Private bAlter		:=	{ || AxAltera("ZA3",ZA3->(Recno()),4)  }
	
	aRotina := 	{	{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
					{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
					{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
					{	"Alterar"          , "AxAltera"			, 0 , 4 }}
					
	dbSelectArea('ZA3')
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,'ZA3' /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)  	
RETURN()