#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH" 
#INCLUDE "FWBROWSE.CH"

/*
* Funcao				: AMBM018 
* Autor				: DANIEL TORNISIELO - EXXEMPLO TI
* Data				: 14/05/2015
* Descrição			: Cadastro de E-mail
* Observacoes		: 
*/     
USER FUNCTION AMBM018()  
	Local aCores 		:= {}
	Local	nI				:=	0     
    
	Private aRotina 	:= {}
	Private aLegenda	:=	{}
	Private cCadastro	:=	'Cadastro de E-mail'
	Private bView		:=	{ || AxVisual("ZEE",ZEE->(Recno()),2)  }
	Private bAlter		:=	{ || AxAltera("ZEE",ZEE->(Recno()),4)  }
	Private bLegenda	:= { || Legenda() } 
	
	aRotina := 	{	{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
						{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
						{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
						{	"Alterar"          , "AxAltera"			, 0 , 4 }     ,;	
						{	"Legenda"          , "eval(bLegenda)"	, 0 , 6,,.F.}}
	
	aAdd(aLegenda,{"ZEE_MSBLQL == '2'","BR_VERDE"   ,"Ativo"})
	aAdd(aLegenda,{"ZEE_MSBLQL == '1'","BR_VERMELHO","Bloqueado"})
	
	For nI := 1 to Len(aLegenda)
		AADD(aCores,{aLegenda[nI][1],aLegenda[nI][2] })
	Next nI           
							
	dbSelectArea('ZEE')
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,'ZEE' /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)  	
RETURN()

***************************************************************
//+-------------------------------------------
//|Função: Legenda - Rotina de Legenda
//+-------------------------------------------
STATIC FUNCTION Legenda()
	Local aLegend 	:= {}  
	Local	nI			:=	0                                                         
	
	For nI := 1 to Len(aLegenda)
		aAdd(aLegend,{aLegenda[nI][2],aLegenda[nI][3]})       
	Next nI

	BrwLegenda(cCadastro, "Legenda", aLegend)
RETURN (NIL)
*************************************************************** 