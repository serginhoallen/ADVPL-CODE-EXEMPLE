#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AMBAZF4
Cadastro de Unidades
@author Fabio S. Assarice	
@since 18/05/2017
@version P11.8
@return N/A
@description - Cadastro de unidades de trabalho criadas dentro das filiais 
/*/


user function AMBAZF4()
	Local 	aCores 		:= 	{}
	Local	cAlias		:=	"ZF4"
 	
	Private aRotina 	:= 	{}
	Private cCadastro	:=	"Cadastro de Unidades"
	
	aRotina := 	{		{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
						{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
						{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
						{	"Alterar"          , "AxAltera"			, 0 , 4 }	  ,; 
						{	"Excluir"          , "AxDeleta"			, 0 , 5 }	  }
	
							
	dbSelectArea(cAlias)
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,cAlias /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)
return

