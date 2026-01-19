#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH" 
#INCLUDE "FWBROWSE.CH"

/*
* Funcao				: AMBCADLA 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 19/07/2016
* Descrição			: Cadastro de Layout
* Observacoes		: 
*/     
USER FUNCTION AMBCADLA()  
	Local aCores 		:= {}
	Local nI			:=	0     
    
	Private aRotina 	:= {}
	Private cCadastro	:=	'Cadastro de Layout'
	Private bView		:=	{ || AxVisual("ZZ4",ZZ4->(Recno()),2)  }
	Private bAlter		:=	{ || AxAltera("ZZ4",ZZ4->(Recno()),4)  }
	
	aRotina := 	{	{	"Pesquisar"     , "PesqBrw"			, 0 , 1,,.F.} ,;
					{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
					{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
					{	"Alterar"          , "AxAltera"			, 0 , 4 }}
					
	dbSelectArea('ZZ4')
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,'ZZ4' /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)  	
RETURN()