#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH" 
#INCLUDE "FWBROWSE.CH"

/*
* Funcao			: AMCADZZ2 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 17/03/2016
* Descrição			: Cadastro de Cracha
* Observacoes		: 
*/     

USER FUNCTION AMCADZZ2()  
	Private aRotina 	:= {}
	Private cCadastro	:=	'Cadastro de Cracha'
	Private bView		:=	{ || AxVisual("ZZ2",ZZ2->(Recno()),2)  }
	Private bAlter		:=	{ || AxAltera("ZZ2",ZZ2->(Recno()),4)  }
	
	aRotina := 	{		{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
						{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
						{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
						{	"Alterar"          , "AxAltera"			, 0 , 4 }}
							
	dbSelectArea('ZZ2')
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,'ZZ2' /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)  	
RETURN()