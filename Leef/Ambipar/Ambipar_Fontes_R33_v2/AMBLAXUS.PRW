#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH" 
#INCLUDE "FWBROWSE.CH"

/*
* Funcao				: AMBLAXUS 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 19/07/2016
* Descrição			: Layout vs Usuário
* Observacoes		: 
*/     
USER FUNCTION AMBLAXUS()  
	Local aCores 		:= {}
	Local nI			:=	0     
    
	Private aRotina 	:= {}
	Private cCadastro	:=	'Layout vs Usuário'
	Private bView		:=	{ || AxVisual("ZZ6",ZZ6->(Recno()),2)  }
	Private bAlter		:=	{ || AxAltera("ZZ6",ZZ6->(Recno()),4)  }
	
	aRotina := 	{	{	"Pesquisar"     , "PesqBrw"			, 0 , 1,,.F.} ,;
					{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
					{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
					{	"Alterar"          , "AxAltera"			, 0 , 4 }}
					
	dbSelectArea('ZZ6')
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,'ZZ6' /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)  	
RETURN()  
    
***************************************************************
//+-------------------------------------------
//|Função: fUsuario
//+-------------------------------------------
User Function fUsuario(cUserID)
 	Local lRet := .F.                   
 	
 	Default cUserID := M->ZZ6_USER
 
	PswOrder(1)
	If (lRet := PswSeek(cUserID))
		M->ZZ6_USERNO := PswRet(1)[1][4]
	EndIf
Return(lRet)   

***************************************************************
//+-------------------------------------------
//|Função: fLayout
//+-------------------------------------------
User Function fLayout(cCod,nOp)
 	Local lRet := .F.                   
 	
 	Default cCod := iif(nOp==1,M->ZZ5_LAYOUT,M->ZZ6_LAYOUT)
 
	PswOrder(1)
	If (lRet := PswSeek(cUserID))
		M->ZZ6_USERNO := PswRet(1)[1][4]
	EndIf
Return(lRet)