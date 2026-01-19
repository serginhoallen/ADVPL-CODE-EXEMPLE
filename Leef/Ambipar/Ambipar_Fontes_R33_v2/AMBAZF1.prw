#include 'protheus.ch'
#include 'parmtype.ch'

/*/{Protheus.doc} AMBAZF1
Cadastro de Contas Ambipar
@author Fabio S. Assarice	
@since 16/05/2017
@version P11.8
@return N/A
@description - Cadastrar contas de controle diversos como, ativo. 
/*/


user function AMBAZF1()
	Local 	aCores 		:= 	{}
	Local	cAlias		:=	"ZF1"
	Local	nI			:=	0
	Local 	cbLegenda	:=	"eval(bLegenda)"  
	Local 	cbPendencia	:=	"eval(bPendencia)"
	  	
    Private bLegenda	:= 	{ || fLegenda() }
    Private bPendencia	:= 	{ || fPendencia() }  
    Private	aLegenda	:=	{} 
	Private aRotina 	:= 	{}
	Private aLegenda	:=	{}
	Private cCadastro	:=	"Cadastro de Contas Ambipar"
	
	aRotina := 	{		{	"Pesquisar"        , "PesqBrw"			, 0 , 1,,.F.} ,;
						{	"Visualizar"       , "AxVisual"			, 0 , 2 }     ,;
						{	"Incluir"          , "AxInclui"			, 0 , 3 }     ,;
						{	"Alterar"          , "AxAltera"			, 0 , 4 }	  ,;
						{	"Pendencias"       , cbPendencia		, 0 , 1 }	  ,;
						{   "Legenda"    	   , cbLegenda			, 0 , 5 , ,.F.}}
	
	aAdd(aLegenda,{"Empty(ZF1_MSBLQD) .OR. ZF1_MSBLQD < Date()" ,"BR_VERDE","Ativo"})
	aAdd(aLegenda,{"ZF1_MSBLQD >= Date()" ,"BR_VERMELHO","Bloqueado"})		
	
	For nI := 1 to Len(aLegenda)
		aAdd(aCores,{aLegenda[nI][1],aLegenda[nI][2] })
	Next nI    
							
	dbSelectArea(cAlias)
	dbSetOrder(1)     
      
	mBrowse(6/*nLin1*/,1/*nCol1*/,22/*nLin2*/,75/*nCol2*/,cAlias /*cAlias*/,/*aFixe*/,/*cCpo*/,/*nPar08*/,/*cFun*/,/*nClickDef*/,aCores/*aColors*/,/*cTopFun*/,/*cBotFun*/,/*nPar14*/,/*bInitBloc*/,.F./*lNoMnuFilter*/,/*lSeeAll*/,/*lChgAll*/,/*cExprFilTop*/,/*nInterval*/,/*bTimerAction*/,/*uPar22*/,/*uPar23*/)
return

//+-------------------------------------------
//|Função: fLegenda - Rotina de Legenda
//+-------------------------------------------
static function fLegenda()
	Local 	aLegend 	:= 	{}  
	Local	nI			:=	0
	
	For nI := 1 to Len(aLegenda)
		aAdd(aLegend,{aLegenda[nI][2],aLegenda[nI][3]})       
	Next nI

	BrwLegenda(cCadastro, "Legenda", aLegend)
return()


//+-------------------------------------------
//|Função: fPendencia - Verifica as pendencias da conta 
//+-------------------------------------------
static function fPendencia()
	Alert('Ainda não está pronta!')
return()